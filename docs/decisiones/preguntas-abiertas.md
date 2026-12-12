# Preguntas abiertas para el usuario

Ordenadas por lo que bloquean. Marca la respuesta y muévela al [registro de decisiones](registro-de-decisiones.md).

## Bloquean vender (fase 1)

1. **Precios del plan Esencial.** ¿$499/mes con 15 fichas y 2 usuarios? ¿Prueba de 14 días sin tarjeta? ¿Plan anual con 2 meses de descuento? (PDF los marca sin confirmar.)
2. **Límite por fichas o por usuarios.** El PDF propone fichas; el código tiene `maxListings`, `maxUsers`, `maxProjects` y `maxSites` (`billing/planLimitsSchema.ts:6`). ¿Cuáles se usan en fase 1?
3. **Nombres de planes.** El PDF tiene Esencial / Marca propia / Diseño a medida; el código de contratos tiene `esencial | profesional | marca_propia | personalizado` (`organization_contract/organizationContractPlanTypeSchema.ts:3`). ¿Existe «Profesional» (el nivel intermedio)?
4. **Régimen fiscal** con el que Trazzo cobra y factura, y **proveedor de CFDI** (¿Facturapi?).
5. **Términos y aviso de privacidad**: ¿quién los redacta y cuándo?
6. **Segmento de arranque**: inmobiliarias, desarrolladoras o despachos de arquitectura.
7. **Promesas del landing**: ¿se retiran o se construyen (avisos por WhatsApp, límites)?

## Definen el producto

8. **Roles de fase 1**: el PDF dice administrador y editor; el código siembra Owner y Editor y permite roles personalizados. ¿Hay un Admin distinto del Owner? ¿Admin ve facturación? ¿Roles personalizados en fase 1 o después?
9. **Tipo de propiedad y estado comercial**: no existen en `listing` (`listing/schema.ts:38`). ¿Qué tipos (casa, departamento, terreno, local…)? ¿Estados disponible/apartado/vendido? ¿También renta?
10. **Proyecto obligatorio**: ¿toda propiedad debe pertenecer a un proyecto? (inmobiliarias con fichas sueltas).
11. **Leads**: ¿se pueden borrar? (no tienen `deletedAt`). ¿Quién recibe el aviso por correo: owner, todos, el responsable?
12. **Morosidad**: ¿confirmas 5 días de gracia y luego sitio en mantenimiento + panel solo lectura?
13. **Un sitio por empresa** o varios (el plan tiene `maxSites`).
14. **Qué pasa con los datos al cancelar** y cuánto tiempo se guardan.

## Estrategia

15. Umbrales de salida de cada fase (10 / 30 clientes, < 5 % cancelación, 20 % segundo módulo).
16. ¿El portal «reebot» es un proyecto aparte? (hay un `trazzo-webapp-reboot` en el workspace).
17. **Brief PropTech** (`.claude/notes/proptech-architecture-brief.md`): plantea marketplace, IA geoespacial, verificación técnica y planes para particulares (FREE a ENTERPRISE). Choca con el alcance B2B actual. ¿Es visión de largo plazo, se descarta o cambia el plan?
18. Cambio de marca (Inter, primario tinta) y licencia comercial de las fotos de la plantilla del landing.
19. **Pantallas fuera de alcance en el panel** (calendar, tasks, reports, referrals): ¿se ocultan en fase 1?
