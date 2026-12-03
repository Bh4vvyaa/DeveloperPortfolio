# API Summary

## What is a REST API?
A REST API lets one program request or update information from another service over HTTP. This project uses public GET requests and does not send account credentials.

## HTTP response codes
- **200 OK**: the request succeeded.
- **404 Not Found**: the requested resource does not exist.
- **429 Too Many Requests**: the service is limiting request frequency.
- **5xx**: the service had a server-side problem.

## jq filter used
`jq 'length' sample_posts.json` counts the number of top-level items in the posts array. The fetch script selects only the four required public GitHub fields (`name`, `public_repos`, `followers`, and `created_at`) to avoid saving unrelated profile details.

## Evidence
Run `./API/fetch_api_data.sh` from the repository root. Review the generated JSON and record the post count shown by the script. Rephrase this explanation in your own words before submission, as required by the individual-work instruction.
