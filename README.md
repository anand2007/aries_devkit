# ArIES DevKit

A small collection of Bash utility scripts for checking development
environment health and summarizing Git repository status, built as
part of the ArIES IITR Git, GitHub & Bash Scripting assignment.

## Scripts

### `scripts/setup_check.sh`

Checks that your machine is ready for ArIES robotics development:
prints system info, verifies `git`, `python3`, `pip3`, and `ros2` are
installed, and warns if free disk space drops below 5 GB.

Run it with:

```bash
cd scripts
chmod +x setup_check.sh   # only needed once
./setup_check.sh
```

### `scripts/git_summary.sh`

Prints a quick summary of any Git repository: current branch, last
5 commit messages, and the number of uncommitted changes.

Run it with:

```bash
cd scripts
chmod +x git_summary.sh   # only needed once
./git_summary.sh /path/to/repo   # or omit the path to use the current directory
```
