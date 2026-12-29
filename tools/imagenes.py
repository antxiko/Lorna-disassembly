#!/usr/bin/env python3
"""Las imagenes, dibujadas desde los datos de la cinta. Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402

P = np.array(PALETA, np.uint8)
FONDO = np.array((70, 70, 150), np.uint8)


def pantalla(n, i):
    """La pantalla i del camino, con el fondo que se ve al tenerla entera delante"""
    g, co, le = F.MAPA[n][:3]
    cam, fon = F.camino(n), F.camino_del_fondo(n)
    lo, o = F.pantalla(n, cam[i]), np.zeros((128, 224, 3), np.uint8)
    x = 14 * i
    atras = [F.pantalla(n, fon[min(k, len(fon) - 1)]) for k in (x // 28, x // 28 + 1)]
    for f in range(16):
        for c in range(28):
            letra = lo[f][c] or atras[(x % 28 + c) // 28][f][(x + c) % 28]
            b = np.unpackbits(np.frombuffer(bytes(g[le + 8 * letra:le + 8 * letra + 8]), np.uint8)[:, None], axis=1)
            t, q = F.color(g[co + letra])
            o[f * 8:f * 8 + 8, c * 8:c * 8 + 8] = np.where(b[:, :, None], P[t], P[q])
    return o


def tiras(n, por):
    k = len(F.camino(n))
    o = Image.new("RGB", (por * 224, -(-k // por) * 136), (24, 16, 30))
    for i in range(k):
        o.paste(Image.fromarray(pantalla(n, i)), (i % por * 224, i // por * 136))
    return o


def castillo():
    """Los nueve corredores, a la mitad, con las puertas numeradas"""
    o = Image.new("RGB", (9 * 112, 9 * 76), (24, 16, 30))
    d, f = ImageDraw.Draw(o), ImageFont.load_default(13)
    q = F.lo_que_hay(5)
    for r, k in enumerate(F.CORREDORES):
        for i in range(k):
            s = 10 * r + i
            o.paste(Image.fromarray(pantalla(5, s)).resize((112, 64), Image.LANCZOS), (i * 112, r * 76))
            t = [("P%d" % (x[1] + 1), (255, 255, 255)) if x[0] == 9 else ("I", (120, 255, 120)) if x[0] == 10 else ("G", (255, 120, 120)) if x[0] == 11 else ("R", (120, 220, 255)) for x in q[s] if x[0] in (9, 10, 11, 12)]
            for j, (a, c) in enumerate(t):
                d.text((i * 112 + 4 + 28 * j, r * 76 + 2), a, fill=c, font=f, stroke_width=2, stroke_fill=(0, 0, 0))
    return o


def figura(n, k, escala=3):
    an, al, c = F.figura(n, k)
    o = np.zeros((al * 8, an * 8, 3), np.uint8) + FONDO
    for (cx, fy), (col, lineas) in c.items():
        for j, (m, p) in enumerate(lineas):
            for b in range(8):
                if p >> (7 - b) & 1:
                    o[fy * 8 + j, cx * 8 + b] = P[15 if col is None else col]
                elif not m >> (7 - b) & 1:
                    o[fy * 8 + j, cx * 8 + b] = (0, 0, 0)
    y, x = np.where((o != FONDO).any(2))
    o = o[y.min():y.max() + 1, x.min():x.max() + 1]
    return Image.fromarray(o).resize((o.shape[1] * escala, o.shape[0] * escala), Image.NEAREST)


def hoja(n, ids, escala=3, sep=12):
    ims = [figura(n, k, escala) for k in ids]
    o = Image.new("RGB", (sum(i.width + sep for i in ims) + sep, max(i.height for i in ims) + 2 * sep), tuple(int(v) for v in FONDO))
    x = sep
    for i in ims:
        o.paste(i, (x, o.height - sep - i.height))
        x += i.width + sep
    return o


def pantalla_de_carga(m, falta=0):
    """6144 bytes de puntos y 768 colores, como los del Spectrum"""
    d = F._raw(m)[falta:]
    o = np.zeros((192, 256, 3), np.uint8)
    for y in range(192):
        a = (y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2
        for c in range(32):
            at = d[0xA500 - 0x88B8 + d[6144 + y // 8 * 32 + c]]
            for b in range(8):
                o[y, c * 8 + b] = PALETA[at >> 4 if d[a + c] >> (7 - b) & 1 else at & 15]
    return Image.fromarray(o).resize((512, 384), Image.NEAREST)


HOJAS = {"lorna": (1, (0, 1, 2, 3, 4, 7, 16)), "lorna_pelea": (1, (5, 10, 11, 12, 14, 15, 8, 9)), "bicho_grande": (1, range(17, 22)), "fantasma": (1, range(22, 26)), "lobo": (1, range(26, 31)),
         "guerrero": (1, range(31, 35)), "serpiente": (1, range(35, 38)), "corredor": (1, range(39, 43)), "diablillo": (1, range(43, 46)),
         "armadura": (5, range(32, 36)), "bicho_verde": (5, range(36, 40)), "armadillo": (5, range(40, 44)), "guardian": (5, range(44, 49)), "robot": (5, (49, 50)), "llamas": (5, range(26, 32)), "caracol": (5, (24, 25)), "prensa": (5, (21, 22, 23))}


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        if not n.startswith("sala_"):
            print("%-24s %s" % (n, im.size), flush=True)
    pon("titulo", pantalla_de_carga("titulo"))
    pon("anuncio", pantalla_de_carga("fad", 1))
    for n, por in ((1, 6), (2, 6)):
        im = tiras(n, por)
        pon("mapa_%d" % n, im)
    pon("castillo", castillo())
    for r, k in enumerate(F.CORREDORES):
        for i in range(k):
            pon("sala_%d" % (10 * r + i), Image.fromarray(pantalla(5, 10 * r + i)))
    for n, (g, ids) in HOJAS.items():
        pon(n, hoja(g, ids))


if __name__ == "__main__":
    main(sys.argv[1])
