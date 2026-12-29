#!/usr/bin/env python3
"""La cinta (TSX), en las dos direcciones. Tres de sus bloques van comprimidos y se descomprimen solos al ejecutarlos.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador.raw  0xC350  busca la RAM
              lector.raw    0x0100  viene detras, y se copia ahi: lee los cuatro primeros bloques
              suelta1..3    el trozo de programa que va delante de cada bloque comprimido y lo descomprime
              fad.raw       0x88B7  el anuncio de la Fundacion de Ayuda contra la Drogadiccion, y lo que lo pinta
              topo.raw      0x88B8  la presentacion de Topo Soft
              titulo.raw    0x88B8  la pantalla del titulo, y lo que la pinta
              menu.raw      0xB000  el menu y lo que leen todas las fases, que no se mueve de su sitio
              fase1.raw     0x1A00  las fases 1 y 2
              fase3.raw     0x0F26  las fases 3 y 4, que se leen encima
              fase5.raw     0x1CE4  la fase 5, que se lee encima
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, comprimiendo otra vez, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "085bd6aa44619eb78114b701ce076e05168b6acd6bdead64776f81bc03c04b04"
NOMBRES = {4: b"\xEA" * 10 + b"LORNA ", 6: b"\xD0" * 10 + b"LOAD  "}
BASIC = {5: "autoejecutable.bas"}
CAB, CORTE = struct.pack("<HHH", 0xC350, 0xC609, 0xC350), 0x181     # el cargador, y donde empieza el lector
# bloque: (el trozo que lo suelta, donde carga, el primer byte que lee, el ultimo que escribe, lo que sale)
SUELTA = {8: ("suelta1", 0x83F9, 0x923E, 0xA5B0, "fad"), 9: ("suelta2", 0x848C, 0x9933, 0xA442, "topo"), 10: ("suelta3", 0x8551, 0x9746, 0xA5B0, "titulo")}
CRUDOS = {11: ("menu", 0, None), 12: ("fase1", 0, 0x4000), 13: ("fase1", 0x4000, None), 14: ("fase3", 0, 0x4000), 15: ("fase3", 0x4000, None), 16: ("fase5", 0, 0x4000), 17: ("fase5", 0x4000, None)}
MARCA = {12: 0x81, 13: 0x85, 14: 0x82, 15: 0x86, 16: 0x83, 17: 0x87}
COLA = {}


def suelta(m, src, dst):
    """Lo que hace el programa de la cinta, de atras adelante: seguidos, repetidos, o parejas repetidas tras un 0x80. (Lo que sale, donde acaba de leer)"""
    out = bytearray()
    while True:
        c = m[src]
        src -= 1
        if c == 0x80:
            n = m[src]
            if n == 0:
                return bytes(out[::-1]), src - 1
            out += bytes([m[src - 1], m[src - 2]]) * (n + 1)
            src -= 3
        elif c & 0x80:
            out += bytes([m[src]]) * ((c & 127) + 1)
            src -= 1
        else:
            for _ in range(c + 1):
                out.append(m[src])
                src -= 1


def aprieta(d):
    """Lo contrario, byte a byte como lo hizo el compresor de Topo: primero repetidos, luego parejas, y el ultimo byte aparte"""
    s, out, seg, i, n = d[::-1], bytearray(), bytearray(), 0, len(d)

    def vacia():
        while seg:
            t = seg[:128]
            del seg[:128]
            out.append(len(t) - 1)
            out.extend(t)
    while i < n:
        r = 1
        while i + r < n and r < 128 and s[i + r] == s[i]:
            r += 1
        p = 1
        while i + 2 * p + 1 < n and p < 256 and s[i + 2 * p] == s[i] and s[i + 2 * p + 1] == s[i + 1]:
            p += 1
        if r > 1:
            vacia()
            out += bytes([0x7F + r, s[i]])
            i += r
        elif p > 1:
            vacia()
            out += bytes([0x80, p - 1, s[i], s[i + 1]])
            i += 2 * p
        else:
            if i == n - 1:
                vacia()
            seg.append(s[i])
            i += 1
            if len(seg) == 128:
                vacia()
    vacia()
    return bytes((out + b"\x80\x00")[::-1])


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 18)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    assert b[7][:6] == CAB
    sale["cargador"], sale["lector"] = b[7][6:6 + CORTE], b[7][6 + CORTE:]
    for n in range(8, 18):
        assert b[n] == cierra(MARCA.get(n, 0xFF), b[n][1:-1]), n
    for n, (s, org, src, _dst, m) in SUELTA.items():
        t = bytearray(65536)
        d = b[n][1:-1]
        t[org:org + len(d)] = d
        sale[m], fin = suelta(t, src, 0)
        sale[s] = d[:fin + 1 - org]
        assert d[src + 1 - org:] == COLA.get(n, b"")
        assert aprieta(sale[m]) == d[fin + 1 - org:src + 1 - org], n
    for n, (m, _a, _b) in CRUDOS.items():
        sale[m] = sale.get(m, b"") + b[n][1:-1]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos[7] = CAB + r("cargador") + r("lector")
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    for n, (s, _o, _s, _d, m) in SUELTA.items():
        datos[n] = cierra(0xFF, r(s) + aprieta(r(m)) + COLA.get(n, b""))
    for n, (m, x, y) in CRUDOS.items():
        datos[n] = cierra(MARCA.get(n, 0xFF), r(m)[x:y])
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
