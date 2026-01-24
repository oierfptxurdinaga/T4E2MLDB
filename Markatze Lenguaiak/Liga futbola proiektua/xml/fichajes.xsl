<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
<html lang="es">
  
<head>
  <meta charset="UTF-8"/>
  <link rel="icon" type="img/jpg" href="irudiak/balon.ico"></link>
  <title>Liga Fitxaketak</title>

  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #ffffff;
      margin: 0;
    }

    /* ===== HEADER ===== */
        header {
  background-color: #d3dde0;
  padding: 20px 40px;
  display: grid;
  grid-template-columns: 1fr auto 1fr;
  align-items: center;
}



nav {
  position: absolute;
  left: 50%;
  transform: translateX(-50%);
}

    nav a {
      margin: 0 15px;
      text-decoration: none;
      color: #000;
      font-weight: bold;
    }
    

    /* ===== MAIN ===== */
    h1 {
      text-align: center;
      margin: 40px 0;
      letter-spacing: 2px;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
      gap: 25px;
      max-width: 1200px;
      margin: auto;
      padding-bottom: 60px;
    }

    .card {
      background-color: #dbe4e7;
      border-radius: 8px;
      padding: 20px;
      text-align: center;
    }

    .card img {
      width: 80px;
      margin: 5px 0;
    }

    .arrow {
      font-size: 22px;
      margin: 5px 0;
    }

    .jugador {
      font-weight: bold;
      font-size: 18px;
      margin-top: 10px;
    }

    .precio {
      margin-top: 5px;
    }

    /* ===== FOOTER ===== */
    footer {
      background-color: #dbe4e7;
      padding: 20px 40px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: 14px;
    }

    .sociales {
      display: flex;
      gap: 15px;
      font-weight: bold;
    }
    img{
        width: 100px;
        height: auto;
    }
    /* ===== RESPONSIVE ===== */

/* Tablets */
@media (max-width: 900px) {
  header {
    grid-template-columns: 1fr;
    text-align: center;
  }

  nav {
    position: static;
    transform: none;
    margin-top: 15px;
  }

  .grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

/* Móviles */
@media (max-width: 600px) {
  h1 {
    font-size: 22px;
  }

  .grid {
    grid-template-columns: 1fr;
    padding: 0 15px 40px;
  }

  .card {
    padding: 15px;
  }

  .card img {
    width: 65px;
  }

  footer {
    flex-direction: column;
    gap: 10px;
    text-align: center;
  }
}

  </style>
</head>

<body>

<!-- ===== HEADER ===== -->
<header>
  <div class="logo">
    <img src="../irudiak/EFFLOGOA.png" alt="EFF"/>
  </div>

  <nav>
    <a href="../index.html">HASIERA</a>
    <a href="equipos.xml">TALDEAK</a>
    <a href="../sailkapena.html">SAILKAPENA</a>
    <a href="fichajes.xml">FITXAKETAK</a>
  </nav>
</header>

<!-- ===== CONTENIDO ===== -->
<h1>LIGA FITXAKETAK</h1>

<div class="grid">
  <xsl:for-each select="fichajes/fichaje">
    <div class="card">

  <img src="{origen/@escudo}" alt="{origen}"/>

  <div class="arrow">↓</div>

  <img src="{destino/@escudo}" alt="{destino}"/>

  <div class="jugador">
    <xsl:value-of select="jugador"/>
  </div>

  <div>
    <xsl:value-of select="origen"/> → <xsl:value-of select="destino"/>
  </div>

  <div class="precio">
    Precio:
    <xsl:value-of select="format-number(precio, '#,###')"/> €
  </div>

</div>

  </xsl:for-each>
</div>

<!-- ===== FOOTER ===== -->
<footer>
  Lehendakari Aguirre, 97<br/>
  646 78 98 78
</footer>

</body>
</html>
</xsl:template>

</xsl:stylesheet>
