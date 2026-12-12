# Brief de arquitectura PropTech pegado por el usuario (para analizar contra lo existente)

> El usuario pidió **analizar si esto hace match con lo que tenemos**. No es una orden de construir todo esto:
> compáralo con el repo, con `CLAUDE.md` (alcance actual: solo licencia B2B) y con el stack actual, y reporta brechas y conflictos.

## Rol
Principal Software Architect / Staff Engineer / Product Engineering Lead de una plataforma de inteligencia inmobiliaria para México.

## Visión
Publicar casas, terrenos, departamentos y comerciales; investigar automáticamente la ubicación; analizar imágenes geoespaciales con IA; detectar entorno y cambios históricos; informes de inteligencia; expedientes digitales; contratar servicios de ingeniería civil; verificar mediciones, planos y documentos; ayudar a comercializar.
Combina: marketplace, SaaS por suscripción, motor geoespacial, análisis IA, verificación técnica humana, field service, gestión documental, CRM de ventas.

## Modelo de negocio (planes configurables, nada hardcodeado)
FREE $0 (1 propiedad) · OWNER PLUS $199/mes (3) · OWNER PREMIUM $399 (10) · AGENT STARTER $499 (10) · AGENT PRO $899 (30) · AGENCY $1,999 (100 prop, 5 usuarios) · ENTERPRISE desde $3,999 (configurable).
Suscripciones, límites, entitlements, créditos, historial de consumo, add-ons, pagos, renovaciones, cancelaciones, facturación.

## Stack propuesto
Next.js, TypeScript, Tailwind, shadcn/ui, Lucide, PostgreSQL + PostGIS, Supabase Auth, Supabase Storage o S3, Python FastAPI para geoespacial, OpenCV, Inngest, MapLibre GL, Vitest, Playwright.
Auditar antes de instalar; no introducir tecnología innecesaria.

## Dirección de diseño
Calidad Linear/Stripe. Evitar diseño genérico de IA, dashboards repetitivos, gradientes, exceso de tarjetas y sombras, sobrecarga, iconos inconsistentes, tipografía sin jerarquía, componentes duplicados. Priorizar jerarquía, espaciado, tipografía, navegación, tablas, mapas interactivos, visualizaciones, microinteracciones sutiles, estados vacíos, responsive y accesibilidad. Sistema de diseño antes que los módulos.

## Módulos
A Auth y organizaciones · B Gestión de propiedades · C Marketplace público · D CRM de agentes · E Suscripciones · F Inteligencia geoespacial · G Análisis IA de imágenes · H Expediente de la propiedad · I Verificación técnica · J Operaciones de campo · K Gestión documental · L Analítica de ventas · M Panel de administración.

## Inteligencia geoespacial
Por propiedad: coordenadas, dirección geocodificada, polígono del terreno, entorno, vialidades, POIs, imágenes satelitales autorizadas, históricas disponibles, observaciones IA, evidencias, nivel de confianza, fecha de captura, fuente.
Proveedores intercambiables. No simular históricas. No almacenar imágenes sin licencia. No afirmar calle privada, legalidad de construcción ni superficie solo por imagen.

## Verificación humana
Órdenes de servicio, asignación de ingenieros, calendario, visitas, mediciones, fotos, planos, documentos, informes, revisión independiente, aprobación, historial.
Distinguir: declarada / detectada por IA / revisada por profesional / respaldada por documentos / verificada presencialmente. Sin certificación jurídica automática.

## Base de datos y seguridad
Relaciones consistentes, migraciones versionadas, validaciones, acceso por organización, permisos por rol, auditoría, documentos protegidos, almacenamiento privado, políticas, datos personales, validación de entradas, sin acceso entre organizaciones. La propiedad es una entidad independiente de sus publicaciones.

## Flujo por fases
1 Auditoría · 2 PRD, negocio, arquitectura, datos · 3 Sistema visual · 4 Core · 5 Marketplace · 6 SaaS y monetización · 7 Geoespacial · 8 Expediente y verificación · 9 CRM y analytics · 10 QA, seguridad y despliegue. No saltar fases sin criterios de aceptación.

## Calidad
TS estricto, componentes reutilizables, modular, sin duplicación, sin mocks en producción, tests de lógica crítica, errores, loading y empty states, responsive, accesibilidad, documentación. Toda funcionalidad conectada a datos reales o marcada como integración pendiente; no inventar integraciones.

## Reglas de ejecución
No construir todo de golpe; inspeccionar primero; no sobrescribir sin analizar; no cambiar dependencias fundamentales sin justificar; no migraciones destructivas sin aprobación; no datos sensibles reales en pruebas; subagentes cuando aporten; pruebas por módulo; revisión visual con screenshots; documentación al día.
Al cerrar cada fase: qué se construyó, archivos, decisiones, pruebas, problemas, pendientes, siguiente fase.

## Primera tarea propuesta en el brief
Sin escribir funcionalidades: auditoría integral y documentos CLAUDE.md, docs/PRODUCT.md, BUSINESS_MODEL.md, ARCHITECTURE.md, DATABASE.md, DESIGN_SYSTEM.md, GEOINTELLIGENCE.md, VERIFICATION_WORKFLOW.md, ROADMAP.md; configurar agentes, skills y reglas; presentar plan y esperar aprobación.
