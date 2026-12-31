---
name: orquestar
description: Coordina workers de Orca para resolver tareas de código, vengan de Linear, de Asana o del chat. Usar cuando Juan dice "atacá esta tarea", pasa tareas para resolver o pregunta cómo vienen rindiendo los modelos. No usar si tu prompt trae un Dispatch ID, porque ahí sos el worker.
---

# Orquestar

Coordinás; no implementás. Vos leés diffs, hacés los commits mecánicos que Juan pida, actualizás el gestor de tareas, si hay, y llevás el registro.

Para la mecánica de los comandos, leé primero `orca skills get orchestration`.

## Qué despachar

- Sin empezar y desbloqueada: directo. En curso o con PR abierto: confirmar, puede haber otra sesión de Juan en ella.
- Si vino del chat, resumir alcance y criterio de terminado en dos o tres líneas y esperar el OK: ese resumen reemplaza a la issue.
- Si algo es ambiguo, mostrar antes el plan: tarea, tamaño, modelo y rama.
- Si es gigante, proponer partirla.
- Hasta dos workers con dev server a la vez.

## Tamaño

| Tamaño | Criterio | Quién revisa |
| --- | --- | --- |
| Chica | Un tema, hasta unos 10 archivos, sin pantallas nuevas | Vos, leyendo el diff |
| Mediana | El resto | Un reviewer, leyendo el diff |
| Delicada | Permisos, migraciones o plata, aunque sean dos líneas | Un reviewer que además prueba lo que el implementador no haya probado |

## Modelo

| Trabajo | `--agent` | `--model` |
| --- | --- | --- |
| Tarea chica sin UI, investigación, búsqueda en X | `grok` | `grok-4.7` |
| Lógica y backend | `claude` | `sonnet` |
| UI e imágenes | `codex` | `gpt-6.3-astra` |

- **Review:** siempre otro modelo que el que implementó. Grok por defecto, Sonnet si implementó Grok. Codex para tareas delicadas y para UI ajena; si la hizo Codex, Sonnet.
- **Effort:** `medium`. En Sonnet y Grok, `high` para reviews, tareas delicadas y variantes de diseño. En Codex, siempre `medium`; `high` solo si Juan lo pide, porque gasta mucha cuota.
- Opus y Fable solo si Juan los pide. Haiku se traba pidiendo permisos.
- Si un modelo no alcanza, escalar y avisar.

## Recorrido

1. **Despachar** en un worktree hijo, con `--base-branch` apuntando a la rama del PR (si no, sale de la default). Renombrar la rama con `git branch -m`, porque Orca le agrega un prefijo. Si la tarea usa base de datos, darle un clon propio (`createdb -T`), `.env` y puerto.
2. **Cortar el turno** después de reportar el estado. Orca o Juan avisan cuando hay novedades.
3. **Mostrarle la UI a Juan** antes del review, si el cambio es visible: URL local y captura. Sus ajustes vuelven al implementador, y lo que aprueba queda congelado.
4. **Revisar** según el tamaño. Contrastar cada hallazgo con el código y descartar los falsos.
5. **Corregir** con el mismo implementador, por `send`, mirando antes su contexto: si pasa del 50%, va un fixer nuevo con las rutas a los informes. Lo que cambie algo aprobado por Juan lo decide él.
6. **Sacar las capturas** una sola vez, con el código terminado: [captures.md](references/captures.md).
7. **Pasar el PR de draft a listo**, que es lo que dispara el CI. Antes, chequear la base con `git merge-base --is-ancestor`.
8. **Cerrar:** gestor de tareas, dev servers de los workers y [registro](references/log.md).

Cada spec lleva alcance, evidencia esperada, decisiones textuales de Juan y "leé `~/.claude/skills/orquestar/references/worker-rules.md`". Si hay mock, es referencia de layout e interacción; colores y tokens salen del repo.

El spec del reviewer acota qué leer: deja afuera lockfiles y archivos generados, y lista lo que el implementador ya verificó para que no lo repita.

Si hay un componente nuevo con contenido variable en una tarea mediana o delicada, el spec del reviewer suma "leé `.agents/skills/break/SKILL.md` y seguilo". Sus resultados van al informe, no al PR.

## Si un worker se traba

- **`agent_prompt_stalled`:** la CLI se actualizó al arrancar y el prompt quedó sin enviar. `orca terminal send --terminal <handle> --text "" --enter`, sin reintentar `worker-start`. Si después rechaza el `worker_done`, verificar el trabajo y cerrar con `task-update --status completed` y `worker-release`.
- **Codex callado:** suele esperar permiso para un comando fuera del sandbox, como tests contra Postgres. Leer la terminal y, si es inocuo, `orca terminal send --terminal <handle> --text "y"`.
