"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import partida as P  # noqa: E402
import sonidos as S  # noqa: E402

LORNA, MUERE = 0x75C7, 0x8B2C


class Menu(unittest.TestCase):
    def test_las_claves(self):
        for n in (1, 2, 3, 4, 5):
            self.assertEqual(P.fase(n).mem[P.FASE], n)

    def test_el_saludo(self):
        """La segunda combinacion pide cuatro teclas de mas"""
        for t, sale in ((("A", "L", "N", "U", "Z"), False), (("A", "L", "N", "U", "Z", "espacio", "INS", "abajo", "derecha"), True)):
            g = P.menu()
            P.toca(g, "A", "I", "L", "N", "T", n=30, luego=60)
            g.pulsa(*t)
            self.assertEqual(P.cuadros(g, 40, 0xB1F0) == 0xB1F0, sale)

    def test_vidas_infinitas(self):
        for t in ((), ("A", "B", "H", "I")):
            g = P.fase(1)
            g.pulsa(*t)
            P.cuadros(g, 20)
            g.pulsa(*t, "espacio")
            P.cuadros(g, 12)
            g.pulsa()
            P.cuadros(g, 60)
            self.assertEqual(g.mem[P.INFINITAS], int(bool(t)))


class Selva(unittest.TestCase):
    def flecha(self, pantalla, teclas):
        g = E.en(1, pantalla, 0)
        g.mem[P.INFINITAS] = 1
        for _ in range(300):
            vuela = any(g.w(a) == 0x959F for a in range(0x74FF, 0x75C0, 18))
            g.pulsa(*(teclas if vuela else ("P",)))
            if P.cuadros(g, 1, MUERE):
                return True
            if g.mem[0x75CC] != pantalla:
                break
        return False

    def test_las_flechas(self):
        """Matan. Saltar vale siempre; agacharse, solo con las altas"""
        for p, alta in ((11, True), (18, True), (10, False), (13, False)):
            self.assertTrue(self.flecha(p, ()), p)
            self.assertFalse(self.flecha(p, ("Q",)), p)
            self.assertEqual(self.flecha(p, ("A",)), not alta, p)

    def test_el_disparo_gasta_una_bala(self):
        for t, gasta in ((("espacio",), 0), (("Q", "espacio"), 0), (("A", "espacio"), 1)):
            g = P.partida(1)
            b = g.mem[P.BALAS]
            g.pulsa(*t)
            P.cuadros(g, 14)
            g.pulsa()
            P.cuadros(g, 60)
            self.assertEqual(b - g.mem[P.BALAS], gasta, t)

    def test_la_pantalla_dibujada(self):
        """La primera, punto a punto contra la del juego, menos donde esta Lorna"""
        for n in (1, 2):
            g = P.partida(n)
            v = np.frombuffer(bytes(g.cuadro), np.uint8).reshape(192, 256)
            mia = I.pantalla(n, 0)
            suya = I.P[v[16:144, 24:232]]
            for d in range(17):
                if (suya[:, 40:] == mia[:, d + 40:d + 208]).all(2).mean() > .97:
                    break
            else:
                self.fail("no se parece")


class Castillo(unittest.TestCase):
    def test_una_puerta(self):
        for k in (0, 6, 24):
            g = P.partida(5)
            m, p = g.mem, F.puertas()
            g.hasta_pc(0x7527)
            m[0x92C6] = k
            for i in range(600):
                P.cuadros(g, 1)
                if m[0x92C6] == 0xFF and i > 5 and m[0x71CB] == p[k][1]:
                    break
            for i in range(200):
                m[P.ENERGIA] = 63
                g.pulsa(*(("espacio",) if i % 16 < 8 else ()))
                P.cuadros(g, 1)
                if m[0x92C6] != 0xFF:
                    break
            self.assertEqual(m[0x92C6], k ^ 1)

    def test_el_robot(self):
        """Con las seis luces encendidas; con cinco, no"""
        for n in (6, 5):
            g = P.partida(5)
            g.hasta_pc(0x7527)
            m = g.mem
            for k in range(n):
                m[0x6F06 + 7 * k] = 1
            m[0x71C9], m[0x71CA], m[0x71CB] = 20, m[0x7326] - 0x30, 85
            E.en_su_sitio(g, 0x7527, 0x86A9, 0x71C7)
            P.cuadros(g, 20)
            g.pulsa("O")
            P.cuadros(g, 60)
            g.pulsa()
            r = 0
            for _ in range(300):
                P.cuadros(g, 1)
                r = max(r, m[0x7327])
            self.assertEqual(r, int(n == 6))

    def test_el_guardian(self):
        """Doce toques, y los golpes corrientes no le hacen nada"""
        for t, cae in ((("A", "espacio"), True), (("espacio",), False)):
            g = E.en(5, 84, 18)
            m, a, r = g.mem, None, False
            for k in range(500):
                m[P.ENERGIA], m[P.BALAS] = 63, 8
                a = next((x for x in range(0x707C, 0x71C0, 20) if 0x9620 <= g.w(x) < 0x9733), a)
                w = g.w(a)
                if w >= 0x96AD:
                    r = True
                    break
                g.pulsa(*((t if k % 8 < 4 else ()) if w in (0x9651, 0x9680) else ("P",)))
                P.cuadros(g, 2)
            self.assertEqual(r, cae)


class Sonido(unittest.TestCase):
    def test_la_musica(self):
        self.assertEqual(S.vuelta_de_cada_voz(), [6720] * 3)


if __name__ == "__main__":
    unittest.main()
