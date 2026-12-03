#!/usr/bin/env bash
# Capture the Linux commands requested for Q1. Run only in your Linux VM/account.
set -eu

if [ "$(uname -s)" != "Linux" ]; then
  printf 'This evidence script must run in Linux. Detected: %s\n' "$(uname -s)" >&2
  exit 1
fi

SCRIPT_DIR=$(cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(cd -- "$SCRIPT_DIR/.." && pwd)
OUTPUT="$SCRIPT_DIR/commands_output.txt"

if [ ! -d "$REPO_ROOT/.git" ]; then
  printf 'Run this from a cloned DeveloperPortfolio repository.\n' >&2
  exit 1
fi

printf 'Capturing Linux command output to %s\n' "$OUTPUT"
{
  printf 'DeveloperPortfolio - Linux evidence\n'
  printf 'Captured: %s\n\n' "$(date -Is)"
  printf '%s\n' '--- System profile commands ---'
  printf '%s\n' '$ cat /etc/os-release'
  cat /etc/os-release
  printf '\n%s\n' '$ lscpu'
  lscpu
  printf '\n%s\n' '$ free -h'
  free -h
  printf '\n%s\n' '$ lsblk -d -o NAME,SIZE,ROTA,TRAN,MODEL'
  lsblk -d -o NAME,SIZE,ROTA,TRAN,MODEL
  printf '\n%s\n' '$ uname -a'
  uname -a
  printf '\n%s\n' '--- Required command outputs ---'
  printf '\n%s\n' '$ ls -la ~'
  ls -la ~
  printf '\n%s\n' '$ ps aux | head -10'
  ps aux | head -10
  printf '\n%s\n' '$ df -h'
  df -h
  printf '\n%s\n' '$ free -h'
  free -h
} 2>&1 | tee "$OUTPUT"

printf '\nSaved output. Review it for private filenames or identifiers before committing.\n'
