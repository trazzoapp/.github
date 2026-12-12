# Sitio de clientes (`trazzo-clients`, *.trazzo.world)

**Qué es:** el sitio público de cada empresa, multi-tenant por host.

**Cómo encuentra a la empresa:** `proxy.ts:13-23` reescribe el host a `/sites/[hostname]`; `lib/tenant-host.ts:20-26` quita `.trazzo.world` para obtener el subdominio, y usa completo un dominio propio.

**Necesita:** el API público — `GET /public/tenant/{clave}` (cacheado 60 s, `lib/tenant.ts:14-16`, validado con `publicTenantSchema`) y `POST /public/tenant/{clave}/leads` (`app/sites/[hostname]/actions.ts:40`).

**Datos que recibe** (`publicTenantSchema`, `trazzo-packages/core/src/tenant/schema.ts:29`): nombre, subdominio, logo, teléfono de contacto, tema, propiedades publicadas, bandera de mantenimiento.

**Páginas:** catálogo (`app/sites/[hostname]/page.tsx`), ficha (`propiedades/[id]`), 404. Faltan para fase 1: portada, filtros, WhatsApp probado.
