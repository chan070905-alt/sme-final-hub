#!/usr/bin/env bash
# 一键部署「SME 决赛 24 小时协作台」到 GitHub Pages
# 用法：  ./deploy.sh <你的GitHub用户名> [仓库名]
# 示例：  ./deploy.sh zhangsan
#         ./deploy.sh zhangsan sme-hub
set -euo pipefail

USER="${1:-}"
REPO="${2:-sme-final-hub}"

if [ -z "$USER" ]; then
  echo "用法: ./deploy.sh <GitHub用户名> [仓库名]"
  echo "示例: ./deploy.sh zhangsan"
  exit 1
fi

command -v git >/dev/null || { echo "缺少 git，请先安装：https://git-scm.com/"; exit 1; }

cd "$(dirname "$0")"

# 已有 git 仓库则跳过初始化
if [ ! -d .git ]; then
  git init -b main
fi

git add index.html README.md
if git diff --cached --quiet; then
  echo "没有需要提交的改动。"
else
  git commit -m "部署 SME 决赛 24 小时协作台"
fi

# 配置远程（已存在则更新）
if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "https://github.com/$USER/$REPO.git"
else
  git remote add origin "https://github.com/$USER/$REPO.git"
fi

echo "→ 推送到 github.com/$USER/$REPO"
git push -u origin main

cat <<EOF

推送完成 ✅

下一步（只需做一次）：
  1. 打开 https://github.com/$USER/$REPO/settings/pages
  2. Source 选 "Deploy from a branch"，Branch 选 main、目录选 / (root)，点 Save
  3. 等 1–2 分钟，访问 https://$USER.github.io/$REPO/

如果仓库还不存在，先到 https://github.com/new 创建名为 $REPO 的公开仓库
（不要勾选 README / .gitignore，保持空仓库），再重新运行本脚本。

之后每次改完 index.html：
  git add index.html && git commit -m "更新内容" && git push
EOF
