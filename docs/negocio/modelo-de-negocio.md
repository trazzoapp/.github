# Modelo de negocio

> Fuente principal: `Trazzo plan estratégico por fases.pdf` (14 nov 2026, en la raíz del workspace), secciones «Resumen» y «Producto acotado».

## Qué vende Trazzo hoy

Una sola cosa: una **licencia B2B mensual** que da a una empresa del sector inmobiliario y de la construcción:

1. un **panel** (`app.trazzo.world`) para cargar su catálogo, y
2. un **sitio público** propio (`empresa.trazzo.world`) que muestra ese catálogo y **capta contactos** (leads).

El CRM de obra, el cotizador, la app móvil y la bolsa de trabajo son fases posteriores y solo se construyen si los clientes de la licencia los piden (ver [fases.md](fases.md)).

## Qué cambió respecto al plan del 30 oct 2026

- **Un producto, no tres.** El plan original lanzaba CRM, sitios y bolsa de trabajo a la vez; ahora el sitio con catálogo es la entrada y lo demás es expansión.
- **El orden lo dicta el cliente.** La fase 2 sirve para conocer a los clientes y decidir con evidencia la fase 3.
- **Cimientos antes de vender.** Registro, cobro y publicación tienen que funcionar sin ayuda.

## Límites del alcance actual

| Dimensión | Dentro | Fuera por ahora |
| --- | --- | --- |
| Cliente | Empresas (B2B): constructoras, desarrolladoras, inmobiliarias, despachos | Trabajadores, compradores finales, público general |
| Producto | Panel de catálogo, sitio público por empresa, captación de contactos | CRM de obra, cotizador, motor de precios |
| Cobro | Suscripción mensual o anual con factura fiscal (CFDI) | Créditos, microtransacciones, cobro por contacto |
| Canales | Web (panel y sitio) | App móvil, bolsa de trabajo |
| Usuarios | Pocos usuarios por empresa con roles simples | Asientos por perfil con precio distinto |

«Catálogo» = propiedades, desarrollos o proyectos de portafolio, lo que el código modela como `listings` (confirmado el 14 nov 2026).

## Cómo gana dinero

Ingreso recurrente por suscripción desde el primer mes. Planes y precios en [planes-y-facturacion.md](planes-y-facturacion.md); **los precios no están confirmados**.

## Indicadores que se siguen desde la fase 1

Ingreso recurrente mensual (MRR), clientes activos, fichas publicadas por cliente, contactos generados por sitio y costo de adquisición por cliente.

## Riesgos de negocio

| Riesgo | Efecto | Respuesta prevista |
| --- | --- | --- |
| El sitio no genera contactos | Cancelación a los pocos meses | Medir contactos por sitio desde fase 1; posicionamiento (SEO) en fase 2 |
| Competencia de creadores de sitios genéricos y portales | El precio parece caro frente a opciones gratis | Vender el catálogo especializado y el arranque asistido, no «una página web» |
| Dispersión hacia CRM, móvil o bolsa | Ninguna fase se termina | Respetar las condiciones de salida |
| Fuga de datos entre empresas | Pérdida de confianza, exposición legal | Pruebas de aislamiento obligatorias (fase 0) |
| CFDI mal emitido | Problemas con el SAT y el cliente | Validar datos fiscales al capturarlos; probar el flujo antes de vender |
| Dependencia de una sola persona | El proyecto se detiene | Documentar la operación; pocos repos activos |

## Equipo

El plan asume un equipo muy chico: fases 0 y 1 caben en una persona de desarrollo; ventas y soporte iniciales los lleva el fundador.
