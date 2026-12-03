# Q3 - API interaction

This folder contains public profile fields requested by the assignment and sample JSONPlaceholder posts. `fetch_api_data.sh` retrieves only the four requested public GitHub fields (`name`, public repository count, followers, and join date) to avoid copying unrelated profile details. It uses public unauthenticated endpoints; never add a token to this repository.

Run it in Linux after installing `curl` and `jq` if needed:

```bash
./API/fetch_api_data.sh
```

Review the saved JSON and explain the REST API and `jq` filter in your own words in `api_summary.md`.

The Python summary script reads the saved response without making another network request:

```bash
python3 API/summarize_posts.py
```

The mapped jq extraction is also saved in `github_profile_summary.json`, and the JSONPlaceholder array length is saved in `posts_count.txt` for review.
