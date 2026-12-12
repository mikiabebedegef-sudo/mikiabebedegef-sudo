#!/usr/bin/env bash
set -euo pipefail
umask 077
ROOT="$HOME/.local/share/job-agent"
APP="$ROOT/formwright"
mkdir -p "$ROOT"
if [ ! -d "$APP/.git" ]; then
  git clone https://github.com/KshitijBharambe/Formwright.git "$APP"
  git -C "$APP" checkout --detach e0fcdd49482089b1b228e7f353f84200bd418922
fi
cd "$APP"
git config push.default nothing
npm ci
npx playwright install --with-deps chromium
npm run setup
npm run check
npm run build
touch "$ROOT/setup-ok"
echo "Formwright installed. Keep all private profile files out of the Git repository."
