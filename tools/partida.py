"""Lorna en el emulador: el menu, las cinco fases y los atajos por la memoria."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

BASE = {}
FASE, INFINITAS, ENERGIA, BALAS, VIDAS = 0xC300, 0xC301, 0xC302, 0xC304, 0xC306
CLAVES = {2: "LOLI", 3: "PLANINGA", 4: "BLACK", 5: "CROWN"}
EMPIEZA = {1: 0x1A00, 2: 0x1A00, 3: 0x0F26, 4: 0x0F26, 5: 0x1CE4}


def cuadros(g, n, *pcs):
    for _ in range(n):
        p = g.un_cuadro(*pcs)
        if p is not None and p in pcs:
            return p
    return None


def toca(g, *t, n=12, luego=20):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def pon(k):
    g = BASE["g"].vuelve(BASE[k][0])
    g.cinta, g.bloque, g.leidos = BASE[k][1:]
    g.pulsa()
    return g


def guarda(g, k):
    BASE["g"] = g
    BASE[k] = g.guarda(), g.cinta, g.bloque, g.leidos


def menu():
    if "menu" not in BASE:
        g = Maquina().carga()
        cuadros(g, 700)
        toca(g, "espacio", luego=60)
        guarda(g, "menu")
    return pon("menu")


def escribe(g, t):
    for c in t:
        toca(g, c, n=8, luego=12)
    toca(g, "RETURN", n=8, luego=12)


def fase(n, clave=None):
    """La fase n leida de la cinta, con su clave, en PULSA DISPARO"""
    k = "fase", n
    if k not in BASE:
        g = menu()
        for _ in range(n - 1):
            toca(g, "4", n=12, luego=60)
        g.pulsa("0")
        cuadros(g, 12)
        g.pulsa()
        if n > 1:
            cuadros(g, 300)
            escribe(g, clave or CLAVES[n])
        g.sigue(EMPIEZA[n])
        cuadros(g, 700)
        guarda(g, k)
    return pon(k)


def partida(n):
    """La fase n, ya jugando"""
    k = "partida", n
    if k not in BASE:
        g = fase(n)
        toca(g, "espacio", luego=250)
        guarda(g, k)
    return pon(k)
