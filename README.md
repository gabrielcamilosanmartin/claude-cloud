# claude-cloud

Preparación de las sesiones de Claude Code en la nube: mis instrucciones generales
(`CLAUDE.md`), skills personales (`skills/`) y un `setup.sh` que deja todo en `~/.claude/`
e instala `openspec`.

Script de configuración del entorno en claude.ai:

```bash
#!/bin/bash
set -euo pipefail
git clone -q --depth 1 https://github.com/gabrielcamilosanmartin/claude-cloud.git /tmp/claude-cloud
bash /tmp/claude-cloud/setup.sh
```

Lo usa [OpenSpec UI](https://github.com/gabrielcamilosanmartin/openspec-ui) (botón Encender).
Es público a propósito: no contiene nada secreto, y el script de configuración del entorno
no recibe variables ni secretos para leer un repo privado.

## Skills

Cada carpeta de `skills/` con un `SKILL.md` se instala en `~/.claude/skills/` y queda disponible
en todas las sesiones del entorno, en cualquier repo.

- `grilling` y `grill-me`: de [mattpocock/skills](https://github.com/mattpocock/skills)
  (commit `dc4eb4d`), con licencia MIT; ver `skills/LICENSE-mattpocock-skills`.
