#!/usr/bin/env bash
set -euo pipefail
umask 077
ROOT="$HOME/.local/share/job-agent"
APP="$ROOT/formwright"
if [ ! -f "$ROOT/setup-ok" ]; then
  echo "Setup incomplete; run bash .devcontainer/setup-job-agent.sh"; exit 1
fi
cd "$APP"
export DISPLAY="${DISPLAY:-:1}"
if ! curl -fsS --noproxy '*' http://127.0.0.1:4318/ >/dev/null 2>&1; then
  nohup node dist/dashboard.js >"$ROOT/dashboard.log" 2>&1 </dev/null &
fi
for i in $(seq 1 30); do
  if curl -fsS --noproxy '*' http://127.0.0.1:4318/ >/dev/null 2>&1; then break; fi
  sleep 1
done
curl -fsS --noproxy '*' http://127.0.0.1:4318/ >/dev/null
if ! pgrep -f 'job-agent-dashboard-viewer.mjs' >/dev/null; then
  cat > "$APP/job-agent-dashboard-viewer.mjs" <<'EOF'
import { chromium } from "playwright";
import os from "node:os";
import path from "node:path";
const context = await chromium.launchPersistentContext(path.join(os.homedir(), ".cache/job-agent-dashboard"), {headless:false, viewport:null});
const page = context.pages()[0] || await context.newPage();
await page.goto("http://127.0.0.1:4318/");
await new Promise(resolve => context.once("close", resolve));
EOF
  nohup node "$APP/job-agent-dashboard-viewer.mjs" >"$ROOT/viewer.log" 2>&1 </dev/null &
fi
echo "Open only the PRIVATE forwarded port 6080. Default desktop password: vscode. Dashboard: localhost:4318 inside the remote desktop."
