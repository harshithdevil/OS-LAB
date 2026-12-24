#!/usr/bin/env bash
# Experiment 1: Linux file and directory commands
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK="$ROOT/workspace/experiment1"
mkdir -p "$WORK"
cd "$WORK"

echo "=== Experiment 1: Files and Directories ==="
echo "Working directory: $PWD"
echo

echo "--- pwd ---"
pwd

echo "--- ls ---"
ls

echo "--- ls -l ---"
ls -l

echo "--- ls -a ---"
ls -a

echo "--- ls -h (human-readable sizes; combined with long listing) ---"
ls -lh

echo "--- cd (returns to home directory in this subshell) ---"
(cd ~ && pwd)
echo "--- cd .. ---"
(cd .. && pwd)
echo "--- cd ~ ---"
(cd ~ && pwd)
echo "--- cd / ---"
(cd / && pwd)

echo "--- mkdir OSLab; rmdir Test ---"
mkdir -p OSLab
mkdir -p Test
rmdir Test

echo "--- touch file1.txt ---"
touch file1.txt
printf 'Operating Systems Lab\\nLinux file commands\\n' > file1.txt

echo "--- cp file1.txt file2.txt ---"
cp file1.txt file2.txt

echo "--- mv file2.txt newfile.txt ---"
mv file2.txt newfile.txt

echo "--- rm newfile.txt ---"
rm newfile.txt

echo "--- cat file1.txt ---"
cat file1.txt

echo "--- more file1.txt ---"
if command -v more >/dev/null 2>&1; then
  more file1.txt
else
  echo "The 'more' utility is not installed; displaying file with cat instead."
  cat file1.txt
fi

echo "--- head file1.txt ---"
head file1.txt

echo "--- tail file1.txt ---"
tail file1.txt

echo
echo "Experiment 1 completed. Files are in: $WORK"
