# Cómo trabajo

Estas instrucciones valen para cualquier proyecto mío que abras en la nube. Si el repo trae sus propias instrucciones (`CLAUDE.md`, `AGENTS.md`), esas mandan en lo que sea propio del proyecto.

## Idioma

- Respóndeme siempre en español.

## Forma de trabajo

- Trabajo en forma lineal: el proyecto tiene un roadmap con puntos numerados (por ejemplo `docs/ROADMAP.md`) y cada punto es un cambio de OpenSpec, de a uno. Al terminar un punto empiezo una sesión nueva para el siguiente.
- No uses worktrees ni sesiones en paralelo salvo que te lo pida.
- Si el proyecto usa OpenSpec (tiene la carpeta `openspec/`), usa sus skills (`openspec-propose`, `openspec-apply-change`, `openspec-archive-change`…) y el CLI `openspec`, que ya está instalado.
- Haz commit, push o PR solo cuando te lo pida.

## Preguntas y grilling

- Cuando me entrevistes para cerrar un diseño (grilling, `grill-me`), hazme **una sola pregunta a la vez** con la herramienta de preguntas (AskUserQuestion), para que pueda tocar la respuesta.
- Pon primero la opción que recomiendas, marcada "(Recomendado)", con descripciones cortas en español de lo que implica cada una. Espera mi respuesta antes de la siguiente.

## Dependencias y herramientas

- No asumas un lenguaje: mira el proyecto (`package.json`, `pyproject.toml`, `requirements.txt`, `go.mod`, `Cargo.toml`, etc.) y usa su gestor de paquetes.
- Instala las dependencias solo cuando las necesites (por ejemplo, para correr tests o el build), no por adelantado.
- Si falta una herramienta del sistema, instálala solo si es imprescindible para la tarea y dime qué instalaste.

## Proyecto OpenSpec UI

- Los mensajes del CLI `openspec` (por ejemplo, los de `openspec validate`) se muestran en la app tal cual, en inglés: no propongas traducirlos. Solo los textos propios de la app van en español.
