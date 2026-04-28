import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "filters", "pin", "card", "modal",
    "routeContainer", "routeEmpty", "routeBody", "routeList",
    "routeStops", "routeTime", "routeDays", "mapSection", "copyRouteLink"
  ]
  static values = {
    accent: String,
    mapTheme: String,
    pois: Array,
    preloadedRoute: Array
  }

  connect() {
    this.activeCategory = "all"
    this.routeIds = JSON.parse(localStorage.getItem("bogota.route") || "[]")

    if (this.hasPreloadedRouteValue && this.preloadedRouteValue.length > 0) {
      this.routeIds = this.preloadedRouteValue.map(r => ({
        id: String(r.id),
        slug: r.slug,
        name: r.name,
        neighborhood: r.neighborhood,
        address: r.address
      }))
      this._persistRoute()
      this.renderRoute()
      requestAnimationFrame(() => {
        document.getElementById("route")?.scrollIntoView({ behavior: "smooth", block: "start" })
      })
    } else {
      this.renderRoute()
    }
  }

  filter(event) {
    const slug = event.currentTarget.dataset.category
    this.activeCategory = slug
    this.filtersTarget.querySelectorAll("[data-category]").forEach(btn => {
      btn.dataset.active = (btn.dataset.category === slug).toString()
    })
    this.applyFilter()
  }

  applyFilter() {
    const slug = this.activeCategory
    this.pinTargets.forEach(pin => {
      const visible = slug === "all" || pin.dataset.pinCategory === slug
      pin.dataset.dim = (!visible).toString()
      pin.style.opacity = visible ? "1" : "0.15"
      pin.style.pointerEvents = visible ? "auto" : "none"
    })
    this.cardTargets.forEach(card => {
      const visible = slug === "all" || card.dataset.poiCategory === slug
      card.style.display = visible ? "" : "none"
    })
  }

  openPoi(event) {
    const slug = event.currentTarget.dataset.pinSlug
    if (!slug) return
    if (event.currentTarget.dataset.dim === "true") return
    this.fetchPoi(slug)
  }

  openCardPoi(event) {
    if (event.type === "keydown" && event.key === " ") event.preventDefault()
    const slug = event.currentTarget.dataset.poiSlug
    this.fetchPoi(slug)
  }

  async fetchPoi(slug) {
    const res = await fetch(`/pois/${slug}`, { headers: { Accept: "text/html" }})
    if (!res.ok) return
    const html = await res.text()
    this.modalTarget.innerHTML = html
    document.body.style.overflow = "hidden"
  }

  closeModal() {
    this.modalTarget.innerHTML = ""
    document.body.style.overflow = ""
  }

  // Pin hover halo
  pinTargetConnected(pin) {
    pin.addEventListener("mouseenter", () => this._setPinHover(pin, true))
    pin.addEventListener("mouseleave", () => this._setPinHover(pin, false))
  }

  _setPinHover(pin, on) {
    const halo  = pin.querySelector(".pin-halo")
    const label = pin.querySelector(".pin-label")
    if (halo)  halo.setAttribute("opacity", on ? "0.25" : "0")
    if (label) label.setAttribute("opacity", on ? "1" : "0")
  }

  // Route planner
  addRouteFromModal(event) {
    const id = event.currentTarget.dataset.poiId
    const slug = event.currentTarget.dataset.poiSlug
    const name = event.currentTarget.dataset.poiName
    const neighborhood = event.currentTarget.dataset.poiNeighborhood
    const address = event.currentTarget.dataset.poiAddress
    if (!this.routeIds.find(r => r.id === id)) {
      this.routeIds.push({ id, slug, name, neighborhood, address })
      this._persistRoute()
      this.renderRoute()
    }
    event.currentTarget.dataset.inRoute = "true"
    event.currentTarget.textContent = "✓ En tu itinerario"
  }

  removeRoute(event) {
    const id = event.currentTarget.dataset.poiId
    this.routeIds = this.routeIds.filter(r => r.id !== id)
    this._persistRoute()
    this.renderRoute()
  }

  clearRoute() {
    this.routeIds = []
    this._persistRoute()
    this.renderRoute()
  }

  copyRouteLink(event) {
    const btn = event.currentTarget
    if (this.routeIds.length === 0) return
    const slugs = this.routeIds.map(r => r.slug).filter(Boolean).join(",")
    const url = `${location.origin}/ruta/${slugs}`
    navigator.clipboard.writeText(url)
    const original = btn.textContent
    btn.textContent = "¡Copiado!"
    setTimeout(() => { btn.textContent = original }, 1500)
  }

  _persistRoute() {
    localStorage.setItem("bogota.route", JSON.stringify(this.routeIds))
  }

  renderRoute() {
    const count = this.routeIds.length
    if (count === 0) {
      this.routeEmptyTarget.hidden = false
      this.routeBodyTarget.hidden = true
      if (this.hasCopyRouteLinkTarget) this.copyRouteLinkTarget.disabled = true
      return
    }
    this.routeEmptyTarget.hidden = true
    this.routeBodyTarget.hidden = false
    this.routeListTarget.innerHTML = this.routeIds.map((r, i) => `
      <li class="route-item">
        <div class="route-item__num">${String(i + 1).padStart(2, "0")}</div>
        <div>
          <div class="route-item__name">${this._escape(r.name)}</div>
          <div class="route-item__meta">${this._escape(r.neighborhood || "")} · ${this._escape(r.address || "")}</div>
        </div>
        <button class="route-item__remove" data-action="landing#removeRoute" data-poi-id="${r.id}">Quitar</button>
      </li>
    `).join("")
    this.routeStopsTarget.textContent = count
    const minutes = count > 1 ? (count - 1) * 25 : 0
    this.routeTimeTarget.textContent = `~${minutes} min`
    this.routeDaysTarget.textContent =
      count <= 4 ? "Media jornada" :
      count <= 7 ? "1 día completo" : "2+ días"
    if (this.hasCopyRouteLinkTarget) this.copyRouteLinkTarget.disabled = false
  }

  _escape(s) {
    const div = document.createElement("div")
    div.textContent = s
    return div.innerHTML
  }
}
