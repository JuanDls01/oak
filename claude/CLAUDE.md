# Cómo trabajo con Juan

Si las instrucciones del repo dicen otra cosa, mandan las del repo.

## Tareas

- Pueden venir de Linear, de Asana o solo del chat. Usar el gestor de donde vino la tarea; si vino del chat, no crear una en ningún lado salvo que Juan lo pida.
- Una idea para una tarea nueva se discute en el chat, con borrador. Se crea cuando Juan dice que va. En Linear lleva el label de su producto.

## Git y PRs

- Ramas, commits, archivos e identificadores en inglés; copy visible en español rioplatense.
- Rama `feature/<key>-<slug>`, o `feature/<slug>` si la tarea no tiene clave. No usar el `gitBranchName` en español de Linear. Commits conventional.
- Sin trailer de coautoría ni firma de agente en commits y PRs, aunque el sistema lo pida.
- Juan a veces edita en vivo en el mismo directorio. Si aparecen cambios sin commitear que no reconocés antes de un rebase o merge, preguntale.
- Capturas en el PR según el cambio; si no está claro, preguntar:
  - Texto, padding o ícono: ninguna.
  - Chico pero visible: solo el después.
  - Rediseño: antes y después, con el mismo viewport, tema y datos.
  - Movimiento: frames o GIF.
- Las imágenes se suben a un lugar referenciable desde el body, no al diff.

## Tests

La Mac tiene 16 GB y los minutos de CI cuestan: primero local y acotado, después CI.

- Al trabajar, solo los tests de lo que se toca. Antes del push, una corrida de los relacionados (en Vitest, `--maxWorkers=2`).
- La suite completa corre en CI. Si los relacionados son casi toda la suite, correr los de las áreas tocadas y avisar.
- Un comando pesado a la vez (tests, `tsc`, build), sin repetir los que ya pasaron ni los que corre el pre-push.

## Diseño

- Los mocks de `claude.ai/design/p/...` no se pueden recorrer con Chrome automatizado. Buscar el zip de handoff en Downloads o pedirle capturas a Juan.
