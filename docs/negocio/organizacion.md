# Organización

Qué debe tener una organización en Trazzo y de qué depende, visto desde el negocio. Alcance: la licencia B2B (catálogo y sitios públicos). Términos en [glosario.md](glosario.md); precios y planes en [planes-y-facturacion.md](planes-y-facturacion.md).

Las rutas de código son relativas al workspace. El paquete core está en `trazzo-packages/core/src/`.

## 0. Modelo decidido

```
Organización (cliente que contrata, persona moral o física)
 └─ Negocio / submarca (1..N)
     ├─ Sitio (1..N)  → subdominio o dominio propio
     └─ Proyecto (0..N)
         └─ Propiedad (0..N)   (una propiedad puede no tener proyecto, pero siempre tiene negocio)
```

- **Organización**: quien decide entrar y paga. Puede ser una **persona moral** (empresa) o una **persona física** (con actividad empresarial). En ambos casos debe acreditar su identidad legal para prevenir fraudes. Tiene el owner, la suscripción, los usuarios y los roles.
- **Negocio (submarca)**: cada marca comercial de la organización. Tiene su propia identidad pública (nombre, logo, branding, contacto, redes) y sus propios datos legales si factura o opera con otra razón social.
- **Sitio**: una página pública de un negocio. Un negocio puede tener varios sitios (p. ej. uno general y uno por desarrollo).
- **Herencia**: todo baja en cascada. El negocio hereda de la organización, y el proyecto, la propiedad y el sitio heredan del negocio, salvo lo que se sobrescriba explícitamente.

### Cómo cuadra con el código (contradicción cerrada)

| Concepto de negocio | Entidad actual | Cambio necesario |
| --- | --- | --- |
| Organización | `tenants` (`trazzo-api/src/adapters/db/schema.ts:23`, `core/src/tenant/schema.ts:16`) | Añadir tipo de persona, verificación legal, estado; quitar subdominio y branding (pasan al negocio/sitio) |
| Negocio / submarca | `organizations` (`schema.ts:116`, `core/src/organization/schema.ts:22`) | Renombrar a negocio (`business`) y darle identidad pública completa (redes) |
| Sitio | No existe (hoy 1 subdominio por tenant) | Nueva entidad `site`: negocio, subdominio/dominio, estado de publicación |
| Proyecto | `projects` | `organizationId` (→ negocio) pasa a obligatorio |
| Propiedad | `listings` | Añadir negocio obligatorio; `projectId` con FK real (hoy sin FK, `schema.ts:51`) |
| Plan de la organización | `subscriptions` | La lista de Negocios deja de mostrar el contrato (`organization_contracts`) como "plan"; el contrato pasa a fase futura (CRM) |

El glosario debe actualizarse: "Organización = el cliente" es correcto, y "Tenant" pasa a ser solo el nombre técnico de la organización.

## 1. Identidad

### Organización (legal, privada)

| Dato | Persona moral | Persona física | Para qué |
| --- | --- | --- | --- |
| Nombre / razón social | Razón social | Nombre completo | Contrato y facturación |
| RFC | Obligatorio | Obligatorio | Facturación y antifraude |
| Régimen fiscal | Obligatorio | Obligatorio | CFDI |
| Representante legal | Obligatorio + identificación oficial | El titular + identificación oficial | Antifraude |
| Acta constitutiva o constancia de situación fiscal | Constancia de situación fiscal (acta opcional) | Constancia de situación fiscal | Verificación |
| Domicilio fiscal | Obligatorio | Obligatorio | CFDI |
| Email y teléfono de la cuenta | Obligatorio | Obligatorio | Contacto de Trazzo con el cliente |

Estado de verificación: `sin verificar → en revisión → verificada | rechazada`. Sin verificar no se puede publicar ningún sitio. Existe hoy: los campos legales básicos en `tenants` (`schema.ts:23-39`) y en el billing profile. **No existen** el tipo de persona, los documentos ni el estado de verificación.

### Negocio (público)

| Dato | Obligatorio para publicar | Existe hoy |
| --- | --- | --- |
| Nombre comercial | Sí | `organizations.name` |
| Logo | Sí | `logoUrl`/`logoAssetId` en organization; el logo del tenant se guarda como data URL (`trazzo-webapp/.../use-tenant-logo.ts:30`), no apto para producción |
| Branding (colores, tipografías) | No (hay valores por defecto) | `core/src/organization/organizationBrandSchema.ts:11-19` |
| Contacto público (teléfono/WhatsApp, email, dirección) | Al menos uno | Parcial; al sitio solo llega el teléfono del tenant (`core/src/tenant/schema.ts:29-40`) |
| Redes sociales | No | **No existe** |
| Descripción "quiénes somos" y portada | No | `description`, `coverUrl` en organization; no llegan al sitio |
| Datos legales propios | Solo si opera con otra razón social | Campos legales en `organizationSchema` |

### Sitio

| Dato | Existe hoy |
| --- | --- |
| Subdominio `marca.trazzo.world` | En `tenants.subdomain` (1 por tenant, sin unique en Drizzle) |
| Dominio propio (entra en la fase 1) | Columna `tenants.customDomain` y resolución en la API (`public-tenant-repository.ts:13`); faltan el alta, la verificación DNS y el gate por plan |
| Estado: borrador / publicado / mantenimiento | No |

## 2. Dependencias para existir y operar

| Para… | Necesita | Si falta |
| --- | --- | --- |
| Existir | Owner autenticado + nombre de la organización | No se crea (`POST /onboarding/workspace`, `trazzo-api/src/http/routes/onboarding.ts:34-62`) |
| Operar el panel | Suscripción `trialing`, `active` o `past_due` | Solo lectura (`trazzo-api/src/domain/read-only-statuses.ts:4`) |
| Crear negocios, sitios, proyectos, propiedades, usuarios | Cupo del plan | Límite de plan (`limit-key-by-kind.ts:3`; falta un límite de negocios) |
| Facturar | Identidad legal completa | No se emite el CFDI |
| Publicar un sitio | Organización verificada + suscripción al día + negocio con identidad completa + subdominio o dominio disponible + ≥1 propiedad publicada | El onboarding guía al usuario hasta completarlo; no se publica nada vacío |

### Onboarding de ayuda (decidido)

El alta es por cuenta propia; el owner de Trazzo puede asistir desde el panel admin. Mientras falte algo, el panel muestra una checklist que bloquea el botón Publicar:

1. Datos legales y documentos de la organización → verificación.
2. Primer negocio: nombre, logo y un contacto público.
3. Elegir el subdominio en el buscador de disponibilidad (§6) o conectar un dominio propio.
4. Al menos una propiedad completa y publicada.
5. Vista previa del sitio → Publicar.

Hoy solo existe la creación del workspace; la checklist y la verificación no existen.

## 3. Relación con proyectos y propiedades

- Organización 1 → N negocios; negocio 1 → N sitios; negocio 1 → N proyectos; proyecto 1 → N propiedades; propiedad N → 1 negocio (proyecto opcional).
- **Herencia completa**: el branding, el logo, el contacto y las redes del negocio se aplican al proyecto, a la propiedad y al sitio. Un nivel inferior solo cambia algo si se sobrescribe explícitamente (p. ej. el teléfono de un asesor del desarrollo).
- **Visibilidad**: una propiedad se ve en un sitio solo si la organización está activa, el sitio está publicado, el proyecto (si lo tiene) no está archivado ni en la papelera, y la propiedad está publicada.
- **Soft delete**: mandar un negocio o proyecto a la papelera oculta todo lo que cuelga de él, sin borrarlo; al restaurarlo vuelve. Hoy `projects.organizationId` es `SET NULL` (`schema.ts:155-157`) y deja proyectos huérfanos: debe pasar a seguir el estado del padre.
- **Activity log**: registra con actor y fecha toda alta, edición, publicación, borrado, restauración, cambio de rol, invitación, verificación y cambio de plan. Existe (`schema.ts:272-285`, `GET /activity`), pero el enum de BD (`schema.ts:248-256`) no incluye tipos y acciones que core sí tiene: hay que alinearlo.

## 4. Roles y permisos (decidido)

| Rol | Ámbito | Puede |
| --- | --- | --- |
| **Owner** | Organización (1, transferible) | Todo: plan, facturación, verificación, baja, traspaso, crear negocios |
| **Administrador** | Uno o varios negocios | Gestionar su negocio: sitios, proyectos, propiedades, usuarios y **crear roles de contenido internos** |
| **Contenido** | Uno o varios negocios | Lo que le permita su rol: crear/editar/publicar proyectos y propiedades |

Los administradores crean roles de contenido a medida con los permisos `sección.acción`, sin superar los suyos. Hoy existen roles `system|custom` con permisos (`core/src/role/schema.ts:13-24`, `permission/permissionCatalog.ts:11-22`), usuarios con estados e invitaciones de 7 días. **Faltan**: el rol owner explícito y su traspaso, el ámbito por negocio, el límite "no superar tus permisos", la FK de `app_users.roleId` (`schema.ts:195`), y ocultar las secciones fuera de alcance (`leads`, `tasks`, `calendar`, `reports`).

## 5. Ciclo de vida

| Estado | Entra por | Panel | Sitios públicos | Existe hoy |
| --- | --- | --- | --- | --- |
| Alta | Registro propio o asistido | Onboarding | No publicados | Creación de workspace |
| Prueba | Tras el alta | Todo, con límites | Publicables si se cumple la checklist | `trialing` |
| Activa | Pago | Todo | Publicados | `active` |
| Morosa | Impago (5 días de gracia) | Todo, con aviso | Publicados | `past_due` |
| Suspendida | Fin de gracia o de prueba, o admin | Solo lectura; pagar; exportar | **La empresa sigue visible, cada propiedad en blur** | Suspensión por job y por admin; la API vacía las propiedades (`public-tenant-repository.ts:41-44`) y clients no lo muestra. Hay que cambiarlo a enviar las propiedades en modo blur (sin precio, sin detalle, sin enlace) |
| Baja | Cancelación o suspensión prolongada | Solo exportar | Mismo blur | `canceled` |
| Purgada | **90 días** tras la baja | — | Subdominio liberado tras su congelamiento (§6) | No existe; hoy borrar el tenant borra todo en cascada |

Las facturas se conservan el plazo que exija el SAT, aunque la cuenta se purgue.

## 6. Disponibilidad de subdominios y dominios (por diseñar)

Hace falta un servicio interno de disponibilidad que:

- Busque y sugiera subdominios libres (estilo buscador de dominios) y compruebe dominios propios.
- Reserve un nombre de forma temporal mientras se completa el onboarding, para que nadie lo tome a mitad del proceso.
- Congele un subdominio liberado (por cambio de nombre o purga) durante un periodo, con redirección mientras dure, antes de poder reutilizarse.
- Prevenga duplicados: unicidad real en BD (hoy falta), nombres reservados (ya hay una lista en `core/src/onboarding/schema.ts:12-37`), nombres parecidos o de marcas conocidas, y que un mismo dominio no apunte a dos sitios.
- Permita cambiar el subdominio solo al owner o al administrador del negocio, con registro en el activity log.

## 7. Resumen

| Qué debe tener | De qué depende | Existe hoy |
| --- | --- | --- |
| Organización con tipo de persona | — | Parcial: `tenants` (`trazzo-api/src/adapters/db/schema.ts:23`), sin tipo |
| Identidad legal + documentos + verificación | Antifraude, facturación | Parcial: campos en `tenants` (`schema.ts:23-39`); sin documentos ni estado |
| Negocios / submarcas | Organización | Base: `organizations` (`schema.ts:116`) |
| Identidad pública del negocio (logo, branding, contacto, redes) | Negocio | Parcial: `core/src/organization/schema.ts:22-52`; sin redes; logo en data URL |
| Sitios por negocio | Negocio, disponibilidad | No (1 subdominio por tenant) |
| Dominio propio | Plan, DNS | Parcial (`public-tenant-repository.ts:13`) |
| Servicio de disponibilidad de nombres | — | Solo regex y reservados (`core/src/tenant/schema.ts:8-12`, `core/src/onboarding/schema.ts:12-37`) |
| Owner, administradores y roles de contenido | Organización / negocio | Parcial: roles y permisos (`core/src/role/schema.ts:13`); sin owner ni ámbito |
| Suscripción | Plan, pago | Sí (`subscriptions-table.ts:6-22`) |
| Onboarding con checklist que bloquea publicar | Identidad, verificación | No |
| Herencia negocio → proyecto → propiedad | — | No |
| Blur de propiedades si está suspendida | Suscripción | No (hoy lista vacía e ignorada en clients) |
| Soft delete en cascada lógica | — | Parcial: `deletedAt` en org/project/listing (`schema.ts:140`, `:170`, `:60`); `SET NULL` en proyectos |
| Activity log | — | Sí (`schema.ts:272`), con el enum desalineado (`schema.ts:248-256`) |
| Retención de 90 días, exportación y purga | — | No |

## 8. Valores por defecto adoptados (revisables)

- Reserva de un subdominio durante el onboarding: 7 días (igual que el TTL de las invitaciones).
- Congelamiento de un subdominio liberado: 90 días, con redirección (igual que la retención).
- Verificación de identidad: manual por el owner de Trazzo desde el panel admin en la fase 1; proveedor KYC más adelante.
- Un administrador puede gestionar varios negocios por asignación.
- Negocios y sitios incluidos por plan: se definen en [planes-y-facturacion.md](planes-y-facturacion.md) como límites `maxBusinesses` y `maxSites` (sin precios aquí).

## 9. Plan de implementación (pendiente de aprobación)

Orden según las dependencias del workspace: `core` → `trazzo-api` → `api-client` → apps. Cada fase es un PR por repo hacia `develop`.

| Fase | Qué | Repos |
| --- | --- | --- |
| A. Correcciones sin cambio de modelo | Alinear el enum de `activity_log` con core; FK real en `listings.projectId` y `app_users.roleId`; unique en el subdominio; página de mantenimiento con propiedades en blur (la API envía propiedades reducidas en vez de una lista vacía) | core, api, clients |
| B. Organización | Tipo de persona, documentos y estado de verificación en `tenants`; checklist de onboarding; revisión manual en admin | core, api, webapp, admin |
| C. Negocios | Renombrar `organizations` → `businesses`; redes sociales; negocio obligatorio en proyectos y propiedades (migración de datos: un negocio por defecto por tenant); herencia; soft delete que sigue al padre; quitar el contrato como "plan" de la lista | core, api, webapp |
| D. Sitios y dominios | Entidad `site` por negocio; servicio de disponibilidad (búsqueda, reserva, congelamiento, reservados); dominio propio con verificación DNS y gate por plan; resolución en clients por sitio | core, api, webapp, clients |
| E. Roles | Owner explícito con traspaso; ámbito por negocio; roles de contenido creados por administradores sin superar sus permisos; ocultar secciones fuera de alcance | core, api, webapp |
| F. Retención | Exportación (CSV + imágenes) y purga a los 90 días con un job programado | api, webapp |

La fase A no depende de ninguna decisión pendiente y puede empezar ya.
