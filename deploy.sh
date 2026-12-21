#!/usr/bin/env bash
set -euo pipefail

# 在服务器上执行：将应用文件发布到 Nginx 站点目录
APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WEB_ROOT="/var/www/government-talent-service-system"

cd "$APP_DIR"

# 优先发布构建产物（dist/ 或 build/），否则直接发布仓库根目录
if [ -d dist ] && [ -f dist/index.html ]; then
  SRC_DIR="$APP_DIR/dist"
elif [ -d build ] && [ -f build/index.html ]; then
  SRC_DIR="$APP_DIR/build"
else
  SRC_DIR="$APP_DIR"
fi

mkdir -p "$WEB_ROOT"
rsync -a --delete \
  --exclude '.git' \
  --exclude '.github' \
  --exclude 'deploy.sh' \
  --exclude 'README.md' \
  "$SRC_DIR"/ "$WEB_ROOT"/

echo "[deploy] $(date '+%F %T') 已发布到 $WEB_ROOT"
