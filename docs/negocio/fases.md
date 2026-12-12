# Fases del producto

> Fuente: `Trazzo plan estratégico por fases.pdf`, secciones «Mapa de fases», «Fase 0» a «Fase 4» y «Métricas y criterios para pasar de fase».
> Cada fase se abre cuando la anterior cumple su **condición de salida**; no hay fechas. Los umbrales son propuestas por confirmar.

| Fase | Objetivo | Alcance principal | Condición de salida propuesta |
| --- | --- | --- | --- |
| **0. Cimientos** | Que un cliente real pueda registrarse, operar y quedar aislado | Alta de empresa, permisos en API, borrados que funcionen, resolución por subdominio, MXN en centavos, CORS y límite de peticiones, paginación, pruebas de aislamiento, congelar admin/marketplace/app | Pruebas de aislamiento y permisos pasan; dos empresas de prueba operan sin verse |
| **1. Licencia B2B** | Producto vendible mínimo | Registro guiado, catálogo con ubicación/tipo/estado, sitio público con filtros, contacto + WhatsApp + aviso por correo, Stripe + CFDI, morosidad, invitar usuarios (admin/editor), vista interna mínima, landing con precios y registro | 10 clientes de pago y al menos uno que completó todo sin ayuda |
| **2. Aclientar** | Retener y aprender | Bandeja de contactos con estado y responsable, dominio propio (plan superior), plantillas y marca, importación masiva, analítica, SEO por empresa, soporte en el panel; entrevistas a 30 días y registro de peticiones | 30 clientes de pago, cancelación < 5 % mensual y una necesidad pedida por ≥ 5 clientes |
| **3. Profundizar** | Segundo módulo de pago | Uno de: seguimiento comercial (embudo), gestión de proyectos y expedientes, cotizador con motor de precios. Fijo: planes por niveles, asientos con cobro, exportación al cancelar | 20 % de la base contrata el segundo módulo |
| **4. Expansión** | Frentes con más equipo y obligaciones legales | App móvil de obra, bolsa de trabajo, integraciones (API pública, portales) | Por definir al cerrar la fase 3 |

Fuera de alcance de la fase 1: dominio propio, varias plantillas, editor visual, importación masiva, analítica, asientos por perfil.

## Estado de los requerimientos (al 15 nov 2026, según el PDF)

| ID | Requerimiento | Estado |
| --- | --- | --- |
| F0-1 | Al registrarse se crea la empresa y se liga el usuario | En producción |
| F0-2 | Roles y permisos en BD y validados en el API | En producción; falta administrarlos desde el panel |
| F0-3 | Borrar fichas, proyectos y tareas | Desplegado, sin probar en producción |
| F0-4 | Sitio resuelve la empresa por subdominio | En producción; dominio propio sin probar |
| F1-1 | Registro guiado (empresa, logo, teléfono, subdominio) | Parcial: falta logo |
| F1-2 | Catálogo con fotos, precio, descripción, publicación | En producción; compresión sin probar con foto pesada |
| F1-3 | Ficha con ubicación, tipo y estado comercial | Falta |
| F1-4 | Sitio con portada, listado con filtros, detalle | Listado y ficha; faltan portada y filtros |
| F1-5 | Formulario y botón de WhatsApp por ficha | Formulario probado; WhatsApp sin probar |
| F1-6 | Contactos guardados y notificados por correo | Se guardan; falta el correo |
| F1-7 | Suscripción con prueba y portal | Falta (cobro simulado) |
| F1-8 | Datos fiscales y CFDI automático | Falta |
| F1-9 | Gracia de 5 días y suspensión | Falta |
| F1-10 | Invitar usuarios admin/editor | Parcial: roles en API, falta invitación |
| F1-11 | Vista interna de empresas y pagos | Falta (panel de Supabase) |
| F1-12 | Landing con precios y registro | Sin botón de registro, precios sin confirmar |
| F2-1 | Bandeja de contactos con estado y responsable | Con estado; falta responsable |
| F2-2 | Dominio propio | Parcial: API y sitio lo resuelven; falta pantalla y DNS |
| F2-3 | Plantillas y marca | Parcial: datos de ejemplo |
| F2-4..7 | Importación, analítica, SEO, soporte | Falta / parcial (SEO por ficha) |
| F3-1..4 | Niveles, asientos, exportación, segundo módulo | Falta (hay base de proyectos, tareas y reportes) |

El estado del código puede haber avanzado desde el 15 nov; [../producto/](../producto/README.md) refleja lo que hay en los repos.
