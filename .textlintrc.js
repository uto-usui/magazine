'use strict'
// 日本語の校正ルールは手元の別の置き場（TEXTLINT_HOME）にあるものを読み込み、ここでは
// このリポジトリに固有の除外だけを足す。scripts/textlint.sh から実行する。
//
// 先頭の 'use strict' は消さない。textlint は --config で渡したファイルを JSON → YAML → JS の
// 順に読もうとするので、短い JS は YAML として読めてしまい、ルールが空のまま通る。
const path = require('node:path')

const home = process.env.TEXTLINT_HOME
if (!home) {
  throw new Error('TEXTLINT_HOME が未設定です。scripts/textlint.sh から実行してください')
}

const { buildConfig } = require(path.join(home, 'Config/textlint/rules.cjs'))

const config = buildConfig({ article: process.env.TEXTLINT_PROFILE === 'article' })

config.filters.allowlist.allow.push(
  // 紹介している記事のタイトル（リンクの文字列）。他人の文章なので、指摘も --fix もしない
  '/\\[[^\\]]*\\]\\(https?:[^)]*\\)/'
)

module.exports = config
