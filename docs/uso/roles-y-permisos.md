# Roles y permisos

## Lo que hay en el código

- Un permiso es `sección.acción`. Secciones (`trazzo-packages/core/src/permission/permissionSectionSchema.ts:8`): websites, properties, leads, plans, organizations, projects, users, reports, tasks, calendar, settings. Acciones: view, create, update, delete (`reports` y `settings` solo view/update). Total 40 claves (`trazzo-packages/core/src/permission/permissionKeySchema.ts:17`).
- Roles sembrados por el API (`trazzo-api/src/adapters/db/seed-default-roles.ts`):
  - **Owner**: `system`, bloqueado, todos los permisos.
  - **Editor**: `system`, permisos de `properties` y `leads`.
- Se pueden crear roles `custom` (`trazzo-packages/core/src/role/roleKindSchema.ts:4`).

## Lo que pide el negocio

El plan habla de **dos roles para fase 1: administrador y editor** (PDF, «Fase 1», F1-10) y de «pocos usuarios con roles simples». El código tiene **Owner** y **Editor**, más roles personalizados.

## Propuesta de roles (por confirmar)

| Rol | Quién es | Puede |
| --- | --- | --- |
| **Owner** | Quien registró la empresa; responsable del pago | Todo, incluido plan y facturación, borrar la empresa y transferir la propiedad |
| **Admin** | Persona de confianza del owner | Todo lo operativo: equipo, proyectos, propiedades, sitio, leads. ¿Facturación? (pregunta abierta) |
| **Editor** | Quien carga el catálogo o atiende contactos | Propiedades y leads |
| **Visitante del sitio** | Público, sin cuenta | Ver catálogo publicado y dejar un contacto |

Falta decidir si **Admin** es un rol sembrado más o si se cubre con un rol `custom`, y si los roles personalizados entran en fase 1 (el plan dice «roles simples»). Ver [../decisiones/preguntas-abiertas.md](../decisiones/preguntas-abiertas.md).
