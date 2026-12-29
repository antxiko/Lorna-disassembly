#!/usr/bin/env python3
"""La musica y los sonidos: se ejecuta el reproductor del juego , se apunta lo que escribe en
el PSG y se sintetiza a su ritmo: una vez por interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0xBF8E), (1, 0xBFC1), (2, 0xC002)]
JUEGO = 0xB7A2, 0xB7C1, 0xBC9F                               # prepara una voz, toca, y las fichas de las voces
EFECTOS = ("recogida", "le_dan", "ataca", "golpe", "disparo", "pasos")


def musica(voces, motor=JUEGO, tope=50 * 900, una_vez=False, g=None):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    pon, toca, fichas = motor
    g = g or P.menu()
    g.z.iff = 0
    for v in range(3):
        g.llama(pon, a=v, de=0)
    for v, a in voces:
        g.llama(pon, a=v, de=a)
    g.z.iff = 0
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = b"".join(bytes(g.mem[fichas + 46 * v + 2:fichas + 46 * v + 46]) for v in range(3))
        e += bytes(g.mem[fichas + 0x98:fichas + 0xA1])        # por donde vuelve cada frase, y el transporte
        if una_vez and k and not any(g.w(fichas + 46 * v + 2) or g.w(fichas + 46 * v + 4) for v in range(3)):
            return out, None
        if e in vistos and not una_vez:
            return out, vistos[e]
        vistos[e] = k
        g.llama(toca)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    return out, None


def vuelta_de_cada_voz():
    """[cuantos pasos tarda cada una en repetirse]"""
    pon, toca, f = JUEGO
    g = P.menu()
    g.z.iff = 0
    for v, a in MUSICA:
        g.llama(pon, a=v, de=a)
    vistos, r = [{}, {}, {}], [None] * 3
    for k in range(9000):
        for v in range(3):
            e = bytes(g.mem[f + 46 * v + 2:f + 46 * v + 46]) + bytes(g.mem[0xBD37 + 2 * v:0xBD39 + 2 * v]) + bytes([g.mem[0xBD3D + v]])
            if r[v] is None and e in vistos[v]:
                r[v] = k - vistos[v][e]
            vistos[v].setdefault(e, k)
        g.z.iff = 0
        g.llama(toca)
    return r


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, fin=None):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fin or fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    pon("musica", *musica(MUSICA), fin=4.0)
    for k, n in enumerate(EFECTOS):
        pon(n, *musica([(F.G1[0x88C7 + 3 * k], F.w(F.G1, 0x88C8 + 3 * k))], JUEGO, 250, True, P.partida(1)), fin=.3)


if __name__ == "__main__":
    main(sys.argv[1])
