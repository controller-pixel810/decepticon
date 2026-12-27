# Temporal Codespace setup

The Codespace installs:

- Docker-in-Docker
- Node.js 22
- Python 3.13
- `uv`
- the Temporal CLI
- the Temporal Docs MCP server

## Temporal Cloud credentials

Add these repository or organization Codespaces secrets and grant this
repository access:

| Secret | Value |
|---|---|
| `TEMPORAL_NAMESPACE` | Your Temporal Cloud namespace |
| `TEMPORAL_ADDRESS` | Your namespace endpoint, normally `<namespace>.<region>.tmprl.cloud:7233` |
| `TEMPORAL_API_KEY` | Your Temporal Cloud API key |

Do not commit API keys or add them to `devcontainer.json`.

After the Codespace starts, verify the configuration with:

```bash
temporal operator cluster health --address "$TEMPORAL_ADDRESS" \
  --namespace "$TEMPORAL_NAMESPACE" --api-key "$TEMPORAL_API_KEY"
```
