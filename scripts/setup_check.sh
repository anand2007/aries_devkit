#!/usr/bin/env bash
# setup_check.sh
# Checks the dev environment is ready for ArIES robotics work.

echo '===================================='
echo '   ArIES DevKit — Setup Check'
echo '===================================='

# 2. Basic system info
echo "Hostname : $(hostname)"
echo "User     : $USER"
echo "OS       : $(uname -a)"
echo "Date     : $(date)"
echo ''

# 3. Tool check
echo '--- Tool check ---'
for TOOL in git python3 pip3 ros2; do
    if command -v "$TOOL" &>/dev/null; then
        echo "  [OK] $TOOL"
    else
        echo "  [MISSING] $TOOL"
    fi
done
echo ''

# 4. Disk space check (warn if free space on / is less than 5 GB)
FREE_KB=$(df --output=avail / | tail -n 1 | tr -d ' ')
FREE_GB=$((FREE_KB / 1024 / 1024))
echo "--- Disk check ---"
echo "Free space on / : ${FREE_GB} GB"
if [ "$FREE_GB" -lt 5 ]; then
    echo "  [LOW DISK] Less than 5 GB free!"
else
    echo "  [OK] Disk space sufficient"
fi
echo ''

# 5. Footer
echo '===================================='
echo '   Setup check complete.'
echo '===================================='
