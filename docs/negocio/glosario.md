# Glosario

Términos de negocio y su nombre en el código (`@trazzoapp/core`, en `trazzo-packages/core/src`).

| Término | Significado | En el código |
| --- | --- | --- |
| **Licencia B2B** | Suscripción que da panel + sitio público a una empresa | `billing/subscriptionSchema.ts` |
| **Organización** | El cliente que contrata y paga (persona moral o física), con identidad legal verificada; tiene owner, suscripción, usuarios y negocios. Ver [organizacion.md](organizacion.md) | Hoy `tenant/schema.ts:16` (tabla `tenants`) |
| **Tenant** | Nombre técnico de la organización: espacio aislado de datos de un cliente | `tenant/schema.ts:16`; subdominio validado en `tenant/schema.ts:8` (pasará al sitio) |
| **Negocio / submarca** | Marca comercial de una organización, con su identidad pública; tiene sitios, proyectos y propiedades | Hoy `organization/schema.ts:22` (`organizationSchema`, tabla `organizations`), a renombrar |
| **Proyecto / desarrollo** | Agrupa propiedades (un desarrollo, una obra) | `project/schema.ts:46`, estados `planned\|active\|completed\|archived` |
| **Propiedad / ficha / listing** | Unidad del catálogo publicable | `listing/schema.ts:38`; se publica con `isPublished` |
| **Catálogo** | Conjunto de propiedades, desarrollos o proyectos de portafolio de una empresa | — |
| **Sitio público** | Página pública de un negocio (`marca.trazzo.world` o dominio propio); un negocio puede tener varios | repo `trazzo-clients`; datos `publicTenantSchema` (`tenant/schema.ts:29`); la entidad `site` aún no existe |
| **Lead / contacto** | Persona que deja sus datos en el sitio público | `lead/schema.ts:17`, estados `new\|contacted\|closed` |
| **Miembro / usuario** | Persona de la empresa con acceso al panel | `user/schema.ts:11`, estados `invited\|active\|suspended\|terminated` |
| **Rol** | Conjunto de permisos; `system` o `custom` | `role/schema.ts:13` |
| **Permiso** | `sección.acción` (p. ej. `properties.create`) | `permission/permissionCatalog.ts:11` |
| **Plan** | Oferta comercial con límites y precios | `billing/planSchema.ts:7`, límites en `planLimitsSchema.ts:6` |
| **Contrato de organización** | Registro comercial interno (esencial, profesional, marca_propia, personalizado); fase futura (CRM), no es el plan del cliente | `organization_contract/organizationContractPlanTypeSchema.ts:3` |
| **Activity log** | Bitácora inmutable de cambios | `activity/schema.ts:42` |
| **Soft delete** | Borrado lógico con `deletedAt`, recuperable (`restore`) | organization, project, listing, asset, company, contact, person |
| **Asset** | Archivo subido: logo, portada, galería o documento | `asset/assetSchema.ts:8` |
| **Dominio propio** | Sitio en `constructorax.com` en vez de subdominio; entra en la fase 1, en plan superior | solo como límite `customDomain` (`billing/planLimitsSchema.ts:11`) |
| **Morosidad / gracia** | 5 días tras impago antes de suspender | `subscription.graceUntil`, estado `past_due` |
| **CFDI** | Factura fiscal electrónica mexicana | no modelado aún |
| **Aclientar** | Fase 2: conocer de cerca a los clientes | — |
