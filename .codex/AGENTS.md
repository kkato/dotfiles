# Global Rules

## 書き方

- 結論ファーストで3行前後。Issue/PR は 1 スクロールで読み切れる長さ
- 和語より熟語・カタカナ語を使い、専門用語は避ける
- 関数名・型名などはそのまま書かない。固有名詞は読み手が日常的に見ているもの（Pod 名・環境変数名・クラスタ名・監視ツール名）だけ
- 証跡や調査結果はコメントを折りたたむ

## PR / Issue

- Why / What 形式。Why は 2-3 文、What は 1 項目 1 行
- 関連 Issue は `- https://github.com/org/repo/issues/123` の形式で書く
- 背景や設計は Issue 側に書き、PR からはリンクで参照する
- 既存コメントは最新本文を取得して差分だけ直す。他人のコメントは上書きしない

## Git

- ブランチはデフォルトブランチから切り、名前は `kkato/<name>`

## 環境

- リポジトリは ghq 管理（`~/ghq/github.com/<org>/<repo>`）。clone せずこのパスを使う
- Claude / Codex の設定は `~/ghq/github.com/kkato/dotfiles` で管理する。plugin/skill を入れるときも dotfiles 側を編集して commit・push する
