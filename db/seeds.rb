# Seed: Capital · Bogotá editorial landing
PoiImage.delete_all
Poi.delete_all
Category.delete_all
MapLabel.delete_all
FooterColumn.delete_all
Metric.delete_all
Site.delete_all

site = Site.create!(Site.default_attributes)

site.metrics.create!([
  { label: "Puntos curados", value: "20", position: 1 },
  { label: "Barrios",        value: "11", position: 2 },
  { label: "Altitud",        value: "2.640 m", position: 3 }
])

site.footer_columns.create!([
  { title: "Navegar", items: [ "El mapa", "Los veinte", "Itinerario", "Descargar PDF" ], position: 1 },
  { title: "Contacto", items: [ "hola@capital-bogota.co", "Instagram", "Newsletter mensual" ], position: 2 }
])

site.map_labels.create!([
  { text: "ZIPAQUIRÁ ↑",      x: 180, y: 50,  font_size: 12, letter_spacing: 2,   rotation: 0,  position: 1 },
  { text: "USAQUÉN",          x: 680, y: 95,  font_size: 11, letter_spacing: 1.5, rotation: 0,  position: 2 },
  { text: "CHICÓ / ZONA T",   x: 560, y: 195, font_size: 11, letter_spacing: 1.5, rotation: 0,  position: 3 },
  { text: "CHAPINERO",        x: 550, y: 315, font_size: 11, letter_spacing: 1.5, rotation: 0,  position: 4 },
  { text: "CENTRO",           x: 540, y: 430, font_size: 11, letter_spacing: 1.5, rotation: 0,  position: 5 },
  { text: "LA CANDELARIA",    x: 600, y: 475, font_size: 10, letter_spacing: 1.3, rotation: 0,  position: 6 },
  { text: "SALITRE",          x: 300, y: 370, font_size: 11, letter_spacing: 1.5, rotation: 0,  position: 7 },
  { text: "KENNEDY",          x: 200, y: 550, font_size: 11, letter_spacing: 1.5, rotation: 0,  position: 8 },
  { text: "CERROS ORIENTALES",x: 820, y: 360, font_size: 13, letter_spacing: 3,   rotation: 90, position: 9 }
])

categories_data = [
  { slug: "monumento",   label: "Monumentos",    color: "#c44a2c" },
  { slug: "museo",       label: "Museos",        color: "#8a5a3b" },
  { slug: "barrio",      label: "Barrios",       color: "#b08a3e" },
  { slug: "parque",      label: "Parques",       color: "#2d4a3e" },
  { slug: "gastronomia", label: "Gastronomía",   color: "#a03d3d" },
  { slug: "nocturna",    label: "Vida cultural", color: "#3d5a80" }
]
cats = {}
categories_data.each_with_index do |c, idx|
  cats[c[:slug]] = Category.create!(c.merge(position: idx + 1))
end

pois_data = [
  { id: "monserrate", name: "Cerro de Monserrate", category: "monumento", x: 720, y: 420,
    neighborhood: "Santa Fe", address: "Carrera 2 Este #21-48", hours: "06:30 – 23:30",
    blurb: "El santuario a 3.152 msnm que corona Bogotá. Se sube en funicular, teleférico o caminando por 1.500 escalones.",
    fact: "El Señor Caído de Monserrate, tallado en 1656, es la razón de la peregrinación semanal que lleva siglos sin interrumpirse.",
    how: "Teleférico desde la estación al pie del cerro. Evita subir a pie fuera de horario de romería.",
    images: [
      "https://images.unsplash.com/photo-1619546813926-a78fa6372cd2?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1568805554234-4466f37a1afc?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1617203447128-0dfce0736ae8?w=1600&auto=format&fit=crop"
    ] },
  { id: "plaza-bolivar", name: "Plaza de Bolívar", category: "monumento", x: 660, y: 455,
    neighborhood: "La Candelaria", address: "Cra 7 con Calle 10", hours: "Abierto 24 h",
    blurb: "El corazón cívico del país. Palomas, catedral primada, Capitolio Nacional y la Casa de Nariño a pasos.",
    fact: "La plaza cambió de nombre siete veces antes de bautizarse definitivamente Bolívar en 1846.",
    how: "TransMilenio estación Museo del Oro + 6 cuadras a pie. Los domingos hay ciclovía hasta la plaza.",
    images: [
      "https://images.unsplash.com/photo-1599582350154-2c0e69b5f4f3?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1568805554234-4466f37a1afc?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1599582909646-2b2b1e3d3e3e?w=1600&auto=format&fit=crop"
    ] },
  { id: "museo-oro", name: "Museo del Oro", category: "museo", x: 672, y: 438,
    neighborhood: "Centro", address: "Cra 6 #15-88", hours: "Mar–Sáb 09:00–18:00 · Dom 10:00–16:00",
    blurb: "Más de 34.000 piezas de orfebrería precolombina. La sala de la Ofrenda, a oscuras, es catártica.",
    fact: "Alberga la Balsa Muisca, origen del mito de El Dorado que envió a media Europa a buscar oro imaginario.",
    how: "Estación TransMilenio Museo del Oro. Domingos entrada gratuita.",
    images: [
      "https://images.unsplash.com/photo-1565060169861-2d9b9b8d0a8b?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1578912996078-305d92249aa6?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1582555172866-f73bb12a2ab3?w=1600&auto=format&fit=crop"
    ] },
  { id: "museo-botero", name: "Museo Botero", category: "museo", x: 662, y: 450,
    neighborhood: "La Candelaria", address: "Calle 11 #4-41", hours: "Lun–Sáb 09:00–19:00 · Dom 10:00–17:00",
    blurb: "Donación personal de Fernando Botero: 123 obras suyas + 85 Picasso, Monet, Dalí, Renoir. Y es gratis.",
    fact: "Botero puso una condición al donarla: nunca cobrar entrada. Se ha cumplido desde el año 2000.",
    how: "Dos cuadras al sur de la Plaza de Bolívar, dentro del complejo Manzana Cultural.",
    images: [
      "https://images.unsplash.com/photo-1554907984-15263bfd63bd?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1577083552431-6e5fd01aa342?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1580136579312-94651dfd596d?w=1600&auto=format&fit=crop"
    ] },
  { id: "candelaria", name: "La Candelaria", category: "barrio", x: 665, y: 460,
    neighborhood: "Centro Histórico", address: "Entre Cras 1 y 10, Calles 6 a 14", hours: "Mejor de día",
    blurb: "Casas coloniales en colores saturados, grafiti muralista de clase mundial, cafeterías, hostales y universidades.",
    fact: "Los muros de La Candelaria se consideran una de las galerías de arte urbano más importantes de Latinoamérica.",
    how: "Tour de grafiti a pie (gratis, propina) sale diariamente desde la Plaza de los Periodistas.",
    images: [
      "https://images.unsplash.com/photo-1568805554234-4466f37a1afc?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1591807419505-dfd685c1ab45?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1583319503843-e0147da17c25?w=1600&auto=format&fit=crop"
    ] },
  { id: "usaquen", name: "Usaquén", category: "barrio", x: 640, y: 150,
    neighborhood: "Norte", address: "Cra 6 con Calle 119", hours: "Mercado de pulgas domingos 10:00–17:00",
    blurb: "Antiguo pueblo absorbido por la ciudad. Plaza empedrada, restaurantes de autor y el mercado de pulgas dominical.",
    fact: "Hasta 1954 Usaquén fue un municipio independiente. Aún conserva su propia iglesia parroquial y cabildo.",
    how: "TransMilenio Calle 127 + taxi corto. En bici por la Carrera 7.",
    images: [
      "https://images.unsplash.com/photo-1599582909646-2b2b1e3d3e3e?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1580651214613-f4692d6d138f?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1559060017-445fb9722f2a?w=1600&auto=format&fit=crop"
    ] },
  { id: "parque-simon-bolivar", name: "Parque Simón Bolívar", category: "parque", x: 430, y: 330,
    neighborhood: "Teusaquillo", address: "Calle 53 con Cra 48", hours: "06:00 – 18:00",
    blurb: "El pulmón verde de la ciudad: 113 hectáreas, lago artificial, conciertos masivos y ciclovía dominical.",
    fact: "Más grande que el Central Park de Nueva York en extensión total del sistema metropolitano.",
    how: "TransMilenio Avenida El Dorado. Alquiler de bicis por horas dentro del parque.",
    images: [
      "https://images.unsplash.com/photo-1606046604972-77cc76aee944?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1534430480872-3498386e7856?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1597091862537-9d9d2d1b6040?w=1600&auto=format&fit=crop"
    ] },
  { id: "parque-93", name: "Parque de la 93", category: "parque", x: 570, y: 210,
    neighborhood: "Chicó", address: "Calle 93A con Cra 13", hours: "Abierto 24 h",
    blurb: "Plaza arbolada rodeada de restaurantes, bares y oficinas. Epicentro del after-work bogotano.",
    fact: "En diciembre se llena de luces y un mercado navideño que atrae a toda la ciudad.",
    how: "TransMilenio Calle 85 o Virrey + 8 minutos a pie.",
    images: [
      "https://images.unsplash.com/photo-1597091862537-9d9d2d1b6040?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1559060017-445fb9722f2a?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1580651214613-f4692d6d138f?w=1600&auto=format&fit=crop"
    ] },
  { id: "paloquemao", name: "Plaza de Mercado Paloquemao", category: "gastronomia", x: 510, y: 420,
    neighborhood: "Los Mártires", address: "Av. 19 con Cra 25", hours: "Lun–Sáb 04:30–16:30 · Dom 05:00–14:30",
    blurb: "Frutas que sólo existen en Colombia, flores por kilos y almuerzos caseros a precio de obrero.",
    fact: "Proveedora oficial de los mejores restaurantes de la ciudad desde los años 70.",
    how: "Estación TransMilenio Paloquemao. Madruga: a las 5 a.m. llega la flor.",
    images: [
      "https://images.unsplash.com/photo-1528825871115-3581a5387919?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1542838132-92c53300491e?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1488459716781-31db52582fe9?w=1600&auto=format&fit=crop"
    ] },
  { id: "andres-dc", name: "Andrés D.C.", category: "gastronomia", x: 585, y: 230,
    neighborhood: "Zona T", address: "Calle 82 #12-21", hours: "Lun–Dom 12:00 – 03:00",
    blurb: "Tributo surrealista a la cocina colombiana: cuatro pisos (cielo, tierra, purgatorio, infierno) y banda en vivo.",
    fact: "La carta tiene más de 800 ítems y un menú literal llamado 'biblia'.",
    how: "Zona Rosa, Calle 82 con Carrera 12. Reserva imprescindible los fines de semana.",
    images: [
      "https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=1600&auto=format&fit=crop"
    ] },
  { id: "zona-t", name: "Zona T", category: "nocturna", x: 590, y: 238,
    neighborhood: "Chapinero Alto", address: "Calles 82–85 entre Cras 12–15", hours: "Bares 18:00 – 03:00",
    blurb: "Andén peatonal en forma de T con bares, discotecas, terrazas y crossovers de electrónica a salsa.",
    fact: "En los 90 era un conjunto de bodegas; hoy es el distrito nocturno más denso de la ciudad.",
    how: "TransMilenio Calle 85 + 3 minutos a pie. Taxis y Uber abundantes después de medianoche.",
    images: [
      "https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1572116469696-31de0f17cc34?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1519214605650-76a613ee3245?w=1600&auto=format&fit=crop"
    ] },
  { id: "theatron", name: "Theatron", category: "nocturna", x: 610, y: 330,
    neighborhood: "Chapinero", address: "Calle 58 #10-32", hours: "Vie–Sáb 21:00 – 05:00",
    blurb: "Trece espacios en un antiguo teatro: la discoteca LGBTIQ+ más grande de Latinoamérica.",
    fact: "Cabe hasta 8.000 personas y cada sala tiene DJ y género musical distinto.",
    how: "Taxi directo. Llegar antes de medianoche para evitar fila.",
    images: [
      "https://images.unsplash.com/photo-1571266028243-6f94cc6a6f10?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1519214605650-76a613ee3245?w=1600&auto=format&fit=crop"
    ] },
  { id: "quinta-bolivar", name: "Quinta de Bolívar", category: "museo", x: 700, y: 440,
    neighborhood: "La Candelaria", address: "Calle 20 #2-91 Este", hours: "Mar–Dom 09:00–17:00",
    blurb: "Casa de campo donde vivió Simón Bolívar. Jardines, naranjos y una mirada íntima al Libertador.",
    fact: "La casa fue un regalo del Congreso en 1820 por sus servicios a la independencia.",
    how: "A pie desde Plaza de Bolívar, 15 minutos cuesta arriba. Llevar abrigo.",
    images: [
      "https://images.unsplash.com/photo-1577083552431-6e5fd01aa342?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1580136579312-94651dfd596d?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1554907984-15263bfd63bd?w=1600&auto=format&fit=crop"
    ] },
  { id: "maloka", name: "Maloka", category: "museo", x: 380, y: 420,
    neighborhood: "Salitre", address: "Cra 68D #24A-51", hours: "Mar–Dom 08:00–17:00",
    blurb: "Centro interactivo de ciencia con cine de domo y exposiciones de biología, espacio y energía.",
    fact: "Fue el primer Cinedomo de Latinoamérica cuando abrió en 1998.",
    how: "TransMilenio Salitre - El Greco. Ideal con niños y días de lluvia.",
    images: [
      "https://images.unsplash.com/photo-1507413245164-6160d8298b31?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1581093588401-fbb62a02f120?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=1600&auto=format&fit=crop"
    ] },
  { id: "jardin-botanico", name: "Jardín Botánico", category: "parque", x: 420, y: 300,
    neighborhood: "Engativá", address: "Calle 63 #68-95", hours: "Mar–Dom 08:00–17:00",
    blurb: "Muestra representativa de los ecosistemas andinos: páramo bajo techo, orquídeas y robles centenarios.",
    fact: "Tiene más de 19.000 plantas vivas y el único tropicario con clima de páramo controlado de Colombia.",
    how: "Transmilenio Salitre + caminata. Mapas impresos gratis en la entrada.",
    images: [
      "https://images.unsplash.com/photo-1466692476868-aef1dfb1e735?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1502331538081-041522531548?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1534430480872-3498386e7856?w=1600&auto=format&fit=crop"
    ] },
  { id: "chorro-quevedo", name: "Chorro de Quevedo", category: "barrio", x: 675, y: 445,
    neighborhood: "La Candelaria", address: "Calle 12B con Cra 2", hours: "Mejor a partir de 15:00",
    blurb: "Plaza fundacional: según la leyenda, aquí se fundó Bogotá en 1538. Hoy es un patio de cuenteros y chicha.",
    fact: "Bogotá tiene tres 'sitios de fundación' reclamados; este es el que se ganó el mito.",
    how: "A pie desde la Plaza de Bolívar, subiendo la Calle 12. Ruta nocturna con guía recomendada.",
    images: [
      "https://images.unsplash.com/photo-1591807419505-dfd685c1ab45?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1568805554234-4466f37a1afc?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1583319503843-e0147da17c25?w=1600&auto=format&fit=crop"
    ] },
  { id: "andres-chia", name: "Andrés Carne de Res (Chía)", category: "gastronomia", x: 620, y: 55,
    neighborhood: "Chía (afueras)", address: "Calle 3 #11A-56, Chía", hours: "Jue–Dom 12:00 – 04:00",
    blurb: "La versión original. Una cantina teatral de 4 hectáreas con rituales, desfiles y 18 barras temáticas.",
    fact: "Fue catalogada por The Guardian como una de las 50 mejores experiencias gastronómicas del mundo.",
    how: "40 min al norte. Van contratada o taxi ida y vuelta. Reserva con dos semanas de anticipación.",
    images: [
      "https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=1600&auto=format&fit=crop"
    ] },
  { id: "cerros-orientales", name: "Cerros Orientales", category: "parque", x: 740, y: 360,
    neighborhood: "Toda la franja este", address: "Quebrada La Vieja, Chapinero Alto", hours: "Sendero 05:00–10:00",
    blurb: "Senderos de niebla y bosque andino a pasos de la ciudad. Quebrada La Vieja es el favorito de los locales.",
    fact: "Los cerros marcan el límite este de Bogotá desde hace 450 años; por ley no se puede construir arriba.",
    how: "Entrada por Calle 71 con Cra 4 Este. Cupo limitado, llegar temprano.",
    images: [
      "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1519681393784-d120267933ba?w=1600&auto=format&fit=crop"
    ] },
  { id: "catedral-sal", name: "Catedral de Sal (Zipaquirá)", category: "monumento", x: 580, y: 30,
    neighborhood: "Zipaquirá", address: "Parque de la Sal, Zipaquirá", hours: "Lun–Dom 09:00–17:30",
    blurb: "Catedral tallada 200 metros bajo tierra en una mina de sal. 14 capillas y un túnel procesional de luces.",
    fact: "Hay 250.000 toneladas de sal extraídas durante su construcción.",
    how: "Tren turístico sabatino desde la Estación de la Sabana, o bus desde Portal del Norte (1h 20m).",
    images: [
      "https://images.unsplash.com/photo-1541872703-74c5e44368f5?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1470163395405-d2b80e7450ef?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1519681393784-d120267933ba?w=1600&auto=format&fit=crop"
    ] },
  { id: "teatro-colon", name: "Teatro Colón", category: "nocturna", x: 664, y: 448,
    neighborhood: "La Candelaria", address: "Calle 10 #5-32", hours: "Taquilla Lun–Vie 10:00–17:00 · Funciones noche",
    blurb: "Ópera, ballet y concierto sinfónico en un teatro neoclásico de 1892. Telón pintado por Annibale Gatti.",
    fact: "Fue restaurado durante 6 años y reabrió en 2014 con acústica de clase internacional.",
    how: "A 100 m de la Plaza de Bolívar. Mirar cartelera del Ministerio de Cultura.",
    images: [
      "https://images.unsplash.com/photo-1508009603885-50cf7c579365?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=1600&auto=format&fit=crop",
      "https://images.unsplash.com/photo-1514533212735-5df27d970db0?w=1600&auto=format&fit=crop"
    ] }
]

pois_data.each_with_index do |p, idx|
  poi = Poi.create!(
    slug: p[:id],
    name: p[:name],
    category: cats[p[:category]],
    neighborhood: p[:neighborhood],
    address: p[:address],
    hours: p[:hours],
    blurb: p[:blurb],
    fact: p[:fact],
    how_to_arrive: p[:how],
    x: p[:x], y: p[:y],
    position: idx + 1,
    published: true
  )
  p[:images].each_with_index do |url, i|
    poi.poi_images.create!(url: url, position: i + 1)
  end
end

puts "Seeded #{Site.count} site, #{Category.count} categories, #{Poi.count} POIs, #{PoiImage.count} images, #{Metric.count} metrics, #{FooterColumn.count} footer columns, #{MapLabel.count} map labels."
