#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Lorna'
EDITOR = 'Topo Soft'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/Lorna-disassembly'
SHA1 = '93219d4fed9675bd74ead7a2c8601d40cfb1d2ea'
TAM = 131915
CODIGO = 31676
DATOS = 100239
RUTINAS = 1597
INSTRUCCIONES = 19164
COMENTARIOS = 15503


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Lorna</em> es un juego de Topo Soft de 1990 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Lorna</em> is a 1990 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Lorna - desensamblado comentado',
        'claim': 'Un pantano, un poblado en los &aacute;rboles, una persecuci&oacute;n en moto y un castillo. Con <b>los mapas '
                 'enteros</b>, <b>la ruta m&aacute;s corta del castillo</b> y <b>un saludo secreto que casi nadie pudo ver</b>.',
        'ficha': ['Topo Soft - <b>1990</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>, cinco fases',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>93219d4f...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Lorna - commented disassembly',
        'claim': 'A swamp, a village in the trees, a motorbike chase and a castle. With <b>the whole maps</b>, <b>the shortest '
                 'route through the castle</b> and <b>a secret greeting hardly anyone could see</b>.',
        'ficha': ['Topo Soft - <b>1990</b>',
                  '<b>one</b> player',
                  '<b>tape</b>, five stages',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>93219d4f...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, blows and lives', 'teclas, golpes y vidas'),
  ('ON-FOOT.html', 'A-PIE.html', 'On foot', 'A pie', 'stages 1 and 2, whole maps', 'las fases 1 y 2, con sus mapas'),
  ('BY-MOTORBIKE.html', 'EN-MOTO.html', 'By motorbike', 'En moto', 'stages 3 and 4', 'las fases 3 y 4'),
  ('THE-CASTLE.html', 'EL-CASTILLO.html', 'The castle', 'El castillo', 'stage 5, room by room', 'la fase 5, sala a sala'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'a tune and six effects', 'una m&uacute;sica y seis efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('HOW-TO-FINISH-IT.html',
   'COMO-PASARLO.html',
   'How to finish it',
   'C&oacute;mo pasarlo',
   'passwords and route',
   'claves y ruta'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'a greeting that asks for nine keys',
   'un saludo que pide nueve teclas')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
