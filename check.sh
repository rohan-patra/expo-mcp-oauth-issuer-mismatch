#!/usr/bin/env bash
set -euo pipefail

as_json="$(curl -sS https://mcp.expo.dev/.well-known/oauth-authorization-server)"
pr_json="$(curl -sS https://mcp.expo.dev/.well-known/oauth-protected-resource)"

issuer="$(python3 -c 'import json,sys; print(json.load(sys.stdin)["issuer"])' <<<"$as_json")"
auth_server="$(python3 -c 'import json,sys; print(json.load(sys.stdin)["authorization_servers"][0])' <<<"$pr_json")"

echo "issuer: $issuer"
echo "authorization_servers[0]: $auth_server"

if [[ "$issuer" == "$auth_server" ]]; then
  echo "OK: issuer matches authorization_servers[0]"
  exit 0
fi

echo "FAIL: RFC 8414 §3.3 issuer mismatch (trailing slash)"
exit 1
