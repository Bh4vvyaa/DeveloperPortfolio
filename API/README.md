# Q3 - API interaction

This folder is for the public GitHub profile fields requested by the assignment and sample JSONPlaceholder posts. `fetch_api_data.sh` will retrieve only the four requested public GitHub fields (`name`, public repository count, followers, and join date) to avoid copying unrelated profile details. The script uses public unauthenticated endpoints; never add a token to this repository.

Run it in Linux after installing `curl` and `jq` if needed:

```bash
./API/fetch_api_data.sh Bh4vvyaa
```

Review the saved JSON before committing. Explain the REST API and the `jq` filter in your own words in `api_summary.md`.
