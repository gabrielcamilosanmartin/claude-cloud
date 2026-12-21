#!/usr/bin/env bash
# Prepara una máquina de la nube de Claude Code: deja las instrucciones generales en
# ~/.claude/CLAUDE.md, las skills de skills/ en ~/.claude/skills/ e instala el CLI de openspec. No depende del lenguaje del proyecto.
#
# Uso (script del entorno en claude.ai):
#   git clone -q --depth 1 https://github.com/gabrielcamilosanmartin/claude-cloud.git /tmp/claude-cloud
#   bash /tmp/claude-cloud/setup.sh
#
# El repo es público a propósito: el script de configuración del entorno no recibe
# variables ni secretos, y la API de GitHub sin token se corta por límite de pedidos.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="$HOME/.claude"

mkdir -p "$dest"
cp "$here/CLAUDE.md" "$dest/CLAUDE.md"
echo "claude-cloud: instrucciones en $dest/CLAUDE.md ($(git -C "$here" rev-parse --short HEAD 2>/dev/null || echo local))"

# Skills personales: cada carpeta de skills/ con un SKILL.md va a ~/.claude/skills/<nombre>.
installed=()
for skill in "$here"/skills/*/; do
  [ -f "$skill/SKILL.md" ] || continue
  name="$(basename "$skill")"
  rm -rf "$dest/skills/$name"
  mkdir -p "$dest/skills"
  cp -r "$skill" "$dest/skills/$name"
  installed+=("$name")
done
if [ ${#installed[@]} -gt 0 ]; then echo "claude-cloud: skills en $dest/skills: ${installed[*]}"; fi

if command -v openspec >/dev/null 2>&1; then
  echo "claude-cloud: openspec ya está instalado ($(openspec --version 2>/dev/null || echo '?'))"
elif command -v npm >/dev/null 2>&1; then
  if npm install -g @fission-ai/openspec >/dev/null 2>&1; then
    echo "claude-cloud: openspec instalado ($(openspec --version 2>/dev/null || echo '?'))"
  else
    echo "claude-cloud: AVISO: no se pudo instalar openspec con npm" >&2
  fi
else
  echo "claude-cloud: AVISO: no hay npm; openspec no se instaló" >&2
fi
