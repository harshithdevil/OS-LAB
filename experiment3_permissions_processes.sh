#!/usr/bin/env bash
# Experiment 3: Permissions and process commands
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="$ROOT/workspace/experiment3"
mkdir -p "$WORK"
cd "$WORK"

echo "=== Experiment 3: Permissions and Processes ==="

echo "--- create sample file and ls -l ---"
printf 'Permission demonstration file\\n' > file.txt
ls -l

echo "--- chmod 755 file.txt ---"
chmod 755 file.txt
ls -l file.txt

echo "--- chown ---"
echo "chown changes a file's owner/group and usually requires sudo."
echo "For safety, this project does not run chown or request administrator privileges."
echo "Example syntax only: sudo chown YOUR_USERNAME file.txt"

echo "--- whoami ---"
whoami

echo "--- id ---"
id

echo "--- groups ---"
groups

echo "--- ps ---"
ps

echo "--- ps -e (all processes) ---"
ps -e | head -n 15

echo "--- ps -ef (full-format process listing, first 15 lines) ---"
ps -ef | head -n 15

echo "--- ps aux (BSD-style process listing, first 15 lines) ---"
ps aux | head -n 15

echo "--- top ---"
if [ -t 0 ] && command -v top >/dev/null 2>&1; then
  echo "Starting top; press q to exit."
  top
else
  echo "Run 'top' in an interactive terminal to view live processes (press q to exit)."
fi

echo
echo "=== Interactive job control ==="
echo "Run these commands manually in the VS Code terminal:"
echo "  sleep 300"
echo "  Press Ctrl+Z to suspend it"
echo "  jobs -l"
echo "  bg %1"
echo "  jobs"
echo "  fg %1"
echo "  Press Ctrl+C to stop it"
echo
echo "The job number may differ; use the number shown by your own 'jobs' command."
echo "Experiment 3 completed. Sample file is in: $WORK"
