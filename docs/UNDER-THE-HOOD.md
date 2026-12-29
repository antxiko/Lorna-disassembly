# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `93219d4fed9675bd74ead7a2c8601d40cfb1d2ea` |
| Bytes in the listings | 131,915 |
| Code | 31,676 bytes |
| Data, all of it named | 100,239 bytes |
| Instructions | 19,164, with 15,503 commented: 80.9% |

Reassembling the listings gives back **the whole tape, byte for byte**.

The names of the routines, variables and data are written by hand, and so are about a hundred and fifty comments. The rest are written by a program of ours from those names. The routines it shares with *La Espada Sagrada* keep the names we gave them there. Names and comments are in Spanish.

## The pieces

| | |
|---|---|
| `cargador.asm`, `lector.asm` | find the RAM and read the tape |
| `suelta1.asm` to `suelta3.asm` | unpack the blocks |
| `fad.asm`, `topo.asm`, `titulo.asm` | the advert, the presentation and the title |
| `menu.asm` | the menu, the passwords, the music and what every stage uses |
| `fase1.asm` | stages 1 and 2 |
| `fase3.asm` | stages 3 and 4 |
| `fase5.asm` | stage 5 |

![the presentation](imagenes/presentacion.gif)

The advert and the presentation are the same, byte for byte, as in *La Espada Sagrada*.

## Three programs

The menu always stays in memory. The rest is **three programs of about 35 KB** loaded one on top of another. On the tape each one carries its own mark: if the one going by is not the right one, it keeps reading.

## A background that moves more slowly

On foot and in the castle, what is behind moves **at half the speed** of what is in front. The screen is built from characters of eight by eight dots: where the front one is empty, you see the back one.

## A forest in twelve rows

On the bike there is no map, but **a list of rows of trees**. Twelve are visible at once, drawn from the farthest to the nearest. The trees are drawn **in four sizes**.

## The drawings

![Lorna](imagenes/lorna.png)

Each figure is stored cell by cell, and each cell can be empty, solid or masked. The colours are kept as on the Spectrum, and translated at the start. Facing the other way they are the same drawings, flipped while painting.

| In `menu.asm` | |
|---|---|
| `lee_una_fase` (0xC100) | loading a stage from the tape |
| `mira_una_combinacion` (0xC397) | checking a secret combination |

| In `fase1.asm` | |
|---|---|
| `vuelta_del_juego` (0x7A95) | one turn of the game |
| `patada_en_voltereta` (0x8D34) | the cartwheel kick |
| `mueve_la_camara` (0x9190) | moving the camera |
| `flecha_que_vuela` (0x959F) | the arrow |
| `tabla_que_tiembla` (0x9601) | the planks that give way |
| `el_que_te_agarra` (0x9D45) | the one that grabs you |

| In `fase3.asm` | |
|---|---|
| `pinta_el_bosque` (0x7F4D) | drawing the forest |
| `moto_de_lorna` (0x8BA2) | the bike |
| `lee_el_guion` (0x8ED0) | what comes out where |
| `persigue_a_la_moto` (0x9243) | an enemy chasing you |

| In `fase5.asm` | |
|---|---|
| `enciende_una_luz` (0x8C98) | turning on a light |
| `cruza_una_puerta` (0x92C7) | going through a door |
| `guardian` (0x962A) | the guardian |
| `robot_que_espera` (0x9733) | the robot |


## The other copies

- **The *Mega 4* compilation** (1991): the same.
- **A .cas dump:** only the two routines that read the tape change.
- **Three fan-made disks:** we have not looked inside them.

## Checked

- The four passwords, the infinite lives and the greeting, with five keys and with nine.
- Four arrows: standing, crouching and jumping.
- That only the shot uses up bullets.
- The doors, by going through them: 25 of the 26. In the missing one, an enemy pushed Lorna aside.
- The guardian, with the shot and with the ordinary blow, and the robot with six lights and with five.
- The first screen of stages 1 and 2, dot by dot against the game's.

**Not checked:** we have not tried it on a real MSX, or with a joystick. We have not played any stage from start to finish in one go: many scenes are reached by changing the memory. What the pick-ups on the bike give is read from the program. And nobody has listened to the music next to the original.

## Rebuilding it

Put your tape in the root folder as `lorna.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild everything else.
