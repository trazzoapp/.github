# Desarrollo y CI en local

## Stack local (Supabase + correo)

Requisitos: Docker Desktop y `brew install supabase/tap/supabase act`.

| Comando | Qué hace |
| --- | --- |
| `pnpm local:up` | Levanta Supabase desde `trazzo-api/supabase` (migraciones + `seed.sql`) |
| `pnpm local:up --runner` | Igual, y además arranca los runners locales de GitHub Actions |
| `pnpm local:env` | Apunta los `.env` de api, webapp, admin, clients y landing al stack local (respaldo en `.local-env-backup/`) |
| `pnpm local:env --restore` | Devuelve los `.env` remotos |
| `pnpm local:reset` | Borra la base local y reaplica migraciones + seed |
| `pnpm local:down` | Para el stack (conserva los datos) y los runners si están arriba |

Puertos de Trazzo (rango 553xx para convivir con otros proyectos Supabase en 543xx):

| Servicio | URL |
| --- | --- |
| API Supabase | http://127.0.0.1:55321 |
| Postgres | postgresql://postgres:postgres@127.0.0.1:55322/postgres |
| Studio | http://127.0.0.1:55323 |
| Mailpit (correos de Auth: invitaciones, magic links) | http://127.0.0.1:55324, SMTP 127.0.0.1:55325 |

Las llaves de los `.env.example` son las de demo del CLI de Supabase: públicas, solo valen en local.
Stripe queda en modo demo sin `STRIPE_SECRET_KEY`. El CMS corre con `pnpm -C trazzo-cms dev` (SQLite).

## GitHub Actions: runner local o remoto

Cada job usa:

```yaml
runs-on: ${{ vars.CI_RUNNER == 'local' && fromJSON('["self-hosted","trazzo-local"]') || 'ubuntu-latest' }}
```

- `pnpm runner:up`: construye `infra/runner` (imagen oficial `actions-runner` + Docker CLI), registra 3 runners
  `trazzo-local-{1,2,3}` en la org y pone la variable `CI_RUNNER=local` en cada repo (en el plan Free las variables de org no llegan a repos privados). Los jobs corren en esta Mac, sin gastar minutos.
- `pnpm runner:down`: pone `CI_RUNNER=remote` **antes** de parar los runners, así nada se queda en cola.
- Sin la variable (o con cualquier otro valor) los jobs usan `ubuntu-latest`.
- Repo nuevo: añádelo a `REPOS` en `scripts/runner-up.sh` y `runner-down.sh`.
- Para registrar runners y editar variables de org, `gh` necesita el scope `admin:org`:
  `gh auth refresh -h github.com -s admin:org`.

Los runners se reinician solos (`restart: unless-stopped`) y se vuelven a registrar en cada arranque con tu token de `gh` (guardado en `infra/runner/.env`, ignorado por git). Si un runner pierde la sesión o reinicias la Mac, vuelve sin hacer nada mientras Docker Desktop esté abierto. Si cambias de cuenta o renuevas el login de `gh`, corre `pnpm runner:up` otra vez.

## Probar un workflow sin hacer push

```bash
pnpm ci:local trazzo-api            # todo ci.yml
pnpm ci:local trazzo-api typecheck  # un job
```

Usa `act` con tu `gh auth token` como `NPM_TOKEN`.
