# Planes y facturación

> Fuente: `Trazzo plan estratégico por fases.pdf`, secciones «Modelo comercial y precios», «Fase 1» y «Necesidades».
> **Ningún precio está confirmado.** Las cifras son las del plan, en MXN sin IVA, marcadas como propuesta.

## Planes propuestos

| Plan | Incluye | Precio propuesto | Disponible en |
| --- | --- | --- | --- |
| Esencial | Subdominio, una plantilla, hasta 15 fichas, 2 usuarios | $499 / mes | Fase 1 |
| Marca propia | Dominio propio, plantillas premium, sin aviso «hecho con Trazzo» | $1,499 / mes | Fase 2 |
| Diseño a medida | Adaptación de colores, estilos y componentes | $4,500 pago único | Fase 2 |

En pausa hasta su fase: planes de CRM ($1,999 a $12,499) y cobro por contacto de la bolsa de trabajo.

## Ajustes propuestos, por confirmar

- Prueba de **14 días sin tarjeta**.
- **Plan anual** con dos meses de descuento (permite cobrar por transferencia).
- Límite por **fichas**, no por usuarios; los asientos se cobran hasta la fase 3.
- Un **nivel intermedio** entre 15 fichas y Marca propia si los primeros clientes superan el límite.
- **Arranque asistido** gratis para los primeros clientes a cambio de la entrevista de fase 2.

Se retiran de los términos por ahora: garantía de disponibilidad 99.5 %, cierre de sesiones por IP y cargos por almacenamiento.

## Cómo se cobra (fase 1)

- **Suscripción con Stripe**, periodo de prueba y portal de cliente para gestionar el pago. Hoy el cobro es **simulado**.
- **Factura fiscal**: captura de datos fiscales y emisión automática del **CFDI** al cobrar (proveedor sugerido: Facturapi; por confirmar).
- **Morosidad**: 5 días de gracia; después el sitio muestra mantenimiento y el panel queda en solo lectura.
- Mientras no exista Stripe: enlace de pago y factura a mano.

## Requisitos no técnicos (bloquean la fase 1)

Cuenta de Stripe México verificada · proveedor de CFDI y certificados de sello · persona física o moral con régimen fiscal definido · términos de servicio y aviso de privacidad.

## Lo que hay en el código

Ver [../producto/webapp.md](../producto/webapp.md) (pantalla Plan & billing) y [../producto/api.md](../producto/api.md).
