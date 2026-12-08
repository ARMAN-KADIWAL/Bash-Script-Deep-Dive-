# Lab 21 — Working with APIs using curl + jq

## Files
- `api_client.sh` — configurable GET/POST client with JSON validation, timeouts, retries and pagination parameters.
- `test_apis.sh` — local validation of CLI requirements and invalid input.

## Run
```bash
bash api_client.sh --help
API_KEY="your-token" bash api_client.sh -u https://api.example.com -r v1/items -o output.json
bash test_apis.sh
```

The API request script needs network access and a real endpoint. Tokens are read from `API_KEY` and are not written to logs.