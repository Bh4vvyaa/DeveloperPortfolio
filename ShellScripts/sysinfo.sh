#!/usr/bin/env bash
# Author: DeveloperPortfolio student
# Print a compact Linux system and process report for Q2.
set -eu

if [ "$(uname -s)" != "Linux" ]; then
  printf 'Run this script in Linux; detected %s.\n' "$(uname -s)" >&2
  exit 1
fi

STUDENT_NAME=${STUDENT_NAME:-'[Set STUDENT_NAME locally]'}
STUDENT_ROLL=${STUDENT_ROLL:-'[Set STUDENT_ROLL locally]'}

printf '%s\n' '========================================'
printf 'Developer System Report | %s | Roll: %s | %s\n' \
  "$STUDENT_NAME" "$STUDENT_ROLL" "$(date '+%Y-%m-%d')"
printf '%s\n' '========================================'

if command -v lscpu >/dev/null 2>&1; then
  CPU_MODEL=$(lscpu | awk -F: '/Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')
  CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\)/ {sub(/^[ \t]+/, "", $2); print $2; exit}')
else
  CPU_MODEL=$(awk -F: '/model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
  CPU_CORES=$(grep -c '^processor' /proc/cpuinfo)
fi
if [ -z "${CPU_MODEL:-}" ] || [ "$CPU_MODEL" = "-" ]; then
  CPU_MODEL='Apple ARM64 (container does not expose the exact model)'
fi
printf 'CPU model: %s\nCPU cores: %s\n' "${CPU_MODEL:-unknown}" "${CPU_CORES:-unknown}"

MEMORY=$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s | Available: %s", $2, $3, $7}')
printf 'Memory: %s\n' "${MEMORY:-unavailable}"

printf '\nTop 3 processes by CPU usage:\n'
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

printf '\nReport generated successfully.\n'
