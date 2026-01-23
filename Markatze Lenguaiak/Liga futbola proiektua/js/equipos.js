const equipoId = document.body.dataset.equipo;

// Imagen fija para todos los jugadores
const fotoJugador = "../irudiak/jugador.png";

fetch("../xml/jugadores.xml")
  .then(response => response.text())
  .then(data => {
    const parser = new DOMParser();
    const xml = parser.parseFromString(data, "application/xml");

    const jugadores = xml.querySelectorAll(`jugador[equipo="${equipoId}"]`);

    const posiciones = ["Portero", "Defensa", "Centrocampista", "Delantero"];
    const contenedor = document.getElementById("plantilla");

    posiciones.forEach(pos => {
      const jugadoresPos = Array.from(jugadores).filter(j => j.getAttribute("posicion") === pos);

      if (jugadoresPos.length > 0) {
        const seccion = document.createElement("div");
        seccion.className = "seccion-posicion";
        seccion.innerHTML = `<h2>${pos}</h2>`;

        const grid = document.createElement("div");
        grid.className = "jugadores-grid";

        jugadoresPos.forEach(j => {
          const nombre = j.getAttribute("nombre");
          const numero = j.getAttribute("numero") || "";

          const tarjeta = document.createElement("div");
          tarjeta.className = "tarjeta-jugador";
          tarjeta.innerHTML = `
            <img class="foto-jugador" src="${fotoJugador}" alt="${nombre}">
            <h3>${nombre}</h3>
            <p>${pos}</p>
            ${numero ? `<span class="numero-camiseta">#${numero}</span>` : ""}
          `;

          grid.appendChild(tarjeta);
        });

        seccion.appendChild(grid);
        contenedor.appendChild(seccion);
      }
    });
  })
  .catch(error => console.error("ERROR:", error));


