fetch("xml/fichajes.xml")
  .then(res => res.text())
  .then(texto => {

    const xml = new DOMParser().parseFromString(texto, "text/xml");
    const fichajes = xml.getElementsByTagName("fichaje");
    const contenedor = document.getElementById("listaFichajes");

    // Relación equipo → imagen
    const escudos = {
      "SD Ariz": "irudiak/ariz.png",
      "SD Moraza": "irudiak/moraza-removebg-preview.png",
      "CD Baskonia": "irudiak/basconia.png",
      "Santutxu FC": "irudiak/santutxu.png",
      "La Merced": "irudiak/merced.png",
      "Umore Ona": "irudiak/umore ona_resized.png"
    };

    for (let f of fichajes) {

      const jugador = f.getElementsByTagName("jugador")[0].textContent;
      const origen = f.getElementsByTagName("origen")[0].textContent;
      const destino = f.getElementsByTagName("destino")[0].textContent;
      const precio = f.getElementsByTagName("precio")[0].textContent;

      contenedor.innerHTML += `
        <div class="fichaje">
          <img src="${escudos[origen]}" alt="${origen}">
          <span>↓</span>
          <img src="${escudos[destino]}" alt="${destino}">
          <p>
            <strong>${jugador}</strong><br>
            ${origen} → ${destino}<br>
            Precio: ${precio} €
          </p>
        </div>
      `;
    }
  });

