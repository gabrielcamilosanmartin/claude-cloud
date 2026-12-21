# claude-cloud

Preparación de las sesiones de Claude Code en la nube: mis instrucciones generales
(`CLAUDE.md`) y un `setup.sh` que las deja en `~/.claude/CLAUDE.md` e instala `openspec`.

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
