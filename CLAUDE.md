# CLAUDE.md — Capital · Bogotá CRM

Guía para agentes/desarrolladores que toquen este repo. Léelo antes de
modificar código: ahorra tiempo y evita romper invariantes que no son
obvios desde el árbol de archivos.

---

## 1. Qué es este proyecto

Landing editorial **Capital · Bogotá** + CRM para gestionarla.

- **Lado público (`/`)**: una página estilo revista de viajes (Condé Nast
  Traveler / Monocle) con mapa SVG ilustrado de Bogotá, 20 puntos de
  interés con modal grande, grid editorial, planificador de itinerario.
- **Lado privado (`/admin`)**: un CRM que permite editar **cualquier**
  parte de esa página: copy, métricas, categorías (filtros), POIs con
  galería, etiquetas tipográficas del mapa y columnas del footer.

El landing implementa el diseño `Landing Bogota.html` exportado desde
Claude Design (HTML/CSS/JS prototipo) traducido a Rails + Hotwire.

---

## 2. Stack y decisiones

| Capa            | Elección                                  | Por qué                                                                   |
| --------------- | ----------------------------------------- | ------------------------------------------------------------------------- |
| Backend         | Rails 8.1 (Ruby 3.4)                      | Lo pidió el usuario; rapidez de scaffolding                               |
| BD              | SQLite (storage/development.sqlite3)      | Default Rails 8; simple para single-tenant editorial                      |
| Front interactivo | Hotwire (Turbo + Stimulus, importmap)   | Sin build tools; Stimulus controla mapa, modal, gallery, route planner    |
| Estilos         | CSS plano (Propshaft, sin Tailwind)       | La estética editorial requiere tipografía y proporciones específicas      |
| Tipografía      | Fraunces (titulares) + Inter (cuerpo)     | Definidos por el diseño origen; cargados desde Google Fonts               |
| Cache / Jobs    | solid_cache + solid_queue                 | Defaults Rails 8                                                          |

**No hay sistema de autenticación.** El admin está abierto. Antes de
producción real toca añadir Devise/sesión + filtro `before_action` en
`Admin::BaseController`.

---

## 3. Modelo de dominio

```
Site (singleton via Site.current)
  has_many :metrics        (orden — hero "Puntos curados / Barrios / Altitud")
  has_many :footer_columns (título + items[] serializados como JSON)
  has_many :map_labels     (texto + x,y + font_size + letter_spacing + rotation)

Category
  has_many :pois  (restrict_with_error)

Poi
  belongs_to :category
  has_many :poi_images  (orden, dependent: :destroy)
```

Notas clave:

- **`Site.current`** crea el registro singleton la primera vez con
  `Site.default_attributes` (toda la copy editorial está ahí, incluida
  la paleta de acentos y los textos por defecto). Si alguna vez el
  modelo Site queda vacío, llamar a `Site.current` lo regenera.
- **Coordenadas POI** (`x`, `y`) están en el lienzo SVG **1000×700**.
  No son coordenadas geográficas reales; son posiciones estilizadas.
- **`brand_accent`** es un *key* (terracota/esmeralda/indigo/oro) que
  resuelve a un hex via `accent_palette` (JSON serializado). Para el
  color real usar `Site#accent_color`.
- **`nav_links`** y **`accent_palette`** se serializan como JSON
  (`serialize :col, coder: JSON, type: Array`). En formularios usamos
  un campo `nav_links_text` (textarea, una línea por item) que el
  controlador parte por `\n`.
- **`FooterColumn#items`** también es JSON. El admin usa
  `items_text` (getter/setter) que convierte entre array y textarea.
- **`Category.fallback_palette`** mapea slug → `{bg, fg}` para el
  fallback tipográfico de `SmartImage` (cuando una foto Unsplash falla).
  Si añades una categoría nueva con slug que no esté en este mapa, el
  fallback usa `color` o el accent global. Idealmente añade tu slug al
  hash si quieres un look específico.

---

## 4. Mapa de archivos

```
app/
├── controllers/
│   ├── landing_controller.rb            # GET / y GET /pois/:slug (modal)
│   └── admin/
│       ├── base_controller.rb           # layout admin + @site
│       ├── dashboard_controller.rb
│       ├── sites_controller.rb          # edit/update + update_tweak (POST)
│       ├── categories_controller.rb
│       ├── pois_controller.rb           # CRUD + búsqueda + filtro
│       ├── poi_images_controller.rb     # nested bajo /pois/:poi_id
│       ├── metrics_controller.rb
│       ├── footer_columns_controller.rb
│       └── map_labels_controller.rb
│
├── helpers/landing_helper.rb            # category_label_for, map_palette (papel/oscuro)
│
├── javascript/controllers/
│   ├── landing_controller.js            # filtros, fetch modal, route planner
│   ├── modal_controller.js              # backdrop, Esc, integración con landing
│   ├── gallery_controller.js            # ←/→ teclado, thumbs, frames
│   └── smart_image_controller.js        # load/error → muestra/fallback
│
├── views/
│   ├── layouts/
│   │   ├── application.html.erb         # layout público (fonts + importmap)
│   │   └── admin.html.erb               # layout CRM (sidebar oscuro)
│   ├── landing/
│   │   ├── show.html.erb                # estructura completa + tweaks panel
│   │   ├── _map_section.html.erb        # encabezado + filtros + canvas
│   │   ├── _map_svg.html.erb            # SVG ilustrativo de Bogotá + pines
│   │   ├── _poi_card.html.erb           # tarjeta del grid
│   │   ├── _smart_image.html.erb        # img + fallback tipográfico
│   │   └── poi.html.erb                 # contenido del modal (cargado vía fetch)
│   └── admin/
│       ├── dashboard/index.html.erb
│       ├── sites/edit.html.erb          # formulario gigante con toda la copy
│       ├── pois/{index,new,edit,show,_form}
│       ├── poi_images/{new,edit,_form}
│       ├── categories/{index,new,edit,_form}
│       ├── metrics/{index,new,edit,_form}
│       ├── footer_columns/{index,new,edit,_form}
│       └── map_labels/{index,new,edit,_form}
│
└── assets/stylesheets/
    ├── application.css                  # manifest (require_tree)
    ├── landing.css                      # tokens + secciones del landing
    └── admin.css                        # CRM (sidebar, tablas, formularios)
```

**Migrations** en `db/migrate/`. **Seeds** en `db/seeds.rb` (carga 1 site,
6 categorías, 20 POIs, 60 imágenes, 3 métricas, 2 columnas footer y 9
etiquetas de mapa). Es **destructivo** — `delete_all` antes de cargar.

---

## 5. Flujo de la landing

1. `GET /` → `LandingController#show` carga `@site`, `@categories`,
   `@pois` (publicados, ordenados, con eager loading).
2. La view monta un único Stimulus root `data-controller="landing"` con
   los datos serializados como `data-landing-pois-value` (JSON).
3. Click en un pin del SVG (`data-action="click->landing#openPoi"`) o
   en una tarjeta del grid → `fetch('/pois/:slug')` → respuesta HTML
   inyectada en `data-landing-target="modal"`.
4. La respuesta del modal trae **dos** controladores Stimulus
   (`modal gallery`) en el mismo elemento; gallery escucha teclado
   `←`/`→`, modal escucha `Esc` y click fuera.
5. "Añadir al itinerario" guarda en `localStorage` (`bogota.route`) y
   re-renderiza la lista del planner. No hay BD para itinerarios.
6. Tweaks panel (acento + tema mapa) → `button_to update_tweak_admin_site_path`
   → POST con CSRF → `Site#update` → redirect_back → recarga con la
   nueva paleta.

---

## 6. Convenciones

- **Slugs**: se normalizan vía `parameterize` en `before_validation`.
  Tanto `Category#slug` como `Poi#slug` son únicos (validador case
  insensitive).
- **Posición / orden**: cada modelo ordenable tiene `position` y un
  `before_validation :ensure_position` que lo auto-asigna como
  `max + 1` si está en blanco.
- **Imágenes**: `PoiImage#url` apunta a URLs absolutas (Unsplash). No
  hay Active Storage; se descartó al generar la app por simplicidad.
  Si el usuario quiere subir archivos, hay que añadir `active_storage`.
- **Naming de tweak route**: la ruta `post :update_tweak` dentro de un
  `resource :site` (singular) genera el helper
  `update_tweak_admin_site_path` (no `admin_site_update_tweak_path`).
- **Categories controller**: tiene un `def show` que redirige a `edit`
  porque `resources :categories` crea la ruta show pero no la queremos.
- **CSS tokens** en `:root` dentro de `landing.css`
  (`--paper`, `--ink`, `--accent`...). El acento se sobreescribe inline
  en el contenedor del Stimulus controller (`style="--accent: #..."`).

---

## 7. Cómo hacer cambios típicos

**Añadir un POI** (programáticamente o vía CRM):

```ruby
poi = Poi.create!(
  slug: "monumento-x", name: "Monumento X",
  category: Category.find_by(slug: "monumento"),
  neighborhood: "...", address: "...", hours: "...",
  blurb: "...", fact: "...", how_to_arrive: "...",
  x: 600, y: 400, position: 21, published: true
)
poi.poi_images.create!(url: "https://...", position: 1)
```
o ir a `/admin/pois/new`. Las coordenadas (x,y) son aproximadas en el
lienzo 1000×700 — para colocarlas, abrir el SVG y estimar.

**Cambiar la copy del hero**: `/admin/site/edit` → sección "Hero".

**Añadir una categoría nueva**: `/admin/categories/new`. Si quieres que
tenga un fallback tipográfico específico cuando las imágenes fallen,
añade su slug al hash `Category.fallback_palette` en
`app/models/category.rb`.

**Mover una etiqueta del mapa** (ej. "USAQUÉN"): `/admin/map_labels/:id/edit`.
Las coords están en el sistema 1000×700 del SVG.

**Cambiar acento por defecto**: `/admin/site/edit` → "Acento por defecto"
o usar el panel de tweaks de la landing (botón persistido).

---

## 8. Comandos útiles

```bash
bin/rails server                      # http://localhost:3000
bin/rails db:setup                    # crea + migra + seeds
bin/rails db:seed                     # solo seeds (DESTRUCTIVO: borra todo y recarga)
bin/rails db:migrate
bin/rails routes | grep admin         # listar rutas del CRM
bin/rails console                     # Site.current.update(brand_accent: "esmeralda")
```

---

## 9. Cosas que aún no existen y probablemente faltarán

- **Auth**: `/admin` está expuesto sin login.
- **Active Storage / uploads**: las imágenes son URLs externas.
- **Tests**: la app se generó con `--skip-test`. No hay specs.
- **Reordenar drag-and-drop**: el campo `position` se edita a mano.
- **Bulk import** de POIs.
- **Versionado / borradores**: `published: bool` es lo único que hay.
- **i18n**: la copy está hardcoded en español; el campo `Site#locale`
  existe pero no se usa todavía.

---

## 10. Lecciones del diseño origen

El bundle `lifeislife/` (HTML/CSS/JS exportado de Claude Design) sigue
en `/tmp/bogota_design/` mientras se trabaje, pero **no está commiteado**.
Si necesitás re-leerlo: el `chat1.md` en ese bundle explica las
decisiones de diseño (paleta, mapa estilo 2, modal grande, grid debajo
del mapa, planificador). Vale la pena releerlo si vas a tocar la
estética.

Coordenadas, paletas por categoría y secuencia de pines vienen
literalmente de `data/pois.js` y `components/BogotaMap.jsx` del bundle
original. Si las cambias mucho, vas a desincronizar la "geografía
estilizada" del mapa.
