import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "template", "wrapper", "destroyField"]

  add(event) {
    event.preventDefault()
    const content = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, new Date().getTime())
    this.containerTarget.insertAdjacentHTML("beforeend", content)
  }

  remove(event) {
    event.preventDefault()
    const wrapper = event.target.closest("[data-nested-form-target='wrapper']")

    if (wrapper.querySelector("input[name*='[id]']")) {
      // Existing record - mark for destruction
      const destroyField = wrapper.querySelector("[data-nested-form-target='destroyField']")
      if (destroyField) {
        destroyField.value = "true"
      }
      wrapper.style.display = "none"
    } else {
      // New record - just remove from DOM
      wrapper.remove()
    }
  }
}
