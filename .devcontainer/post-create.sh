#!/usr/bin/env bash
set -euo pipefail

curl -LsSf https://astral.sh/uv/install.sh | sh

curl -LsSf https://temporal.download/cli.sh | sh

mkdir -p "$HOME/.config/temporal"

for variable in TEMPORAL_API_KEY TEMPORAL_NAMESPACE TEMPORAL_ADDRESS; do
  if [[ -z "${!variable:-}" ]]; then
    printf 'Temporal setup: %s is not configured. Add it as a Codespaces secret.\n' "$variable"
  fi
done

if [[ -x "$HOME/.temporalio/bin/temporal" ]]; then
  "$HOME/.temporalio/bin/temporal" --help >/dev/null
fi
