# Lorna (Topo Soft, 1990, MSX, cinta) - desensamblado
#
# Una cinta con el anuncio, la presentacion, el titulo, el menu y tres programas que se leen uno encima de otro: las fases 1 y 2, la 3 y la 4, y la 5. Cada listado va en las direcciones donde se ejecuta.
#
# El orden: sacar los bloques -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar la cinta y comprobar
# que sale byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz lorna.tsx.

SHA = 085bd6aa44619eb78114b701ce076e05168b6acd6bdead64776f81bc03c04b04
CINTA = lorna.tsx
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = cargador lector suelta1 suelta2 suelta3 fad topo titulo menu fase1 fase3 fase5
ANOTADOS = $(MODS)
ORG_cargador = 0xC350
TAM_cargador = 0x0181
TIT_cargador = LORNA - MSX (Topo Soft) - el que busca la RAM
ORG_lector = 0x0100
TAM_lector = 0x0139
TIT_lector = LORNA - MSX (Topo Soft) - el lector de cinta
ORG_suelta1 = 0x83F9
TAM_suelta1 = 0x003F
TIT_suelta1 = LORNA - MSX (Topo Soft) - el que suelta el anuncio
ORG_suelta2 = 0x848C
TAM_suelta2 = 0x003F
TIT_suelta2 = LORNA - MSX (Topo Soft) - el que suelta la presentacion
ORG_suelta3 = 0x8551
TAM_suelta3 = 0x003F
TIT_suelta3 = LORNA - MSX (Topo Soft) - el que suelta el titulo
ORG_fad = 0x88B7
TAM_fad = 0x1CFA
TIT_fad = LORNA - MSX (Topo Soft) - el anuncio contra la droga
ORG_topo = 0x88B8
TAM_topo = 0x1B8B
TIT_topo = LORNA - MSX (Topo Soft) - la presentacion de Topo Soft
ORG_titulo = 0x88B8
TAM_titulo = 0x1CF9
TIT_titulo = LORNA - MSX (Topo Soft) - la pantalla del titulo
ORG_menu = 0xB000
TAM_menu = 0x16E6
TIT_menu = LORNA - MSX (Topo Soft) - el menu, las claves, la musica y lo que usan todas las fases
ORG_fase1 = 0x1A00
TAM_fase1 = 0x8920
TIT_fase1 = LORNA - MSX (Topo Soft) - las fases 1 y 2
ORG_fase3 = 0x0F26
TAM_fase3 = 0x8A50
TIT_fase3 = LORNA - MSX (Topo Soft) - las fases 3 y 4
ORG_fase5 = 0x1CE4
TAM_fase5 = 0x8000
TIT_fase5 = LORNA - MSX (Topo Soft) - la fase 5

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos

all: listado verify sanity

$(CINTA):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Lorna (Topo Soft, 1990) para MSX, la cinta entera (.tsx)."
	@echo "     sha256: $(SHA)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(CINTA) tools/monta_cinta.py tools/tsx_parse.py
	@echo "$(SHA)  $(CINTA)" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta
	@$(PY) tools/tsx_parse.py $(CINTA) $(W)/cinta > $(W)/cinta/bloques.txt
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt $(SRC)/valores_*.json) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/contexto.py tools/valores.py
	$(PY) tools/anota.py
	@touch $@

$(ANOTADOS:%=$(SRC)/%.notes): $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes tools/msx.sym $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio


JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
