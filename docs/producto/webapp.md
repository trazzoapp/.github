# Panel (`trazzo-webapp`, app.trazzo.world)

**Qué es:** el panel donde la empresa gestiona su catálogo, su sitio, sus leads, su equipo y su plan. Next.js por capas, next-intl, Supabase Auth, Mapbox.

**Necesita:** `trazzo-api` vía `@trazzoapp/api-client` (sin API en dev usa MSW, `app/providers.tsx:34`); Supabase Auth; token de Mapbox para mapas (`components/console/map/catalog-map.tsx:32`).

**Pantallas** (`app/[locale]/`) y su lugar en el alcance

| Área | Rutas | Alcance |
| --- | --- | --- |
| Acceso | login, register, forgot-password, mfa, onboarding | Fase 0-1 |
| Catálogo | organizations, projects, properties, catalog | Fase 1 (núcleo) |
| Leads | leads, leads/[id] | Fase 1 (bandeja: fase 2) |
| Equipo | users (en el menú «Team») | Fase 1 |
| Ajustes | settings/organization, billing (Plan & billing), roles, security, activity | Fase 1 |
| Sitio | builders (studio, landing-pages, templates) | Fase 2 (plantillas y marca) |
| Facturas y referidos | invoices, referrals | Fase 1 / por decidir |
| Calendar, tasks, reports | calendar, tasks, reports | Fuera del alcance actual (CRM de obra) |

**Datos que requiere:** organización, proyectos, propiedades, assets, leads, usuarios, roles, suscripción y facturas (modelos en `trazzo-packages/core/src`).

Pendiente de decidir: qué pantallas fuera de alcance se ocultan en fase 1 (ver preguntas abiertas).
