module LandingHelper
  def category_label_for(slug)
    {
      "monumento"   => "Monumento",
      "museo"       => "Museo",
      "barrio"      => "Barrio",
      "parque"      => "Parque · Naturaleza",
      "gastronomia" => "Gastronomía",
      "nocturna"    => "Vida cultural"
    }[slug] || slug.to_s.humanize
  end

  def map_palette(theme)
    if theme == "oscuro" || theme == "dark"
      {
        paper: "#141414", grid: "#2a2a2a", land: "#1c1c1c",
        water: "#24303a", hill: "#253028", street: "#3a3a3a",
        street_major: "#4d4d4d", ink: "#e8e3d4", ink_soft: "#9a9383",
        dark: true
      }
    else
      {
        paper: "#f5f1e8", grid: "#e6decf", land: "#efe8d6",
        water: "#d9e3e6", hill: "#d8ddc9", street: "#d4c9ac",
        street_major: "#b8a57f", ink: "#3a342a", ink_soft: "#80765e",
        dark: false
      }
    end
  end
end
