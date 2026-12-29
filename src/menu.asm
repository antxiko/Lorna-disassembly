; ==========================================================================
; LORNA - MSX (Topo Soft) - el menu, las claves, la musica y lo que usan todas las fases
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ======================================================================
; CODIGO 0xb000..0xb003  (3 bytes)
; ======================================================================


salta_al_menu:		; Salta al menu
	jp menu		;b000   ; teclado, redefinir, joystick, fase y jugar

; ----------------------------------------------------------------------
; DATOS fase_elegida: De 0 a 4
;   0xb003..0xb004  (1 bytes)
DATA_fase_elegida:
	defb 000h	; b003

; ----------------------------------------------------------------------
; DATOS teclas_que_se_redefinen: Seis: sitio, letra y donde se guarda
;   0xb004..0xb022  (30 bytes)
DATA_teclas_que_se_redefinen:
	defb 007h,038h,04fh,06ch,0c3h,007h,048h,050h,06eh,0c3h,007h,058h,051h,068h,0c3h,007h	; b004  .8Ol..HPn..XQh..
	defb 068h,041h,06ah,0c3h,007h,080h,03dh,070h,0c3h,007h,0a0h,048h,072h,0c3h	; b014  hAj...=p...Hr.

; ----------------------------------------------------------------------
; DATOS textos_del_menu: Cuantos, y cada uno con su sitio; y los renglones que
;   se resaltan
;   0xb022..0xb16c  (330 bytes)
DATA_textos_del_menu:
	defb 007h,00dh,018h,04ch,04fh,052h,04eh,041h,000h,00bh,038h,031h,03eh,054h,045h,043h	; b022  ...LORNA..81>TEC
	defb 04ch,041h,044h,04fh,000h,00bh,048h,032h,03eh,052h,045h,044h,045h,046h,049h,04eh	; b032  LADO..H2>REDEFIN
	defb 049h,052h,000h,00bh,058h,033h,03eh,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; b042  IR..X3>JOYSTICK.
	defb 00bh,068h,034h,03eh,046h,041h,053h,045h,03eh,031h,000h,00bh,088h,030h,03eh,04ah	; b052  .h4>FASE>1...0>J
	defb 055h,047h,041h,052h,000h,018h,0a0h,054h,04fh,050h,04fh,000h,00bh,038h,009h,051h	; b062  UGAR...TOPO..8.Q
	defb 00bh,058h,00ah,051h,00bh,088h,007h,00ah,00bh,048h,00bh,00ah,009h,00bh,000h,031h	; b072  .X.Q.....H.....1
	defb 039h,039h,030h,03fh,054h,04fh,050h,04fh,000h,006h,018h,042h,041h,053h,041h,044h	; b082  990?TOPO...BASAD
	defb 04fh,03eh,045h,04eh,000h,00ch,028h,045h,04ch,03eh,043h,04fh,04dh,049h,043h,03eh	; b092  O>EN..(EL>COMIC>
	defb 044h,045h,03eh,041h,05ah,050h,049h,052h,049h,000h,006h,040h,050h,052h,04fh,047h	; b0a2  DE>AZPIRI..@PROG
	defb 052h,041h,04dh,041h,03ah,000h,00ch,050h,047h,041h,042h,052h,049h,045h,04ch,03eh	; b0b2  RAMA:..PGABRIEL>
	defb 04fh,052h,054h,041h,053h,000h,006h,070h,047h,052h,041h,046h,049h,043h,04fh,053h	; b0c2  ORTAS..pGRAFICOS
	defb 03ah,000h,00ch,080h,052h,041h,046h,041h,045h,04ch,03eh,043h,041h,042h,052h,045h	; b0d2  :...RAFAEL>CABRE
	defb 052h,041h,000h,006h,0a0h,04dh,055h,053h,049h,043h,041h,03ah,000h,00ch,0b0h,054h	; b0e2  RA...MUSICA:...T
	defb 03eh,050h,03eh,04dh,000h,007h,007h,018h,052h,045h,044h,045h,046h,049h,04eh,049h	; b0f2  >P>M....REDEFINI
	defb 052h,03eh,054h,045h,043h,04ch,041h,053h,000h,009h,038h,049h,05ah,051h,055h,049h	; b102  R>TECLAS..8IZQUI
	defb 045h,052h,044h,041h,000h,009h,048h,044h,045h,052h,045h,043h,048h,041h,000h,009h	; b112  ERDA..HDERECHA..
	defb 058h,053h,041h,04ch,054h,04fh,03fh,041h,052h,052h,049h,042h,041h,000h,009h,068h	; b122  XSALTO?ARRIBA..h
	defb 041h,047h,041h,043h,048h,041h,044h,04fh,03fh,041h,042h,041h,04ah,04fh,000h,009h	; b132  AGACHADO?ABAJO..
	defb 080h,047h,04fh,04ch,050h,045h,03fh,044h,049h,053h,050h,041h,052h,04fh,000h,009h	; b142  .GOLPE?DISPARO..
	defb 0a0h,050h,041h,055h,053h,041h,000h,001h,008h,040h,043h,041h,052h,047h,041h,04eh	; b152  .PAUSA...@CARGAN
	defb 044h,04fh,03eh,046h,041h,053h,045h,03eh,03ch,000h	; b162  DO>FASE><.

; ======================================================================
; CODIGO 0xb16c..0xb464  (760 bytes)
; ======================================================================


menu:		; Teclado, redefinir, joystick, fase y jugar
	ld sp,0fff0h		;b16c
	call quita_la_interrupcion		;b16f   ; Y guarda la que habia
	call prepara_la_pantalla		;b172   ; SCREEN 2, sin sprites
	call arranca_la_musica		;b175   ; si no suena ya
	call borra_las_letras		;b178   ; borra las letras
	ld hl,0c6a9h		;b17b   ; PARA LA CINTA
	call escribe_los_textos		;b17e   ; cuantos, y de cada uno su sitio
	ld bc,00000h		;b181
	call espera		;b184   ; BC vueltas
	call espera		;b187   ; BC vueltas
	call espera		;b18a   ; BC vueltas
creditos:		; Creditos
	call borra_las_letras		;b18d   ; borra las letras
	ld hl,0b07eh		;b190
	call escribe_los_textos		;b193   ; cuantos, y de cada uno su sitio
	ld de,00000h		;b196
creditos_1:
	ld b,03ch		;b199   ; 60 vueltas
creditos_2:
	djnz creditos_2		;b19b   ; repite desde 0xB19B, 60 vueltas: 9 vueltas
	ld b,009h		;b19d   ; 9 vueltas
creditos_3:
	ld a,b			;b19f   ; 9 vueltas, a A
	dec a			;b1a0   ; 9 vueltas - 1
	call lee_una_fila		;b1a1   ; la fila A del teclado
	cp 0ffh		;b1a4   ; es 0xFF? (la fila A del teclado)
	jr nz,pinta_el_menu		;b1a6   ; no: pinta el menu
	djnz creditos_3		;b1a8   ; repite desde 0xB19F, 9 vueltas: la fila A del teclado
	inc de			;b1aa   ; DE al byte siguiente, para la proxima
	ld a,d			;b1ab   ; DE es cero?
	or e			;b1ac   ; cero si los dos bytes de DE lo son
	jr nz,creditos_1		;b1ad   ; no: atras, a 0xB199: 60 vueltas
	jp pinta_el_menu		;b1af   ; pinta el menu
pinta_el_menu:		; Pinta el menu
	call borra_las_letras		;b1b2   ; borra las letras
	call resalta_lo_elegido		;b1b5   ; resalta lo elegido
	ld hl,0b022h		;b1b8   ; cuantos, y cada uno con su sitio
	call escribe_los_textos		;b1bb   ; cuantos, y de cada uno su sitio
mira_las_teclas:		; Y si no se toca nada, vuelve a los creditos
	ld de,00000h		;b1be
mira_las_teclas_1:
	ld b,028h		;b1c1   ; 40 vueltas
mira_las_teclas_2:
	djnz mira_las_teclas_2		;b1c3   ; repite desde 0xB1C3, 40 vueltas
	inc de			;b1c5   ; DE al byte siguiente, para la proxima
	ld a,d			;b1c6   ; DE es cero?
	or e			;b1c7   ; cero si los dos bytes de DE lo son
	jp z,creditos		;b1c8   ; si: creditos
	ld a,001h		;b1cb
	push de			;b1cd   ; guarda DE mientras llama a mira_una_combinacion
	call mira_una_combinacion		;b1ce   ; nueve filas del teclado, tienen que estar justo esas
	pop de			;b1d1   ; DE otra vez: borra las letras
	jr nz,ensenia_las_claves_4		;b1d2   ; no: adelante, a 0xB214: la fila A del teclado
	call borra_las_letras		;b1d4   ; borra las letras
	ld hl,0b5b7h		;b1d7   ; HOLA, CUANTO TIEMPO
	call escribe_los_textos		;b1da   ; cuantos, y de cada uno su sitio
	ld bc,00000h		;b1dd
espera_la_segunda_combinacion:		; A, L, N, U y Z, y otras cuatro que sobran
	push bc			;b1e0   ; guarda BC mientras llama a mira_una_combinacion
	ld a,002h		;b1e1
	call mira_una_combinacion		;b1e3   ; nueve filas del teclado, tienen que estar justo esas
	pop bc			;b1e6   ; BC otra vez, como en 0xB1E0
	jr z,ensenia_las_claves		;b1e7   ; si: ensenia las claves
	dec bc			;b1e9   ; BC, una vuelta menos
	ld a,b			;b1ea   ; queda algo en BC?
	or c			;b1eb   ; cero si los dos bytes de BC lo son
	jr nz,espera_la_segunda_combinacion		;b1ec   ; no: A, L, N, U y Z, y otras cuatro que sobran
	jr pinta_el_menu		;b1ee   ; pinta el menu
ensenia_las_claves:		; Ensenia las claves
	call borra_las_letras		;b1f0   ; borra las letras
	ld hl,0b5cfh		;b1f3
	call escribe_los_textos		;b1f6   ; cuantos, y de cada uno su sitio
	ld de,00000h		;b1f9
ensenia_las_claves_1:
	ld b,0c8h		;b1fc   ; 200 vueltas
ensenia_las_claves_2:
	djnz ensenia_las_claves_2		;b1fe   ; repite desde 0xB1FE, 200 vueltas: 9 vueltas
	ld b,009h		;b200   ; 9 vueltas
ensenia_las_claves_3:
	ld a,b			;b202   ; 9 vueltas, a A
	dec a			;b203   ; 9 vueltas - 1
	call lee_una_fila		;b204   ; la fila A del teclado
	cp 0ffh		;b207   ; es 0xFF? (la fila A del teclado)
	jr nz,pinta_el_menu		;b209   ; no: pinta el menu
	djnz ensenia_las_claves_3		;b20b   ; repite desde 0xB202, 9 vueltas: la fila A del teclado
	inc de			;b20d   ; DE al byte siguiente, para la proxima
	ld a,d			;b20e   ; DE es cero?
	or e			;b20f   ; cero si los dos bytes de DE lo son
	jr nz,ensenia_las_claves_1		;b210   ; no: atras, a 0xB1FC: 200 vueltas
	jr pinta_el_menu		;b212   ; pinta el menu
ensenia_las_claves_4:
	ld a,000h		;b214
	call lee_una_fila		;b216   ; la fila A del teclado
	and 002h		;b219   ; A: solo los bits de 2
	jr nz,ensenia_las_claves_5		;b21b   ; no: adelante, a 0xB235: la fila A del teclado
	ld a,(0c367h)		;b21d   ; si se juega con el joystick
	or a			;b220   ; si se juega con el joystick: es cero?
	jp z,mira_las_teclas		;b221   ; si: Y si no se toca nada, vuelve a los creditos
	call apaga_lo_elegido		;b224   ; apaga lo elegido
	ld a,000h		;b227   ; 0, para si se juega con el joystick
	ld (0c367h),a		;b229   ; guarda si se juega con el joystick
	call resalta_lo_elegido		;b22c   ; resalta lo elegido
	ld de,00000h		;b22f
	jp mira_las_teclas_1		;b232   ; atras, a 0xB1C1: 40 vueltas
ensenia_las_claves_5:
	ld a,000h		;b235
	call lee_una_fila		;b237   ; la fila A del teclado
	and 008h		;b23a   ; A: solo los bits de 8
	jr nz,opcion_fase		;b23c   ; no: opcion fase
	ld a,(0c367h)		;b23e   ; si se juega con el joystick
	cp 001h		;b241   ; si se juega con el joystick: 1?
	jp z,mira_las_teclas		;b243   ; si: Y si no se toca nada, vuelve a los creditos
	call apaga_lo_elegido		;b246   ; apaga lo elegido
	ld a,001h		;b249   ; 1, para si se juega con el joystick
	ld (0c367h),a		;b24b   ; guarda si se juega con el joystick
	call resalta_lo_elegido		;b24e   ; resalta lo elegido
	ld de,00000h		;b251
	jp mira_las_teclas_1		;b254   ; atras, a 0xB1C1: 40 vueltas
opcion_fase:		; Opcion fase
	ld a,000h		;b257
	call lee_una_fila		;b259   ; la fila A del teclado
	and 010h		;b25c   ; A: solo los bits de 0x10
	jr nz,opcion_redefinir		;b25e   ; no: seis teclas, sin repetir
	ld a,(0b003h)		;b260   ; la fase elegida
	inc a			;b263   ; la fase elegida + 1
	cp 005h		;b264   ; la fase elegida: 5?
	jr c,opcion_fase_1		;b266   ; si: adelante, a 0xB26A: la fase elegida
	ld a,000h		;b268   ; 0, para la fase elegida
opcion_fase_1:
	ld (0b003h),a		;b26a   ; guarda la fase elegida
	add a,031h		;b26d   ; 0, para la fase elegida + 0x31
	ld (0b05bh),a		;b26f   ; guarda el numero de fase del menu
	ld hl,0b022h		;b272   ; cuantos, y cada uno con su sitio
	call escribe_los_textos		;b275   ; cuantos, y de cada uno su sitio
	ld bc,00000h		;b278
	call espera		;b27b   ; BC vueltas
	jp mira_las_teclas		;b27e   ; Y si no se toca nada, vuelve a los creditos
opcion_redefinir:		; Seis teclas, sin repetir
	ld a,000h		;b281
	call lee_una_fila		;b283   ; la fila A del teclado
	and 004h		;b286   ; A: solo los bits de 4
	jp nz,opcion_jugar		;b288   ; no: con la clave, si no es la fase 1
	call calla_la_musica		;b28b   ; calla la musica
	ld hl,0b07ah		;b28e
	call resalta_un_renglon		;b291   ; resalta un renglon
	ld bc,02710h		;b294
	call espera		;b297   ; BC vueltas
	call borra_las_letras		;b29a   ; borra las letras
	ld hl,0b0f7h		;b29d
	call escribe_los_textos		;b2a0   ; cuantos, y de cada uno su sitio
	ld b,006h		;b2a3   ; 6 vueltas
	ld hl,0b004h		;b2a5   ; las teclas que se redefinen
opcion_redefinir_1:
	push bc			;b2a8   ; guarda BC mientras llama a casilla_a_vram y una_letra
	push hl			;b2a9   ; guarda HL mientras llama a casilla_a_vram y una_letra
	ld e,(hl)			;b2aa   ; E, byte bajo de las teclas que se redefinen
	inc hl			;b2ab   ; HL al byte siguiente de las teclas que se redefinen
	ld d,(hl)			;b2ac   ; D, byte alto de las teclas que se redefinen
	inc hl			;b2ad   ; HL al byte siguiente de las teclas que se redefinen
	call casilla_a_vram		;b2ae   ; de D y E a DE
	ld a,(hl)			;b2b1   ; lee el byte que toca: una letra
	call una_letra		;b2b2   ; una letra
	pop hl			;b2b5   ; HL otra vez, como en 0xB2A9
	ld de,00005h		;b2b6   ; 5: para sumarlo
	add hl,de			;b2b9   ; HL + 5: para sumarlo
	pop bc			;b2ba   ; BC otra vez: BC vueltas
	djnz opcion_redefinir_1		;b2bb   ; repite desde 0xB2A8, 6 vueltas
	ld bc,02710h		;b2bd
	call espera		;b2c0   ; BC vueltas
	ld b,006h		;b2c3   ; 6 vueltas
	ld hl,0b004h		;b2c5   ; las teclas que se redefinen
opcion_redefinir_2:
	push bc			;b2c8   ; guarda BC mientras llama a color_de_una_casilla y apunta_para_escribir
	push hl			;b2c9   ; guarda HL mientras llama a color_de_una_casilla y apunta_para_escribir
	ld e,(hl)			;b2ca   ; E, byte bajo de las teclas que se redefinen
	inc hl			;b2cb   ; HL al byte siguiente de las teclas que se redefinen
	ld d,(hl)			;b2cc   ; D, byte alto de las teclas que se redefinen
	call color_de_una_casilla		;b2cd   ; color de una casilla
	ex de,hl			;b2d0   ; HL pasa a DE: color de una casilla
	call apunta_para_escribir		;b2d1   ; HL, la direccion de la VRAM
	di			;b2d4   ; sin interrupciones mientras: 8 vueltas
	ld a,00ah		;b2d5
	ld b,008h		;b2d7   ; 8 vueltas
opcion_redefinir_3:
	out (098h),a		;b2d9   ; a la VRAM
	nop			;b2db
	djnz opcion_redefinir_3		;b2dc   ; repite desde 0xB2D9, 8 vueltas: a la VRAM
	call espera_una_tecla		;b2de   ; A, su letra
	di			;b2e1   ; sin interrupciones mientras: BC vueltas
	pop hl			;b2e2   ; HL otra vez, como en 0xB2C9
	cp 040h		;b2e3   ; 0x40?
	jr nz,opcion_redefinir_4		;b2e5   ; no: adelante, a 0xB2F4
	pop bc			;b2e7   ; BC otra vez: BC vueltas
	ld bc,00bb8h		;b2e8
	call espera		;b2eb   ; BC vueltas
	call arranca_la_musica		;b2ee   ; si no suena ya
	jp pinta_el_menu		;b2f1   ; pinta el menu
opcion_redefinir_4:
	ex af,af'			;b2f4   ; guarda A en el otro juego
	exx			;b2f5   ; cambia al otro juego de registros
	ld a,006h		;b2f6   ; 6 menos B
	pop bc			;b2f8   ; saca BC, que se guardo antes de llegar aqui
	sub b			;b2f9   ; 6 menos B - B
	push bc			;b2fa   ; guarda BC: hace falta para otra cosa
	jr z,opcion_redefinir_7		;b2fb   ; si: adelante, a 0xB310
	ld b,a			;b2fd
	ex af,af'			;b2fe   ; recupera el A guardado
	ld hl,0b006h		;b2ff
	ld de,00005h		;b302   ; 5: para sumarlo
opcion_redefinir_5:
	cp (hl)			;b305
	jr nz,opcion_redefinir_6		;b306   ; no: adelante, a 0xB30C
	exx			;b308   ; vuelve a los de antes
	pop bc			;b309   ; BC otra vez, como en 0xB2FA
	jr opcion_redefinir_2		;b30a   ; atras, a 0xB2C8
opcion_redefinir_6:
	add hl,de			;b30c   ; HL + 5: para sumarlo
	djnz opcion_redefinir_5		;b30d   ; repite desde 0xB305, B vueltas
	ex af,af'			;b30f   ; guarda A en el otro juego
opcion_redefinir_7:
	exx			;b310   ; cambia al otro juego de registros
	ld e,(hl)			;b311   ; E, de 5: para sumarlo
	push hl			;b312   ; guarda HL mientras llama a color_de_una_casilla y apunta_para_escribir
	inc hl			;b313   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;b314   ; D, de 5: para sumarlo
	call color_de_una_casilla		;b315   ; color de una casilla
	ex de,hl			;b318   ; HL pasa a DE: color de una casilla
	call apunta_para_escribir		;b319   ; HL, la direccion de la VRAM
	ld a,0f1h		;b31c
	push bc			;b31e   ; guarda BC: el bucle lo gasta
	ld b,008h		;b31f   ; 8 vueltas
opcion_redefinir_8:
	out (098h),a		;b321   ; a la VRAM
	nop			;b323
	djnz opcion_redefinir_8		;b324   ; repite desde 0xB321, 8 vueltas: a la VRAM
	pop bc			;b326   ; BC otra vez, como en 0xB31E
	ex af,af'			;b327   ; recupera el A guardado
	pop hl			;b328   ; HL otra vez, como en 0xB312
	ld e,(hl)			;b329   ; E, byte bajo de la direccion leida
	inc hl			;b32a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;b32b   ; D, byte alto: de D y E a DE
	inc hl			;b32c   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;b32d   ; lo guarda donde apunta HL
	call casilla_a_vram		;b32e   ; de D y E a DE
	ld a,(hl)			;b331   ; lee el byte que toca
	inc hl			;b332   ; HL al byte siguiente, para la proxima
	push bc			;b333   ; guarda BC mientras llama a una_letra
	push hl			;b334   ; guarda HL mientras llama a una_letra
	call una_letra		;b335   ; una letra
	di			;b338   ; sin interrupciones: va a usar la pila o el VDP
	pop hl			;b339   ; HL otra vez, como en 0xB334
	pop bc			;b33a   ; BC otra vez, como en 0xB333
	ld e,(hl)			;b33b   ; E, byte bajo de la direccion leida
	inc hl			;b33c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;b33d   ; D, byte alto de la direccion leida
	inc hl			;b33e   ; HL al byte siguiente, para la proxima
	ld a,b			;b33f
	ld (de),a			;b340   ; lo guarda donde apunta DE
	inc de			;b341   ; DE al byte siguiente, que es el que toca
	ld a,c			;b342
	ld (de),a			;b343   ; lo guarda donde apunta DE
	pop bc			;b344   ; saca BC, que se guardo antes de llegar aqui
	djnz opcion_redefinir_2		;b345   ; repite desde 0xB2C8, 6 vueltas
	call arranca_la_musica		;b347   ; si no suena ya
	jp pinta_el_menu		;b34a   ; pinta el menu
opcion_jugar:		; Con la clave, si no es la fase 1
	ld a,000h		;b34d
	call lee_una_fila		;b34f   ; la fila A del teclado
	and 001h		;b352   ; A: solo los bits de 1
	jp nz,mira_las_teclas_1		;b354   ; no: atras, a 0xB1C1: 40 vueltas
	call calla_la_musica		;b357   ; calla la musica
	call quita_la_interrupcion		;b35a   ; Y guarda la que habia
	ld hl,0b076h		;b35d
	call resalta_un_renglon		;b360   ; resalta un renglon
	ld bc,00000h		;b363
	call espera		;b366   ; BC vueltas
	call borra_las_letras		;b369   ; borra las letras
	ld a,(0b003h)		;b36c   ; la fase elegida
	inc a			;b36f   ; la fase elegida + 1
	ld (0c300h),a		;b370   ; guarda la fase
	ld a,(0b003h)		;b373   ; la fase elegida
	or a			;b376   ; la fase elegida: es cero?
	jp nz,juega_la_fase_2		;b377   ; no: juega la fase 2
	jr juega_la_fase_2_1		;b37a   ; adelante, a 0xB38F
juega_la_fase_2:		; Juega la fase 2
	cp 001h		;b37c   ; la fase elegida: 1?
	jp nz,juega_la_fase_3		;b37e   ; no: juega la fase 3
	ld hl,0b54fh		;b381
	call pide_la_clave		;b384   ; tres intentos
	jr nc,juega_la_fase_2_1		;b387   ; no: adelante, a 0xB38F
	call arranca_la_musica		;b389   ; si no suena ya
	jp pinta_el_menu		;b38c   ; pinta el menu
juega_la_fase_2_1:
	ld ix,01a00h		;b38f
	ld de,08920h		;b393
	ld a,081h		;b396
	jp lee_la_fase		;b398   ; Y salta a ella
juega_la_fase_3:		; Juega la fase 3
	cp 002h		;b39b   ; la fase elegida: 2?
	jp nz,juega_la_fase_4		;b39d   ; no: juega la fase 4
	ld hl,0b554h		;b3a0
	call pide_la_clave		;b3a3   ; tres intentos
	jr nc,juega_la_fase_3_1		;b3a6   ; no: adelante, a 0xB3AE
	call arranca_la_musica		;b3a8   ; si no suena ya
	jp pinta_el_menu		;b3ab   ; pinta el menu
juega_la_fase_3_1:
	ld ix,00f26h		;b3ae
	ld de,08a50h		;b3b2
	ld a,082h		;b3b5
	jp lee_la_fase		;b3b7   ; Y salta a ella
juega_la_fase_4:		; Juega la fase 4
	cp 003h		;b3ba   ; la fase elegida: 3?
	jr nz,juega_la_fase_5		;b3bc   ; no: juega la fase 5
	ld hl,0b55dh		;b3be
	call pide_la_clave		;b3c1   ; tres intentos
	jr nc,juega_la_fase_3_1		;b3c4   ; no: atras, a 0xB3AE
	call arranca_la_musica		;b3c6   ; si no suena ya
	jp pinta_el_menu		;b3c9   ; pinta el menu
juega_la_fase_5:		; Juega la fase 5
	ld hl,0b563h		;b3cc
	call pide_la_clave		;b3cf   ; tres intentos
	jr nc,juega_la_fase_5_1		;b3d2   ; no: adelante, a 0xB3DA
	call arranca_la_musica		;b3d4   ; si no suena ya
	jp pinta_el_menu		;b3d7   ; pinta el menu
juega_la_fase_5_1:
	ld ix,01ce4h		;b3da
	ld de,08000h		;b3de
	ld a,083h		;b3e1
	jp lee_la_fase		;b3e3   ; Y salta a ella
lee_la_fase:		; Y salta a ella
	push ix		;b3e6   ; guarda IX mientras llama a escribe_los_textos
	push de			;b3e8   ; guarda DE mientras llama a escribe_los_textos
	push af			;b3e9   ; guarda A y banderas mientras llama a escribe_los_textos
	ld a,(0c300h)		;b3ea   ; la fase
	add a,030h		;b3ed   ; la fase + 0x30
	ld (0b16ah),a		;b3ef   ; guarda el numero de fase del letrero
	ld hl,0b159h		;b3f2
	call escribe_los_textos		;b3f5   ; cuantos, y de cada uno su sitio
	ld hl,0c6bah		;b3f8
	call escribe_los_textos		;b3fb   ; cuantos, y de cada uno su sitio
	pop af			;b3fe   ; A y banderas otra vez, como en 0xB3E9
	pop de			;b3ff   ; DE otra vez, como en 0xB3E8
	pop ix		;b400   ; IX otra vez, como en 0xB3E6
	ld sp,0fff0h		;b402
	push ix		;b405   ; guarda IX: se saca mas adelante, en otra parte
	jp lee_una_fase		;b407   ; en dos bloques, y repite cada uno hasta que salga bien
resalta_lo_elegido:		; Resalta lo elegido
	ld a,(0c367h)		;b40a   ; si se juega con el joystick
	add a,a			;b40d   ; x 4: si se juega con el joystick
	add a,a			;b40e   ; x 4: si se juega con el joystick
	ld c,a			;b40f   ; si se juega con el joystick + + si se juega con, a C
	ld b,000h		;b410   ; 0 vueltas
	ld hl,0b06eh		;b412   ; 0xB06E: a lo que se suma
	add hl,bc			;b415   ; 0xB06E: a lo que se suma + BC
resalta_un_renglon:		; Resalta un renglon
	ld e,(hl)			;b416   ; E, byte bajo de la direccion leida
	inc hl			;b417   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;b418   ; D, byte alto de la direccion leida
	inc hl			;b419   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b41a
	inc hl			;b41b   ; HL al byte siguiente, para la proxima
	di			;b41c   ; sin interrupciones mientras: color de una casilla
resalta_un_renglon_1:
	push de			;b41d   ; guarda DE mientras llama a color_de_una_casilla y apunta_para_escribir
	call color_de_una_casilla		;b41e   ; color de una casilla
	ex de,hl			;b421   ; HL pasa a DE: color de una casilla
	call apunta_para_escribir		;b422   ; HL, la direccion de la VRAM
	ex de,hl			;b425   ; HL pasa a DE: HL, la direccion de la VRAM
	ld a,(hl)			;b426   ; lee el byte que toca: 8 vueltas
	ld b,008h		;b427   ; 8 vueltas
resalta_un_renglon_2:
	out (098h),a		;b429   ; a la VRAM
	nop			;b42b
	djnz resalta_un_renglon_2		;b42c   ; repite desde 0xB429, 8 vueltas: a la VRAM
	pop de			;b42e   ; DE otra vez, como en 0xB41D
	inc e			;b42f
	dec c			;b430
	jr nz,resalta_un_renglon_1		;b431   ; no: atras, a 0xB41D: color de una casilla
	ei			;b433   ; vuelven las interrupciones
	ret			;b434   ; fin de resalta_un_renglon
espera_una_tecla:		; A, su letra
	ld b,000h		;b435
espera_una_tecla_1:
	in a,(0aah)		;b437   ; que fila del teclado
	and 0f0h		;b439   ; A: solo los bits de 0xF0
	add a,b			;b43b
	out (0aah),a		;b43c   ; que fila del teclado
	in a,(0a9h)		;b43e   ; la fila del teclado
	cp 0ffh		;b440   ; es 0xFF? (la fila del teclado)
	jr z,espera_una_tecla_3		;b442   ; si: adelante, a 0xB45C
	ld c,080h		;b444
	ld d,0ffh		;b446
espera_una_tecla_2:
	inc d			;b448
	rlc c		;b449   ; C: gira a la izquierda
	rrca			;b44b   ; A: gira a la derecha
	jr c,espera_una_tecla_2		;b44c   ; si: atras, a 0xB448
	ld a,b			;b44e
	add a,a			;b44f   ; ocho teclas por fila
	add a,a			;b450   ; ocho teclas por fila
	add a,a			;b451   ; ocho teclas por fila
	add a,d			;b452
	ld e,a			;b453
	ld d,000h		;b454   ; D a cero: solo cuenta E
	ld hl,0b464h		;b456   ; letras del teclado
	add hl,de			;b459   ; letras del teclado + DE
	ld a,(hl)			;b45a   ; lee letras del teclado
	ret			;b45b   ; fin de espera_una_tecla
espera_una_tecla_3:
	inc b			;b45c
	ld a,009h		;b45d
	cp b			;b45f
	jr nz,espera_una_tecla_1		;b460   ; no: atras, a 0xB437: que fila del teclado
	jr espera_una_tecla		;b462   ; A, su letra

; ----------------------------------------------------------------------
; DATOS letras_del_teclado: Letras del teclado
;   0xb464..0xb4ad  (73 bytes)
DATA_letras_del_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,040h,040h,040h,040h,040h,040h	; b464  0123456789@@@@@@
	defb 040h,040h,040h,040h,040h,040h,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; b474  @@@@@@ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; b484  KLMNOPQRSTUVWXYZ
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; b494  @@@@@@@@@@@@@@@@
	defb 03dh,040h,040h,040h,040h,040h,040h,040h,040h	; b4a4  =@@@@@@@@

; ======================================================================
; CODIGO 0xb4ad..0xb51e  (113 bytes)
; ======================================================================


espera:		; BC vueltas
	inc bc			;b4ad   ; BC, uno mas
	push bc			;b4ae   ; BC pasa a BC
	pop bc			;b4af   ; y ya esta en BC
	ld a,b			;b4b0   ; BC es cero?
	or c			;b4b1   ; cero si los dos bytes de BC lo son
	jr nz,espera		;b4b2   ; no: BC vueltas
	ret			;b4b4   ; fin de espera
pide_la_clave:		; Tres intentos
	ld b,003h		;b4b5   ; 3 vueltas
pide_la_clave_1:
	push bc			;b4b7   ; guarda BC mientras llama a borra_las_letras y escribe_los_textos
	push hl			;b4b8   ; guarda HL mientras llama a borra_las_letras y escribe_los_textos
	push hl			;b4b9   ; guarda HL mientras llama a borra_las_letras y escribe_los_textos
	call borra_las_letras		;b4ba   ; borra las letras
	ld hl,0b532h		;b4bd   ; LOLI, PLANINGA, BLACK y CROWN
	call escribe_los_textos		;b4c0   ; cuantos, y de cada uno su sitio
	pop hl			;b4c3   ; HL otra vez: la clave que se escribe
	push hl			;b4c4   ; guarda HL mientras llama a espera_una_tecla y casilla_a_vram
	ld b,(hl)			;b4c5
	ld de,05008h		;b4c6
	ld hl,0b51eh		;b4c9   ; la clave que se escribe
pide_la_clave_2:
	push bc			;b4cc   ; guarda BC mientras llama a espera_una_tecla
	push de			;b4cd   ; guarda DE mientras llama a espera_una_tecla
	push hl			;b4ce   ; guarda HL mientras llama a espera_una_tecla
	call espera_una_tecla		;b4cf   ; A, su letra
	pop hl			;b4d2   ; HL otra vez, como en 0xB4CE
	pop de			;b4d3   ; DE otra vez, como en 0xB4CD
	pop bc			;b4d4   ; BC otra vez, como en 0xB4CC
	cp 040h		;b4d5   ; 0x40?
	jr z,pide_la_clave_6		;b4d7   ; si: adelante, a 0xB500: la clave que se escribe
	ld (hl),a			;b4d9   ; lo guarda donde apunta HL
	inc hl			;b4da   ; HL al byte siguiente, para la proxima
	inc e			;b4db
	push bc			;b4dc   ; guarda BC mientras llama a casilla_a_vram y una_letra
	push de			;b4dd   ; guarda DE mientras llama a casilla_a_vram y una_letra
	push hl			;b4de   ; guarda HL mientras llama a casilla_a_vram y una_letra
	push af			;b4df   ; guarda A y banderas mientras llama a casilla_a_vram
	call casilla_a_vram		;b4e0   ; de D y E a DE
	pop af			;b4e3   ; A y banderas otra vez: una letra
	call una_letra		;b4e4   ; una letra
pide_la_clave_3:
	ld b,009h		;b4e7   ; 9 vueltas
pide_la_clave_4:
	ld a,b			;b4e9   ; 9 vueltas, a A
	dec a			;b4ea   ; 9 vueltas - 1
	call lee_una_fila		;b4eb   ; la fila A del teclado
	cp 0ffh		;b4ee   ; es 0xFF? (la fila A del teclado)
	jr nz,pide_la_clave_3		;b4f0   ; no: atras, a 0xB4E7: 9 vueltas
	djnz pide_la_clave_4		;b4f2   ; repite desde 0xB4E9, 9 vueltas: la fila A del teclado
	pop hl			;b4f4   ; HL otra vez: A, su letra
	pop de			;b4f5   ; DE otra vez: A, su letra
	pop bc			;b4f6   ; BC otra vez: A, su letra
	djnz pide_la_clave_2		;b4f7   ; repite desde 0xB4CC, B vueltas: A, su letra
pide_la_clave_5:
	call espera_una_tecla		;b4f9   ; A, su letra
	cp 040h		;b4fc   ; 0x40?
	jr nz,pide_la_clave_5		;b4fe   ; no: atras, a 0xB4F9: A, su letra
pide_la_clave_6:
	pop hl			;b500   ; HL otra vez: la clave que se escribe
	ld de,0b51eh		;b501   ; la clave que se escribe
	ld b,(hl)			;b504
	inc hl			;b505   ; HL al byte siguiente, para la proxima
compara_la_clave:		; Compara la clave
	ld a,(de)			;b506   ; lee la clave que se escribe
	inc de			;b507   ; DE al byte siguiente de la clave que se escribe
	cp (hl)			;b508
	inc hl			;b509   ; HL al byte siguiente, para la proxima
	jr nz,compara_la_clave_1		;b50a   ; no: adelante, a 0xB515: borra las letras
	djnz compara_la_clave		;b50c   ; repite desde 0xB506, B vueltas
	pop hl			;b50e   ; HL otra vez: borra las letras
	pop bc			;b50f   ; BC otra vez: borra las letras
	call borra_las_letras		;b510   ; borra las letras
	and a			;b513   ; sale sin acarreo, y con Z si A es cero
	ret			;b514   ; sale con Z si A es cero, y sin acarreo de compara_la_clave
compara_la_clave_1:
	pop hl			;b515   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;b516   ; saca BC, que se guardo antes de llegar aqui
	djnz pide_la_clave_1		;b517   ; repite desde 0xB4B7, 3 vueltas: borra las letras
	call borra_las_letras		;b519   ; borra las letras
	scf			;b51c   ; acarreo: compara_la_clave dice que no
	ret			;b51d   ; sale con acarreo de compara_la_clave

; ----------------------------------------------------------------------
; DATOS clave_que_se_escribe: Clave que se escribe
;   0xb51e..0xb532  (20 bytes)
DATA_clave_que_se_escribe:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51e  ................
	defb 000h,000h,000h,000h	; b52e

; ----------------------------------------------------------------------
; DATOS textos_de_las_claves: LOLI, PLANINGA, BLACK y CROWN
;   0xb532..0xb569  (55 bytes)
DATA_textos_de_las_claves:
	defb 001h,003h,040h,049h,04eh,054h,052h,04fh,044h,055h,043h,045h,03eh,043h,04ch,041h	; b532  ..@INTRODUCE>CLA
	defb 056h,045h,03eh,044h,045h,03eh,041h,043h,043h,045h,053h,04fh,000h,004h,04ch,04fh	; b542  VE>DE>ACCESO..LO
	defb 04ch,049h,008h,050h,04ch,041h,04eh,049h,04eh,047h,041h,005h,042h,04ch,041h,043h	; b552  LI.PLANINGA.BLAC
	defb 04bh,005h,043h,052h,04fh,057h,04eh	; b562

; ======================================================================
; CODIGO 0xb569..0xb5b7  (78 bytes)
; ======================================================================


borra_las_letras:		; Borra las letras
	ld de,00000h		;b569
	ld b,018h		;b56c   ; 24 vueltas
borra_las_letras_1:
	push bc			;b56e   ; guarda BC mientras llama a casilla_a_vram y una_letra
	push de			;b56f   ; guarda DE mientras llama a casilla_a_vram y una_letra
	ld b,020h		;b570   ; 32 vueltas
borra_las_letras_2:
	push bc			;b572   ; guarda BC mientras llama a casilla_a_vram y una_letra
	push de			;b573   ; guarda DE mientras llama a casilla_a_vram y una_letra
	call casilla_a_vram		;b574   ; de D y E a DE
	ld a,03eh		;b577
	call una_letra		;b579   ; una letra
	pop de			;b57c   ; DE otra vez, como en 0xB573
	inc e			;b57d
	pop bc			;b57e   ; BC otra vez, como en 0xB572
	djnz borra_las_letras_2		;b57f   ; repite desde 0xB572, 32 vueltas: de D y E a DE
	pop de			;b581   ; DE otra vez, como en 0xB56F
	ld a,d			;b582
	add a,008h		;b583   ; A + 8
	ld d,a			;b585
	pop bc			;b586   ; BC otra vez: 24 vueltas
	djnz borra_las_letras_1		;b587   ; repite desde 0xB56E, 24 vueltas: 32 vueltas
apaga_lo_elegido:		; Apaga lo elegido
	ld de,00000h		;b589
	ld b,018h		;b58c   ; 24 vueltas
	di			;b58e   ; sin interrupciones mientras: 32 vueltas
apaga_lo_elegido_1:
	push bc			;b58f   ; guarda BC mientras llama a color_de_una_casilla y apunta_para_escribir
	push de			;b590   ; guarda DE mientras llama a color_de_una_casilla y apunta_para_escribir
	ld b,020h		;b591   ; 32 vueltas
apaga_lo_elegido_2:
	push bc			;b593   ; guarda BC mientras llama a color_de_una_casilla y apunta_para_escribir
	push de			;b594   ; guarda DE mientras llama a color_de_una_casilla y apunta_para_escribir
	call color_de_una_casilla		;b595   ; color de una casilla
	ex de,hl			;b598   ; HL pasa a DE: color de una casilla
	call apunta_para_escribir		;b599   ; HL, la direccion de la VRAM
	ex de,hl			;b59c   ; HL pasa a DE: HL, la direccion de la VRAM
	ld b,008h		;b59d   ; 8 vueltas
	ld a,0a0h		;b59f
apaga_lo_elegido_3:
	out (098h),a		;b5a1   ; a la VRAM
	nop			;b5a3
	nop			;b5a4
	nop			;b5a5
	djnz apaga_lo_elegido_3		;b5a6   ; repite desde 0xB5A1, 8 vueltas: a la VRAM
	pop de			;b5a8   ; DE otra vez, como en 0xB594
	pop bc			;b5a9   ; BC otra vez, como en 0xB593
	inc e			;b5aa
	djnz apaga_lo_elegido_2		;b5ab   ; repite desde 0xB593, 32 vueltas: color de una casilla
	pop de			;b5ad   ; DE otra vez, como en 0xB590
	ld a,d			;b5ae
	add a,008h		;b5af   ; A + 8
	ld d,a			;b5b1
	pop bc			;b5b2   ; BC otra vez, como en 0xB58F
	djnz apaga_lo_elegido_1		;b5b3   ; repite desde 0xB58F, 24 vueltas: 32 vueltas
	ei			;b5b5   ; vuelven las interrupciones
	ret			;b5b6   ; fin de apaga_lo_elegido

; ----------------------------------------------------------------------
; DATOS textos_secretos: HOLA, CUANTO TIEMPO; y las claves
;   0xb5b7..0xb700  (329 bytes)
DATA_textos_secretos:
	defb 002h,00dh,040h,048h,04fh,04ch,041h,000h,009h,058h,043h,055h,041h,04eh,054h,04fh	; b5b7  ..@HOLA..XCUANTO
	defb 03eh,054h,049h,045h,04dh,050h,04fh,000h,00ah,004h,010h,056h,049h,044h,041h,053h	; b5c7  >TIEMPO....VIDAS
	defb 03eh,049h,04eh,046h,049h,04eh,049h,054h,041h,053h,03ah,000h,00ah,020h,042h,041h	; b5d7  >INFINITAS:.. BA
	defb 048h,049h,041h,000h,004h,030h,043h,04ch,041h,056h,045h,03eh,041h,043h,043h,045h	; b5e7  HIA..0CLAVE>ACCE
	defb 053h,04fh,03eh,046h,041h,053h,045h,03eh,032h,03ah,000h,00ah,040h,04ch,04fh,04ch	; b5f7  SO>FASE>2:..@LOL
	defb 049h,000h,004h,050h,043h,04ch,041h,056h,045h,03eh,041h,043h,043h,045h,053h,04fh	; b607  I..PCLAVE>ACCESO
	defb 03eh,046h,041h,053h,045h,03eh,033h,03ah,000h,00ah,060h,050h,04ch,041h,04eh,049h	; b617  >FASE>3:..`PLANI
	defb 04eh,047h,041h,000h,004h,070h,043h,04ch,041h,056h,045h,03eh,041h,043h,043h,045h	; b627  NGA..pCLAVE>ACCE
	defb 053h,04fh,03eh,046h,041h,053h,045h,03eh,034h,03ah,000h,00ah,080h,042h,04ch,041h	; b637  SO>FASE>4:...BLA
	defb 043h,04bh,000h,004h,090h,043h,04ch,041h,056h,045h,03eh,041h,043h,043h,045h,053h	; b647  CK...CLAVE>ACCES
	defb 04fh,03eh,046h,041h,053h,045h,03eh,035h,03ah,000h,00ah,0a0h,043h,052h,04fh,057h	; b657  O>FASE>5:...CROW
	defb 04eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b667  N...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b677  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b687  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b697  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; b6b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6f7  .........

; ======================================================================
; CODIGO 0xb700..0xb744  (68 bytes)
; ======================================================================


arranca_la_musica:		; Si no suena ya
	ld hl,0b744h		;b700   ; si la musica ya suena
	ld a,(hl)			;b703   ; lee si la musica ya suena
	or a			;b704   ; si la musica ya suena: es cero?
	ret nz			;b705   ; sale de arranca_la_musica si no es cero
	inc a			;b706   ; si la musica ya suena + 1
	ld (hl),a			;b707   ; lo guarda en si la musica ya suena
	di			;b708   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	ld a,000h		;b709
	ld de,0bf8eh		;b70b
	call prepara_la_voz		;b70e   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;b711
	ld de,0bfc1h		;b712
	call prepara_la_voz		;b715   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;b718
	ld de,0c002h		;b719
	call prepara_la_voz		;b71c   ; borra la ficha de la voz A y le apunta la partitura DE
	ld hl,0b750h		;b71f   ; la rutina: interrupcion de la musica
	call pon_la_interrupcion		;b722   ; HL, en 0x0038
	halt			;b725
	ret			;b726   ; fin de arranca_la_musica
calla_la_musica:		; Calla la musica
	ld hl,0b744h		;b727   ; si la musica ya suena
	ld a,(hl)			;b72a   ; lee si la musica ya suena
	or a			;b72b   ; si la musica ya suena: es cero?
	ret z			;b72c   ; sale de calla_la_musica si es cero
	xor a			;b72d   ; A a cero, y sin acarreo
	ld (hl),a			;b72e   ; lo guarda en si la musica ya suena
calla_las_tres_voces:		; Calla las tres voces
	di			;b72f   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	ld a,000h		;b730
	ld de,00000h		;b732
	call prepara_la_voz		;b735   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;b738
	call prepara_la_voz		;b739   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;b73c
	call prepara_la_voz		;b73d   ; borra la ficha de la voz A y le apunta la partitura DE
	call toca_la_musica		;b740   ; las tres voces, la envolvente del ruido y al PSG
	ret			;b743   ; fin de calla_las_tres_voces

; ----------------------------------------------------------------------
; DATOS si_ya_suena: Si ya suena
;   0xb744..0xb750  (12 bytes)
DATA_si_ya_suena:
	defb 000h,08eh,00ch,08ch,000h,08eh,000h,08ch,002h,08ch,003h,082h	; b744  ............

; ======================================================================
; CODIGO 0xb750..0xbbb4  (1124 bytes)
; ======================================================================


interrupcion_de_la_musica:		; Interrupcion de la musica
	di			;b750   ; sin interrupciones mientras: al VDP
	push af			;b751   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;b752   ; al VDP
	and a			;b754   ; es cero? (al VDP)
	jp p,interrupcion_de_la_musica_1		;b755   ; no es la interrupcion del VDP: no hay nada que contar
	push bc			;b758   ; guarda BC mientras llama a toca_la_musica
	push de			;b759   ; guarda DE mientras llama a toca_la_musica
	push hl			;b75a   ; guarda HL mientras llama a toca_la_musica
	push ix		;b75b   ; guarda IX mientras llama a toca_la_musica
	push iy		;b75d   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;b75f   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;b762   ; IY otra vez, como en 0xB75D
	pop ix		;b764   ; IX otra vez: al VDP
	pop hl			;b766   ; HL otra vez: al VDP
	pop de			;b767   ; DE otra vez: al VDP
	pop bc			;b768   ; BC otra vez: al VDP
	in a,(099h)		;b769   ; al VDP
	ld a,0e2h		;b76b
	out (099h),a		;b76d   ; al VDP
	ld a,081h		;b76f
	out (099h),a		;b771   ; al VDP
interrupcion_de_la_musica_1:
	pop af			;b773   ; A y banderas otra vez, como en 0xB751
	ei			;b774   ; vuelven las interrupciones
	ret			;b775   ; fin de interrupcion_de_la_musica
toca_en_una_voz_libre:		; La que se pida, o la primera que este callada
	push af			;b776   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;b777   ; guarda DE mientras llama a multiplica
	and 07fh		;b778   ; A: solo los bits de 0x7F
	ld de,0002eh		;b77a
	call multiplica		;b77d   ; HL = A por DE
	ld de,0bc9fh		;b780   ; las fichas de las voces
	add hl,de			;b783   ; HL + las fichas de las voces
	push hl			;b784   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;b785   ; lee el byte que toca
	inc hl			;b786   ; HL al byte siguiente, que es el que toca
	or (hl)			;b787   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_2		;b788   ; si: adelante, a 0xB79C
	ld d,003h		;b78a
	ld hl,0bc9fh		;b78c   ; las fichas de las voces
	ld bc,0002eh		;b78f   ; 46: para sumarlo
toca_en_una_voz_libre_1:
	inc hl			;b792   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;b793   ; lee las fichas de las voces
	dec hl			;b794   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;b795   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_3		;b796   ; si: adelante, a 0xB79F
	add hl,bc			;b798   ; las fichas de las voces + 46: para sumarlo
	dec d			;b799
	jr nz,toca_en_una_voz_libre_1		;b79a   ; no: atras, a 0xB792
toca_en_una_voz_libre_2:
	pop hl			;b79c   ; HL otra vez, como en 0xB784
	jr prepara_la_voz_1		;b79d   ; adelante, a 0xB7AE: 46 vueltas
toca_en_una_voz_libre_3:
	pop de			;b79f   ; DE otra vez, como en 0xB777
	jr prepara_la_voz_1		;b7a0   ; adelante, a 0xB7AE: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;b7a2   ; guarda A y banderas mientras llama a multiplica
	push de			;b7a3   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;b7a4
	call multiplica		;b7a7   ; HL = A por DE
	ld de,0bc9fh		;b7aa   ; las fichas de las voces
	add hl,de			;b7ad   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;b7ae   ; guarda HL: el bucle lo gasta
	xor a			;b7af   ; A a cero, y sin acarreo
	ld b,02eh		;b7b0   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;b7b2   ; lo guarda donde apunta HL
	inc hl			;b7b3   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;b7b4   ; repite desde 0xB7B2, 46 vueltas
	pop hl			;b7b6   ; HL otra vez, como en 0xB7AE
	pop de			;b7b7   ; DE otra vez, como en 0xB7A3
	ld (hl),e			;b7b8
	inc hl			;b7b9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;b7ba
	inc hl			;b7bb   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;b7bc
	inc hl			;b7bd   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;b7be
	pop af			;b7bf   ; A y banderas otra vez, como en 0xB7A2
	ret			;b7c0   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;b7c1   ; guarda A y banderas mientras llama a mezcla_del_canal y palabra_de_una_tabla
	ld b,003h		;b7c2
	xor a			;b7c4   ; A a cero, y sin acarreo
	ld ix,0bc9fh		;b7c5   ; las fichas de las voces
	ld de,0bc94h		;b7c9   ; la copia de los registros del PSG
	ld hl,0bc9ch		;b7cc   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;b7cf   ; guarda A y banderas mientras llama a mezcla_del_canal y palabra_de_una_tabla
	push hl			;b7d0   ; guarda HL mientras llama a mezcla_del_canal y palabra_de_una_tabla
	push de			;b7d1   ; guarda DE mientras llama a mezcla_del_canal y palabra_de_una_tabla
	push bc			;b7d2   ; guarda BC mientras llama a mezcla_del_canal y palabra_de_una_tabla
	ld (0bc92h),a		;b7d3   ; guarda que voz es
	ld a,(ix+004h)		;b7d6   ; lo que queda de la nota
	or (ix+005h)		;b7d9   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;b7dc   ; no: un cuadro menos de esta nota
	xor a			;b7df   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;b7e0   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;b7e3   ; por donde va la partitura
	ld b,(ix+003h)		;b7e6   ; por donde va, byte alto
	ld a,b			;b7e9   ; BC es cero? (por donde va, byte alto)
	or c			;b7ea   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;b7eb   ; si: volumen y periodo de esta voz, a la copia de los registros
una_voz_1:
	ld a,(bc)			;b7ee
	cp 080h		;b7ef   ; por donde va, byte alto: 0x80?
	jp c,es_una_nota		;b7f1   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;b7f4   ; por donde va, byte alto - 0x80
	ld hl,0bc74h		;b7f6   ; la rutina de cada orden, de 0x80 a 0x8E
	call palabra_de_una_tabla		;b7f9   ; HL, y A el numero
	jp (hl)			;b7fc   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;b7fd   ; guarda A y banderas mientras llama a transporte_de_esta_voz
	call transporte_de_esta_voz		;b7fe   ; transporte de esta voz
	pop af			;b801   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;b802
	ld hl,0bbb4h		;b803   ; el periodo del PSG para cada nota, 96
	call palabra_de_una_tabla		;b806   ; HL, y A el numero
	ld (ix+00ah),l		;b809   ; guarda el periodo
	ld (ix+00bh),h		;b80c   ; guarda el periodo, byte alto
	inc bc			;b80f   ; BC, uno mas
es_una_nota_1:
	ld a,(ix+008h)		;b810   ; si hay tono o ruido
	call mezcla_del_canal		;b813   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;b816   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;b819   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;b81d   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;b820   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;b824   ; lo que suma al periodo, byte alto, a cero
es_una_nota_2:
	ld (ix+002h),c		;b828   ; guarda por donde va la partitura
	ld (ix+003h),b		;b82b   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;b82e   ; la duracion de las notas
	ld h,(ix+007h)		;b831   ; la duracion, byte alto
	ld (ix+004h),l		;b834   ; guarda lo que queda de la nota
	ld (ix+005h),h		;b837   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;b83a   ; lo que queda de la nota
	ld h,(ix+005h)		;b83d   ; lo que queda, byte alto
	dec hl			;b840   ; HL, al byte de antes
	ld (ix+004h),l		;b841   ; guarda lo que queda de la nota
	ld (ix+005h),h		;b844   ; guarda lo que queda, byte alto
	push ix		;b847   ; IX pasa a IY
	pop iy		;b849   ; y ya esta en IY
	ld d,002h		;b84b
	ld c,000h		;b84d
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;b84f   ; espera del volumen
	or a			;b852   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;b853   ; si: adelante, a 0xB85C: escalones de volumen que quedan
	dec a			;b855   ; espera del volumen - 1
	ld (iy+00ch),a		;b856   ; guarda espera del volumen
	inc c			;b859
	jr paso_de_volumen_3		;b85a   ; adelante, a 0xB87D: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;b85c   ; escalones de volumen que quedan
	or a			;b85f   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;b860   ; si: adelante, a 0xB878
	dec a			;b862   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;b863   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;b866   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;b869   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;b86c   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;b86f   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;b872   ; guarda espera del volumen
	inc c			;b875
	jr paso_de_volumen_3		;b876   ; adelante, a 0xB87D: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;b878   ; IY al byte siguiente
	dec d			;b87a
	jr nz,paso_de_volumen		;b87b   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;b87d
	or a			;b87e   ; A es cero?
	jr nz,paso_de_volumen_4		;b87f   ; no: adelante, a 0xB888: espera del tono
	bit 0,(ix+02dh)		;b881   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;b885   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;b888   ; IX pasa a IY
	pop iy		;b88a   ; y ya esta en IY
	ld d,003h		;b88c
	ld c,000h		;b88e
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;b890   ; espera del tono
	or a			;b893   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;b894   ; si: adelante, a 0xB89D: escalones de tono que quedan
	dec a			;b896   ; espera del tono - 1
	ld (iy+010h),a		;b897   ; guarda espera del tono
	inc c			;b89a
	jr paso_de_tono_5		;b89b   ; adelante, a 0xB8E8: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;b89d   ; escalones de tono que quedan
	or a			;b8a0   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;b8a1   ; si: adelante, a 0xB8E3
	dec a			;b8a3   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;b8a4   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;b8a7   ; lo que suma cada escalon de tono
	or a			;b8aa   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;b8ab   ; el escalon de tono es positivo: no hay que extender el signo
	ld a,(iy+01dh)		;b8ae   ; lo que suma cada escalon de tono
	cpl			;b8b1
	inc a			;b8b2   ; lo que suma cada escalon de tono + 1
	ld e,a			;b8b3   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;b8b4   ; lo que suma la envolvente al periodo
	sub e			;b8b7   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;b8b8   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;b8bb   ; lo que suma al periodo, byte alto
	sbc a,000h		;b8be   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;b8c0   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;b8c2   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;b8c5   ; adelante, a 0xB8DA: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;b8c7   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;b8ca   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;b8cd   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;b8d0   ; lo que suma al periodo, byte alto
	adc a,000h		;b8d3   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;b8d5   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;b8d7   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;b8da   ; cuadros por escalon de tono
	ld (iy+010h),a		;b8dd   ; guarda espera del tono
	inc c			;b8e0
	jr paso_de_tono_5		;b8e1   ; adelante, a 0xB8E8: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;b8e3   ; IY al byte siguiente
	dec d			;b8e5
	jr nz,paso_de_tono		;b8e6   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;b8e8
	or a			;b8e9   ; A es cero?
	jr nz,saca_la_voz		;b8ea   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;b8ec   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;b8f0   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;b8f3   ; BC otra vez: el volumen
	pop de			;b8f4   ; DE otra vez: el volumen
	pop hl			;b8f5   ; HL otra vez: el volumen
	ld a,(ix+009h)		;b8f6   ; el volumen
	add a,(ix+02ah)		;b8f9   ; lo que suma la envolvente al volumen
	and 00fh		;b8fc   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;b8fe   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;b8ff   ; el periodo
	add a,(ix+02bh)		;b902   ; lo que suma la envolvente al periodo
	ld (de),a			;b905   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;b906   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;b907   ; el periodo, byte alto
	adc a,(ix+02ch)		;b90a   ; lo que suma al periodo, byte alto
	ld (de),a			;b90d   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;b90e   ; DE al byte siguiente, para la proxima
	push de			;b90f   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;b910   ; 46: para sumarlo
	add ix,de		;b913   ; IX, 46 mas: a lo que sigue
	pop de			;b915   ; DE otra vez, como en 0xB90F
	pop af			;b916   ; A y banderas otra vez, como en 0xB7CF
	inc a			;b917
	inc hl			;b918   ; HL al byte siguiente, para la proxima
	dec b			;b919
	jp nz,una_voz		;b91a   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0bd29h		;b91d   ; las cuentas del ruido
	ld d,002h		;b921
	ld c,000h		;b923
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;b925   ; espera del ruido
	or a			;b928   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;b929   ; si: adelante, a 0xB932: escalones del ruido que quedan
	dec a			;b92b   ; espera del ruido - 1
	ld (iy+000h),a		;b92c   ; guarda espera del ruido
	inc c			;b92f
	jr envolvente_del_ruido_3		;b930   ; adelante, a 0xB953: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;b932   ; escalones del ruido que quedan
	or a			;b935   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;b936   ; si: adelante, a 0xB94E
	dec a			;b938   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;b939   ; guarda escalones del ruido que quedan
	ld a,(0bd35h)		;b93c   ; lo que suma su envolvente
	add a,(iy+006h)		;b93f   ; lo que suma cada escalon de ruido
	ld (0bd35h),a		;b942   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;b945   ; cuadros por escalon de ruido
	ld (iy+000h),a		;b948   ; guarda espera del ruido
	inc c			;b94b
	jr envolvente_del_ruido_3		;b94c   ; adelante, a 0xB953: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;b94e   ; IY al byte siguiente
	dec d			;b950
	jr nz,envolvente_del_ruido		;b951   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;b953
	or a			;b954   ; A es cero?
	jr nz,envolvente_del_ruido_4		;b955   ; no: adelante, a 0xB95F: el ruido de base
	ld a,(0bd33h)		;b957   ; que envolventes se repiten
	bit 2,a		;b95a   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;b95c   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0bd34h)		;b95f   ; el ruido de base
	ld e,a			;b962   ; el ruido de base, a E
	ld a,(0bd35h)		;b963   ; lo que suma su envolvente
	add a,e			;b966   ; lo que suma su envolvente + el ruido de base
	ld (0bc9ah),a		;b967   ; guarda el periodo del ruido
	call manda_al_psg		;b96a   ; los once primeros registros, de la copia al PSG
	pop af			;b96d   ; A y banderas otra vez, como en 0xB7C1
	ret			;b96e   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;b96f   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;b971
arranca_el_volumen_1:
	ld a,(ix+020h)		;b973   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;b976   ; guarda espera del volumen
	ld a,(ix+016h)		;b979   ; cuantos escalones de volumen
	ld (ix+00eh),a		;b97c   ; guarda escalones de volumen que quedan
	inc ix		;b97f   ; IX al byte siguiente
	dec d			;b981
	jr nz,arranca_el_volumen_1		;b982   ; no: atras, a 0xB973: cuadros por escalon de volumen
	pop ix		;b984   ; IX otra vez, como en 0xB96F
	ret			;b986   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;b987
	push ix		;b989   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;b98b   ; cuadros por escalon de tono
	ld (ix+010h),a		;b98e   ; guarda espera del tono
	ld a,(ix+018h)		;b991   ; cuantos escalones de tono
	ld (ix+013h),a		;b994   ; guarda escalones de tono que quedan
	inc ix		;b997   ; IX al byte siguiente
	dec d			;b999
	jr nz,arranca_el_tono_1		;b99a   ; no: atras, a 0xB98B: cuadros por escalon de tono
	pop ix		;b99c   ; IX otra vez, como en 0xB989
	ret			;b99e   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;b99f
	push iy		;b9a1   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0bd29h		;b9a3   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;b9a7   ; cuadros por escalon de ruido
	ld (iy+000h),a		;b9aa   ; guarda espera del ruido
	ld a,(iy+004h)		;b9ad   ; cuantos escalones de ruido
	ld (iy+002h),a		;b9b0   ; guarda escalones del ruido que quedan
	inc iy		;b9b3   ; IY al byte siguiente
	dec d			;b9b5
	jr nz,arranca_el_ruido_1		;b9b6   ; no: atras, a 0xB9A7: cuadros por escalon de ruido
	pop iy		;b9b8   ; IY otra vez, como en 0xB9A1
	ret			;b9ba   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;b9bb   ; BC, uno mas
	ld a,(bc)			;b9bc
	ld (ix+009h),a		;b9bd   ; guarda el volumen
	inc bc			;b9c0   ; BC, uno mas
	jp una_voz_1		;b9c1   ; atras, a 0xB7EE: la rutina de cada orden,
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;b9c4   ; BC, uno mas
	ld a,(bc)			;b9c5
	ld de,(0bc93h)		;b9c6   ; el tempo
	ld d,000h		;b9ca
	call multiplica		;b9cc   ; HL = A por DE
	ld (ix+006h),l		;b9cf   ; guarda la duracion de las notas
	ld (ix+007h),h		;b9d2   ; guarda la duracion, byte alto
	inc bc			;b9d5   ; BC, uno mas
	jp una_voz_1		;b9d6   ; atras, a 0xB7EE: la rutina de cada orden,
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;b9d9   ; BC, uno mas
	ld a,(bc)			;b9da
	and 009h		;b9db   ; A: solo los bits de 9
	ld (ix+008h),a		;b9dd   ; guarda si hay tono o ruido
	inc bc			;b9e0   ; BC, uno mas
	jp una_voz_1		;b9e1   ; atras, a 0xB7EE: la rutina de cada orden,
orden_fin:		; Calla la voz
	push ix		;b9e4   ; IX pasa a HL
	pop hl			;b9e6   ; y ya esta en HL
	xor a			;b9e7   ; A a cero, y sin acarreo
	ld b,02eh		;b9e8   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;b9ea   ; lo guarda donde apunta HL
	inc hl			;b9eb   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;b9ec   ; repite desde 0xB9EA, 46 vueltas: que voz es
	ld a,(0bc92h)		;b9ee   ; que voz es
	ld hl,0bd36h		;b9f1   ; que voz lleva el ruido
	xor (hl)			;b9f4   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;b9f5   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0bd29h		;b9f8   ; las cuentas del ruido
	ld de,0bd2ah		;b9fb
	ld bc,0000ah		;b9fe   ; 10 bytes
	ld (hl),a			;ba01   ; lo guarda en las cuentas del ruido
	ldir		;ba02   ; copia las cuentas del ruido
	inc de			;ba04   ; DE al byte siguiente, que es el que toca
	ld (de),a			;ba05   ; lo guarda donde apunta DE
	jp saca_la_voz		;ba06   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;ba09   ; BC, uno mas
	ld a,(bc)			;ba0a
	push bc			;ba0b   ; guarda BC mientras llama a multiplica
	ld de,00010h		;ba0c
	call multiplica		;ba0f   ; HL = A por DE
	ld bc,00bb8h		;ba12
	push hl			;ba15   ; HL pasa a DE
	pop de			;ba16   ; y ya esta en DE
	call multiplica_3		;ba17   ; adelante, a 0xBB78: 16 vueltas
	ld a,c			;ba1a
	ld (0bc93h),a		;ba1b   ; guarda el tempo
	pop bc			;ba1e   ; BC otra vez, como en 0xBA0B
	inc bc			;ba1f   ; BC, uno mas
	jp una_voz_1		;ba20   ; atras, a 0xB7EE: la rutina de cada orden,
orden_ruido:		; Fija el periodo del ruido
	inc bc			;ba23   ; BC, uno mas
	ld a,(bc)			;ba24
	push af			;ba25   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;ba26   ; A: solo los bits de 0x1F
	ld (0bd34h),a		;ba28   ; guarda el ruido de base
	call arranca_el_ruido		;ba2b   ; carga las dos partes de la envolvente del ruido
	pop af			;ba2e   ; A y banderas otra vez: por encima de 0x7F es otra orden
	inc bc			;ba2f   ; BC, uno mas
	or a			;ba30   ; sin acarreo
	jp m,una_voz_1		;ba31   ; por encima de 0x7F es otra orden, y no una nota
	jp es_una_nota_1		;ba34   ; atras, a 0xB810: si hay tono o ruido
orden_silencio:		; Espera sin tocar
	inc bc			;ba37   ; BC, uno mas
	jp es_una_nota_2		;ba38   ; atras, a 0xB828: por donde va la partitura
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;ba3b   ; el principio de la partitura
	ld b,(ix+001h)		;ba3e   ; el principio, byte alto
	ld (ix+002h),c		;ba41   ; guarda por donde va la partitura
	ld (ix+003h),b		;ba44   ; guarda por donde va, byte alto
	jp una_voz_1		;ba47   ; atras, a 0xB7EE: la rutina de cada orden,
orden_ligadura:		; Suma varias duraciones
	inc bc			;ba4a   ; BC, uno mas
	ld a,(bc)			;ba4b
	inc bc			;ba4c   ; BC, uno mas
	ld de,00000h		;ba4d
orden_ligadura_1:
	push af			;ba50   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;ba51
	push de			;ba52   ; guarda DE mientras llama a multiplica
	ld de,(0bc93h)		;ba53   ; el tempo
	ld d,000h		;ba57
	call multiplica		;ba59   ; HL = A por DE
	pop de			;ba5c   ; DE otra vez, como en 0xBA52
	add hl,de			;ba5d   ; HL + DE
	ex de,hl			;ba5e   ; HL pasa a DE, y al reves
	inc bc			;ba5f   ; BC, uno mas
	pop af			;ba60   ; A y banderas otra vez: la duracion de las notas
	dec a			;ba61
	jr nz,orden_ligadura_1		;ba62   ; no: atras, a 0xBA50: el tempo
	ld (ix+006h),l		;ba64   ; guarda la duracion de las notas
	ld (ix+007h),h		;ba67   ; guarda la duracion, byte alto
	jp una_voz_1		;ba6a   ; atras, a 0xB7EE: la rutina de cada orden,
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;ba6d   ; BC, uno mas
	ld a,(bc)			;ba6e
	ld e,a			;ba6f
	or (ix+02dh)		;ba70   ; que envolventes dan vueltas
	ld (ix+02dh),a		;ba73   ; guarda que envolventes dan vueltas
	ld a,(0bd33h)		;ba76   ; que envolventes se repiten
	or e			;ba79   ; que envolventes se repiten, junto con E
	ld (0bd33h),a		;ba7a   ; guarda que envolventes se repiten
	inc bc			;ba7d   ; BC, uno mas
	jp una_voz_1		;ba7e   ; atras, a 0xB7EE: la rutina de cada orden,
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;ba81   ; BC, uno mas
	res 0,(ix+02dh)		;ba82   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;ba86   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;ba8a
	ld de,0000fh		;ba8b
	call multiplica		;ba8e   ; HL = A por DE
	ld de,0bd40h		;ba91   ; 17088 menos, al sumarlo
	add hl,de			;ba94   ; HL + 17088 menos, al sumarlo
	push ix		;ba95   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;ba97
orden_instrumento_1:
	ld a,(hl)			;ba99   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;ba9a   ; guarda cuantos escalones de volumen
	inc hl			;ba9d   ; HL al byte siguiente, para la proxima
	inc ix		;ba9e   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;baa0
	jp nz,orden_instrumento_1		;baa1   ; no: atras, a 0xBA99: cuantos escalones de volumen
	pop ix		;baa4   ; IX otra vez: espera del volumen, a cero
	inc bc			;baa6   ; BC, uno mas
	ld (ix+00ch),000h		;baa7   ; espera del volumen, a cero
	ld (ix+00dh),000h		;baab   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;baaf   ; espera del tono, a cero
	ld (ix+011h),000h		;bab3   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;bab7   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;babb   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;babf   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;bac3   ; lo que suma al periodo, byte alto, a cero
	jp una_voz_1		;bac7   ; atras, a 0xB7EE: la rutina de cada orden,
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;baca   ; BC, uno mas
	ld a,(0bd33h)		;bacb   ; que envolventes se repiten
	res 2,a		;bace   ; quita el bit 2 de que envolventes se repiten
	ld (0bd33h),a		;bad0   ; guarda que envolventes se repiten
	ld a,(bc)			;bad3
	ld de,00006h		;bad4
	call multiplica		;bad7   ; HL = A por DE
	ld de,0bda9h		;bada   ; 16983 menos, al sumarlo
	add hl,de			;badd   ; HL + 16983 menos, al sumarlo
	ld iy,0bd29h		;bade   ; las cuentas del ruido
	ld (iy+000h),000h		;bae2   ; espera del ruido, a cero
	ld (iy+001h),000h		;bae6   ; espera del ruido, parte 2, a cero
	ld d,006h		;baea
orden_instrumento_de_ruido_1:
	ld a,(hl)			;baec   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;baed   ; guarda cuantos escalones de ruido
	inc hl			;baf0   ; HL al byte siguiente, para la proxima
	inc iy		;baf1   ; IY al byte siguiente
	dec d			;baf3
	jr nz,orden_instrumento_de_ruido_1		;baf4   ; no: atras, a 0xBAEC: cuantos escalones de ruido
	xor a			;baf6   ; A a cero, para lo que suma su envolvente
	ld (0bd35h),a		;baf7   ; guarda lo que suma su envolvente
	inc bc			;bafa   ; BC, uno mas
	ld a,(0bc92h)		;bafb   ; que voz es
	ld (0bd36h),a		;bafe   ; guarda que voz lleva el ruido
	jp una_voz_1		;bb01   ; atras, a 0xB7EE: la rutina de cada orden,
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;bb04   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;bb05
	ld e,a			;bb06
	ld d,009h		;bb07
	ld a,(0bc92h)		;bb09   ; que voz es
mezcla_del_canal_1:
	dec a			;bb0c   ; que voz es - 1
	jp m,mezcla_del_canal_2		;bb0d   ; para la voz A no hay que correr los bits
	scf			;bb10   ; acarreo: mezcla_del_canal dice que no
	rl e		;bb11   ; E: a la izquierda, con el acarreo
	sla d		;bb13   ; D: x 2
	jr mezcla_del_canal_1		;bb15   ; atras, a 0xBB0C: para la voz A no hay que correr los bits
mezcla_del_canal_2:
	ld a,(0bc9bh)		;bb17   ; la mezcla de los canales
	or d			;bb1a   ; la mezcla de los canales, junto con D
	and e			;bb1b   ; la mezcla de los canales, solo lo comun con E
	ld (0bc9bh),a		;bb1c   ; guarda la mezcla de los canales
	pop de			;bb1f   ; DE otra vez, como en 0xBB04
	ret			;bb20   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0bc92h)		;bb21   ; que voz es
	inc bc			;bb24   ; BC, uno mas
	add a,a			;bb25   ; x 2: que voz es
	ld l,a			;bb26   ; que voz es + que voz es, a L
	ld h,000h		;bb27
	ld a,(bc)			;bb29
	inc bc			;bb2a   ; BC, uno mas
	ld de,0bd37h		;bb2b   ; 17097 menos, al sumarlo
	add hl,de			;bb2e   ; HL + 17097 menos, al sumarlo
	ld (hl),c			;bb2f   ; guarda C en 17097 menos, al sumarlo
	inc hl			;bb30   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;bb31   ; guarda B en 17097 menos, al sumarlo
	ld hl,0bdb5h		;bb32
	call palabra_de_una_tabla		;bb35   ; HL, y A el numero
	ld b,h			;bb38
	ld c,l			;bb39
	jp una_voz_1		;bb3a   ; atras, a 0xB7EE: la rutina de cada orden,
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0bc92h)		;bb3d   ; que voz es
	add a,a			;bb40   ; x 2: que voz es
	ld l,a			;bb41   ; que voz es + que voz es, a L
	ld h,000h		;bb42
	ld de,0bd37h		;bb44   ; 17097 menos, al sumarlo
	add hl,de			;bb47   ; HL + 17097 menos, al sumarlo
	ld c,(hl)			;bb48   ; C, byte bajo de la direccion leida
	inc hl			;bb49   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;bb4a   ; B, byte alto de la direccion leida
	jp una_voz_1		;bb4b   ; atras, a 0xB7EE: la rutina de cada orden,
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;bb4e   ; BC, uno mas
	call transporte_de_esta_voz		;bb4f   ; transporte de esta voz
	ld a,(bc)			;bb52
	inc bc			;bb53   ; BC, uno mas
	ld (hl),a			;bb54   ; lo guarda donde apunta HL: transporte de esta voz
	jp una_voz_1		;bb55   ; atras, a 0xB7EE: la rutina de cada orden,
transporte_de_esta_voz:		; Transporte de esta voz
	ld a,(0bc92h)		;bb58   ; que voz es
	ld l,a			;bb5b   ; que voz es, a L
	ld h,000h		;bb5c
	ld de,0bd3dh		;bb5e   ; el transporte de cada voz
	add hl,de			;bb61   ; HL + el transporte de cada voz
	ret			;bb62   ; fin de transporte_de_esta_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;bb63
	and a			;bb66   ; mira si A es cero
	ret z			;bb67   ; sale de multiplica si es cero
	push bc			;bb68   ; guarda BC: el bucle lo gasta
	ld b,008h		;bb69   ; 8 vueltas
multiplica_1:
	srl a		;bb6b   ; A: entre 2
	jr nc,multiplica_2		;bb6d   ; no: adelante, a 0xBB70
	add hl,de			;bb6f   ; HL + DE
multiplica_2:
	sla e		;bb70   ; E: x 2
	rl d		;bb72   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;bb74   ; repite desde 0xBB6B, 8 vueltas
	pop bc			;bb76   ; BC otra vez, como en 0xBB68
	ret			;bb77   ; fin de multiplica
multiplica_3:
	push af			;bb78   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;bb79
	ld a,b			;bb7c
	ld b,010h		;bb7d   ; 16 vueltas
multiplica_4:
	rl c		;bb7f   ; C: a la izquierda, con el acarreo
	rla			;bb81   ; A: a la izquierda, con el acarreo
	adc hl,hl		;bb82   ; HL + HL
	sbc hl,de		;bb84   ; HL - DE
	jr nc,multiplica_5		;bb86   ; no: adelante, a 0xBB89
	add hl,de			;bb88   ; HL + DE
multiplica_5:
	ccf			;bb89   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz multiplica_4		;bb8a   ; repite desde 0xBB7F, 16 vueltas
	rl c		;bb8c   ; C: a la izquierda, con el acarreo
	rla			;bb8e   ; A: a la izquierda, con el acarreo
	ld b,a			;bb8f
	pop af			;bb90   ; A y banderas otra vez, como en 0xBB78
	ret			;bb91   ; fin de multiplica
palabra_de_una_tabla:		; HL, y A el numero
	push af			;bb92   ; guarda A y banderas: hace falta para otra cosa (dos bytes por direccion)
	add a,a			;bb93   ; dos bytes por direccion
	add a,l			;bb94
	ld l,a			;bb95
	jr nc,palabra_de_una_tabla_1		;bb96   ; no: adelante, a 0xBB99
	inc h			;bb98
palabra_de_una_tabla_1:
	ld a,(hl)			;bb99   ; lee el byte que toca
	inc hl			;bb9a   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;bb9b
	ld l,a			;bb9c
	pop af			;bb9d   ; A y banderas otra vez, como en 0xBB92
	ret			;bb9e   ; fin de palabra_de_una_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0bc94h		;bb9f   ; la copia de los registros del PSG
	ld a,000h		;bba2
	ld d,00bh		;bba4
manda_al_psg_1:
	push af			;bba6   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;bba7   ; C, de la copia de los registros del PSG
	out (0a0h),a		;bba8   ; elige el registro del PSG
	ld a,c			;bbaa   ; la copia de los registros del PSG, a A
	out (0a1h),a		;bbab   ; su valor
	pop af			;bbad   ; A y banderas otra vez, como en 0xBBA6
	inc a			;bbae
	inc hl			;bbaf   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;bbb0
	jr nz,manda_al_psg_1		;bbb1   ; no: atras, a 0xBBA6: elige el registro del PSG
	ret			;bbb3   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xbbb4..0xbc74  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; bbb4  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; bbc4  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; bbd4  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; bbe4  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; bbf4  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; bc04  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; bc14  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; bc24  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; bc34  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; bc44  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; bc54  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; bc64  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xbc74..0xbc92  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0bbh,0b9h,0d9h,0b9h,03bh,0bah,0c4h,0b9h,037h,0bah,009h,0bah,04ah,0bah,081h,0bah	; bc74  ....;...7...J...
	defb 023h,0bah,0cah,0bah,06dh,0bah,0e4h,0b9h,021h,0bbh,03dh,0bbh,04eh,0bbh	; bc84  #...m...!.=.N.

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0xbc92..0xbd3e  (172 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc92  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bca2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcb2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcc2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcd2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bce2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd22  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd32  ............

; ----------------------------------------------------------------------
; DATOS musica_del_menu: Instrumentos, frases y las tres voces; y los sonidos
;   comunes
;   0xbd3e..0xc100  (962 bytes)
DATA_musica_del_menu:
	defb 000h,000h,007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h	; bd3e  ................
	defb 000h,00ah,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,000h,000h,000h,000h	; bd4e  ................
	defb 003h,00ah,000h,000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h	; bd5e  ................
	defb 001h,000h,000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h	; bd6e  ................
	defb 001h,001h,000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h	; bd7e  ................
	defb 001h,000h,000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,002h,001h,000h,000h	; bd8e  ................
	defb 000h,0feh,001h,000h,000h,000h,002h,001h,000h,000h,000h,00ah,000h,000h,000h,001h	; bd9e  ................
	defb 000h,01eh,000h,0f7h,000h,001h,000h,0dfh,0bdh,018h,0beh,039h,0beh,0a2h,0beh,0dbh	; bdae  ...........9....
	defb 0beh,0fch,0beh,035h,0bfh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh	; bdbe  ...5............
	defb 0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh,0bdh,0dfh	; bdce  ................
	defb 0bdh,087h,001h,081h,001h,080h,00dh,083h,005h,01fh,026h,029h,024h,028h,02bh,01fh	; bdde  ..........&)$(+.
	defb 026h,029h,024h,028h,02bh,01fh,026h,029h,024h,028h,02bh,01fh,026h,029h,024h,028h	; bdee  &)$(+.&)$(+.&)$(
	defb 02bh,021h,028h,02bh,026h,029h,02dh,021h,02bh,02eh,026h,029h,02dh,021h,028h,02bh	; bdfe  +!(+&)-!+.&)-!(+
	defb 026h,029h,02dh,021h,02bh,02eh,026h,029h,02dh,08dh,087h,001h,081h,001h,080h,00dh	; be0e  &)-!+.&)-.......
	defb 083h,00ah,01fh,01ch,018h,01ch,01fh,018h,01fh,01ch,018h,01ch,01fh,018h,021h,01dh	; be1e  ..............!.
	defb 01ah,01dh,021h,01ah,022h,01fh,01ah,01fh,022h,01ah,08dh,087h,001h,081h,001h,080h	; be2e  ..!."...".......
	defb 00dh,083h,005h,024h,02bh,02fh,029h,02dh,030h,024h,02bh,02fh,029h,02dh,030h,024h	; be3e  ...$+/)-0$+/)-0$
	defb 02bh,02fh,029h,02dh,030h,024h,02bh,02fh,029h,02dh,030h,026h,02dh,030h,02bh,02fh	; be4e  +/)-0$+/)-0&-0+/
	defb 032h,026h,030h,034h,02bh,02fh,032h,026h,02dh,030h,02bh,02fh,032h,026h,030h,034h	; be5e  2&04+/2&-0+/2&04
	defb 02bh,02fh,032h,028h,02fh,032h,02dh,030h,034h,028h,02fh,032h,02dh,030h,034h,024h	; be6e  +/2(/2-04(/2-04$
	defb 02bh,02fh,029h,02dh,030h,024h,02bh,02fh,029h,02dh,030h,026h,02dh,030h,02bh,02fh	; be7e  +/)-0$+/)-0&-0+/
	defb 032h,026h,02dh,030h,02bh,02fh,032h,026h,02dh,030h,02bh,02fh,032h,026h,02dh,030h	; be8e  2&-0+/2&-0+/2&-0
	defb 02bh,02fh,032h,08dh,087h,001h,081h,001h,080h,00dh,083h,00ah,024h,021h,01dh,021h	; be9e  +/2.........$!.!
	defb 024h,01dh,024h,021h,01dh,021h,024h,01dh,026h,023h,01fh,023h,026h,01fh,026h,023h	; beae  $.$!.!$.&#.#&.&#
	defb 01fh,023h,026h,01fh,021h,024h,028h,021h,024h,028h,01dh,021h,024h,01dh,021h,024h	; bebe  .#&.!$(!$(.!$.!$
	defb 01ah,01fh,023h,026h,02bh,02fh,032h,037h,03bh,03eh,03bh,037h,08dh,087h,001h,081h	; bece  ..#&+/27;>;7....
	defb 001h,080h,00dh,083h,00ah,024h,022h,018h,024h,022h,018h,024h,021h,018h,024h,021h	; bede  .....$".$".$!.$!
	defb 018h,024h,01fh,01ch,018h,01ch,01fh,024h,01fh,01ch,018h,01ch,018h,08dh,087h,002h	; beee  .$.....$........
	defb 081h,001h,080h,00dh,083h,005h,02bh,02dh,02eh,030h,02eh,02dh,02bh,02dh,02eh,030h	; befe  ......+-.0.-+-.0
	defb 02eh,02dh,02bh,02dh,02eh,030h,02eh,02dh,02bh,02dh,02eh,030h,02eh,02dh,02bh,02dh	; bf0e  .-+-.0.-+-.0.-+-
	defb 02eh,030h,02eh,02dh,02bh,02dh,02eh,030h,02eh,02dh,02bh,02eh,02bh,028h,02bh,028h	; bf1e  .0.-+-.0.-+.+(+(
	defb 024h,028h,02bh,028h,02bh,030h,08dh,087h,001h,081h,001h,080h,00fh,083h,00ah,030h	; bf2e  $(+(+0.........0
	defb 034h,03ch,030h,034h,03ch,030h,035h,03ch,030h,035h,03ch,030h,037h,03ch,030h,037h	; bf3e  4<04<05<05<07<07
	defb 03ch,083h,001h,05ah,059h,058h,057h,056h,055h,054h,053h,052h,051h,050h,04fh,04eh	; bf4e  <..ZYXWVUTSRQPON
	defb 04dh,04ch,04bh,04ah,049h,048h,047h,046h,045h,044h,043h,042h,041h,040h,03fh,03eh	; bf5e  MLKJIHGFEDCBA@?>
	defb 03dh,03ch,03bh,03ah,039h,038h,037h,036h,035h,034h,033h,032h,031h,030h,02fh,02eh	; bf6e  =<;:9876543210/.
	defb 02dh,02ch,02bh,02ah,029h,028h,027h,026h,025h,024h,023h,022h,021h,020h,01fh,08dh	; bf7e  -,+*)('&%$#"! ..
	defb 085h,064h,08eh,000h,08ch,004h,08ch,004h,08ch,004h,08eh,00ch,08ch,000h,08ch,000h	; bf8e  .d..............
	defb 08ch,002h,08ch,002h,08ch,000h,08ch,000h,08ch,002h,08ch,002h,08eh,00ah,08ch,000h	; bf9e  ................
	defb 08ch,000h,08ch,002h,08ch,002h,08ch,000h,08ch,000h,08ch,002h,08ch,002h,08eh,00ch	; bfae  ................
	defb 08ch,000h,082h,085h,064h,08eh,00ch,08ch,004h,08eh,000h,08ch,005h,08ch,005h,08eh	; bfbe  ....d...........
	defb 00ch,08ch,001h,08ch,001h,08eh,018h,08ch,003h,08ch,003h,08eh,00ch,08ch,001h,08ch	; bfce  ................
	defb 001h,08eh,018h,08ch,003h,08ch,003h,08eh,00ah,08ch,001h,08ch,001h,08eh,016h,08ch	; bfde  ................
	defb 003h,08ch,003h,08eh,00ah,08ch,001h,08ch,001h,08eh,016h,08ch,003h,08ch,003h,08eh	; bfee  ................
	defb 010h,08ch,000h,082h,085h,064h,08eh,018h,08ch,004h,08ch,005h,08eh,000h,08ch,006h	; bffe  .....d..........
	defb 08eh,018h,08ch,000h,08eh,024h,08ch,000h,08eh,018h,08ch,002h,08eh,024h,08ch,002h	; c00e  .....$.......$..
	defb 08eh,018h,08ch,000h,08eh,024h,08ch,000h,08eh,018h,08ch,002h,08eh,024h,08ch,002h	; c01e  .....$.......$..
	defb 08eh,016h,08ch,000h,08eh,022h,08ch,000h,08eh,016h,08ch,002h,08eh,022h,08ch,002h	; c02e  ....."......."..
	defb 08eh,016h,08ch,000h,08eh,022h,08ch,000h,08eh,016h,08ch,002h,08eh,022h,08ch,002h	; c03e  ....."......."..
	defb 08eh,000h,08ch,000h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c04e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c05e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c06e  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c07e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c08e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c09e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c0ae  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0ee  ................
	defb 000h,000h	; c0fe

; ======================================================================
; CODIGO 0xc100..0xc204  (260 bytes)
; ======================================================================


lee_una_fase:		; En dos bloques, y repite cada uno hasta que salga bien
	ex af,af'			;c100   ; guarda A en el otro juego: Y guarda la que habia
	call quita_la_interrupcion		;c101   ; Y guarda la que habia
	ex af,af'			;c104   ; recupera el A guardado
	ld c,a			;c105
lee_una_fase_1:
	push bc			;c106   ; guarda BC mientras llama a lee_un_bloque
	push de			;c107   ; guarda DE mientras llama a lee_un_bloque
	push ix		;c108   ; guarda IX mientras llama a lee_un_bloque
	ld a,c			;c10a
	ld de,04000h		;c10b
	call lee_un_bloque		;c10e   ; la LD-BYTES del Spectrum, con los puertos del MSX
	pop ix		;c111   ; IX otra vez, como en 0xC108
	pop de			;c113   ; DE otra vez, como en 0xC107
	pop bc			;c114   ; BC otra vez, como en 0xC106
	jr nc,lee_una_fase_1		;c115   ; no: atras, a 0xC106
lee_una_fase_2:
	push bc			;c117   ; guarda BC mientras llama a lee_un_bloque
	push de			;c118   ; guarda DE mientras llama a lee_un_bloque
	push ix		;c119   ; guarda IX mientras llama a lee_un_bloque
	ex de,hl			;c11b   ; HL pasa a DE, y al reves
	ld de,04000h		;c11c   ; 16384: para sumarlo
	add ix,de		;c11f   ; IX, 16384 mas: a lo que sigue
	and a			;c121   ; quita el acarreo antes de restar
	sbc hl,de		;c122   ; HL - 16384: para sumarlo
	ex de,hl			;c124   ; HL pasa a DE, y al reves
	ld a,c			;c125
	add a,004h		;c126   ; A + 4
	call lee_un_bloque		;c128   ; la LD-BYTES del Spectrum, con los puertos del MSX
	pop ix		;c12b   ; IX otra vez, como en 0xC119
	pop de			;c12d   ; DE otra vez, como en 0xC118
	pop bc			;c12e   ; BC otra vez, como en 0xC117
	jr nc,lee_una_fase_2		;c12f   ; no: atras, a 0xC117
	ret			;c131   ; fin de lee_una_fase
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,acaba_de_leer		;c132   ; la rutina: para el motor y deja el borde como estaba
	push hl			;c135   ; guarda HL: se saca mas adelante, en otra parte
	push af			;c136   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;c137   ; 8, para lo que habia en el PSG
	out (0abh),a		;c139   ; el motor del casete
	ld a,007h		;c13b   ; 7, para lo que habia en el PSG
	out (0a0h),a		;c13d   ; elige el registro del PSG
	in a,(0a2h)		;c13f   ; lee del PSG
	ld (0c204h),a		;c141   ; guarda lo que habia en el PSG
	ld a,007h		;c144
	out (0a0h),a		;c146   ; elige el registro del PSG
	ld a,0bfh		;c148
	out (0a1h),a		;c14a   ; su valor
	ld a,00eh		;c14c
	out (0a0h),a		;c14e   ; elige el registro del PSG
	pop af			;c150   ; A y banderas otra vez, como en 0xC136
	inc d			;c151
	ex af,af'			;c152   ; guarda A en el otro juego
	dec d			;c153
	di			;c154   ; sin interrupciones mientras: espera un cambio
	ld a,005h		;c155
	ld c,a			;c157
	cp a			;c158
lee_un_bloque_1:
	call espera_un_cambio		;c159   ; espera un cambio
	jr nc,lee_un_bloque_1		;c15c   ; no: atras, a 0xC159: espera un cambio
	ld hl,00415h		;c15e
lee_un_bloque_2:
	djnz lee_un_bloque_2		;c161   ; repite desde 0xC161, B vueltas
	dec hl			;c163   ; HL, al byte de antes
	ld a,h			;c164   ; queda algo en HL?
	or l			;c165   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;c166   ; no: atras, a 0xC161
	call espera_dos_cambios		;c168   ; espera dos cambios
	jr nc,lee_un_bloque_1		;c16b   ; no: atras, a 0xC159: espera un cambio
lee_un_bloque_3:
	ld b,09ch		;c16d
	call espera_dos_cambios		;c16f   ; espera dos cambios
	jr nc,lee_un_bloque_1		;c172   ; no: atras, a 0xC159: espera un cambio
	ld a,0c6h		;c174
	cp b			;c176
	jr nc,lee_un_bloque_1		;c177   ; no: atras, a 0xC159: espera un cambio
	inc h			;c179
	jr nz,lee_un_bloque_3		;c17a   ; no: atras, a 0xC16D: espera dos cambios
lee_un_bloque_4:
	ld b,0c9h		;c17c
	call espera_un_cambio		;c17e   ; espera un cambio
	jr nc,lee_un_bloque_1		;c181   ; no: atras, a 0xC159: espera un cambio
	ld a,b			;c183
	cp 0d4h		;c184   ; 0xD4?
	jr nc,lee_un_bloque_4		;c186   ; no: atras, a 0xC17C: espera un cambio
	call espera_un_cambio		;c188   ; espera un cambio
	ret nc			;c18b   ; sale de lee_un_bloque si espera_un_cambio vuelve con NC
	ld h,000h		;c18c
	ld b,0b0h		;c18e
	jr lee_un_bloque_9		;c190   ; adelante, a 0xC1AA: espera dos cambios
lee_un_bloque_5:
	ex af,af'			;c192   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;c193   ; no: adelante, a 0xC19A
	ld (ix+000h),l		;c195
	jr lee_un_bloque_7		;c198   ; adelante, a 0xC1A4
lee_un_bloque_6:
	rr c		;c19a   ; C: a la derecha, con el acarreo
	xor l			;c19c
	ret nz			;c19d   ; sale de lee_un_bloque si no es cero
	ld a,c			;c19e
	rla			;c19f   ; A: a la izquierda, con el acarreo
	ld c,a			;c1a0
	inc de			;c1a1   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;c1a2   ; adelante, a 0xC1A6: espera dos cambios
lee_un_bloque_7:
	inc ix		;c1a4   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;c1a6   ; DE, al byte de antes
	ex af,af'			;c1a7   ; guarda A en el otro juego: espera dos cambios
	ld b,0b2h		;c1a8
lee_un_bloque_9:
	ld l,001h		;c1aa
lee_un_bloque_10:
	call espera_dos_cambios		;c1ac   ; espera dos cambios
	ret nc			;c1af   ; sale de lee_un_bloque si espera_dos_cambios vuelve con NC
	ld a,0cbh		;c1b0
	cp b			;c1b2
	rl l		;c1b3   ; L: a la izquierda, con el acarreo
	ld b,0b0h		;c1b5
	jp nc,lee_un_bloque_10		;c1b7   ; no: atras, a 0xC1AC: espera dos cambios
	ld a,h			;c1ba
	xor l			;c1bb
	ld h,a			;c1bc
	ld a,d			;c1bd   ; DE es cero?
	or e			;c1be   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;c1bf   ; no: atras, a 0xC192
	ld a,h			;c1c1
	cp 001h		;c1c2   ; 1?
	ret			;c1c4   ; sale con las banderas de esa comparacion de lee_un_bloque
espera_dos_cambios:		; Espera dos cambios
	call espera_un_cambio		;c1c5   ; espera un cambio
	ret nc			;c1c8   ; sale de espera_dos_cambios si espera_un_cambio vuelve con NC
espera_un_cambio:		; Espera un cambio
	ld a,016h		;c1c9
espera_un_cambio_1:
	dec a			;c1cb
	jr nz,espera_un_cambio_1		;c1cc   ; no: atras, a 0xC1CB
	and a			;c1ce   ; mira si A es cero
espera_un_cambio_2:
	inc b			;c1cf
	nop			;c1d0
	ret z			;c1d1   ; sale de espera_un_cambio si es cero
	ld a,000h		;c1d2
	in a,(0a2h)		;c1d4   ; lee del PSG
	cpl			;c1d6
	xor c			;c1d7
	and 080h		;c1d8   ; A: solo los bits de 0x80
	jp z,espera_un_cambio_2		;c1da   ; si: atras, a 0xC1CF
	ld a,c			;c1dd
	cpl			;c1de
	ld c,a			;c1df
	ld a,r		;c1e0   ; un numero al azar: el registro R
	and 00fh		;c1e2   ; un numero al azar: solo los bits de 0x0F
	out (099h),a		;c1e4   ; al VDP
	ld a,087h		;c1e6
	out (099h),a		;c1e8   ; al VDP
	scf			;c1ea   ; acarreo: espera_un_cambio dice que no
	ret			;c1eb   ; sale con acarreo de espera_un_cambio
acaba_de_leer:		; Para el motor y deja el borde como estaba
	ld e,013h		;c1ec
	ld a,009h		;c1ee
	out (0abh),a		;c1f0   ; el motor del casete
	ld a,007h		;c1f2
	out (0a0h),a		;c1f4   ; elige el registro del PSG
	ld a,(0c204h)		;c1f6   ; lo que habia en el PSG
	out (0a1h),a		;c1f9   ; su valor
	ld a,001h		;c1fb
	out (099h),a		;c1fd   ; al VDP
	ld a,087h		;c1ff
	out (099h),a		;c201   ; al VDP
	ret			;c203   ; fin de acaba_de_leer

; ----------------------------------------------------------------------
; DATOS estado_del_lector: Lo que habia en el PSG, relleno, y lo que pasa de
;   una fase a otra
;   0xc204..0xc309  (261 bytes)
DATA_estado_del_lector:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c204  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c214  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c224  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; c234  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c244  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c254  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c264  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; c274  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c284  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c294  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c2a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; c2b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,03fh,000h	; c2f4  ..............?.
	defb 004h,000h,002h,000h,000h	; c304

; ======================================================================
; CODIGO 0xc309..0xc35f  (86 bytes)
; ======================================================================


lee_las_teclas:		; O la palanca
	ld hl,0c35fh		;c309   ; si se pulsa arriba
	xor a			;c30c   ; A a cero, y sin acarreo
	ld (hl),a			;c30d   ; lo guarda en si se pulsa arriba
	ld d,h			;c30e   ; si se pulsa arriba, byte alto, a D
	ld e,l			;c30f   ; si se pulsa arriba, byte bajo, a E
	inc de			;c310   ; DE al byte siguiente, para la proxima
	ld bc,00005h		;c311   ; 5 bytes
	ldir		;c314   ; copia si se pulsa arriba
	ld a,(0c367h)		;c316   ; si se juega con el joystick
	ld de,0c35fh		;c319   ; si se pulsa arriba
	ld hl,0c368h		;c31c   ; las teclas del juego
	ld b,006h		;c31f   ; 6 vueltas
	or a			;c321   ; si se juega con el joystick: es cero?
	jr z,lee_las_teclas_3		;c322   ; si: adelante, a 0xC34B: que fila del teclado
	ld a,007h		;c324
	out (0a0h),a		;c326   ; elige el registro del PSG
	in a,(0a2h)		;c328   ; lee del PSG
	or 0c0h		;c32a   ; A, con los bits de 0xC0 puestos
	push af			;c32c   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;c32d
	out (0a0h),a		;c32f   ; elige el registro del PSG
	pop af			;c331   ; A y banderas otra vez: su valor
	out (0a1h),a		;c332   ; su valor
	ld a,00eh		;c334
	out (0a0h),a		;c336   ; elige el registro del PSG
	in a,(0a2h)		;c338   ; lee del PSG
	ex de,hl			;c33a   ; HL pasa a DE: las teclas del juego
	ld b,005h		;c33b   ; 5 vueltas
lee_las_teclas_1:
	rra			;c33d   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_las_teclas_2		;c33e   ; si: adelante, a 0xC342: la tecla de pausa
	ld (hl),001h		;c340   ; 1, en si se pulsa arriba
lee_las_teclas_2:
	inc hl			;c342   ; HL al byte siguiente, para la proxima
	djnz lee_las_teclas_1		;c343   ; repite desde 0xC33D, 5 vueltas
	ex de,hl			;c345   ; HL pasa a DE, y al reves
	ld hl,0c372h		;c346   ; la tecla de pausa
	ld b,001h		;c349   ; 1 vueltas
lee_las_teclas_3:
	in a,(0aah)		;c34b   ; que fila del teclado
	and 0f0h		;c34d   ; A: solo los bits de 0xF0
	add a,(hl)			;c34f   ; A + la tecla de pausa
	inc hl			;c350   ; HL al byte siguiente de la tecla de pausa
	out (0aah),a		;c351   ; que fila del teclado
	in a,(0a9h)		;c353   ; la fila del teclado
	and (hl)			;c355   ; A, solo lo comun con la tecla de pausa
	jr nz,lee_las_teclas_4		;c356   ; no: adelante, a 0xC35A
	inc a			;c358
	ld (de),a			;c359   ; lo guarda donde apunta DE
lee_las_teclas_4:
	inc de			;c35a   ; DE al byte siguiente, para la proxima
	inc hl			;c35b   ; HL al byte siguiente de la tecla de pausa
	djnz lee_las_teclas_3		;c35c   ; repite desde 0xC34B, 1 vueltas: que fila del teclado
	ret			;c35e   ; fin de lee_las_teclas

; ----------------------------------------------------------------------
; DATOS teclas_del_juego: Las que se pulsan, si hay joystick, y fila y bit de
;   las seis
;   0xc35f..0xc374  (21 bytes)
DATA_teclas_del_juego:
	defb 000h,000h,000h,000h,000h,000h,0bfh,010h,000h,004h,040h,002h,040h,004h,010h,004h	; c35f  ..........@.@...
	defb 020h,008h,001h,003h,020h	; c36f

; ======================================================================
; CODIGO 0xc374..0xc3b1  (61 bytes)
; ======================================================================


pregunta_s_o_n:		; Pregunta s o n
	ld a,005h		;c374
	call lee_una_fila		;c376   ; la fila A del teclado
	and 001h		;c379   ; A: solo los bits de 1
	ret z			;c37b   ; sale de pregunta_s_o_n si es cero: la fila A del teclado
	ld a,004h		;c37c
	call lee_una_fila		;c37e   ; la fila A del teclado
	and 008h		;c381   ; A: solo los bits de 8
	jr nz,pregunta_s_o_n		;c383   ; no: pregunta s o n
	ld a,001h		;c385
	or a			;c387   ; sin acarreo; Z si A es cero
	ret			;c388   ; fin de pregunta_s_o_n
espera_a_que_se_toque_algo:		; Espera a que se toque algo
	ld b,009h		;c389   ; 9 vueltas
espera_a_que_se_toque_algo_1:
	ld a,b			;c38b   ; 9 vueltas, a A
	dec a			;c38c   ; 9 vueltas - 1
	call lee_una_fila		;c38d   ; la fila A del teclado
	cp 0ffh		;c390   ; es 0xFF? (la fila A del teclado)
	ret nz			;c392   ; sale de espera_a_que_se_toque_algo si no es igual (la fila A del teclado)
	djnz espera_a_que_se_toque_algo_1		;c393   ; repite desde 0xC38B, 9 vueltas: la fila A del teclado
	jr espera_a_que_se_toque_algo		;c395   ; espera a que se toque algo
mira_una_combinacion:		; Nueve filas del teclado, tienen que estar justo esas
	add a,a			;c397   ; ocho bytes por combinacion
	add a,a			;c398   ; ocho bytes por combinacion
	add a,a			;c399   ; ocho bytes por combinacion
	ld c,a			;c39a
	ld b,000h		;c39b   ; 0 vueltas
	ld hl,0c3b1h		;c39d   ; ocho bytes cada una
	add hl,bc			;c3a0   ; ocho bytes cada una + BC
	ld b,009h		;c3a1   ; 9 vueltas
mira_una_combinacion_1:
	ld a,009h		;c3a3   ; 9 menos 9 vueltas
	sub b			;c3a5   ; 9 menos 9 vueltas - 9 vueltas
	call lee_una_fila		;c3a6   ; la fila A del teclado
	cpl			;c3a9
	cp (hl)			;c3aa
	ret nz			;c3ab   ; sale de mira_una_combinacion si no es igual
	inc hl			;c3ac   ; HL al byte siguiente, para la proxima
	djnz mira_una_combinacion_1		;c3ad   ; repite desde 0xC3A3, 9 vueltas: la fila A del teclado
	xor a			;c3af   ; A a cero y Z
	ret			;c3b0   ; sale con A a cero y Z de mira_una_combinacion

; ----------------------------------------------------------------------
; DATOS combinaciones_secretas: Ocho bytes cada una; se miran nueve
;   0xc3b1..0xc3c9  (24 bytes)
DATA_combinaciones_secretas:
	defb 000h,000h,0c0h,060h,000h,000h,000h,000h,000h,000h,040h,040h,00ah,002h,000h,000h	; c3b1  ...`......@@....
	defb 000h,000h,040h,000h,00ah,084h,000h,000h	; c3c1  ..@.....

; ======================================================================
; CODIGO 0xc3c9..0xc40a  (65 bytes)
; ======================================================================


lee_una_fila:		; La fila A del teclado
	push bc			;c3c9   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;c3ca
	di			;c3cb   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;c3cc   ; que fila del teclado
	and 0f0h		;c3ce   ; A: solo los bits de 0xF0
	add a,c			;c3d0
	out (0aah),a		;c3d1   ; que fila del teclado
	in a,(0a9h)		;c3d3   ; la fila del teclado
	ei			;c3d5   ; vuelven las interrupciones
	pop bc			;c3d6   ; BC otra vez, como en 0xC3C9
	ret			;c3d7   ; fin de lee_una_fila
lee_una_fila_sin_ei:		; Lee una fila sin ei
	push bc			;c3d8   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;c3d9
	di			;c3da   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;c3db   ; que fila del teclado
	and 0f0h		;c3dd   ; A: solo los bits de 0xF0
	add a,c			;c3df
	out (0aah),a		;c3e0   ; que fila del teclado
	in a,(0a9h)		;c3e2   ; la fila del teclado
	pop bc			;c3e4   ; BC otra vez, como en 0xC3D8
	ret			;c3e5   ; fin de lee_una_fila_sin_ei
prepara_la_pantalla:		; SCREEN 2, sin sprites
	call pone_los_registros_del_vdp		;c3e6   ; pone los registros del vdp
	call borra_la_vram		;c3e9   ; borra la vram
	call pone_las_casillas_en_orden		;c3ec   ; pone las casillas en orden
	ld b,0f1h		;c3ef
	call pone_todo_de_un_color		;c3f1   ; pone todo de un color
	jp enciende_la_pantalla		;c3f4   ; enciende la pantalla
pone_los_registros_del_vdp:		; Pone los registros del vdp
	ld c,099h		;c3f7
	ld hl,0c40ah		;c3f9   ; del 7 al 0
	ld b,008h		;c3fc
pone_los_registros_del_vdp_1:
	outi		;c3fe
	ld a,b			;c400
	or 080h		;c401   ; A, con los bits de 0x80 puestos
	out (c),a		;c403
	and 07fh		;c405   ; A: solo los bits de 0x7F
	jr nz,pone_los_registros_del_vdp_1		;c407   ; no: atras, a 0xC3FE
	ret			;c409   ; fin de pone_los_registros_del_vdp

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Del 7 al 0
;   0xc40a..0xc412  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; c40a  ..6.....

; ======================================================================
; CODIGO 0xc412..0xc4a8  (150 bytes)
; ======================================================================


borra_la_vram:		; Borra la vram
	ld hl,00000h		;c412
	ld de,04000h		;c415
	ld b,000h		;c418   ; 0 vueltas
	jr pone_todo_de_un_color_1		;c41a   ; adelante, a 0xC422: HL, la direccion de la VRAM
pone_todo_de_un_color:		; Pone todo de un color
	ld hl,02000h		;c41c
	ld de,01800h		;c41f
pone_todo_de_un_color_1:
	call apunta_para_escribir		;c422   ; HL, la direccion de la VRAM
	ld c,098h		;c425
pone_todo_de_un_color_2:
	out (c),b		;c427
	dec de			;c429   ; DE, una vuelta menos
	ld a,d			;c42a   ; queda algo en DE?
	or e			;c42b   ; cero si los dos bytes de DE lo son
	jr nz,pone_todo_de_un_color_2		;c42c   ; no: atras, a 0xC427
	ret			;c42e   ; fin de pone_todo_de_un_color
pone_las_casillas_en_orden:		; Pone las casillas en orden
	ld hl,01800h		;c42f
	call apunta_para_escribir		;c432   ; HL, la direccion de la VRAM
	ld a,098h		;c435
	ld b,003h		;c437   ; 3 vueltas
pone_las_casillas_en_orden_1:
	xor a			;c439   ; A a cero, y sin acarreo
pone_las_casillas_en_orden_2:
	out (c),a		;c43a
	add a,008h		;c43c   ; A + 8
	jr nc,pone_las_casillas_en_orden_2		;c43e   ; no: atras, a 0xC43A
	inc a			;c440
	cp 008h		;c441   ; 8?
	jr nz,pone_las_casillas_en_orden_2		;c443   ; no: atras, a 0xC43A
	djnz pone_las_casillas_en_orden_1		;c445   ; repite desde 0xC439, 3 vueltas
	ret			;c447   ; fin de pone_las_casillas_en_orden
enciende_la_pantalla:		; Enciende la pantalla
	ld c,099h		;c448
	ld b,0e2h		;c44a
	out (c),b		;c44c
	ld b,081h		;c44e
	out (c),b		;c450
	ret			;c452   ; fin de enciende_la_pantalla
apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;c453
	out (099h),a		;c454   ; al VDP
	ld a,h			;c456
	and 03fh		;c457   ; solo 14 bits de direccion
	or 040h		;c459   ; bit 6: es para escribir
	out (099h),a		;c45b   ; al VDP
	ex (sp),hl			;c45d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;c45e   ; tiempo muerto: el VDP no va mas deprisa
	ret			;c45f   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;c460
	out (099h),a		;c461   ; al VDP
	ld a,h			;c463
	and 03fh		;c464   ; solo 14 bits de direccion
	out (099h),a		;c466   ; al VDP
	ex (sp),hl			;c468   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;c469   ; tiempo muerto: el VDP no va mas deprisa
	ret			;c46a   ; fin de apunta_para_leer
una_letra:		; Una letra
	ld l,a			;c46b
	ld h,000h		;c46c   ; H a cero, para multiplicar solo L
	add hl,hl			;c46e   ; HL x 2, y quedan 2
	add hl,hl			;c46f   ; HL x 2, y quedan 1
	add hl,hl			;c470   ; HL x 2, y ya esta
	ld bc,0c328h		;c471   ; 15576 menos, al sumarlo
	add hl,bc			;c474   ; HL + 15576 menos, al sumarlo
	ex de,hl			;c475   ; HL pasa a DE, y al reves
	di			;c476   ; sin interrupciones mientras: HL, la direccion de la VRAM
	call apunta_para_escribir		;c477   ; HL, la direccion de la VRAM
	ex de,hl			;c47a   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00898h		;c47b
una_letra_1:
	outi		;c47e
	nop			;c480
	ld a,b			;c481
	or a			;c482   ; A es cero?
	jr nz,una_letra_1		;c483   ; no: atras, a 0xC47E
	ei			;c485   ; vuelven las interrupciones
	ret			;c486   ; fin de una_letra
escribe_los_textos:		; Cuantos, y de cada uno su sitio
	ld b,(hl)			;c487
	inc hl			;c488   ; HL al byte siguiente, que es el que toca
escribe_los_textos_1:
	push bc			;c489   ; guarda BC mientras llama a casilla_a_vram y una_letra
	ld e,(hl)			;c48a   ; E, byte bajo: de D y E a DE
	inc hl			;c48b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;c48c   ; D, byte alto: de D y E a DE
	inc hl			;c48d   ; HL al byte siguiente, para la proxima
	call casilla_a_vram		;c48e   ; de D y E a DE
	jr escribe_los_textos_3		;c491   ; adelante, a 0xC49F
escribe_los_textos_2:
	push de			;c493   ; guarda DE, que saldra en HL
	push hl			;c494   ; guarda HL, que saldra en DE
	call una_letra		;c495   ; una letra
	pop de			;c498   ; DE, con lo que habia en HL
	pop hl			;c499   ; HL, con lo que habia en DE
	ld bc,00040h		;c49a   ; 64: para sumarlo
	add hl,bc			;c49d   ; HL + 64: para sumarlo
	ex de,hl			;c49e   ; HL pasa a DE, y al reves
escribe_los_textos_3:
	ld a,(hl)			;c49f   ; lee el byte que toca
	inc hl			;c4a0   ; HL al byte siguiente, para la proxima
	or a			;c4a1   ; A es cero?
	jr nz,escribe_los_textos_2		;c4a2   ; no: atras, a 0xC493: una letra
	pop bc			;c4a4   ; BC otra vez, como en 0xC489
	djnz escribe_los_textos_1		;c4a5   ; repite desde 0xC489, B vueltas
	ret			;c4a7   ; fin de escribe_los_textos

; ----------------------------------------------------------------------
; DATOS letras: Las cifras y de la A a la Z, ocho bytes cada una
;   0xc4a8..0xc600  (344 bytes)
DATA_letras:
	defb 000h,07ch,0feh,0ceh,0d6h,0e6h,0feh,07ch,000h,038h,078h,018h,018h,018h,07eh,07eh	; c4a8  .|.....|.8x...~~
	defb 000h,07ch,0feh,006h,07ch,0c0h,0feh,0feh,000h,07ch,0feh,00ch,01eh,0c6h,0feh,07ch	; c4b8  .|..|....|.....|
	defb 000h,01ch,03ch,06ch,0cch,0feh,0feh,01ch,000h,0feh,0c0h,0fch,0feh,006h,0feh,07ch	; c4c8  ..<l...........|
	defb 000h,07ch,0c0h,0fch,0feh,0c6h,0feh,07ch,000h,0feh,0feh,00ch,018h,030h,030h,030h	; c4d8  .|.....|.....000
	defb 000h,07ch,0c6h,07ch,0feh,0c6h,0feh,07ch,000h,07ch,0feh,0c6h,07eh,006h,07eh,07ch	; c4e8  .|.|...|.|..~.~|
	defb 000h,018h,018h,000h,000h,00ch,00ch,000h,01bh,092h,093h,091h,09bh,080h,0fch,0feh	; c4f8  ................
	defb 01bh,092h,09bh,089h,09bh,080h,0fch,0feh,036h,0a5h,0b6h,094h,0b4h,080h,0fch,0feh	; c508  ........6.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ch,03eh,000h,000h,000h	; c518  ...........|>...
	defb 037h,0a5h,0b5h,0a5h,0b5h,080h,0fch,0feh,000h,07ch,0feh,0c6h,0feh,0feh,0c6h,0c6h	; c528  7........|......
	defb 000h,0fch,0feh,0c6h,0fch,0c6h,0feh,0fch,000h,07ch,0feh,0c6h,0c0h,0c6h,0feh,07ch	; c538  .........|.....|
	defb 000h,0f8h,0fch,0ceh,0c6h,0ceh,0fch,0f8h,000h,0feh,0feh,0c0h,0f8h,0c0h,0feh,0feh	; c548  ................
	defb 000h,0feh,0feh,0c0h,0f8h,0f8h,0c0h,0c0h,000h,07ch,0feh,0c0h,0ceh,0c6h,0feh,07ch	; c558  .........|.....|
	defb 000h,0c6h,0c6h,0feh,0feh,0c6h,0c6h,0c6h,000h,07eh,07eh,018h,018h,018h,07eh,07eh	; c568  .........~~...~~
	defb 000h,006h,006h,006h,0c6h,0c6h,0feh,07ch,000h,0c6h,0cch,0f8h,0f8h,0cch,0c6h,0c2h	; c578  .......|........
	defb 000h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh,0feh,000h,0c6h,0eeh,0feh,0feh,0d6h,0c6h,0c6h	; c588  ................
	defb 000h,0c6h,0e6h,0f6h,0feh,0deh,0ceh,0c6h,000h,07ch,0feh,0c6h,0c6h,0c6h,0feh,07ch	; c598  .........|.....|
	defb 000h,0fch,0feh,0c6h,0c6h,0feh,0fch,0c0h,000h,07ch,0feh,0c6h,0dah,0cch,0f6h,07ah	; c5a8  .........|.....z
	defb 000h,0fch,0feh,0c6h,0feh,0fch,0ceh,0c6h,000h,07ch,0c0h,0fch,07eh,086h,0feh,07ch	; c5b8  .........|..~..|
	defb 000h,07eh,07eh,018h,018h,018h,018h,018h,000h,0c6h,0c6h,0c6h,0c6h,0c6h,0feh,07ch	; c5c8  .~~............|
	defb 000h,0c6h,0c6h,0c6h,0c6h,0eeh,07ch,038h,000h,0c6h,0c6h,0c6h,0d6h,0feh,07ch,028h	; c5d8  ......|8......|(
	defb 000h,0c6h,06ch,038h,038h,06ch,0c6h,082h,000h,042h,066h,03ch,018h,018h,018h,018h	; c5e8  ..l88l...Bf<....
	defb 000h,0feh,0feh,01ch,038h,070h,0feh,0feh	; c5f8  ....8p..

; ======================================================================
; CODIGO 0xc600..0xc657  (87 bytes)
; ======================================================================


casilla_a_vram:		; De D y E a DE
	push hl			;c600   ; guarda HL: hace falta para otra cosa
	ld h,e			;c601
	xor a			;c602   ; A a cero, y sin acarreo
	srl h		;c603   ; H: entre 2
	rra			;c605   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;c606   ; H: entre 2
	rra			;c608   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;c609
	ld a,d			;c60a
	and 03fh		;c60b   ; A: solo los bits de 0x3F
	or l			;c60d
	ld l,a			;c60e
	ld a,d			;c60f
	srl a		;c610   ; A: entre 2
	srl a		;c612   ; A: entre 2
	srl a		;c614   ; A: entre 2
	and 018h		;c616   ; A: solo los bits de 0x18
	or h			;c618
	ld h,a			;c619
	ex de,hl			;c61a   ; HL pasa a DE, y al reves
	pop hl			;c61b   ; HL otra vez, como en 0xC600
	ret			;c61c   ; fin de casilla_a_vram
color_de_una_casilla:		; Color de una casilla
	push hl			;c61d   ; guarda HL mientras llama a casilla_a_vram
	call casilla_a_vram		;c61e   ; de D y E a DE
	ld hl,02000h		;c621   ; 0x2000: a lo que se suma
	add hl,de			;c624   ; 0x2000: a lo que se suma + DE
	ex de,hl			;c625   ; HL pasa a DE, y al reves
	pop hl			;c626   ; HL otra vez, como en 0xC61D
	ret			;c627   ; fin de color_de_una_casilla
pon_la_interrupcion:		; HL, en 0x0038
	di			;c628   ; sin interrupciones: va a usar la pila o el VDP
	ld a,0c3h		;c629
	ld (00038h),a		;c62b
	ld (00039h),hl		;c62e
	im 1		;c631
	ei			;c633   ; vuelven las interrupciones
	ret			;c634   ; fin de pon_la_interrupcion
quita_la_interrupcion:		; Y guarda la que habia
	di			;c635   ; sin interrupciones mientras: la interrupcion de antes
	ld a,(00038h)		;c636
	ld hl,(00039h)		;c639
	ld (0c657h),a		;c63c   ; guarda la interrupcion de antes
	ld (0c658h),hl		;c63f
	ld a,0c9h		;c642
	ld (00038h),a		;c644
	ret			;c647   ; fin de quita_la_interrupcion
repone_la_interrupcion:		; Repone la interrupcion
	di			;c648   ; sin interrupciones mientras: la interrupcion de antes
	ld a,(0c657h)		;c649   ; la interrupcion de antes
	ld hl,(0c658h)		;c64c
	ld (00038h),a		;c64f
	ld (00039h),hl		;c652
	ei			;c655   ; vuelven las interrupciones
	ret			;c656   ; fin de repone_la_interrupcion

; ----------------------------------------------------------------------
; DATOS interrupcion_de_antes: Interrupcion de antes
;   0xc657..0xc65a  (3 bytes)
DATA_interrupcion_de_antes:
	defb 000h,000h,000h	; c657

; ======================================================================
; CODIGO 0xc65a..0xc6a9  (79 bytes)
; ======================================================================


borra_la_ventana:		; Donde se juega
	ld de,02003h		;c65a
	ld b,00eh		;c65d   ; 14 vueltas
borra_la_ventana_1:
	push bc			;c65f   ; guarda BC mientras llama a casilla_a_vram y una_letra
	push de			;c660   ; guarda DE mientras llama a casilla_a_vram y una_letra
	call casilla_a_vram		;c661   ; de D y E a DE
	ld b,01ah		;c664   ; 26 vueltas
borra_la_ventana_2:
	push bc			;c666   ; guarda BC mientras llama a una_letra
	push de			;c667   ; guarda DE mientras llama a una_letra
	ld a,03eh		;c668
	call una_letra		;c66a   ; una letra
	pop de			;c66d   ; DE otra vez, como en 0xC667
	ld hl,00040h		;c66e   ; 0x0040: a lo que se suma
	add hl,de			;c671   ; 0x0040: a lo que se suma + DE
	ex de,hl			;c672   ; HL pasa a DE, y al reves
	pop bc			;c673   ; BC otra vez, como en 0xC666
	djnz borra_la_ventana_2		;c674   ; repite desde 0xC666, 26 vueltas: una letra
	pop de			;c676   ; DE otra vez, como en 0xC660
	ld a,d			;c677
	add a,008h		;c678   ; A + 8
	ld d,a			;c67a
	pop bc			;c67b   ; BC otra vez: 14 vueltas
	djnz borra_la_ventana_1		;c67c   ; repite desde 0xC65F, 14 vueltas: de D y E a DE
	ld de,02003h		;c67e
	ld b,00eh		;c681   ; 14 vueltas
borra_la_ventana_3:
	push bc			;c683   ; guarda BC mientras llama a color_de_una_casilla y apunta_para_escribir
	push de			;c684   ; guarda DE mientras llama a color_de_una_casilla y apunta_para_escribir
	ld a,01ah		;c685
borra_la_ventana_4:
	ex af,af'			;c687   ; guarda A en el otro juego: color de una casilla
	push de			;c688   ; guarda DE mientras llama a color_de_una_casilla y apunta_para_escribir
	call color_de_una_casilla		;c689   ; color de una casilla
	ex de,hl			;c68c   ; HL pasa a DE: color de una casilla
	call apunta_para_escribir		;c68d   ; HL, la direccion de la VRAM
	ex de,hl			;c690   ; HL pasa a DE: HL, la direccion de la VRAM
	ld b,008h		;c691   ; 8 vueltas
	ld a,0a1h		;c693
borra_la_ventana_5:
	out (098h),a		;c695   ; a la VRAM
	nop			;c697
	djnz borra_la_ventana_5		;c698   ; repite desde 0xC695, 8 vueltas: a la VRAM
	pop de			;c69a   ; DE otra vez, como en 0xC688
	inc e			;c69b
	ex af,af'			;c69c   ; recupera el A guardado
	dec a			;c69d
	jr nz,borra_la_ventana_4		;c69e   ; no: atras, a 0xC687: color de una casilla
	pop de			;c6a0   ; DE otra vez, como en 0xC684
	ld a,d			;c6a1
	add a,008h		;c6a2   ; A + 8
	ld d,a			;c6a4
	pop bc			;c6a5   ; BC otra vez, como en 0xC683
	djnz borra_la_ventana_3		;c6a6   ; repite desde 0xC683, 14 vueltas
	ret			;c6a8   ; fin de borra_la_ventana

; ----------------------------------------------------------------------
; DATOS textos_de_la_cinta: PARA LA CINTA; ENCIENDE EL CASSETTE
;   0xc6a9..0xc6d2  (41 bytes)
DATA_textos_de_la_cinta:
	defb 001h,008h,080h,050h,041h,052h,041h,03eh,04ch,041h,03eh,043h,049h,04eh,054h,041h	; c6a9  ...PARA>LA>CINTA
	defb 000h,001h,006h,080h,045h,04eh,043h,049h,045h,04eh,044h,045h,03eh,045h,04ch,03eh	; c6b9  ....ENCIENDE>EL>
	defb 043h,041h,053h,053h,045h,054h,054h,045h,000h	; c6c9  CASSETTE.

; ======================================================================
; CODIGO 0xc6d2..0xc6e4  (18 bytes)
; ======================================================================


pide_la_cinta_y_lee:		; Pide la cinta y lee
	push ix		;c6d2   ; guarda IX mientras llama a escribe_los_textos
	push de			;c6d4   ; guarda DE mientras llama a escribe_los_textos
	push af			;c6d5   ; guarda A y banderas mientras llama a escribe_los_textos
	ld hl,0c6bah		;c6d6
	call escribe_los_textos		;c6d9   ; cuantos, y de cada uno su sitio
	pop af			;c6dc   ; A y banderas otra vez: en dos bloques
	pop de			;c6dd   ; DE otra vez: en dos bloques
	pop ix		;c6de   ; IX otra vez: en dos bloques
	call lee_una_fase		;c6e0   ; en dos bloques, y repite cada uno hasta que salga bien
	ret			;c6e3   ; fin de pide_la_cinta_y_lee

; ----------------------------------------------------------------------
; DATOS suelto_C6E4: Suelto c6e4
;   0xc6e4..0xc6e6  (2 bytes)
DATA_suelto_C6E4:
	defb 0e1h,0c9h	; c6e4
