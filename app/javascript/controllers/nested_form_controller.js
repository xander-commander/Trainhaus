import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["template", "container", "number"]
  static values = { placeholder: String }

  connect() {
    this.updateNumbers()
  }

  add(event) {
    event.preventDefault()

    // Rails needs a different index for every new nested record.
    const uniqueIndex = `${Date.now()}${Math.floor(Math.random() * 100000)}`
    // Creates an all-number ID because Rails accepts numbered nested form rows.
    const fields = this.templateTarget.innerHTML.replaceAll(
      this.placeholderValue,
      uniqueIndex
    )

    this.containerTarget.insertAdjacentHTML("beforeend", fields)
    this.updateNumbers()
  }

  remove(event) {
    event.preventDefault()

    const wrapper = event.currentTarget.closest("[data-nested-form-wrapper]")
    const destroyField = wrapper.querySelector('input[name$="[_destroy]"]')

    // Unsaved rows can disappear; saved rows must tell Rails to delete them.
    if (wrapper.dataset.newRecord === "true") {
      wrapper.remove()
    } else {
      destroyField.value = "1"
      wrapper.hidden = true
    }

    this.updateNumbers()
  }

  updateNumbers() {
    // Renumbers visible milestones after a row is added or removed.
    this.numberTargets
      .filter((element) => !element.closest("[data-nested-form-wrapper]").hidden)
      .forEach((element, index) => {
        element.textContent = index + 1
      })
  }
}
