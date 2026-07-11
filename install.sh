#!/usr/bin/env bash
# claude-kit installer
# Uso (desde la raíz de cualquier proyecto):
#   curl -fsSL https://raw.githubusercontent.com/TU_USUARIO/claude-kit/main/install.sh | bash
#
# Descarga los slash commands a .claude/commands/ del proyecto actual.
# Si un comando ya existe, NO lo sobreescribe (para no pisar personalizaciones).

set -euo pipefail

# ⚠️ Cambiá esto por tu usuario/repo de GitHub
REPO="TU_USUARIO/claude-kit"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/commands"

COMMANDS=(
  "security-audit.md"
  "prod-audit.md"
  "legal-audit.md"
  "cost-audit.md"
  "pre-ship.md"
)

TARGET=".claude/commands"
mkdir -p "$TARGET"

echo "📦 Instalando claude-kit en $(pwd)/$TARGET"
echo ""

for cmd in "${COMMANDS[@]}"; do
  if [ -f "$TARGET/$cmd" ]; then
    echo "  ⏭️  $cmd ya existe — no se sobreescribe"
  else
    curl -fsSL "$BASE_URL/$cmd" -o "$TARGET/$cmd"
    echo "  ✅ $cmd"
  fi
done

echo ""
echo "Listo. Comandos disponibles en Claude Code:"
for cmd in "${COMMANDS[@]}"; do
  echo "  /${cmd%.md}"
done
echo ""
echo "Flujo recomendado antes de prod:"
echo "  /cost-audit → /security-audit → /prod-audit → /legal-audit → /pre-ship"
