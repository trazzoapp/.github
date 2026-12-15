# Notas de pase a producción

Pendientes que hay que resolver antes o durante el paso de `develop` a `main` (producción). Marca cada punto al hacerlo y anota la fecha.

## trazzo-webapp: rediseño de acceso y recuperación de contraseña

Origen: [trazzoapp/trazzo-webapp#84](https://github.com/trazzoapp/trazzo-webapp/pull/84).

### Obligatorio

- [ ] **Redirect URL de recuperación en Supabase.** En cada proyecto de Supabase (local, staging, producción): Auth → URL Configuration → Redirect URLs, agregar `<dominio del panel>/api/auth/recovery`. Sin esto, el enlace del correo «recuperar contraseña» no funciona.
- [ ] **Probar la recuperación de punta a punta en staging:** pedir el correo, abrir el enlace, cambiar la contraseña e iniciar sesión con la nueva. Probar también un enlace vencido (debe volver al inicio de sesión con aviso).

### Recomendado

- [x] **Botón «Usar acceso demo».** Quitado del inicio de sesión junto con las credenciales del código (2026-12-14, [trazzoapp/trazzo-webapp#85](https://github.com/trazzoapp/trazzo-webapp/pull/85)).
- [ ] **Revisión visual con sesión iniciada:** 404 y error dentro del panel, MFA (código de 6 dígitos) y registro. No se pudieron revisar en local porque la cuenta demo no existía en el Supabase local.

### Conocido, no bloquea

- Tres tests del asistente de organizaciones (`components/organizations/new`) fallan por tiempo cuando la máquina está cargada; solos pasan.

## Catálogo público, tipos de propiedad, borradores de organización y asesor IA

Origen: [trazzoapp/trazzo-packages#119](https://github.com/trazzoapp/trazzo-packages/pull/119) (publicado: core 0.13.0, api-client 0.11.0, mock-api 0.11.0), [trazzoapp/trazzo-api#56](https://github.com/trazzoapp/trazzo-api/pull/56), [trazzoapp/trazzo-webapp#85](https://github.com/trazzoapp/trazzo-webapp/pull/85) y [trazzoapp/trazzo-clients#25](https://github.com/trazzoapp/trazzo-clients/pull/25).

### Obligatorio

- [ ] **Migraciones `0022`–`0025` en el Supabase de producción, antes de mergear el PR `develop → main` de trazzo-api.** Railway despliega `main` y no corre migraciones; sin ellas fallan el catálogo, las propiedades, los borradores y el asesor. Orden: `0022_public_catalog`, `0023_organization_drafts`, `0024_property_kinds`, `0025_assistant_conversations` (`supabase db push` con el proyecto de producción enlazado).
- [ ] **Desplegar la API antes que webapp y clients.** Las dos apps llaman a endpoints nuevos (`/public/catalog`, `/public/recommendations`, `/public/banners`, `/organization-drafts`, `/people/by-ids`, `/public/assistant`).
- [ ] **No activar los datos demo en producción.** `DEMO_DATA_ENABLED` no debe existir en Railway; el generador además se niega fuera de una base local.

### Recomendado

- [ ] **Asesor IA.** Queda apagado mientras falten `ASSISTANT_ENABLED` o `ASSISTANT_TENANTS`. Para el modo real hacen falta `AI_PROVIDER=anthropic`, `ANTHROPIC_API_KEY`, `ASSISTANT_MODEL=claude-opus-5-5` y `ASSISTANT_MONTHLY_BUDGET_USD=20`. Sin clave, en producción no responde (el modo demo guionizado solo existe fuera de producción).
- [ ] **Aviso de privacidad del asesor** (`/privacidad` en cada sitio): es un borrador marcado «pendiente de revisión legal».
- [ ] **Banners y Premium** solo se gestionan por API (`/admin/banners`, `/admin/listings/{id}/premium`); todavía no hay pantalla en trazzo-admin.
- [ ] **Fotos.** Las fotos demo de Unsplash solo se permiten en desarrollo (`next.config.ts` de clients); en producción las fotos vienen de Supabase Storage.

### Conocido, no bloquea

- El sugeridor de alcance de la API fuerza `tool_choice` con `claude-sonnet-5-5`, y ese modelo responde 400 cuando se fuerza. Es anterior a este cambio.
- `test/webhook-demo-mode.test.ts` falla en local si el `.env` tiene claves de Stripe.
