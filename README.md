# Expo MCP OAuth issuer mismatch

Reproduction for [RFC 8414 §3.3](https://www.rfc-editor.org/rfc/rfc8414#section-3.3) issuer validation against `mcp.expo.dev`.

Protected-resource metadata advertises `authorization_servers: ["https://mcp.expo.dev"]`.
Authorization-server metadata publishes `"issuer": "https://mcp.expo.dev/"`.

Strict MCP OAuth clients abort before login when those strings are not identical.

## Run

```sh
chmod +x check.sh
./check.sh
```

Requires `curl` and `python3`. Exit `1` means the mismatch is still present.
