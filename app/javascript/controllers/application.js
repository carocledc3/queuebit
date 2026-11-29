import { Application } from "@hotwired/stimulus"
import NestedForm from "@stimulus-components/rails-nested-form"
import Cocooned from '@notus.sh/cocooned'
Cocooned.start()
const application = Application.start()

// Configure Stimulus development experience
application.debug = false
window.Stimulus   = application

export { application }


export default class extends NestedForm {
  connect() {
    super.connect()
    console.log("Do what you want here.")
  }
}