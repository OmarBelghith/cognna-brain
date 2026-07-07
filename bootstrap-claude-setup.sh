#!/usr/bin/env bash
# Bootstrap Omar's Claude Code setup on a new machine.
# Installs the plugin set, registers this folder as the default bedrock vault,
# and (optionally) installs the graphify/docling ingestion dependencies.
set -euo pipefail

VAULT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing Claude Code plugins (user scope)"
claude plugin marketplace add anthropics/claude-plugins-official 2>/dev/null || true
claude plugin install superpowers@claude-plugins-official 2>/dev/null || true
claude plugin install atlassian@claude-plugins-official 2>/dev/null || true

claude plugin marketplace add multica-ai/andrej-karpathy-skills 2>/dev/null || true
claude plugin install andrej-karpathy-skills@karpathy-skills 2>/dev/null || true

claude plugin marketplace add iurykrieger/claude-bedrock 2>/dev/null || true
claude plugin install bedrock@claude-bedrock 2>/dev/null || true

echo "==> Registering vault in bedrock global registry"
BEDROCK_DIR="$(ls -d "$HOME"/.claude/plugins/cache/claude-bedrock/bedrock/*/ 2>/dev/null | sort -V | tail -1)"
if [ -n "$BEDROCK_DIR" ]; then
  cat > "${BEDROCK_DIR}vaults.json" <<EOF
{
  "vaults": [
    {
      "name": "cognna",
      "path": "${VAULT_DIR}",
      "default": true
    }
  ]
}
EOF
  echo "    Registered '${VAULT_DIR}' as default vault 'cognna'"
else
  echo "    WARNING: bedrock plugin dir not found — run /bedrock:setup manually to register"
fi

echo "==> Ingestion dependencies (needed only for /bedrock:learn)"
if [ "${INSTALL_DEPS:-0}" = "1" ]; then
  command -v pipx >/dev/null 2>&1 || { echo "pipx missing — install via 'brew install pipx'"; exit 1; }
  pipx install graphifyy || true
  # docling: pyarrow lacks wheels on some Python versions — fall back to 3.12 if default fails.
  pipx install docling || pipx install docling --python "$(command -v python3.12 || echo /usr/local/opt/python@3.12/bin/python3.12)" --force || true
  # Intel Macs only: torch is capped at 2.2.2 there, which needs numpy<2.
  if [ "$(uname -sm)" = "Darwin x86_64" ]; then pipx inject docling "numpy<2" --force || true; fi
  (cd "$VAULT_DIR" && graphify install) || true
else
  echo "    Skipped. Re-run with INSTALL_DEPS=1 ./bootstrap-claude-setup.sh to install graphifyy + docling."
fi

echo "==> Done. Restart Claude Code sessions to pick up the plugins."
