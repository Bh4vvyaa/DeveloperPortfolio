#!/usr/bin/env bash
# Fetch only the public fields needed for the API assignment.
set -eu

SCRIPT_DIR=$(cd -- "$(dirname -- "$0")" && pwd)
command -v curl >/dev/null 2>&1 || { printf 'Please install curl.\n' >&2; exit 1; }
command -v jq >/dev/null 2>&1 || { printf 'Please install jq.\n' >&2; exit 1; }

curl -fsS 'https://api.github.com/users/Bh4vvyaa' \
  | jq '{name, public_repos, followers, created_at}' > "$SCRIPT_DIR/github_profile.json"
curl -fsS 'https://jsonplaceholder.typicode.com/posts' \
  | jq '.' > "$SCRIPT_DIR/sample_posts.json"
printf 'GitHub profile fields saved to API/github_profile.json\n'
printf 'JSONPlaceholder posts saved to API/sample_posts.json\n'
printf 'Post count: '
jq 'length' "$SCRIPT_DIR/sample_posts.json"
