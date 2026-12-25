# Registro de modelos

Una línea por worker en `~/.claude/agent-log/tasks.jsonl`, al cerrar la tarea. Es privado.

```json
{"date":"2026-12-28","repo":"mi-repo","task":"ABC-123","role":"implementer","model":"sonnet","effort":"medium","type":"backend","size":"mediana","ci_first_try":true,"real_issues":1,"false_findings":null,"model_rounds":1,"juan_rounds":0,"unblocks":0,"juan_score":3,"post_merge_bugs":0}
```

- `task`: la clave en Linear o Asana; si vino del chat, el nombre de la rama.
- `type`: `backend`, `ui`, `mixed` o `research`.
- `real_issues`: problemas graves confirmados. En el implementador, los que tenía su código; en el reviewer, los que encontró.
- `false_findings`: hallazgos descartados, solo del reviewer.
- `model_rounds`: vueltas por errores del modelo. `juan_rounds`: vueltas por cambios de idea de Juan.
- `unblocks`: veces que hubo que destrabarlo.
- `juan_score`: de 1 a 3, pedida al cerrar. Sin respuesta, `null`.
- `post_merge_bugs`: si aparece un bug después, actualizar implementador y reviewer.

Lo que no aplica va en `null`.

## Comparar modelos

Comparar solo mismo rol, tipo y tamaño, y decir cuántas tareas hay. Con menos de 10 por grupo es una tendencia. Los cambios a la tabla de modelos los aprueba Juan.

Si Juan pide un duelo, dar la misma tarea y el mismo spec a dos modelos y mostrarle los resultados sin nombrarlos hasta que elija.
