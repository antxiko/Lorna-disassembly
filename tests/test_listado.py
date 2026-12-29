"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xC350, "lector": 0x0100, "suelta1": 0x83F9, "suelta2": 0x848C, "suelta3": 0x8551, "fad": 0x88B7, "topo": 0x88B8, "titulo": 0x88B8, "menu": 0xB000, "fase1": 0x1A00, "fase3": 0x0F26, "fase5": 0x1CE4}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; LORNA - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_los_caminos(self):
        self.assertEqual([len(F.camino(n)) for n in (1, 2, 5)], [23, 24, 90])
        for n in (1, 2):
            self.assertEqual(F.lo_que_hay(n)[len(F.camino(n))], [(0xFE,)])                  # el final, justo detras de la ultima

    def test_las_puertas(self):
        """Cada una esta en la pantalla que dice la tabla, y las veintiseis van por parejas"""
        q = {x[1]: s for s, l in enumerate(F.lo_que_hay(5)) for x in l if x[0] == 9}
        self.assertEqual([q[k] for k in range(26)], [s for _c, s in F.puertas()])

    def test_el_castillo_se_puede_acabar(self):
        """De la pantalla 1 se llega a los seis interruptores y al robot"""
        G = {}
        for r, k in enumerate(F.CORREDORES):
            for s in range(10 * r, 10 * r + k):
                G[s] = {x for x in (s - 1, s + 1) if 10 * r <= x < 10 * r + k}
        p = F.puertas()
        for k in range(26):
            G[p[k][1]].add(p[k ^ 1][1])
        v, m = {1}, [1]
        while m:
            for y in G[m.pop()] - v:
                v.add(y)
                m.append(y)
        q = F.lo_que_hay(5)
        self.assertEqual(sorted(s for s, l in enumerate(q) if any(x[0] == 10 for x in l)), [3, 13, 24, 50, 77, 82])
        self.assertLessEqual({3, 13, 24, 50, 77, 82, 85}, v)
        self.assertEqual(sum(F.CORREDORES), 64)

    def test_las_claves(self):
        t = F._raw("menu").replace(b">", b" ")
        for x in (b"BAHIA", b"LOLI", b"PLANINGA", b"BLACK", b"CROWN"):
            self.assertIn(x, t)


if __name__ == "__main__":
    unittest.main()
