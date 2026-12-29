# Por dentro

## Los números

| | |
|---|---|
| Volcado | sha1 `93219d4fed9675bd74ead7a2c8601d40cfb1d2ea` |
| Bytes en los listados | 131.915 |
| Código | 31.676 bytes |
| Datos, todos con nombre | 100.239 bytes |
| Instrucciones | 19.164, comentadas 15.503: el 80,9 % |

Al reensamblar los listados sale **la cinta entera, byte a byte**.

Los nombres de las rutinas, las variables y los datos están escritos a mano, y también unos ciento cincuenta comentarios. Los demás los escribe un programa nuestro a partir de esos nombres. Las rutinas que comparte con *La Espada Sagrada* conservan el nombre que les pusimos allí.

## Las piezas

| | |
|---|---|
| `cargador.asm`, `lector.asm` | buscan la RAM y leen la cinta |
| `suelta1.asm` a `suelta3.asm` | descomprimen los bloques |
| `fad.asm`, `topo.asm`, `titulo.asm` | el anuncio, la presentación y el título |
| `menu.asm` | el menú, las claves, la música y lo que usan todas las fases |
| `fase1.asm` | las fases 1 y 2 |
| `fase3.asm` | las fases 3 y 4 |
| `fase5.asm` | la fase 5 |

![la presentación](../imagenes/presentacion.gif)

El anuncio y la presentación son los mismos, byte a byte, que en *La Espada Sagrada*.

## Tres programas

El menú se queda siempre en la memoria. Lo demás son **tres programas de unos 35 KB** que se leen uno encima de otro. En la cinta cada uno lleva su marca: si la que pasa no es la que toca, se sigue leyendo.

## Un fondo que va más despacio

A pie y en el castillo, lo de atrás se mueve **a la mitad de velocidad** que lo de delante. La pantalla se monta con letras de ocho por ocho puntos: donde la de delante está vacía, se ve la de atrás.

## Un bosque en doce filas

En moto no hay mapa, sino **una lista de filas de árboles**. Se ven doce a la vez, y se pintan de la más lejana a la más cercana. Los árboles están dibujados **en cuatro tamaños**.

## Los dibujos

![Lorna](../imagenes/lorna.png)

Cada figura va casilla a casilla, y cada casilla puede estar vacía, ser maciza o llevar máscara. Los colores se guardan como en el Spectrum, y se traducen al empezar. Mirando al otro lado son los mismos, dados la vuelta al pintarlos.

| En `menu.asm` | |
|---|---|
| `lee_una_fase` (0xC100) | leer una fase de la cinta |
| `mira_una_combinacion` (0xC397) | mirar una combinación secreta |

| En `fase1.asm` | |
|---|---|
| `vuelta_del_juego` (0x7A95) | una vuelta del juego |
| `patada_en_voltereta` (0x8D34) | la patada en voltereta |
| `mueve_la_camara` (0x9190) | mover la cámara |
| `flecha_que_vuela` (0x959F) | la flecha |
| `tabla_que_tiembla` (0x9601) | las tablas que ceden |
| `el_que_te_agarra` (0x9D45) | el que te agarra |

| En `fase3.asm` | |
|---|---|
| `pinta_el_bosque` (0x7F4D) | pintar el bosque |
| `moto_de_lorna` (0x8BA2) | la moto |
| `lee_el_guion` (0x8ED0) | lo que sale en cada sitio |
| `persigue_a_la_moto` (0x9243) | un enemigo que te persigue |

| En `fase5.asm` | |
|---|---|
| `enciende_una_luz` (0x8C98) | encender una luz |
| `cruza_una_puerta` (0x92C7) | cruzar una puerta |
| `guardian` (0x962A) | el guardián |
| `robot_que_espera` (0x9733) | el robot |


## Las otras copias

- **El recopilatorio *Mega 4*** (1991): igual.
- **Un volcado en .cas:** solo cambian las dos rutinas que leen la cinta.
- **Tres disquetes de aficionados:** no los hemos mirado por dentro.

## Comprobado

- Las cuatro claves, las vidas infinitas y el saludo, con cinco teclas y con nueve.
- Cuatro flechas: de pie, agachada y saltando.
- Que solo el disparo gasta balas.
- Las puertas, cruzándolas: 25 de las 26. En la que falta, un enemigo apartaba a Lorna.
- El guardián, con el disparo y con el golpe corriente, y el robot con seis luces y con cinco.
- La primera pantalla de las fases 1 y 2, punto a punto contra la del juego.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado ninguna fase seguida de principio a fin: a muchas escenas se llega cambiando la memoria. Lo que dan las recogidas de la moto está leído en el programa. Y nadie ha escuchado la música al lado de la original.

## Rehacerlo

Pon tu cinta en la raíz como `lorna.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
