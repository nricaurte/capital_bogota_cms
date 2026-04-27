import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["backdrop", "card"]

  backdropClick(event) {
    if (event.target === this.backdropTarget) this.close()
  }

  keydown(event) {
    if (event.key === "Escape") this.close()
  }

  close() {
    const landing = document.querySelector("[data-controller~='landing']")
    if (landing) {
      const ctrl = this.application.getControllerForElementAndIdentifier(landing, "landing")
      if (ctrl) { ctrl.closeModal(); return }
    }
    this.element.remove()
    document.body.style.overflow = ""
  }
}
