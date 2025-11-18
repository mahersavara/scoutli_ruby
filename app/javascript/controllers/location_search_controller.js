import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["radius"]

  findNearMe() {
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition((position) => {
        const latitude = position.coords.latitude
        const longitude = position.coords.longitude
        const radius = this.radiusTarget.value

        // Store coordinates in sessionStorage
        sessionStorage.setItem("userLatitude", latitude)
        sessionStorage.setItem("userLongitude", longitude)

        // Redirect to the current page with location parameters
        window.location.href = `${window.location.pathname}?latitude=${latitude}&longitude=${longitude}&radius=${radius}`
      }, (error) => {
        console.error("Error getting location:", error)
        alert("Could not get your location. Please ensure location services are enabled and granted permission.")
      })
    } else {
      alert("Geolocation is not supported by your browser.")
    }
  }
}