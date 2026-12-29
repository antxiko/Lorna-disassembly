# Secretos y fallos

## Vidas infinitas

Cuando ponga **PULSA DISPARO**, mantén apretadas **B, A, H e I** (de BAHIA) y pulsa disparo. Vale en todas las fases.

## Un saludo que pide nueve teclas

En el menú, aprieta **A, I, L, N y T a la vez**. El juego contesta «HOLA, CUÁNTO TIEMPO».

Debería bastar entonces con **A, L, N, U y Z** para ver esto:

![el saludo](../imagenes/saludo.gif)

Pero hay un fallo. El programa mira **nueve** filas del teclado, y cada combinación solo tiene **ocho** bytes. Para la novena lee lo que venga detrás, que ya es un trozo de programa. Y ese byte pide además **ESPACIO, INS, ABAJO y DERECHA**.

Son **nueve teclas a la vez**. En nuestro emulador funciona; con las manos es casi imposible, y muchos teclados no leerán bien tantas juntas.

*[La Espada Sagrada](https://antxiko.github.io/LaEspadaSagrada-disassembly/es/), de los mismos autores, tiene el mismo fallo, pero allí solo pide HOME.*

## Una errata

Al acabar la fase 3 pone «CONSEGUISTE **ATARVESAR** UN TRAMO DEL BOSQUE».

## Restos

- Detrás de cada fase quedan **trozos de programa de otra versión**. Uno, en la fase 5, quiere arrancar una música que aquí no está.
- Cada una lleva también una copia de lo que hacía la anterior y ya no usa.

## El anuncio

Al cargar, lo primero que se ve es un anuncio contra la droga:

![el anuncio](../imagenes/anuncio.png)
