// Load all the controllers within this directory and all subdirectories.
// Controller files must be named *_controller.js or *_controller.ts.
import { application } from "controllers/application"

// Import and register all your controllers from the importmap under controllers/*

import controllers from "./**/*_controller.js"
controllers.forEach((controller) => {
  application.register(controller.name, controller.module.default)
})
```
#### Example (Loading Status and Error Handling)
Use a sample Stimulus controller to handle loading states:

##### LoadingController (`app/javascript/controllers/loading_controller.js`)
```javascript
import { Controller } from "stimulus";

export default class extends Controller {
  static targets = ["submitButton"];

  startLoading() {
    this.submitButtonTarget.classList.add("disabled");
    this.submitButtonTarget.textContent = "Loading...";
  }

  stopLoading() {
    this.submitButtonTarget.classList.remove("disabled");
    this.submitButtonTarget.textContent = "Submit";
  }
}