import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["list"]
  static values = { url: String }

  connect() {
    this.draggedItem = null
    this.initDragAndDrop()
  }

  initDragAndDrop() {
    const items = this.listTarget.querySelectorAll("li")

    items.forEach(item => {
      item.setAttribute("draggable", "true")

      item.addEventListener("dragstart", (e) => {
        this.draggedItem = item
        item.classList.add("opacity-50")
        e.dataTransfer.effectAllowed = "move"
      })

      item.addEventListener("dragend", () => {
        item.classList.remove("opacity-50")
        this.draggedItem = null
        this.saveOrder()
      })

      item.addEventListener("dragover", (e) => {
        e.preventDefault()
        e.dataTransfer.dropEffect = "move"
      })

      item.addEventListener("dragenter", (e) => {
        e.preventDefault()
        if (item !== this.draggedItem) {
          item.classList.add("bg-indigo-50")
        }
      })

      item.addEventListener("dragleave", () => {
        item.classList.remove("bg-indigo-50")
      })

      item.addEventListener("drop", (e) => {
        e.preventDefault()
        item.classList.remove("bg-indigo-50")

        if (item !== this.draggedItem) {
          const allItems = [...this.listTarget.querySelectorAll("li")]
          const draggedIndex = allItems.indexOf(this.draggedItem)
          const dropIndex = allItems.indexOf(item)

          if (draggedIndex < dropIndex) {
            item.parentNode.insertBefore(this.draggedItem, item.nextSibling)
          } else {
            item.parentNode.insertBefore(this.draggedItem, item)
          }
        }
      })
    })
  }

  saveOrder() {
    const items = this.listTarget.querySelectorAll("li")
    const projectIds = [...items].map(item => item.dataset.sortableId)

    fetch(this.urlValue, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name='csrf-token']").content
      },
      body: JSON.stringify({ project_ids: projectIds })
    })
  }
}
