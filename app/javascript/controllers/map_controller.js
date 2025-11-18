import { Controller } from "@hotwired/stimulus"
import L from "leaflet"

// Controller for a single map instance on the show page
export default class extends Controller {
  static values = {
    latitude: Number,
    longitude: Number
  }

  connect() {
    if (this.latitudeValue === 0 || this.longitudeValue === 0) {
      this.element.style.display = "none"
      return
    }

    this.map = L.map(this.element).setView([this.latitudeValue, this.longitudeValue], 13);

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
    }).addTo(this.map);

    L.marker([this.latitudeValue, this.longitudeValue]).addTo(this.map);
  }

  disconnect() {
    this.map.remove();
  }
}
