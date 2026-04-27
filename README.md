# Capital · Bogotá — CRM editorial

Landing editorial de Bogotá (estilo revista de viajes) + CRM para gestionar
cada parte de la página: textos, métricas, mapa, puntos de interés, galería,
itinerario y footer.

Implementa el diseño *Landing Bogota.html* exportado desde Claude Design,
construido sobre Rails 8 + Hotwire (Turbo + Stimulus) + SQLite.

## Stack

- Ruby 3.4 / Rails 8.1
- SQLite + Solid Cache / Solid Queue
- Hotwire (Turbo + Stimulus, importmap-rails)
- Propshaft + CSS plano (sin Tailwind, mantiene la estética editorial)
- Fraunces (titular) + Inter (cuerpo) vía Google Fonts

## Arrancar

```bash
bundle install
bin/rails db:setup     # crea + corre seeds (20 POIs, 6 categorías…)
bin/rails server       # http://localhost:3000
```

Si la BD ya existe y solo querés recargar contenidos:

```bash
bin/rails db:seed
```

## Rutas principales

| URL                          | Qué hace                                         |
| ---------------------------- | ------------------------------------------------ |
| `/`                          | Landing pública                                  |
| `/pois/:slug`                | Modal de POI (HTML inyectado vía Stimulus)       |
| `/admin`                     | Dashboard del CRM                                |
| `/admin/site/edit`           | Editor de toda la copy editorial                 |
| `/admin/pois`                | CRUD de puntos de interés                        |
| `/admin/pois/:id`            | Ficha + galería del POI                          |
| `/admin/categories`          | CRUD de categorías (filtros del mapa)            |
| `/admin/metrics`             | Métricas del hero (puntos, barrios, altitud…)    |
| `/admin/map_labels`          | Etiquetas tipográficas del SVG                   |
| `/admin/footer_columns`      | Columnas del footer                              |

## Modelo de datos

- **Site** *(singleton)* — toda la copy editorial: marca, hero, eyebrows,
  títulos, descripciones de cada sección, footer, paleta de acentos, tema
  de mapa.
- **Category** — slug, label, color (filtros del mapa).
- **Poi** — nombre, slug, blurb, dato curioso, cómo llegar, horario,
  dirección, coordenadas (x,y) sobre el lienzo SVG 1000×700, posición,
  estado *publicado*.
- **PoiImage** — galería ordenada del modal.
- **Metric / FooterColumn / MapLabel** — colecciones del Site.

## Cómo se editan partes de la página

| Sección de la landing            | CRM                              |
| -------------------------------- | -------------------------------- |
| Marca, nav, hero, subtítulos     | `/admin/site/edit`               |
| Métricas (3 números del hero)    | `/admin/metrics`                 |
| Encabezado + descripción del mapa| `/admin/site/edit`               |
| Filtros / categorías             | `/admin/categories`              |
| Etiquetas tipográficas del SVG   | `/admin/map_labels`              |
| Pines + ficha + galería          | `/admin/pois`                    |
| Encabezado del grid              | `/admin/site/edit`               |
| Encabezado del itinerario        | `/admin/site/edit`               |
| Tagline, copyright, footer       | `/admin/site/edit` + `footer_columns` |
| Paleta de acentos / tema mapa    | tweaks panel en la landing o `/admin/site/edit` |

## Tweaks rápidos en la landing

El panel flotante de la landing (esquina inferior derecha) cambia el color
acento y alterna mapa papel/oscuro en un clic — los cambios persisten en el
modelo `Site` (no son sólo locales).
