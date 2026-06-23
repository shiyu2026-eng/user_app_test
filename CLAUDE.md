## コードレビュー
/code-reviewコマンドの結果は必ず日本語で出力する
commentオプションが指定された/code-reviewスキルを実行する際は以下の制約に従う
- リポジトリのオーナー名・リポジトリ名を取得していない場合は以下のコマンドで事前に取得する
  - `gh repo view --json nameWithOwner -q .nameWithOwner`
- pull requestに対してコメントする場合以下の手順に従う
  - 現在のブランチから他のブランチに向けられたpull requestを取得しPR番号を記憶する
  - 対象のコミットハッシュを`git rev-parse HEAD`コマンドによって取得する
  - 記憶したPR番号を使用してgh apiコマンドで指摘対象の各行に対してレビューコメントを追加する
  - エンドポイントは/reviewsを使用する
    - `gh api repos/{オーナー名・リポジトリ名}/pulls/{PR番号}/reviews`
  - 指摘内容を`./.claude/tmp/review_comments.json`に出力し、`--input`オプションで送信する
  - Githubへの反映に成功した場合`./.claude/tmp/review_comments.json`を削除する