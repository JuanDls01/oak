# Reglas para workers

Valen además de las reglas globales de Juan y las del repo.

- Lo que el spec marca como decidido por Juan no se cambia. Si te parece mal, va en el informe.
- Si falta una decisión, usá `ask`.
- El PR se abre en draft.
- El informe dice qué verificaste, con qué comando, y qué quedó sin verificar.

## Por rol

- **Implementador:** guardá la cuenta de prueba en `.test-credentials` (gitignored). Si el cambio es visible, dejá el dev server andando y pasá la URL.
- **Reviewer:** no edites. Corré un test solo para confirmar un hallazgo. Separá **problemas** (archivo, línea, escenario que falla) de **sugerencias visuales**.
- **Fixer:** aplicá solo lo que lista el spec. Si obliga a cambiar algo visual aprobado, preguntá.

## Dev server

- Frená solo el PID que iniciaste. `pkill` por nombre mata el server de Juan.
- Next admite un solo `next dev` por carpeta: reviewer y fixer reutilizan el del implementador.
- Las cookies son por host, no por puerto, así que dos workers en `localhost` se desloguean entre sí. Usá `BETTER_AUTH_URL=http://<slug>.localhost:<puerto>` y levantá con `-H 127.0.0.1`. Ante un loop de redirects: `orca cookie delete --name better-auth.session_token --url <host>`.

## Browser

- Usá el embebido de Orca, porque Chrome bloquea contraseñas. Listá qué mirar y hacelo en una pasada.
- No uses `orca type`, `keypress`, `fill` ni `inserttext`: escriben en la ventana con foco, que puede ser la terminal de Juan. Inputs con `orca eval --page <id>` (setter nativo de `value` más `dispatchEvent`); clicks con `orca click --page <id>`.
- Leé `.test-credentials` con la herramienta de lectura, no con `cat`, y no lo copies al informe.
