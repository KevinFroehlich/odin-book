import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["form"]

  toggle() {
    console.log("connected")
    this.formTarget.hidden = !this.formTarget.hidden
  }
}