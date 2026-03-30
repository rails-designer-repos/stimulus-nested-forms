import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["fields", "template"];

  append() {
    this.fieldsTarget.insertAdjacentHTML("beforeend", this.#templateContent);
  }

  remove(event) {
    const field = event.target.closest("[data-sortable-id-value]");
    const destroyInput = field.querySelector('input[name*="_destroy"]');
    if (destroyInput) {
      destroyInput.value = "1";
      field.hidden = true;
    } else {
      field.remove();
    }
  }

  get #templateContent() {
    return this.templateTarget.innerHTML.replace(/__INDEX__/g, Date.now());
  }
}
