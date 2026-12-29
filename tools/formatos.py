#!/usr/bin/env python3
"""Los datos de Lorna, leidos de los binarios: pantallas, caminos, enemigos y figuras. Sin numpy ni PIL."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def _raw(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


def _mem(m, o):
    g = bytearray(0x10000)
    d = _raw(m)
    g[o:o + len(d)] = d
    return g


G1, G3, G5 = _mem("fase1", 0x1A00), _mem("fase3", 0x0F26), _mem("fase5", 0x1CE4)
#       memoria, colores, letras, piezas, pantallas, camino, cuantas, fondo, cuantas, lista de lo que hay
MAPA = {1: (G1, 0x2100, 0x21E0, 0x28A0, 0x2B40, 0x73C3, 23, 0x73DA, 14, 0x7439),
        2: (G1, 0x2D00, 0x2DE0, 0x34A0, 0x3740, 0x73E8, 24, 0x7400, 13, 0x7492),
        5: (G5, 0x2500, 0x2600, 0x2CC0, 0x2FF0, 0x6E7F, 90, 0x6ED9, 45, 0x6F30)}


def w(g, a):
    return g[a] | g[a + 1] << 8


def pantalla(n, p):
    """16 filas de 28 letras de la pantalla distinta p"""
    g, _c, _l, pz, pt = MAPA[n][:5]
    o = [[0] * 28 for _ in range(16)]
    for k in range(28):
        z = g[pt + 28 * p + k]
        for j in range(16):
            o[k // 7 * 4 + j // 4][k % 7 * 4 + j % 4] = g[pz + 16 * z + j]
    return o


def camino(n):
    g, a, k = MAPA[n][0], MAPA[n][5], MAPA[n][6]
    return list(g[a:a + k])


def camino_del_fondo(n):
    g, a, k = MAPA[n][0], MAPA[n][7], MAPA[n][8]
    return list(g[a:a + k])


def lo_que_hay(n):
    """Por pantalla: [(clase, datos)]. Fases 1 y 2: 1 a 14, enemigo; 15, suelo que se mueve. Fase 5: 9 puerta, 10 interruptor, 11 guardian, 12 robot"""
    g, a = MAPA[n][0], MAPA[n][9]
    o, r = [], []
    while True:
        c = g[a]
        a += 1
        if n == 5 and a > 0x7046:
            return o
        if c == 0xFE and n == 5:                              # nada, y sigue
            continue
        if c == 0xFE:
            o.append(r + [(0xFE,)])
            return o
        if c == 0xFF:
            o.append(r)
            r = []
            continue
        if n == 5:
            k = {9: 1, 10: 2, 11: 1, 12: 0}.get(c, 1)
        else:
            k = {15: 2, 16: 2}.get(c, 1)
        r.append((c,) + tuple(g[a:a + k]))
        a += k


def puertas():
    """[(columna, pantalla)] a donde lleva cada puerta de la fase 5"""
    return [(G5[0x7046 + 2 * k], G5[0x7047 + 2 * k]) for k in range(26)]


def interruptores():
    return [tuple(G5[0x6F06 + 7 * k:0x6F0D + 7 * k]) for k in range(6)]


_GIRO = (0x10, 0x40, 0x60, 0xD0, 0x20, 0x70, 0xA0, 0xE0, 0x10, 0x50, 0x90, 0x80, 0x20, 0x30, 0xA0, 0xF0)
#         memoria, lista, cuantas, donde empiezan las figuras
FIGURAS = {1: (G1, 0x38E8, 70, 0x3A00), 5: (G5, 0x32E4, 128, 0x34E4)}


def figura(n, k):
    """(columnas, filas, {(columna, fila): (color, [(mascara, puntos)] * 8)}) o None. Los colores vienen como los del Spectrum"""
    g, lista, _c, base = FIGURAS[n]
    ancho, alto = g[lista + 4 * k], g[lista + 4 * k + 1]
    a = base + w(g, lista + 4 * k + 2)
    if not 0 < ancho < 12 or not 0 < alto < 12:
        return None
    d, o = a + ancho * alto, {}
    for c in range(ancho):
        for f in range(alto):
            v = g[a + c * alto + f]
            t = _GIRO[(0 if v & 0x40 else 8) + (v & 7)] | v >> 7
            if t == 0x11:
                continue
            if t & 1:
                o[c, f] = t >> 4, [(0, g[d + j]) for j in range(8)]
                d += 8
            else:
                o[c, f] = t >> 4 if t != 0x10 else None, [(g[d + 2 * j], g[d + 2 * j + 1]) for j in range(8)]
                d += 16
    return ancho, alto, o


def color(v):
    """(tinta, papel) del MSX de un atributo del Spectrum"""
    b = 0 if v & 0x40 else 8
    return _GIRO[b + (v & 7)] >> 4, _GIRO[b + (v >> 3 & 7)] >> 4


CORREDORES = (6, 6, 7, 5, 8, 6, 9, 9, 8)                      # pantallas de cada corredor del castillo, de diez en diez
