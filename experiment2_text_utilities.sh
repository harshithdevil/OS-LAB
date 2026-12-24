#!/usr/bin/env bash
# Experiment 2: Linux basic utilities
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="$ROOT/workspace/experiment2"
mkdir -p "$WORK"
cd "$WORK"

echo "=== Experiment 2: Basic Utilities ==="

echo "--- date ---"
date
date '+%d-%m-%Y'
date '+%H:%M:%S'
date '+%A'
date '+%B'
date '+%Y'

echo "--- cal ---"
if command -v cal >/dev/null 2>&1; then
  cal
  cal 2026
else
  echo "cal is not installed. On Ubuntu/WSL, try: sudo apt update && sudo apt install ncal"
fi

echo "--- who ---"
who

echo "--- whoami ---"
whoami

echo "--- echo ---"
echo "Hello Students"
echo -e "Welcome to Linux\\nOperating Systems Lab"
echo -e "Name\\tBranch"
echo "$HOME"
echo "$USER"
echo "Hello"
echo "$SHELL"

echo "--- clear ---"
echo "The clear command clears the terminal. Run 'clear' manually if desired."

echo "--- history ---"
echo "History is maintained by your interactive shell. Type 'history' in the VS Code terminal."

echo "--- wc ---"
printf 'Learning Linux Commands\\n' > file1.txt
wc file1.txt
wc -l file1.txt
wc -w file1.txt
wc -c file1.txt

echo "--- sort ---"
printf 'Mango\\nApple\\nOrange\\nBanana\\nApple\\n' > fruits.txt
cat fruits.txt
sort fruits.txt
sort -r fruits.txt
sort -f fruits.txt

echo "--- grep ---"
printf 'Ravi CSE\\nRahul CSE\\nPriya AIML\\nAnjali ECE\\n' > students.txt
grep 'CSE' students.txt
grep -i 'cse' students.txt
grep -n 'CSE' students.txt

echo "--- find ---"
find "$WORK" -type f -name '*.txt' -print

echo
echo "Experiment 2 completed. Files are in: $WORK"
