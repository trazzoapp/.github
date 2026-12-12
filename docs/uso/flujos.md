# Flujos de uso por rol

> Fuentes: PDF «plan estratégico» (fase 0 y 1, requerimientos F0/F1) y modelos de `@trazzoapp/core` (`trazzo-packages/core/src`). Los pasos marcados *(falta)* no existen hoy según el PDF del 15 nov 2026.

## 1. Alta de empresa (futuro owner)

1. Llega desde el landing (`trazzo.world`). *(falta: botón de registro; hoy todo lleva a «Solicitar acceso»; el registro existe en `app.trazzo.world/register`)*
2. Crea cuenta con correo y confirma el correo (Supabase Auth).
3. Da los datos de la empresa: nombre, teléfono, **subdominio**, logo *(logo: falta)*. Se crea la organización/tenant y queda como **Owner**.
4. Empieza la prueba *(propuesta: 14 días sin tarjeta; falta cobro real)*.
5. Datos completos de la organización (fiscales, marca, contactos): ver [../negocio/organizacion.md](../negocio/organizacion.md).

## 2. Cargar el catálogo (owner, admin, editor)

1. (Opcional) Crea un **proyecto/desarrollo**: nombre, estado, dirección y ubicación en mapa, fechas.
2. Crea **propiedades** dentro del proyecto: título, descripción, precio (MXN), fotos (hasta 50; JPEG/PNG/WebP ≤ 5 MB), superficie, recámaras, baños, zonas, dirección. *(faltan: tipo de propiedad y estado comercial disponible/apartado/vendido)*
3. **Publica** la propiedad (`isPublished`). Aparece en el sitio público.
4. Edita o **borra** (borrado lógico, recuperable). Todo queda en el activity log.

## 3. Publicación del sitio (owner, admin)

- El sitio vive en `<subdominio>.trazzo.world` desde el alta; muestra solo lo publicado.
- Ajustes de marca y plantillas: parcial, con datos de ejemplo (fase 2).
- Dominio propio: fase 2, plan Marca propia.
- Si la suscripción cae en morosidad: tras 5 días de gracia el sitio muestra mantenimiento (`publicTenantSchema.maintenance`) y el panel queda en solo lectura *(falta)*.

## 4. Visitante del sitio público

1. Entra a `empresa.trazzo.world`: portada *(falta)*, listado con filtros *(filtros: falta)*, ficha de detalle.
2. Deja sus datos en el formulario (requiere correo o teléfono) o abre WhatsApp *(sin probar)*.
3. Se crea un **lead** ligado a la propiedad.

## 5. Atender leads (owner, admin, editor)

1. La empresa recibe aviso por correo *(falta)*.
2. En la bandeja de Leads ve el contacto y cambia su estado: nuevo → contactado → cerrado.
3. Asignar responsable: fase 2 *(falta)*.

## 6. Equipo (owner, admin)

1. Invita a un compañero por correo con un rol *(invitación: falta según el PDF; el modelo `invitation` ya existe con estados pending/accepted/revoked/expired)*.
2. Puede suspender, reactivar o dar de baja a un miembro (estados de `user`).

## 7. Plan y facturación (owner)

1. Elige plan y paga con Stripe; gestiona tarjeta en el portal *(falta: hoy simulado)*.
2. Captura datos fiscales; recibe CFDI automático *(falta)*.
3. Cambia de plan o cancela; al cancelar, exportación de datos (fase 3).

## 8. Operación interna de Trazzo

Ver empresas, estado de pago, suspender y reactivar. Hoy se hace desde los paneles de Supabase y Stripe; el admin interno se dejó fuera a propósito con menos de 10 clientes.
