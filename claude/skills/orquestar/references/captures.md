# Capturas

Usar el script de capturas del repo si existe; si no, el browser de Orca en una sola pasada. Un `<select>` nativo abierto no sale.

## Levantar la rama base para el antes

- Reutilizar un worktree de la base si hay; si no, crearlo en el scratchpad.
- `bun install --frozen-lockfile`: un symlink a `node_modules` rompe Turbopack.
- Copiar `.env` sin imprimirlo y levantar con `bunx next dev -p 3001`.
- Con `127.0.0.1` hacen falta `BETTER_AUTH_URL` con ese host y `allowedDevOrigins: ["127.0.0.1"]` temporal en `next.config.ts`, que no se commitea.
- Si falla la base de datos: Docker apagado (`open -a Docker`) o migraciones pendientes.
- Si se pushea desde un worktree limpio, correr antes `bunx next typegen` para que pase el `tsc` del pre-push.
