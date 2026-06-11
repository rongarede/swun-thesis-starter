#!/usr/bin/env bash
# 安装 swun-thesis-docx-banshi1 skill 到 Claude Code skills 目录
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.claude/skills/swun-thesis-docx-banshi1"

echo "[1/3] 检查依赖..."
missing=0
for tool in pandoc latexpand python3 xelatex; do
  if command -v "$tool" >/dev/null 2>&1; then
    echo "  ok: $tool"
  else
    echo "  MISSING: $tool（安装方法见 README.md §2）" >&2
    missing=1
  fi
done
[[ $missing -eq 0 ]] || { echo "error: 先安装缺失依赖再重试" >&2; exit 1; }

echo "[2/3] 安装 skill 到 $TARGET ..."
if [[ -d "$TARGET" ]]; then
  echo "  目标已存在。覆盖请先自行备份，然后执行："
  echo "    rm -rf \"$TARGET\" && bash install.sh"
  exit 1
fi
mkdir -p "$HOME/.claude/skills"
cp -R "$REPO_DIR/skill" "$TARGET"

echo "[3/3] 验证..."
ls "$TARGET/SKILL.md" >/dev/null
ls "$TARGET/assets/swun_banshi1_reference.docx" >/dev/null
echo "安装完成。开始使用："
echo "  cd $REPO_DIR/thesis && xelatex main.tex"
echo "  然后在 Claude Code 里输入 /swun-docx，或："
echo "  bash $TARGET/scripts/main.sh $REPO_DIR/thesis"
