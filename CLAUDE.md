# CLAUDE.md

## プロジェクト概要

UX/エンジニアリング系ブログのRSSフィードから記事を自動取得し、Markdown形式で保存するツール。
GitHub Actionsで毎日 JST 09:00 (UTC 00:00) に自動実行される。

## 動作環境

- **Node.js**: v22.15.1 以上 (`.node-version` で指定)
- **pnpm**: v9.14.2 以上 (`packageManager` で固定)
- **TypeScript**: v5.9.3

## コマンド

```bash
pnpm install          # 依存関係インストール
pnpm run build        # TypeScriptビルド (dist/へ出力)
pnpm run type-check   # 型チェックのみ (pre-commit hookで自動実行)
pnpm run lint:text [--article] [--fix] [<path>]  # 日本語の校正（台本の JSON も可。ルールは TEXTLINT_HOME の置き場のものを使い、未設定ならスキップ）
pnpm test             # vitest実行
pnpm test <file>      # 単一テストファイル実行 (例: pnpm test tests/converter.test.ts)
pnpm run fetch-rss    # 記事取得の本番実行
pnpm run send-newsletter <file>  # ニュースレターをメール送信
pnpm run podcast <script> [--dry-run]  # 台本から MP3 を作る（予算を超えるなら止まる）
pnpm run podcast:usage           # 今月の TTS 使用額
pnpm run podcast:check <script>  # 3行まとめの技術名・固有名が台本から抜けていないか
pnpm run podcast:cover <script>  # 号ごとのカバー画像（podcasts/audio/ に書き出し、Release にも置く）
pnpm run podcast:video <script> [--clips] [--only full,a01] [--app <url>] [--force] [--dry-run]  # X 投稿用の MP4（既定は全編の1本。手元の podcasts/video/ に書き出す）
pnpm run podcast:shownotes <script> [--force]  # 号の Show Notes（チャプターの時刻・元記事のリンク）を podcasts/shownotes/ に書き出す
pnpm run podcast:release <script> [--no-video] [--dry-run]  # 号ごとの GitHub Release（タグ podcast-<episode>）に MP3・カバー画像・全編の MP4 を置く。本文は Show Notes
```

## ディレクトリ構成

```
src/
├── index.ts                  # エントリーポイント、メイン処理フロー
├── send-newsletter.ts        # ニュースレター送信CLIエントリーポイント
├── config/
│   ├── loader.ts             # feeds.yml読み込み (loadFeedConfig)
│   ├── schema.ts             # Zodスキーマ定義 (Feed, Category)
│   ├── recipients.ts         # recipients.yml読み込み
│   └── recipients-schema.ts  # 受信者Zodスキーマ定義
├── rss/
│   ├── fetcher.ts            # RssFetcher - rss-parserでフィード取得
│   └── diff.ts               # DiffDetector - 新規/更新記事の検出
├── scraper/
│   ├── extractor.ts          # ContentExtractor - Readabilityで本文抽出
│   ├── converter.ts          # MarkdownConverter - Turndownで変換
│   └── image-downloader.ts   # ImageDownloader - 画像ダウンロード
├── storage/
│   ├── writer.ts             # ArticleWriter - Markdown書き出し
│   └── state.ts              # StateManager - processed.json管理
├── newsletter/
│   ├── index.ts              # ニュースレター送信メインフロー
│   ├── converter.ts          # Markdown→HTML変換 (marked)
│   ├── template.ts           # HTMLメールテンプレート
│   ├── inline-css.ts         # CSSインライン化 (juice)
│   └── sender.ts             # Resendでメール送信
├── podcast/                  # 音声バージョン（Gemini TTS）と予算の判定
└── utils/
    └── logger.ts             # ロガー

tests/                        # vitestテストファイル (tests/*.test.ts)

config/
├── feeds.yml                 # フィード定義 (enabled: true/false/'local' で制御)
├── categories.yml            # カテゴリマスター
├── recipients.yml            # メール受信者設定
└── podcast.yml               # TTS のモデル・声・月の予算・料金表、MP4 を作る talk-lab の設定

state/
├── processed.json            # 処理済み記事のID・ハッシュ (重複排除用、gitで管理)
└── tts-usage.json            # TTS の使用額。`pnpm run podcast` 以外の Gemini 利用は入らない

podcasts/
├── scripts/                  # 音声バージョンの会話台本
├── shownotes/                # 号ごとの Show Notes（Release の本文。手で直してよい）
├── audio/                    # MP3 とカバー画像（git に入れず、号ごとの GitHub Release `podcast-<episode>` に置く）
└── video/                    # X 投稿用の MP4（git に入れない。全編だけ号の Release にも置く）

articles/
└── YYYY-MM-DD/               # 取得日ごとのディレクトリ
    └── <sanitized-title>.md  # Frontmatter付きMarkdown

images/
└── <slug>/                   # 記事ごとの画像
```

## データフロー

```
1. loadFeedConfig()
   └── config/feeds.yml読み込み、enabled: trueのみ抽出

2. RssFetcher.fetchAllFeeds()
   └── 全フィードを並列取得、Promise.allSettledで失敗を許容

3. DiffDetector.detectChanges()
   └── state/processed.jsonと比較、新規記事を抽出

4. 各記事を処理:
   ├── ContentExtractor.extractFromUrl()
   │   └── 失敗時: RSSのcontentをフォールバック
   ├── ImageDownloader.downloadImages()
   ├── MarkdownConverter.createArticle()
   └── ArticleWriter.writeArticle()

5. StateManager.save()
   └── 処理済み記事を保存
```

## 主要な型定義

```typescript
// src/config/schema.ts
interface Feed {
  url: string
  name: string
  category: string
  enabled: boolean | 'local'  // default: true, 'local' = ローカル環境でのみ有効
}

// src/rss/fetcher.ts
interface FeedItem {
  title: string
  link: string
  pubDate: string | null
  author: string | null
  content: string | null  // RSSのcontent、フォールバック用
  feedName: string
  category: string
}

// src/scraper/extractor.ts
interface ExtractedContent {
  title: string
  content: string        // HTML
  textContent: string    // プレーンテキスト
  excerpt: string | null
  byline: string | null
  images: string[]       // 画像URL配列
}

// src/storage/state.ts
interface ProcessedArticle {
  contentHash: string
  processedAt: string
}

interface State {
  processedArticles: Record<string, ProcessedArticle>  // key = article URL
  lastRun: string | null
}
```

## 記事フォーマット

```markdown
---
title: "記事タイトル"
source: "https://example.com/article"
publishedDate: "2026-01-08"
category: "engineering"
feedName: "Feed Name"
author: "著者名"
---

本文（Markdown形式）
```

**重要**:
- ディレクトリの日付 (`articles/YYYY-MM-DD/`) = スクリプト実行日
- `publishedDate` = RSSに記載の元記事公開日

## テストの書き方

```typescript
// tests/*.test.ts
import { describe, it, expect } from 'vitest'
import { TargetClass } from '../src/path/to/module'

describe('TargetClass', () => {
  it('should do something', () => {
    const instance = new TargetClass()
    expect(instance.method()).toBe(expected)
  })
})
```

テストファイルは `tests/` ディレクトリに配置。各モジュールに対応するテストファイルが存在:
- `converter.test.ts`, `extractor.test.ts`, `diff.test.ts`, `state.test.ts`, `writer.test.ts` など

## エラーハンドリング

| 状況 | 対応 |
|------|------|
| フィード取得失敗 | console.errorでログ出力、空配列を返して続行 |
| 404 Not Found | 記事をスキップ |
| 403/その他4xx | RSSのcontentをフォールバックとして使用 |
| Readability抽出失敗 | RSSのcontentがあれば使用、なければスキップ |
| 画像ダウンロード失敗 | スキップして続行 |

## フィード設定 (config/feeds.yml)

```yaml
feeds:
  - url: https://example.com/feed
    name: Example Blog
    category: engineering
    enabled: true  # 常に有効（省略時のデフォルト）

  - url: https://medium.com/feed/example
    name: Medium Example
    category: design
    enabled: false  # 完全に無効化（403エラーなど恒久的な問題）

  - url: https://engineering.mercari.com/blog/feed.xml
    name: Mercari Engineering
    category: engineering
    enabled: local  # ローカル環境でのみ有効（CI環境では無効）
```

### enabled オプション

| 値 | 説明 |
|------|------|
| `true` | 常に有効（デフォルト、省略可能） |
| `false` | 常に無効 |
| `'local'` | ローカル環境でのみ有効、CI環境（GitHub Actions）では無効 |

**`enabled: local` の使用例**:
- Bot対策によりCI環境でのみ取得に失敗するフィード
- ローカルでは正常に取得できるがリモートで403/429エラーが発生するフィード

## GitHub Actions

- **ワークフロー**: `.github/workflows/fetch-rss.yml`
- **スケジュール**: 毎日 JST 09:00 (UTC 00:00)
- **手動実行**: workflow_dispatchで可能
- **自動コミット**: `articles/`, `images/`, `state/` の変更を自動プッシュ

## 配信の自動の流れ

1. GitHub Actions（毎朝 9 時）が新着記事の PR を作る。20 件以上なら自動マージ、未満なら通知が来るので手でマージする
2. Mac の launchd（`com.uto.newsletter-poller`、1 時間ごと）が `scripts/newsletter-poller.sh` でマージを見つけ、Terminal で `/create-newsletter-auto` を実行して push する。push で `send-newsletter.yml` がメールを送る
3. 続けて `scripts/create-podcast.sh` が、`/create-podcast --content-only`（台本・音声・カバー画像）→ `podcast:video` → `podcast:shownotes` → 台本・Show Notes・使用額のコミットと push → `podcast:release` の順に進め、「投稿できます」と通知する
4. 通知が来たら、Release の本文（Show Notes）と全編の MP4 で X に投稿する（ここだけ手で行う）

通知は Moshi に届く（`MOSHI_TOKEN` は `.env`）。途中で止まったときは、止まった手順の名前が通知に入る。

## Git Hooks (lefthook)

- **pre-commit**: `pnpm run type-check` 実行

## TypeScript設定

- **target**: ESNext
- **module**: ESNext
- **strict**: true
- **出力先**: dist/

## 使用ライブラリ

| ライブラリ | 用途 |
|-----------|------|
| rss-parser | RSS/Atomフィード解析 |
| @mozilla/readability | 記事本文抽出 |
| jsdom | DOM解析 |
| turndown | HTML→Markdown変換 |
| axios | HTTP通信 |
| zod | スキーマバリデーション |
| date-fns | 日付処理 |
| marked | Markdown→HTML変換 |
| juice | CSSインライン化 |
| resend | メール送信API |
| dotenv | 環境変数管理 |
| vitest | テスト |
| tsx | TypeScript実行 |
| lefthook | Git hooks管理 |

## よくある作業

### 新しいフィードを追加
1. `config/feeds.yml` にエントリ追加
2. `pnpm run fetch-rss` で動作確認

### フィードを無効化
1. `config/feeds.yml` で `enabled: false` に設定

### テスト追加
1. `tests/<module>.test.ts` にテストケース追加
2. `pnpm test` で確認

### ローカルで記事取得テスト
```bash
pnpm run fetch-rss
# articles/YYYY-MM-DD/ に記事が保存される
```

### ニュースレターをメール送信
```bash
# 環境変数の設定（初回のみ）
cp .env.example .env
# .envファイルを編集してRESEND_API_KEYを設定

# ニュースレター送信
pnpm run send-newsletter newsletters/YYYY-MM-DD-HHmmss.md
```

## ニュースレター送信機能

### 概要

Markdownで作成したニュースレターをHTMLメールに変換して送信する機能。

### 処理フロー

```
1. loadNewsletterMarkdown(filePath)
   └── Markdownファイル読み込み

2. prepareNewsletterHtml(markdown)
   ├── convertMarkdownToHtml() - marked でHTML変換
   ├── wrapWithTemplate() - HTMLテンプレート適用
   └── inlineCss() - juice でCSS埋め込み

3. sendNewsletter(recipients, html)
   └── Resend API でメール送信
```

### 受信者設定 (config/recipients.yml)

```yaml
recipients:
  - email: user@example.com
    name: User Name
    enabled: true  # falseで無効化
```

### 環境変数

`.env` ファイルに以下を設定:

```
RESEND_API_KEY=re_xxxxxxxx
```

### メール仕様

- **送信元**: `onboarding@resend.dev` (Resend共有ドメイン)
- **返信先**: `nattyanoranged@gmail.com`
- **件名**: デフォルトは「UXエンジニアリング ニュースレター」

### Claude Code コマンド

- `/create-newsletter` - ニュースレター作成
- `/send-newsletter <file>` - メール送信
- `/create-podcast [file]` - 音声バージョン（MP3）と X 投稿用の MP4 の作成
