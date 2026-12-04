#!/bin/sh
# ニュースレター・ピックアップ・Show Notes の日本語を校正する（textlint）。
#
# ルールと辞書はこのリポジトリに置かず、手元の別の置き場にあるものを使う。場所は環境変数
# TEXTLINT_HOME（.env でもよい）で渡す。置き場には node_modules/.bin/textlint、
# Config/textlint/rules.cjs、scripts/textlint-fix.mjs がある前提。
# 見つからないときは何もせず終わる（CI や別の環境で止めないため）。
#
# Usage:
#   scripts/textlint.sh                    変更のある Markdown（newsletters/ podcasts/shownotes/）を校正
#   scripts/textlint.sh <path>...          パスを指定して校正（ファイルでもディレクトリでも可）
#   scripts/textlint.sh --article <path>   記事向けのルールセット（漢字をひらく・語彙）で校正
#   scripts/textlint.sh --fix [<path>...]  自動修正できる指摘を直す
#
# 既定のルールセットは表記の事故・読みやすさ・AI 文体だけを見る。記事向けのほうは
# 「しかし → だけど」のような本人の文体に寄せるルールで、ニュースレターの文体とは合わない。

set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"

if [ -z "${TEXTLINT_HOME:-}" ] && [ -f .env ]; then
	TEXTLINT_HOME=$(sed -n 's/^TEXTLINT_HOME=//p' .env | tail -1)
fi
home=${TEXTLINT_HOME:-}
home=${home%/}

if [ -z "$home" ] || [ ! -x "$home/node_modules/.bin/textlint" ]; then
	echo "校正のルールが見つからないので、校正をスキップしました（TEXTLINT_HOME を確認してください）。" >&2
	exit 0
fi

export TEXTLINT_HOME="$home"
export TEXTLINT_PROFILE=doc
fix=''

for arg in "$@"; do
	shift
	case "$arg" in
		--help | -h)
			sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'
			exit 0
			;;
		--fix) fix=1 ;;
		--article) TEXTLINT_PROFILE=article ;;
		-*)
			echo "unknown option: $arg" >&2
			exit 2
			;;
		*) set -- "$@" "$arg" ;;
	esac
done

if [ $# -eq 0 ]; then
	changed=$(
		{
			git -c core.quotepath=false diff --name-only --diff-filter=ACMR HEAD -- newsletters podcasts/shownotes
			git -c core.quotepath=false ls-files --others --exclude-standard -- newsletters podcasts/shownotes
		} | grep '\.md$' | sort -u
	) || true
	if [ -z "$changed" ]; then
		echo "変更のある Markdown はありません。"
		exit 0
	fi
	# ファイル名に空白を含まない（日時の連番）ので、改行で分ける
	# shellcheck disable=SC2086
	set -- $changed
fi

# 置き場の node_modules からルールを探させる。=で値をつなぐのは、textlint-fix.mjs が
# 値を取るオプションを知らず、空白区切りだと値をファイルとして扱うため
set -- "--rules-base-directory=$home/node_modules" --config "$root/.textlintrc.js" "$@"

if [ -n "$fix" ]; then
	# 置き場の --fix のラッパーを通す。絵文字のある行の置換位置ずれと、「」や > 引用の
	# 書き換えをそこで防いでいる
	exec node "$home/scripts/textlint-fix.mjs" "$@"
fi
exec "$home/node_modules/.bin/textlint" "$@"
