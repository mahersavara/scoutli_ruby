import { Controller } from "@hotwired/stimulus"
import L from "leaflet"

export default class extends Controller {
  static values = {
    discoveries: Array
  }

  connect() {
    if (this.map) {
      this.map.remove();
    }

    this.map = L.map(this.element);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(this.map);

    const markers = [];
    this.discoveriesValue.forEach(discovery => {
      if (discovery.latitude && discovery.longitude) {
        const marker = L.marker([discovery.latitude, discovery.longitude])
          .bindPopup(`<b>${discovery.name}</b><br>${discovery.description.substring(0, 50)}...`);
        markers.push(marker);
      }
    });

    if (markers.length > 0) {
      const group = L.featureGroup(markers).addTo(this.map);
      this.map.fitBounds(group.getBounds(), { padding: [50, 50] });
    } else {
      this.map.setView([21.02, 105.85], 5); // Default view if no markers
    }
  }

  disconnect() {
    if (this.map) {
      this.map.remove();
    }
  }
}