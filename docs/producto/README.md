# Producto: qué necesita cada pieza

Visión de alto nivel. El detalle técnico vendrá en una fase posterior.

```
trazzo-packages (@trazzoapp/core, api-client, ui…)
        │ contratos y tipos
        ▼
   trazzo-api ──── Supabase (Postgres + RLS, Auth, Storage) · Stripe · pg-boss
   ▲        ▲
   │        │ /public/tenant/*
trazzo-webapp   trazzo-clients (empresa.trazzo.world)
(app.trazzo.world)

trazzo-landing (trazzo.world) ──► trazzo-cms (cms.trazzo.world)
trazzo-admin ──► /admin/* del API (secundario)
```

| Pieza | Para quién | Doc |
| --- | --- | --- |
| Panel | Empresa cliente | [webapp.md](webapp.md) |
| Sitio de clientes | Visitantes de cada empresa | [sitio-clientes.md](sitio-clientes.md) |
| API | Todas las apps | [api.md](api.md) |
| Landing + CMS | Prospectos de Trazzo | [landing-y-cms.md](landing-y-cms.md) |
| Admin, app, marketplace | Interno / fases futuras | [otras-piezas.md](otras-piezas.md) |

Despliegue (PDF, «Estado de construcción»): API en Railway, panel/sitios/landing en Vercel (comodín `*.trazzo.world`), CMS en un droplet de DigitalOcean, paquetes en GitHub Packages, DNS en Vercel.
