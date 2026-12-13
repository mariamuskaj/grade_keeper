import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["row"]

  filter(event) {
    const semester = event.target.value
    this.rowTargets.forEach(row => {
      row.hidden = semester !== "" && row.dataset.semester !== semester
    })
  }

  stats(event) {
    event.preventDefault()
    alert(event.target.dataset.stats)
  }
}
