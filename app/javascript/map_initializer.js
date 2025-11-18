console.log("map_initializer.js loaded and running!");
document.addEventListener("DOMContentLoaded", function() {
  const mapElement = document.getElementById("map");
  if (mapElement) {
    const discoveriesData = JSON.parse(mapElement.dataset.discoveries);

    const userLat = sessionStorage.getItem("userLatitude");
    const userLon = sessionStorage.getItem("userLongitude");

    const map = L.map('map');
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

    const markers = [];
    discoveriesData.forEach(discovery => {
      if (discovery.latitude && discovery.longitude) {
        const marker = L.marker([discovery.latitude, discovery.longitude])
          .bindPopup(`<b>${discovery.name}</b><br>${discovery.description.substring(0, 50)}...`);
        markers.push(marker);
      }
    });

    if (markers.length > 0) {
      const group = L.featureGroup(markers).addTo(map);
      if (userLat && userLon) {
        map.setView([userLat, userLon], 12);
        L.circle([userLat, userLon], { radius: 200, color: 'blue' }).addTo(map);
        sessionStorage.removeItem("userLatitude");
        sessionStorage.removeItem("userLongitude");
      } else {
        map.fitBounds(group.getBounds());
      }
    } else if (userLat && userLon) {
      map.setView([userLat, userLon], 12);
    } else {
      map.setView([21.02, 105.85], 5); // Default view if no markers and no user location
    }
  }
});
