# Secrets and bugs

## Infinite lives

When it says **PULSA DISPARO** ("press fire"), hold down **B, A, H and I** (from BAHIA) and press fire. It works in every stage.

## A greeting that asks for nine keys

On the menu, press **A, I, L, N and T at the same time**. The game answers "HOLA, CUANTO TIEMPO" ("Hello, long time no see").

After that, **A, L, N, U and Z** should be enough to see this, the infinite lives and the four passwords:

![the greeting](imagenes/saludo.gif)

But there is a bug. The program checks **nine** rows of the keyboard, and each combination has only **eight** bytes. For the ninth it reads whatever comes next, which is already a piece of program. And that byte also asks for **SPACE, INS, DOWN and RIGHT**.

That is **nine keys at once**. It works on our emulator; by hand it is almost impossible, and many keyboards will not read that many together properly.

*[La Espada Sagrada](https://antxiko.github.io/LaEspadaSagrada-disassembly/), by the same authors, has the same bug, but there it only asks for HOME.*

## A spelling mistake

At the end of stage 3 it says "CONSEGUISTE **ATARVESAR** UN TRAMO DEL BOSQUE". It should be "atravesar", to cross.

## Leftovers

- Behind each stage there are **pieces of program from another version**. One, in stage 5, tries to start a tune that is not here.
- Each one also carries copies of things the previous one did and it no longer uses.

## The advert

The first thing you see while loading is an anti-drug advert. It says "Do not play with your life":

![the advert](imagenes/anuncio.png)
