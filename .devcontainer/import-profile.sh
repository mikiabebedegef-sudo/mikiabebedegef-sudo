#!/usr/bin/env bash
set -euo pipefail
umask 077
APP="$HOME/.local/share/job-agent/formwright"
ZIP="${1:-private-profile.zip}"
test -d "$APP/config" || { echo "Run setup first"; exit 1; }
python3 - "$ZIP" "$APP" <<'PY'
import sys, zipfile, pathlib, shutil, datetime
source, app = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
allowed = {"config/profile.json","config/answers.json","resumes/miki-cv.pdf","data/jobs.txt"}
with zipfile.ZipFile(source) as z:
    names=set(z.namelist())
    if names != allowed: raise SystemExit("Unexpected ZIP contents; no files imported.")
    backup=app/"private-backups"/datetime.datetime.now().strftime("%Y%m%d-%H%M%S")
    for name in sorted(allowed):
        dest=app/name
        if dest.exists():
            old=backup/name;old.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(dest,old)
        dest.parent.mkdir(parents=True,exist_ok=True)
        dest.write_bytes(z.read(name))
        dest.chmod(0o600)
print("Imported private files into home directory, outside the cloud starter repository. Review Answers & profile, then click Sync.")
PY
