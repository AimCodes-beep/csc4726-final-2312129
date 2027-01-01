#!/bin/bash
# Usage: sudo ./backup.sh team     (for example: sudo ./backup.sh sales129)

if [ $# -eq 0 ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

team="$1"
src="/srv/$team"

if [ ! -d "$src" ]; then
    echo "$src does not exist"
    exit 1
fi

dest="/srv/backups/${team}_$(date +%F).tar.gz"
tar -czf "$dest" "$src"
echo "Backup saved to $dest"
exit 0
