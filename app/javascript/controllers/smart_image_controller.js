import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["img", "fallback"]

  connect() {
    if (!this.hasImgTarget) return
    const img = this.imgTarget
    if (img.complete && img.naturalWidth > 0) {
      this._show()
    } else {
      img.addEventListener("load", () => this._show())
      img.addEventListener("error", () => this._fail())
    }
  }

  _show() {
    if (this.hasImgTarget) this.imgTarget.style.opacity = 1
    if (this.hasFallbackTarget) this.fallbackTarget.style.display = "none"
  }

  _fail() {
    if (this.hasImgTarget) this.imgTarget.remove()
    if (this.hasFallbackTarget) this.fallbackTarget.style.display = "flex"
  }
}
