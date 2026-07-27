import { Controller } from "@hotwired/stimulus"
// Imports Stimulus so this controller can manage the page theme.

export default class extends Controller {
// Creates the shared light-and-dark theme controller.

  static targets = ["label"]
  // Finds every theme-button label inside the connected layout.

  connect() {
  // Runs automatically whenever the layout loads.

    const savedTheme = window.localStorage.getItem("theme")
    // Reads the theme the user previously selected in this browser.

    const prefersDark = window.matchMedia("(prefers-color-scheme: dark)").matches
    // Checks whether the user's device prefers dark mode.

    const startingTheme = savedTheme || (prefersDark ? "dark" : "light")
    // Uses the saved theme first and the device preference as a fallback.

    this.applyTheme(startingTheme)
    // Applies the chosen starting theme to the page.
  }
  // Ends the connect method.

  toggle() {
  // Runs when the user clicks the theme button.

    const nextTheme = document.documentElement.classList.contains("dark") ? "light" : "dark"
    // Chooses the opposite of the theme currently displayed.

    this.applyTheme(nextTheme)
    // Applies and saves the newly selected theme.
  }
  // Ends the toggle method.

  applyTheme(theme) {
  // Applies one theme name to the complete page.

    const darkMode = theme === "dark"
    // Converts the theme name into a true-or-false dark-mode value.

    document.documentElement.classList.toggle("dark", darkMode)
    // Adds or removes Tailwind's dark class from the page.

    window.localStorage.setItem("theme", theme)
    // Saves the choice so it remains after a refresh.

    this.labelTargets.forEach((label) => {
    // Updates every visible theme-button label.

      label.textContent = darkMode ? "Light mode" : "Dark mode"
      // Describes the theme the button will switch to next.
    })
    // Ends the theme-label loop.
  }
  // Ends the applyTheme method.
}
// Ends the shared theme controller.
