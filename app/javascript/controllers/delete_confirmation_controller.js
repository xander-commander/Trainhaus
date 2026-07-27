import { Controller } from "@hotwired/stimulus"
// Imports Stimulus so this file can control the confirmation modal.

export default class extends Controller {
// Creates the controller used by each assignment's delete section.

  static targets = ["dialog", "warningStep", "typingStep", "input", "submit"]
  // Identifies both safety steps, the modal, input, and delete button.

  static values = { name: String }
  // Receives the assignment title stored in the page's HTML.

  open(event) {
  // Runs when the admin clicks the first Delete button.

    event.preventDefault()
    // Prevents the opening button from performing another action.

    this.inputTarget.value = ""
    // Clears text left over from an earlier confirmation attempt.

    this.submitTarget.disabled = true
    // Disables the real delete button whenever the modal opens.

    this.warningStepTarget.classList.remove("hidden")
    // Makes the Are you sure step visible whenever the modal opens.

    this.typingStepTarget.classList.add("hidden")
    // Hides the title-typing step until the admin chooses to continue.

    this.dialogTarget.showModal()
    // Opens the custom modal above the assignments page.
  }
  // Ends the open method.

  showTypingStep(event) {
  // Runs when the admin confirms the first Are you sure question.

    event.preventDefault()
    // Prevents the continue button from performing another action.

    this.warningStepTarget.classList.add("hidden")
    // Hides the first safety question.

    this.typingStepTarget.classList.remove("hidden")
    // Shows the final title-typing safety step.

    this.inputTarget.focus()
    // Places the typing cursor inside the confirmation field.
  }
  // Ends the showTypingStep method.

  close() {
  // Runs when the admin clicks Cancel.

    this.dialogTarget.close()
    // Closes the modal without deleting the assignment.
  }
  // Ends the close method.

  check() {
  // Runs whenever the admin changes the confirmation text.

    const requiredText = `delete ${this.nameValue}`
    // Combines the word delete, one space, and the assignment title.

    this.submitTarget.disabled = this.inputTarget.value !== requiredText
    // Enables deletion only when the complete delete phrase matches exactly.
  }
  // Ends the check method.
}
// Ends the delete-confirmation controller.
