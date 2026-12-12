# Landing y CMS

## Landing (`trazzo-landing`, trazzo.world)
Página comercial de Trazzo en español e inglés. Lee contenido de `trazzo-cms` (`lib/cms/get-cms-url.ts:3`, `CMS_URL`), no del API. El formulario guarda el contacto en el CMS (`src/app/api/leads/route.ts`).

Para fase 1 necesita: precios confirmados, botón de registro hacia `app.trazzo.world/register`, términos y aviso de privacidad, y retirar promesas no cumplidas (PDF, «Lo que falta para vender»).

## CMS (`trazzo-cms`, cms.trazzo.world)
Strapi 5: landing, artículos, autores, categorías, páginas legales, ajustes y leads del landing (`trazzo-cms/README.md:9-16`). **No guarda datos de clientes.** Droplet con Docker y Caddy.

Pendientes de operación (PDF): token del landing limitado a crear contactos, respaldos, imágenes en un Space.

Nota: los leads del landing (prospectos de Trazzo) son distintos de los leads del sitio de clientes (contactos de cada empresa).
