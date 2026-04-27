import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["frame", "thumb"]
  static values = { count: Number }

  connect() { this.idx = 0 }

  next() { this.set((this.idx + 1) % Math.max(1, this.countValue)) }
  prev() { this.set((this.idx - 1 + this.countValue) % Math.max(1, this.countValue)) }
  go(event) { this.set(parseInt(event.currentTarget.dataset.index, 10)) }

  keydown(event) {
    if (event.key === "ArrowRight") this.next()
    if (event.key === "ArrowLeft") this.prev()
  }

  set(i) {
    this.idx = i
    this.frameTargets.forEach(f => {
      f.style.opacity = parseInt(f.dataset.index, 10) === i ? 1 : 0
    })
    this.thumbTargets.forEach(t => {
      t.dataset.active = (parseInt(t.dataset.index, 10) === i).toString()
    })
  }
}
