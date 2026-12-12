# API (`trazzo-api`)

**Qué es:** el único backend HTTP. Ninguna regla de negocio vive en Supabase (`CLAUDE.md` raíz). Hono + zod-openapi, Drizzle, Postgres, pg-boss.

**Necesita para funcionar**
- Postgres de Supabase con RLS por tenant (15 migraciones en `trazzo-api/supabase/migrations/`).
- Supabase Auth (JWKS) para validar sesiones y Storage para fotos (URLs firmadas) — `trazzo-api/README.md:103-107`.
- Stripe (opcional; modo demo sin claves) para cobro.
- Configuración: `DATABASE_URL`, `SUPABASE_*`, `STORAGE_BUCKET_*`, `CORS_ORIGINS`, `PUBLIC_ROOT_DOMAIN`, `WEBAPP_URL` (`trazzo-api/.env.example`).

**Qué expone** (montado en `trazzo-api/src/http/app.ts:62-85`)
- Público: `/health`, `/public/tenant/{subdominio}` y `/public/tenant/{subdominio}/leads` (límite 600/min, `src/http/routes/public.ts`), `/webhooks/stripe`.
- Autenticado: organizaciones (con contratos), proyectos, listings, leads, sitios, usuarios (invitar, suspender, reactivar, dar de baja), roles y catálogo de permisos, `/me`, onboarding, perfil del tenant, subida de archivos, actividad, billing (planes, suscripción, checkout, portal, cambio de plan, cancelar, facturas, perfil fiscal, referidos).
- Fuera del alcance actual pero presentes: tareas, reportes, personas, asistencias, dashboard.
- Plataforma: `/admin/*` solo para `platform_admins`.

**Reglas de negocio que debe garantizar:** aislamiento entre empresas, permiso por operación (`requirePermission`, `trazzo-api/AGENTS.md`), soft delete y activity log, webhooks de pago idempotentes, límites del plan.
