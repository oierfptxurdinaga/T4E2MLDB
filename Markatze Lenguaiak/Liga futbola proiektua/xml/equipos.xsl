<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
<html lang="eu">

<head>
  <link rel="icon" type="img/jpg" href="irudiak/balon.ico"></link>
  <meta charset="UTF-8"/>
  <title>Taldeak</title>

  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background-color: #f4f6f7;
    }

    /* CABECERA */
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

    /* CONTENIDO */
    .container {
      max-width: 1200px;
      margin: 40px auto;
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 30px;
    }

    .card {
      background-color: #dbe4e7;
      border-radius: 20px;
      padding: 20px;
      display: flex;
      align-items: center;
      box-shadow: 0 5px 10px rgba(0,0,0,0.1);
    }

    .escudo {
      background-color: #fff;
      border-radius: 50%;
      padding: 15px;
      margin-right: 20px;
    }

    .escudo img {
      width: 70px;
      height: auto;
    }

    .info {
      flex: 1;
    }

    .info p {
      margin: 5px 0;
      font-size: 14px;
    }

    .info span {
      font-weight: bold;
    }

    .trofeos {
      text-align: center;
      margin-right: 20px;
      font-size: 14px;
    }

    .boton {
      background-color: #fff;
      border-radius: 20px;
      padding: 10px 20px;
      font-weight: bold;
      cursor: pointer;
    }

    footer {
      background-color: #dbe4e7;
      padding: 20px;
      text-align: left;
      margin-top: 40px;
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

  .container {
    grid-template-columns: 1fr;
    padding: 0 20px;
  }

  .card {
    flex-direction: column;
    text-align: center;
  }

  .escudo {
    margin: 0 0 15px 0;
  }

  .boton {
    margin-top: 15px;
  }
}

/* Móviles */
@media (max-width: 600px) {
  .card {
    padding: 15px;
    border-radius: 15px;
  }

  .escudo img {
    width: 55px;
  }

  .info p {
    font-size: 13px;
  }

  .boton {
    width: 100%;
    padding: 12px 0;
  }

  footer {
    text-align: center;
  }
}

  </style>
</head>

<body>

<header>
  <img src="../irudiak/EFFLOGOA.png" alt=""/> <div><strong></strong></div>
   <nav>
    <a href="../index.html">HASIERA</a>
    <a href="equipos.xml">TALDEAK</a>
    <a href="../sailkapena.html">SAILKAPENA</a>
    <a href="fichajes.xml">FITXAKETAK</a>
  </nav>
</header>

<div class="container">

  <xsl:for-each select="equipos/equipo">
    <div class="card">

      <!-- ESCUDO -->
      <div class="escudo">
        <img src="{nombre/@foto}" />
      </div>

      <!-- INFO -->
      <div class="info">
        <p><span>IZENA:</span> <xsl:value-of select="nombre"/></p>
        <p><span>SORRERA-URTEA:</span> <xsl:value-of select="anioCreacion"/></p>
        <p><span>ZELAIA:</span> <xsl:value-of select="zelaia"/></p>
      </div>
      <!-- BOTON -->
      <a class="boton" href="{nombre/@pagina}">
         PLANTILLA
         </a>

    </div>
  </xsl:for-each>

</div>

<footer>
  Lehendakari Aguirre, 97<br/>
  646 78 98 78
</footer>

</body>
</html>
</xsl:template>

</xsl:stylesheet>
