#!/usr/bin/env bash
# Author: DeveloperPortfolio student
# Create a timestamped compressed archive and append a result to the backup log.
set -eu

if [ "$(uname -s)" != "Linux" ]; then
  printf 'Run this script in Linux; detected %s.\n' "$(uname -s)" >&2
  exit 1
fi

if [ "$#" -lt 1 ] || [ -z "${1:-}" ]; then
  printf 'Usage: ./backup.sh <folder>\n' >&2
  exit 1
fi

SOURCE_FOLDER=$1
if [ ! -d "$SOURCE_FOLDER" ]; then
  printf 'Error: folder not found: %s\n' "$SOURCE_FOLDER" >&2
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

if ! tar -czf "$ARCHIVE" -C "$SOURCE_FOLDER" .; then
  printf 'Error: could not create backup for %s\n' "$SOURCE_FOLDER" >&2
  exit 1
fi

SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')
LOG_TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
printf '%s | SUCCESS | %s (%s)\n' "$LOG_TIMESTAMP" "$(basename "$ARCHIVE")" "$SIZE" >> "$BACKUP_DIR/backup.log"
printf 'Backup created: %s (%s)\n' "$ARCHIVE" "$SIZE"
