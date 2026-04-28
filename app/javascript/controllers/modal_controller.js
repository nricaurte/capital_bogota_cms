import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["backdrop", "card"]

  connect() {
    this.previouslyFocused = document.activeElement
    const closeBtn = this.element.querySelector(".modal-close")
    if (closeBtn) closeBtn.focus()
  }

  disconnect() {
    if (this.previouslyFocused && typeof this.previouslyFocused.focus === "function") {
      this.previouslyFocused.focus()
    }
  }

  backdropClick(event) {
    if (event.target === this.backdropTarget) this.close()
  }

  keydown(event) {
    if (event.key === "Escape") this.close()
  }

  trapTab(event) {
    if (event.key !== "Tab") return
    const focusables = this._focusables()
    if (focusables.length === 0) return
    const first = focusables[0]
    const last = focusables[focusables.length - 1]
    const active = document.activeElement
    if (event.shiftKey && active === first) {
      event.preventDefault()
      last.focus()
    } else if (!event.shiftKey && active === last) {
      event.preventDefault()
      first.focus()
    }
  }

  _focusables() {
    const sel = 'a[href], button:not([disabled]), [tabindex]:not([tabindex="-1"]), input:not([disabled]), select:not([disabled]), textarea:not([disabled])'
    return Array.from(this.element.querySelectorAll(sel))
      .filter(el => !el.hasAttribute("hidden") && el.offsetParent !== null)
  }

  close() {
    const landing = document.querySelector("[data-controller~='landing']")
    if (landing) {
      const ctrl = this.application.getControllerForElementAndIdentifier(landing, "landing")
      if (ctrl) {
        ctrl.closeModal()
        if (this.previouslyFocused && typeof this.previouslyFocused.focus === "function") {
          this.previouslyFocused.focus()
        }
        return
      }
    }
    this.element.remove()
    document.body.style.overflow = ""
    if (this.previouslyFocused && typeof this.previouslyFocused.focus === "function") {
      this.previouslyFocused.focus()
    }
  }
}
