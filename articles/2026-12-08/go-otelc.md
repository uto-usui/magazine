---
title: "Go のコンパイル時計装ツール otelc の処理を追ってみた"
source: "https://developers.cyberagent.co.jp/blog/archives/67869/"
publishedDate: "2026-12-07"
category: "frontend"
feedName: "CyberAgent Developers Blog"
author: "くりち"
---

はじめまして！

サイバーエージェント 26卒バックエンドエンジニアの栗原 佑弥（くりち）と申します。株式会社 WinTicket で、競輪・オートレースの投票アプリ「WINTICKET」の開発に携わっています。

この記事は [CyberAgent 26th Fresh Engineer’s Advent Calendar 2026](https://adventar.org/calendars/13146) の8日目の記事です。

この記事では、OpenTelemetry の Go 向けコンパイル時計装ツール otelc の仕組みを紹介します。net/http のサーバーから SQLite にクエリを1回実行するだけのアプリを題材に、`otelc go build` がビルドにどう割り込み、どんなコードを挿入するのかを、otelc のソースコードと生成されたコードを読みながら見ていきます。

## 背景

WINTICKET のサーバーは、2026年下半期の約半年をかけて、マイクロサービスからモジュラーモノリスへリアーキテクチャしました。リアーキテクチャの理由や詳細は別の記事で紹介する予定なので、そちらをご覧ください。

マイクロサービスだったころは、サービス間の通信に gRPC を使っていたため、OpenTelemetry の gRPC 計装（otelgrpc）によってサービスの境界ごとに span が作られていました。トレースを見れば、リクエストがどのサービスをどの順に通ったのかがわかります。

モジュラーモノリスでは、モジュール同士は Go の interface を介した関数呼び出しで通信します。gRPC を通らなくなったため、境界の span もなくなりました。境界ごとに span を作るコードを手で書くこともできますが、モジュールの数だけ同じようなコードが増えます。

そこで、コンパイル時計装を検討しました。コンパイル時計装は、コンパイルの直前にソースコードを書き換えて計装用のコードを挿入し、書き換えたコードをコンパイルする方法です。アプリケーションのコードを変更せずに、ビルドするだけで計装を追加できます。OpenTelemetry には Go 向けのコンパイル時計装ツールとして otelc があり、`net/http` などのライブラリの計装が用意されているほか、ルールを書けば自分たちのコードの任意の関数にも span を追加できます。

ルールを書く前に、標準ライブラリやランタイムまで書き換えるツールが内部で何をしているのかを理解しておきたいと考え、otelc のソースコードを読むことにしました。

なお、WINTICKET ではコンテナイメージのビルドに [ko](https://ko.build/) を使っています。ko は `go build` の `-toolexec` フラグを指定できないようにしており（[ko-build/ko#752](https://github.com/ko-build/ko/pull/752)）、`-toolexec` を使う otelc とは組み合わせられませんでした。そのため、最終的に otelc は導入できていません。実際に導入した記録としてではなく、検討の中で調べた内容の供養としてご覧ください。

## 検証環境

項目

バージョン

Go

1.27.4 darwin/arm64

otelc

v1.3.0

otelc-contrib

v0.1.0

OpenTelemetry Go SDK

v1.47.0

SQLite ドライバ

modernc.org/sqlite v1.64.0

内部の実装はバージョンによって変わるので、この記事の内容は v1.3.0 時点のものです。

otelc を使うときは、どの関数にどんなコードを挿入するかを、YAML の「ルール」で指定します。ルールには、対象のパッケージと関数、そこで行う処理を書きます。処理にはいくつかの種類があり、この記事で主に扱うのは、対象の関数の開始時と終了時に Go の関数（フック）を呼ぶ `inject_hooks` です。`otelc go build` は、ルールに一致した関数にフックを呼ぶコードを挿入してから、コンパイルします。

ルールとフックは自分で書くこともできますが、`net/http` などのよく使われるライブラリ向けのものは、otelc-contrib というリポジトリにまとめて用意されています。

この記事では、otelc 本体（ビルドを書き換えるツール）と otelc-contrib（ルールとフック）の両方のソースコードを読みます。

## 2\. 動かしてみる

仕組みを読む前に、まずは otelc で小さなアプリをビルドして、どんな span が出力されるのかを確かめます。

## サンプルアプリ

題材には、標準ライブラリの `net/http` で HTTP サーバーを立て、リクエストごとに SQLite へクエリを1回実行するアプリを使います（エラー処理は省略しています）。

```
package main

import (
	"database/sql"
	"fmt"
	"log"
	"net/http"

	_ "modernc.org/sqlite"
)

var db *sql.DB

func main() {
	db, _ = sql.Open("sqlite", ":memory:")
	http.HandleFunc("GET /users/{id}", getUser)
	log.Fatal(http.ListenAndServe(":8080", nil))
}

func getUser(w http.ResponseWriter, r *http.Request) {
	var name string
	db.QueryRowContext(r.Context(), "SELECT 'user-' || ?", r.PathValue("id")).Scan(&name)
	fmt.Fprint(w, name)
}
```

このアプリでは、リクエストのルーティングに標準の `ServeMux` を使っています。`http.HandleFunc` は `http.DefaultServeMux` にハンドラを登録し、`ListenAndServe` の第2引数が `nil` の場合は、この `DefaultServeMux` がリクエストを振り分けます。

## ビルドして実行する

このアプリを otelc でビルドします。モジュールを作成して SQLite のドライバを依存に追加したあと、次の3つのコマンドを実行します。

```
$ go get -tool go.opentelemetry.io/otelc/tool/cmd/otelc@v1.3.0
$ go tool otelc pin                 # 使う計装を選び、tool ファイルを生成する
$ go tool otelc go build -o app .   # -toolexec を付けた go build を実行する
```

ビルドしたアプリを実行して、実際にリクエストを送ってみます。span の出力先は、OpenTelemetry の標準の環境変数で指定できます。この記事では、span を JSON で標準出力に書き出す console exporter を使います。

```
$ OTEL_TRACES_EXPORTER=console ./app
```

この状態で、別のターミナルから `/users/42` にリクエストを1回送ると、2つの span が出力されました。実際には1つの span が1行の JSON で出力されます。ここでは主な項目だけを抜き出して整形しています。

```
{
  "Name": "SELECT :memory:",
  "SpanContext": { "TraceID": "52a3a11dc71499f5e3b3df25d0b00b71", "SpanID": "33eac9c1d0415623" },
  "Parent": { "TraceID": "52a3a11dc71499f5e3b3df25d0b00b71", "SpanID": "062dfdfac8e0e8e3" },
  "SpanKind": 3
}
{
  "Name": "GET /users/{id}",
  "SpanContext": { "TraceID": "52a3a11dc71499f5e3b3df25d0b00b71", "SpanID": "062dfdfac8e0e8e3" },
  "Parent": { "TraceID": "00000000000000000000000000000000", "SpanID": "0000000000000000" },
  "SpanKind": 2
}
```

DB の span の `Parent.SpanID` が、サーバーの span の `SpanID`（`062dfdfac8e0e8e3`）と一致しています。DB の span がサーバーの span の子になっているということです。`SpanKind` の 2 はサーバー、3 はクライアントを表します。

サンプルアプリのコードには計装の処理を何も書いていませんが、サーバーと DB の2つの span が出力され、親子関係もつながっていました。

## フックが挿入される場所

サーバーの span を作っているのは、net/http のサーバー計装です。この計装のフックは、`http.ListenAndServe` の内部で呼ばれる `serverHandler.ServeHTTP` に挿入されます。`ListenAndServe` から `getUser` までの主な呼び出しは次のとおりです。

```
http.ListenAndServe(":8080", nil)
  └─ (*Server).Serve           接続を受け付けるたびに goroutine を作る
       └─ (*conn).serve        リクエストを1つ読むたびに次を呼ぶ
            └─ serverHandler.ServeHTTP       ← ここにフックが挿入される
                 └─ (*ServeMux).ServeHTTP    DefaultServeMux
                      └─ getUser
```

`serverHandler.ServeHTTP` の元のコードは次のとおりです。`Server` に設定されたハンドラ（`nil` なら `DefaultServeMux`）を呼ぶだけの関数で、すべてのリクエストがここを通ります。

```
func (sh serverHandler) ServeHTTP(rw ResponseWriter, req *Request) {
	handler := sh.srv.Handler
	if handler == nil {
		handler = DefaultServeMux
	}
	if !sh.srv.DisableGeneralOptionsHandler && req.RequestURI == "*" && req.Method == "OPTIONS" {
		handler = globalOptionsHandler{}
	}

	handler.ServeHTTP(rw, req)
}
```

（[`net/http/server.go` の `serverHandler.ServeHTTP`](https://github.com/golang/go/blob/go1.27.4/src/net/http/server.go#L3431-L3441)、Go 1.27.4）

otelc は、この関数の開始時に before フックを、終了時に after フックを呼ぶコードを挿入します。イメージは次のとおりです。

```
func (sh serverHandler) ServeHTTP(rw ResponseWriter, req *Request) {
	BeforeServeHTTP(...)      // 挿入: span を開始し、rw と req を差し替える
	defer AfterServeHTTP(...) // 挿入: span 名を付け直して終了する

	handler := sh.srv.Handler
	// ...（ここから元のコード）
}
```

## サーバー計装のルール

この挿入は、otelc-contrib にあるサーバー計装のルールで、次のように指定されています。

```
server_hook:
  target: net/http
  where:
    func: ServeHTTP
    recv: serverHandler
  do:
    - inject_hooks:
        before: BeforeServeHTTP
        after: AfterServeHTTP
        path: "go.opentelemetry.io/otelc-contrib/instrumentation/net/http/otelchttp/server"
```

（[`instrumentation/net/http/otelchttp/server/otelc.yaml`](https://github.com/open-telemetry/opentelemetry-go-compile-contrib/blob/a9c9b930f8cc8863601ed3522099f7bafae0dab2/instrumentation/net/http/otelchttp/server/otelc.yaml#L3-L12)、otelc-contrib v0.1.0）

各項目の意味は次のとおりです。

-   **`target`**: 書き換える対象のパッケージ。ここでは標準ライブラリの `net/http`
-   **`where`**: 書き換える場所。レシーバが `serverHandler` の `ServeHTTP` メソッド、つまり上で見た関数です
-   **`do`**: 実行する処理。関数の開始時に `BeforeServeHTTP` を、終了時に `AfterServeHTTP` を呼びます。`path` は、この2つの関数があるパッケージです

## before フックと after フック

続いて、ルールの `before` と `after` に指定された関数を見ます。before フックの `BeforeServeHTTP` は、otelc-contrib にある通常の Go の関数です。

```
func BeforeServeHTTP(ictx hook.HookContext, recv interface{}, w http.ResponseWriter, r *http.Request) {
	// ...
	// Extract trace context from incoming request headers
	ctx := propagator.Extract(r.Context(), propagation.HeaderCarrier(r.Header))
	// ...
	// Start span
	ctx, span := tracer.Start(ctx,
		spanName,
		trace.WithSpanKind(trace.SpanKindServer),
		trace.WithAttributes(attrs...),
	)

	// Wrap ResponseWriter to capture status code
	wrapper := &writerWrapper{
		ResponseWriter: w,
		statusCode:     http.StatusOK,
	}
	ictx.SetParam(responseWriterIndex, wrapper)

	// Update request with new context containing the span
	newReq := r.WithContext(ctx)
	ictx.SetParam(requestIndex, newReq)
	// ...
	// Store data for after hook
	ictx.SetData(&hookData{
		ctx:               ctx,
		req:               r,
		span:              span,
		// ...
	})
}
```

（[`server_hook.go` の `BeforeServeHTTP`](https://github.com/open-telemetry/opentelemetry-go-compile-contrib/blob/a9c9b930f8cc8863601ed3522099f7bafae0dab2/instrumentation/net/http/otelchttp/server/server_hook.go#L88-L144)、otelc-contrib v0.1.0）

`BeforeServeHTTP` は、リクエストのヘッダーからトレースの情報を取り出し、span を開始します。そのあと、`ictx.SetParam` で `ServeHTTP` の引数を差し替えています。`ResponseWriter` はステータスコードを記録するラッパーに、`*http.Request` は span を入れた `ctx` を持つリクエストに差し替えます。最後に、開始した span を `ictx.SetData` で保存し、after フックに渡しています。

この時点ではどのルートに一致するかがまだわからないため、span 名は `GET` だけです。名前を付け直すのは、after フックの `AfterServeHTTP` です。

```
func AfterServeHTTP(ictx hook.HookContext) {
	data, ok := ictx.GetData().(*hookData)
	// ...
	span := data.span
	defer span.End()

	// ServeMux fills in r.Pattern on the same request after the span was created.
	// Stays empty for routers that name the span themselves (gin, chi).
	route := ""
	if r, _ := ictx.GetParam(requestIndex).(*http.Request); r != nil {
		route = httpsemconv.HTTPRoute(r.Pattern)
		if route != "" && span.IsRecording() {
			span.SetName(httpsemconv.HTTPServerSpanName(r.Method, route))
			span.SetAttributes(httpsemconv.HTTPServerRoute(route))
		}
	}
	// ...
}
```

（[`server_hook.go` の `AfterServeHTTP`](https://github.com/open-telemetry/opentelemetry-go-compile-contrib/blob/a9c9b930f8cc8863601ed3522099f7bafae0dab2/instrumentation/net/http/otelchttp/server/server_hook.go#L146-L224)、otelc-contrib v0.1.0）

after フックが呼ばれる時点では、`ServeMux` が、一致したパターンをリクエストの `Pattern` に書き込んでいます。`AfterServeHTTP` はそれを読んで、span 名を `GET /users/{id}` に付け直し、`http.route` を設定します。省略した部分では、差し替えた `ResponseWriter` からステータスコードを取り出して span に設定しています。最後に、`defer` に登録した `span.End()` で span を終了します。

ここまでで、ルールとフックによってサーバーの span が作られることがわかりました。ここからは、この計装がどう実現されているのかを、2つに分けて見ていきます。

-   otelc が、標準ライブラリを含むパッケージのコンパイルにどう割り込むのか
-   割り込んだ先で `ServeHTTP` にどんなコードを挿入し、別のパッケージにある `BeforeServeHTTP` を呼んだり、`SetParam` で引数を書き換えたりしているのか

## 3\. ビルドに割り込む仕組み

otelc は、標準ライブラリを含むパッケージのソースを、コンパイラに渡す直前に書き換えます。この章では、そのために otelc がビルドにどう割り込んでいるのかを見ていきます。

## `-toolexec` の仕組み

ビルドへの割り込みには、`go build` の `-toolexec` フラグを使います。このフラグを付けると、go コマンドはコンパイラやリンカを直接実行する代わりに、指定したプログラムを経由して実行します。

```
通常の go build:
  go ──▶ compile -p net/http ... server.go ...      （パッケージの数だけ）
  go ──▶ link -o app ...                            （最後に1回）

go build -toolexec=X:
  go ──▶ X  compile -p net/http ... server.go ...
          │  引数のソースを読み、書き換えたコピーを作り、
          │  引数のパスをコピーに差し替えてから
          └─▶ compile -p net/http ... /tmp/.../server.go ...
```

この仕組みは、30行ほどの toolexec でも再現できます。次の minitoolexec は、`"hello, world"` という文字列をコンパイルの直前に書き換えるだけのものです。

```
// package main と import（os、os/exec、path/filepath、strings）は省略

func main() {
	tool, args := os.Args[1], os.Args[2:]

	if filepath.Base(tool) == "compile" {
		for i, a := range args {
			src, err := os.ReadFile(a)
			if !strings.HasSuffix(a, ".go") || err != nil || !strings.Contains(string(src), `"hello, world"`) {
				continue
			}
			// 元のファイルには触れず、書き換えたコピーを作ってパスだけ差し替える
			dir, _ := os.MkdirTemp("", "minitoolexec")
			dst := filepath.Join(dir, filepath.Base(a))
			os.WriteFile(dst, []byte(strings.ReplaceAll(string(src), `"hello, world"`, `"hello, toolexec"`)), 0o644)
			args[i] = dst
		}
	}

	// 本物のツールを実行する
	cmd := exec.Command(tool, args...)
	cmd.Stdin, cmd.Stdout, cmd.Stderr = os.Stdin, os.Stdout, os.Stderr
	if err := cmd.Run(); err != nil {
		os.Exit(1)
	}
}
```

`fmt.Println("hello, world")` だけのプログラムを、minitoolexec を指定してビルドした結果です。

```
$ go build -o hello . && ./hello
hello, world
# -a: ビルドキャッシュにある書き換え前のコンパイル結果を使わせず、コンパイルし直す
$ go build -a -toolexec=minitoolexec -o hello . && ./hello
hello, toolexec
```

ソースファイルは変更していませんが、出力が変わりました。otelc も、これと同じ方法でソースを書き換えています。

## `otelc go build` の流れ

otelc では、`otelc go build` が `-toolexec` を付けた `go build` を実行します。エントリポイントは `setup/setup.go` の `GoBuild` で、次の順で処理が進みます。

```
GoBuild（既定の流れ）
└─ runGoBuildLocked
     ├─ restoreInterruptedBuild   前のビルドが戻し損ねたファイルを元に戻す
     ├─ Setup                     計装する場所を決め、必要なファイルを用意する
     ├─ buildWithToolexec         -toolexec=otelc を付けて go build を実行する
     │                            （コンパイルのたびに otelc が呼ばれ、対象のパッケージならソースを書き換える）
     └─ Cleanup（defer）          ビルド中に書き換えた go.mod などを元に戻す
```

setup で準備をしてから、自分自身を toolexec に指定した `go build` を実行し、最後にクリーンアップします。以降の節で、setup と toolexec の処理を順に説明します。

## setup: 書き換える場所を決める

toolexec は、コンパイラが呼ばれるたびに起動されます。サンプルアプリのビルドでは554回です。そのたびにルールのマッチングのような重い処理をするとビルドが遅くなるため、otelc はビルドの前に1回だけ、どのファイルに何を挿入するかを決めておきます。これが setup です。

まず、ビルドに含まれる全パッケージを調べます。setup の [`listBuildPlan`](https://github.com/open-telemetry/opentelemetry-go-compile-instrumentation/blob/997b7cfc03039891e58803fbbfab43ddf07d3cc1/tool/internal/setup/find.go#L100-L123) は、`go build -a -x -n` を実行します。`-n` を付けると、go コマンドはコマンドを実行せずに、実行するはずのコマンドを表示します。`-a` も付けているので、ビルドキャッシュがあっても全パッケージの `compile` コマンドが表示されます。ここから、どのパッケージがどのソースファイルからコンパイルされるかがわかります。

続いて、ルールを読み込みます。どの計装のルールを使うかは、`otelc pin` が生成する tool ファイル（`otel.instrumentation.go`）からわかります。このファイルは、アプリの依存に合わせて選ばれた計装のパッケージを import しているだけのファイルで、`//go:build tools` が付いているためコンパイルはされません。otelc はこの import をたどって、各パッケージの `otelc.yaml` を読み込みます。

そのうえで、ルールの `target` とビルドプランのパッケージを突き合わせ、一致したパッケージのソースファイルから `where` に合う宣言（ここでは `serverHandler` の `ServeHTTP`）を探します。結果は `.otelc-build/matched.json` にファイル単位で記録されます。サンプルアプリの主な対応は次のとおりです。

```
$GOROOT/src/net/http/server.go     -> server_hook
$GOROOT/src/database/sql/sql.go    -> hook_db_query_context など関数のルール21個、構造体のルール4個
```

あわせて、計装の対象になるパッケージだけを並べた `compile_index.json` も作ります。toolexec は、コンパイルのたびにこの一覧を見て、書き換えが必要なパッケージかどうかを判定します。サンプルアプリでは次の9パッケージでした。

```
database/sql, go.opentelemetry.io/otel/sdk/trace, go.opentelemetry.io/otel/trace, log,
main, net/http, os, os/signal, runtime
```

## setup: フックのパッケージをビルドに含める

setup では、もう1つ準備が必要です。`BeforeServeHTTP` がある otelc-contrib のパッケージは、アプリのソースのどこからも import されていません。tool ファイルも `//go:build tools` で除外されているため、このままでは go コマンドはこのパッケージをビルドにもリンクにも含めません。

そこで setup は、main パッケージに `otelc.runtime.go` というファイルを一時的に追加します。

```
// This file is generated by the opentelemetry-go-compile-instrumentation tool. DO NOT EDIT.
package main

import _ "go.opentelemetry.io/otelc-contrib/instrumentation/database/sql/otelcsql"
import _ "go.opentelemetry.io/otelc-contrib/instrumentation/go.opentelemetry.io/otel/init"
import _ "go.opentelemetry.io/otelc-contrib/instrumentation/go.opentelemetry.io/otel/sdk/trace/otelctrace"
// ...
import _ "go.opentelemetry.io/otelc-contrib/instrumentation/net/http/otelchttp/server"
import _otel_log "log"
import _otel_debug "runtime/debug"
import _ "unsafe"

// ...
//go:linkname _getstack23 go.opentelemetry.io/otelc-contrib/instrumentation/net/http/otelchttp/server.OtelGetStackImpl
var _getstack23 func() []byte

//go:linkname _printstack23 go.opentelemetry.io/otelc-contrib/instrumentation/net/http/otelchttp/server.OtelPrintStackImpl
var _printstack23 func([]byte)
// ...

func init() {
	// ...
	_getstack23 = _otel_debug.Stack
	_printstack23 = func(bt []byte) { _otel_log.Print(string(bt)) }
	// ...
}
```

前半の blank import によって、go コマンドがフックのパッケージを依存として認識します。後半の `//go:linkname` 付きの変数は、フックが panic したときにスタックトレースを表示する関数を渡すためのものです。

## toolexec: コンパイルごとの処理

setup が終わると、otelc は `-toolexec` を付けた `go build` を実行します。ここからは、コンパイラの代わりに起動された otelc 側の処理です。

コンパイルの呼び出しを受け取ると、[`interceptCompile`](https://github.com/open-telemetry/opentelemetry-go-compile-instrumentation/blob/997b7cfc03039891e58803fbbfab43ddf07d3cc1/tool/internal/instrument/toolexec.go#L271-L315) が、コンパイル中のパッケージが `compile_index.json` にあるかを確認します。なければ、引数を変えずにそのままコンパイラを実行します。サンプルアプリでは、554回のコンパイルのうち書き換えるのは9パッケージだけです。一覧にあるパッケージでは、ルールに一致した関数にコードを挿入し、引数のパスを書き換えたファイルに差し替えてからコンパイラを実行します。

## 4\. 挿入されるコード

toolexec が `net/http` のコンパイルを受け取ると、`serverHandler.ServeHTTP` にコードを挿入します。この章では、挿入されるコードと、そのコードがフックを呼ぶ仕組みを見ていきます。処理は主に `instrument/apply_func.go` と `instrument/trampoline.go` が担当しています。

## 関数の先頭に挿入されるコード

otelc は、フックを直接呼ぶのではなく、間にトランポリン関数を挟みます。トランポリン関数は、対象のパッケージに生成される関数で、フックを呼ぶための準備をします。`insertTJump` のコメントに、関数の先頭に挿入するコードの基本形が書かれています。

```
	// Generate the trampoline-jump-if. The trampoline-jump-if is a conditional
	// jump that jumps to the trampoline function, it looks something like this
	//
	//	if ctx, skip := otel_trampoline_before(&arg); skip {
	//	    otel_trampoline_after(ctx, &retval)
	//	    return ...
	//	} else {
	//	    defer otel_trampoline_after(ctx, &retval)
	//	    ...
	//	}
```

（[`instrument/apply_func.go` の `insertTJump`](https://github.com/open-telemetry/opentelemetry-go-compile-instrumentation/blob/997b7cfc03039891e58803fbbfab43ddf07d3cc1/tool/internal/instrument/apply_func.go#L259-L268)、v1.3.0）

before 側のトランポリン関数を呼び、フックが元の処理をスキップするよう指定した場合は、after 側のトランポリン関数を呼んですぐに return します。それ以外の場合は、after 側のトランポリン関数を `defer` に登録して元の処理を続けます。

これに対して、`serverHandler.ServeHTTP` には実際には次のコードが生成されていました。

```
func (sh serverHandler) ServeHTTP(rw ResponseWriter, req *Request) {
	if hookContext4142668840, _ := OtelBeforeTrampoline_ServeHTTP4142668840(&sh, &rw, &req); false {
	} else {
		defer OtelAfterTrampoline_ServeHTTP4142668840(hookContext4142668840)
	}
	handler := sh.srv.Handler
	// ...（ここから元のコード）
```

基本形と比べると、条件が `false` になり、`then` 側が空になっています。`BeforeServeHTTP` は元の処理をスキップしないので、スキップの分岐が省かれています。

## 引数をポインタで渡す理由

生成された `ServeHTTP` の1行目では、トランポリン関数に引数の値ではなくアドレス（`&sh, &rw, &req`）を渡しています。これは、フックが `SetParam` で引数を差し替えられるようにするためです。before 側のトランポリン関数を見ると、その仕組みがわかります。

```
func OtelBeforeTrampoline_ServeHTTP4142668840(recv0 *serverHandler, param0 *ResponseWriter, param1 **Request) (hookContext *HookContextImpl4142668840, skipCall bool) {
	defer func() {
		if err := recover(); err != nil {
			println("failed to exec Before hook", "BeforeServeHTTP")
			// ...
			fetchStack, printStack := OtelGetStackImpl, OtelPrintStackImpl
			if fetchStack != nil && printStack != nil {
				printStack(fetchStack())
			}
		}
	}()
	hookContext = &HookContextImpl4142668840{}
	hookContext.params = []interface{}{recv0, param0, param1}
	hookContext.funcName = "ServeHTTP"
	hookContext.packageName = "http"
	if otelc_hook_719864357_BeforeServeHTTP != nil {
		otelc_hook_719864357_BeforeServeHTTP(hookContext, *recv0, *param0, *param1)
	}
	return hookContext, hookContext.skipCall
}
```

トランポリン関数は、受け取った引数のポインタを `HookContextImpl` の `params` に保存してから、フックを呼んでいます。フックの中で `SetParam` を呼ぶと、生成された次のコードが実行されます。

```
func (c *HookContextImpl4142668840) SetParam(idx int, val interface{}) {
	switch idx {
	// ...
	case 2:
		if val == nil {
			*(c.params[2].(**Request)) = *new(*Request)
		} else {
			*(c.params[2].(**Request)) = val.(*Request)
		}
	}
}
```

保存したポインタを通して、`ServeHTTP` の引数 `req` に直接書き戻しています。そのため、トランポリン関数から戻った時点で、`ServeHTTP` の `req` は span を含む新しいリクエストに置き換わっています。続く `handler.ServeHTTP(rw, req)` でハンドラに渡される `r.Context()` に span が含まれるのはこのためです。サンプルアプリの `getUser` はこの `r.Context()` を `QueryRowContext` に渡しているので、`database/sql` の計装（otelcsql）が作る DB の span は、サーバーの span の子になります。

`**Request` のような具体的な型で書き戻せるのは、`HookContextImpl` の型と実装が、フックを挿入する関数ごとにテンプレートから生成されるためです。

戻り値も同様です。`collectReturnValues` は名前のない戻り値に `_unnamedRetVal_<ハッシュ>_<番号>` という名前を付け、そのアドレスを after 側のトランポリン関数に渡します。たとえば、otelcsql がフックを挿入する `database/sql` の `(*DB).QueryContext` は、次のようにシグネチャが書き換えられていました。

```
func (db *DB) QueryContext(ctx context.Context, query string, args ...any) (_unnamedRetVal_2077021273_0 *Rows, _unnamedRetVal_2077021273_1 error) {
```

## linkname でフックとつなぐ

次に、トランポリン関数からフックを呼ぶ部分を見ます。`net/http` は otelc-contrib のパッケージを import していないので、`BeforeServeHTTP` を直接呼ぶことはできません。そこで、トランポリン関数の最後では `otelc_hook_719864357_BeforeServeHTTP` という関数を呼んでいます。この関数は、`net/http` の中で次のように宣言されています。

```
//go:linkname otelc_hook_719864357_BeforeServeHTTP go.opentelemetry.io/otelc-contrib/instrumentation/net/http/otelchttp/server.BeforeServeHTTP
func otelc_hook_719864357_BeforeServeHTTP(hookContext OtelHookContext, recv0 interface{}, param0 ResponseWriter, param1 *Request)
```

ボディのない関数宣言に `//go:linkname` を付け、otelc-contrib の `BeforeServeHTTP` に紐づけています。import していなくても、リンク時にこの名前が otelc-contrib の関数に解決されます。解決できるのは、setup が `otelc.runtime.go` の blank import で、フックのパッケージをビルドに含めているからです。実際に `go tool nm` でバイナリを見ると、`net/http.OtelBeforeTrampoline_ServeHTTP4142668840` と otelc-contrib の `server.BeforeServeHTTP` は存在しますが、`otelc_hook_` で始まるシンボルはありませんでした。

ただし、linkname で紐づけた関数の型が合っているかは、コンパイラには確かめられません。そこで otelc は、コードを生成する前にフックの引数の数を検査し、合わない場合はエラーでビルドを止めます。

## line ディレクティブ

最後に、行番号の扱いです。生成したコードを元のファイルに混ぜると、そのままではスタックトレースやデバッガの行番号がずれます。`instrument/line_directives.go` は、生成したコードの前後に line ディレクティブを入れてこれを防いでいます。

効果はバイナリで確認できます。`go tool objdump` で `serverHandler.ServeHTTP` の命令を見ると、140命令のうち14命令が `<generated>` という名前のファイルに、残りが `server.go` に属していました。

## 5\. コスト

最後に、otelc を使うことで増えるコストを見ておきます。

まず、ビルドのコストです。`otelc.runtime.go` の blank import で依存が広がるため、コンパイルとリンクの対象が増えます。

構成

ビルド時間（`-a`）

サイズ

コンパイルされたパッケージ数

計装なし

7秒

14.87MB

244

otelc

14秒

33.60MB

554

増えた310パッケージのうち約4分の3は、OTel の exporter、gRPC、protobuf など、OTLP でデータを送るための依存でした。

実行時にもコストがあります。トランポリン関数に引数のアドレスを渡し、それを `[]interface{}` に保存すると、エスケープ解析ではアドレスが関数の外に出ると判断され、引数がヒープに移ります。`-gcflags=net/http=-m -gcflags=database/sql=-m` でエスケープ解析の結果を比較しました。

```
# 計装なし
$GOROOT/src/net/http/server.go:3431:7: leaking param content: sh
$GOROOT/src/net/http/server.go:3431:35: leaking param: rw
$GOROOT/src/net/http/server.go:3431:54: leaking param: req
$GOROOT/src/database/sql/sql.go:1742:7: leaking param: db
$GOROOT/src/database/sql/sql.go:1742:28: leaking param: ctx
$GOROOT/src/database/sql/sql.go:1742:49: leaking param: query
$GOROOT/src/database/sql/sql.go:1742:63: leaking param content: args

# otelc
$GOROOT/src/net/http/server.go:3431: moved to heap: sh
$GOROOT/src/net/http/server.go:3431: moved to heap: rw
$GOROOT/src/net/http/server.go:3431: moved to heap: req
$GOROOT/src/database/sql/sql.go:1742: moved to heap: db
$GOROOT/src/database/sql/sql.go:1742: moved to heap: ctx
$GOROOT/src/database/sql/sql.go:1742: moved to heap: query
$GOROOT/src/database/sql/sql.go:1742: moved to heap: args
$GOROOT/src/database/sql/sql.go:1742: moved to heap: _unnamedRetVal_2077021273_0
$GOROOT/src/database/sql/sql.go:1742: moved to heap: _unnamedRetVal_2077021273_1
```

otelc を使うと、`serverHandler.ServeHTTP` の引数3つと、`(*DB).QueryContext` の引数4つと戻り値2つがヒープに移されていました。`serverHandler.ServeHTTP` の機械語も56命令から140命令に増え、メモリ確保の呼び出しが含まれています。`SetParam` で引数を書き換えられるようにするため、リクエストやクエリごとのアロケーションが増えているということです。性能への実際の影響はベンチマークを取っていないため、ここではヒープに移るという事実だけを示します。

## まとめ

net/http のサーバーと database/sql のクエリの span を題材に、otelc の処理を見てきました。

1.  **ビルドへの割り込み**: `otelc go build` は、setup で書き換える場所を決め、`otelc.runtime.go` でフックのパッケージをビルドに含めます。そのうえで自分自身を `-toolexec` に指定して `go build` を実行し、554回のコンパイルのうち9パッケージだけを書き換えます。
2.  **挿入されるコード**: 対象の関数の先頭に、トランポリン関数を呼ぶコードが挿入されます。引数と戻り値はアドレスで渡され、フックはボディのない関数宣言と linkname で紐づけられます。before フックが差し替えたリクエストの `ctx` にサーバーの span が入るので、ハンドラで実行したクエリの span はその子になります。

冒頭のモジュール境界の話に戻ると、この記事で見た `inject_hooks` は、呼ばれる側の関数本体にトランポリン関数を挿入する方式です。そのため、モジュールの実装側のメソッドに設定すれば、interface 経由で呼ばれてもフックが動きます。一方で、`where` の関数名は1つずつ完全一致で指定する必要があり、フックの引数の数も対象の関数と合わせる必要があります。モジュールの公開メソッドをまとめて計装するには、otelc-contrib の一部の計装と同じように、ルールを生成する仕組みが必要になりそうです。

otelc は、ビルドの仕組みとリンカを利用したコード生成で計装を実現していました。設計上の理由の多くはソースコードのコメントに書かれているので、導入を検討する際は `.otelc-build/` や `-work` の作業ディレクトリと合わせて読んでみることをおすすめします。

## 参考

-   [open-telemetry/opentelemetry-go-compile-instrumentation](https://github.com/open-telemetry/opentelemetry-go-compile-instrumentation)
-   [open-telemetry/opentelemetry-go-compile-contrib](https://github.com/open-telemetry/opentelemetry-go-compile-contrib)
-   [Alibaba, Datadog, and Quesma Join Forces on Go Compile-Time Instrumentation](https://opentelemetry.io/blog/2025/go-compile-time-instrumentation/)