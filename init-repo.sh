#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
    echo "使い方: $0 <リポジトリ名>" >&2
    exit 1
fi

REPO_NAME="$1"

if [[ -e "$REPO_NAME" ]]; then
    echo "エラー: '$REPO_NAME' はすでに存在します。" >&2
    exit 1
fi

mkdir "$REPO_NAME"
cd "$REPO_NAME"

git init -b main

echo ""
echo "使用するプロファイルを選択してください:"
mapfile -t PROFILES < <(git profile list | sed 's/^[* ] //')
for i in "${!PROFILES[@]}"; do
    echo "  [$((i+1))] ${PROFILES[$i]}"
done
read -rp "選択 [1-${#PROFILES[@]}]: " profile_choice

if [[ ! "$profile_choice" =~ ^[0-9]+$ ]] || \
   (( profile_choice < 1 || profile_choice > ${#PROFILES[@]} )); then
    echo "無効な選択です。" >&2
    exit 1
fi

PROFILE="${PROFILES[$((profile_choice-1))]}"
git profile switch "$PROFILE"

git initial-commit

echo ""
echo "README.md の作成方法を選択してください:"
echo "  [1] Claude と壁打ちする"
echo "  [2] 直接編集する"
echo "  [3] スキップ"
read -rp "選択 [1-3]: " readme_choice

case "$readme_choice" in
    1)
        claude "リポジトリ '$REPO_NAME' の README.md の作成を手伝ってください"
        ;;
    2)
        ${EDITOR:-vi} README.md
        ;;
    3)
        ;;
    *)
        echo "無効な選択です。スキップします。" >&2
        ;;
esac

if [[ -f README.md && -s README.md ]]; then
    git add README.md
    git commit -m 'doc: add README.md'
fi

echo ""
echo "リポジトリの可視性を選択してください:"
echo "  [1] private"
echo "  [2] public"
read -rp "選択 [1-2]: " visibility_choice

case "$visibility_choice" in
    1)
        VISIBILITY="--private"
        ;;
    2)
        VISIBILITY="--public"
        ;;
    *)
        echo "無効な選択です。" >&2
        exit 1
        ;;
esac

gh repo create "$REPO_NAME" --source=. --remote=origin --push $VISIBILITY

echo ""
echo "完了: https://github.com/$(gh api user --jq .login)/$REPO_NAME"
