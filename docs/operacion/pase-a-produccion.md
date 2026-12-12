# Notas de pase a producción

Pendientes que hay que resolver antes o durante el paso de `develop` a `main` (producción). Marca cada punto al hacerlo y anota la fecha.

## trazzo-webapp: rediseño de acceso y recuperación de contraseña

Origen: [trazzoapp/trazzo-webapp#84](https://github.com/trazzoapp/trazzo-webapp/pull/84).

### Obligatorio

- [ ] **Redirect URL de recuperación en Supabase.** En cada proyecto de Supabase (local, staging, producción): Auth → URL Configuration → Redirect URLs, agregar `<dominio del panel>/api/auth/recovery`. Sin esto, el enlace del correo «recuperar contraseña» no funciona.
- [ ] **Probar la recuperación de punta a punta en staging:** pedir el correo, abrir el enlace, cambiar la contraseña e iniciar sesión con la nueva. Probar también un enlace vencido (debe volver al inicio de sesión con aviso).

### Recomendado

- [ ] **Botón «Usar acceso demo».** Hoy se muestra en todos los entornos y deja las credenciales demo en el código del navegador. Antes de producción, mostrarlo solo en local y staging (o quitar la cuenta demo de producción).
- [ ] **Revisión visual con sesión iniciada:** 404 y error dentro del panel, MFA (código de 6 dígitos) y registro. No se pudieron revisar en local porque la cuenta demo no existía en el Supabase local.

### Conocido, no bloquea

- Tres tests del asistente de organizaciones (`components/organizations/new`) fallan por tiempo cuando la máquina está cargada; solos pasan.
