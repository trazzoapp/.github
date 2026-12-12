# Registro de decisiones (ADR ligero)

Formato: fecha · decisión · motivo · fuente. Estado: **aceptada**, **propuesta** o **reemplazada**.

| # | Fecha | Decisión | Motivo | Estado | Fuente |
| --- | --- | --- | --- | --- | --- |
| 001 | 2026-11-14 | Vender solo la licencia B2B (panel + sitio + contactos); CRM, cotizador, app y bolsa pasan a fases posteriores | Un producto terminado antes que tres a medias | Aceptada | PDF «Resumen»; `CLAUDE.md` raíz |
| 002 | 2026-11-14 | «Catálogo» = propiedades, desarrollos o proyectos de portafolio (`listings`) | Es lo que el código ya modela | Aceptada | PDF «Producto acotado» |
| 003 | 2026-11-14 | Fases sin fechas, abiertas por condición de salida | Evitar dispersión | Aceptada (umbrales por confirmar) | PDF «Mapa de fases» |
| 004 | — | Jerarquía organización → proyecto → propiedad, con soft delete y activity log | Modelo de datos común | Aceptada | `CLAUDE.md` raíz; `trazzo-packages/core/src/activity/schema.ts` |
| 005 | — | Un solo backend HTTP (`trazzo-api`); sin lógica de negocio en Supabase | Reglas en un solo lugar, probables | Aceptada | `CLAUDE.md` raíz |
| 006 | — | Contratos en `@trazzoapp/core`; un cambio sigue core → api → api-client → apps | Tipos compartidos | Aceptada | `CLAUDE.md` raíz |
| 007 | 2026-11-14 | Una moneda (MXN), dinero en centavos enteros | Evitar errores de redondeo y USD | Aceptada; `listing.price` aún es `number` | PDF «Fase 0»; `billing/billingCurrencySchema.ts:3` |
| 008 | 2026-11-14 | No construir admin interno mientras haya < 10 clientes | Rutas entre empresas son sensibles | Aceptada | PDF «No construido a propósito» |
| 009 | 2026-11-14 | Congelar `trazzo-admin`, `trazzo-marketplace`, `trazzo-app` | Menos repos que mantener | Aceptada | PDF «Fase 0» |
| 010 | 2026-11-14 | Dominio de producto `trazzo.world` | — | Aceptada (`trazzo-clients` aún tiene `trazzo.app`) | `CLAUDE.md` raíz |
| 011 | 2026-11-14 | Strapi (`trazzo-cms`) solo para contenido del landing; no guarda datos de clientes | Separar marketing de producto | Propuesta en el PDF; ya desplegado | PDF «Decisiones abiertas»; `CLAUDE.md` raíz |
| 012 | 2026-11-14 | Límite de plan por fichas, no por usuarios, hasta fase 3 | El valor crece con el inventario | Propuesta | PDF «Modelo comercial» |
| 013 | 2026-12-08 | Documentación de negocio en el repo `docs/` (Markdown); visual y técnico después | Cerrar negocio primero | Aceptada | Esta sesión |
