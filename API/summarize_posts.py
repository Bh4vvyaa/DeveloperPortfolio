#!/usr/bin/env python3
"""Print a small summary of the saved JSONPlaceholder posts response."""
import json
from pathlib import Path

posts_path = Path(__file__).with_name("sample_posts.json")
try:
    with posts_path.open(encoding="utf-8") as posts_file:
        posts = json.load(posts_file)
except (OSError, json.JSONDecodeError) as error:
    raise SystemExit(f"Could not read {posts_path.name}: {error}")

if not isinstance(posts, list):
    raise SystemExit("Expected the JSONPlaceholder response to be a list.")

print(f"Post records: {len(posts)}")
if posts:
    first_post = posts[0]
    print(f"First post ID: {first_post.get('id', 'unknown')}")
    print(f"First post title: {first_post.get('title', 'unknown')}")
