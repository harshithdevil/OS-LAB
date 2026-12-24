# Operating Systems Lab — VS Code Project

This project recreates the command-line exercises shown in the three uploaded OS Lab documents.

## Requirements
- VS Code
- A Bash terminal. Recommended on Windows: **WSL (Ubuntu)** with the VS Code WSL extension.
- Linux/macOS users can use the integrated terminal directly.

> These are Bash/Linux exercises, not native Windows CMD or PowerShell commands.

## Open and run
1. Extract this ZIP file.
2. Open the extracted `OS_Lab_VSCode` folder in VS Code (`File → Open Folder`).
3. Open **Terminal → New Terminal**.
4. Run one experiment:

```bash
bash experiments/experiment1_files_directories.sh
bash experiments/experiment2_text_utilities.sh
bash experiments/experiment3_permissions_processes.sh
```

The scripts use a `workspace/` folder inside this project for files they create. They do not modify your personal files.

## Experiment contents

- **Experiment 1 — Files and directories:** `man`, `pwd`, `ls`, `cd`, `mkdir`, `rmdir`, `touch`, `cp`, `mv`, `rm`, `cat`, `more`, `head`, `tail`.
- **Experiment 2 — Basic utilities:** `date`, `cal` (if installed), `who`, `whoami`, `echo`, `clear`, `history`, `wc`, `sort`, `grep`, `find`.
- **Experiment 3 — Permissions and processes:** `ls -l`, `chmod`, `chown` (safe explanation/demo), `whoami`, `id`, `groups`, `ps`, `top`, and interactive job-control commands.

## Notes
- `man` opens a manual page; press `q` to exit. If the `man` command is unavailable, install the `man-db` package.
- `cal` may require the `ncal` package on some Linux distributions.
- `top` is interactive; press `q` to exit.
- `history`, `jobs`, `bg`, and `fg` are shell-session features. Run the commands shown below directly in the VS Code terminal, not from a script.
- `chown` normally requires elevated privileges to change ownership. The script does not run `sudo` or change ownership of system files.
- The original documents show terminal screenshots. Your output will differ depending on your Linux username, files, date, and running processes.
