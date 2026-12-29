#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import ctypes
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def pasos(c, *p):
    """[(teclas, cuadros)]"""
    for t, n in p:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina().carga(0x0123)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0x0126)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g, cada=2)
    pasos(c, ((), 40), (("3",), 12), ((), 50), (("1",), 12), ((), 50), (("4",), 12), ((), 60), (("4",), 12), ((), 60))
    c.guarda(r)


@graba("saludo")
def saludo(r):
    c = Camara(P.menu(), cada=2)
    pasos(c, ((), 40), (("A", "I", "L", "N", "T"), 30), ((), 90), (("A", "L", "N", "U", "Z", "espacio", "INS", "abajo", "derecha"), 30), ((), 200))
    c.guarda(r)


def en_su_sitio(g, vuelta, rutina, ficha):
    """Llama a la rutina que coloca a Lorna, al principio de una vuelta y dejando los registros como estaban"""
    g.hasta_pc(vuelta)
    antes = bytes(g.z)
    g.llama(rutina, hl=ficha)
    ctypes.memmove(ctypes.byref(g.z), antes, len(antes))


def en(n, pantalla, columna=None):
    """Lorna, en esa pantalla de las fases 1, 2 o 5"""
    g = P.partida(n)
    m = g.mem
    if n < 5:
        g.hasta_pc(0x7A95)
        m[0x75CC] = pantalla + 1
        en_su_sitio(g, 0x7A95, 0x8B5F, 0x75C8)
        if columna is not None:
            m[0x75CA] = columna
    else:
        g.hasta_pc(0x7527)
        m[0x71C9], m[0x71CA], m[0x71CB] = columna or 0, m[0x7326] - 0x30, pantalla
        en_su_sitio(g, 0x7527, 0x86A9, 0x71C7)
    P.cuadros(g, 20)
    return g


def escena(nombre, n, pantalla, columna, *p, cada=2, vidas=False):
    @graba(nombre, "se puso a Lorna en esa pantalla")
    def _(r):
        g = en(n, pantalla, columna)
        c = Camara(g, cada=cada)
        pasos(c, *p)
        c.guarda(r)


def anda(nombre, n, *p, cada=2):
    @graba(nombre)
    def _(r):
        c = Camara(P.partida(n), cada=cada)
        pasos(c, *p)
        c.guarda(r)


D, F1, S = ("P",), ("espacio",), ("Q", "P")
anda("fase_1", 1, ((), 30), (D, 200), (S, 20), (D, 100), (F1, 40), (D, 120), (F1, 60), (("P",), 80))
anda("fase_2", 2, ((), 30), (D, 200), (S, 20), (D, 150), (F1, 40), (D, 120), (F1, 60))
anda("fase_3", 3, ((), 60), (("O",), 20), (("espacio",), 30), (("Q",), 20), (("espacio",), 60), (("P",), 25), (("espacio",), 80), (("O",), 30), (("A",), 20), (("espacio",), 200))
anda("fase_4", 4, ((), 40), (("Q",), 20), (("espacio",), 60), (("O",), 30), (("espacio",), 100), (("P",), 40), (("espacio",), 200))
anda("fase_5", 5, ((), 40), (S, 20), (D, 60), (F1, 30), (D, 60), (S, 20), (D, 120))


anda("golpes", 1, ((), 20), (F1, 10), ((), 40), (("P", "espacio"), 10), ((), 60), (("O", "espacio"), 10), ((), 60), (("A", "espacio"), 12), ((), 80), (("Q", "espacio"), 10), ((), 60), cada=1)
escena("grandullon", 1, 9, 6, ((), 60), (D, 40), (F1, 200), ((), 60))
escena("guerrero", 1, 4, 6, (D, 60), (F1, 120), (D, 60), (F1, 100))
escena("flecha", 1, 11, 2, (D, 260))
escena("fantasma", 1, 22, 4, (D, 60), ((), 60), (F1, 160))
escena("lobo_verde", 2, 3, 4, (D, 60), (F1, 160), ((), 60))
escena("flaco", 2, 14, 4, ((), 60), (F1, 200))
escena("serpiente", 2, 19, 4, (D, 60), ((), 240))
escena("tablas", 2, 9, 0, (D, 240))
escena("caracol", 5, 41, 8, ((), 60), (F1, 200))
escena("lava", 5, 61, 8, ((), 60), (F1, 200))
escena("bicho_verde", 5, 53, 8, ((), 60), (F1, 200))


@graba("flecha_saltada", "se puso a Lorna en esa pantalla")
def flecha_saltada(r):
    g = en(1, 10, 0)
    c = Camara(g, cada=2)
    for _ in range(140):
        vuela = any(g.w(a) == 0x959F for a in range(0x74FF, 0x75C0, 18))
        g.pulsa(*(("Q", "P") if vuela else ("P",)))
        c.cuadros(2)
        if g.mem[0x75CC] != 10:
            break
    g.pulsa()
    c.cuadros(20)
    c.guarda(r)


def cruza(nombre, n, pantalla, columna, final):
    @graba(nombre, "se la puso cerca del final, y no se dejo salir a los enemigos")
    def _(r):
        g = en(n, pantalla, columna)
        m = g.mem
        m[P.INFINITAS] = 1
        c = Camara(g, cada=2)
        for k in range(500):
            m[0x77FD] = 0xFF
            g.pulsa(*("P",))
            c.cuadros(2)
            if m[0x7719] and m[0x75CA] >= 0x17:
                break
        g.pulsa()
        c.cuadros(final)
        c.guarda(r)


cruza("fin_fase_1", 1, 21, 10, 900)
cruza("fin_fase_2", 2, 23, 4, 1300)


@graba("guardian", "se puso a Lorna a su lado y se le fue rellenando la energia")
def guardian(r):
    g = en(5, 84, 18)
    c = Camara(g, cada=2)
    m = g.mem
    cerca = 0
    for k in range(420):
        m[P.ENERGIA] = 63
        vivo = any(g.w(a) in (0x962A, 0x9651, 0x9680, 0x96AD, 0x96F4) for a in range(0x707C, 0x71C0, 20))
        en_pie = any(g.w(a) in (0x9651, 0x9680, 0x96F4) for a in range(0x707C, 0x71C0, 20)) or (m[0x71CB] == 84 and m[0x71C9] >= 26)
        g.pulsa(*((("espacio",) if k % 8 < 4 else ()) if en_pie and vivo else ("P",)))
        c.cuadros(2)
        cerca += not vivo
        if cerca > 90:
            break
    g.pulsa()
    c.cuadros(40)
    c.guarda(r)


@graba("puerta", "se puso a Lorna cerca de la puerta")
def puerta(r):
    g = P.partida(5)
    g.hasta_pc(0x7527)
    g.mem[0x92C6] = 0
    for _ in range(300):
        P.cuadros(g, 1)
        if g.mem[0x92C6] == 0xFF and g.mem[0x71CB] == 2:
            break
    P.cuadros(g, 10)
    c = Camara(g, cada=2)
    pasos(c, ((), 30), (F1, 20), ((), 260))
    c.guarda(r)


@graba("interruptor", "se puso a Lorna en esa pantalla")
def interruptor(r):
    g = en(5, 13, 0)
    c = Camara(g, cada=2)
    pasos(c, (D, 200))
    c.guarda(r)


@graba("rescate", "se puso a Lorna alli, con los seis interruptores tocados y sin el guardian")
def rescate(r):
    g = P.partida(5)
    g.hasta_pc(0x7527)
    for k in range(6):
        g.mem[0x6F06 + 7 * k] = 1
    m = g.mem
    m[0x71C9], m[0x71CA], m[0x71CB] = 20, m[0x7326] - 0x30, 85
    en_su_sitio(g, 0x7527, 0x86A9, 0x71C7)
    P.cuadros(g, 20)
    c = Camara(g, cada=2)
    pasos(c, ((), 20), (("O",), 60), ((), 900))
    c.guarda(r)


def main():
    d = sys.argv[1]
    os.makedirs(d, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        ESCENAS[n](os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main()
