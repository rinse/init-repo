# Git Init Repo

新しい Git リポジトリを対話形式でセットアップし、GitHub に公開するまでを一括で行うスクリプトです。

## できること

1. ローカルでリポジトリを初期化（`main` ブランチ）
2. git プロファイルを選択して切り替え
3. Claude と壁打ちしながら、または直接 README.md を作成
4. GitHub にリポジトリを作成してプッシュ

## 使い方

```bash
./init-repo.sh <リポジトリ名>
```

### 実行例

```bash
./init-repo.sh my-project
```

### 対話の流れ

1. **プロファイル選択** — `git profile list` で取得したプロファイル一覧から選択します。
2. **README.md の作成**
   - `[1] Claude と壁打ちする` — Claude を起動してリポジトリの説明作成を支援させます。
   - `[2] 直接編集する` — `$EDITOR`（未設定時は `vi`）で開きます。
   - `[3] スキップ` — README.md なしで続行します。
3. **可視性の選択** — `private` または `public` を選びます。

## 前提条件

- [`git`](https://git-scm.com/)
- [`gh`](https://cli.github.com/)（GitHub CLI、事前に `gh auth login` 済みであること）
- `git profile` / `git initial-commit` カスタムコマンド
- [`claude`](https://docs.anthropic.com/ja/docs/claude-code)（Claude と壁打ちする場合）
