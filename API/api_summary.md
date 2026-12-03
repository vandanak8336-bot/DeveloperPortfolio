# API Summary

## What is a REST API?
A REST API allows client applications to communicate with a server over HTTP using standard requests and structured JSON data. It helps apps fetch, create, or update data cleanly across systems.

## HTTP Status Codes
- **200 (OK):** The request succeeded and the server returned the expected response.
- **404 (Not Found):** The requested resource or endpoint does not exist on the server.

## jq Filter Explanation
Filter used:
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json`
- `jq` parses the JSON input.
- `{...}` creates a new JSON object with only the chosen fields (`name`, `public_repos`, `followers`, `created_at`) under clean keys.
