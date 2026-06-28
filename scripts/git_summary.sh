#!/usr/bin/env bash
# git_summary.sh
# Prints a quick summary of a Git repository.
#
# Usage: ./git_summary.sh [path-to-repo]
# If no path is given, defaults to the current directory.

# 1. Accept one argument, default to current directory
REPO_PATH="${1:-.}"

# 2. Check the path contains a .git folder
if [ ! -d "$REPO_PATH/.git" ]; then
    echo "Error: '$REPO_PATH' is not a Git repository (no .git folder found)."
    exit 1
fi

cd "$REPO_PATH" || exit 1

# 3. Print branch, last 5 commits, and uncommitted change count
echo '--- Git Summary ---'
echo "Repo path     : $(pwd)"

BRANCH=$(git branch --show-current)
echo "Current branch: $BRANCH"

echo ''
echo 'Last 5 commits:'
git log --oneline -5

echo ''
CHANGES=$(git status --short | wc -l)
echo "Uncommitted changes: $CHANGES"

TOTAL_COMMITS=$(git rev-list --count HEAD)
echo "Total commits      : $TOTAL_COMMITS"

# 4. Footer
echo ''
echo 'Done.'
