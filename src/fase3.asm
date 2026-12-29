; ==========================================================================
; LORNA - MSX (Topo Soft) - las fases 3 y 4
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00f26


; ======================================================================
; CODIGO 0x0f26..0x1004  (222 bytes)
; ======================================================================


empieza:		; Lo que solo se hace una vez al leer la cinta
	ld sp,0fff0h		;0f26
	call 0c635h		;0f29
	di			;0f2c   ; sin interrupciones mientras: puntos y colores
	call 0c3e6h		;0f2d
	call ensenia_el_marcador		;0f30   ; puntos y colores, con las repeticiones apretadas
	call prepara_los_dibujos		;0f33   ; las figuras, con su direccion definitiva y vueltas del reves
	ld a,(0c304h)		;0f36   ; los disparos que quedan
	ld b,a			;0f39   ; los disparos que quedan, a B
	add a,a			;0f3a   ; x 8: los disparos que quedan
	add a,a			;0f3b   ; x 8: los disparos que quedan
	add a,a			;0f3c   ; x 8: los disparos que quedan
	ld (0c304h),a		;0f3d   ; guarda los disparos que quedan
	ld a,b			;0f40   ; los disparos que quedan, a A
	inc a			;0f41   ; los disparos que quedan + 1
	ld (0c305h),a		;0f42   ; guarda los disparos que ensenia el panel
	call mueve_la_barra_de_los_disparos		;0f45   ; mueve la barra de los disparos
	ld a,(0c306h)		;0f48   ; las vidas
	ld (0c307h),a		;0f4b   ; guarda las vidas que ensenia el panel
	call cuenta_las_vidas		;0f4e   ; de una en una
	ld a,(0c302h)		;0f51   ; la energia
	inc a			;0f54   ; la energia + 1
	ld (0c303h),a		;0f55   ; guarda la energia que ensenia el panel
	call mueve_la_barra_de_energia		;0f58   ; mueve la barra de energia
	call 0c65ah		;0f5b
	ld hl,0c6a9h		;0f5e
	call 0c487h		;0f61
	call espera		;0f64   ; espera
	call espera		;0f67   ; espera
	call espera		;0f6a   ; espera
	jp empieza_una_partida		;0f6d   ; el letrero de la fase y las cuatro teclas de las vidas infinitas
prepara_los_dibujos:		; Las figuras, con su direccion definitiva y vueltas del reves
	ld hl,(01902h)		;0f70
	ld a,l			;0f73
	or h			;0f74
	ret nz			;0f75   ; sale de prepara_los_dibujos si no es cero
	call tabla_de_bytes_girados		;0f76   ; 256, en 0x1800
	ld hl,01900h		;0f79   ; la lista de figuras
	ld bc,01b00h		;0f7c
	ld a,078h		;0f7f
prepara_los_dibujos_1:
	inc hl			;0f81   ; HL al byte siguiente de la lista de figuras
	inc hl			;0f82   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;0f83   ; E, byte bajo de la lista de figuras
	inc hl			;0f84   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;0f85   ; D, byte alto de la lista de figuras
	ex de,hl			;0f86   ; HL pasa a DE: la lista de figuras
	add hl,bc			;0f87   ; HL + BC
	ex de,hl			;0f88   ; HL pasa a DE, y al reves
	ld (hl),d			;0f89   ; guarda D en la lista de figuras
	dec hl			;0f8a   ; HL, al byte de antes de la lista de figuras
	ld (hl),e			;0f8b   ; guarda E en la lista de figuras
	inc hl			;0f8c   ; HL al byte siguiente, para la proxima
	inc hl			;0f8d   ; HL al byte siguiente, para la proxima
	dec a			;0f8e
	jr nz,prepara_los_dibujos_1		;0f8f   ; no: atras, a 0x0F81
	ld hl,01900h		;0f91   ; la lista de figuras
	ld b,0c8h		;0f94   ; 200 vueltas
prepara_los_dibujos_2:
	ld a,(hl)			;0f96   ; lee la lista de figuras
	or a			;0f97   ; la lista de figuras: es cero?
	jr z,prepara_los_dibujos_6		;0f98   ; si: adelante, a 0x0FBB: la lista de figuras
	push bc			;0f9a   ; guarda BC: el bucle lo gasta
	ld c,(hl)			;0f9b   ; C, byte bajo de la lista de figuras
	inc hl			;0f9c   ; HL al byte siguiente de la lista de figuras
	ld b,(hl)			;0f9d   ; B, byte alto de la lista de figuras
	inc hl			;0f9e   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;0f9f   ; E, byte bajo de la lista de figuras
	inc hl			;0fa0   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;0fa1   ; D, byte alto de la lista de figuras
	inc hl			;0fa2   ; HL al byte siguiente de la lista de figuras
	push hl			;0fa3   ; guarda HL: el bucle lo gasta
prepara_los_dibujos_3:
	push bc			;0fa4   ; guarda BC: el bucle lo gasta
	ld b,c			;0fa5   ; la lista de figuras, a B
prepara_los_dibujos_4:
	ld a,(de)			;0fa6   ; lee el byte que toca
	and 07fh		;0fa7   ; la lista de figuras: solo los bits de 0x7F
	cp 040h		;0fa9   ; la lista de figuras: 0x40?
	jr nz,prepara_los_dibujos_5		;0fab   ; no: adelante, a 0x0FB1
	ld a,(de)			;0fad   ; lee el byte que toca
	or 006h		;0fae   ; la lista de figuras, con los bits de 6 puestos
	ld (de),a			;0fb0   ; lo guarda donde apunta DE
prepara_los_dibujos_5:
	inc de			;0fb1   ; DE al byte siguiente, para la proxima
	djnz prepara_los_dibujos_4		;0fb2   ; repite desde 0x0FA6, B vueltas
	pop bc			;0fb4   ; BC otra vez, como en 0x0FA4
	djnz prepara_los_dibujos_3		;0fb5   ; repite desde 0x0FA4, B vueltas
	pop hl			;0fb7   ; HL otra vez: la lista de figuras
	pop bc			;0fb8   ; BC otra vez: la lista de figuras
	djnz prepara_los_dibujos_2		;0fb9   ; repite desde 0x0F96, 200 vueltas
prepara_los_dibujos_6:
	ld hl,01900h		;0fbb   ; la lista de figuras
	ld b,078h		;0fbe   ; 120 vueltas
prepara_los_dibujos_7:
	ld a,(hl)			;0fc0   ; lee la lista de figuras
	or a			;0fc1   ; la lista de figuras: es cero?
	jr z,prepara_los_dibujos_9		;0fc2   ; si: adelante, a 0x0FDA: mitades giradas
	push bc			;0fc4   ; guarda BC mientras llama a da_la_vuelta_a_una_figura
	ld b,(hl)			;0fc5   ; B, de la lista de figuras
	inc hl			;0fc6   ; HL al byte siguiente de la lista de figuras
	ld c,(hl)			;0fc7   ; C, de la lista de figuras
	inc hl			;0fc8   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;0fc9   ; E, byte bajo de la lista de figuras
	inc hl			;0fca   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;0fcb   ; D, byte alto de la lista de figuras
	inc hl			;0fcc   ; HL al byte siguiente de la lista de figuras
	push hl			;0fcd   ; guarda HL mientras llama a da_la_vuelta_a_una_figura
prepara_los_dibujos_8:
	push bc			;0fce   ; guarda BC mientras llama a da_la_vuelta_a_una_figura
	ld a,c			;0fcf   ; la lista de figuras, a A
	call da_la_vuelta_a_una_figura		;0fd0   ; con la tabla de bytes girados
	pop bc			;0fd3   ; BC otra vez, como en 0x0FCE
	djnz prepara_los_dibujos_8		;0fd4   ; repite desde 0x0FCE, B vueltas: con la tabla de bytes girados
	pop hl			;0fd6   ; HL otra vez, como en 0x0FCD
	pop bc			;0fd7   ; BC otra vez, como en 0x0FC4
	djnz prepara_los_dibujos_7		;0fd8   ; repite desde 0x0FC0, 120 vueltas
prepara_los_dibujos_9:
	ret			;0fda   ; fin de prepara_los_dibujos
da_la_vuelta_a_una_figura:		; Con la tabla de bytes girados
	ex af,af'			;0fdb   ; guarda A en el otro juego: mitades giradas
	ld a,(de)			;0fdc   ; lee el byte que toca
	bit 6,a		;0fdd   ; bit 6 de A?
	ld hl,01004h		;0fdf   ; mitades giradas
	jr nz,da_la_vuelta_a_una_figura_1		;0fe2   ; no: adelante, a 0x0FE7
	ld hl,0100ch		;0fe4   ; 0x100C: a lo que se suma
da_la_vuelta_a_una_figura_1:
	and 007h		;0fe7   ; A: solo los bits de 7
	ld c,a			;0fe9
	ld b,000h		;0fea   ; B a cero: solo cuenta C
	add hl,bc			;0fec   ; 0x100C: a lo que se suma + BC
	ld c,(hl)			;0fed   ; C, de 0x100C: a lo que se suma
	ld a,(de)			;0fee   ; lee el byte que toca
	bit 7,a		;0fef   ; bit 7 de A?
	jr z,da_la_vuelta_a_una_figura_2		;0ff1   ; no: adelante, a 0x0FF4
	inc c			;0ff3   ; 0x100C: a lo que se suma + 1
da_la_vuelta_a_una_figura_2:
	and 038h		;0ff4   ; A: solo los bits de 0x38
	jr z,da_la_vuelta_a_una_figura_3		;0ff6   ; si: adelante, a 0x0FFC
	ld a,006h		;0ff8
	or c			;0ffa   ; A, junto con 0x100C: a lo que se suma
	ld c,a			;0ffb
da_la_vuelta_a_una_figura_3:
	ld a,c			;0ffc
	ld (de),a			;0ffd   ; lo guarda donde apunta DE
	inc de			;0ffe   ; DE al byte siguiente, para la proxima
	ex af,af'			;0fff   ; recupera el A guardado
	dec a			;1000
	jr nz,da_la_vuelta_a_una_figura		;1001   ; no: con la tabla de bytes girados
	ret			;1003   ; fin de da_la_vuelta_a_una_figura

; ----------------------------------------------------------------------
; DATOS mitades_giradas: Mitades giradas
;   0x1004..0x1014  (16 bytes)
DATA_mitades_giradas:
	defb 010h,040h,060h,0d0h,0c0h,070h,0a0h,0e0h,010h,050h,090h,080h,020h,030h,0a0h,0e0h	; 1004  .@`..p...P.. 0..

; ======================================================================
; CODIGO 0x1014..0x105d  (73 bytes)
; ======================================================================


ensenia_el_marcador:		; Puntos y colores, con las repeticiones apretadas
	di			;1014   ; sin interrupciones mientras: puntos y colores
	ld hl,00000h		;1015
	call 0c453h		;1018
	ld hl,0105dh		;101b   ; puntos y colores, con cuenta los que se repiten
ensenia_el_marcador_1:
	ld a,(hl)			;101e   ; lee puntos y colores, con cuenta los que se repiten
	cp 024h		;101f   ; puntos y colores, con cuenta los que se repiten: 0x24?
	jr z,ensenia_el_marcador_2		;1021   ; si: adelante, a 0x1028
	out (098h),a		;1023   ; a la VRAM
	inc hl			;1025   ; HL al byte siguiente de puntos y colores
	jr ensenia_el_marcador_1		;1026   ; atras, a 0x101E: a la VRAM
ensenia_el_marcador_2:
	inc hl			;1028   ; HL al byte siguiente de puntos y colores
	ld a,(hl)			;1029   ; lee puntos y colores, con cuenta los que se repiten
	inc hl			;102a   ; HL al byte siguiente de puntos y colores
	or a			;102b   ; puntos y colores, con cuenta los que se repiten: es cero?
	jr z,ensenia_el_marcador_4		;102c   ; si: adelante, a 0x1038
	ld b,a			;102e   ; puntos y colores, con cuenta los que se repiten, a B
	ld a,(hl)			;102f   ; lee puntos y colores, con cuenta los que se repiten
	inc hl			;1030   ; HL al byte siguiente de puntos y colores
ensenia_el_marcador_3:
	out (098h),a		;1031   ; a la VRAM
	nop			;1033
	djnz ensenia_el_marcador_3		;1034   ; repite desde 0x1031, B vueltas: a la VRAM
	jr ensenia_el_marcador_1		;1036   ; atras, a 0x101E: a la VRAM
ensenia_el_marcador_4:
	push hl			;1038   ; guarda HL: hace falta para otra cosa
	ld hl,02000h		;1039
	call 0c453h		;103c
	pop hl			;103f   ; HL otra vez, como en 0x1038
ensenia_el_marcador_5:
	ld a,(hl)			;1040   ; lee el byte que toca
	inc hl			;1041   ; HL al byte siguiente, para la proxima
	cp 024h		;1042   ; 0x24?
	jr z,ensenia_el_marcador_6		;1044   ; si: adelante, a 0x104A
	ld c,001h		;1046
	jr ensenia_el_marcador_7		;1048   ; adelante, a 0x1051: 8 vueltas
ensenia_el_marcador_6:
	ld a,(hl)			;104a   ; lee el byte que toca
	inc hl			;104b   ; HL al byte siguiente, para la proxima
	or a			;104c   ; A es cero?
	ret z			;104d   ; sale de ensenia_el_marcador si es cero
	ld c,a			;104e
	ld a,(hl)			;104f   ; lee el byte que toca
	inc hl			;1050   ; HL al byte siguiente, para la proxima
ensenia_el_marcador_7:
	ld b,008h		;1051   ; 8 vueltas
ensenia_el_marcador_8:
	out (098h),a		;1053   ; a la VRAM
	nop			;1055
	djnz ensenia_el_marcador_8		;1056   ; repite desde 0x1053, 8 vueltas: a la VRAM
	dec c			;1058
	jr nz,ensenia_el_marcador_7		;1059   ; no: atras, a 0x1051: 8 vueltas
	jr ensenia_el_marcador_5		;105b   ; atras, a 0x1040

; ----------------------------------------------------------------------
; DATOS marcador_apretado: Puntos y colores, con cuenta los que se repiten;
;   luego es bufer
;   0x105d..0x1900  (2211 bytes)
DATA_marcador_apretado:
	defb 024h,0c4h,000h,002h,024h,011h,000h,001h,003h,01ch,02fh,053h,0a1h,040h,0a1h,0aah	; 105d  $...$...../S.@..
	defb 055h,024h,02bh,000h,004h,024h,004h,000h,007h,00fh,01ch,030h,068h,0d1h,0a3h,046h	; 106d  U$+..$.....0h..F
	defb 000h,003h,09fh,0f0h,0a4h,050h,0aah,055h,024h,020h,000h,040h,024h,00bh,000h,004h	; 107d  .....P.U$ .@$...
	defb 024h,004h,000h,080h,0c0h,078h,0e5h,083h,043h,087h,000h,0c0h,0f8h,05eh,009h,006h	; 108d  $....x..C....^..
	defb 0aah,055h,024h,027h,000h,004h,024h,005h,000h,001h,003h,00eh,01dh,030h,060h,0c1h	; 109d  .U$'..$......0`.
	defb 082h,084h,009h,012h,00fh,03ah,054h,0a8h,040h,080h,0aah,055h,024h,026h,000h,001h	; 10ad  .....:T.@..U$&..
	defb 003h,006h,01dh,031h,062h,0c5h,08bh,017h,02eh,05fh,080h,09fh,020h,07fh,080h,0ffh	; 10bd  ...1b...._.. ...
	defb 000h,0c0h,0f0h,03bh,00dh,00ah,014h,0aah,055h,024h,025h,000h,0f0h,0a0h,040h,080h	; 10cd  ...;....U$%...@.
	defb 000h,000h,070h,0e9h,085h,003h,006h,0f4h,00ch,0d8h,010h,0b0h,060h,060h,0c0h,001h	; 10dd  ..p.........``..
	defb 0f2h,0bch,047h,081h,001h,0aah,055h,024h,025h,000h,00fh,018h,010h,031h,061h,042h	; 10ed  ..G...U$%....1aB
	defb 0c3h,087h,006h,00dh,00ah,01ah,014h,034h,028h,068h,068h,0d0h,0d0h,080h,067h,01dh	; 10fd  .......4(hh...g.
	defb 06ah,0d0h,020h,0aah,055h,024h,025h,000h,080h,080h,080h,000h,03eh,0f1h,080h,042h	; 110d  j. .U$%.....>..B
	defb 085h,005h,00bh,013h,017h,027h,02fh,04eh,05eh,09ch,0bch,000h,0e7h,078h,01dh,006h	; 111d  .....'/N^....x..
	defb 003h,0aah,055h,024h,022h,000h,008h,000h,000h,080h,000h,000h,000h,001h,081h,0c3h	; 112d  ..U$"...........
	defb 0e3h,0feh,0c6h,0c4h,08ch,08ch,018h,018h,030h,030h,060h,060h,000h,03ch,0efh,051h	; 113d  ........00``.<.Q
	defb 0a0h,000h,0aah,055h,024h,027h,000h,03fh,0f0h,0c3h,085h,009h,013h,023h,044h,0ffh	; 114d  ...U$'.?.....#D.
	defb 054h,024h,004h,000h,070h,080h,080h,000h,000h,020h,08eh,0d3h,021h,0aah,055h,024h	; 115d  T$..p.... ..!.U$
	defb 022h,000h,007h,00eh,008h,018h,018h,0f0h,031h,0e1h,0e2h,0c2h,0c4h,084h,088h,009h	; 116d  ".......1.......
	defb 010h,011h,022h,021h,042h,045h,082h,085h,000h,007h,03ah,0d4h,021h,0c0h,0aah,055h	; 117d  .."!BE....:.!..U
	defb 024h,020h,000h,01fh,015h,02ah,0a5h,04bh,054h,0a8h,098h,02fh,057h,02fh,05ch,0bch	; 118d  $ ...*.KT../W/\.
	defb 058h,0b8h,070h,0b0h,070h,0f1h,061h,0e3h,0e3h,0e3h,0e1h,000h,0e0h,0bch,00fh,003h	; 119d  X.p.p.a.........
	defb 000h,0aah,055h,024h,020h,000h,0ffh,044h,0a9h,053h,0ebh,077h,07fh,0ffh,0f3h,0e1h	; 11ad  ..U$ ..D.S.w....
	defb 0c0h,0c0h,040h,000h,000h,000h,040h,0c0h,080h,080h,080h,0c0h,0c0h,0e0h,000h,00fh	; 11bd  ..@...@.........
	defb 03ah,054h,0a0h,0d0h,0aah,055h,024h,020h,000h,0ffh,022h,095h,0cah,0d7h,0eeh,0feh	; 11cd  :T...U$ ..".....
	defb 0ffh,0cfh,087h,003h,003h,002h,000h,000h,000h,002h,003h,001h,001h,001h,003h,003h	; 11dd  ................
	defb 007h,000h,080h,0e3h,035h,01ah,004h,0aah,055h,024h,020h,000h,0f8h,0a8h,054h,0a5h	; 11ed  ....5...U$ ...T.
	defb 0d2h,02ah,015h,019h,0f4h,0eah,0f4h,03ah,03dh,01ah,01dh,00eh,00dh,00eh,08fh,086h	; 11fd  .*.....:=.......
	defb 0c7h,0c7h,0c7h,087h,000h,0feh,0a7h,001h,000h,000h,0aah,055h,024h,022h,000h,0e0h	; 120d  ...........U$"..
	defb 070h,010h,018h,018h,00fh,08ch,087h,047h,043h,023h,021h,011h,090h,008h,088h,044h	; 121d  p......GC#!....D
	defb 084h,042h,0a2h,041h,0a1h,000h,010h,081h,0c7h,0eah,054h,0aah,055h,024h,027h,000h	; 122d  .B.A......T.U$'.
	defb 0fch,00fh,0c3h,0a1h,090h,0c8h,0c4h,022h,0ffh,02ah,024h,004h,000h,00eh,001h,001h	; 123d  .......".*$.....
	defb 000h,002h,0f9h,04eh,003h,041h,0aah,055h,024h,022h,000h,010h,000h,000h,001h,000h	; 124d  ...N.A.U$"......
	defb 000h,000h,080h,081h,0c3h,0c7h,07fh,063h,023h,031h,031h,018h,018h,00ch,00ch,006h	; 125d  .......c#11.....
	defb 006h,007h,07ah,0d4h,0a1h,050h,0aah,0aeh,055h,024h,025h,000h,001h,001h,001h,000h	; 126d  ..z..P..U$%.....
	defb 07ch,08fh,001h,042h,0a1h,0a0h,0d0h,0c8h,0e8h,0e4h,0f4h,072h,07ah,039h,03dh,0e0h	; 127d  |..B.......rz9=.
	defb 0b9h,00eh,003h,045h,000h,0aah,055h,024h,025h,000h,0f0h,018h,008h,08ch,086h,042h	; 128d  ...E..U$%......B
	defb 0c3h,0e1h,060h,0b0h,050h,058h,028h,02ch,014h,016h,016h,00bh,00bh,003h,0cdh,03ah	; 129d  ..`.PX(,.......:
	defb 054h,0a0h,040h,0aah,055h,024h,025h,000h,00fh,005h,002h,001h,000h,000h,00eh,097h	; 12ad  T.@.U$%.........
	defb 0a1h,0c0h,060h,02fh,030h,01bh,008h,00dh,006h,006h,003h,0f0h,01ch,006h,003h,001h	; 12bd  ..`/0...........
	defb 000h,0aah,055h,024h,026h,000h,080h,0c0h,060h,0b8h,08ch,046h,0a3h,0d1h,0e8h,074h	; 12cd  ..U$&...`..F...t
	defb 0fah,001h,0f9h,004h,0feh,001h,0ffh,000h,000h,040h,01fh,06bh,090h,040h,0aah,055h	; 12dd  .........@.k.@.U
	defb 024h,027h,000h,020h,024h,005h,000h,080h,0c0h,070h,0b8h,00ch,006h,083h,041h,021h	; 12ed  $'. $....p....A!
	defb 090h,048h,000h,003h,00dh,0d2h,064h,01ah,0aah,055h,024h,020h,000h,002h,024h,00bh	; 12fd  .H....d..U$ ..$.
	defb 000h,020h,024h,004h,000h,001h,003h,01eh,0a7h,0c1h,0c2h,0e1h,000h,0c1h,076h,019h	; 130d  . $...........v.
	defb 00eh,002h,0aah,055h,024h,02bh,000h,020h,024h,004h,000h,0e0h,0f0h,038h,00ch,016h	; 131d  ...U$+. $....8..
	defb 08bh,0c5h,062h,07fh,0d1h,0a0h,000h,080h,000h,0aah,055h,024h,024h,000h,040h,024h	; 132d  ..b.......U$$.@$
	defb 011h,000h,080h,0c0h,000h,0c0h,063h,034h,018h,004h,0aah,055h,024h,0ffh,000h,024h	; 133d  ......c4...U$..$
	defb 0ffh,000h,024h,0ffh,000h,024h,0ffh,000h,024h,0ffh,000h,024h,0ffh,000h,024h,0ffh	; 134d  ..$..$..$..$..$.
	defb 000h,024h,0ffh,000h,024h,0ffh,000h,024h,00dh,000h,001h,03ch,047h,007h,003h,000h	; 135d  .$..$..$...<G...
	defb 001h,007h,000h,000h,000h,003h,002h,007h,00eh,008h,008h,008h,004h,000h,000h,000h	; 136d  ................
	defb 006h,024h,01eh,000h,001h,035h,016h,00bh,003h,000h,000h,000h,003h,008h,000h,011h	; 137d  .$...5..........
	defb 09fh,07dh,0f6h,08dh,0fah,017h,0c7h,07fh,09bh,08fh,0f7h,0ffh,0abh,003h,000h,03ch	; 138d  .}.............<
	defb 066h,042h,042h,042h,0e7h,0e7h,0e7h,07eh,03ch,024h,01ch,000h,080h,061h,0dfh,0f9h	; 139d  fBBB...~<$...a..
	defb 0f6h,063h,00fh,098h,070h,031h,0d7h,0ffh,07fh,08ah,001h,0ebh,05fh,0ffh,0ffh,0feh	; 13ad  .c..p1......_...
	defb 0ffh,0fah,05dh,0ffh,0ffh,0bah,055h,00ah,007h,003h,018h,00bh,064h,024h,01fh,000h	; 13bd  ..]...U.....d$..
	defb 00fh,0ffh,0cfh,09fh,07fh,0ffh,09fh,017h,07dh,0feh,0ffh,0ffh,0ffh,0bfh,057h,0abh	; 13cd  ........}.....W.
	defb 0f7h,0ffh,07fh,0eah,0c5h,0aah,055h,0aah,0ddh,0bah,070h,0cah,091h,02eh,000h,040h	; 13dd  ......U...p....@
	defb 003h,024h,020h,000h,0f0h,0f8h,0beh,0dfh,0feh,0ffh,0ffh,0ffh,0bfh,0f5h,0aah,0cdh	; 13ed  .$ .............
	defb 0fah,0fdh,0afh,045h,088h,054h,0aah,054h,0e8h,051h,0a0h,040h,038h,04ch,011h,0c3h	; 13fd  ...E.T.T.Q.@8L..
	defb 083h,037h,067h,0c7h,007h,007h,002h,001h,024h,01bh,000h,003h,007h,00fh,01bh,077h	; 140d  .7g.....$......w
	defb 0f6h,0fch,0f9h,0f1h,0e1h,0d0h,0a0h,000h,0b0h,0f5h,0a8h,040h,021h,061h,063h,0e7h	; 141d  ...........@!ac.
	defb 08fh,08fh,01fh,03fh,07eh,0deh,0feh,0feh,07ch,0fch,0f8h,0f8h,0f0h,0e0h,080h,024h	; 142d  ...?~...|......$
	defb 01ah,000h,001h,07fh,024h,004h,0ffh,08dh,036h,067h,063h,02fh,0efh,0f7h,0f3h,0f5h	; 143d  ....$...6gc/....
	defb 0b7h,077h,0e3h,0c3h,0d1h,0c8h,080h,095h,02bh,027h,02fh,027h,027h,057h,01bh,053h	; 144d  .w......+'/''W.S
	defb 039h,07ch,076h,03fh,03ah,01dh,007h,024h,01ah,000h,01dh,0feh,0efh,0f3h,0ffh,0ffh	; 145d  9|v?:..$........
	defb 0e6h,0f2h,08dh,027h,087h,083h,0f3h,0feh,0ffh,0ffh,0f9h,0e6h,0c0h,0e4h,0f8h,003h	; 146d  ...'............
	defb 003h,0ebh,0f7h,0abh,0c1h,0e1h,0f0h,0f8h,0f4h,0f0h,0e4h,008h,0d8h,0f0h,0c1h,024h	; 147d  ...............$
	defb 01ch,000h,0e0h,048h,0d0h,0d8h,0e8h,0ech,07dh,05ah,0e8h,0f9h,0e0h,080h,028h,000h	; 148d  ...H....}Z....(.
	defb 080h,00fh,01fh,04fh,02dh,091h,0c8h,0e7h,0f3h,0fdh,0f9h,0f9h,0fbh,0f3h,027h,045h	; 149d  ...O-.........'E
	defb 00ah,000h,001h,05fh,0bfh,07fh,0bfh,005h,024h,019h,000h,001h,024h,005h,002h,001h	; 14ad  ..._....$...$...
	defb 000h,080h,080h,024h,007h,000h,0c0h,0e0h,0e0h,0f0h,0f8h,03ch,0ceh,0e1h,0f0h,0f5h	; 14bd  ...$.......<....
	defb 052h,097h,0ebh,017h,02fh,05fh,024h,005h,0ffh,075h,002h,024h,018h,000h,0ffh,000h	; 14cd  R.../_$..u.$....
	defb 0ffh,0ffh,0ffh,000h,0ffh,024h,00fh,000h,001h,003h,007h,0a7h,079h,07eh,0bfh,0dfh	; 14dd  .....$......y~..
	defb 0efh,0ffh,0ffh,0ffh,0feh,0f2h,0f6h,0feh,0f0h,07ch,024h,018h,000h,0ffh,000h,0ffh	; 14ed  .........|$.....
	defb 0ffh,0ffh,000h,0ffh,024h,008h,000h,001h,00eh,01eh,023h,060h,086h,03fh,0f9h,0ffh	; 14fd  ....$.....#`.?..
	defb 0f7h,0a7h,04fh,09fh,05fh,09fh,03fh,03fh,03fh,07fh,024h,004h,0ffh,07fh,03eh,024h	; 150d  ..O._.???.$...>$
	defb 018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,024h,008h,000h,0d8h,08ch,0e6h,03dh	; 151d  .........$.....=
	defb 084h,099h,04fh,087h,024h,005h,0ffh,0fdh,0a2h,050h,0feh,024h,006h,0ffh,0cfh,01eh	; 152d  ..O.$....P.$....
	defb 024h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,024h,00bh,000h,0f0h,07eh,024h	; 153d  $.........$...~$
	defb 005h,0ffh,0bfh,07fh,0feh,0f5h,0a0h,000h,08ah,055h,00fh,08fh,0cfh,0cfh,08fh,085h	; 154d  .........U......
	defb 02ah,024h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,024h,00eh,000h,080h,0c0h	; 155d  *$.........$....
	defb 0c0h,0c0h,088h,014h,002h,06dh,094h,000h,000h,01fh,03fh,09fh,09ah,0d9h,082h,000h	; 156d  .....m....?.....
	defb 080h,024h,018h,000h,0ffh,024h,005h,000h,0ffh,024h,00dh,000h,001h,003h,001h,024h	; 157d  .$...$...$.....$
	defb 004h,000h,00eh,045h,00bh,017h,0fah,0f4h,0b9h,055h,020h,040h,007h,07fh,010h,024h	; 158d  ...E.....U @...$
	defb 018h,000h,0ffh,024h,005h,000h,0ffh,024h,015h,000h,051h,0aah,075h,03fh,07fh,02ah	; 159d  ...$...$..Q.u?.*
	defb 055h,00ah,090h,0e8h,0e0h,024h,019h,000h,0ffh,024h,005h,000h,0ffh,024h,015h,000h	; 15ad  U....$...$...$..
	defb 040h,0b4h,07ah,0b8h,05dh,088h,044h,08ah,05ch,008h,010h,024h,01ah,000h,024h,005h	; 15bd  @.z.].D.\..$..$.
	defb 080h,024h,016h,000h,001h,007h,061h,03bh,03dh,0bfh,017h,013h,001h,080h,024h,017h	; 15cd  .$....a;=.....$.
	defb 000h,002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h,050h,058h,02ch,017h,00bh	; 15dd  ..........8PX,..
	defb 004h,003h,024h,00dh,000h,00ah,041h,0f8h,0fch,0fch,0fdh,0fch,0f8h,0f2h,044h,000h	; 15ed  ..$...A.......D.
	defb 005h,024h,015h,000h,0f0h,044h,0fch,00ch,074h,014h,024h,005h,004h,00ch,008h,018h	; 15fd  .$...D..t.$.....
	defb 030h,0e0h,040h,024h,00eh,000h,082h,0edh,0e5h,050h,073h,079h,07ah,070h,0aah,010h	; 160d  0.@$.....Psyzp..
	defb 0a0h,040h,024h,016h,000h,002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h,050h	; 161d  .@$...........8P
	defb 058h,02ch,017h,00bh,004h,003h,024h,00ch,000h,00fh,0c4h,041h,00ah,05dh,0b8h,0d1h	; 162d  X,....$....A.]..
	defb 080h,032h,024h,019h,000h,0f0h,044h,0fch,00ch,074h,014h,024h,005h,004h,00ch,008h	; 163d  .2$...D..t.$....
	defb 018h,030h,0e0h,040h,024h,00eh,000h,040h,0f8h,0fah,05fh,0aah,0d5h,02eh,01dh,001h	; 164d  .0.@$..@.._.....
	defb 001h,00ah,024h,017h,000h,002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h,050h	; 165d  ..$...........8P
	defb 058h,02ch,017h,00bh,004h,003h,024h,00fh,000h,080h,040h,0e0h,060h,068h,060h,0e8h	; 166d  X,....$...@.`h`.
	defb 050h,020h,080h,024h,015h,000h,0f0h,044h,0fch,00ch,074h,014h,024h,005h,004h,00ch	; 167d  P .$...D..t.$...
	defb 008h,018h,030h,0e0h,040h,024h,047h,000h,002h,003h,002h,024h,075h,000h,001h,003h	; 168d  ..0.@$G....$u...
	defb 000h,004h,006h,000h,003h,002h,002h,001h,003h,002h,001h,024h,005h,000h,003h,003h	; 169d  ...........$....
	defb 000h,024h,005h,003h,005h,00fh,024h,019h,000h,001h,003h,002h,003h,001h,000h,000h	; 16ad  .$....$.........
	defb 038h,073h,02fh,00fh,087h,001h,00fh,004h,081h,000h,001h,004h,00dh,006h,002h,000h	; 16bd  8s/.............
	defb 01ch,038h,078h,070h,0e0h,0c0h,024h,004h,000h,080h,000h,000h,080h,000h,080h,024h	; 16cd  .8xp..$........$
	defb 019h,000h,0c0h,0e0h,0a0h,0e0h,0c0h,080h,000h,08eh,0e7h,07ah,0f8h,0f1h,0c0h,0f8h	; 16dd  ...........z....
	defb 010h,0c1h,000h,0c0h,010h,0d8h,010h,0a0h,008h,01ch,01ch,00ch,00ch,00eh,004h,001h	; 16ed  ................
	defb 003h,000h,000h,001h,024h,004h,000h,001h,024h,024h,000h,080h,0c0h,000h,010h,070h	; 16fd  ....$...$$.....p
	defb 000h,030h,020h,000h,060h,0a0h,080h,024h,009h,000h,080h,0c0h,0c0h,040h,020h,0e0h	; 170d  .0 .`..$.....@ .
	defb 0f0h,024h,040h,000h,024h,000h,024h,018h,011h,0f1h,0f1h,041h,0c1h,024h,004h,011h	; 171d  .$@.$.$....A.$..
	defb 0f1h,0f1h,041h,0c1h,024h,004h,011h,081h,0f1h,041h,0c1h,024h,004h,011h,081h,041h	; 172d  ..A.$....A.$...A
	defb 041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h	; 173d  A.$..AAA.$..AAA.
	defb 024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h	; 174d  $..AAA.$..AAA.$.
	defb 011h,081h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h	; 175d  ..AA.$..AAA.$..A
	defb 041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h	; 176d  AA.$..AAA.$..AAA
	defb 0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h	; 177d  .$..AAA.$..AAA.$
	defb 004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h	; 178d  ..AAA.$..AAA.$..
	defb 081h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h	; 179d  .AA.$..AAA.$..AA
	defb 041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h,024h,004h,011h,041h,041h,041h,0c1h	; 17ad  A.$..AAA.$..AAA.
	defb 024h,004h,011h,081h,041h,041h,0c1h,024h,004h,011h,081h,0f1h,041h,0c1h,024h,004h	; 17bd  $...AA.$....A.$.
	defb 011h,0f1h,0f1h,041h,0c1h,024h,004h,011h,0f1h,0f1h,041h,0c1h,024h,0ffh,011h,024h	; 17cd  ...A.$....A.$..$
	defb 01fh,011h,0e1h,024h,005h,0f1h,011h,011h,0e1h,0a1h,0f1h,0a1h,0f1h,0c1h,011h,011h	; 17dd  ...$............
	defb 0e1h,024h,005h,0a1h,011h,011h,0e1h,024h,005h,0a1h,011h,011h,0e1h,024h,004h,0a1h	; 17ed  .$.....$.....$..
	defb 0f1h,011h,011h,0e1h,0a1h,0a1h,0f1h,0f1h,0f1h,011h,011h,0e1h,0a1h,0f1h,0f1h,0f1h	; 17fd  ................
	defb 0e1h,011h,011h,0e1h,0a1h,024h,004h,0f1h,011h,011h,0e1h,0a1h,0f1h,0f1h,0f1h,0e1h	; 180d  .....$..........
	defb 011h,011h,0f1h,0f1h,0e1h,0f1h,0e1h,0e1h,011h,011h,0f1h,0f1h,0e1h,0f1h,0e1h,0e1h	; 181d  ................
	defb 011h,011h,0f1h,0f1h,0e1h,0f1h,0f1h,0f1h,011h,011h,0f1h,0f1h,0e1h,0f1h,0f1h,0f1h	; 182d  ................
	defb 011h,011h,0f1h,0f1h,0e1h,0f1h,0f1h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h,0e1h,071h	; 183d  .......q.......q
	defb 011h,011h,0f1h,0f1h,0e1h,0e1h,071h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h,071h,071h	; 184d  ......qq......qq
	defb 011h,011h,0f1h,0f1h,0e1h,0e1h,071h,071h,011h,011h,024h,004h,0e1h,0f1h,0e1h,011h	; 185d  ......qq..$.....
	defb 011h,071h,071h,071h,0e1h,0f1h,0e1h,011h,011h,071h,071h,071h,0e1h,071h,071h,011h	; 186d  .qqq.....qqq.qq.
	defb 011h,071h,071h,071h,0e1h,071h,071h,011h,011h,071h,071h,071h,0e1h,071h,071h,011h	; 187d  .qqq.qq..qqq.qq.
	defb 011h,071h,071h,071h,0e1h,071h,071h,011h,011h,071h,071h,071h,0e1h,0f1h,0f1h,011h	; 188d  .qqq.qq..qqq....
	defb 011h,024h,004h,0e1h,0f1h,0f1h,011h,011h,0f1h,024h,004h,041h,0a1h,011h,011h,0f1h	; 189d  .$.......$.A....
	defb 024h,005h,041h,011h,011h,0f1h,024h,005h,041h,011h,011h,0f1h,024h,005h,041h,011h	; 18ad  $.A...$.A...$.A.
	defb 011h,0f1h,024h,005h,041h,011h,011h,0f1h,0f1h,0a1h,041h,041h,0f1h,024h,000h,000h	; 18bd  ..$.A.....AA.$..
	defb 0b3h,073h,0f3h,00bh,08bh,04bh,0cbh,02bh,0abh,06bh,0ebh,01bh,09bh,05bh,0dbh,03bh	; 18cd  .s...K.+.k...[.;
	defb 0bbh,07bh,0fbh,007h,087h,047h,0c7h,027h,0a7h,067h,0e7h,017h,097h,057h,0d7h,037h	; 18dd  .{...G.'.g...W.7
	defb 0b7h,077h,0f7h,00fh,08fh,04fh,0cfh,02fh,0afh,06fh,0efh,01fh,09fh,05fh,0dfh,03fh	; 18ed  .w...O./.o..._.?
	defb 0bfh,07fh,0ffh	; 18fd

; ----------------------------------------------------------------------
; DATOS lista_de_figuras: Filas, ancho y donde esta cada una
;   0x1900..0x1d45  (1093 bytes)
DATA_lista_de_figuras:
	defb 004h,004h,000h,000h,005h,004h,0d0h,000h,005h,004h,0b4h,001h,005h,004h,0d8h,002h	; 1900  ................
	defb 004h,004h,0bch,003h,005h,004h,0bch,004h,005h,004h,0c0h,005h,005h,004h,0e4h,006h	; 1910  ................
	defb 004h,004h,0e8h,007h,005h,004h,0d0h,008h,005h,004h,0d4h,009h,005h,004h,0d8h,00ah	; 1920  ................
	defb 004h,004h,0d4h,00bh,004h,004h,0c4h,00ch,004h,001h,0b4h,00dh,004h,001h,0f8h,00dh	; 1930  ................
	defb 004h,001h,03ch,00eh,004h,001h,060h,00eh,004h,002h,084h,00eh,004h,002h,0cch,00eh	; 1940  ..<...`.........
	defb 004h,002h,054h,00fh,004h,002h,09ch,00fh,003h,003h,0e4h,00fh,003h,002h,055h,010h	; 1950  ..T...........U.
	defb 003h,002h,0abh,010h,003h,002h,011h,011h,003h,003h,057h,011h,003h,002h,0c8h,011h	; 1960  ..........W.....
	defb 003h,002h,02eh,012h,003h,002h,094h,012h,003h,003h,0dah,012h,003h,002h,05bh,013h	; 1970  ..............[.
	defb 003h,002h,0c1h,013h,003h,002h,027h,014h,004h,004h,06dh,014h,004h,003h,05dh,015h	; 1980  ......'...m...].
	defb 004h,002h,011h,016h,004h,002h,079h,016h,004h,004h,0b1h,016h,004h,003h,089h,017h	; 1990  ......y.........
	defb 004h,002h,045h,018h,004h,002h,0adh,018h,004h,004h,005h,019h,004h,003h,0edh,019h	; 19a0  ..E.............
	defb 004h,002h,0a9h,01ah,004h,002h,011h,01bh,004h,004h,079h,01bh,004h,003h,089h,01ch	; 19b0  ..........y.....
	defb 004h,002h,045h,01dh,004h,002h,08dh,01dh,004h,004h,0d5h,01dh,004h,003h,0adh,01eh	; 19c0  ..E.............
	defb 004h,002h,071h,01fh,004h,002h,0b9h,01fh,004h,004h,001h,020h,004h,003h,009h,021h	; 19d0  ..q........ ...!
	defb 004h,002h,0d5h,021h,004h,002h,01dh,022h,004h,004h,065h,022h,004h,003h,04dh,023h	; 19e0  ...!..."..e"..M#
	defb 004h,002h,009h,024h,004h,002h,051h,024h,004h,004h,099h,024h,004h,003h,069h,025h	; 19f0  ...$..Q$...$..i%
	defb 004h,002h,005h,026h,004h,002h,05dh,026h,004h,004h,0a5h,026h,004h,003h,095h,027h	; 1a00  ...&..]&...&...'
	defb 004h,002h,031h,028h,004h,002h,089h,028h,004h,004h,0d1h,028h,004h,003h,0b9h,029h	; 1a10  ..1(...(...(...)
	defb 004h,002h,03dh,02ah,004h,002h,095h,02ah,005h,00bh,0ddh,02ah,005h,007h,0b4h,02dh	; 1a20  ..=*...*...*...-
	defb 005h,005h,077h,02fh,005h,004h,078h,030h,005h,00bh,0f4h,030h,005h,007h,06bh,033h	; 1a30  ..w/..x0...0..k3
	defb 005h,005h,0f6h,034h,005h,004h,0dfh,035h,005h,00bh,05bh,036h,005h,007h,052h,038h	; 1a40  ...4...5..[6..R8
	defb 005h,005h,095h,039h,005h,004h,056h,03ah,005h,00bh,0cah,03ah,005h,007h,0f9h,03ch	; 1a50  ...9..V:...:...<
	defb 005h,005h,07ch,03eh,005h,004h,05dh,03fh,005h,00bh,0c9h,03fh,005h,007h,028h,042h	; 1a60  ..|>..]?...?..(B
	defb 005h,005h,093h,043h,005h,004h,074h,044h,005h,00bh,0f8h,044h,005h,007h,077h,046h	; 1a70  ...C..tD...D..wF
	defb 005h,005h,062h,047h,005h,004h,0fbh,047h,005h,006h,04fh,048h,005h,004h,03dh,049h	; 1a80  ..bG...G..OH..=I
	defb 005h,003h,0d1h,049h,005h,002h,030h,04ah,005h,006h,082h,04ah,005h,004h,030h,04ch	; 1a90  ...I..0J...J..0L
	defb 005h,003h,044h,04dh,005h,002h,0d3h,04dh,005h,00bh,01dh,04eh,005h,007h,01ch,050h	; 1aa0  ..DM...M...N...P
	defb 005h,005h,02fh,051h,005h,004h,0f8h,051h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ab0  ../Q...Q........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ac0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ad0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ae0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1af0  ................
	defb 080h,000h,000h,000h,047h,0c7h,0c7h,000h,047h,0c7h,0c7h,000h,080h,000h,000h,000h	; 1b00  ....G...G.......
	defb 0f0h,000h,0e0h,000h,0c0h,00bh,0e0h,003h,0f0h,001h,0fch,000h,0feh,000h,0ffh,000h	; 1b10  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h,0f0h,001h,0e0h,007h,0c0h,00eh	; 1b20  ................
	defb 0c0h,00fh,0c0h,00ch,0e0h,001h,0f0h,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1b30  ................
	defb 0fch,000h,0f8h,000h,0f0h,003h,0e0h,007h,0c0h,00fh,0c0h,00fh,0e0h,007h,0e0h,001h	; 1b40  ................
	defb 007h,01fh,07fh,0efh,081h,00eh,01fh,036h,078h,063h,0f4h,06bh,0d3h,0ach,070h,060h	; 1b50  .......6xc.k..p`
	defb 000h,070h,000h,0ffh,000h,0c0h,000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1b60  .p......?.......
	defb 00fh,000h,007h,0e0h,00fh,0c0h,007h,0e0h,003h,0f0h,003h,0f0h,007h,0e0h,007h,080h	; 1b70  ................
	defb 0e0h,0f8h,0feh,0f7h,081h,070h,0f8h,0ech,01eh,0c6h,02fh,0d6h,0cbh,035h,00eh,006h	; 1b80  .....p..../..5..
	defb 000h,00eh,000h,0fdh,000h,003h,000h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1b90  ................
	defb 00fh,000h,007h,000h,00bh,0d0h,007h,0c0h,00fh,080h,03fh,000h,07fh,000h,0ffh,000h	; 1ba0  ..........?.....
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,080h,00fh,080h,007h,0e0h,003h,070h	; 1bb0  ....?.?........p
	defb 003h,0f0h,003h,030h,007h,080h,00fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1bc0  ...0............
	defb 080h,000h,000h,000h,000h,047h,047h,000h,047h,0c7h,0c7h,000h,080h,047h,047h,000h	; 1bd0  .....GG.G....GG.
	defb 080h,080h,080h,080h,0fch,000h,0f8h,000h,0f0h,002h,0f8h,000h,0fch,000h,0ffh,000h	; 1be0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h	; 1bf0  ................
	defb 0f8h,001h,0f0h,003h,0f0h,003h,0f0h,003h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h	; 1c00  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,003h,0f0h,003h	; 1c10  ................
	defb 0f8h,001h,0f8h,000h,000h,001h,000h,007h,000h,0dfh,000h,0fbh,000h,060h,000h,003h	; 1c20  .............`..
	defb 080h,007h,0c0h,00dh,080h,01eh,080h,018h,000h,03dh,000h,01ah,000h,074h,000h,06bh	; 1c30  .........=...t.k
	defb 000h,0dch,000h,098h,000h,0dch,000h,03fh,000h,070h,000h,000h,08fh,000h,0ffh,000h	; 1c40  .......?.p......
	defb 0ffh,000h,0ffh,000h,003h,000h,001h,038h,003h,0f0h,001h,0f8h,000h,0fch,000h,0fch	; 1c50  .......8........
	defb 001h,0f8h,001h,060h,0f8h,0feh,0ffh,0fdh,060h,09ch,0feh,0bbh,007h,0f1h,00bh,0f5h	; 1c60  ...`....`.......
	defb 0f2h,00dh,003h,001h,000h,003h,000h,0ffh,000h,000h,000h,000h,0ffh,000h,0ffh,000h	; 1c70  ................
	defb 0ffh,000h,0ffh,000h,003h,000h,001h,000h,002h,0b4h,001h,0f0h,003h,060h,00fh,000h	; 1c80  .............`..
	defb 01fh,000h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,080h,007h,0e0h,003h,060h	; 1c90  ..?............`
	defb 001h,0b8h,000h,09ch,000h,0bch,000h,04ch,001h,0e0h,003h,000h,01fh,000h,0ffh,000h	; 1ca0  .......L........
	defb 0ffh,000h,0ffh,000h,080h,000h,000h,000h,000h,047h,047h,000h,047h,0c7h,0c7h,000h	; 1cb0  .........GG.G...
	defb 000h,047h,047h,000h,080h,000h,000h,000h,0ffh,000h,0feh,000h,0fch,000h,0feh,000h	; 1cc0  .GG.............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1cd0  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0ffh,000h	; 1ce0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 1cf0  ................
	defb 0fch,000h,0fch,000h,0feh,000h,0feh,000h,000h,000h,000h,001h,000h,0b7h,000h,03eh	; 1d00  ...............>
	defb 000h,018h,0c0h,000h,0e0h,001h,0f0h,003h,0e0h,007h,0e0h,006h,0c0h,00fh,0c0h,006h	; 1d10  ................
	defb 080h,01dh,000h,01ah,000h,077h,000h,0e6h,000h,0f7h,000h,0cfh,000h,01ch,000h,000h	; 1d20  .....w..........
	defb 0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,000h,080h,00eh,000h,03ch,000h,07eh	; 1d30  .............<.~
	defb 000h,0ffh,000h,0ffh,000h	; 1d40

; ----------------------------------------------------------------------
; DATOS figuras: Lo mismo a varios tamanios, segun lo lejos que este
;   0x1d45..0x6d6c  (20519 bytes)
DATA_figuras:
	defb 07eh,000h,018h,07eh,0ffh,0ffh,0ffh,018h,0e7h,0ffh,06eh,081h,03ch,042h,0bdh,03ch	; 1d45  ~..~......n.<B.<
	defb 0c3h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh	; 1d55  ................
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh	; 1d65  ...........?.?..
	defb 000h,07fh,000h,000h,000h,000h,080h,000h,0edh,000h,07ch,000h,018h,003h,000h,007h	; 1d75  ..........|.....
	defb 080h,00fh,0c0h,007h,0e0h,007h,060h,003h,0f0h,003h,060h,001h,0b8h,000h,058h,000h	; 1d85  ......`...`...X.
	defb 0eeh,000h,067h,000h,0efh,000h,0d3h,000h,038h,000h,000h,0c7h,000h,0ffh,000h,0ffh	; 1d95  ..g.....8.......
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,0bfh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh	; 1da5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh	; 1db5  ................
	defb 000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1dc5  .?.?.?..........
	defb 000h,0ffh,000h,080h,080h,080h,080h,080h,047h,047h,000h,047h,0c7h,0c7h,000h,000h	; 1dd5  ........GG.G....
	defb 047h,047h,000h,080h,000h,000h,000h,0c0h,000h,080h,000h,000h,02dh,080h,00fh,0c0h	; 1de5  GG..........-...
	defb 006h,0f0h,000h,0f8h,000h,0fch,000h,0f8h,001h,0f8h,001h,0f0h,003h,0f0h,001h,0e0h	; 1df5  ................
	defb 007h,0c0h,006h,080h,01dh,000h,039h,000h,03dh,000h,033h,080h,007h,0c0h,000h,0f8h	; 1e05  ......9.=.3.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0e0h,003h,0c0h,00fh,080h,01fh,000h	; 1e15  ................
	defb 03fh,000h,03fh,080h,01fh,080h,006h,01fh,07fh,0ffh,0bfh,006h,039h,07fh,0dbh,0e0h	; 1e25  ?.?.........9...
	defb 08fh,0d0h,0afh,04fh,0b0h,0c0h,080h,000h,0c0h,000h,0ffh,000h,000h,000h,000h,0ffh	; 1e35  ...O............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,080h,03fh,000h,01fh,080h,00fh	; 1e45  .......?...?....
	defb 0c0h,00fh,0c0h,01fh,080h,01fh,000h,000h,080h,000h,0e0h,000h,0fbh,000h,0dfh,000h	; 1e55  ................
	defb 006h,000h,0c0h,001h,0e0h,003h,0b0h,001h,078h,001h,018h,000h,0bch,000h,058h,000h	; 1e65  ........x.....X.
	defb 02eh,000h,0d6h,000h,03bh,000h,019h,000h,03bh,000h,0f4h,000h,00eh,000h,000h,0f1h	; 1e75  ....;...;.......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,02fh,040h,01fh,000h,03fh	; 1e85  .......?.../@..?
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh	; 1e95  ................
	defb 000h,03fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,000h,03fh,000h,0ffh	; 1ea5  .?...........?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,047h,047h,0c7h,000h,047h	; 1eb5  ...........GG..G
	defb 047h,0c7h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1ec5  G...............
	defb 000h,0f0h,000h,0e0h,000h,0c0h,00bh,0e0h,003h,0f0h,001h,0fch,000h,0feh,000h,0ffh	; 1ed5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 1ee5  ................
	defb 000h,0f8h,001h,0f0h,003h,0f0h,000h,0e0h,007h,0e0h,007h,0f0h,003h,0f8h,000h,0fch	; 1ef5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,003h,0e0h,007h,0e0h	; 1f05  ................
	defb 007h,0c0h,00fh,000h,007h,000h,001h,000h,0afh,000h,0ffh,000h,07fh,000h,00fh,080h	; 1f15  ................
	defb 017h,080h,017h,000h,031h,000h,02eh,01fh,036h,038h,073h,077h,0ech,0dbh,0b3h,000h	; 1f25  ....1...68sw....
	defb 06ch,000h,070h,000h,060h,000h,030h,000h,01fh,0c0h,000h,0e0h,000h,0ffh,000h,01fh	; 1f35  l.p.`.0.........
	defb 000h,00fh,000h,007h,0e0h,00fh,0c0h,007h,0e0h,003h,0f0h,000h,0e0h,000h,080h,000h	; 1f45  ................
	defb 0f5h,000h,0ffh,000h,0feh,000h,0f0h,001h,0e8h,000h,0ech,000h,084h,000h,078h,0fch	; 1f55  ..............x.
	defb 0eeh,01eh,0cfh,0eeh,037h,0dbh,0cdh,000h,036h,000h,00eh,000h,006h,000h,00ch,000h	; 1f65  ....7...6.......
	defb 0f8h,003h,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1f75  ................
	defb 000h,00fh,000h,007h,000h,003h,0d0h,007h,0c0h,00fh,080h,03fh,000h,07fh,000h,0ffh	; 1f85  ...........?....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,03fh	; 1f95  .............?.?
	defb 000h,01fh,080h,00fh,0c0h,00fh,080h,007h,0e0h,007h,0e0h,00fh,080h,01fh,000h,07fh	; 1fa5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,047h,047h,000h,047h	; 1fb5  ............GG.G
	defb 0c7h,0c7h,000h,000h,047h,047h,000h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh	; 1fc5  ....GG..........
	defb 000h,0ffh,000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,002h,0f8h,000h,0fch,000h,0ffh	; 1fd5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1fe5  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h,001h,0fch	; 1ff5  ................
	defb 000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 2005  ................
	defb 000h,0f8h,001h,0f8h,001h,030h,003h,000h,001h,000h,0c0h,000h,0ebh,000h,07fh,000h	; 2015  .....0..........
	defb 01fh,080h,003h,0e0h,005h,0e0h,005h,0c0h,00ch,0c0h,00bh,0c0h,007h,0c0h,00dh,0c0h	; 2025  ................
	defb 00eh,080h,01ch,000h,01dh,000h,07bh,000h,0f6h,000h,02ch,000h,0dbh,000h,0dch,000h	; 2035  ......{...,.....
	defb 0d8h,000h,00ch,000h,007h,0f0h,000h,0f8h,000h,0ffh,000h,007h,000h,003h,000h,001h	; 2045  ................
	defb 0f8h,003h,0f0h,001h,0f8h,000h,0fch,000h,0f8h,000h,060h,0fdh,0ffh,0ffh,0fch,0fah	; 2055  ..........`.....
	defb 0fbh,061h,09eh,0ffh,0bbh,007h,0f3h,0fbh,00dh,0f6h,0f3h,000h,00dh,000h,003h,000h	; 2065  .a..............
	defb 001h,000h,003h,000h,0feh,000h,000h,001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2075  ................
	defb 000h,0ffh,000h,0ffh,000h,0c3h,000h,001h,000h,000h,034h,001h,070h,003h,0e0h,00fh	; 2085  ..........4.p...
	defb 080h,01fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh	; 2095  .....?.?.?.?....
	defb 080h,00fh,0c0h,00fh,080h,007h,0e0h,003h,0f0h,003h,060h,001h,0b8h,001h,0b8h,003h	; 20a5  ..........`.....
	defb 0a0h,007h,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,080h,000h,000h	; 20b5  ................
	defb 047h,047h,000h,047h,0c7h,0c7h,000h,000h,047h,047h,000h,000h,000h,080h,000h,0ffh	; 20c5  GG.G....GG......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0feh	; 20d5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh	; 20e5  ................
	defb 000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 20f5  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,00ch,000h,000h,000h,000h,0b0h,000h	; 2105  ................
	defb 03ah,000h,01fh,0c0h,007h,0e0h,000h,0f8h,001h,0f8h,001h,0f0h,003h,0f0h,002h,0f0h	; 2115  :...............
	defb 001h,0f0h,003h,0f0h,003h,0e0h,007h,0c0h,007h,080h,01eh,000h,03dh,000h,00bh,000h	; 2125  ............=...
	defb 076h,000h,077h,000h,036h,080h,003h,0c0h,001h,0fch,000h,0feh,000h,0ffh,000h,0c1h	; 2135  v.w.6...........
	defb 000h,080h,000h,000h,03eh,000h,07ch,000h,07eh,000h,0ffh,000h,07eh,000h,018h,0ffh	; 2145  ....>.|.~...~...
	defb 0ffh,0ffh,0ffh,07eh,07eh,018h,0e7h,0ffh,06eh,081h,03ch,07eh,0c3h,0bdh,03ch,000h	; 2155  ...~~...n.<~..<.
	defb 0c3h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,0ffh,000h,0ffh	; 2165  ................
	defb 000h,0ffh,000h,07fh,000h,0ffh,000h,07fh,000h,030h,000h,000h,000h,000h,00dh,000h	; 2175  .........0......
	defb 05ch,000h,0f8h,003h,0e0h,007h,000h,01fh,080h,00fh,0c0h,00fh,040h,00fh,080h,00fh	; 2185  \...........@...
	defb 0c0h,007h,0e0h,007h,0e0h,003h,0f0h,003h,0e0h,001h,078h,000h,0bch,000h,0d8h,000h	; 2195  ..........x.....
	defb 06eh,000h,0eeh,000h,068h,001h,0c0h,007h,080h,03fh,000h,07fh,000h,0ffh,000h,0ffh	; 21a5  n...h....?......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,07fh	; 21b5  .............?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh	; 21c5  ................
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 21d5  ................
	defb 080h,080h,080h,000h,047h,047h,000h,047h,0c7h,0c7h,000h,000h,047h,047h,000h,000h	; 21e5  ....GG.G....GG..
	defb 000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c3h,000h,080h	; 21f5  ................
	defb 000h,000h,02ch,080h,00eh,0c0h,007h,0f0h,001h,0f8h,000h,0feh,000h,0feh,000h,0fch	; 2205  ..,.............
	defb 000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,001h,0f0h,001h,0e0h,007h,0c0h	; 2215  ................
	defb 00fh,0c0h,002h,080h,01dh,080h,01dh,0c0h,00dh,0e0h,000h,0f0h,000h,0ffh,000h,0ffh	; 2225  ................
	defb 000h,0ffh,000h,0f0h,000h,0e0h,000h,0c0h,00fh,080h,01fh,080h,01fh,000h,03fh,000h	; 2235  ..............?.
	defb 01fh,000h,006h,0bfh,0ffh,0ffh,03fh,05fh,05fh,0c6h,0b9h,07fh,0dbh,0e0h,0cfh,0dfh	; 2245  ......?__.......
	defb 0b0h,06fh,0cfh,000h,0b0h,000h,0c0h,000h,080h,000h,0c0h,000h,07fh,000h,000h,080h	; 2255  .o..............
	defb 000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,03fh,000h,01fh,080h,00ch,0c0h,000h	; 2265  .....?...?......
	defb 080h,000h,003h,000h,0d7h,000h,0feh,000h,0f8h,001h,0c0h,007h,0a0h,003h,0b0h,003h	; 2275  ................
	defb 010h,003h,0e0h,003h,0f0h,001h,0b8h,001h,078h,000h,03ch,000h,0b8h,000h,0deh,000h	; 2285  ........x.<.....
	defb 06fh,000h,036h,000h,0dbh,000h,03bh,000h,01ah,000h,030h,001h,0e0h,00fh,000h,01fh	; 2295  o.6...;...0.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh	; 22a5  .............?..
	defb 000h,00fh,040h,01fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 22b5  ..@..?..........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh	; 22c5  ...............?
	defb 000h,03fh,000h,01fh,080h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh	; 22d5  .?.....?........
	defb 000h,0ffh,000h,000h,080h,000h,000h,047h,047h,0c7h,000h,047h,0c7h,0c7h,047h,000h	; 22e5  .......GG..G..G.
	defb 000h,000h,047h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,002h,0f8h	; 22f5  ..G.............
	defb 000h,0fch,000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,003h,0f0h,003h,0e0h,006h,0c0h	; 2305  ................
	defb 00eh,0c0h,00eh,0e0h,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2315  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,03ch,000h,008h,001h,000h,0c1h,000h	; 2325  .........<......
	defb 0f0h,000h,03ch,000h,00fh,0c0h,003h,0f0h,001h,0f0h,001h,0e0h,002h,0c0h,00fh,080h	; 2335  ..<.............
	defb 01fh,000h,03bh,03dh,070h,0f9h,0e6h,0ceh,091h,03fh,070h,000h,060h,000h,070h,000h	; 2345  ..;=p....?p.`.p.
	defb 00fh,080h,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,083h,000h,001h,018h,000h	; 2355  ................
	defb 07ch,001h,0f8h,000h,0fch,000h,0feh,000h,0fch,001h,030h,0f0h,0fch,0ffh,0ffh,07ch	; 2365  |.........0....|
	defb 080h,0dch,0feh,0beh,01bh,0e7h,013h,0dah,0dbh,0edh,035h,000h,00eh,000h,006h,000h	; 2375  ..........5.....
	defb 006h,000h,0feh,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2385  ................
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,003h,000h,001h	; 2395  ................
	defb 000h,000h,0f4h,001h,0f0h,003h,000h,00fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh	; 23a5  .............?.?
	defb 000h,01fh,080h,01fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h,0a0h,007h	; 23b5  ................
	defb 0e0h,007h,0e0h,00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,000h,080h,000h,000h,047h	; 23c5  ...............G
	defb 000h,047h,000h,047h,0c7h,0c7h,047h,000h,047h,000h,047h,080h,000h,080h,080h,0ffh	; 23d5  .G.G..G.G.G.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh	; 23e5  ................
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h,0f0h,003h,0f0h,003h,0f8h	; 23f5  ................
	defb 000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2405  ................
	defb 000h,0ffh,000h,0ffh,000h,00fh,000h,002h,000h,000h,0b0h,000h,03ch,000h,00fh,0c0h	; 2415  ............<...
	defb 003h,0f0h,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,003h,0e0h,007h,0c0h,00eh,0c0h	; 2425  ................
	defb 00fh,000h,01ch,000h,03eh,000h,0f9h,000h,0f3h,000h,0a4h,000h,08fh,000h,09ch,000h	; 2435  ....>...........
	defb 018h,000h,01ch,0c0h,003h,0e0h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h	; 2445  ................
	defb 000h,0c0h,006h,080h,01fh,000h,03eh,000h,07fh,000h,07fh,000h,03fh,000h,00ch,0fch	; 2455  ......>.....?...
	defb 0ffh,07fh,07fh,09fh,0e0h,0f7h,0ffh,06fh,006h,079h,084h,0b6h,076h,0fbh,00dh,000h	; 2465  .......o.y..v...
	defb 003h,000h,001h,000h,0c1h,000h,03fh,000h,000h,0c0h,000h,0ffh,000h,0ffh,000h,0ffh	; 2475  ......?.........
	defb 000h,07fh,000h,03fh,000h,07fh,000h,03fh,000h,01fh,080h,03fh,000h,07fh,000h,03fh	; 2485  ...?...?...?...?
	defb 000h,000h,000h,000h,0c0h,000h,0fdh,000h,03ch,000h,000h,003h,000h,01fh,080h,01fh	; 2495  ........<.......
	defb 080h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,080h,007h,0e0h,003h,070h,003h,070h,003h	; 24a5  ............p.p.
	defb 0b0h,001h,0a8h,001h,0b8h,001h,0b8h,003h,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh	; 24b5  ................
	defb 000h,0ffh,000h,07fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 24c5  .....?..........
	defb 080h,000h,000h,000h,000h,047h,000h,047h,0c7h,0c7h,047h,000h,047h,047h,047h,080h	; 24d5  .....G.G..G.GGG.
	defb 000h,080h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 24e5  ................
	defb 000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 24f5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c3h,000h,080h,000h,000h,02ch,080h	; 2505  ..............,.
	defb 00fh,0c0h,003h,0f0h,000h,0fch,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h	; 2515  ................
	defb 001h,0f0h,003h,0f0h,003h,0c0h,007h,080h,00fh,000h,03eh,000h,03ch,000h,069h,000h	; 2525  ..........>.<.i.
	defb 0e3h,000h,0e7h,000h,006h,000h,007h,0f0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh	; 2535  ................
	defb 000h,0ffh,000h,0f8h,000h,0f0h,001h,0e0h,007h,0c0h,00fh,080h,01fh,000h,01fh,000h	; 2545  ................
	defb 00fh,000h,0c3h,0ffh,03fh,01fh,01fh,027h,0f8h,0fdh,0bfh,0dbh,001h,09eh,061h,0edh	; 2555  ....?..'......a.
	defb 01dh,0feh,003h,000h,000h,000h,000h,000h,0f0h,000h,00fh,000h,000h,0f0h,000h,0ffh	; 2565  ................
	defb 000h,0ffh,000h,03fh,000h,01fh,080h,00fh,0c0h,01fh,080h,00fh,0c0h,007h,0e0h,00fh	; 2575  ...?............
	defb 0c0h,01fh,000h,00fh,000h,000h,0c0h,000h,0f0h,000h,0ffh,000h,0cfh,000h,000h,000h	; 2585  ................
	defb 0c0h,007h,0e0h,007h,0e0h,003h,0b0h,003h,070h,001h,038h,001h,0a0h,001h,0b8h,000h	; 2595  ........p.8.....
	defb 0dch,000h,05ch,000h,0ech,000h,06ah,000h,06eh,000h,0eeh,000h,000h,001h,000h,0ffh	; 25a5  ..\...j.n.......
	defb 000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,00fh,040h,01fh,000h,03fh,000h,0ffh	; 25b5  .....?....@..?..
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh	; 25c5  ................
	defb 000h,0ffh,000h,080h,080h,080h,080h,000h,000h,047h,000h,047h,047h,0c7h,000h,047h	; 25d5  .........G.GG..G
	defb 047h,047h,047h,080h,007h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0e0h	; 25e5  GGG.............
	defb 000h,0c0h,00bh,0e0h,003h,0f0h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 25f5  ................
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f0h,001h,0e0h,003h,0c0h,00fh,0c0h	; 2605  ................
	defb 00fh,080h,01ah,000h,038h,000h,039h,080h,001h,0c0h,001h,0fch,000h,0feh,000h,0ffh	; 2615  ....8.9.........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,003h,020h	; 2625  ............... 
	defb 007h,000h,007h,000h,0c3h,000h,0f0h,000h,03fh,000h,00fh,0c0h,007h,0c0h,007h,080h	; 2635  ........?.......
	defb 009h,000h,03eh,000h,07fh,000h,0efh,0f6h,0c0h,0e7h,098h,03bh,047h,0ffh,0c0h,000h	; 2645  ..>........;G...
	defb 080h,000h,0c0h,000h,03ch,000h,003h,0c0h,000h,0fch,000h,0ffh,000h,0ffh,000h,00fh	; 2655  ....<...........
	defb 000h,007h,060h,003h,0f0h,007h,0e0h,003h,0f0h,001h,0f8h,003h,0f0h,007h,0c0h,003h	; 2665  ..`.............
	defb 0c0h,000h,0f0h,000h,0fch,000h,0ffh,000h,0f3h,000h,000h,000h,070h,001h,0f8h,001h	; 2675  ............p...
	defb 0f8h,000h,06ch,000h,09ch,000h,04eh,000h,068h,000h,06eh,000h,0b7h,000h,0d7h,000h	; 2685  ..l...N.h.n.....
	defb 03bh,000h,01ah,000h,01bh,000h,0fbh,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh	; 2695  ;...............
	defb 000h,00fh,000h,007h,000h,003h,0d0h,007h,0c0h,00fh,000h,03fh,000h,0ffh,000h,0ffh	; 26a5  ...........?....
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh	; 26b5  ...........?.?.?
	defb 000h,01fh,080h,01fh,080h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,080h	; 26c5  .......?........
	defb 047h,047h,000h,000h,047h,047h,000h,047h,047h,047h,000h,080h,047h,000h,000h,0ffh	; 26d5  GG..GG.GGG..G...
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f8h,001h,0f0h,003h,0f0h,003h,0e0h	; 26e5  ................
	defb 006h,0e0h,006h,0f0h,000h,0f8h,000h,0f8h,001h,0f0h,003h,0f0h,003h,0f0h,003h,0f8h	; 26f5  ................
	defb 000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2705  ................
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f8h,000h,0f8h,001h,0f0h,003h,0f0h	; 2715  ................
	defb 003h,0e0h,007h,000h,007h,000h,001h,000h,0eeh,000h,0dfh,000h,03eh,000h,036h,000h	; 2725  ............>.6.
	defb 079h,000h,06bh,000h,0f0h,000h,0a0h,00fh,040h,01fh,080h,01fh,080h,03fh,000h,07fh	; 2735  y.k.....@....?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh	; 2745  ................
	defb 000h,01fh,000h,00fh,040h,01fh,080h,00fh,040h,007h,0a0h,007h,040h,007h,0a0h,006h	; 2755  ....@...@...@...
	defb 040h,004h,0a0h,000h,0e1h,000h,083h,000h,077h,000h,0fah,000h,0fch,000h,06ch,000h	; 2765  @.......w.....l.
	defb 09eh,000h,056h,000h,00fh,000h,006h,0f0h,003h,0f0h,001h,0f0h,003h,0f8h,001h,0fch	; 2775  ..V.............
	defb 000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2785  ................
	defb 000h,07fh,000h,03fh,000h,01fh,080h,00fh,0c0h,007h,0e0h,003h,030h,003h,030h,007h	; 2795  ...?........0.0.
	defb 000h,00fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh,080h,01fh,080h,00fh,0c0h,00fh	; 27a5  ...?.?..........
	defb 0c0h,007h,0e0h,00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 27b5  ................
	defb 047h,000h,000h,000h,047h,047h,000h,047h,047h,047h,000h,080h,047h,047h,000h,0ffh	; 27c5  G...GG.GGG..GG..
	defb 000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,003h,0e0h,007h,0c0h,00ch,0c0h,00ch,0e0h	; 27d5  ................
	defb 000h,0f2h,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,003h,0f0h	; 27e5  ................
	defb 003h,0e0h,007h,0f0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 27f5  ................
	defb 000h,0ffh,000h,0fdh,000h,0f8h,000h,0f0h,002h,0f0h,003h,0f8h,001h,0f8h,001h,070h	; 2805  ...............p
	defb 003h,030h,003h,000h,087h,000h,0c1h,000h,0eeh,000h,05fh,000h,03eh,000h,036h,000h	; 2815  .0........_.>.6.
	defb 079h,000h,06bh,000h,0f0h,000h,060h,00fh,0c0h,01fh,080h,00fh,0c0h,01fh,080h,03fh	; 2825  y.k...`........?
	defb 000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2835  .?..............
	defb 000h,0dfh,000h,08fh,000h,007h,020h,003h,050h,007h,0a0h,007h,040h,007h,0a0h,007h	; 2845  ...... .P...@...
	defb 040h,007h,0a0h,000h,0e0h,000h,080h,000h,077h,000h,0fbh,000h,0fch,000h,06ch,000h	; 2855  @.......w.....l.
	defb 09eh,000h,056h,000h,00fh,000h,005h,0f0h,002h,0f8h,001h,0f8h,001h,0fch,000h,0feh	; 2865  ..V.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2875  ................
	defb 000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,007h	; 2885  .....?..........
	defb 060h,007h,060h,00fh,000h,01fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh	; 2895  `.`.............
	defb 000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 28a5  .?..............
	defb 000h,000h,000h,0ffh,000h,0f8h,007h,0f0h,008h,0e0h,010h,0e0h,010h,0f0h,008h,0f8h	; 28b5  ................
	defb 007h,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28c5  ................
	defb 0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28d5  ................
	defb 0ffh,0ffh,000h,0ffh,000h,01fh,0e0h,00fh,010h,007h,008h,007h,008h,00fh,010h,01fh	; 28e5  ................
	defb 0e0h,0ffh,000h,000h,000h,000h,000h,0ffh,000h,0fch,003h,0f8h,006h,0f8h,004h,0f8h	; 28f5  ................
	defb 006h,0fch,003h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h	; 2905  ................
	defb 000h,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h	; 2915  ................
	defb 000h,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,03fh,0c0h,01fh,060h,01fh,020h,01fh	; 2925  .........?..`. .
	defb 060h,03fh,0c0h,0ffh,000h,0ffh,000h,080h,000h,000h,080h,0ffh,000h,080h,07fh,000h	; 2935  `?..............
	defb 080h,000h,0c0h,080h,07fh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,001h,0feh,000h	; 2945  ................
	defb 001h,000h,003h,001h,0feh,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,000h,080h,0f0h	; 2955  ................
	defb 00fh,0e0h,010h,0f0h,00fh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh	; 2965  ................
	defb 0f0h,007h,008h,00fh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,056h	; 2975  ...............V
	defb 056h,080h,080h,080h,080h,056h,056h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 2985  V....VV.........
	defb 0ffh,000h,0c3h,000h,081h,000h,081h,000h,085h,000h,091h,000h,0c3h,000h,0ffh,0ffh	; 2995  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 29a5  ................
	defb 0ffh,000h,0c3h,000h,081h,000h,0a1h,000h,081h,000h,091h,000h,0c3h,000h,0ffh,0ffh	; 29b5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,056h,056h,056h,056h,056h,056h,056h,056h,0ffh	; 29c5  .......VVVVVVVV.
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,00fh,0f0h,00ch,0f0h,008h,0f0h,008h,0f0h	; 29d5  ................
	defb 008h,0f0h,00ch,0f0h,00fh,0f0h,00fh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 29e5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0f0h,00fh,070h,00fh,030h,00fh,0b0h,00fh	; 29f5  ..........p.0...
	defb 0b0h,00fh,070h,00fh,0f0h,00fh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2a05  ..p.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,00fh,0f0h,00eh,0f0h,00ch,0f0h,00dh,0f0h	; 2a15  ................
	defb 00ch,0f0h,00eh,0f0h,00fh,0f0h,00fh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2a25  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,0f0h,00fh,030h,00fh,010h,00fh,090h,00fh	; 2a35  ..........0.....
	defb 010h,00fh,030h,00fh,0f0h,00fh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 2a45  ..0.............
	defb 080h,056h,056h,056h,056h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,003h	; 2a55  .VVVV...........
	defb 0fch,003h,0cch,003h,084h,003h,0a4h,003h,0cch,003h,0fch,0ffh,000h,0ffh,000h,0ffh	; 2a65  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h	; 2a75  ................
	defb 03fh,0c0h,033h,0c0h,021h,0c0h,029h,0c0h,033h,0c0h,03fh,0ffh,000h,0ffh,000h,0ffh	; 2a85  ?.3.!.).3.?.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,056h,056h,056h,056h,080h,080h,0ffh	; 2a95  .........VVVV...
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0c1h,03eh,0c1h,036h,0c1h,022h,0c1h,036h,0c1h	; 2aa5  ........>.6.".6.
	defb 03eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2ab5  >...............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,083h,07ch,083h,06ch,083h,044h,083h,06ch,083h	; 2ac5  ........|.l.D.l.
	defb 07ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,046h	; 2ad5  |..............F
	defb 0c6h,046h,0c6h,0c6h,0c6h,046h,0c6h,046h,0ffh,000h,0fch,000h,0f0h,001h,0e0h,006h	; 2ae5  .F...F.F........
	defb 0c0h,009h,0c0h,013h,080h,005h,080h,027h,00bh,00fh,047h,00fh,047h,00dh,047h,003h	; 2af5  .......'..G.G.G.
	defb 080h,006h,080h,023h,080h,001h,0c0h,010h,0c0h,008h,0e0h,002h,0f0h,000h,0fch,000h	; 2b05  ...#............
	defb 000h,07eh,0ffh,0ffh,0ffh,0ffh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,080h	; 2b15  .~..............
	defb 080h,0ffh,0ffh,0b7h,05ah,000h,055h,000h,0ffh,000h,03fh,000h,00fh,080h,007h,0e0h	; 2b25  ....Z.U...?.....
	defb 003h,0f0h,003h,0f8h,001h,0f8h,001h,0fch,0fch,0feh,0feh,0feh,0feh,0feh,0feh,07ch	; 2b35  ...............|
	defb 001h,07ch,001h,0f8h,003h,0f8h,003h,0f0h,007h,0a0h,00fh,040h,01fh,000h,07fh,000h	; 2b45  .|.........@....
	defb 046h,046h,0c6h,0c6h,046h,046h,0ffh,000h,0fch,000h,0f8h,001h,0f0h,004h,0f0h,001h	; 2b55  FF..FF..........
	defb 0e0h,002h,0e0h,009h,0e0h,003h,0e0h,002h,0e0h,009h,0e0h,001h,0f0h,000h,0f0h,004h	; 2b65  ................
	defb 0f8h,000h,0fch,000h,0ffh,000h,000h,07fh,0ffh,0ffh,0cfh,0cfh,0cfh,04fh,0cfh,0cfh	; 2b75  .............O..
	defb 040h,0ffh,057h,080h,02dh,000h,0ffh,000h,03fh,000h,01fh,0c0h,00fh,0e0h,00fh,0e0h	; 2b85  @.W.-...?.......
	defb 007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,00fh,060h,00fh,0e0h,01fh,0c0h	; 2b95  ...........`....
	defb 03fh,000h,07fh,000h,0ffh,000h,046h,046h,046h,046h,046h,046h,0ffh,000h,0ffh,000h	; 2ba5  ?.....FFFFFF....
	defb 0feh,000h,0feh,000h,0fch,001h,0fch,000h,0fch,001h,0feh,000h,0feh,000h,0ffh,000h	; 2bb5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h,000h,000h,03fh	; 2bc5  ...............?
	defb 000h,0bfh,000h,077h,000h,037h,000h,057h,000h,037h,000h,010h,000h,0afh,000h,041h	; 2bd5  ...w.7.W.7.....A
	defb 080h,014h,0c3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 2be5  ................
	defb 03fh,080h,03fh,080h,01fh,0c0h,01fh,0c0h,01fh,0c0h,03fh,080h,03fh,080h,07fh,000h	; 2bf5  ?.?.......?.?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,046h,080h,046h,046h	; 2c05  ............F.FF
	defb 046h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; 2c15  F...............
	defb 0ffh,000h,0c3h,000h,081h,03ch,000h,07eh,000h,0afh,000h,02fh,000h,0a3h,000h,01fh	; 2c25  .....<.~.../....
	defb 000h,042h,081h,014h,0c3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c35  .B..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 2c45  ................
	defb 0ffh,000h,046h,0c6h,046h,0c6h,0c6h,0c6h,046h,0c6h,046h,0ffh,000h,0fch,000h,0f0h	; 2c55  ..F.F...F.F.....
	defb 001h,0e0h,006h,0c0h,009h,0c0h,013h,080h,005h,080h,027h,00bh,00fh,047h,00fh,047h	; 2c65  ..........'..G.G
	defb 00dh,047h,003h,080h,006h,080h,023h,080h,001h,0c0h,010h,0c0h,008h,0e0h,002h,0f8h	; 2c75  .G....#.........
	defb 000h,0feh,000h,000h,07eh,0ffh,0ffh,0ffh,0ffh,080h,080h,09fh,09fh,09fh,083h,083h	; 2c85  ....~...........
	defb 09fh,09fh,080h,080h,0ffh,07fh,0b7h,01ah,000h,055h,000h,0ffh,000h,03fh,000h,00fh	; 2c95  .........U...?..
	defb 080h,007h,0e0h,003h,0f0h,003h,0f8h,001h,078h,001h,07ch,0fch,0feh,0feh,0feh,0feh	; 2ca5  ........x.|.....
	defb 0feh,0feh,07ch,001h,07ch,001h,0f8h,003h,0f8h,003h,0f0h,007h,0a0h,00fh,040h,01fh	; 2cb5  ..|.|.........@.
	defb 000h,07fh,000h,046h,046h,046h,046h,046h,046h,0ffh,000h,0feh,000h,0f8h,001h,0f0h	; 2cc5  ...FFFFFF.......
	defb 004h,0f0h,001h,0e0h,002h,0e0h,009h,0e0h,003h,0e0h,003h,0e0h,009h,0e0h,001h,0f0h	; 2cd5  ................
	defb 000h,0f0h,004h,0f8h,000h,0feh,000h,0ffh,000h,080h,000h,000h,07fh,000h,0ffh,000h	; 2ce5  ................
	defb 0ffh,000h,0c0h,000h,0cfh,000h,0cfh,000h,0c3h,000h,04fh,000h,0cfh,000h,040h,000h	; 2cf5  ..........O...@.
	defb 0bfh,000h,057h,000h,080h,000h,02dh,080h,000h,0ffh,000h,03fh,000h,01fh,0c0h,00fh	; 2d05  ..W...-....?....
	defb 0e0h,00fh,0e0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,00fh,0e0h,00fh	; 2d15  ................
	defb 0e0h,01fh,0c0h,03fh,000h,07fh,000h,0ffh,000h,046h,046h,046h,046h,046h,046h,0ffh	; 2d25  ...?.....FFFFFF.
	defb 000h,0ffh,000h,0feh,000h,0feh,000h,0fch,001h,0fch,000h,0fch,001h,0feh,000h,0feh	; 2d35  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c0h	; 2d45  ................
	defb 000h,000h,03fh,000h,0bfh,000h,070h,000h,037h,000h,053h,000h,037h,000h,010h,000h	; 2d55  ..?...p.7.S.7...
	defb 0afh,000h,041h,080h,014h,0c1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2d65  ..A.............
	defb 000h,07fh,000h,03fh,080h,03fh,080h,01fh,0c0h,01fh,0c0h,01fh,0c0h,03fh,080h,03fh	; 2d75  ...?.?.......?.?
	defb 080h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,046h	; 2d85  ...............F
	defb 080h,046h,046h,046h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh	; 2d95  .FFF............
	defb 000h,0ffh,000h,0ffh,000h,0c3h,000h,081h,03ch,000h,07eh,000h,0a7h,000h,02fh,000h	; 2da5  ........<.~.../.
	defb 0a7h,000h,01fh,000h,042h,081h,014h,0c3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 2db5  ....B...........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh	; 2dc5  ................
	defb 000h,07fh,000h,0ffh,000h,046h,046h,046h,0c6h,0c6h,0c6h,046h,046h,046h,0ffh,000h	; 2dd5  .....FFF...FFF..
	defb 0fch,000h,0f0h,001h,0e0h,006h,0c0h,009h,0c0h,013h,080h,005h,080h,027h,080h,00bh	; 2de5  .............'..
	defb 000h,00fh,000h,047h,000h,00fh,000h,047h,000h,00dh,000h,047h,000h,003h,080h,006h	; 2df5  ...G...G...G....
	defb 080h,023h,0c0h,001h,0c0h,010h,0e0h,008h,0f0h,002h,0f8h,000h,0feh,000h,000h,07eh	; 2e05  .#.............~
	defb 0ffh,0ffh,0ffh,0ffh,0f1h,0e0h,0c0h,08eh,09fh,09fh,080h,080h,09fh,09fh,09fh,0ffh	; 2e15  ................
	defb 07fh,0b7h,05ah,000h,055h,000h,0ffh,000h,03fh,000h,00fh,080h,007h,0e0h,003h,0f0h	; 2e25  ..Z.U...?.......
	defb 003h,0f8h,001h,0f8h,001h,0fch,000h,07ch,000h,03eh,000h,03eh,000h,03eh,000h,03eh	; 2e35  .......|.>.>.>.>
	defb 000h,03eh,000h,03eh,001h,03ch,001h,03ch,003h,0f8h,003h,0f8h,007h,0f0h,00fh,0a0h	; 2e45  .>.>.<.<........
	defb 01fh,040h,03fh,000h,0ffh,000h,046h,046h,046h,046h,046h,046h,0ffh,000h,0feh,000h	; 2e55  .@?...FFFFFF....
	defb 0f8h,001h,0f0h,004h,0f0h,001h,0e0h,002h,0e0h,009h,0e0h,003h,0e0h,003h,0e0h,009h	; 2e65  ................
	defb 0e0h,001h,0f0h,000h,0f0h,004h,0f8h,000h,0feh,000h,0ffh,000h,080h,000h,000h,07fh	; 2e75  ................
	defb 000h,0ffh,000h,0ffh,000h,0f1h,000h,0e0h,000h,0ceh,000h,0ceh,000h,040h,000h,0ceh	; 2e85  .............@..
	defb 000h,04eh,000h,0bfh,000h,057h,000h,080h,000h,02dh,081h,000h,0ffh,000h,03fh,000h	; 2e95  .N...W...-....?.
	defb 01fh,0c0h,00fh,0e0h,00fh,0e0h,007h,0f0h,007h,070h,007h,070h,007h,070h,007h,070h	; 2ea5  .........p.p.p.p
	defb 00fh,060h,00fh,0e0h,01fh,0c0h,03fh,000h,07fh,000h,0ffh,000h,046h,046h,046h,046h	; 2eb5  .`....?.....FFFF
	defb 046h,046h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,001h,0fch,000h,0fch,001h	; 2ec5  FF..............
	defb 0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2ed5  ................
	defb 0ffh,000h,0c0h,000h,000h,03fh,000h,0bfh,000h,079h,000h,036h,000h,050h,000h,036h	; 2ee5  .....?...y.6.P.6
	defb 000h,016h,000h,0afh,000h,041h,080h,014h,0c1h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2ef5  .....A..........
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,080h,03fh,080h,01fh,0c0h,01fh,0c0h,01fh,0c0h	; 2f05  ......?.?.......
	defb 03fh,080h,03fh,080h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2f15  ?.?.............
	defb 0ffh,000h,046h,080h,046h,046h,046h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 2f25  ..F.FFF.........
	defb 0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0c3h,000h,081h,03ch,000h,076h,000h,0abh	; 2f35  ...........<.v..
	defb 000h,023h,000h,0abh,000h,01fh,000h,042h,081h,014h,0c3h,000h,0ffh,000h,0ffh,000h	; 2f45  .#.....B........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 2f55  ................
	defb 07fh,000h,07fh,000h,07fh,000h,0ffh,000h,000h,000h,000h,000h,000h,0c6h,0c6h,000h	; 2f65  ................
	defb 000h,0c6h,0c6h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2f75  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,002h,0e0h,005h	; 2f85  ................
	defb 0e0h,002h,0e0h,005h,0e0h,002h,0e0h,005h,0f0h,002h,0f8h,001h,0fch,000h,0feh,000h	; 2f95  ................
	defb 0fch,000h,0f8h,001h,0f8h,000h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h	; 2fa5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h	; 2fb5  ................
	defb 0e0h,000h,080h,00ch,000h,01fh,000h,06fh,0b7h,077h,0efh,0ffh,0ffh,0ffh,0edh,07eh	; 2fc5  .......o.w.....~
	defb 0b7h,05ah,00dh,06fh,0ffh,07fh,0bfh,05eh,000h,0a9h,000h,054h,000h,001h,080h,000h	; 2fd5  .Z.o...^...T....
	defb 0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h	; 2fe5  ................
	defb 0f0h,000h,020h,007h,000h,00fh,000h,0d7h,0ebh,0e7h,0ebh,0f7h,0efh,0f7h,0dfh,03bh	; 2ff5  .. ............;
	defb 0fch,0ffh,07fh,0fbh,0fdh,07bh,0f5h,0f3h,000h,075h,000h,0fah,000h,078h,000h,0b0h	; 3005  .....{...u...x..
	defb 007h,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3015  ................
	defb 03fh,000h,01fh,000h,00fh,0c0h,007h,0e0h,003h,0f0h,003h,0f0h,003h,0f0h,003h,0f0h	; 3025  ?...............
	defb 003h,0f0h,007h,0e0h,00fh,0c0h,01fh,080h,00fh,0c0h,007h,0e0h,007h,0e0h,003h,0f0h	; 3035  ................
	defb 003h,0f0h,003h,0f0h,007h,0e0h,007h,0e0h,00fh,040h,01fh,080h,03fh,000h,07fh,000h	; 3045  .........@..?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,080h,046h,046h,000h,046h,0c6h	; 3055  ...........FF.F.
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3065  ................
	defb 0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3075  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0e0h,002h,0c0h,01bh,080h,02dh	; 3085  ...............-
	defb 000h,07bh,000h,0bfh,000h,07fh,000h,0bah,000h,04fh,080h,022h,080h,01bh,080h,02fh	; 3095  .{.......O.".../
	defb 080h,01fh,080h,02bh,0c0h,015h,0e0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 30a5  ...+............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,000h,00eh,000h,0d7h,000h,0ebh	; 30b5  ................
	defb 000h,0e7h,000h,0ebh,0f7h,0dfh,03dh,0bfh,0fbh,0b7h,0fbh,0b6h,000h,079h,006h,0b0h	; 30c5  ......=......y..
	defb 00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 30d5  ................
	defb 0ffh,000h,07fh,000h,03fh,080h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0c0h,03fh,080h	; 30e5  ....?.........?.
	defb 03fh,080h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0c0h,03fh,080h,07fh,000h,0ffh,000h	; 30f5  ?.........?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h	; 3105  ................
	defb 046h,046h,000h,000h,0ffh,000h,0ffh,000h,0fch,000h,0f8h,003h,0f0h,007h,0f8h,003h	; 3115  FF..............
	defb 0f8h,003h,0f0h,005h,0f8h,002h,0f8h,003h,0f8h,002h,0fch,001h,0feh,000h,0ffh,000h	; 3125  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,073h,000h,001h,08ch,000h,076h,000h,0efh,000h,0f7h	; 3135  ......s....v....
	defb 000h,0aeh,000h,07ah,000h,0cfh,000h,0d7h,000h,0afh,000h,07ah,005h,090h,06fh,000h	; 3145  ...z.......z..o.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h	; 3155  ................
	defb 0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3165  ................
	defb 0ffh,000h,0ffh,000h,080h,080h,000h,080h,046h,000h,080h,080h,0ffh,000h,0ffh,000h	; 3175  ........F.......
	defb 0feh,000h,0fch,001h,0fch,000h,0fch,001h,0feh,000h,0feh,000h,0ffh,000h,003h,000h	; 3185  ................
	defb 001h,0b4h,000h,0eeh,000h,0f6h,000h,04ch,000h,0aeh,000h,0f6h,001h,05ch,083h,028h	; 3195  .......L.....\.(
	defb 0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h	; 31a5  ................
	defb 0c0h,0c6h,0c6h,0c0h,000h,0c6h,0c6h,000h,000h,000h,0c0h,000h,0f8h,000h,0f0h,003h	; 31b5  ................
	defb 0e0h,007h,0c0h,00fh,0c0h,00ah,0e0h,005h,0f0h,000h,0f0h,003h,0e0h,005h,0c0h,00bh	; 31c5  ................
	defb 080h,017h,000h,02dh,000h,057h,000h,02fh,000h,05fh,000h,02bh,000h,057h,000h,02ah	; 31d5  ...-.W./._.+.W.*
	defb 080h,014h,0c0h,003h,0c0h,00fh,0c0h,00fh,080h,017h,000h,02dh,000h,017h,080h,00ah	; 31e5  ...........-....
	defb 080h,015h,0c0h,00ah,0e0h,005h,0f0h,000h,0f8h,000h,0feh,000h,000h,0fch,0ffh,06fh	; 31f5  ...............o
	defb 0bfh,057h,02fh,0d7h,0efh,0e7h,0cfh,0ffh,0feh,0ffh,077h,0efh,0f7h,0ebh,076h,0bbh	; 3205  .W/.......w...v.
	defb 0d5h,0dah,0bdh,0ffh,0ffh,0feh,0fch,0bdh,054h,0a9h,000h,000h,0e0h,000h,000h,00bh	; 3215  ........T.......
	defb 000h,017h,000h,0cbh,000h,0e7h,000h,0ebh,000h,0f7h,000h,0f3h,0ffh,0f7h,0ffh,0f7h	; 3225  ................
	defb 0efh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0deh,075h,0abh,057h,0afh,000h,0f5h,000h,0f2h	; 3235  ........u.W.....
	defb 000h,0f9h,000h,07ch,000h,0ffh,000h,054h,000h,0a8h,007h,000h,00fh,000h,007h,0c0h	; 3245  ...|...T........
	defb 003h,0f0h,001h,0f8h,000h,0fch,000h,0fch,000h,0feh,000h,0deh,000h,0beh,000h,05eh	; 3255  ...............^
	defb 000h,0beh,000h,0fch,000h,0fch,001h,0b8h,003h,0c0h,001h,0f8h,0fch,07ch,0feh,0feh	; 3265  .............|..
	defb 0feh,0feh,0feh,07eh,000h,0fch,001h,0a8h,003h,050h,007h,0a0h,00fh,000h,01fh,000h	; 3275  ...~.....P......
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h,0c6h,000h,000h,0c6h,000h,000h,000h,000h	; 3285  ................
	defb 0ffh,000h,0feh,000h,0fch,001h,0fch,000h,0fch,001h,0f8h,002h,0f0h,005h,0f0h,002h	; 3295  ................
	defb 0f0h,005h,0f0h,003h,0f0h,005h,0f8h,002h,0f8h,000h,0f8h,001h,0f8h,002h,0f8h,001h	; 32a5  ................
	defb 0f8h,002h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 32b5  ................
	defb 001h,000h,000h,0feh,000h,0dbh,000h,007h,000h,077h,000h,0bbh,000h,0f3h,000h,0bfh	; 32c5  .........w......
	defb 0ffh,0dfh,0fbh,01dh,0ebh,0edh,0deh,07fh,000h,0ffh,000h,06eh,000h,0a8h,000h,000h	; 32d5  ...........n....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,000h,005h,000h,0cbh,000h,0e5h	; 32e5  ................
	defb 000h,0f3h,000h,0ffh,000h,0feh,000h,0f7h,09fh,0ffh,0ffh,0ffh,0fdh,06bh,097h,065h	; 32f5  .............k.e
	defb 000h,0f2h,000h,0bdh,000h,094h,003h,068h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3305  .......h........
	defb 03fh,000h,01fh,0c0h,00fh,0e0h,007h,0f0h,003h,0b8h,003h,078h,003h,0b8h,007h,0f0h	; 3315  ?..........x....
	defb 00fh,060h,00fh,080h,007h,0f0h,003h,0f8h,003h,0f8h,003h,0f8h,003h,0f8h,007h,0f0h	; 3325  .`..............
	defb 00fh,0a0h,01fh,040h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3335  ...@?...........
	defb 080h,080h,000h,000h,046h,046h,000h,000h,0f8h,000h,0f0h,007h,0f8h,001h,0f0h,006h	; 3345  ....FF..........
	defb 0e0h,00bh,0c0h,017h,0c0h,00bh,0c0h,017h,0e0h,00bh,0e0h,005h,0e0h,00fh,0e0h,007h	; 3355  ................
	defb 0e0h,00ah,0f0h,005h,0f8h,000h,0ffh,000h,010h,000h,000h,0efh,000h,073h,000h,0b6h	; 3365  .............s..
	defb 000h,0feh,000h,0f7h,000h,0feh,000h,0ffh,000h,057h,000h,0afh,000h,0d7h,000h,0f2h	; 3375  .........W......
	defb 000h,0a9h,006h,010h,047h,000h,0efh,000h,0ffh,000h,07fh,000h,03fh,080h,03fh,080h	; 3385  ....G.......?.?.
	defb 03fh,080h,03fh,080h,07fh,000h,07fh,000h,03fh,080h,03fh,080h,03fh,080h,03fh,080h	; 3395  ?.?.....?.?.?.?.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h,046h,000h,000h,080h	; 33a5  ............F...
	defb 0feh,000h,0fch,001h,0f8h,002h,0f0h,005h,0f8h,002h,0fch,001h,0f8h,002h,0f0h,005h	; 33b5  ................
	defb 0f8h,002h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 33c5  ................
	defb 013h,000h,001h,0ech,000h,0d6h,000h,0fdh,000h,0fbh,000h,0d4h,000h,0afh,000h,05dh	; 33d5  ...............]
	defb 000h,0aah,011h,044h,03bh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 33e5  ...D;...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,0ffh,000h,07fh,000h,07fh,000h	; 33f5  ................
	defb 000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,0c0h,0c0h,000h,000h,000h,0c0h,000h	; 3405  ................
	defb 0f8h,000h,0f0h,002h,0e0h,005h,0e0h,00ah,0e0h,000h,0e0h,000h,0f0h,000h,0f0h,002h	; 3415  ................
	defb 0e0h,005h,0c0h,00ah,080h,015h,000h,028h,000h,055h,000h,02ah,000h,055h,000h,02ah	; 3425  .......(.U.*.U.*
	defb 000h,055h,000h,02ah,080h,014h,0c0h,002h,0e0h,005h,0c0h,00ah,080h,015h,080h,028h	; 3435  .U.*...........(
	defb 080h,015h,080h,00ah,080h,015h,0c0h,00ah,0e0h,005h,0f0h,000h,0fch,000h,0ffh,000h	; 3445  ................
	defb 003h,000h,000h,0a8h,000h,055h,000h,02ah,000h,015h,000h,002h,000h,005h,000h,082h	; 3455  .....U.*........
	defb 045h,0a2h,045h,0aah,054h,0aah,055h,0aah,055h,0aah,054h,0aah,055h,08ah,015h,0aah	; 3465  E.E.T.U.U.T.U...
	defb 000h,055h,000h,0aah,000h,054h,000h,0a8h,000h,054h,000h,0a8h,003h,000h,007h,000h	; 3475  .U...T...T......
	defb 0c0h,000h,000h,00ah,000h,015h,000h,08ah,000h,045h,000h,0aah,000h,055h,000h,0a2h	; 3485  .........E...U..
	defb 055h,0a2h,055h,0a2h,045h,00ah,055h,0aah,055h,0aah,055h,08ah,055h,0aah,055h,0aah	; 3495  U.U.E.U.U.U.U.U.
	defb 000h,055h,000h,0a2h,000h,051h,000h,028h,000h,055h,000h,000h,080h,000h,0ffh,000h	; 34a5  .U...Q.(.U......
	defb 03fh,000h,007h,080h,003h,050h,001h,0a8h,000h,054h,000h,0a8h,000h,054h,000h,08ah	; 34b5  ?....P...T...T..
	defb 000h,014h,000h,00ah,000h,014h,001h,0a8h,001h,054h,001h,0a8h,001h,040h,001h,0a8h	; 34c5  .........T...@..
	defb 054h,028h,054h,0aah,054h,0aah,054h,02ah,000h,054h,001h,0a8h,003h,050h,007h,0a0h	; 34d5  T(T.T.T*.T...P..
	defb 00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,0c0h,000h,000h,0c0h	; 34e5  ................
	defb 000h,000h,000h,000h,0ffh,000h,0feh,000h,0fch,001h,0fch,000h,0feh,000h,0feh,000h	; 34f5  ................
	defb 0fch,001h,0f8h,002h,0f0h,005h,0f0h,002h,0f0h,005h,0f8h,002h,0f8h,000h,0f8h,000h	; 3505  ................
	defb 0f8h,001h,0f8h,002h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3515  ................
	defb 0ffh,000h,0ffh,000h,001h,000h,000h,0aah,000h,055h,000h,002h,000h,051h,000h,0aah	; 3525  .........U...Q..
	defb 000h,055h,000h,0a8h,055h,0aah,055h,0aah,051h,0aah,055h,0aah,000h,054h,000h,0aah	; 3535  .U..U.U.Q.U..T..
	defb 001h,050h,087h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,020h,00ah	; 3545  .P............ .
	defb 000h,045h,000h,0aah,000h,045h,000h,0aah,000h,015h,000h,02ah,055h,0aah,055h,0aah	; 3555  .E...E.....*U.U.
	defb 055h,0aah,055h,0a2h,000h,051h,000h,02ah,081h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3565  U.U..Q.*........
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,080h,01fh,040h,00fh,0a0h,007h,010h,007h,020h	; 3575  ......?..@..... 
	defb 007h,050h,007h,0a0h,00fh,000h,007h,0a0h,007h,050h,007h,0a0h,003h,050h,003h,0a8h	; 3585  .P.......P...P..
	defb 007h,050h,00fh,0a0h,01fh,040h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3595  .P...@?.........
	defb 0ffh,000h,0ffh,000h,080h,080h,000h,000h,000h,000h,000h,000h,0f8h,000h,0f0h,005h	; 35a5  ................
	defb 0f0h,000h,0f0h,004h,0e0h,00ah,0c0h,015h,0c0h,00ah,0c0h,015h,0e0h,00ah,0e0h,005h	; 35b5  ................
	defb 0e0h,008h,0f0h,005h,0f0h,002h,0f0h,005h,0f8h,000h,0ffh,000h,03eh,000h,000h,041h	; 35c5  ............>..A
	defb 000h,0aah,000h,045h,000h,028h,000h,045h,000h,08ah,000h,055h,000h,0aah,000h,055h	; 35d5  ...E.(.E...U...U
	defb 000h,0aah,000h,055h,000h,088h,077h,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 35e5  ...U..w.........
	defb 03fh,080h,03fh,000h,03fh,080h,07fh,000h,07fh,000h,07fh,000h,03fh,080h,03fh,000h	; 35f5  ?.?.?.......?.?.
	defb 03fh,080h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h	; 3605  ?...............
	defb 000h,000h,000h,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0fch,001h,0f8h,002h	; 3615  ................
	defb 0fch,001h,0fch,000h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3625  ................
	defb 0ffh,000h,0ffh,000h,01dh,000h,000h,0a2h,000h,015h,000h,0aah,000h,045h,000h,0aah	; 3635  .............E..
	defb 000h,055h,000h,0aah,000h,055h,000h,0aah,001h,040h,0bfh,000h,0ffh,000h,0ffh,000h	; 3645  .U...U...@......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,080h,07fh,000h,07fh,000h	; 3655  ..........?.....
	defb 07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3665  ................
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3675  ................
	defb 000h,000h,000h,000h,0ffh,000h,0fdh,002h,0fah,005h,0f5h,00ah,0ffh,000h,0fbh,000h	; 3685  ................
	defb 0feh,000h,0fch,002h,0d9h,004h,0bbh,000h,0dfh,000h,08dh,020h,087h,050h,0c7h,028h	; 3695  ........... .P.(
	defb 0f7h,000h,0ffh,000h,082h,055h,0c2h,028h,0e1h,014h,0ffh,000h,0fah,005h,0ffh,000h	; 36a5  .....U.(........
	defb 0e8h,015h,0f3h,008h,0e7h,010h,0fch,002h,0e9h,014h,0f2h,008h,0fbh,004h,0ffh,000h	; 36b5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,057h,0a8h,0feh,001h,0ddh,022h,0aeh,011h,0ddh,002h	; 36c5  ......W...."....
	defb 0f7h,000h,05fh,080h,078h,005h,078h,082h,06ch,001h,07fh,080h,0c7h,010h,005h,0a8h	; 36d5  .._.x.x.l.......
	defb 0d7h,000h,0c5h,008h,0c7h,010h,0adh,000h,05eh,000h,0bdh,002h,0e6h,011h,0a7h,008h	; 36e5  ........^.......
	defb 0feh,001h,0d7h,028h,0aah,050h,050h,02ah,0bdh,000h,0d7h,028h,0eah,014h,057h,0a8h	; 36f5  ...(.PP*...(..W.
	defb 0bfh,000h,0ffh,000h,0ffh,000h,0f7h,008h,0eah,015h,0f7h,008h,0beh,001h,0ffh,000h	; 3705  ................
	defb 06ah,015h,0dfh,020h,0afh,050h,0fdh,000h,08fh,050h,08fh,020h,05dh,000h,0f7h,008h	; 3715  j.. .P...P. ]...
	defb 0eeh,011h,057h,0a8h,076h,001h,077h,088h,056h,001h,077h,088h,0ddh,000h,0ffh,000h	; 3725  ..W.v.w.V.w.....
	defb 0bbh,000h,0fdh,002h,0eah,015h,07dh,082h,0afh,050h,0b7h,008h,0aah,055h,0bfh,000h	; 3735  ......}..P...U..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,080h,0afh,050h,0ffh,000h,0afh,050h,0f7h,008h	; 3745  .........P...P..
	defb 0afh,050h,0ffh,000h,06bh,014h,0fdh,002h,05bh,004h,0ffh,000h,0abh,044h,0ffh,000h	; 3755  .P..k...[....D..
	defb 0bfh,040h,077h,088h,0bbh,044h,0f7h,008h,0bfh,040h,0f5h,00ah,0ffh,000h,0ffh,000h	; 3765  .@w..D...@......
	defb 04bh,014h,0afh,000h,0e3h,014h,047h,0a8h,0cfh,010h,05fh,0a0h,0ffh,000h,0ffh,000h	; 3775  K.....G..._.....
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 3785  ................
	defb 0ffh,000h,0ffh,000h,0feh,001h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3795  ................
	defb 0feh,001h,0ffh,000h,0fbh,004h,0fdh,002h,0fdh,000h,0ffh,000h,0ffh,000h,0fdh,002h	; 37a5  ................
	defb 0fdh,000h,0feh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37b5  ................
	defb 0ffh,000h,06bh,080h,036h,048h,0f6h,001h,0d7h,020h,05dh,082h,0b5h,000h,0dfh,020h	; 37c5  ..k.6H... ].... 
	defb 0f7h,008h,0b5h,000h,0fbh,004h,06bh,080h,07eh,001h,0dbh,000h,07eh,080h,0ebh,014h	; 37d5  ......k.~...~...
	defb 0a6h,049h,0ffh,000h,0c7h,028h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37e5  .I...(..........
	defb 0ffh,000h,06ah,095h,077h,008h,057h,000h,0cdh,020h,0ebh,010h,07dh,080h,0d7h,020h	; 37f5  ..j.w.W.. ..}.. 
	defb 057h,008h,0edh,012h,0efh,000h,0bdh,002h,0b5h,048h,0f7h,000h,07eh,080h,0ebh,014h	; 3805  W........H..~...
	defb 0afh,040h,0f6h,009h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3815  .@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0bfh,040h,0bfh,000h,0ffh,000h,0dfh,020h,05fh,000h	; 3825  .......@..... _.
	defb 0ffh,000h,07fh,080h,05fh,020h,07fh,080h,0dfh,020h,0dfh,000h,0bfh,040h,0ffh,000h	; 3835  ...._ ... ...@..
	defb 080h,080h,000h,000h,000h,000h,080h,080h,0ffh,000h,0f2h,00dh,0ffh,000h,0f5h,002h	; 3845  ................
	defb 0f7h,008h,0fdh,002h,0fdh,000h,0efh,010h,0ffh,000h,0f5h,002h,0fdh,000h,0fah,005h	; 3855  ................
	defb 0f3h,008h,0feh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,008h,0b6h,041h,0beh,000h	; 3865  .............A..
	defb 0efh,000h,0bbh,000h,06bh,094h,06fh,000h,0ddh,022h,05dh,000h,0f6h,001h,0dfh,020h	; 3875  ....k.o.."].... 
	defb 0d7h,008h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h,000h,000h,080h,080h	; 3885  ................
	defb 0ffh,000h,0feh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,002h,0fdh,000h,0ffh,000h	; 3895  ................
	defb 0ffh,000h,0feh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 38a5  ................
	defb 0ffh,000h,0f7h,008h,057h,080h,06fh,000h,03dh,082h,0adh,050h,0ebh,004h,05fh,080h	; 38b5  ....W.o.=..P.._.
	defb 055h,002h,0dfh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 38c5  U.. ............
	defb 080h,000h,000h,000h,046h,0c6h,0c6h,000h,046h,046h,0c6h,000h,080h,000h,000h,000h	; 38d5  ....F...FF......
	defb 0f0h,000h,0e0h,000h,0c0h,00bh,0e0h,003h,0f0h,001h,0fch,000h,0feh,000h,0ffh,000h	; 38e5  ................
	defb 0feh,000h,0fch,000h,0f8h,000h,0f0h,002h,0f0h,003h,0f0h,003h,0e0h,007h,0c0h,00eh	; 38f5  ................
	defb 0c0h,00fh,0c0h,00ch,0e0h,001h,0f0h,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3905  ................
	defb 0cch,000h,080h,011h,080h,013h,0c0h,00fh,0e0h,007h,0e0h,007h,0c0h,00fh,0c0h,007h	; 3915  ................
	defb 008h,01fh,07dh,0eeh,086h,007h,01fh,03bh,07ch,07bh,0f4h,06bh,056h,0ach,02ch,02ch	; 3925  ..}....;|{.kV.,,
	defb 000h,036h,000h,09fh,000h,0c0h,000h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3935  .6......?.......
	defb 033h,000h,001h,088h,001h,0c8h,003h,0f0h,007h,0e0h,007h,0e0h,003h,0f0h,003h,0e0h	; 3945  3...............
	defb 001h,010h,000h,0f8h,000h,07eh,000h,0f7h,000h,0e1h,000h,0e0h,000h,0f8h,000h,0dch	; 3955  .....~..........
	defb 03eh,0deh,02fh,0d6h,06ah,035h,034h,034h,000h,06ch,000h,0f9h,000h,003h,000h,000h	; 3965  >./.j544.l......
	defb 0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,000h,007h,000h,003h,0d0h,007h,0c0h	; 3975  ................
	defb 00fh,080h,03fh,000h,07fh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,00fh,040h	; 3985  ..?.......?....@
	defb 00fh,0c0h,00fh,0c0h,007h,0e0h,003h,070h,003h,0f0h,003h,030h,007h,080h,00fh,000h	; 3995  .......p...0....
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,046h,0c6h,000h,046h,046h	; 39a5  ...........F..FF
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,0f8h,000h	; 39b5  ................
	defb 0f0h,002h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h	; 39c5  ................
	defb 0f8h,001h,0f0h,003h,0f0h,003h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39d5  ................
	defb 0ffh,000h,0ffh,000h,0cch,000h,080h,013h,0c0h,00fh,0e0h,007h,040h,007h,000h,000h	; 39e5  ............@...
	defb 000h,0bdh,000h,0f6h,007h,00fh,03bh,074h,0abh,0d4h,094h,09ah,000h,04fh,000h,000h	; 39f5  ......;t.....O..
	defb 0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,06fh,000h,007h,090h	; 3a05  ............o...
	defb 00fh,0e0h,01fh,0c0h,01fh,0c0h,004h,020h,000h,07bh,000h,0efh,000h,0c0h,003h,0f0h	; 3a15  ....... .{......
	defb 000h,0b8h,000h,05ch,000h,0a9h,000h,06fh,000h,06bh,000h,0dbh,000h,0f4h,000h,000h	; 3a25  ...\...o.k......
	defb 00bh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a35  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h	; 3a45  ................
	defb 0ffh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh,080h,01fh,080h,03fh,000h	; 3a55  ....?.?.......?.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,046h,000h	; 3a65  ..............F.
	defb 046h,046h,080h,080h,0fah,000h,0f0h,005h,0f8h,003h,0c8h,003h,080h,034h,0c0h,01fh	; 3a75  FF...........4..
	defb 0e0h,003h,0f0h,005h,0e0h,00ah,0c0h,01ch,0c0h,016h,080h,02bh,0c0h,000h,0ffh,000h	; 3a85  ...........+....
	defb 0ffh,000h,0ffh,000h,0bfh,000h,01fh,040h,03fh,080h,017h,080h,003h,068h,003h,0d8h	; 3a95  .......@?....h..
	defb 007h,0e0h,00fh,0a0h,007h,0b0h,003h,058h,001h,0cch,001h,0d4h,003h,000h,0ffh,000h	; 3aa5  .......X........
	defb 0ffh,000h,0ffh,000h,080h,080h,000h,000h,046h,000h,080h,080h,0fch,000h,0f8h,002h	; 3ab5  ........F.......
	defb 0f0h,003h,0e0h,008h,0e0h,00fh,0f0h,003h,0f0h,006h,0e0h,00dh,0e0h,00ah,0f0h,007h	; 3ac5  ................
	defb 0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,080h	; 3ad5  ..............?.
	defb 01fh,080h,00fh,060h,00fh,0a0h,01fh,0c0h,01fh,040h,00fh,0a0h,007h,050h,00fh,0c0h	; 3ae5  ...`.....@...P..
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h	; 3af5  ?...............
	defb 046h,046h,0c6h,046h,046h,046h,046h,046h,000h,000h,000h,000h,0ffh,000h,0ffh,000h	; 3b05  FF.FFFFF........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0e0h,000h,0c0h,00bh,0e0h,003h,0f0h,001h	; 3b15  ................
	defb 0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b25  ................
	defb 0ffh,000h,0fch,000h,0f8h,000h,0f0h,003h,0f0h,003h,0f0h,003h,0e0h,007h,0e0h,007h	; 3b35  ................
	defb 0f0h,003h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,000h,0c4h,000h	; 3b45  ................
	defb 080h,011h,080h,013h,0c0h,00fh,0c0h,007h,040h,00fh,000h,007h,000h,009h,000h,0beh	; 3b55  ........@.......
	defb 000h,0ffh,000h,09dh,000h,00eh,000h,016h,080h,013h,000h,02fh,01fh,03bh,03ch,07bh	; 3b65  .........../.;<{
	defb 0f7h,06ch,09bh,0b6h,000h,02ch,000h,02ch,000h,0ach,000h,016h,000h,003h,0e0h,000h	; 3b75  .l...,.,........
	defb 0fch,000h,0ffh,000h,077h,000h,023h,000h,001h,088h,001h,0c8h,003h,0f0h,003h,0e0h	; 3b85  ....w.#.........
	defb 002h,0f0h,000h,0e0h,000h,090h,000h,07dh,000h,0ffh,000h,079h,000h,0f0h,000h,0e8h	; 3b95  .......}...y....
	defb 001h,0c8h,000h,0f4h,001h,0f8h,000h,0dch,000h,03ch,000h,0deh,000h,0efh,000h,034h	; 3ba5  .........<.....4
	defb 000h,0d9h,000h,06dh,000h,034h,000h,034h,000h,035h,000h,068h,002h,0c0h,007h,000h	; 3bb5  ...m.4.4.5.h....
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,02fh,000h	; 3bc5  ?............./.
	defb 007h,000h,003h,0d0h,007h,0c0h,00fh,080h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h	; 3bd5  ..........?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h	; 3be5  ............?.?.
	defb 01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,000h,03fh,000h,0ffh,000h	; 3bf5  ............?...
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,046h,046h,000h,046h,046h,000h,000h,000h,000h	; 3c05  .......FF.FF....
	defb 0ffh,000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,002h,0f8h,000h,0fch,000h,0feh,000h	; 3c15  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h	; 3c25  ................
	defb 0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c35  ................
	defb 0e0h,000h,0c0h,009h,040h,00bh,000h,007h,000h,087h,000h,083h,000h,07ch,000h,04dh	; 3c45  ....@........|.M
	defb 000h,006h,080h,00bh,0c0h,00fh,000h,01ch,000h,03bh,000h,0b4h,000h,0cbh,000h,096h	; 3c55  .........;......
	defb 000h,094h,000h,00ah,000h,001h,0f0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c65  ................
	defb 007h,000h,003h,090h,000h,0d0h,000h,0e0h,000h,0e3h,000h,0c3h,000h,03eh,000h,074h	; 3c75  .............>.t
	defb 001h,0c0h,003h,090h,003h,0f0h,001h,038h,001h,0d8h,000h,028h,000h,0d6h,000h,06bh	; 3c85  .......8...(...k
	defb 000h,02bh,000h,050h,004h,080h,00fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c95  .+.P............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 3ca5  ........?.?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h	; 3cb5  ..............?.
	defb 03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3cc5  ?...............
	defb 080h,080h,046h,000h,046h,046h,080h,080h,0fah,000h,0f0h,005h,0e0h,003h,0c0h,013h	; 3cd5  ..F.FF..........
	defb 0c0h,01eh,0e0h,007h,0f0h,005h,0f0h,003h,0e0h,007h,0c0h,016h,0c0h,019h,0c0h,016h	; 3ce5  ................
	defb 0e8h,002h,0fch,001h,0feh,000h,0ffh,000h,05fh,000h,00fh,0a0h,007h,0c0h,003h,0c8h	; 3cf5  ........_.......
	defb 003h,078h,007h,0e0h,00fh,0a0h,00fh,0c0h,00fh,0e0h,00fh,020h,007h,0b0h,003h,048h	; 3d05  .x......... ...H
	defb 007h,060h,01fh,080h,07fh,000h,0ffh,000h,080h,080h,046h,000h,046h,000h,080h,080h	; 3d15  .`........F.F...
	defb 0fdh,000h,0f0h,002h,0e0h,00bh,0e0h,00eh,0f0h,003h,0f8h,003h,0f0h,007h,0f0h,006h	; 3d25  ................
	defb 0e0h,00dh,0e0h,00ah,0f0h,003h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3d35  ................
	defb 07fh,000h,01fh,080h,00fh,0a0h,00fh,0e0h,01fh,0c0h,01fh,040h,01fh,0c0h,01fh,040h	; 3d45  ...........@...@
	defb 00fh,060h,00fh,0a0h,01fh,080h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3d55  .`..............
	defb 000h,080h,000h,000h,046h,046h,0c6h,000h,046h,0c6h,0c6h,046h,000h,046h,000h,000h	; 3d65  ....FF..F..F.F..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0f8h,000h,0f0h,002h,0f8h,000h,0fch,000h	; 3d75  ................
	defb 0ffh,000h,0fch,000h,0f8h,000h,0f0h,003h,0f0h,003h,0e0h,006h,0c0h,00eh,0c0h,00eh	; 3d85  ................
	defb 0e0h,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3d95  ................
	defb 0fch,000h,0f8h,001h,0f8h,001h,03ch,000h,00ch,000h,000h,0c1h,000h,0f0h,000h,03ch	; 3da5  ......<........<
	defb 000h,00fh,0c0h,003h,0f0h,001h,0f8h,001h,0f0h,001h,0e0h,003h,0c0h,00fh,080h,01fh	; 3db5  ................
	defb 03eh,03ch,0f9h,0e6h,0c9h,097h,02eh,02ch,000h,02ch,080h,01ch,0c0h,007h,0e0h,000h	; 3dc5  ><.....,.,......
	defb 0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,083h,000h,001h,038h,000h,07ch,000h,0fdh	; 3dd5  ...........8.|..
	defb 000h,0fdh,000h,0feh,000h,0fch,000h,03ch,0c0h,0fch,0bfh,0cfh,0dch,0f8h,0f8h,0fch	; 3de5  .......<........
	defb 0feh,00eh,0efh,037h,0dbh,0ebh,035h,015h,000h,014h,000h,014h,000h,02ch,000h,0f8h	; 3df5  ...7..5......,..
	defb 000h,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h	; 3e05  ..............?.
	defb 03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00bh,000h,001h,000h,000h,0f4h	; 3e15  ?...............
	defb 001h,0f0h,003h,000h,00fh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 3e25  ............?.?.
	defb 03fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h,0a0h,007h,0e0h,007h,0e0h	; 3e35  ?...............
	defb 00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,000h,000h,080h,046h,046h,000h,046h,046h	; 3e45  ...........FF.FF
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h,0ffh,000h	; 3e55  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 3e65  ................
	defb 0fch,001h,0feh,000h,0feh,000h,0fch,001h,01eh,000h,000h,0a1h,000h,01ch,0e0h,007h	; 3e75  ................
	defb 0f8h,001h,0fch,001h,0f8h,003h,0e0h,007h,080h,01eh,000h,079h,000h,0f4h,000h,0cbh	; 3e85  ...........y....
	defb 000h,0d6h,000h,014h,0e0h,00eh,0f0h,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e95  ................
	defb 0ffh,000h,0ffh,000h,085h,000h,000h,07ah,001h,0fch,003h,0f8h,003h,078h,003h,080h	; 3ea5  .......z.....x..
	defb 000h,07ch,000h,09fh,000h,0b0h,007h,0f0h,003h,078h,001h,0dch,001h,06ch,000h,0d6h	; 3eb5  .|.......x...l..
	defb 000h,06fh,000h,02bh,000h,02ah,000h,0f3h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ec5  .o.+.*..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ed5  ................
	defb 01fh,000h,00fh,0a0h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ee5  ................
	defb 07fh,000h,07fh,000h,03fh,080h,03fh,080h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ef5  ....?.?.........
	defb 0ffh,000h,0ffh,000h,080h,080h,046h,000h,046h,046h,080h,080h,0ffh,000h,0eeh,000h	; 3f05  ......F.FF......
	defb 0c2h,010h,0e0h,004h,0f8h,003h,0fch,001h,0fch,001h,0f0h,003h,0e0h,00eh,0c0h,019h	; 3f15  ................
	defb 0c0h,01ah,0e0h,003h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,057h,000h,003h,0a8h	; 3f25  ............W...
	defb 007h,0f0h,007h,070h,001h,060h,000h,0beh,001h,0f0h,00fh,0e0h,007h,070h,007h,090h	; 3f35  ...p.`.......p..
	defb 003h,058h,001h,024h,001h,0ech,003h,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h	; 3f45  .X.$............
	defb 046h,000h,080h,080h,0ffh,000h,0fah,000h,0f0h,004h,0f8h,003h,0fch,001h,0f8h,001h	; 3f55  F...............
	defb 0f0h,007h,0e0h,00dh,0e0h,00bh,0f0h,002h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f65  ................
	defb 0ffh,000h,0ffh,000h,07fh,000h,01fh,080h,00fh,0e0h,00fh,0c0h,007h,070h,00fh,0c0h	; 3f75  .............p..
	defb 01fh,0c0h,00fh,060h,00fh,0a0h,007h,0d0h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f85  ...`............
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,080h,046h,0c6h,0c6h,000h,046h,0c6h,0c6h,000h	; 3f95  ........F...F...
	defb 000h,000h,000h,080h,0ffh,000h,0ffh,000h,0f8h,000h,0f0h,000h,0e0h,007h,0c0h,008h	; 3fa5  ................
	defb 0c0h,008h,0e0h,007h,0f0h,000h,0e0h,000h,0c0h,00bh,0e0h,003h,0f0h,001h,0fch,000h	; 3fb5  ................
	defb 0fch,000h,0f8h,001h,0f0h,003h,0f0h,002h,0f0h,002h,0f0h,003h,0f8h,001h,0fch,000h	; 3fc5  ................
	defb 0feh,000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,003h,060h,007h,020h,007h,000h,087h	; 3fd5  ..........`. ...
	defb 000h,087h,000h,087h,048h,01fh,07dh,0eeh,096h,037h,0f8h,0afh,017h,00bh,01ch,03bh	; 3fe5  ....H.}..7.....;
	defb 0f6h,0ech,02ch,02ch,080h,016h,0c0h,00fh,0e0h,000h,0f0h,000h,0ffh,000h,0ffh,000h	; 3ff5  ..,,............
	defb 0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,00fh,0c0h,006h,0e0h,004h,0e0h,000h,0e1h	; 4005  ....?...........
	defb 000h,0e1h,000h,0e1h,012h,0f8h,07eh,0f7h,0e9h,0ech,01fh,0f5h,0e8h,0d0h,038h,0dch	; 4015  ......~.......8.
	defb 06fh,037h,034h,034h,001h,068h,003h,0f0h,007h,000h,00fh,000h,0ffh,000h,0ffh,000h	; 4025  o744.h..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,00fh,000h,007h,0e0h,003h,010h	; 4035  ................
	defb 003h,010h,007h,0e0h,00fh,000h,007h,000h,003h,0d0h,007h,0c0h,00fh,080h,03fh,000h	; 4045  ..............?.
	defb 03fh,000h,01fh,080h,00fh,0c0h,00fh,040h,00fh,040h,00fh,0c0h,01fh,080h,03fh,000h	; 4055  ?......@.@....?.
	defb 07fh,000h,0ffh,000h,000h,080h,080h,046h,046h,000h,046h,046h,000h,000h,000h,080h	; 4065  .......FF.FF....
	defb 0ffh,000h,0ffh,000h,0feh,000h,0fch,001h,0feh,000h,0feh,000h,0fch,001h,0feh,000h	; 4075  ................
	defb 0feh,000h,03ch,001h,018h,0c3h,008h,023h,008h,0e3h,000h,010h,000h,05eh,000h,07bh	; 4085  ..<....#.....^.{
	defb 080h,00dh,080h,03eh,000h,047h,000h,046h,000h,04dh,080h,03ah,0c0h,00ah,0f0h,007h	; 4095  ...>.G.F.M.:....
	defb 0f8h,003h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40a5  ................
	defb 03fh,000h,01eh,0c0h,00ch,0e1h,008h,0e2h,000h,0e3h,000h,014h,000h,0bdh,000h,077h	; 40b5  ?..............w
	defb 000h,0ech,000h,01fh,000h,0e8h,000h,018h,000h,0edh,000h,016h,001h,014h,003h,028h	; 40c5  ...............(
	defb 007h,0f0h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40d5  ................
	defb 0ffh,000h,07fh,000h,03fh,080h,01fh,040h,03fh,080h,07fh,000h,03fh,080h,03fh,080h	; 40e5  ....?..@?...?.?.
	defb 07fh,000h,07fh,000h,03fh,080h,03fh,080h,03fh,080h,07fh,000h,0ffh,000h,0ffh,000h	; 40f5  ....?.?.?.......
	defb 080h,080h,046h,000h,046h,046h,000h,080h,0fbh,000h,0f0h,004h,0e0h,00ah,0e0h,006h	; 4105  ..F.FF..........
	defb 0e0h,00dh,0f0h,007h,0f8h,003h,0f0h,004h,0f0h,004h,0f8h,003h,0fch,001h,0feh,000h	; 4115  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bdh,000h,000h,042h,000h,0e5h,000h,0e6h	; 4125  ...........B....
	defb 000h,09ah,000h,0f6h,000h,09ch,000h,0f2h,000h,0f2h,001h,09ch,003h,098h,007h,0f0h	; 4135  ................
	defb 00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h	; 4145  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h,046h,000h,080h,080h	; 4155  ............F...
	defb 0feh,000h,0fch,001h,0fch,001h,0fch,001h,0fch,001h,0feh,000h,0fch,001h,0fch,001h	; 4165  ................
	defb 0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4175  ................
	defb 0dbh,000h,001h,024h,001h,0e4h,001h,05ch,001h,0f4h,003h,0d8h,001h,0fch,001h,074h	; 4185  ...$...\.......t
	defb 003h,0d8h,007h,070h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4195  ...p............
	defb 000h,000h,000h,000h,046h,0c6h,0c6h,000h,046h,0c6h,0c6h,000h,000h,000h,000h,000h	; 41a5  ....F...F.......
	defb 0f8h,000h,0f0h,000h,0e0h,007h,0c0h,008h,0c0h,008h,0e0h,007h,0e0h,000h,0c0h,00bh	; 41b5  ................
	defb 0e0h,003h,0f0h,001h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 41c5  ................
	defb 0feh,000h,0fch,000h,0f8h,001h,0f0h,003h,0f0h,002h,0f0h,002h,0f0h,003h,0f8h,001h	; 41d5  ................
	defb 0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 41e5  ................
	defb 0ffh,000h,07ch,000h,038h,000h,010h,083h,000h,087h,000h,087h,000h,057h,000h,037h	; 41f5  ..|.8........W.7
	defb 00bh,0bch,0ffh,09dh,00eh,036h,037h,06bh,07ch,0ffh,0afh,017h,00bh,01ch,03bh,0f6h	; 4205  .....67k|.....;.
	defb 000h,0ech,000h,02ch,000h,02ch,080h,016h,0c0h,003h,0e0h,000h,0fch,000h,0ffh,000h	; 4215  ...,.,..........
	defb 0ffh,000h,03fh,000h,01eh,000h,00ch,0c0h,004h,0e0h,000h,0e0h,000h,0e9h,000h,0ech	; 4225  ..?.............
	defb 0d0h,03dh,0ffh,079h,0f0h,0ech,0ech,0d4h,03eh,0feh,0f5h,0e8h,0d0h,038h,0dch,06fh	; 4235  .=.y....>....8.o
	defb 000h,037h,000h,034h,000h,034h,001h,068h,003h,0c0h,007h,000h,01fh,000h,0ffh,000h	; 4245  .7.4.4.h........
	defb 08fh,000h,007h,000h,003h,070h,001h,088h,001h,088h,003h,0f0h,007h,000h,003h,0d0h	; 4255  .....p..........
	defb 007h,0c0h,00fh,080h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4265  ......?.........
	defb 07fh,000h,07fh,000h,03fh,000h,01fh,080h,00fh,040h,00fh,040h,00fh,0c0h,01fh,080h	; 4275  ....?....@.@....
	defb 03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4285  ?...............
	defb 000h,080h,080h,046h,046h,000h,046h,046h,000h,000h,000h,080h,0ffh,000h,0feh,000h	; 4295  ...FF.FF........
	defb 0fch,001h,0feh,000h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,03fh,000h,01eh,0c0h	; 42a5  ............?...
	defb 00ch,021h,000h,0e3h,000h,04bh,000h,043h,080h,03ch,080h,026h,0c0h,00fh,0e0h,00dh	; 42b5  .!...K.C.<.&....
	defb 0c0h,01eh,080h,02bh,000h,045h,000h,046h,000h,04dh,080h,03ah,0c0h,00ah,0f0h,005h	; 42c5  ...+.E.F.M.:....
	defb 0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03eh,000h	; 42d5  ..............>.
	defb 01ch,0c1h,000h,0e1h,000h,0edh,000h,0e1h,000h,01fh,000h,0bah,001h,06ch,001h,0ech	; 42e5  .............l..
	defb 001h,01ch,000h,0f6h,000h,0e9h,000h,018h,000h,0ech,000h,017h,000h,014h,003h,028h	; 42f5  ...............(
	defb 007h,0c0h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,0c0h	; 4305  ..?.........?...
	defb 00fh,020h,01fh,0c0h,03fh,000h,03fh,080h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4315  . ..?.?.........
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,080h,03fh,080h,07fh,000h,080h,080h,000h,000h	; 4325  ......?.?.......
	defb 046h,046h,000h,080h,0f5h,000h,0e0h,00ah,0f0h,006h,0e0h,00ch,0f0h,003h,0f8h,002h	; 4335  FF..............
	defb 0fch,001h,0fch,001h,0f8h,003h,0f0h,004h,0f0h,004h,0f8h,003h,0fch,000h,0ffh,000h	; 4345  ................
	defb 0ffh,000h,0ffh,000h,0bdh,000h,008h,042h,000h,0e5h,000h,0eah,001h,01ch,003h,0d8h	; 4355  .......B........
	defb 003h,0e8h,003h,098h,001h,0fch,000h,092h,000h,0e2h,001h,09ch,003h,098h,007h,020h	; 4365  ............... 
	defb 09fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4375  ................
	defb 0ffh,000h,0ffh,000h,080h,080h,000h,000h,046h,000h,080h,080h,0ffh,000h,0feh,000h	; 4385  ........F.......
	defb 0fch,001h,0feh,000h,0feh,000h,0ffh,000h,0feh,000h,0fch,001h,0fch,001h,0feh,000h	; 4395  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,05bh,000h,001h,0a4h	; 43a5  ............[...
	defb 001h,06ch,003h,098h,003h,0f8h,007h,050h,003h,0f8h,001h,054h,001h,064h,003h,0d8h	; 43b5  .l.....P...T.d..
	defb 027h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,080h	; 43c5  '...............
	defb 046h,046h,0c6h,000h,046h,0c6h,0c6h,000h,046h,000h,000h,000h,0fch,000h,0f8h,001h	; 43d5  FF..F...F.......
	defb 0f0h,002h,0f0h,002h,0f8h,001h,0fch,000h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h	; 43e5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f8h,001h	; 43f5  ................
	defb 0f8h,001h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,01fh,000h,00fh,0c0h	; 4405  ................
	defb 006h,020h,006h,020h,006h,0e0h,000h,010h,000h,060h,000h,070h,000h,03fh,080h,00fh	; 4415  . . .....`.p.?..
	defb 0c0h,001h,0e0h,005h,080h,00dh,000h,01dh,000h,07dh,000h,0deh,08bh,005h,00dh,09eh	; 4425  .........}......
	defb 0f9h,077h,02eh,02ch,000h,02ch,080h,01ch,0c0h,007h,0e0h,000h,0f8h,000h,0ffh,000h	; 4435  .w.,.,..........
	defb 0ffh,000h,0ffh,000h,081h,000h,000h,03ch,000h,07eh,000h,07eh,000h,07eh,000h,0feh	; 4445  .......<.~.~.~..
	defb 000h,0fch,000h,03ch,0c0h,0fch,0bfh,0cfh,0dch,0fah,0fah,0f7h,00fh,0f7h,0ech,018h	; 4455  ...<............
	defb 0d8h,0ech,034h,017h,000h,016h,000h,014h,001h,028h,003h,0f0h,007h,000h,00fh,000h	; 4465  ..4......(......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,063h,000h,041h,000h,000h,01ch	; 4475  ..........c.A...
	defb 000h,022h,000h,022h,000h,03ch,001h,040h,003h,020h,001h,0f4h,003h,0e0h,007h,000h	; 4485  .".".<.@. ......
	defb 01fh,000h,03fh,000h,03fh,000h,01fh,080h,00fh,0c0h,00fh,040h,00fh,040h,00fh,040h	; 4495  ..?.?......@.@.@
	defb 00fh,0c0h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44a5  ....?...........
	defb 0ffh,000h,0ffh,000h,080h,080h,080h,046h,046h,000h,046h,0c6h,000h,000h,000h,080h	; 44b5  .......FF.F.....
	defb 0cfh,000h,087h,030h,003h,048h,083h,030h,0c0h,00ch,0f0h,007h,0f8h,000h,0f8h,002h	; 44c5  ...0.H.0........
	defb 0e0h,006h,0c0h,01ah,080h,021h,080h,022h,080h,037h,080h,03ch,0c0h,01bh,0e0h,00ah	; 44d5  .....!.".7.<....
	defb 0f0h,007h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44e5  ................
	defb 0c7h,000h,083h,038h,001h,07ch,001h,07ch,001h,03ch,001h,0c0h,000h,0beh,000h,0cfh	; 44f5  ...8.|.|.<......
	defb 0d8h,0fah,08fh,0edh,018h,0ech,035h,017h,000h,014h,003h,0f0h,00fh,000h,0ffh,000h	; 4505  ......5.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,000h,087h,030h	; 4515  ...............0
	defb 003h,048h,007h,070h,00fh,040h,007h,0d0h,00fh,000h,0ffh,000h,07fh,000h,03fh,080h	; 4525  .H.p.@........?.
	defb 03fh,080h,03fh,080h,03fh,080h,07fh,000h,080h,080h,000h,000h,046h,046h,000h,080h	; 4535  ?.?.?.......FF..
	defb 0f8h,000h,0f0h,007h,0f8h,002h,0fch,001h,0feh,000h,0feh,000h,0fch,001h,0f8h,002h	; 4545  ................
	defb 0f8h,002h,0f8h,003h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4555  ................
	defb 0efh,000h,047h,010h,002h,038h,000h,099h,000h,065h,000h,0afh,000h,0bch,001h,04ch	; 4565  ..G..8...e.....L
	defb 000h,07eh,000h,092h,000h,012h,001h,0dch,003h,030h,0cfh,000h,0ffh,000h,0ffh,000h	; 4575  .~.......0......
	defb 0ffh,000h,07fh,000h,03fh,080h,01fh,040h,03fh,080h,07fh,000h,0ffh,000h,0ffh,000h	; 4585  ....?..@?.......
	defb 080h,080h,000h,080h,046h,000h,000h,080h,0feh,000h,0fch,001h,0feh,000h,0ffh,000h	; 4595  ....F...........
	defb 0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,06fh,000h,004h,090h,000h,09bh,000h,062h	; 45a5  ........o......b
	defb 000h,05eh,001h,048h,001h,0bch,001h,0d4h,001h,054h,083h,038h,0c7h,000h,0ffh,000h	; 45b5  .^.H.....T.8....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h	; 45c5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,006h,006h,080h,000h,000h,000h,000h,0c0h	; 45d5  ................
	defb 000h,080h,006h,086h,086h,000h,006h,006h,086h,086h,006h,006h,006h,006h,086h,086h	; 45e5  ................
	defb 086h,086h,086h,086h,006h,006h,006h,086h,006h,006h,006h,000h,000h,000h,000h,000h	; 45f5  ................
	defb 006h,006h,006h,006h,080h,006h,000h,080h,080h,080h,080h,000h,000h,006h,006h,000h	; 4605  ................
	defb 016h,000h,02dh,000h,017h,000h,02bh,080h,017h,080h,00bh,080h,016h,0c0h,00bh,0e0h	; 4615  ..-...+.........
	defb 005h,0e0h,002h,0e0h,005h,0f0h,002h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh	; 4625  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h	; 4635  ................
	defb 001h,0f0h,002h,0e0h,005h,0c0h,00bh,0c0h,007h,0c0h,00bh,080h,017h,080h,00fh,080h	; 4645  ................
	defb 017h,080h,00bh,080h,017h,0c0h,00bh,0e0h,005h,0e0h,003h,0e0h,005h,0f0h,002h,0e0h	; 4655  ................
	defb 001h,0c0h,00ah,080h,016h,080h,00eh,080h,014h,000h,02ch,000h,01dh,000h,02ch,05dh	; 4665  ..........,...,]
	defb 02ch,056h,02eh,057h,02fh,017h,02bh,080h,015h,0c0h,00ah,0e0h,005h,0f0h,002h,0f8h	; 4675  ,V.W/.+.........
	defb 000h,0fch,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh	; 4685  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,00bh,016h,00bh,095h,0cbh,0c5h,0e2h,0e1h,0f0h	; 4695  ................
	defb 0b8h,07ch,0beh,07fh,0afh,05bh,02fh,080h,015h,0c0h,00bh,0e0h,005h,0e0h,002h,0e0h	; 46a5  .|...[/.........
	defb 001h,0e0h,000h,0c0h,008h,0c0h,004h,0c0h,00bh,0e0h,005h,0e0h,003h,0e0h,005h,080h	; 46b5  ................
	defb 002h,000h,001h,000h,052h,000h,0a9h,000h,058h,000h,0fch,000h,0feh,000h,0feh,000h	; 46c5  ....R...X.......
	defb 0f1h,000h,0c0h,008h,081h,010h,082h,085h,0cah,0c5h,0eah,0f5h,07bh,0fbh,0bdh,06eh	; 46d5  ............{..n
	defb 0bfh,057h,02fh,016h,08bh,045h,082h,000h,061h,000h,0b0h,000h,058h,001h,0b8h,001h	; 46e5  .W/..E..a...X...
	defb 058h,000h,0ach,000h,0c4h,000h,0f0h,000h,0feh,000h,0ffh,000h,05fh,000h,0afh,000h	; 46f5  X..........._...
	defb 055h,000h,00ah,000h,005h,080h,008h,080h,016h,0c0h,00bh,0c0h,007h,0c0h,00bh,0c0h	; 4705  U...............
	defb 007h,0c0h,00bh,080h,017h,000h,02fh,000h,057h,000h,03fh,000h,07eh,000h,03ch,0ffh	; 4715  ....../.W.?.~.<.
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0b8h,0bch,0deh,0cdh,0e2h,075h,0fah,079h,0bch	; 4725  ............u.y.
	defb 05dh,03eh,05eh,02fh,097h,08fh,0d7h,0ebh,077h,0f9h,0beh,07fh,0b7h,05fh,02bh,005h	; 4735  ]>^/....w...._+.
	defb 0c2h,075h,0fah,0fbh,07dh,0deh,07eh,0afh,05bh,02fh,017h,00bh,085h,04bh,0a5h,073h	; 4745  .u..}.~.[/...K.s
	defb 0e5h,0ebh,0c6h,0cbh,097h,02dh,057h,000h,0bfh,000h,07eh,000h,0bch,001h,0d0h,003h	; 4755  .....-W...~.....
	defb 0e0h,000h,0f8h,000h,07ch,000h,0dfh,000h,07fh,000h,0afh,000h,056h,000h,02bh,080h	; 4765  ....|.......V.+.
	defb 015h,0c0h,002h,0e0h,001h,07ch,000h,01eh,000h,00fh,080h,007h,0e0h,003h,0f0h,001h	; 4775  .....|..........
	defb 0f8h,000h,0fch,000h,07ch,000h,0beh,05eh,02fh,09fh,0afh,0b7h,0cfh,0d7h,08fh,000h	; 4785  ....|..^/.......
	defb 017h,000h,00bh,040h,007h,0c0h,00bh,0c0h,007h,0c0h,00bh,0e0h,007h,0f0h,003h,007h	; 4795  ...@............
	defb 000h,003h,000h,001h,0b8h,000h,06ch,000h,0bch,000h,07ch,001h,0d8h,000h,074h,000h	; 47a5  ......l...|...t.
	defb 0f6h,000h,0efh,000h,0e7h,000h,0c3h,000h,043h,018h,001h,03ch,000h,01ch,080h,01eh	; 47b5  ........C..<....
	defb 080h,01fh,080h,01fh,080h,01fh,000h,00fh,080h,007h,0e0h,003h,0f0h,001h,078h,001h	; 47c5  ..............x.
	defb 0f8h,000h,0bch,000h,05ch,000h,0bch,001h,058h,001h,0b8h,003h,090h,007h,0a0h,00fh	; 47d5  ....\...X.......
	defb 040h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,007h	; 47e5  @...............
	defb 0e0h,007h,0e0h,007h,0e0h,007h,0e0h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h,03fh	; 47f5  ...............?
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,01fh,000h,00fh	; 4805  ................
	defb 080h,007h,0e0h,003h,0f0h,001h,0f8h,000h,07ch,000h,0deh,000h,07fh,000h,0afh,000h	; 4815  ........|.......
	defb 05bh,000h,02fh,080h,017h,0c0h,00bh,0c0h,006h,0c0h,00bh,0e0h,005h,070h,002h,070h	; 4825  [./..........p.p
	defb 001h,030h,002h,038h,001h,018h,080h,018h,081h,01ch,080h,01ch,080h,00eh,0c0h,00fh	; 4835  .0.8............
	defb 0c0h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,00fh,0c0h,07fh	; 4845  ................
	defb 000h,03fh,000h,03fh,000h,01fh,080h,00fh,0c0h,007h,0e0h,003h,0e0h,001h,0f0h,000h	; 4855  .?.?............
	defb 07ch,000h,03eh,080h,01fh,0c0h,007h,0e0h,001h,0f8h,000h,0feh,000h,0ffh,000h,0ffh	; 4865  |.>.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh	; 4875  ...........?....
	defb 080h,00fh,0c0h,007h,0e0h,007h,0e0h,003h,0f0h,003h,0f0h,001h,0f8h,001h,0f8h,001h	; 4885  ................
	defb 078h,000h,0fch,000h,0bch,000h,0fch,000h,07eh,000h,0feh,000h,0beh,000h,05eh,001h	; 4895  x.......~.....^.
	defb 0aeh,083h,05ch,0c7h,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 48a5  ..\.8...........
	defb 080h,000h,000h,000h,000h,080h,086h,000h,006h,006h,086h,000h,000h,006h,086h,086h	; 48b5  ................
	defb 086h,086h,006h,006h,000h,000h,000h,000h,000h,006h,000h,080h,000h,080h,080h,080h	; 48c5  ................
	defb 000h,000h,0f0h,001h,0f0h,002h,0f8h,001h,0f8h,000h,0f8h,001h,0fch,000h,0fch,000h	; 48d5  ................
	defb 0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h	; 48e5  ................
	defb 0f8h,001h,0f0h,003h,0f0h,002h,0f8h,001h,0f8h,001h,0fch,000h,0fch,000h,0fch,000h	; 48f5  ................
	defb 0f8h,001h,0f8h,001h,0f0h,002h,0e0h,007h,0e0h,003h,0e0h,005h,0f0h,003h,0f0h,001h	; 4905  ................
	defb 0f0h,002h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4915  ................
	defb 0ffh,000h,0c3h,0c1h,062h,0f1h,078h,0bch,0aeh,05fh,000h,027h,080h,01ah,0c0h,005h	; 4925  ....b.x.._.'....
	defb 0e0h,002h,0f8h,001h,0fch,000h,0fch,000h,0f8h,001h,0f0h,003h,0e0h,002h,080h,001h	; 4935  ................
	defb 000h,014h,000h,068h,000h,0fch,000h,07eh,000h,0f0h,004h,0e1h,006h,0e0h,000h,0f1h	; 4945  ...h...~........
	defb 000h,07ah,000h,0fdh,000h,0beh,000h,05fh,000h,02fh,0dbh,085h,093h,0a8h,0bch,0dch	; 4955  .z....._./......
	defb 0e4h,0f2h,000h,07ch,000h,0afh,000h,057h,000h,00ah,080h,001h,0f0h,000h,0f8h,001h	; 4965  ...|...W........
	defb 0f8h,001h,0f0h,002h,0e0h,005h,0c0h,00ah,0c0h,017h,0e0h,01fh,0ffh,000h,0ffh,000h	; 4975  ................
	defb 0ffh,000h,005h,0d8h,000h,05dh,000h,0eeh,000h,0f6h,000h,0b9h,000h,05bh,000h,02dh	; 4985  .....].......[.-
	defb 000h,01dh,0d6h,0ceh,0e3h,0fbh,07ch,077h,01fh,087h,041h,0b8h,07fh,0adh,05eh,02bh	; 4995  ......|w..A...^+
	defb 017h,08bh,065h,0e7h,063h,0e5h,0cbh,0bfh,017h,0beh,0c8h,0f0h,07ch,0bfh,05fh,02bh	; 49a5  ..e.c.......|._+
	defb 005h,002h,000h,001h,004h,0c0h,002h,0e0h,001h,0f8h,000h,07ch,000h,07ch,000h,02eh	; 49b5  ...........|.|..
	defb 000h,0deh,000h,0e7h,000h,0cfh,000h,0cfh,000h,097h,000h,007h,0c0h,007h,0c0h,00bh	; 49c5  ................
	defb 0e0h,003h,00fh,000h,007h,060h,003h,0f0h,003h,0e0h,003h,0d0h,001h,0d8h,000h,0dch	; 49d5  .....`..........
	defb 000h,08ch,020h,007h,070h,003h,030h,003h,038h,000h,01ch,000h,00fh,0c0h,00fh,0c0h	; 49e5  .. .p.0.8.......
	defb 007h,0e0h,003h,0f0h,003h,070h,007h,060h,00fh,000h,01fh,080h,03fh,000h,01fh,080h	; 49f5  .....p.`....?...
	defb 01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h,03fh,000h	; 4a05  ..............?.
	defb 07fh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,00fh,0c0h,003h,0e0h,001h,0f0h	; 4a15  ......?.........
	defb 000h,0fch,000h,07ch,000h,07eh,000h,01fh,080h,01bh,080h,02fh,0c0h,00bh,040h,00bh	; 4a25  ...|.~...../..@.
	defb 060h,005h,020h,007h,030h,003h,010h,082h,018h,081h,01ch,081h,00fh,0c0h,00fh,0c0h	; 4a35  `. .0...........
	defb 01fh,080h,03fh,000h,01fh,000h,01fh,0c0h,01fh,0f0h,01fh,030h,01fh,000h,0dfh,000h	; 4a45  ..?........0....
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h	; 4a55  ......?.........
	defb 00fh,0c0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,060h,00fh,0c0h,0ffh,000h,0ffh,000h	; 4a65  .........`......
	defb 0ffh,000h,080h,080h,080h,080h,080h,046h,046h,046h,046h,046h,046h,0c6h,046h,046h	; 4a75  .......FFFFFF.FF
	defb 046h,046h,046h,046h,046h,046h,080h,080h,080h,080h,080h,0c0h,00ch,0c0h,00eh,0c0h	; 4a85  FFFFFF..........
	defb 006h,0c0h,00fh,0e0h,003h,0e0h,005h,0f0h,001h,0fch,000h,0fch,000h,0feh,000h,0feh	; 4a95  ................
	defb 000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,003h,0e0h,007h,0c0h,00eh,0c0h,00eh,0c0h	; 4aa5  ................
	defb 006h,0c0h,00fh,0e0h,007h,0e0h,005h,0c0h,00bh,0c0h,00dh,0c0h,018h,0c0h,019h,0c0h	; 4ab5  ................
	defb 00dh,0c0h,00eh,0e0h,006h,0e0h,003h,0f0h,004h,0f8h,000h,0ffh,000h,0ffh,000h,0feh	; 4ac5  ................
	defb 000h,0feh,000h,0feh,000h,0fch,001h,0ffh,000h,0ffh,000h,007h,0f8h,000h,0afh,000h	; 4ad5  ................
	defb 077h,000h,01bh,000h,08bh,000h,0dah,000h,0ach,000h,0e4h,0fch,037h,01fh,0e3h,095h	; 4ae5  w...........7...
	defb 079h,03ch,01ch,000h,00eh,000h,063h,000h,027h,000h,0a3h,000h,06eh,000h,094h,000h	; 4af5  y<....c.'...n...
	defb 0dch,001h,0e8h,000h,0f8h,000h,03ch,000h,09fh,000h,047h,008h,0a3h,004h,0e1h,002h	; 4b05  ......<...G.....
	defb 0e0h,003h,078h,003h,038h,001h,04ch,001h,0a4h,001h,06ch,000h,0d6h,000h,0c6h,0c0h	; 4b15  ..x.8.L...l.....
	defb 007h,0f0h,006h,0bfh,000h,01fh,080h,03fh,000h,01fh,080h,00fh,0c0h,00fh,040h,003h	; 4b25  .......?......@.
	defb 020h,003h,030h,003h,01ch,003h,000h,01fh,080h,01fh,080h,01fh,080h,03fh,000h,07fh	; 4b35   .0..........?..
	defb 000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh	; 4b45  .....?.?.?......
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,00fh,0c0h,007h,0e0h,007h	; 4b55  .......?........
	defb 0e0h,003h,070h,083h,030h,083h,030h,081h,078h,081h,038h,083h,008h,0e7h,010h,07fh	; 4b65  ..p.0.0.x.8.....
	defb 000h,0ffh,000h,080h,080h,080h,080h,046h,0c6h,0c6h,080h,046h,0c6h,0c6h,0c6h,046h	; 4b75  .......F...F...F
	defb 080h,080h,046h,080h,080h,080h,080h,0ffh,000h,0fch,002h,0f8h,005h,0fch,002h,0feh	; 4b85  ..F.............
	defb 001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0feh,0fdh	; 4b95  ................
	defb 0feh,0ffh,0ffh,0fdh,0feh,0ffh,0ffh,083h,054h,001h,0bah,000h,075h,000h,0bah,000h	; 4ba5  ........T...u...
	defb 07fh,000h,0bfh,080h,057h,0c0h,02fh,0f5h,0bbh,0d5h,0efh,077h,0fbh,0ddh,0bbh,057h	; 4bb5  ....W./....w...W
	defb 0afh,057h,0afh,0d7h,0abh,075h,0beh,0dfh,0ffh,0d7h,0beh,0d7h,0abh,0fdh,0ffh,0ffh	; 4bc5  .W...u..........
	defb 000h,0ffh,000h,0ffh,000h,07fh,080h,07fh,080h,09fh,020h,08fh,050h,0ffh,000h,01fh	; 4bd5  .......... .P...
	defb 040h,01fh,0e0h,01fh,060h,01fh,0a0h,01fh,060h,01fh,0a0h,01fh,0e0h,0ffh,000h,080h	; 4be5  @...`...`.......
	defb 080h,080h,080h,080h,000h,000h,000h,000h,000h,006h,000h,000h,000h,000h,000h,006h	; 4bf5  ................
	defb 086h,086h,086h,086h,086h,086h,086h,006h,006h,086h,086h,086h,086h,086h,086h,006h	; 4c05  ................
	defb 086h,086h,086h,086h,086h,086h,086h,086h,000h,000h,080h,000h,000h,006h,006h,086h	; 4c15  ................
	defb 000h,000h,000h,000h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4c25  ................
	defb 0feh,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h,000h,0f8h,001h,0f8h,002h	; 4c35  ................
	defb 0f0h,001h,0f0h,002h,0f0h,005h,0f0h,002h,0e0h,005h,0e0h,00ah,0e0h,004h,0e0h,008h	; 4c45  ................
	defb 0e0h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,001h,0e0h,000h,0e0h,001h,0c0h,002h	; 4c55  ................
	defb 0c0h,005h,0c0h,002h,0c0h,005h,080h,00ah,080h,015h,000h,00ah,000h,015h,000h,023h	; 4c65  ...............#
	defb 000h,015h,000h,022h,000h,045h,000h,02bh,000h,046h,000h,00bh,000h,055h,000h,00bh	; 4c75  ...".E.+.F...U..
	defb 000h,057h,000h,02dh,080h,017h,000h,014h,000h,02ah,080h,014h,080h,00ah,0c0h,005h	; 4c85  .W.-.....*......
	defb 0e0h,002h,0e0h,005h,0f0h,002h,0f0h,001h,0f8h,000h,0f8h,001h,0f8h,000h,0fch,000h	; 4c95  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h	; 4ca5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4cb5  ................
	defb 0feh,000h,0fch,000h,0f8h,001h,0f8h,000h,0f0h,001h,0f0h,002h,0e0h,005h,0e0h,003h	; 4cc5  ................
	defb 0c0h,006h,0c0h,00bh,080h,015h,080h,00fh,000h,01bh,000h,02fh,000h,05dh,000h,037h	; 4cd5  .........../.].7
	defb 000h,05fh,000h,0bbh,000h,06fh,0beh,05ch,0bch,078h,0d0h,061h,0e2h,045h,082h,005h	; 4ce5  ._...o.\.x.a.E..
	defb 00ah,015h,02bh,016h,02bh,055h,0afh,05fh,0b7h,05fh,0bfh,077h,0dfh,07fh,0ffh,0bfh	; 4cf5  ..+.+U._._.w....
	defb 0feh,0dch,07ch,0f8h,0f9h,072h,0f1h,0f2h,0e5h,0e2h,0c5h,0c3h,0c5h,0e3h,000h,001h	; 4d05  ..|..r..........
	defb 082h,001h,000h,041h,010h,080h,020h,080h,048h,0a0h,048h,0a0h,050h,0a0h,000h,050h	; 4d15  ...A.. .H.H.P..P
	defb 000h,021h,000h,042h,000h,021h,000h,042h,000h,005h,080h,00ah,080h,007h,080h,00ah	; 4d25  .!.B.!.B........
	defb 080h,017h,000h,02dh,000h,057h,000h,02bh,000h,05fh,000h,0afh,000h,07fh,0dfh,07fh	; 4d35  ...-.W.+._......
	defb 0dfh,07fh,0ffh,0ffh,0ffh,0fah,0fch,0f9h,0d2h,0e5h,0cah,085h,00ah,015h,02bh,056h	; 4d45  ..............+V
	defb 0abh,05fh,0b7h,05fh,0aeh,07fh,0fdh,0bbh,0f7h,07fh,0ffh,0ffh,0feh,0fch,0ddh,0bah	; 4d55  ._._............
	defb 0f5h,0f2h,0e5h,0cbh,0c6h,08bh,017h,02fh,05bh,0afh,05fh,0beh,06eh,0bch,000h,07ch	; 4d65  ......./[._.n..|
	defb 000h,0f8h,000h,0bch,000h,0fch,000h,07eh,000h,0feh,000h,0feh,001h,0fch,0ffh,07fh	; 4d75  .......~........
	defb 0dfh,07fh,0bfh,057h,0afh,05bh,0afh,057h,02fh,057h,02fh,05bh,0afh,05fh,0b7h,05fh	; 4d85  ...W.[.W/W/[._._
	defb 0bfh,05fh,0ffh,0beh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0feh,0fdh,0ffh,0ffh,0ffh,0bdh	; 4d95  ._..............
	defb 0fah,0f5h,0cah,095h,02ah,057h,0adh,05fh,0abh,07fh,0deh,07dh,0ffh,077h,0ffh,0ffh	; 4da5  ....*W._...}.w..
	defb 0ffh,0feh,0ffh,07ah,0f5h,0f3h,0e5h,0ebh,0d7h,0abh,05fh,02eh,05eh,0beh,000h,06ch	; 4db5  ...z......_.^..l
	defb 000h,0bch,000h,078h,001h,0f8h,001h,070h,003h,0f0h,003h,0e0h,007h,0e0h,00fh,0c0h	; 4dc5  ...x...p........
	defb 00fh,080h,01fh,080h,03fh,000h,03fh,000h,07fh,000h,07fh,000h,0ffh,000h,00fh,080h	; 4dd5  ....?.?.........
	defb 00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,007h,0e0h,003h,0e0h,003h,0f0h,003h,0f0h	; 4de5  ................
	defb 003h,0f0h,001h,0f0h,001h,0f8h,001h,0f8h,001h,0f8h,000h,0f8h,000h,0ech,000h,0deh	; 4df5  ................
	defb 000h,0feh,000h,0beh,000h,0feh,000h,07ch,000h,0fch,001h,0f8h,001h,0f0h,001h,0f8h	; 4e05  .......|........
	defb 001h,0d8h,003h,0b0h,003h,0f0h,001h,0e8h,000h,0fch,000h,0dch,000h,0bch,03ch,07eh	; 4e15  ..............<~
	defb 0feh,07eh,0feh,0fah,0f6h,0feh,000h,0eeh,000h,0dch,000h,0fch,000h,0fch,001h,0f8h	; 4e25  .~..............
	defb 001h,0f8h,001h,0f0h,003h,0d0h,003h,0b0h,003h,0e0h,007h,020h,007h,0c0h,00fh,040h	; 4e35  ........... ...@
	defb 00fh,0c0h,00fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,03fh,000h	; 4e45  ............?.?.
	defb 03fh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e55  ?...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,000h,000h,000h,000h,080h,000h	; 4e65  ................
	defb 000h,006h,086h,086h,086h,000h,006h,086h,086h,086h,086h,086h,086h,086h,086h,000h	; 4e75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,0ffh,000h,0ffh,000h,0feh,000h,0feh	; 4e85  ................
	defb 000h,0fch,000h,0fch,000h,0fch,001h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h	; 4e95  ................
	defb 000h,0f8h,000h,0f8h,000h,0f0h,001h,0f0h,002h,0f0h,001h,0f0h,002h,0e0h,005h,0e0h	; 4ea5  ................
	defb 002h,0e0h,005h,0e0h,002h,0e0h,005h,0f0h,002h,0e0h,005h,0f0h,002h,0f8h,001h,0fch	; 4eb5  ................
	defb 000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4ec5  ................
	defb 000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,001h,0f0h,002h,0f0h,005h,0f0h	; 4ed5  ................
	defb 002h,0e0h,005h,0c0h,00ah,0c0h,017h,080h,00eh,080h,014h,000h,028h,000h,051h,000h	; 4ee5  ............(.Q.
	defb 0a2h,000h,041h,000h,082h,000h,005h,000h,00bh,015h,02fh,05bh,0afh,05fh,0afh,07fh	; 4ef5  ..A......./[._..
	defb 0bfh,07eh,0dch,07ch,0f8h,0b9h,0f0h,071h,0f8h,001h,0a2h,041h,0a0h,050h,0a4h,050h	; 4f05  .~.|...q...A.P.P
	defb 028h,080h,010h,080h,028h,080h,011h,0c0h,012h,0c0h,011h,0c0h,002h,0c0h,005h,0c0h	; 4f15  (...(...........
	defb 00bh,080h,015h,080h,00bh,000h,017h,000h,02bh,000h,05fh,000h,0b7h,000h,05fh,000h	; 4f25  ........+._..._.
	defb 0bfh,07eh,0dch,079h,0e2h,0c5h,08bh,095h,02fh,05bh,0afh,05fh,0bfh,07bh,0b7h,0ffh	; 4f35  .~.y..../[._.{..
	defb 07eh,0fdh,0dah,0b1h,062h,0c5h,0cbh,097h,02bh,05eh,02eh,05ch,0bch,06eh,0beh,07eh	; 4f45  ~...b...+^.\.n.~
	defb 0bch,0fch,0beh,07fh,0bfh,06fh,0bfh,05fh,0bfh,05fh,0bfh,07fh,0deh,07fh,0fdh,0fbh	; 4f55  .....o._._......
	defb 07fh,0eeh,0ffh,0f7h,0eeh,0fdh,0f3h,0d7h,0afh,05fh,0bfh,07eh,0bdh,0ffh,06fh,0deh	; 4f65  ........._.~..o.
	defb 0ffh,000h,07bh,000h,0f6h,000h,0e6h,000h,0cch,000h,0d4h,000h,0ach,000h,05ch,001h	; 4f75  ..{...........\.
	defb 0b8h,001h,058h,003h,0f0h,003h,0b0h,007h,0e0h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh	; 4f85  ..X............?
	defb 000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh	; 4f95  ................
	defb 000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh,080h,01fh,080h,00fh	; 4fa5  .....?.?........
	defb 0c0h,00fh,0c0h,00fh,0c0h,007h,060h,007h,0e0h,007h,0e0h,00fh,0c0h,01fh,080h,00fh	; 4fb5  ......`.........
	defb 0c0h,00fh,0c0h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,007h	; 4fc5  ................
	defb 0e0h,007h,0e0h,007h,060h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h,03fh	; 4fd5  ....`..........?
	defb 000h,03fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4fe5  .?..............
	defb 000h,080h,080h,080h,080h,080h,080h,046h,046h,046h,046h,046h,046h,0c6h,0c6h,046h	; 4ff5  .......FFFFFF..F
	defb 046h,046h,046h,046h,046h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 5005  FFFFF...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; 5015  ................
	defb 0fch,000h,0fch,001h,0f8h,000h,0f8h,001h,0f0h,002h,0f0h,004h,0f0h,000h,0f0h,000h	; 5025  ................
	defb 0f0h,001h,0e0h,002h,0e0h,005h,0e0h,003h,0e0h,005h,0c0h,00bh,0c0h,006h,0c0h,00bh	; 5035  ................
	defb 080h,017h,080h,00dh,080h,017h,0c0h,00ah,0e0h,007h,080h,021h,000h,042h,000h,021h	; 5045  ...........!.B.!
	defb 000h,010h,080h,021h,080h,010h,080h,009h,0c0h,012h,0c0h,005h,0c0h,013h,0c0h,005h	; 5055  ...!............
	defb 080h,00bh,080h,017h,080h,02dh,000h,017h,000h,02fh,05eh,0adh,07bh,0a5h,04bh,097h	; 5065  .....-.../^.{.K.
	defb 02eh,05dh,0bfh,07eh,0b4h,06dh,0fah,0d5h,0f3h,0e7h,000h,0ebh,000h,0d6h,000h,08ch	; 5075  .].~.m..........
	defb 000h,01ch,001h,028h,001h,058h,000h,02ch,001h,010h,00fh,0c0h,007h,0e0h,007h,0e0h	; 5085  ...(.X.,........
	defb 003h,0f0h,003h,070h,003h,0f0h,003h,070h,003h,0f0h,001h,0d8h,001h,078h,003h,0f0h	; 5095  ...p...p.....x..
	defb 007h,0e0h,003h,0f0h,003h,0e0h,001h,0d8h,001h,038h,001h,0f8h,001h,078h,001h,0f8h	; 50a5  .........8...x..
	defb 003h,0d0h,003h,0b0h,007h,0e0h,007h,0e0h,007h,0a0h,007h,060h,00fh,0c0h,00fh,0c0h	; 50b5  ...........`....
	defb 00fh,0c0h,01fh,080h,01fh,080h,01fh,080h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 50c5  ........?.?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h	; 50d5  ................
	defb 0c6h,046h,046h,0c6h,0c6h,046h,046h,0c6h,0c6h,080h,080h,080h,080h,080h,0ffh,0ffh	; 50e5  .FF..FF.........
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0feh,0fch,003h,0f8h,006h,0f8h,005h,0f8h,006h,0f8h,005h	; 50f5  ................
	defb 0f8h,006h,0f8h,005h,0fch,002h,0f8h,005h,0f0h,00ah,0e0h,017h,0c0h,02ah,0c0h,037h	; 5105  .............*.7
	defb 0e0h,01eh,0f8h,005h,0f0h,00ah,0f5h,0fah,0f5h,0eah,0d5h,0eah,0d5h,0bah,0d5h,0bah	; 5115  ................
	defb 075h,0fah,0f7h,0aah,055h,0afh,000h,05dh,001h,0bah,001h,05eh,001h,0bah,003h,054h	; 5125  u...U..]...^...T
	defb 003h,0bch,003h,054h,007h,0a8h,07fh,080h,07fh,080h,03fh,040h,03fh,0c0h,03fh,040h	; 5135  ...T......?@?.?@
	defb 07fh,080h,03fh,0c0h,01fh,0a0h,07fh,0ffh,07fh,0bfh,07fh,0bfh,07fh,0ffh,0ffh,0ffh	; 5145  ..?.............
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 5155  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 5165  ................
	defb 000h,000h,000h,000h,086h,086h,086h,086h,086h,086h,086h,086h,086h,086h,086h,086h	; 5175  ................
	defb 086h,086h,000h,000h,000h,080h,000h,080h,000h,000h,000h,000h,000h,0ffh,000h,0ffh	; 5185  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch	; 5195  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h,0fch	; 51a5  ................
	defb 001h,0fch,000h,0f8h,001h,0f8h,002h,0f8h,001h,0f0h,002h,0f0h,005h,0e0h,002h,0e0h	; 51b5  ................
	defb 005h,0c0h,00bh,080h,017h,080h,00bh,080h,017h,0c0h,00fh,0e0h,000h,0f8h,001h,0f0h	; 51c5  ................
	defb 003h,0f0h,002h,0f8h,001h,0f8h,000h,0f8h,001h,0f8h,000h,0f8h,001h,0fch,000h,0fch	; 51d5  ................
	defb 001h,0fch,000h,0fch,001h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h,0fch	; 51e5  ................
	defb 000h,0fch,000h,0f8h,001h,0f0h,003h,0e0h,007h,0c0h,006h,0c0h,00fh,0c0h,00eh,0c0h	; 51f5  ................
	defb 00eh,0e0h,006h,0f0h,000h,0f8h,000h,0fch,001h,0fch,000h,0fch,001h,0fch,000h,0fch	; 5205  ................
	defb 001h,0f8h,000h,0f8h,001h,0f8h,000h,0f8h,001h,0f8h,002h,0f8h,001h,0e0h,000h,0c0h	; 5215  ................
	defb 007h,080h,01fh,080h,03fh,080h,03ah,080h,015h,0c0h,002h,0f0h,005h,0f0h,003h,0f0h	; 5225  ....?.:.........
	defb 005h,0e0h,003h,0e0h,005h,0e0h,002h,0c0h,005h,0c0h,00bh,0c0h,005h,0c0h,00ah,0c0h	; 5235  ................
	defb 005h,080h,00bh,000h,017h,000h,02dh,000h,057h,000h,0afh,000h,05bh,0bfh,05fh,0bfh	; 5245  ......-.W...[._.
	defb 05fh,037h,04fh,0bfh,05dh,0bfh,077h,0abh,07bh,0f1h,06bh,0f1h,0eah,0d1h,0a2h,0c5h	; 5255  _7O.].w.{.k.....
	defb 0a2h,045h,08bh,015h,02bh,0feh,0bfh,0ffh,07eh,0beh,07eh,0deh,07eh,0beh,07eh,0deh	; 5265  .E..+...~.~.~.~.
	defb 07eh,0beh,06eh,0beh,05dh,0bfh,06fh,0bfh,05fh,0bch,062h,084h,02ah,05eh,06eh,0beh	; 5275  ~.n.].o._.b.*^n.
	defb 05eh,0beh,07eh,0deh,07eh,0beh,07eh,0dfh,07fh,0bfh,07dh,0f7h,09fh,07eh,0fch,0f2h	; 5285  ^.~.~.~...}..~..
	defb 08eh,07eh,07eh,0feh,0feh,07eh,0feh,07eh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0feh,0feh	; 5295  .~~..~.~........
	defb 0fdh,0d3h,0ffh,0ffh,0ffh,0fch,0f3h,0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52a5  ................
	defb 0e7h,0dfh,0f3h,0e9h,0c5h,0cah,0c5h,0e2h,0e5h,0e2h,071h,0f2h,0f8h,07fh,000h,03fh	; 52b5  ..........q....?
	defb 000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh	; 52c5  .?..............
	defb 000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,01fh,080h,01fh	; 52d5  ...........?....
	defb 080h,01fh,080h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,07fh	; 52e5  ...?............
	defb 000h,03fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,0ffh,000h,07fh	; 52f5  .?.........?....
	defb 000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h,00fh,0c0h,007h	; 5305  ...?.?.?.?......
	defb 0e0h,003h,0f0h,003h,0f0h,003h,0f0h,007h,0e0h,00fh,0c0h,01fh,000h,03fh,000h,03fh	; 5315  .............?.?
	defb 000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh	; 5325  .?.?.?.?.?.?.?..
	defb 080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh	; 5335  ................
	defb 0c0h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,00fh,0c0h,01fh,000h,080h,080h,080h	; 5345  ................
	defb 080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,086h,086h,086h,086h,086h,086h	; 5355  ................
	defb 086h,086h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h,080h	; 5365  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,001h,0fch,000h	; 5375  ................
	defb 0fch,000h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5385  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0f8h,001h,0f8h,001h,0f0h,003h	; 5395  ................
	defb 0f0h,003h,0f8h,001h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; 53a5  ................
	defb 0fch,000h,0f8h,000h,0f0h,001h,0e0h,007h,0e0h,006h,0f0h,002h,0f8h,001h,0fch,000h	; 53b5  ................
	defb 0fch,001h,0fch,000h,0fch,001h,0fch,000h,0f8h,001h,0f0h,002h,0e0h,005h,0c0h,00bh	; 53c5  ................
	defb 0c0h,006h,0c0h,00bh,0e0h,005h,0e0h,003h,0e0h,005h,0c0h,00bh,080h,015h,080h,02ah	; 53d5  ...............*
	defb 01ch,02ah,05ch,0b9h,078h,0b9h,072h,005h,05eh,0bfh,05eh,03eh,05eh,02eh,01eh,02eh	; 53e5  .*\.x.r.^.^>^...
	defb 01eh,02dh,00fh,03fh,0ffh,0f2h,0ceh,0aeh,09eh,0aeh,05eh,03eh,05eh,03eh,05fh,0bfh	; 53f5  .-.?......^>^>_.
	defb 07bh,02eh,0fch,0c6h,03eh,0beh,07eh,0deh,07fh,0bfh,07fh,0ffh,0beh,0feh,069h,0ffh	; 5405  {...>.~.......i.
	defb 0ffh,0fah,0efh,0ffh,0ffh,0ffh,0ffh,0f3h,06fh,0f3h,0e5h,062h,0f1h,072h,0f9h,07ch	; 5415  ........o..b.r.|
	defb 07fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 5425  ..?.............
	defb 07fh,000h,03fh,000h,01fh,080h,01fh,080h,03fh,000h,07fh,000h,07fh,000h,07fh,000h	; 5435  ..?.....?.......
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,01fh,080h,00fh,0c0h	; 5445  ..........?.....
	defb 01fh,080h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 5455  ..?.............
	defb 03fh,000h,03fh,000h,03fh,000h,01fh,000h,00fh,0c0h,007h,0e0h,007h,0e0h,00fh,0c0h	; 5465  ?.?.?...........
	defb 01fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh,080h	; 5475  ..?.?.?.?.?.....
	defb 01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,00fh,040h,01fh,000h	; 5485  .............@..
	defb 080h,080h,080h,080h,046h,046h,046h,046h,046h,0c6h,046h,046h,046h,046h,046h,080h	; 5495  ....FFFFF.FFFFF.
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,0feh,000h,0feh,000h,0feh,000h,0fch	; 54a5  ................
	defb 000h,0fch,000h,0f8h,001h,0fch,000h,0feh,000h,0f0h,005h,0e0h,00bh,0e0h,005h,0f0h	; 54b5  ................
	defb 003h,0f0h,005h,0f0h,003h,0f0h,002h,0f0h,003h,0e0h,00fh,0c0h,019h,080h,037h,080h	; 54c5  ..............7.
	defb 03bh,080h,017h,0c0h,00bh,0e0h,007h,0e0h,00bh,0e0h,006h,0e0h,003h,0c0h,01eh,080h	; 54d5  ;...............
	defb 031h,080h,027h,0c0h,00bh,0e0h,007h,0e0h,00bh,0c0h,007h,0c0h,00bh,080h,017h,000h	; 54e5  1.'.............
	defb 02ah,000h,05fh,000h,03dh,000h,05bh,000h,03fh,03fh,05fh,06eh,0a5h,0cdh,0a4h,0cdh	; 54f5  *._.=.[.??_n....
	defb 016h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,01fh	; 5505  .............?..
	defb 080h,01fh,080h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh	; 5515  ...?.?.?.?.?.?.?
	defb 000h,01fh,080h,01fh,080h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh	; 5525  .....?.?.?.?.?.?
	defb 000h,03fh,000h,01fh,000h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,03fh,000h,03fh	; 5535  .?.........?.?.?
	defb 000h,03fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,01fh	; 5545  .?..............
	defb 000h,046h,0c6h,0c6h,046h,046h,0c6h,0c6h,046h,080h,080h,080h,080h,080h,080h,080h	; 5555  .F..FF..F.......
	defb 080h,080h,080h,080h,080h,0f8h,007h,0f8h,005h,0fch,002h,0fch,003h,0fch,002h,0fch	; 5565  ................
	defb 003h,0f8h,006h,0f0h,00dh,0fah,0fdh,0feh,0ffh,0feh,0ffh,0fah,0ffh,0feh,0fdh,0feh	; 5575  ................
	defb 0fdh,0feh,0ffh,0fah,0fdh,0f0h,00ah,0f0h,00dh,0e0h,01ah,0c0h,035h,0c0h,02ah,0c0h	; 5585  ............5.*.
	defb 035h,0c0h,02fh,0c0h,03fh,07fh,080h,03fh,040h,01fh,0a0h,01fh,060h,01fh,0e0h,01fh	; 5595  5./.?..?@...`...
	defb 0a0h,01fh,0a0h,03fh,040h,0ffh,07fh,0ffh,07fh,0ffh,07fh,0ffh,07fh,0ffh,07fh,0ffh	; 55a5  ...?@...........
	defb 07fh,0bfh,07fh,0ffh,07fh,03fh,0c0h,03fh,040h,03fh,0c0h,03fh,0c0h,03fh,0c0h,03fh	; 55b5  .....?.?@?.?.?.?
	defb 040h,01fh,0a0h,01fh,0e0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 55c5  @...............
	defb 006h,086h,086h,086h,000h,000h,000h,000h,006h,086h,086h,086h,086h,086h,086h,086h	; 55d5  ................
	defb 086h,086h,086h,086h,086h,006h,086h,086h,086h,086h,086h,086h,086h,086h,086h,086h	; 55e5  ................
	defb 006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,080h,01fh,000h,03fh	; 55f5  ...............?
	defb 000h,05fh,000h,037h,000h,01fh,000h,02fh,000h,01bh,000h,00fh,017h,08dh,087h,08bh	; 5605  ._.7.../........
	defb 045h,043h,044h,021h,022h,014h,009h,011h,022h,047h,04dh,097h,08bh,00fh,017h,00fh	; 5615  ECD!"..."GM.....
	defb 017h,00fh,01fh,08bh,000h,087h,000h,043h,000h,020h,080h,014h,0c0h,000h,0e0h,004h	; 5625  .......C. ......
	defb 0e0h,004h,0c0h,008h,0c0h,009h,0c0h,008h,080h,011h,080h,010h,080h,011h,080h,012h	; 5635  ................
	defb 080h,011h,080h,012h,080h,011h,080h,010h,080h,011h,080h,010h,0c0h,008h,0c0h,008h	; 5645  ................
	defb 0c0h,005h,0c0h,008h,080h,011h,080h,012h,080h,011h,0c0h,008h,0e0h,002h,0e0h,004h	; 5655  ................
	defb 0e0h,005h,0c0h,008h,0c0h,009h,080h,012h,080h,011h,000h,025h,000h,023h,000h,047h	; 5665  ...........%.#.G
	defb 000h,04dh,000h,097h,08eh,09bh,00fh,017h,02fh,01bh,02fh,05fh,037h,05fh,02dh,05fh	; 5675  .M.....././_7_-_
	defb 037h,05fh,0afh,01fh,000h,080h,081h,0c0h,0c0h,0c0h,0c0h,0e0h,0e2h,0f5h,0eah,057h	; 5685  7_.............W
	defb 0adh,047h,09fh,02fh,07fh,0ffh,0dfh,0ffh,0feh,0fch,0fdh,0fah,0f9h,0f3h,0e5h,0cbh	; 5695  .G./............
	defb 0d7h,0cdh,097h,0afh,01bh,02dh,053h,08fh,06fh,0bfh,077h,0dfh,07fh,0ffh,0bdh,0ffh	; 56a5  .....-S.o.w.....
	defb 05fh,0ffh,0bfh,0fbh,0bfh,0feh,079h,0a7h,01fh,05fh,07fh,0ffh,07eh,0f9h,0c2h,015h	; 56b5  _.....y.._..~...
	defb 04bh,09dh,037h,05fh,0ffh,0ffh,077h,0feh,0ffh,0ffh,0ffh,0ffh,07fh,0adh,0d7h,0eah	; 56c5  K.7_..w.........
	defb 0e1h,0e0h,0e0h,0f0h,000h,0f0h,000h,0f0h,000h,0f8h,000h,0f8h,001h,0f8h,003h,0f0h	; 56d5  ................
	defb 007h,0e0h,00fh,000h,07fh,0bfh,06fh,0bch,042h,095h,02bh,05eh,0b7h,05fh,0ffh,0ffh	; 56e5  ......o.B.+^._..
	defb 0bfh,0ffh,0ffh,0fbh,0ffh,0dfh,0bfh,03fh,07fh,0dfh,07fh,0ffh,0ffh,07fh,0fdh,0f7h	; 56f5  .......?........
	defb 0dfh,0efh,0ffh,0bfh,07fh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh,0ffh	; 5705  ................
	defb 0feh,0ffh,0efh,0ffh,0bfh,0ffh,0feh,0fdh,0fah,0f1h,0e2h,095h,02bh,057h,0bfh,0efh	; 5715  ............+W..
	defb 07fh,0feh,0fch,0fah,0f7h,0efh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f7h,0ddh,0aah	; 5725  ................
	defb 051h,007h,00dh,017h,000h,08bh,000h,046h,000h,00bh,000h,045h,000h,023h,080h,011h	; 5735  Q......F...E.#..
	defb 0c0h,003h,0e0h,000h,03fh,000h,01fh,080h,01fh,080h,00fh,040h,007h,0a0h,003h,050h	; 5745  ....?......@...P
	defb 003h,0f0h,003h,0f0h,003h,0f0h,003h,0f0h,003h,0e0h,003h,0d0h,003h,070h,003h,0f0h	; 5755  .............p..
	defb 003h,0f0h,003h,0f0h,003h,0f0h,007h,0e0h,007h,0e0h,007h,0e0h,00fh,0c0h,00fh,0c0h	; 5765  ................
	defb 01fh,080h,01fh,080h,03fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh,080h,01fh,080h	; 5775  ....?.?.?.......
	defb 00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h,01fh,080h,03fh,000h	; 5785  ..............?.
	defb 03fh,000h,03fh,000h,07fh,000h,07fh,000h,03fh,000h,01fh,080h,00fh,0c0h,007h,0e0h	; 5795  ?.?.....?.......
	defb 007h,0e0h,003h,070h,003h,0f0h,003h,070h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h	; 57a5  ...p...p...p....
	defb 003h,0f0h,007h,0e0h,007h,0e0h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,07fh,000h	; 57b5  ............?...
	defb 0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h	; 57c5  ....?...........
	defb 00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,03fh,000h,01fh,080h,01fh,080h	; 57d5  ........?.?.....
	defb 00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,003h,0f0h,003h,0f0h,007h,060h,00fh,0c0h	; 57e5  .............`..
	defb 01fh,000h,03fh,000h,006h,000h,000h,000h,000h,000h,000h,086h,086h,086h,086h,086h	; 57f5  ..?.............
	defb 086h,006h,086h,086h,086h,086h,086h,086h,006h,000h,000h,000h,000h,000h,000h,000h	; 5805  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,001h,080h,002h,080h,011h,0c0h,00ah,0c0h	; 5815  ................
	defb 009h,0c0h,008h,0e0h,004h,0e0h,004h,0f0h,002h,0f0h,002h,0f8h,001h,0fch,000h,0f8h	; 5825  ................
	defb 001h,0f0h,002h,0f0h,002h,0e0h,004h,0c0h,009h,0c0h,008h,0c0h,009h,0c0h,008h,0e0h	; 5835  ................
	defb 004h,0f0h,002h,0f8h,001h,0fch,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h	; 5845  ................
	defb 001h,0f8h,001h,0f8h,001h,0f8h,001h,0fch,000h,0fch,000h,0feh,000h,0fch,000h,0f8h	; 5855  ................
	defb 001h,0fch,000h,0feh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,002h,0f0h,002h,0e0h	; 5865  ................
	defb 004h,0e0h,004h,0e0h,004h,0c0h,009h,0c0h,008h,0c0h,009h,080h,012h,080h,011h,080h	; 5875  ................
	defb 012h,080h,011h,0c0h,00ah,0e0h,001h,0e0h,0f0h,0b8h,0f8h,07ch,0d8h,075h,0aah,055h	; 5885  ...........|.u.U
	defb 02fh,05bh,0afh,03fh,07fh,0bfh,0feh,07dh,0fah,0f9h,0f2h,065h,02bh,044h,003h,05fh	; 5895  /[.?...}...e+D._
	defb 0afh,09bh,02fh,016h,02fh,01bh,02fh,095h,083h,06fh,09fh,01eh,0b8h,00ah,045h,08bh	; 58a5  ../././..o....E.
	defb 01fh,02dh,07fh,0bfh,07fh,0a2h,079h,000h,0d8h,000h,07ch,000h,0fch,000h,0bch,000h	; 58b5  .-....y...|.....
	defb 0feh,000h,0beh,000h,0fch,001h,070h,05fh,02fh,052h,009h,02eh,0bbh,07fh,0bfh,0ffh	; 58c5  ......p_/R......
	defb 0fdh,0ffh,0ebh,0dfh,02fh,07fh,0bfh,07fh,0fbh,0b7h,0ffh,0dfh,0bfh,0ffh,0ffh,0ffh	; 58d5  ..../...........
	defb 0feh,0feh,0ffh,0feh,0f7h,0ffh,0bfh,0feh,0fch,0f1h,0cah,013h,0bfh,0ffh,0feh,0fah	; 58e5  ................
	defb 0f7h,0dfh,0ffh,0ffh,0ffh,0eeh,055h,000h,028h,000h,001h,000h,007h,000h,02ah,000h	; 58f5  ......U.(.....*.
	defb 005h,000h,012h,0c0h,009h,0e0h,000h,03fh,000h,01fh,080h,00fh,040h,007h,060h,007h	; 5905  .......?....@.`.
	defb 0e0h,007h,0e0h,00fh,0c0h,007h,0a0h,007h,0e0h,007h,0e0h,007h,0e0h,00fh,0c0h,00fh	; 5915  ................
	defb 0c0h,00fh,0c0h,01fh,080h,03fh,000h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh	; 5925  .....?.?........
	defb 0c0h,00fh,0c0h,01fh,080h,01fh,080h,03fh,000h,07fh,000h,03fh,000h,01fh,080h,00fh	; 5935  .......?...?....
	defb 0c0h,00fh,0c0h,007h,060h,007h,060h,007h,060h,007h,0e0h,007h,060h,00fh,0c0h,00fh	; 5945  ....`.`.`...`...
	defb 0c0h,01fh,080h,03fh,000h,07fh,000h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh	; 5955  ...?...?........
	defb 0c0h,00fh,0c0h,01fh,080h,03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,007h	; 5965  .....?..........
	defb 0e0h,00fh,0c0h,01fh,000h,03fh,000h,046h,046h,046h,046h,046h,0c6h,0c6h,0c6h,0c6h	; 5975  .....?.FFFFF....
	defb 0c6h,046h,046h,046h,046h,046h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 5985  .FFFFF..........
	defb 0f0h,001h,0e0h,003h,0c0h,00bh,0c0h,009h,0c0h,009h,0e0h,004h,0e0h,004h,0f0h,001h	; 5995  ................
	defb 0f0h,002h,0e0h,004h,0e0h,005h,0c0h,00ah,0c0h,009h,0c0h,00ah,0e0h,001h,0e0h,004h	; 59a5  ................
	defb 0f0h,001h,0f0h,001h,0f0h,002h,0f0h,002h,0f0h,002h,0f0h,000h,0f0h,002h,0f0h,002h	; 59b5  ................
	defb 0f0h,001h,0f0h,002h,0f8h,001h,0f8h,000h,0f8h,001h,0f0h,002h,0f0h,002h,0e0h,005h	; 59c5  ................
	defb 0e0h,005h,0c0h,00bh,0c0h,009h,0c0h,00ah,0c0h,009h,0c0h,008h,0e0h,005h,0f0h,000h	; 59d5  ................
	defb 00eh,08fh,080h,0c5h,0abh,057h,0aeh,07fh,059h,0f3h,06fh,0cfh,0fdh,0dfh,017h,05fh	; 59e5  .....W..Y.o...._
	defb 03fh,05fh,03eh,059h,0b7h,05dh,077h,09fh,07ch,0f9h,0d7h,07fh,05fh,0fdh,057h,0ffh	; 59f5  ?_>Y.]w.|..._.W.
	defb 0ffh,02bh,0d4h,0c0h,0c5h,0e2h,065h,080h,07fh,000h,03fh,000h,03fh,000h,01fh,080h	; 5a05  .+....e...?.?...
	defb 00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h,01fh,080h,03fh,000h	; 5a15  ..............?.
	defb 03fh,000h,01fh,080h,01fh,080h,01fh,080h,03fh,000h,03fh,000h,07fh,000h,03fh,000h	; 5a25  ?.......?.?...?.
	defb 01fh,080h,01fh,080h,00fh,0c0h,00fh,040h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h	; 5a35  .......@........
	defb 03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,01fh,080h	; 5a45  ?...........?...
	defb 00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,046h,0c6h,0c6h,0c6h,046h,0c6h,0c6h,046h	; 5a55  ......?.F...F..F
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0e0h,01dh,0c0h,02eh	; 5a65  ................
	defb 0c0h,037h,0c0h,02eh,080h,075h,000h,0aah,000h,0d5h,000h,0aah,0d5h,0aeh,0d5h,0fah	; 5a75  .7...u..........
	defb 0f5h,0fah,0ddh,0fbh,0dfh,0fbh,0ddh,0fbh,0d5h,0eeh,0f5h,0ebh,0d7h,0aah,0ddh,0ebh	; 5a85  ................
	defb 0d7h,0aeh,0d7h,0efh,0ffh,000h,07fh,080h,03fh,040h,01fh,0a0h,01fh,060h,01fh,0a0h	; 5a95  ........?@...`..
	defb 03fh,040h,03fh,0c0h,07fh,0ffh,07fh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,07fh,0bfh	; 5aa5  ?@?.............
	defb 07fh,0ffh,07fh,0ffh,01fh,060h,01fh,0a0h,03fh,040h,03fh,0c0h,03fh,040h,01fh,0a0h	; 5ab5  .....`..?@?.?@..
	defb 01fh,060h,03fh,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,006h,006h	; 5ac5  .`?.............
	defb 086h,086h,086h,086h,086h,086h,086h,086h,086h,006h,086h,086h,086h,086h,086h,086h	; 5ad5  ................
	defb 086h,086h,086h,086h,086h,000h,000h,000h,006h,086h,086h,086h,086h,086h,086h,086h	; 5ae5  ................
	defb 080h,080h,080h,080h,000h,080h,000h,000h,000h,000h,006h,0ffh,000h,0ffh,000h,0ffh	; 5af5  ................
	defb 000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h,001h,0f8h	; 5b05  ................
	defb 001h,0f8h,001h,0f8h,001h,0f8h,001h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0feh	; 5b15  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h	; 5b25  ................
	defb 001h,0f0h,002h,0f0h,002h,0e0h,004h,0e0h,004h,0e0h,004h,0e0h,004h,0e0h,004h,0e0h	; 5b35  ................
	defb 004h,0f0h,002h,0f0h,002h,0f8h,001h,0fch,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h	; 5b45  ................
	defb 001h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,002h,0f0h,002h,0f0h,002h,0f0h,002h,0f0h	; 5b55  ................
	defb 002h,0f0h,002h,0f0h,002h,0e0h,004h,0e0h,004h,0e0h,004h,0e0h,004h,0c0h,008h,0c0h	; 5b65  ................
	defb 008h,0c0h,008h,080h,011h,080h,010h,000h,021h,000h,022h,000h,021h,000h,042h,000h	; 5b75  ........!.".!.B.
	defb 045h,000h,023h,080h,007h,0c0h,003h,0f0h,000h,0ffh,000h,0c0h,000h,080h,010h,000h	; 5b85  E.#.............
	defb 021h,000h,022h,000h,021h,000h,022h,000h,021h,000h,022h,021h,022h,021h,022h,021h	; 5b95  !.".!.".!."!"!"!
	defb 022h,021h,022h,021h,022h,021h,042h,045h,083h,085h,08ah,005h,00bh,005h,00ah,005h	; 5ba5  "!"!"!BE........
	defb 00bh,085h,082h,045h,043h,045h,042h,045h,041h,045h,08bh,085h,00ah,015h,00bh,016h	; 5bb5  ...ECEBEAE......
	defb 02bh,015h,02bh,01eh,02bh,015h,00bh,006h,00bh,087h,08bh,097h,00dh,017h,00bh,017h	; 5bc5  +.+.+...........
	defb 02dh,017h,02dh,01ah,02dh,01ah,029h,05ah,031h,05ah,039h,07ch,0bch,074h,0f8h,074h	; 5bd5  -.-.-.)Z1Z9|.t.t
	defb 0f8h,074h,0e8h,000h,0f0h,000h,0e8h,000h,0d1h,000h,0e0h,000h,0d1h,000h,0a2h,008h	; 5be5  .t..............
	defb 001h,0fch,000h,07fh,0ffh,0bfh,0ffh,07fh,0b7h,07fh,0ffh,07fh,0ffh,0bfh,0ffh,07eh	; 5bf5  ...............~
	defb 0b7h,07fh,0feh,0bbh,0f7h,05fh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0efh,0feh	; 5c05  ....._..........
	defb 07fh,0f7h,05fh,0ffh,07fh,0fdh,0f7h,05fh,07fh,0ffh,07fh,0ffh,0ffh,0dfh,0ffh,0ffh	; 5c15  .._...._........
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0efh,0bfh,0ffh,0ffh,0bfh,0ffh,0fdh,0ffh,0fdh,0ffh	; 5c25  ................
	defb 0fdh,0beh,05dh,0aeh,07dh,0feh,0ffh,0feh,0ffh,0beh,07fh,0beh,04eh,0bdh,07eh,05eh	; 5c35  ..].}.......N.~^
	defb 0bfh,06fh,0bfh,05fh,0bfh,06fh,0bfh,05fh,0b7h,05fh,0afh,007h,0e0h,003h,0f0h,003h	; 5c45  .o._.o._._......
	defb 0f0h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,003h,0f0h,003h,0d0h,001h	; 5c55  ................
	defb 0b8h,001h,0e8h,000h,0fch,000h,0bch,000h,07ch,000h,0feh,000h,0feh,000h,0feh,000h	; 5c65  ........|.......
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,001h,0f8h,001h,0f8h,000h,0ech,000h,0dch,000h	; 5c75  ................
	defb 0bch,000h,0fch,001h,0f8h,001h,0f8h,000h,0fch,000h,0beh,07eh,0ffh,0ffh,0ffh,0ffh	; 5c85  ...........~....
	defb 0ffh,0ffh,0feh,0feh,0fch,0feh,0fah,0f6h,0feh,0deh,0fch,07ch,0fah,0fah,0f6h,0eeh	; 5c95  ...........|....
	defb 0dfh,07fh,0ffh,0ffh,0ffh,0ffh,0fdh,0fbh,0efh,0ffh,0ffh,0ffh,07fh,0ffh,07fh,03fh	; 5ca5  ...............?
	defb 07fh,03fh,01fh,03fh,0dfh,02fh,017h,02fh,017h,02dh,097h,08bh,0d6h,0cbh,0c5h,0ebh	; 5cb5  .?.?././.-......
	defb 0e5h,0e2h,0c0h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh	; 5cc5  .....?.?.?.?.?.?
	defb 000h,07fh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh	; 5cd5  .............?.?
	defb 000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh	; 5ce5  .?.?.?.?.?.?.?..
	defb 080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,00fh	; 5cf5  ................
	defb 0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,003h	; 5d05  ................
	defb 0f0h,003h,0f0h,001h,0f8h,001h,0f8h,000h,0fch,000h,0fch,001h,0f8h,003h,070h,007h	; 5d15  ..............p.
	defb 0c0h,00fh,000h,080h,080h,080h,000h,080h,000h,000h,000h,000h,000h,000h,006h,086h	; 5d25  ................
	defb 086h,086h,086h,086h,086h,086h,086h,086h,000h,000h,000h,006h,006h,086h,086h,080h	; 5d35  ................
	defb 080h,080h,080h,080h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 5d45  ................
	defb 0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h	; 5d55  ................
	defb 0fch,000h,0f8h,001h,0f8h,001h,0f0h,002h,0f0h,002h,0e0h,004h,0e0h,004h,0e0h,004h	; 5d65  ................
	defb 0f0h,002h,0f8h,000h,0feh,000h,0f0h,000h,0e0h,008h,0c0h,009h,0c0h,008h,0c0h,009h	; 5d75  ................
	defb 0c0h,008h,0c0h,009h,0c0h,008h,0c0h,009h,0c0h,008h,0c0h,009h,0c0h,008h,080h,011h	; 5d85  ................
	defb 000h,022h,000h,025h,000h,042h,000h,045h,000h,042h,000h,045h,000h,022h,080h,011h	; 5d95  .".%.B.E.B.E."..
	defb 080h,012h,080h,011h,080h,012h,080h,011h,000h,022h,000h,025h,000h,043h,000h,045h	; 5da5  .........".%.C.E
	defb 000h,08ah,000h,085h,000h,08bh,000h,045h,000h,042h,000h,021h,080h,012h,080h,011h	; 5db5  .......E.B.!....
	defb 000h,023h,000h,025h,000h,023h,047h,04eh,045h,04ch,095h,08eh,01eh,02eh,05eh,036h	; 5dc5  .#.%.#GNEL....^6
	defb 05ch,0bch,068h,0b8h,071h,000h,05fh,0bfh,07fh,0dfh,07fh,0bfh,07fh,0deh,07bh,0beh	; 5dd5  \.h.q._.......{.
	defb 07bh,0dfh,07fh,0ffh,0bfh,0ffh,07fh,0feh,0f7h,0bfh,0feh,0ffh,0f7h,0dfh,0ffh,0ffh	; 5de5  {...............
	defb 0ffh,07fh,0ffh,0ffh,0feh,07dh,0efh,07fh,0fdh,0ffh,0ffh,07fh,0fdh,0ffh,05dh,0aeh	; 5df5  .....}........].
	defb 07dh,0feh,07eh,0aeh,05dh,0beh,05ch,036h,05fh,02fh,05fh,0b7h,05fh,0afh,01fh,080h	; 5e05  }.~.].\6_/_._...
	defb 00fh,0c0h,007h,0e0h,007h,0e0h,007h,0e0h,00fh,0c0h,007h,060h,007h,0a0h,003h,070h	; 5e15  ...........`...p
	defb 003h,0f0h,001h,0f8h,001h,0f8h,001h,0f8h,003h,0f0h,007h,0e0h,003h,0f0h,003h,0b0h	; 5e25  ................
	defb 003h,0f0h,007h,0e0h,003h,0f0h,001h,0f8h,001h,0f8h,000h,0fch,000h,0fch,000h,0fch	; 5e35  ................
	defb 001h,0f8h,001h,0f8h,003h,0f0h,001h,0d8h,001h,0b8h,003h,0f0h,001h,0e8h,001h,0d8h	; 5e45  ................
	defb 001h,078h,000h,0fch,000h,0fch,000h,0fch,000h,0f4h,000h,0dch,000h,0fch,0fch,0fch	; 5e55  .x..............
	defb 07ch,0fch,05ch,0beh,05eh,02fh,05bh,02fh,017h,00bh,096h,0cbh,0c5h,080h,0ffh,000h	; 5e65  |.\.^/[/........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 5e75  ............?.?.
	defb 03fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,080h,080h	; 5e85  ?...........?...
	defb 080h,080h,080h,046h,046h,046h,046h,046h,0c6h,0c6h,0c6h,0c6h,0c6h,046h,046h,046h	; 5e95  ...FFFFF.....FFF
	defb 046h,046h,080h,080h,080h,080h,080h,0fch,000h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h	; 5ea5  FF..............
	defb 001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,002h,0f0h,002h,0e0h,004h,0e0h	; 5eb5  ................
	defb 004h,0e0h,004h,0f0h,002h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,002h,0e0h,004h,0e0h	; 5ec5  ................
	defb 004h,0c0h,009h,0c0h,008h,0e0h,005h,0f0h,002h,0f0h,002h,0f0h,002h,0f0h,002h,0f0h	; 5ed5  ................
	defb 002h,0e0h,004h,0e0h,004h,0e0h,004h,0c0h,008h,0c0h,009h,0c0h,00ah,080h,011h,080h	; 5ee5  ................
	defb 013h,080h,015h,0c0h,00bh,0e0h,000h,03eh,05fh,03fh,05fh,03dh,03bh,035h,05bh,02fh	; 5ef5  .......>_?_=;5[/
	defb 03fh,05fh,07eh,0bfh,077h,05fh,03dh,03bh,06fh,0bfh,0ffh,0ffh,07eh,0bbh,06eh,0bbh	; 5f05  ?_~.w_=;o...~.n.
	defb 07fh,0bfh,07bh,0ffh,04dh,0dah,0bdh,0feh,099h,099h,0ach,014h,02eh,017h,02eh,07fh	; 5f15  ..{.M...........
	defb 000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh	; 5f25  .?.?.?.?.?.?....
	defb 080h,01fh,080h,03fh,000h,01fh,080h,01fh,080h,03fh,000h,01fh,080h,00fh,0c0h,00fh	; 5f35  ...?.....?......
	defb 0c0h,00fh,0c0h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,03fh,000h,01fh,080h,00fh	; 5f45  ...........?....
	defb 0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h	; 5f55  ................
	defb 0e0h,007h,0e0h,007h,0a0h,007h,0e0h,003h,070h,003h,0f0h,007h,020h,00fh,000h,080h	; 5f65  ........p... ...
	defb 080h,080h,080h,046h,0c6h,0c6h,046h,0c6h,0c6h,0c6h,0c6h,080h,0c6h,0c6h,046h,080h	; 5f75  ...F..F.......F.
	defb 080h,080h,080h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh,001h,0feh	; 5f85  ................
	defb 001h,0feh,001h,0feh,0feh,0feh,0ffh,0ffh,0ffh,0feh,0fdh,0fdh,0fdh,0feh,0ffh,0ffh	; 5f95  ................
	defb 0ffh,0ffh,0feh,0fch,002h,0fch,002h,0f8h,005h,0f8h,005h,0f8h,007h,0f8h,005h,0f8h	; 5fa5  ................
	defb 007h,0ffh,000h,0dbh,075h,05bh,075h,07bh,07dh,07ah,075h,0dbh,0f7h,0fbh,075h,07eh	; 5fb5  ....u[u{}zu...u~
	defb 075h,0fbh,0f5h,0ebh,0f5h,0fbh,075h,06ah,055h,06ah,0d5h,0aah,0d7h,0aeh,075h,0beh	; 5fc5  u.....ujUj....u.
	defb 077h,0ebh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fd5  w...............
	defb 0ffh,0ffh,0ffh,07fh,080h,07fh,080h,07fh,080h,03fh,040h,03fh,0c0h,03fh,040h,01fh	; 5fe5  .........?@?.?@.
	defb 0a0h,01fh,0e0h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,080h,080h	; 5ff5  ................
	defb 080h,080h,080h,080h,000h,000h,000h,086h,086h,080h,080h,080h,080h,080h,000h,006h	; 6005  ................
	defb 086h,086h,086h,006h,080h,080h,080h,080h,080h,000h,086h,086h,086h,086h,006h,080h	; 6015  ................
	defb 080h,080h,080h,080h,000h,000h,000h,006h,006h,006h,0ffh,000h,0ffh,000h,0ffh,000h	; 6025  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,002h	; 6035  ................
	defb 0e0h,005h,0e0h,002h,0e0h,005h,0f0h,002h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6045  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,001h,0f8h,000h	; 6055  ................
	defb 0f8h,001h,0f8h,000h,0f8h,001h,0f8h,000h,0f8h,001h,0f0h,002h,0e0h,007h,0c0h,00bh	; 6065  ................
	defb 080h,016h,080h,00bh,080h,015h,000h,02bh,000h,017h,02bh,01fh,02ch,019h,022h,015h	; 6075  .......+..+.,.".
	defb 02ah,057h,0adh,057h,0bfh,05fh,0bfh,07fh,0dfh,03eh,0ffh,000h,0ffh,000h,0ffh,000h	; 6085  *W.W._...>......
	defb 0ffh,000h,0ffh,000h,0f8h,000h,0f0h,000h,0e0h,007h,0c0h,008h,080h,014h,000h,028h	; 6095  ...............(
	defb 000h,050h,000h,063h,000h,0d5h,000h,0aah,000h,055h,0afh,05fh,0afh,05fh,0afh,05fh	; 60a5  .P.c.....U._._._
	defb 0beh,05eh,0beh,0dch,0bch,0fch,0f8h,0d8h,0f8h,0d0h,0c0h,015h,0aah,057h,0adh,07fh	; 60b5  .^...........W..
	defb 0dfh,0ffh,000h,0fch,000h,0f2h,000h,0ech,000h,0dch,000h,0bch,001h,078h,003h,070h	; 60c5  .............x.p
	defb 007h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0c3h,000h,001h,000h,000h,03ch,000h,0c2h	; 60d5  .............<..
	defb 000h,001h,002h,001h,002h,005h,0eah,055h,0a7h,05bh,0afh,017h,0afh,01bh,0afh,05fh	; 60e5  .......U.[....._
	defb 037h,05fh,0bfh,06eh,0bdh,05ah,0e7h,0d5h,02fh,01bh,0afh,07fh,0bfh,0ffh,0feh,0f9h	; 60f5  7_.n.Z../.......
	defb 0f7h,08fh,000h,05bh,000h,02fh,000h,057h,000h,0afh,000h,05bh,000h,02fh,080h,00fh	; 6105  ...[./.W...[./..
	defb 0f8h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 6115  ................
	defb 03fh,000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h	; 6125  ?...............
	defb 00fh,0c0h,007h,0e0h,007h,0e0h,007h,0e0h,003h,0e0h,001h,0d8h,000h,0dch,000h,0aeh	; 6135  ................
	defb 000h,0beh,000h,07eh,000h,0beh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,001h,0f8h	; 6145  ...~............
	defb 003h,0f0h,007h,0e0h,003h,0d0h,003h,0b0h,007h,060h,007h,0e0h,007h,0e0h,003h,0f0h	; 6155  .........`......
	defb 003h,0f0h,003h,0f0h,001h,0f8h,001h,0f8h,000h,0fch,000h,0fch,001h,0f8h,003h,0e0h	; 6165  ................
	defb 067h,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h	; 6175  g...............
	defb 080h,080h,080h,000h,006h,086h,006h,080h,080h,080h,000h,086h,086h,006h,080h,080h	; 6185  ................
	defb 080h,080h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh	; 6195  ................
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,002h,0f0h,001h,0f0h,002h,0f0h	; 61a5  ................
	defb 005h,0e0h,003h,0e0h,008h,0e0h,001h,0c0h,00ah,080h,017h,000h,02fh,000h,05fh,000h	; 61b5  ............/._.
	defb 02fh,080h,01fh,0c0h,00bh,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0f8h,000h,0e0h	; 61c5  /...............
	defb 001h,0c0h,006h,080h,014h,080h,010h,000h,023h,000h,029h,000h,056h,000h,02eh,000h	; 61d5  ........#.).V...
	defb 05fh,000h,02fh,000h,05eh,0bch,07ch,0bdh,0f8h,0f9h,0f0h,085h,02bh,000h,05fh,000h	; 61e5  _./.^.|.....+._.
	defb 0bfh,000h,0ffh,000h,0f8h,000h,0e4h,000h,0dch,004h,0b8h,003h,060h,0ffh,000h,0ffh	; 61f5  ............`...
	defb 000h,08fh,000h,007h,000h,003h,070h,001h,088h,000h,004h,000h,004h,016h,0eah,05eh	; 6205  ......p........^
	defb 0aeh,01fh,07fh,05eh,0bdh,07dh,0bah,077h,0cbh,097h,02fh,05eh,0fdh,000h,0fbh,000h	; 6215  ...^.}.w../^....
	defb 0e7h,000h,00fh,000h,02fh,000h,05fh,000h,0afh,000h,05fh,080h,00eh,07fh,000h,07fh	; 6225  ..../._..._.....
	defb 000h,07fh,000h,07fh,000h,03fh,000h,01fh,000h,00fh,0c0h,007h,060h,007h,0e0h,007h	; 6235  .....?......`...
	defb 0e0h,007h,0e0h,00fh,0c0h,00fh,0c0h,01fh,080h,01fh,080h,01fh,080h,03fh,000h,03fh	; 6245  .............?.?
	defb 000h,01fh,080h,01fh,080h,00fh,0c0h,00fh,0c0h,01fh,080h,03fh,000h,080h,080h,080h	; 6255  ...........?....
	defb 080h,080h,080h,080h,046h,046h,046h,080h,080h,046h,0c6h,0c6h,080h,080h,046h,046h	; 6265  ....FFF..F....FF
	defb 046h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6275  F...............
	defb 0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,001h,0fch,000h,0f8h,001h,0f0h,002h	; 6285  ................
	defb 0e0h,005h,0e0h,003h,0e0h,005h,0e0h,00bh,0e0h,004h,0c0h,00ah,080h,005h,000h,02fh	; 6295  .............../
	defb 000h,05fh,080h,03ch,0c0h,015h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,000h,080h,00eh	; 62a5  ._.<............
	defb 000h,031h,000h,040h,000h,081h,0d7h,029h,0f3h,075h,0ebh,0ebh,0d7h,08ah,091h,00fh	; 62b5  .1.@...).u......
	defb 0bfh,0fch,0c1h,025h,0eah,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 62c5  ...%............
	defb 03fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,00fh,0c0h,007h,0a0h,003h,0b0h	; 62d5  ?...............
	defb 003h,0b0h,003h,070h,003h,0f0h,007h,0e0h,007h,0a0h,00fh,040h,00fh,0c0h,007h,0e0h	; 62e5  ...p.......@....
	defb 003h,0f0h,003h,0f0h,007h,040h,080h,080h,080h,080h,080h,080h,0c6h,046h,080h,080h	; 62f5  .....@.......F..
	defb 0c6h,0c6h,080h,080h,0c6h,046h,080h,080h,080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6305  .....F..........
	defb 0ffh,0ffh,0feh,001h,0feh,001h,0fch,003h,0fch,002h,0f8h,007h,0f8h,005h,0f8h,006h	; 6315  ................
	defb 0fch,003h,0fbh,0edh,0deh,0ddh,0aah,0ddh,0eeh,05dh,0afh,05dh,0fah,0d5h,0aah,05dh	; 6325  .........].]...]
	defb 0eeh,07dh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,01fh,0a0h,03fh,040h,03fh,0c0h	; 6335  .}..........?@?.
	defb 07fh,080h,07fh,080h,03fh,040h,03fh,0c0h,07fh,080h,006h,000h,080h,080h,080h,080h	; 6345  ....?@?.........
	defb 006h,006h,080h,080h,080h,080h,006h,006h,046h,046h,046h,080h,000h,006h,080h,080h	; 6355  ........FFF.....
	defb 080h,080h,006h,000h,080h,080h,080h,080h,07fh,000h,01fh,000h,007h,080h,001h,0e0h	; 6365  ................
	defb 000h,0f8h,000h,07eh,000h,01fh,080h,007h,0e0h,001h,0f8h,000h,0feh,000h,0ffh,000h	; 6375  ...~............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0e0h,000h,0c0h,00eh,080h,01fh	; 6385  ................
	defb 000h,03bh,000h,031h,000h,0bbh,000h,0bdh,000h,0deh,000h,00fh,020h,007h,0f0h,001h	; 6395  .;.1........ ...
	defb 0f8h,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h	; 63a5  ..............?.
	defb 01fh,080h,01fh,080h,01fh,080h,03fh,000h,01ch,000h,000h,080h,000h,0e3h,000h,0ffh	; 63b5  ......?.........
	defb 000h,07fh,000h,010h,080h,010h,0c7h,010h,08fh,020h,08fh,020h,08fh,020h,08fh,020h	; 63c5  ......... . . . 
	defb 08fh,020h,08fh,020h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h	; 63d5  . . .@.@.@.@.@.@
	defb 01fh,040h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,0c7h,010h,0c7h,010h	; 63e5  .@. . . . . ....
	defb 0c7h,010h,0c7h,010h,0c7h,010h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 63f5  ................
	defb 0ffh,000h,0fch,000h,0e0h,000h,080h,003h,000h,01fh,000h,07fh,000h,0f8h,000h,0e0h	; 6405  ................
	defb 007h,080h,01fh,000h,07fh,000h,0ffh,000h,0fch,000h,0f0h,000h,0e0h,003h,080h,00fh	; 6415  ................
	defb 000h,01fh,000h,07eh,000h,0f8h,001h,0e0h,007h,080h,01fh,000h,07fh,000h,0ffh,000h	; 6425  ...~............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,080h,080h,080h,046h,080h,080h,080h	; 6435  ............F...
	defb 046h,046h,046h,000h,046h,080h,080h,080h,046h,080h,080h,080h,0f3h,008h,0f0h,00ch	; 6445  FFF.F...F.......
	defb 0f0h,007h,0f0h,003h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,003h,070h,007h	; 6455  ..............p.
	defb 000h,08ch,000h,0edh,000h,077h,000h,003h,0f8h,000h,0ffh,000h,07fh,000h,03fh,080h	; 6465  .....w........?.
	defb 03fh,080h,03fh,080h,01fh,000h,000h,0c0h,000h,0ffh,000h,010h,0c7h,010h,08fh,020h	; 6475  ?.?............ 
	defb 08fh,020h,08fh,020h,08fh,020h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h	; 6485  . . . .@.@.@.@.@
	defb 08fh,020h,08fh,020h,08fh,020h,0c7h,010h,0c7h,010h,0c7h,010h,0efh,000h,0ffh,000h	; 6495  . . . ..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 64a5  ................
	defb 0f8h,001h,0e0h,007h,000h,01eh,001h,0fch,003h,0c0h,03fh,000h,08fh,030h,00fh,070h	; 64b5  ..........?..0.p
	defb 00fh,0e0h,01fh,0c0h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,046h	; 64c5  ....?..........F
	defb 080h,080h,046h,046h,046h,046h,080h,080h,080h,080h,080h,0c6h,020h,0c0h,019h,0e0h	; 64d5  ..FFFF...... ...
	defb 00fh,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,080h,01fh,040h,01ch	; 64e5  ...........?..@.
	defb 0c0h,000h,0e3h,000h,03fh,0c0h,010h,0c7h,010h,08fh,020h,08fh,020h,08fh,020h,08fh	; 64f5  ....?..... . . .
	defb 020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,0c7h,010h,0c7h,010h,0efh,000h,0ffh	; 6505   . . . . .......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,00ch,083h,018h,007h	; 6515  ................
	defb 070h,00fh,0c0h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,046h,0c6h,046h	; 6525  p..?.........F.F
	defb 0c6h,046h,0c6h,080h,080h,0feh,001h,0feh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6535  .F..............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,05fh,000h	; 6545  .............._.
	defb 09ah,000h,0efh,087h,068h,087h,058h,08fh,050h,08fh,070h,08fh,050h,0ffh,0ffh,0efh	; 6555  ....h.X.P.p.P...
	defb 0efh,0ffh,0ffh,0ffh,0ffh,03fh,040h,03fh,0c0h,07fh,080h,0ffh,000h,0ffh,000h,0ffh	; 6565  .....?@?........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,006h,006h,000h	; 6575  ................
	defb 080h,080h,080h,000h,006h,046h,046h,000h,080h,006h,006h,000h,000h,046h,046h,006h	; 6585  .....FF......FF.
	defb 000h,080h,000h,046h,046h,006h,006h,046h,046h,046h,000h,001h,038h,081h,018h,080h	; 6595  ...FF..FFF..8...
	defb 01ch,0c0h,00ch,0c0h,00ch,0c0h,00eh,0c0h,00eh,0e0h,006h,0e0h,007h,0e0h,007h,0e0h	; 65a5  ................
	defb 007h,0f0h,003h,0f0h,003h,0f8h,001h,0f8h,001h,0fch,000h,0fch,000h,0feh,000h,0feh	; 65b5  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 65c5  ................
	defb 000h,0ffh,000h,0ffh,000h,07eh,000h,07ch,000h,078h,001h,038h,001h,03ch,000h,01ch	; 65d5  .....~.|.x.8.<..
	defb 080h,01ch,080h,008h,0c1h,008h,0c1h,000h,0e3h,000h,0e3h,000h,0f7h,000h,06eh,000h	; 65e5  ..............n.
	defb 05ch,001h,038h,001h,070h,000h,06ch,000h,02ch,080h,01eh,0c0h,00fh,0c0h,00eh,0c0h	; 65f5  \.8.p.l.,.......
	defb 00dh,080h,013h,080h,01eh,0c0h,00dh,0e0h,003h,0f0h,003h,0f0h,003h,0f8h,001h,0fch	; 6605  ................
	defb 000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 6615  ................
	defb 036h,000h,034h,000h,02ch,001h,068h,003h,070h,007h,0a0h,00fh,0c0h,007h,0e0h,007h	; 6625  6.4.,.h.p.......
	defb 060h,003h,0b0h,003h,0b0h,003h,0b0h,007h,0a0h,00fh,040h,01fh,000h,03fh,000h,0ffh	; 6635  `.........@..?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh	; 6645  ...........?....
	defb 080h,03fh,000h,03fh,000h,03fh,000h,01fh,080h,01fh,080h,00eh,0c0h,000h,0e0h,000h	; 6655  .?.?.?..........
	defb 0f0h,000h,07dh,000h,03dh,080h,00dh,0c0h,000h,0f0h,000h,0feh,000h,0ffh,000h,0ffh	; 6665  ..}.=...........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,010h,0c6h,010h,046h	; 6675  ...............F
	defb 010h,0e2h,008h,0e2h,008h,0e2h,008h,0e2h,008h,0f1h,004h,0f1h,004h,0f1h,004h,0f1h	; 6685  ................
	defb 004h,0f1h,004h,0f8h,002h,0f8h,002h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh	; 6695  ................
	defb 000h,0ffh,000h,0feh,000h,0c6h,000h,082h,000h,000h,038h,000h,07ch,000h,0feh,000h	; 66a5  ..........8.|...
	defb 0eeh,000h,0deh,000h,0dch,001h,0d8h,003h,0e0h,007h,0e0h,001h,070h,000h,038h,080h	; 66b5  ............p.8.
	defb 01eh,0c0h,007h,0e0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,001h,038h,001h,078h,001h	; 66c5  ............8.x.
	defb 078h,001h,078h,003h,070h,003h,070h,001h,078h,001h,038h,000h,03ch,080h,01ch,080h	; 66d5  x.x.p.p.x.8.<...
	defb 01ch,0c0h,00eh,0c0h,00eh,0c0h,00eh,040h,00eh,000h,08eh,000h,064h,000h,018h,080h	; 66e5  .......@....d...
	defb 004h,080h,014h,081h,018h,001h,028h,081h,018h,080h,004h,081h,018h,001h,038h,003h	; 66f5  ......(.......8.
	defb 030h,003h,030h,003h,070h,007h,060h,007h,060h,007h,060h,003h,030h,003h,030h,003h	; 6705  0.0.p.`.`.`.0.0.
	defb 030h,083h,010h,0c7h,010h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh	; 6715  0...............
	defb 000h,00fh,0e0h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,080h,080h,080h,006h	; 6725  ................
	defb 046h,000h,080h,006h,000h,046h,046h,006h,000h,046h,046h,006h,046h,046h,000h,0f0h	; 6735  F....FF..FF.FF..
	defb 003h,0f0h,003h,0f8h,001h,0f8h,001h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,03fh	; 6745  ...............?
	defb 000h,01fh,080h,01fh,080h,00eh,0c0h,00ch,0c0h,00ch,0c0h,006h,0e0h,006h,060h,000h	; 6755  ..............`.
	defb 030h,000h,039h,000h,03fh,080h,016h,080h,00ch,080h,01ah,0c0h,00ah,0e0h,001h,0f0h	; 6765  0.9.?...........
	defb 003h,0f0h,002h,0f0h,002h,0f8h,001h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh	; 6775  ................
	defb 000h,081h,034h,001h,034h,001h,028h,003h,0e0h,007h,0c0h,007h,020h,003h,030h,003h	; 6785  ..4.4.(..... .0.
	defb 0d0h,007h,0c0h,00fh,080h,03fh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,00fh	; 6795  .....?.....?....
	defb 040h,01fh,080h,01fh,080h,006h,0c0h,000h,0e0h,000h,079h,000h,03dh,080h,00dh,0c0h	; 67a5  @.........y.=...
	defb 001h,0f0h,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch	; 67b5  ................
	defb 001h,0f8h,003h,088h,023h,088h,023h,0c4h,011h,0c4h,011h,0c6h,010h,0c6h,010h,0e3h	; 67c5  ....#.#.........
	defb 008h,0f1h,004h,0f8h,003h,0fch,000h,0fch,000h,0fch,001h,0fch,000h,0fch,000h,0fch	; 67d5  ................
	defb 001h,0f8h,001h,008h,003h,000h,003h,000h,0f1h,000h,0f9h,000h,0b8h,002h,0b0h,007h	; 67e5  ................
	defb 0c0h,003h,0c0h,000h,060h,000h,01fh,0e0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh	; 67f5  ....`...........
	defb 0c0h,01fh,0c0h,01fh,0c0h,03fh,080h,01fh,0c0h,01fh,0c0h,01fh,0c0h,00fh,0e0h,00fh	; 6805  .....?..........
	defb 060h,00fh,060h,00fh,060h,00fh,0c0h,00fh,0c0h,01fh,000h,01fh,0c0h,01fh,080h,01fh	; 6815  `.`.`...........
	defb 0c0h,01fh,080h,03fh,000h,03fh,000h,03fh,080h,03fh,080h,03fh,080h,03fh,080h,07fh	; 6825  ...?.?.?.?.?.?..
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 6835  ................
	defb 080h,080h,046h,046h,080h,046h,046h,046h,046h,046h,046h,080h,080h,080h,0e3h,008h	; 6845  ..FF.FFFFFF.....
	defb 0e3h,008h,0e1h,00ch,0f1h,004h,0f0h,006h,0f0h,006h,0f8h,003h,0f8h,003h,0fdh,000h	; 6855  ................
	defb 0fch,001h,0fch,001h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ech,001h	; 6865  ................
	defb 0c4h,011h,0c0h,009h,082h,028h,0c6h,010h,086h,010h,00fh,060h,01fh,0c0h,03fh,080h	; 6875  .....(.....`..?.
	defb 03fh,080h,01fh,080h,00fh,0e0h,01fh,080h,01eh,080h,004h,021h,080h,03bh,0c0h,00ah	; 6885  ?..........!.;..
	defb 0f0h,003h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,047h,010h	; 6895  ..............G.
	defb 007h,030h,007h,030h,007h,090h,007h,090h,003h,098h,003h,048h,083h,028h,0c7h,010h	; 68a5  .0.0.......H.(..
	defb 0cfh,000h,0c7h,010h,0c7h,010h,08fh,020h,08fh,020h,00fh,020h,00fh,090h,00fh,090h	; 68b5  ....... . . ....
	defb 06fh,000h,01fh,000h,00fh,0e0h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h	; 68c5  o...............
	defb 046h,0c6h,0c6h,0c6h,046h,0c6h,080h,080h,0fch,002h,0fch,003h,0fch,002h,0fch,003h	; 68d5  F...F...........
	defb 0fch,002h,0feh,001h,0feh,001h,0feh,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 68e5  ................
	defb 0d5h,0efh,0f5h,0efh,0edh,05eh,0bfh,0ffh,0bfh,0dfh,0bfh,0dfh,0ebh,0f7h,0fdh,0ffh	; 68f5  .....^..........
	defb 07fh,080h,03fh,040h,03fh,0c0h,03fh,040h,03fh,0c0h,01fh,0a0h,01fh,0e0h,01fh,0a0h	; 6905  ..?@?.?@?.......
	defb 0ffh,07fh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,000h,046h,046h,006h,006h,006h,006h,006h	; 6915  .........FF.....
	defb 006h,006h,080h,000h,000h,0c6h,046h,046h,046h,046h,046h,000h,000h,000h,000h,046h	; 6925  ......FFFFF....F
	defb 046h,000h,000h,080h,080h,080h,080h,080h,080h,046h,000h,000h,080h,080h,080h,080h	; 6935  F........F......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 6945  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,003h,0c0h,005h,000h	; 6955  ................
	defb 01dh,000h,075h,000h,094h,000h,004h,001h,080h,000h,0e0h,000h,075h,000h,03fh,000h	; 6965  ..u.........u.?.
	defb 02fh,000h,025h,000h,025h,000h,024h,080h,004h,0e0h,004h,0f0h,000h,0fah,000h,0feh	; 6975  /.%.%.$.........
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6985  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 6995  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 69a5  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 69b5  ................
	defb 000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 69c5  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 69d5  ................
	defb 000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,08fh	; 69e5  ................
	defb 020h,00fh,040h,01fh,040h,01fh,0c0h,01fh,0c0h,01fh,040h,01fh,040h,03fh,000h,03fh	; 69f5   .@.@.....@.@?.?
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0feh,000h,078h,000h,000h,005h,000h,057h,0abh	; 6a05  .........x....W.
	defb 0ffh,0fbh,0fah,0f3h,0f2h,0f2h,0f2h,005h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h	; 6a15  ................
	defb 0f0h,007h,070h,007h,070h,007h,070h,00fh,060h,00fh,060h,00fh,060h,00fh,060h,00fh	; 6a25  ..p.p.p.`.`.`.`.
	defb 0e0h,00fh,060h,00fh,0e0h,00fh,060h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh	; 6a35  ..`...`.........
	defb 0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh,0e0h,00fh	; 6a45  ................
	defb 060h,00fh,060h,00fh,060h,00fh,0e0h,00fh,060h,00fh,0e0h,00fh,060h,00fh,060h,00fh	; 6a55  `.`.`...`...`.`.
	defb 060h,00fh,060h,00fh,060h,00fh,060h,00fh,060h,00fh,060h,00fh,060h,00fh,060h,00fh	; 6a65  `.`.`.`.`.`.`.`.
	defb 060h,00fh,060h,00fh,0e0h,00fh,060h,00fh,0e0h,00fh,060h,00fh,0e0h,00fh,060h,00fh	; 6a75  `.`...`...`...`.
	defb 060h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh	; 6a85  `.@.@.@.@.@.@.@.
	defb 040h,01fh,040h,01fh,040h,01fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6a95  @.@.@.@.........
	defb 000h,0feh,000h,0feh,000h,0fch,000h,0fch,001h,0f8h,001h,0f0h,003h,0c0h,007h,000h	; 6aa5  ................
	defb 01eh,000h,0beh,000h,07eh,000h,0f6h,000h,0f6h,000h,0b6h,000h,0f2h,000h,0d2h,000h	; 6ab5  ....~...........
	defb 0d2h,000h,0d2h,005h,0d0h,007h,0d0h,007h,050h,007h,050h,007h,050h,007h,050h,007h	; 6ac5  ........P.P.P.P.
	defb 050h,00fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh	; 6ad5  P.@.@.@.@.@.@.@.
	defb 040h,01fh,040h,01fh,040h,0bfh,000h,0c7h,010h,087h,030h,087h,030h,007h,070h,007h	; 6ae5  @.@.@.....0.0.p.
	defb 070h,007h,070h,007h,0f0h,007h,0d0h,007h,0d0h,007h,0c0h,01fh,0c0h,01fh,0c0h,01fh	; 6af5  p.p.............
	defb 0c0h,01fh,0c0h,01fh,040h,01fh,040h,0bfh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6b05  ....@.@.........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,080h,046h,000h	; 6b15  ..............F.
	defb 080h,080h,080h,080h,080h,046h,046h,046h,046h,046h,000h,000h,000h,046h,000h,000h	; 6b25  .....FFFFF...F..
	defb 080h,080h,080h,046h,000h,080h,080h,080h,080h,080h,0ffh,000h,07fh,000h,03fh,080h	; 6b35  ...F..........?.
	defb 01fh,0c0h,01eh,0c0h,000h,0a1h,000h,01fh,0c0h,019h,0e0h,00eh,0e0h,00bh,0f0h,002h	; 6b45  ................
	defb 0f8h,002h,0f8h,002h,0fdh,000h,0ffh,000h,0ffh,000h,0f1h,004h,0e3h,008h,0c3h,018h	; 6b55  ................
	defb 083h,028h,007h,060h,00fh,0e0h,01fh,040h,01fh,040h,000h,000h,000h,055h,000h,0eah	; 6b65  .(.`...@.@...U..
	defb 000h,07fh,000h,05eh,000h,05ch,080h,01ch,0c1h,01ch,0c1h,01ch,0c1h,01ch,0e1h,00ch	; 6b75  ...^.\..........
	defb 0e1h,00ch,0e1h,00ch,0e1h,00ch,0c1h,00ch,0c1h,01ch,0c1h,01ch,0c1h,01ch,0c1h,01ch	; 6b85  ................
	defb 0c1h,01ch,0c1h,01ch,0c1h,01ch,0c1h,01ch,0c1h,01ch,0c1h,01ch,0c1h,00ch,0c1h,00ch	; 6b95  ................
	defb 0c1h,01ch,0e1h,01ch,0e1h,00ch,0e1h,00ch,0e1h,00ch,0e1h,00ch,0e1h,00ch,0e1h,00ch	; 6ba5  ................
	defb 0e1h,00ch,0e1h,00ch,0e1h,00ch,0c1h,00ch,0c1h,01ch,0e1h,00ch,0e3h,008h,0e3h,008h	; 6bb5  ................
	defb 0e3h,008h,0e3h,008h,0e3h,008h,0e3h,008h,0e3h,008h,0ffh,000h,0ffh,000h,0ffh,000h	; 6bc5  ................
	defb 0feh,000h,0fch,000h,0f8h,001h,0f8h,003h,0e0h,003h,000h,01eh,000h,07eh,000h,0fah	; 6bd5  .............~..
	defb 000h,0fah,000h,0aah,000h,0aah,001h,0a8h,003h,028h,083h,028h,083h,028h,087h,020h	; 6be5  .........(.(.(. 
	defb 08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,0dfh,000h,0ffh,000h	; 6bf5  . . . . . . ....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,08fh,020h,00fh,020h,00fh,060h	; 6c05  ........... . .`
	defb 00fh,060h,00fh,0e0h,00fh,0e0h,00fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,040h,0bfh,000h	; 6c15  .`...........@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h	; 6c25  ................
	defb 080h,080h,080h,080h,046h,046h,046h,046h,080h,046h,046h,046h,046h,046h,046h,046h	; 6c35  ....FFFF.FFFFFFF
	defb 080h,080h,080h,0bfh,000h,01fh,040h,08fh,020h,080h,020h,0c0h,00fh,0e0h,008h,0e0h	; 6c45  ......@. . .....
	defb 00eh,0f0h,005h,0f0h,005h,0f8h,001h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh	; 6c55  ................
	defb 000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 6c65  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6c75  ................
	defb 000h,0ffh,000h,09fh,000h,01fh,040h,01fh,040h,03eh,080h,07ch,001h,070h,001h,000h	; 6c85  ......@.@>.|.p..
	defb 08bh,000h,055h,000h,0fdh,000h,0d5h,000h,0d4h,001h,0d4h,003h,0d0h,007h,050h,007h	; 6c95  ..U...........P.
	defb 050h,00fh,040h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh	; 6ca5  P.@.............
	defb 0c0h,01fh,0c0h,01fh,040h,01fh,0c0h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh	; 6cb5  ....@...@.@.@.@.
	defb 040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh	; 6cc5  @.@.@.@.@.@.@.@.
	defb 040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,0c0h,01fh,0c0h,03fh,080h,03fh	; 6cd5  @.@.@.@.@....?.?
	defb 080h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6ce5  ................
	defb 000h,0ffh,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,046h	; 6cf5  ...............F
	defb 0c6h,0c6h,046h,046h,0c6h,0c6h,080h,0f3h,00ch,0e3h,014h,0c6h,029h,086h,059h,080h	; 6d05  ..FF........).Y.
	defb 07fh,080h,05dh,000h,0abh,000h,0f7h,0ebh,0f7h,0fbh,0f7h,0ffh,0f7h,0efh,0f7h,0efh	; 6d15  ..].............
	defb 0f7h,0efh,0f7h,0efh,0f7h,0ffh,0f7h,0e3h,01ch,0e3h,014h,0e3h,01ch,0e3h,014h,0e3h	; 6d25  ................
	defb 01ch,0e3h,014h,0e3h,01ch,0e3h,014h,01fh,0a0h,01fh,0e0h,01fh,0a0h,01fh,060h,03fh	; 6d35  ..............`?
	defb 0c0h,03fh,040h,03fh,0c0h,03fh,040h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d45  .?@?.?@.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,01fh,000h,000h,055h,0aah,0ffh,000h,0ffh	; 6d55  ...........U....
	defb 07fh,0f7h,0fdh,0feh,0ffh,0ffh,0ffh	; 6d65

; ----------------------------------------------------------------------
; DATOS guion_en_uso: Por que distancia va, y por donde lo lee
;   0x6d6c..0x6d70  (4 bytes)
DATA_guion_en_uso:
	defb 000h,000h,070h,06dh	; 6d6c

; ----------------------------------------------------------------------
; DATOS guiones: Que enemigo o que recogida sale, y cada cuanto
;   0x6d70..0x6dc1  (81 bytes)
DATA_guiones:
	defb 000h,01eh,058h,01eh,0a0h,028h,018h,028h,098h,028h,018h,014h,058h,014h,002h,04fh	; 6d70  ..X..(.(.(..X..O
	defb 01eh,058h,01eh,018h,014h,00ah,043h,01eh,058h,014h,098h,01eh,058h,01eh,058h,020h	; 6d80  .X....C.X...X.X 
	defb 0ffh,0ffh,000h,000h,014h,058h,014h,0a0h,00ah,002h,0cfh,00ah,00ah,0cfh,01eh,018h	; 6d90  .....X..........
	defb 01eh,098h,01eh,018h,00ah,012h,0cfh,00ah,00ah,0c7h,01eh,058h,01eh,018h,014h,00ah	; 6da0  ...........X....
	defb 043h,01eh,058h,014h,098h,01eh,058h,01eh,058h,01eh,018h,01eh,058h,011h,0ffh,0ffh	; 6db0  C.X...X.X...X...
	defb 000h	; 6dc0

; ----------------------------------------------------------------------
; DATOS recorrido_en_uso: Recorrido en uso
;   0x6dc1..0x6dc3  (2 bytes)
DATA_recorrido_en_uso:
	defb 0c3h,06dh	; 6dc1

; ----------------------------------------------------------------------
; DATOS recorridos: Que filas de arboles tocan, en las dos fases
;   0x6dc3..0x6eef  (300 bytes)
DATA_recorridos:
	defb 000h,004h,000h,004h,001h,003h,002h,001h,005h,003h,002h,001h,002h,006h,004h,000h	; 6dc3  ................
	defb 006h,001h,005h,003h,002h,007h,004h,005h,002h,003h,004h,000h,007h,001h,005h,003h	; 6dd3  ................
	defb 003h,007h,004h,005h,008h,001h,008h,005h,009h,004h,009h,002h,009h,005h,008h,001h	; 6de3  ................
	defb 001h,001h,00ah,005h,00ah,004h,00ah,00ah,00bh,009h,008h,001h,00bh,00ch,008h,008h	; 6df3  ................
	defb 00ah,009h,004h,00bh,00ch,009h,005h,00bh,00dh,001h,00dh,002h,008h,006h,00dh,002h	; 6e03  ................
	defb 00dh,00ah,00bh,001h,00ah,009h,004h,001h,00eh,001h,003h,00eh,00ah,009h,004h,00bh	; 6e13  ................
	defb 00ch,00eh,009h,004h,001h,00eh,001h,003h,00eh,001h,00eh,004h,00eh,00ch,008h,001h	; 6e23  ................
	defb 008h,005h,009h,004h,009h,002h,009h,005h,008h,001h,001h,001h,00ah,005h,00ah,004h	; 6e33  ................
	defb 00ah,00ah,00bh,009h,008h,001h,00bh,00ch,008h,008h,00ah,009h,004h,00bh,00ch,009h	; 6e43  ................
	defb 005h,00bh,000h,000h,000h,000h,000h,000h,018h,015h,018h,015h,017h,016h,015h,019h	; 6e53  ................
	defb 017h,016h,015h,016h,01ah,018h,015h,01ah,015h,019h,017h,016h,01bh,018h,019h,016h	; 6e63  ................
	defb 017h,018h,015h,01bh,015h,019h,017h,017h,01bh,018h,019h,01ch,015h,01ch,019h,01dh	; 6e73  ................
	defb 018h,01dh,016h,01dh,019h,01ch,015h,015h,015h,01eh,019h,01eh,018h,01eh,01eh,01fh	; 6e83  ................
	defb 01dh,01ch,015h,01fh,020h,01ch,01ch,01eh,01dh,018h,01fh,020h,01dh,019h,01fh,021h	; 6e93  .... ...... ...!
	defb 015h,021h,016h,01ch,01ah,024h,016h,021h,01eh,01fh,015h,01eh,01dh,025h,015h,025h	; 6ea3  .!...$.!.....%.%
	defb 015h,017h,024h,01eh,01dh,018h,01fh,027h,01dh,018h,015h,022h,015h,017h,022h,015h	; 6eb3  ..$....'..."..".
	defb 026h,018h,026h,01ch,015h,01ch,023h,01dh,018h,01dh,016h,01dh,019h,023h,015h,015h	; 6ec3  &.&...#......#..
	defb 015h,01eh,019h,01eh,015h,027h,01eh,01fh,01dh,016h,026h,023h,01ch,023h,01ch,01eh	; 6ed3  .....'....&#.#..
	defb 01dh,018h,023h,01eh,01dh,019h,01fh,000h,000h,000h,000h,000h	; 6ee3  ..#.........

; ----------------------------------------------------------------------
; DATOS filas_que_se_ven: Doce
;   0x6eef..0x6f83  (148 bytes)
DATA_filas_que_se_ven:
	defb 0f3h,06eh,000h,000h,017h,0ffh,0ffh,091h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b4h	; 6eef  .n..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,016h,0ffh,0ffh	; 6eff  ................
	defb 0ffh,001h,001h,002h,002h,000h,000h,013h,000h,001h,001h,002h,000h,001h,013h,002h	; 6f0f  ................
	defb 001h,002h,002h,000h,000h,014h,000h,003h,002h,002h,000h,001h,014h,002h,003h,002h	; 6f1f  ................
	defb 002h,0ffh,0ffh,009h,000h,0ffh,00ah,005h,001h,004h,001h,0ffh,009h,002h,004h,001h	; 6f2f  ................
	defb 0ffh,004h,000h,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,001h,000h,0ffh,009h,003h,009h	; 6f3f  ................
	defb 008h,001h,007h,0ffh,001h,007h,0ffh,00ah,001h,001h,001h,007h,0ffh,009h,004h,001h	; 6f4f  ................
	defb 007h,0ffh,009h,006h,001h,007h,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,009h,005h,004h	; 6f5f  ................
	defb 000h,0ffh,007h,030h,0ffh,007h,030h,0ffh,009h,00eh,004h,000h,0ffh,00ah,002h,001h	; 6f6f  ...0..0.........
	defb 007h,010h,0ffh,009h	; 6f7f

; ----------------------------------------------------------------------
; DATOS filas_de_arboles: Cuantos bytes, donde estan, y que arboles y en que
;   sitio
;   0x6f83..0x724c  (713 bytes)
DATA_filas_de_arboles:
	defb 00ch,001h,070h,00eh,00dh,070h,00fh,01bh,070h,011h,02ah,070h,00fh,03bh,070h,00eh	; 6f83  ..p..p..p.*p.;p.
	defb 04ah,070h,010h,058h,070h,00eh,068h,070h,011h,076h,070h,013h,087h,070h,014h,09ah	; 6f93  Jp.Xp.hp.vp..p..
	defb 070h,017h,0aeh,070h,011h,0c5h,070h,014h,0d6h,070h,014h,0eah,070h,000h,0feh,070h	; 6fa3  p..p..p..p..p..p
	defb 000h,0feh,070h,000h,0feh,070h,000h,0feh,070h,000h,0feh,070h,000h,0feh,070h,00fh	; 6fb3  ..p..p..p..p..p.
	defb 0feh,070h,010h,00dh,071h,012h,01dh,071h,00fh,02fh,071h,00eh,03eh,071h,010h,04ch	; 6fc3  .p..q..q./q.>q.L
	defb 071h,00eh,05ch,071h,011h,06ah,071h,011h,07bh,071h,011h,08ch,071h,010h,09dh,071h	; 6fd3  q.\q.jq.{q..q..q
	defb 011h,0adh,071h,014h,0beh,071h,014h,0d2h,071h,018h,0e6h,071h,017h,0feh,071h,011h	; 6fe3  ..q..q..q..q..q.
	defb 015h,072h,013h,026h,072h,013h,039h,072h,000h,04ch,072h,000h,04ch,072h,0ffh,0ffh	; 6ff3  .r.&r.9r.Lr.Lr..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh	; 7003  ................
	defb 0ffh,0ffh,0ffh,0ffh,016h,0ffh,0ffh,0ffh,090h,0ffh,0ffh,017h,0ffh,0ffh,0ffh,0ffh	; 7013  ................
	defb 0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh,090h,0ffh,0ffh,004h,016h,0ffh,0ffh,0ffh,083h	; 7023  ................
	defb 0ffh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh,017h,0ffh,0ffh,091h,0ffh,0ffh,0ffh,0ffh	; 7033  ................
	defb 0ffh,0ffh,0ffh,0b4h,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7043  ................
	defb 0ffh,016h,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0b2h,0ffh,004h,0ffh,0ffh,016h,0ffh,0ffh	; 7053  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,016h	; 7063  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,017h,090h,022h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,016h	; 7073  ......."........
	defb 024h,0ffh,0ffh,0ffh,0ffh,0ffh,017h,023h,032h,0ffh,0ffh,0ffh,035h,033h,0ffh,0ffh	; 7083  $......#2...53..
	defb 0ffh,0ffh,016h,025h,0ffh,0ffh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,034h,032h,0ffh,035h	; 7093  ...%........42.5
	defb 023h,0ffh,0ffh,0ffh,0ffh,035h,017h,0ffh,033h,0ffh,0ffh,090h,030h,0ffh,0ffh,037h	; 70a3  #....5..3...0..7
	defb 0ffh,0ffh,034h,032h,0ffh,035h,024h,033h,0ffh,0ffh,0ffh,0ffh,031h,036h,0ffh,033h	; 70b3  ..42.5$3....16.3
	defb 0ffh,0ffh,090h,0ffh,091h,0ffh,0ffh,0ffh,023h,0ffh,0ffh,0ffh,0ffh,0ffh,025h,0ffh	; 70c3  ........#.....%.
	defb 0ffh,017h,0ffh,090h,091h,0ffh,0ffh,022h,023h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 70d3  ......."#.......
	defb 024h,017h,0ffh,016h,025h,0ffh,0ffh,090h,091h,016h,017h,0ffh,0ffh,0ffh,0ffh,0ffh	; 70e3  $...%...........
	defb 0ffh,0ffh,0ffh,023h,024h,0ffh,0ffh,022h,015h,0ffh,0ffh,0ffh,0ffh,00ah,0ffh,0ffh	; 70f3  ...#$.."........
	defb 0ffh,08dh,0ffh,0ffh,0ffh,0ffh,01eh,0ffh,0ffh,0ffh,098h,0ffh,0ffh,00dh,01fh,0ffh	; 7103  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,0ffh,098h,0ffh,0ffh,00ch,01eh,0ffh	; 7113  ................
	defb 0ffh,0ffh,08bh,0ffh,0ffh,0ffh,0ffh,00ah,01fh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,099h	; 7123  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bch,0ffh,0ffh,0ffh,0ffh,0ffh,00ah,0ffh,0ffh	; 7133  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,01eh,0ffh,0ffh,0ffh,0ffh,0ffh,00ah,0bdh,0ffh,00ch,0ffh	; 7143  ................
	defb 0ffh,01eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00ah,0ffh,0ffh,0ffh,0ffh	; 7153  ................
	defb 0ffh,0ffh,0ffh,01eh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,098h,00ah,0ffh,0ffh,0ffh,0ffh	; 7163  ................
	defb 0ffh,0ffh,0ffh,01eh,08ch,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,00bh,0ffh,0ffh,0ffh,03dh	; 7173  ...............=
	defb 0ffh,0ffh,0ffh,0ffh,01eh,025h,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,03ah,0ffh	; 7183  .....%........:.
	defb 00bh,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,03bh,0ffh,0ffh,098h,0ffh,0ffh,0ffh,0ffh,03ch	; 7193  .......;.......<
	defb 0ffh,024h,0ffh,0ffh,0ffh,0ffh,039h,0ffh,0ffh,0ffh,098h,0ffh,099h,0ffh,0ffh,0ffh	; 71a3  .$....9.........
	defb 08bh,0ffh,0ffh,0ffh,0ffh,0ffh,08dh,0ffh,0ffh,01fh,0ffh,098h,099h,0ffh,0ffh,00ah	; 71b3  ................
	defb 00bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00ch,01fh,0ffh,01eh,025h,0ffh,0ffh,098h	; 71c3  ............%...
	defb 099h,01eh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00bh,00ch,0ffh,0ffh,00ah	; 71d3  ................
	defb 01dh,0ffh,0ffh,040h,0c7h,0ffh,039h,0ffh,0ffh,03ch,0ffh,0ffh,0ffh,0ffh,0ffh,018h	; 71e3  ...@..9..<......
	defb 09fh,0ffh,029h,02eh,0ffh,02ah,02dh,0ffh,02bh,02ch,0ffh,018h,09fh,0ffh,0ffh,029h	; 71f3  ..)..*-.+,.....)
	defb 02eh,0ffh,0ffh,02ah,02dh,0ffh,0ffh,02bh,02ch,0ffh,0ffh,00ch,0ffh,01fh,0ffh,018h	; 7203  ...*-..+,.......
	defb 0ffh,0ffh,0ffh,0ffh,00ah,02ch,0ffh,0ffh,0ffh,02dh,0ffh,0ffh,0ffh,0ffh,0c7h,040h	; 7213  .....,...-.....@
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c7h,098h,02ah,0ffh,0ffh,0ffh,02ch,00bh,0ffh,0ffh,0ffh	; 7223  .......*...,....
	defb 0ffh,01eh,08ch,0ffh,0ffh,0ffh,0ffh,0ffh,0c7h,02bh,03ah,0ffh,0ffh,0ffh,00dh,02bh	; 7233  .........+:....+
	defb 0ffh,0ffh,0ffh,0ffh,0c7h,025h,0ffh,0ffh,0ffh	; 7243  .....%...

; ----------------------------------------------------------------------
; DATOS suelo_y_cielo: Tres dibujos que se turnan
;   0x724c..0x78a0  (1620 bytes)
DATA_suelo_y_cielo:
	defb 0c0h,0c0h,020h,0c0h,0c0h,020h,020h,020h,020h,020h,020h,0c0h,020h,020h,0c0h,020h	; 724c  .. ..      .  . 
	defb 020h,020h,020h,020h,020h,020h,020h,020h,0c0h,020h,020h,020h,020h,020h,0c0h,0c0h	; 725c          .     ..
	defb 020h,0c0h,0c0h,020h,020h,020h,020h,020h,020h,0c0h,020h,020h,0c0h,020h,020h,020h	; 726c   ..      .  .   
	defb 020h,020h,020h,020h,020h,020h,0c0h,020h,020h,020h,020h,020h,0aah,055h,02bh,055h	; 727c        .     .U+U
	defb 02eh,015h,08ch,007h,08ah,045h,022h,011h,008h,084h,0c0h,0a0h,078h,024h,012h,02dh	; 728c  .....E".....x$.-
	defb 017h,08ah,055h,00ah,000h,0c0h,079h,0f2h,065h,01ah,0bch,06dh,01bh,0a4h,016h,04ch	; 729c  ..U...y.e..m...L
	defb 015h,0bbh,055h,0aah,055h,0aah,05dh,0abh,055h,0a2h,05fh,0ffh,0aah,055h,00ah,001h	; 72ac  ..U.U.].U._..U..
	defb 084h,0f8h,0feh,0bfh,057h,0abh,015h,0eah,0f1h,00ch,0f0h,0bch,0d6h,0ebh,0f5h,06bh	; 72bc  ....W..........k
	defb 00bh,0f1h,0fch,0feh,097h,00bh,0a3h,050h,0b4h,06eh,0dbh,0b5h,0aeh,0d4h,02ah,015h	; 72cc  .......P.n....*.
	defb 0a6h,013h,08ah,045h,09ah,02eh,0b5h,05bh,02bh,015h,082h,055h,000h,000h,0afh,057h	; 72dc  ...E...[+..U...W
	defb 0aah,0d4h,058h,0a1h,004h,002h,061h,0d0h,078h,0bah,045h,01ah,0bdh,04ah,0a4h,04bh	; 72ec  ..X...a.x.E..J.K
	defb 092h,0aah,044h,0aah,055h,0abh,055h,0aah,077h,052h,08ch,0b7h,0d9h,06ch,0b6h,051h	; 72fc  ..D.U.U.wR...l.Q
	defb 0aah,055h,02ah,015h,0c2h,0e1h,070h,0fch,04ah,0b5h,056h,02fh,007h,042h,0e1h,018h	; 730c  .U*...p.J.V/.B..
	defb 0fch,07ah,0bdh,05fh,0a9h,0d6h,06bh,0bbh,056h,02dh,05ah,08fh,0eah,05dh,02fh,056h	; 731c  .z._..k.V-Z..]/V
	defb 08bh,054h,0abh,047h,099h,037h,02ah,09ch,0e8h,051h,0a3h,007h,01eh,0aah,055h,008h	; 732c  .T.G.7*..Q....U.
	defb 004h,052h,0cah,059h,0abh,015h,00ah,045h,016h,080h,05ah,0f7h,04bh,02ch,0d3h,029h	; 733c  .R.Y...E..Z.K,.)
	defb 067h,0a8h,053h,0aah,055h,0eah,075h,0b3h,067h,09ch,08dh,01ah,09dh,0dbh,07dh,03ah	; 734c  g.S.U.u.g.....}:
	defb 0f9h,07ah,0fdh,06eh,0b7h,05bh,0adh,056h,02bh,005h,0a2h,0f5h,0eah,0f5h,0fah,0ffh	; 735c  .z.n.[.V+.......
	defb 07fh,02bh,055h,0c6h,0f0h,07dh,0beh,0dbh,0fdh,07eh,0beh,07ch,0a5h,05bh,0a5h,0f2h	; 736c  .+U..}...~.|.[..
	defb 0a5h,0cbh,0a5h,042h,001h,002h,021h,030h,06ah,085h,046h,0a8h,054h,0c8h,077h,0aah	; 737c  ...B..!0j.F.T.w.
	defb 015h,0a8h,000h,004h,055h,022h,0a1h,080h,018h,02eh,05eh,029h,01bh,0ach,016h,040h	; 738c  ....U"....^)...@
	defb 01dh,0aah,075h,0aah,055h,0aah,058h,087h,07dh,0f8h,0f1h,0e3h,0c7h,0ebh,0d7h,08eh	; 739c  ..u.U.X.}.......
	defb 05fh,0aeh,01ch,0bch,01dh,0aah,0d9h,08ah,051h,08ah,0d1h,0cah,0cah,06fh,09eh,04dh	; 73ac  _.......Q....o.M
	defb 0b2h,0b5h,07ah,081h,02bh,050h,08fh,01fh,01dh,02bh,077h,0abh,0eah,055h,02ah,015h	; 73bc  ..z.+P...+w..U*.
	defb 08ah,056h,0b8h,091h,0f8h,0adh,07bh,0adh,016h,000h,040h,0aah,055h,028h,055h,0a2h	; 73cc  .V....{...@.U(U.
	defb 01ch,0d7h,02ah,000h,042h,0d7h,06bh,02ch,000h,02dh,0d6h,065h,0bdh,04ah,0a4h,06bh	; 73dc  ..*.B.k,.-.e.J.k
	defb 093h,0aah,044h,0aah,055h,0a0h,015h,0aah,057h,0bah,075h,0fah,0d3h,087h,01ah,035h	; 73ec  ..D.U...W.u....5
	defb 04ah,0b0h,065h,08ah,057h,0aeh,05dh,0e8h,0c0h,095h,02eh,075h,0abh,05fh,0aah,056h	; 73fc  J.e.W.]....u._.V
	defb 0fdh,07bh,0efh,0d7h,00eh,0a4h,0d7h,0e7h,0f4h,0d7h,0cfh,097h,0bbh,055h,0e8h,0d5h	; 740c  .{...........U..
	defb 02ah,057h,0aah,05ch,0eah,054h,028h,083h,003h,015h,012h,0a5h,04eh,0b5h,052h,0a8h	; 741c  *W.\.T(.....N.R.
	defb 051h,002h,0c4h,00bh,0d1h,0a3h,048h,082h,015h,088h,0e6h,0ceh,04bh,02ch,0d3h,029h	; 742c  Q.....H.....K,.)
	defb 035h,0a8h,053h,0aah,055h,0aah,01dh,0a0h,047h,09fh,07fh,09eh,067h,03ah,09dh,04fh	; 743c  5.S.U...G...g:.O
	defb 01fh,0afh,07fh,0ffh,0d5h,0aah,040h,014h,0abh,05fh,0ffh,0f7h,0a5h,00fh,07eh,0f7h	; 744c  ......@.._....~.
	defb 0cbh,095h,02ah,01dh,0beh,0ffh,0ffh,07fh,0fah,0d5h,0aah,055h,0c0h,0c0h,020h,0c0h	; 745c  ..*........U.. .
	defb 0c0h,020h,020h,020h,020h,020h,0c0h,0c0h,020h,020h,0c0h,020h,020h,020h,020h,020h	; 746c  .     ..  .     
	defb 0c0h,020h,020h,020h,0c0h,020h,020h,020h,020h,020h,0c0h,0c0h,020h,0c0h,0c0h,020h	; 747c  .   .     .. .. 
	defb 020h,020h,020h,020h,0c0h,0c0h,020h,020h,0c0h,020h,020h,020h,020h,020h,0c0h,020h	; 748c      ..  .     . 
	defb 020h,020h,0c0h,020h,020h,020h,020h,020h,0eeh,055h,08eh,014h,00ah,045h,022h,091h	; 749c    .     .U...E".
	defb 0c8h,045h,030h,01ah,02dh,055h,02ah,096h,055h,0a8h,040h,001h,08ah,0e5h,06ah,0b5h	; 74ac  .E0.-U*.U.@...j.
	defb 052h,001h,0b0h,06fh,01bh,0a4h,016h,040h,015h,0aah,055h,028h,08ah,023h,055h,0aah	; 74bc  R..o...@..U(.#U.
	defb 055h,0abh,0d0h,0bfh,057h,0aah,05dh,0bbh,055h,0a2h,05fh,0ffh,0abh,055h,00ah,015h	; 74cc  U...W.].U._..U..
	defb 08eh,0f1h,0fch,0beh,057h,0abh,015h,0fah,0f3h,00dh,0f1h,0bch,0d4h,0eah,0f5h,06bh	; 74dc  ....W..........k
	defb 00bh,0f1h,0fch,0feh,097h,00bh,0a3h,050h,0ebh,005h,082h,075h,0cch,050h,0abh,017h	; 74ec  .......P...u.P..
	defb 0aah,05dh,0aah,000h,050h,069h,0c4h,082h,011h,030h,028h,011h,08ah,045h,0a0h,054h	; 74fc  .]..Pi...0(..E.T
	defb 0eah,051h,000h,00eh,0abh,054h,0b4h,04bh,090h,0aah,04ch,094h,029h,052h,021h,0aah	; 750c  .Q...T.K..L.)R!.
	defb 055h,02ah,057h,008h,0c5h,0e3h,075h,0bah,077h,052h,08ch,0b7h,0d9h,0ech,0f6h,051h	; 751c  U*W...u.wR.....Q
	defb 0aah,05dh,0aeh,057h,02ah,0c5h,072h,0fch,0cah,0f5h,076h,0bfh,07fh,0aah,0f5h,02ah	; 752c  .].W*.r...v....*
	defb 095h,042h,0b0h,05ch,0a9h,0d6h,06bh,0bbh,0fbh,075h,0abh,017h,02dh,0cfh,07bh,0d6h	; 753c  .B.\..k..u..-.{.
	defb 0ach,058h,0a5h,00ah,054h,02bh,055h,020h,011h,082h,015h,000h,0e8h,055h,08ah,073h	; 754c  .X..T+U .....U.s
	defb 0aah,055h,02ah,000h,041h,02eh,015h,00ah,045h,0e0h,053h,0a5h,052h,013h,0a9h,0aah	; 755c  .U*.A...E.S.R...
	defb 055h,0abh,0f5h,0fah,05dh,0eah,075h,0b1h,06dh,09ch,08dh,01ah,09dh,0dbh,07dh,03ah	; 756c  U...].u.m.....}:
	defb 0f9h,07ah,0fch,06eh,0b6h,05ah,0adh,056h,02bh,005h,0a2h,0f5h,0eah,0f5h,0fah,0ffh	; 757c  .z.n.Z.V+.......
	defb 07fh,0abh,055h,02eh,085h,065h,0bah,0dbh,0d4h,04ah,095h,04ch,097h,08ah,045h,022h	; 758c  ..U..e...J.L..E"
	defb 054h,0abh,055h,0bah,0c7h,0c0h,075h,08eh,055h,0aah,050h,001h,015h,05ah,0b9h,070h	; 759c  T.U...u.U.P..Z.p
	defb 0e8h,04eh,09eh,029h,06bh,0a7h,067h,0c1h,015h,03eh,057h,08ah,05ah,041h,02eh,0aah	; 75ac  .N.)k.g..>W.ZA..
	defb 055h,02ch,041h,0beh,071h,0cah,098h,087h,079h,0f2h,0e5h,0cbh,097h,0abh,057h,0aeh	; 75bc  U,A.q...y.....W.
	defb 05fh,02fh,05dh,0beh,05eh,0aah,05dh,0ach,055h,0ach,055h,03ch,05ch,02dh,05ch,02dh	; 75cc  _/].^.].U.U<\-\-
	defb 06eh,0b5h,07ah,0f9h,03bh,05fh,0bfh,05fh,076h,0a8h,055h,00bh,015h,0dah,073h,0afh	; 75dc  n.z.;_._v.U...s.
	defb 055h,080h,060h,0abh,065h,0eah,045h,08ah,014h,02eh,055h,0aah,047h,08bh,055h,0a8h	; 75ec  U.`.e.E...U.G.U.
	defb 007h,0f5h,02ah,055h,02ah,085h,080h,048h,091h,0aeh,044h,011h,0afh,024h,091h,0aah	; 75fc  ..*U*..H..D..$..
	defb 055h,0aah,074h,0abh,057h,0a0h,015h,0aah,057h,0bah,075h,0fah,0d3h,0bbh,047h,08fh	; 760c  U.t.W...W.u...G.
	defb 00ah,0b0h,065h,08bh,05fh,0beh,07dh,0eah,0d0h,087h,01eh,035h,0abh,05fh,0abh,056h	; 761c  ..e._.}....5._.V
	defb 0fdh,07ah,0edh,0dbh,032h,0a4h,0dfh,0efh,0bbh,014h,05ah,0b5h,06ch,058h,030h,0c5h	; 762c  .z..2.....Z.lX0.
	defb 002h,015h,0aah,055h,0abh,095h,067h,0aah,055h,002h,064h,08fh,05bh,0a5h,05bh,0aah	; 763c  ...U..g.U.d.[.[.
	defb 050h,080h,0c6h,00eh,08bh,00ch,013h,029h,0cdh,0eah,057h,025h,049h,012h,0a4h,0aah	; 764c  P......)..W%I...
	defb 055h,0aah,07dh,0eah,055h,0aah,01dh,0a0h,047h,09fh,07fh,09eh,067h,03ah,09dh,04fh	; 765c  U.}.U...G...g:.O
	defb 09fh,0afh,07fh,0ffh,0d5h,0aah,040h,014h,0abh,05fh,0ffh,0ffh,0f5h,0abh,054h,0a0h	; 766c  ......@.._....T.
	defb 04bh,095h,02eh,01fh,0bfh,0ffh,0ffh,07fh,0c0h,020h,0c0h,020h,0c0h,020h,020h,020h	; 767c  K........ . .   
	defb 020h,020h,0c0h,020h,020h,020h,0c0h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 768c    .   .         
	defb 0c0h,020h,020h,020h,020h,020h,0c0h,020h,0c0h,020h,0c0h,020h,020h,020h,020h,020h	; 769c  .     . . .     
	defb 0c0h,020h,020h,020h,0c0h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0c0h,020h	; 76ac  .   .         . 
	defb 020h,020h,020h,020h,02bh,014h,08ah,001h,020h,052h,02dh,054h,028h,0d4h,028h,090h	; 76bc      +... R-T(.(.
	defb 052h,0a5h,046h,009h,021h,0d0h,06bh,0b5h,054h,02bh,08bh,07dh,03ah,020h,006h,040h	; 76cc  R.F.!.k.T+.}: .@
	defb 015h,0bah,05dh,028h,08ah,023h,055h,09ah,045h,0aah,014h,0aah,055h,0aah,055h,0ebh	; 76dc  ..](.#U.E...U.U.
	defb 075h,0a2h,05fh,0ffh,055h,0aah,05dh,0abh,055h,0a2h,05fh,0ffh,0aah,055h,00ah,001h	; 76ec  u._.U.].U._..U..
	defb 084h,0f8h,0feh,0bfh,057h,0abh,015h,0eah,0f1h,00ch,0f0h,0bch,0d6h,0ebh,0f5h,06bh	; 76fc  ....W..........k
	defb 00bh,0f1h,0fch,0feh,055h,0a2h,0bch,055h,02ah,080h,017h,0aah,015h,08bh,045h,022h	; 770c  ....U..U*.....E"
	defb 010h,008h,081h,090h,049h,080h,028h,024h,0b2h,051h,020h,086h,00bh,056h,0a4h,04bh	; 771c  ....I.($.Q ..V.K
	defb 090h,0aah,04ch,094h,039h,052h,021h,0ach,041h,0aah,044h,0aah,055h,08bh,057h,0aah	; 772c  ..L.9R!.A.D.U.W.
	defb 077h,052h,08ch,0b7h,055h,0abh,055h,0aah,077h,052h,08ch,0b7h,0d9h,06ch,0b6h,051h	; 773c  wR..U.U.wR...l.Q
	defb 0aah,055h,02ah,015h,0c2h,0e1h,070h,0fch,04ah,0b5h,056h,02fh,007h,042h,0e1h,018h	; 774c  .U*...p.J.V/.B..
	defb 0fch,07ah,0bdh,05fh,055h,0a9h,06ah,054h,0a0h,002h,055h,0eah,055h,02bh,01bh,0aeh	; 775c  .z._U.jT..U.U+..
	defb 055h,002h,055h,000h,0a8h,05dh,08eh,059h,02ah,057h,02ah,000h,055h,0aah,055h,02ah	; 776c  U.U..].Y*W*.U.U*
	defb 045h,0e0h,053h,0a5h,052h,013h,0a9h,012h,044h,0a9h,052h,0aah,055h,0aah,055h,0b2h	; 777c  E.S.R...D.R.U.U.
	defb 075h,09bh,087h,016h,057h,0eah,06eh,0aah,06eh,086h,083h,012h,09dh,0dbh,07ch,03ah	; 778c  u...W.n.n.....|:
	defb 0f9h,078h,0fch,06dh,0b4h,058h,0ach,056h,02ah,004h,0a2h,0f4h,0eah,0f4h,0fah,0feh	; 779c  .x.m.X.V*.......
	defb 07eh,02bh,055h,0c6h,084h,00ah,005h,062h,054h,0abh,05dh,0beh,055h,028h,045h,0bah	; 77ac  ~+U....bT.].U(E.
	defb 014h,0a9h,042h,006h,055h,07ah,0a9h,050h,0a8h,04eh,09eh,029h,063h,0a2h,045h,080h	; 77bc  ..B.Uz.P.N.)c.E.
	defb 015h,02eh,053h,08ah,018h,041h,02eh,0a2h,079h,052h,0adh,0aah,055h,0aah,058h,0c7h	; 77cc  ..S..A..yR..U.X.
	defb 0fdh,0e8h,0c1h,083h,015h,02ah,058h,085h,079h,0f4h,0ebh,0d7h,0afh,05bh,0bfh,0cfh	; 77dc  .....*X.y....[..
	defb 03fh,0feh,0fdh,07fh,0bfh,06fh,0beh,06eh,0b6h,05eh,0b6h,05fh,02fh,05fh,02fh,01fh	; 77ec  ?....o.n.^._/_/.
	defb 03dh,017h,00bh,097h,0adh,015h,02ah,0afh,055h,000h,049h,0c2h,011h,088h,024h,072h	; 77fc  =.....*.U.I...$r
	defb 0a8h,045h,082h,055h,02ah,0d5h,04bh,0a0h,003h,0fdh,02ah,055h,02ah,085h,080h,048h	; 780c  .E.U*.K...*U*..H
	defb 091h,0aeh,044h,011h,0afh,024h,091h,04ah,010h,0a9h,052h,0aah,055h,0a0h,015h,0aah	; 781c  ..D..$.J..R.U...
	defb 057h,0bah,075h,0fah,055h,0a0h,015h,0aah,057h,0bah,0f5h,0fah,0f3h,0dbh,0b2h,065h	; 782c  W.u.U...W......e
	defb 0cah,090h,0a5h,08ah,017h,02eh,05dh,0e8h,0c0h,095h,02eh,075h,02bh,05fh,02ah,056h	; 783c  ......]....u+_*V
	defb 07dh,07bh,06fh,057h,0ach,05ah,036h,0cbh,015h,03bh,055h,0aah,065h,0b9h,057h,02ah	; 784c  }{oW.Z6..;U.e.W*
	defb 055h,002h,0e4h,04dh,0dbh,025h,05bh,0a8h,055h,008h,0e6h,00eh,0cbh,00ch,013h,029h	; 785c  U..M.%[.U......)
	defb 045h,0aah,055h,025h,049h,012h,0a4h,04dh,020h,056h,08ah,0aah,055h,0aah,01dh,0a0h	; 786c  E.U%I..M V..U...
	defb 047h,09fh,07fh,09eh,055h,0aah,01dh,0a0h,047h,09fh,07fh,09eh,067h,03ah,09dh,04fh	; 787c  G...U...G...g:.O
	defb 01fh,0afh,07fh,0ffh,0d5h,0aah,040h,014h,0abh,05fh,0ffh,0f7h,0a5h,00fh,07eh,0f7h	; 788c  ......@.._....~.
	defb 0cbh,095h,02ah,01dh	; 789c

; ----------------------------------------------------------------------
; DATOS fichas_y_estado: La moto, los disparos, los enemigos, las recogidas y
;   la carrera
;   0x78a0..0x79aa  (266 bytes)
DATA_fichas_y_estado:
	defb 00ch,0a2h,08bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78a0  ................
	defb 000h,000h,000h,000h,000h,05dh,08bh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78b0  .....]..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,085h,08dh,000h,000h,000h,000h,000h	; 78c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,085h,08dh,000h	; 78d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78e0  ................
	defb 000h,085h,08dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78f0  ................
	defb 000h,000h,000h,000h,000h,03dh,08fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7900  .....=..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,08fh,000h,000h,000h,000h,000h	; 7910  .........=......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,08fh,000h	; 7920  .............=..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7930  ................
	defb 000h,052h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7940  .R..............
	defb 000h,000h,000h,000h,000h,052h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7950  .....R..........
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,052h,090h,000h,000h,000h,000h,000h	; 7960  .........R......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,052h,090h,000h	; 7970  .............R..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h	; 7980  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09dh,079h,000h,000h,000h	; 7990  ............y...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79a0  ..........

; ----------------------------------------------------------------------
; DATOS animaciones: Que figura toca en cada paso; FF, y por cual sigue
;   0x79aa..0x79c8  (30 bytes)
DATA_animaciones:
	defb 00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch,00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch	; 79aa  ................
	defb 00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch,0ffh,022h,026h,02ah,02eh,0ffh	; 79ba  ........."&*..

; ----------------------------------------------------------------------
; DATOS textos_de_la_fase: Y los del final
;   0x79c8..0x7b2e  (358 bytes)
DATA_textos_de_la_fase:
	defb 001h,00dh,020h,046h,041h,053h,045h,03eh,033h,000h,001h,009h,050h,050h,055h,04ch	; 79c8  .. FASE>3...PPUL
	defb 053h,041h,03eh,044h,049h,053h,050h,041h,052h,04fh,000h,001h,008h,058h,049h,04eh	; 79d8  SA>DISPARO...XIN
	defb 054h,045h,04eh,054h,041h,04ch,04fh,03eh,044h,045h,03eh,04eh,055h,045h,056h,04fh	; 79e8  TENTALO>DE>NUEVO
	defb 000h,002h,004h,038h,043h,04fh,04eh,053h,045h,047h,055h,049h,053h,054h,045h,03eh	; 79f8  ...8CONSEGUISTE>
	defb 041h,054h,041h,052h,056h,045h,053h,041h,052h,000h,006h,050h,055h,04eh,03eh,054h	; 7a08  ATARVESAR..PUN>T
	defb 052h,041h,04dh,04fh,03eh,044h,045h,04ch,03eh,042h,04fh,053h,051h,055h,045h,000h	; 7a18  RAMO>DEL>BOSQUE.
	defb 003h,004h,038h,052h,045h,043h,055h,045h,052h,044h,041h,03eh,051h,055h,045h,03eh	; 7a28  ..8RECUERDA>QUE>
	defb 04ch,041h,03eh,043h,04ch,041h,056h,045h,000h,009h,050h,050h,041h,052h,041h,03eh	; 7a38  LA>CLAVE..PPARA>
	defb 04ch,041h,03eh,046h,041h,053h,045h,03eh,034h,03eh,045h,053h,03ah,000h,006h,068h	; 7a48  LA>FASE>4>ES:..h
	defb 042h,04ch,041h,043h,04bh,000h,003h,004h,038h,048h,041h,053h,03eh,043h,04fh,04eh	; 7a58  BLACK...8HAS>CON
	defb 053h,045h,047h,055h,049h,044h,04fh,03eh,043h,052h,055h,05ah,041h,052h,000h,00ah	; 7a68  SEGUIDO>CRUZAR..
	defb 050h,045h,04ch,03eh,042h,04fh,053h,051h,055h,045h,000h,004h,068h,04ch,04ch,045h	; 7a78  PEL>BOSQUE..hLLE
	defb 047h,041h,04eh,044h,04fh,03eh,041h,04ch,03eh,043h,041h,053h,054h,049h,04ch,04ch	; 7a88  GANDO>AL>CASTILL
	defb 04fh,000h,003h,004h,038h,052h,045h,043h,055h,045h,052h,044h,041h,03eh,051h,055h	; 7a98  O...8RECUERDA>QU
	defb 045h,03eh,04ch,041h,03eh,043h,04ch,041h,056h,045h,000h,009h,050h,050h,041h,052h	; 7aa8  E>LA>CLAVE..PPAR
	defb 041h,03eh,04ch,041h,03eh,046h,041h,053h,045h,03eh,035h,03eh,045h,053h,03ah,000h	; 7ab8  A>LA>FASE>5>ES:.
	defb 006h,068h,043h,052h,04fh,057h,04eh,000h,003h,008h,038h,051h,055h,049h,045h,052h	; 7ac8  .hCROWN...8QUIER
	defb 045h,053h,03eh,056h,04fh,04ch,056h,045h,052h,03eh,041h,000h,00ch,050h,04ch,041h	; 7ad8  ES>VOLVER>A..PLA
	defb 03eh,046h,041h,053h,045h,03eh,033h,000h,00fh,068h,053h,03fh,04eh,000h,003h,008h	; 7ae8  >FASE>3..hS?N...
	defb 038h,051h,055h,049h,045h,052h,045h,053h,03eh,050h,041h,053h,041h,052h,03eh,041h	; 7af8  8QUIERES>PASAR>A
	defb 03eh,04ch,041h,000h,00dh,050h,046h,041h,053h,045h,03eh,035h,000h,00fh,068h,053h	; 7b08  >LA..PFASE>5..hS
	defb 03fh,04eh,000h,001h,008h,040h,043h,041h,052h,047h,041h,04eh,044h,04fh,03eh,046h	; 7b18  ?N...@CARGANDO>F
	defb 041h,053h,045h,03eh,035h,000h	; 7b28

; ======================================================================
; CODIGO 0x7b2e..0x7f4c  (1054 bytes)
; ======================================================================


empieza_una_partida:		; El letrero de la fase y las cuatro teclas de las vidas infinitas
	ld a,(0c300h)		;7b2e   ; la fase
	add a,030h		;7b31   ; la fase + 0x30
	ld (079d0h),a		;7b33   ; guarda el numero de fase del letrero
	call 0c65ah		;7b36
	ld hl,079c8h		;7b39   ; Y los del final
	call 0c487h		;7b3c
	ld a,(0c308h)		;7b3f   ; si se sigue la misma partida
	or a			;7b42   ; si se sigue la misma partida: es cero?
	jr z,empieza_una_partida_1		;7b43   ; si: adelante, a 0x7B4D: si las vidas son infinitas
	call espera		;7b45   ; espera
	call espera		;7b48   ; espera
	jr juega_la_fase		;7b4b   ; juega la fase
empieza_una_partida_1:
	ld hl,079d2h		;7b4d
	call 0c487h		;7b50
	xor a			;7b53   ; A a cero, para si las vidas son infinitas
	ld (0c301h),a		;7b54   ; guarda si las vidas son infinitas
espera_a_que_dispares:		; Y mira si se aprietan A, B, H e I
	call 0c309h		;7b57
	ld a,000h		;7b5a
	call 0c397h		;7b5c
	ld a,(0c363h)		;7b5f   ; si se pulsa disparo
	jr nz,espera_a_que_dispares_1		;7b62   ; no: adelante, a 0x7B69: empieza la fase
	ld a,001h		;7b64   ; 1, para si las vidas son infinitas
	ld (0c301h),a		;7b66   ; guarda si las vidas son infinitas
espera_a_que_dispares_1:
	or a			;7b69   ; 1, para si las vidas son infinitas: es cero?
	jr z,espera_a_que_dispares		;7b6a   ; si: Y mira si se aprietan A, B, H e I
juega_la_fase:		; Juega la fase
	call 0c65ah		;7b6c
	call empieza_la_fase		;7b6f   ; empieza la fase
	call 0b72fh		;7b72
	call 0c635h		;7b75
	call 0c65ah		;7b78
	ld a,(0c300h)		;7b7b   ; la fase
	add a,030h		;7b7e   ; la fase + 0x30
	ld (079d0h),a		;7b80   ; guarda el numero de fase del letrero
	ld hl,079c8h		;7b83   ; Y los del final
	call 0c487h		;7b86
	ld a,(07991h)		;7b89   ; si se ha llegado al final
	or a			;7b8c   ; si se ha llegado al final: es cero?
	jr nz,fase_acabada		;7b8d   ; no: letrero, clave y a la siguiente
	call 0c65ah		;7b8f
	ld hl,079e3h		;7b92
	call 0c487h		;7b95
	call espera		;7b98   ; espera
	call espera		;7b9b   ; espera
vuelve_a_la_fase_3_o_no:		; Pregunta si se quiere
	xor a			;7b9e   ; A a cero, para si las vidas son infinitas
	ld (0c301h),a		;7b9f   ; guarda si las vidas son infinitas
	ld (0c308h),a		;7ba2   ; guarda si se sigue la misma partida
	ld a,(0c300h)		;7ba5   ; la fase
	cp 001h		;7ba8   ; la fase: 1?
	jp z,empieza_una_partida		;7baa   ; si: el letrero de la fase y las cuatro teclas de las vidas infinitas
	call 0c65ah		;7bad
	ld hl,07ad0h		;7bb0
	call 0c487h		;7bb3
	call espera		;7bb6   ; espera
	call 0c374h		;7bb9
	jp nz,empieza_una_partida		;7bbc   ; no: el letrero de la fase y las cuatro teclas de las vidas infinitas
	ld a,003h		;7bbf   ; 3, para la fase
	ld (0c300h),a		;7bc1   ; guarda la fase
	jp empieza_una_partida		;7bc4   ; el letrero de la fase y las cuatro teclas de las vidas infinitas
fase_acabada:		; Letrero, clave y a la siguiente
	ld a,001h		;7bc7   ; 1, para si se sigue la misma partida
	ld (0c308h),a		;7bc9   ; guarda si se sigue la misma partida
	ld a,(0c300h)		;7bcc   ; la fase
	cp 004h		;7bcf   ; la fase: 4?
	jr z,pasa_a_la_fase_5		;7bd1   ; si: lee la cinta
	ld a,004h		;7bd3   ; 4, para la fase
	ld (0c300h),a		;7bd5   ; guarda la fase
	ld hl,079f9h		;7bd8
	call 0c487h		;7bdb
	call espera		;7bde   ; espera
	call espera		;7be1   ; espera
	call espera		;7be4   ; espera
	call espera		;7be7   ; espera
	call 0c65ah		;7bea
	ld hl,07a28h		;7bed
	call 0c487h		;7bf0
	call espera		;7bf3   ; espera
	call 0c389h		;7bf6
	jp empieza_una_partida		;7bf9   ; el letrero de la fase y las cuatro teclas de las vidas infinitas
pasa_a_la_fase_5:		; Lee la cinta
	ld hl,07a5eh		;7bfc
	call 0c487h		;7bff
	call espera		;7c02   ; espera
	call espera		;7c05   ; espera
	call espera		;7c08   ; espera
	call espera		;7c0b   ; espera
	call 0c65ah		;7c0e
	ld hl,07a9ah		;7c11
	call 0c487h		;7c14
	call espera		;7c17   ; espera
	call 0c389h		;7c1a
	call 0c65ah		;7c1d
	ld hl,07af6h		;7c20
	call 0c487h		;7c23
	call 0c374h		;7c26
	jp nz,vuelve_a_la_fase_3_o_no		;7c29   ; no: pregunta si se quiere
	ld a,(0c304h)		;7c2c   ; los disparos que quedan
	srl a		;7c2f   ; entre 8: los disparos que quedan
	srl a		;7c31   ; entre 8: los disparos que quedan
	srl a		;7c33   ; entre 8: los disparos que quedan
	ld (0c304h),a		;7c35   ; guarda los disparos que quedan
	call 0c65ah		;7c38
	ld hl,07b1bh		;7c3b
	call 0c487h		;7c3e
	ld ix,01ce4h		;7c41
	ld de,08000h		;7c45
	push ix		;7c48   ; guarda IX: se saca mas adelante, en otra parte
	ld a,083h		;7c4a
	jp 0c6d2h		;7c4c
espera:		; Espera
	xor a			;7c4f   ; A a cero, y sin acarreo
	ld b,a			;7c50
espera_1:
	push hl			;7c51   ; guarda HL: hace falta para otra cosa
	push hl			;7c52   ; guarda HL: hace falta para otra cosa
	push hl			;7c53   ; guarda HL: hace falta para otra cosa
	push hl			;7c54   ; guarda HL: hace falta para otra cosa
	push hl			;7c55   ; HL pasa a HL
	pop hl			;7c56   ; y ya esta en HL
	pop hl			;7c57   ; HL otra vez, como en 0x7C54
	pop hl			;7c58   ; HL otra vez, como en 0x7C53
	pop hl			;7c59   ; HL otra vez, como en 0x7C52
	pop hl			;7c5a   ; HL otra vez, como en 0x7C51
	djnz espera_1		;7c5b   ; repite desde 0x7C51, B vueltas
	dec a			;7c5d
	jr nz,espera_1		;7c5e   ; no: atras, a 0x7C51
	ret			;7c60   ; fin de espera
empieza_la_fase:		; Empieza la fase
	call 0b72fh		;7c61
	call prepara_la_fase		;7c64   ; vidas, energia, disparos y el recorrido de la que toca
	ld hl,08092h		;7c67   ; la rutina: solo cuenta cuadros
	call 0c628h		;7c6a
	ei			;7c6d   ; vuelven las interrupciones
vuelta_del_juego:		; Pausa, teclas, bosque, fichas y pantalla
	ld a,(0c364h)		;7c6e   ; si se pulsa pausa
	or a			;7c71   ; si se pulsa pausa: es cero?
	jr z,una_imagen		;7c72   ; si: una imagen
	call 0c635h		;7c74
	di			;7c77   ; sin interrupciones mientras: si se pulsa arriba
	call 0b72fh		;7c78
	ld hl,0c35fh		;7c7b   ; si se pulsa arriba
	xor a			;7c7e   ; A a cero, y sin acarreo
	ld (hl),a			;7c7f   ; lo guarda en si se pulsa arriba
	ld d,h			;7c80   ; si se pulsa arriba, byte alto, a D
	ld e,l			;7c81   ; si se pulsa arriba, byte bajo, a E
	inc de			;7c82   ; DE al byte siguiente, para la proxima
	ld bc,00005h		;7c83   ; 5 bytes
	ldir		;7c86   ; copia si se pulsa arriba
pausa:		; Pausa
	ld hl,(0c372h)		;7c88   ; la tecla de pausa
	ld a,l			;7c8b   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7c8c   ; que fila del teclado
	and 0f0h		;7c8e   ; A: solo los bits de 0xF0
	add a,l			;7c90   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7c91   ; que fila del teclado
	in a,(0a9h)		;7c93   ; la fila del teclado
	and h			;7c95   ; A, solo lo comun con la tecla de pausa, byte alto
	jr z,pausa		;7c96   ; si: pausa
pausa_1:
	ld a,l			;7c98   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7c99   ; que fila del teclado
	and 0f0h		;7c9b   ; A: solo los bits de 0xF0
	add a,l			;7c9d   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7c9e   ; que fila del teclado
	in a,(0a9h)		;7ca0   ; la fila del teclado
	and h			;7ca2   ; A, solo lo comun con la tecla de pausa, byte alto
	jr nz,pausa_1		;7ca3   ; no: atras, a 0x7C98: que fila del teclado
pausa_2:
	ld a,l			;7ca5   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7ca6   ; que fila del teclado
	and 0f0h		;7ca8   ; A: solo los bits de 0xF0
	add a,l			;7caa   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7cab   ; que fila del teclado
	in a,(0a9h)		;7cad   ; la fila del teclado
	and h			;7caf   ; A, solo lo comun con la tecla de pausa, byte alto
	jr z,pausa_2		;7cb0   ; si: atras, a 0x7CA5: que fila del teclado
	ld hl,08092h		;7cb2   ; la rutina: solo cuenta cuadros
	call 0c628h		;7cb5
	ei			;7cb8   ; vuelven las interrupciones
una_imagen:		; Una imagen
	call monta_el_mapa_de_choques		;7cb9   ; doce filas de once por cinco
	call pone_los_disparos_enemigos		;7cbc   ; pone los disparos enemigos
	call vacia_las_listas		;7cbf   ; vacia las listas
	call avanza_una_fila		;7cc2   ; Y mete la siguiente al fondo
	ld a,(0c301h)		;7cc5   ; si las vidas son infinitas
	or a			;7cc8   ; si las vidas son infinitas: es cero?
	jr nz,una_imagen_1		;7cc9   ; no: adelante, a 0x7CD0: si se ha llegado al final
	ld a,(0c306h)		;7ccb   ; las vidas
	or a			;7cce   ; las vidas: es cero?
	ret z			;7ccf   ; sale de una_imagen si es cero: las vidas
una_imagen_1:
	ld a,(07991h)		;7cd0   ; si se ha llegado al final
	or a			;7cd3   ; si se ha llegado al final: es cero?
	jr z,una_imagen_2		;7cd4   ; si: adelante, a 0x7CDA: los cuadros que hay que esperar
	call apaga_la_pantalla		;7cd6   ; apaga la pantalla
	ret			;7cd9   ; fin de una_imagen
una_imagen_2:
	ei			;7cda   ; vuelven las interrupciones
	ld a,(080a8h)		;7cdb   ; los cuadros que hay que esperar
	or a			;7cde   ; los cuadros que hay que esperar: es cero?
	jr nz,una_imagen_2		;7cdf   ; no: atras, a 0x7CDA: los cuadros que hay que esperar
	ld a,000h		;7ce1   ; 0, para los cuadros que hay que esperar
	ld (080a8h),a		;7ce3   ; guarda los cuadros que hay que esperar
	ld a,(080a9h)		;7ce6   ; la cuenta de cuadros
	inc a			;7ce9   ; la cuenta de cuadros + 1
	ld (080a9h),a		;7cea   ; guarda la cuenta de cuadros
	ld a,(079a7h)		;7ced   ; la espera entre disparos
	sub 001h		;7cf0   ; la espera entre disparos - 1
	adc a,000h		;7cf2   ; la espera entre disparos + 0, con el acarreo
	ld (079a7h),a		;7cf4   ; guarda la espera entre disparos
	ld hl,00000h		;7cf7
	ld (079a8h),hl		;7cfa   ; guarda lo que avanza el disparo
	call toca_los_sonidos		;7cfd   ; toca los sonidos
	call sube_la_pantalla		;7d00   ; del bufer a la VRAM
	call pinta_por_donde_vas		;7d03   ; el punto que parpadea en la linea del panel
	call mueve_la_barra_de_energia		;7d06   ; mueve la barra de energia
	call cuenta_las_vidas		;7d09   ; de una en una
	call mueve_la_barra_de_los_disparos		;7d0c   ; mueve la barra de los disparos
	jp vuelta_del_juego		;7d0f   ; pausa, teclas, bosque, fichas y pantalla
prepara_la_fase:		; Vidas, energia, disparos y el recorrido de la que toca
	ld a,(0c308h)		;7d12   ; si se sigue la misma partida
	or a			;7d15   ; si se sigue la misma partida: es cero?
	jr nz,prepara_la_fase_1		;7d16   ; no: adelante, a 0x7D27: si se ha llegado al final
	ld a,003h		;7d18   ; 3, para las vidas
	ld (0c306h),a		;7d1a   ; guarda las vidas
	ld a,040h		;7d1d   ; 0x40, para los disparos que quedan
	ld (0c304h),a		;7d1f   ; guarda los disparos que quedan
	ld a,03fh		;7d22   ; 0x3F, para la energia
	ld (0c302h),a		;7d24   ; guarda la energia
prepara_la_fase_1:
	xor a			;7d27   ; A a cero, para si se ha llegado al final
	ld (07991h),a		;7d28   ; guarda si se ha llegado al final
	ld a,(0c300h)		;7d2b   ; la fase
	cp 004h		;7d2e   ; la fase: 4?
	jr z,prepara_la_fase_2		;7d30   ; si: prepara la fase 2
	ld hl,06d70h		;7d32   ; que enemigo o que recogida sale, y cada cuanto
	ld (06d6eh),hl		;7d35   ; guarda por donde va el guion
	ld hl,06dc3h		;7d38   ; que filas de arboles tocan, en las dos fases
	ld (06dc1h),hl		;7d3b   ; guarda por donde va el recorrido
	jr prepara_el_recorrido		;7d3e   ; las doce primeras filas de arboles
prepara_la_fase_2:		; Prepara la fase 2
	ld hl,06d93h		;7d40
	ld (06d6eh),hl		;7d43   ; guarda por donde va el guion
	ld hl,06e5ah		;7d46
	ld (06dc1h),hl		;7d49   ; guarda por donde va el recorrido
prepara_el_recorrido:		; Las doce primeras filas de arboles
	ld hl,00000h		;7d4c
	ld (078a5h),hl		;7d4f   ; guarda lo que se ha avanzado
	ld (06d6ch),hl		;7d52   ; guarda a que distancia toca lo siguiente
	ld de,06ef3h		;7d55
	ld (06eefh),de		;7d58   ; guarda las filas que se ven
	xor a			;7d5c   ; A a cero, para cuantas filas se han pasado
	ld (06ef1h),a		;7d5d   ; guarda cuantas filas se han pasado
	ld hl,(06dc1h)		;7d60   ; por donde va el recorrido
	ld a,(hl)			;7d63   ; lee por donde va el recorrido
	inc hl			;7d64   ; HL al byte siguiente de por donde va el recorrido
	push hl			;7d65   ; guarda HL: el bucle lo gasta
	ld c,a			;7d66   ; por donde va el recorrido, a C
	add a,c			;7d67   ; por donde va el recorrido + por donde va el recorrido
	add a,c			;7d68   ; por donde va el recorrido + por donde + por donde va el recorrido
	ld c,a			;7d69   ; por donde va el recorrido + + por donde va el, a C
	ld b,000h		;7d6a   ; B a cero: solo cuenta C
	ld hl,06f83h		;7d6c   ; cuantos bytes, donde estan, y que arboles y en que sitio
	add hl,bc			;7d6f   ; cuantos bytes + BC
	ld c,(hl)			;7d70   ; C, de cuantos bytes
	inc hl			;7d71   ; HL al byte siguiente de cuantos bytes
	ld a,(hl)			;7d72   ; lee cuantos bytes, donde estan, y que arboles y en que sitio
	inc hl			;7d73   ; HL al byte siguiente de cuantos bytes
	ld h,(hl)			;7d74   ; H, de cuantos bytes
	ld l,a			;7d75   ; cuantos bytes, a L
	ldir		;7d76   ; copia BC bytes de HL a DE
	pop hl			;7d78   ; HL otra vez: por donde va el recorrido
	ld a,(hl)			;7d79   ; lee el byte que toca
	inc hl			;7d7a   ; HL al byte siguiente, para la proxima
	ld (06dc1h),hl		;7d7b   ; guarda por donde va el recorrido
	ld c,a			;7d7e
	add a,c			;7d7f
	add a,c			;7d80
	ld c,a			;7d81
	ld hl,06f83h		;7d82   ; cuantos bytes, donde estan, y que arboles y en que sitio
	add hl,bc			;7d85   ; cuantos bytes + BC
	ld a,(hl)			;7d86   ; lee cuantos bytes, donde estan, y que arboles y en que sitio
	ld (06ef2h),a		;7d87   ; guarda cuanto mide la fila nueva
	ld c,a			;7d8a   ; cuantos bytes, a C
	inc hl			;7d8b   ; HL al byte siguiente de cuantos bytes
	ld a,(hl)			;7d8c   ; lee cuantos bytes, donde estan, y que arboles y en que sitio
	inc hl			;7d8d   ; HL al byte siguiente de cuantos bytes
	ld h,(hl)			;7d8e   ; H, de cuantos bytes
	ld l,a			;7d8f   ; cuantos bytes, a L
	ldir		;7d90   ; copia BC bytes de HL a DE
	ld hl,07996h		;7d92   ; que enemigos tocan
	ld de,07997h		;7d95
	ld (hl),000h		;7d98   ; 0, en que enemigos tocan
	ld bc,00003h		;7d9a   ; 3 bytes
	ldir		;7d9d   ; copia que enemigos tocan
	ld hl,078a1h		;7d9f   ; la ficha de la moto
	call moto_nueva		;7da2   ; moto nueva
	ret			;7da5   ; fin de prepara_el_recorrido
avanza_una_fila:		; Y mete la siguiente al fondo
	call pinta_el_suelo_y_el_cielo		;7da6   ; tres dibujos que se turnan
	call pinta_el_bosque		;7da9   ; de lo mas lejano a lo mas cercano, con las fichas entre medias
	ld hl,(06eefh)		;7dac   ; las filas que se ven
avanza_una_fila_1:
	ld a,(hl)			;7daf   ; lee las filas que se ven
	inc hl			;7db0   ; HL al byte siguiente de las filas que se ven
	cp 0ffh		;7db1   ; es 0xFF?
	jr nz,avanza_una_fila_1		;7db3   ; no: atras, a 0x7DAF: las filas que se ven
	ld (06eefh),hl		;7db5   ; guarda las filas que se ven
	ld hl,(078a5h)		;7db8   ; lo que se ha avanzado
	inc hl			;7dbb   ; HL al byte siguiente de lo que se ha avanzado
	ld (078a5h),hl		;7dbc   ; guarda lo que se ha avanzado
	call lee_el_guion		;7dbf   ; lo que toca a esta distancia
	ld a,(06ef1h)		;7dc2   ; cuantas filas se han pasado
	inc a			;7dc5   ; cuantas filas se han pasado + 1
	cp 00ch		;7dc6   ; cuantas filas se han pasado: 0x0C?
	jr nz,avanza_una_fila_2		;7dc8   ; no: adelante, a 0x7DF9: cuantas filas se han pasado
	ld hl,(06eefh)		;7dca   ; las filas que se ven
	ld de,06ef3h		;7dcd
	ld (06eefh),de		;7dd0   ; guarda las filas que se ven
	ld a,(06ef2h)		;7dd4   ; cuanto mide la fila nueva
	ld c,a			;7dd7   ; cuanto mide la fila nueva, a C
	ld b,000h		;7dd8   ; 0 vueltas
	ldir		;7dda   ; copia las filas que se ven
	ld hl,(06dc1h)		;7ddc   ; por donde va el recorrido
	ld a,(hl)			;7ddf   ; lee por donde va el recorrido
	inc hl			;7de0   ; HL al byte siguiente de por donde va el recorrido
	ld (06dc1h),hl		;7de1   ; guarda por donde va el recorrido
	ld c,a			;7de4   ; por donde va el recorrido, a C
	add a,c			;7de5   ; por donde va el recorrido + por donde va el recorrido
	add a,c			;7de6   ; por donde va el recorrido + por donde + por donde va el recorrido
	ld c,a			;7de7   ; por donde va el recorrido + + por donde va el, a C
	ld hl,06f83h		;7de8   ; cuantos bytes, donde estan, y que arboles y en que sitio
	add hl,bc			;7deb   ; cuantos bytes + BC
	ld a,(hl)			;7dec   ; lee cuantos bytes, donde estan, y que arboles y en que sitio
	inc hl			;7ded   ; HL al byte siguiente de cuantos bytes
	ld c,a			;7dee   ; cuantos bytes, a C
	ld (06ef2h),a		;7def   ; guarda cuanto mide la fila nueva
	ld a,(hl)			;7df2   ; lee cuantos bytes, donde estan, y que arboles y en que sitio
	inc hl			;7df3   ; HL al byte siguiente de cuantos bytes
	ld h,(hl)			;7df4   ; H, de cuantos bytes
	ld l,a			;7df5   ; cuantos bytes, a L
	ldir		;7df6   ; copia BC bytes de HL a DE
	xor a			;7df8   ; A a cero, para cuantas filas se han pasado
avanza_una_fila_2:
	ld (06ef1h),a		;7df9   ; guarda cuantas filas se han pasado
	ret			;7dfc   ; fin de avanza_una_fila
pinta_el_suelo_y_el_cielo:		; Tres dibujos que se turnan
	ld hl,0724ch		;7dfd   ; tres dibujos que se turnan
	ld a,(07f4ch)		;7e00   ; que suelo toca
	inc a			;7e03   ; que suelo toca + 1
	cp 003h		;7e04   ; que suelo toca: 3?
	jr c,pinta_el_suelo_y_el_cielo_1		;7e06   ; si: adelante, a 0x7E09: que suelo toca
	xor a			;7e08   ; A a cero, para que suelo toca
pinta_el_suelo_y_el_cielo_1:
	ld (07f4ch),a		;7e09   ; guarda que suelo toca
	or a			;7e0c   ; A es cero?
	jr z,pinta_el_suelo_y_el_cielo_3		;7e0d   ; si: adelante, a 0x7E16
	ld b,a			;7e0f
	ld de,0021ch		;7e10   ; 540: para sumarlo
pinta_el_suelo_y_el_cielo_2:
	add hl,de			;7e13   ; tres dibujos que se turnan + 540: para sumarlo
	djnz pinta_el_suelo_y_el_cielo_2		;7e14   ; repite desde 0x7E13, B vueltas
pinta_el_suelo_y_el_cielo_3:
	push hl			;7e16   ; guarda HL: hace falta para otra cosa
	ld de,0003ch		;7e17   ; 60: para sumarlo
	add hl,de			;7e1a   ; tres dibujos que se turnan + 60: para sumarlo
	ld de,008e6h		;7e1b
	exx			;7e1e   ; cambia al otro juego de registros: el bufer de puntos
	pop hl			;7e1f   ; HL otra vez: el bufer de puntos
	ld de,014c8h		;7e20   ; el bufer de puntos
	exx			;7e23   ; vuelve a los de antes
	ld c,006h		;7e24
	ld b,004h		;7e26
pinta_el_suelo_y_el_cielo_4:
	push bc			;7e28   ; guarda BC: hace falta para otra cosa
pinta_el_suelo_y_el_cielo_5:
	push bc			;7e29   ; guarda BC: hace falta para otra cosa
	push hl			;7e2a   ; guarda HL: hace falta para otra cosa
	exx			;7e2b   ; cambia al otro juego de registros
	push hl			;7e2c   ; guarda HL: hace falta para otra cosa
	exx			;7e2d   ; vuelve a los de antes
	ld a,c			;7e2e
pinta_el_suelo_y_el_cielo_6:
	ex af,af'			;7e2f   ; guarda A en el otro juego
	ldi		;7e30   ; copia un byte al bufer de puntos
	ldi		;7e32   ; copia un byte al bufer de puntos
	ldi		;7e34   ; copia un byte al bufer de puntos
	ldi		;7e36   ; copia un byte al bufer de puntos
	ldi		;7e38   ; copia un byte al bufer de puntos
	ldi		;7e3a   ; copia un byte al bufer de puntos
	ldi		;7e3c   ; copia un byte al bufer de puntos
	ldi		;7e3e   ; copia un byte al bufer de puntos
	ldi		;7e40   ; copia un byte al bufer de puntos
	ldi		;7e42   ; copia un byte al bufer de puntos
	ldi		;7e44   ; copia un byte al bufer de puntos
	ldi		;7e46   ; copia un byte al bufer de puntos
	ldi		;7e48   ; copia un byte al bufer de puntos
	ldi		;7e4a   ; copia un byte al bufer de puntos
	ldi		;7e4c   ; copia un byte al bufer de puntos
	ldi		;7e4e   ; copia un byte al bufer de puntos
	ldi		;7e50   ; copia un byte al bufer de puntos
	ldi		;7e52   ; copia un byte al bufer de puntos
	ldi		;7e54   ; copia un byte al bufer de puntos
	ldi		;7e56   ; copia un byte al bufer de puntos
	ldi		;7e58   ; copia un byte al bufer de puntos
	ldi		;7e5a   ; copia un byte al bufer de puntos
	ldi		;7e5c   ; copia un byte al bufer de puntos
	ldi		;7e5e   ; copia un byte al bufer de puntos
	ldi		;7e60   ; copia un byte al bufer de puntos
	ldi		;7e62   ; copia un byte al bufer de puntos
	ldi		;7e64   ; copia un byte al bufer de puntos
	ldi		;7e66   ; copia un byte al bufer de puntos
	ldi		;7e68   ; copia un byte al bufer de puntos
	ldi		;7e6a   ; copia un byte al bufer de puntos
	ldi		;7e6c   ; copia un byte al bufer de puntos
	ldi		;7e6e   ; copia un byte al bufer de puntos
	ldi		;7e70   ; copia un byte al bufer de puntos
	ldi		;7e72   ; copia un byte al bufer de puntos
	ldi		;7e74   ; copia un byte al bufer de puntos
	ldi		;7e76   ; copia un byte al bufer de puntos
	ldi		;7e78   ; copia un byte al bufer de puntos
	ldi		;7e7a   ; copia un byte al bufer de puntos
	ldi		;7e7c   ; copia un byte al bufer de puntos
	ldi		;7e7e   ; copia un byte al bufer de puntos
	ld a,0ffh		;7e80
	ld (de),a			;7e82   ; lo guarda donde apunta DE
	inc de			;7e83   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e84   ; lo guarda donde apunta DE
	inc de			;7e85   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e86   ; lo guarda donde apunta DE
	inc de			;7e87   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e88   ; lo guarda donde apunta DE
	inc de			;7e89   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e8a   ; lo guarda donde apunta DE
	inc de			;7e8b   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e8c   ; lo guarda donde apunta DE
	inc de			;7e8d   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e8e   ; lo guarda donde apunta DE
	inc de			;7e8f   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e90   ; lo guarda donde apunta DE
	inc de			;7e91   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e92   ; lo guarda donde apunta DE
	inc de			;7e93   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e94   ; lo guarda donde apunta DE
	inc de			;7e95   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e96   ; lo guarda donde apunta DE
	inc de			;7e97   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e98   ; lo guarda donde apunta DE
	inc de			;7e99   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e9a   ; lo guarda donde apunta DE
	inc de			;7e9b   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e9c   ; lo guarda donde apunta DE
	inc de			;7e9d   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7e9e   ; lo guarda donde apunta DE
	inc de			;7e9f   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ea0   ; lo guarda donde apunta DE
	inc de			;7ea1   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ea2   ; lo guarda donde apunta DE
	inc de			;7ea3   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ea4   ; lo guarda donde apunta DE
	inc de			;7ea5   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ea6   ; lo guarda donde apunta DE
	inc de			;7ea7   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ea8   ; lo guarda donde apunta DE
	inc de			;7ea9   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eaa   ; lo guarda donde apunta DE
	inc de			;7eab   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eac   ; lo guarda donde apunta DE
	inc de			;7ead   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eae   ; lo guarda donde apunta DE
	inc de			;7eaf   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eb0   ; lo guarda donde apunta DE
	inc de			;7eb1   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eb2   ; lo guarda donde apunta DE
	inc de			;7eb3   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eb4   ; lo guarda donde apunta DE
	inc de			;7eb5   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eb6   ; lo guarda donde apunta DE
	inc de			;7eb7   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eb8   ; lo guarda donde apunta DE
	inc de			;7eb9   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7eba   ; lo guarda donde apunta DE
	inc de			;7ebb   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ebc   ; lo guarda donde apunta DE
	inc de			;7ebd   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ebe   ; lo guarda donde apunta DE
	inc de			;7ebf   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7ec0   ; lo guarda donde apunta DE
	inc de			;7ec1   ; DE al byte siguiente, para la proxima
	ldi		;7ec2   ; copia un byte al bufer de puntos
	ldi		;7ec4   ; copia un byte al bufer de puntos
	ldi		;7ec6   ; copia un byte al bufer de puntos
	ldi		;7ec8   ; copia un byte al bufer de puntos
	ldi		;7eca   ; copia un byte al bufer de puntos
	ldi		;7ecc   ; copia un byte al bufer de puntos
	ldi		;7ece   ; copia un byte al bufer de puntos
	ldi		;7ed0   ; copia un byte al bufer de puntos
	ldi		;7ed2   ; copia un byte al bufer de puntos
	ldi		;7ed4   ; copia un byte al bufer de puntos
	ldi		;7ed6   ; copia un byte al bufer de puntos
	ldi		;7ed8   ; copia un byte al bufer de puntos
	ldi		;7eda   ; copia un byte al bufer de puntos
	ldi		;7edc   ; copia un byte al bufer de puntos
	ldi		;7ede   ; copia un byte al bufer de puntos
	ldi		;7ee0   ; copia un byte al bufer de puntos
	ldi		;7ee2   ; copia un byte al bufer de puntos
	ldi		;7ee4   ; copia un byte al bufer de puntos
	ldi		;7ee6   ; copia un byte al bufer de puntos
	ldi		;7ee8   ; copia un byte al bufer de puntos
	ldi		;7eea   ; copia un byte al bufer de puntos
	ldi		;7eec   ; copia un byte al bufer de puntos
	ldi		;7eee   ; copia un byte al bufer de puntos
	ldi		;7ef0   ; copia un byte al bufer de puntos
	ldi		;7ef2   ; copia un byte al bufer de puntos
	ldi		;7ef4   ; copia un byte al bufer de puntos
	ldi		;7ef6   ; copia un byte al bufer de puntos
	ldi		;7ef8   ; copia un byte al bufer de puntos
	ldi		;7efa   ; copia un byte al bufer de puntos
	ldi		;7efc   ; copia un byte al bufer de puntos
	ldi		;7efe   ; copia un byte al bufer de puntos
	ldi		;7f00   ; copia un byte al bufer de puntos
	ldi		;7f02   ; copia un byte al bufer de puntos
	ldi		;7f04   ; copia un byte al bufer de puntos
	ldi		;7f06   ; copia un byte al bufer de puntos
	ldi		;7f08   ; copia un byte al bufer de puntos
	ldi		;7f0a   ; copia un byte al bufer de puntos
	ldi		;7f0c   ; copia un byte al bufer de puntos
	ldi		;7f0e   ; copia un byte al bufer de puntos
	ldi		;7f10   ; copia un byte al bufer de puntos
	exx			;7f12   ; cambia al otro juego de registros
	ldi		;7f13   ; copia un byte al bufer de puntos
	ldi		;7f15   ; copia un byte al bufer de puntos
	ldi		;7f17   ; copia un byte al bufer de puntos
	ldi		;7f19   ; copia un byte al bufer de puntos
	ldi		;7f1b   ; copia un byte al bufer de puntos
	ld a,0a0h		;7f1d
	ld (de),a			;7f1f   ; lo guarda donde apunta DE
	inc de			;7f20   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7f21   ; lo guarda donde apunta DE
	inc de			;7f22   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7f23   ; lo guarda donde apunta DE
	inc de			;7f24   ; DE al byte siguiente, que es el que toca
	ld (de),a			;7f25   ; lo guarda donde apunta DE
	inc de			;7f26   ; DE al byte siguiente, para la proxima
	ldi		;7f27   ; copia un byte al bufer de puntos
	ldi		;7f29   ; copia un byte al bufer de puntos
	ldi		;7f2b   ; copia un byte al bufer de puntos
	ldi		;7f2d   ; copia un byte al bufer de puntos
	ldi		;7f2f   ; copia un byte al bufer de puntos
	exx			;7f31   ; vuelve a los de antes
	ex af,af'			;7f32   ; recupera el A guardado
	dec a			;7f33
	jp nz,pinta_el_suelo_y_el_cielo_6		;7f34   ; no: atras, a 0x7E2F
	exx			;7f37   ; cambia al otro juego de registros
	pop hl			;7f38   ; HL otra vez, como en 0x7E2C
	exx			;7f39   ; vuelve a los de antes
	pop hl			;7f3a   ; HL otra vez, como en 0x7E2A
	pop bc			;7f3b   ; BC otra vez, como en 0x7E29
	dec b			;7f3c
	jp nz,pinta_el_suelo_y_el_cielo_5		;7f3d   ; no: atras, a 0x7E29
	pop bc			;7f40   ; BC otra vez, como en 0x7E28
	ld a,c			;7f41
	cp 006h		;7f42   ; 6?
	ld b,001h		;7f44
	ld c,002h		;7f46
	jp z,pinta_el_suelo_y_el_cielo_4		;7f48   ; si: atras, a 0x7E28
	ret			;7f4b   ; fin de pinta_el_suelo_y_el_cielo

; ----------------------------------------------------------------------
; DATOS relleno_7F4C: Relleno entre rutinas
;   0x7f4c..0x7f4d  (1 bytes)
DATA_relleno_7F4C:
	defb 000h	; 7f4c

; ======================================================================
; CODIGO 0x7f4d..0x803c  (239 bytes)
; ======================================================================


pinta_el_bosque:		; De lo mas lejano a lo mas cercano, con las fichas entre medias
	ld hl,(06eefh)		;7f4d   ; las filas que se ven
	exx			;7f50   ; cambia al otro juego de registros: por donde va el estrechamiento
	ld bc,00000h		;7f51
	ld hl,0804eh		;7f54
	ld (0804ch),hl		;7f57   ; guarda por donde va el estrechamiento
	ld hl,08040h		;7f5a
	ld a,(hl)			;7f5d   ; lee el byte que toca
	inc hl			;7f5e   ; HL al byte siguiente, para la proxima
	ld (0803eh),hl		;7f5f   ; guarda por donde va la altura de cada fila
	ld hl,00300h		;7f62   ; lo que hay en cada fila
	ld (0803ch),hl		;7f65   ; guarda donde empieza la fila en la lista
	exx			;7f68   ; vuelve a los de antes
	ld d,a			;7f69
	ld a,0ffh		;7f6a
	push af			;7f6c   ; guarda A y banderas: se saca mas adelante, en otra parte
	push af			;7f6d   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld b,00ch		;7f6e
pinta_el_bosque_1:
	ld a,(hl)			;7f70   ; lee el byte que toca
	and 0f8h		;7f71   ; lo que hay en cada fila: solo los bits de 0xF8
	cp 0f8h		;7f73   ; lo que hay en cada fila: 0xF8?
	jr z,pinta_el_bosque_2		;7f75   ; si: adelante, a 0x7F92: por donde va el estrechamiento
	rlc a		;7f77   ; lo que hay en cada fila: gira a la izquierda
	push af			;7f79   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,(hl)			;7f7a   ; lee el byte que toca
	and 078h		;7f7b   ; lo que hay en cada fila: solo los bits de 0x78
	srl a		;7f7d   ; lo que hay en cada fila: entre 2
	exx			;7f7f   ; cambia al otro juego de registros
	add a,b			;7f80   ; lo que hay en cada fila + B
	add a,04ah		;7f81   ; A + 0x4A
	ld d,a			;7f83
	ld e,c			;7f84
	push de			;7f85   ; guarda DE, que saldra en BC
	exx			;7f86   ; vuelve a los de antes
	ld a,(hl)			;7f87   ; lee el byte que toca
	inc hl			;7f88   ; HL al byte siguiente, para la proxima
	and 007h		;7f89   ; lo que hay en cada fila: solo los bits de 7
	ld e,a			;7f8b   ; lo que hay en cada fila, a E
	add a,e			;7f8c   ; lo que hay en cada fila + lo que hay en cada fila
	add a,e			;7f8d   ; lo que hay en cada fila + lo que hay en + lo que hay en cada fila
	ld e,a			;7f8e   ; lo que hay en cada fila + lo + lo que hay en cada, a E
	push de			;7f8f   ; guarda DE, que saldra en BC
	jr pinta_el_bosque_1		;7f90   ; atras, a 0x7F70
pinta_el_bosque_2:
	inc hl			;7f92   ; HL al byte siguiente, que es el que toca
	push hl			;7f93   ; guarda HL: hace falta para otra cosa (por donde va el estrechamiento)
	ld hl,(0804ch)		;7f94   ; por donde va el estrechamiento
	ld e,(hl)			;7f97   ; E, de por donde va el estrechamiento
	inc hl			;7f98   ; HL al byte siguiente de por donde va el estrechamiento
	ld (0804ch),hl		;7f99   ; guarda por donde va el estrechamiento
	pop hl			;7f9c   ; HL otra vez, como en 0x7F93
	exx			;7f9d   ; cambia al otro juego de registros
pinta_el_bosque_3:
	ld a,(hl)			;7f9e   ; lee el byte que toca
	inc hl			;7f9f   ; HL al byte siguiente, para la proxima
	cp 0ffh		;7fa0   ; es 0xFF?
	jr z,pinta_el_bosque_7		;7fa2   ; si: adelante, a 0x7FF9
	push af			;7fa4   ; guarda A y banderas, que saldra en BC
	ld a,(hl)			;7fa5   ; lee el byte que toca
	inc hl			;7fa6   ; HL al byte siguiente, para la proxima
	add a,b			;7fa7
	ld d,a			;7fa8
	ld e,c			;7fa9
	push de			;7faa   ; guarda DE, que saldra en BC
	ld e,(hl)			;7fab
	inc hl			;7fac   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7fad   ; lee el byte que toca
	ld d,a			;7fae
	ld a,b			;7faf
	or a			;7fb0   ; A es cero?
	jr z,pinta_el_bosque_6		;7fb1   ; si: adelante, a 0x7FE7
	cp 001h		;7fb3   ; 1?
	jr nz,pinta_el_bosque_4		;7fb5   ; no: adelante, a 0x7FC9
	ld a,d			;7fb7
	add a,a			;7fb8   ; a la segunda distancia, tres cuartos del tamanio
	add a,d			;7fb9
	srl a		;7fba   ; A: entre 2
	srl a		;7fbc   ; A: entre 2
	ld d,a			;7fbe
	ld a,e			;7fbf
	add a,a			;7fc0   ; a la segunda distancia, tres cuartos del tamanio
	add a,e			;7fc1
	srl a		;7fc2   ; A: entre 2
	srl a		;7fc4   ; A: entre 2
	ld e,a			;7fc6
	jr pinta_el_bosque_6		;7fc7   ; adelante, a 0x7FE7
pinta_el_bosque_4:
	cp 002h		;7fc9   ; 2?
	jr nz,pinta_el_bosque_5		;7fcb   ; no: adelante, a 0x7FD3: a la ultima distancia
	srl d		;7fcd   ; D: entre 2
	srl e		;7fcf   ; E: entre 2
	jr pinta_el_bosque_6		;7fd1   ; adelante, a 0x7FE7
pinta_el_bosque_5:
	ld a,d			;7fd3
	add a,a			;7fd4   ; a la ultima distancia, tres octavos del tamanio
	add a,d			;7fd5
	srl a		;7fd6   ; A: entre 2
	srl a		;7fd8   ; A: entre 2
	srl a		;7fda   ; A: entre 2
	ld d,a			;7fdc
	ld a,e			;7fdd
	add a,a			;7fde   ; a la ultima distancia, tres octavos del tamanio
	add a,e			;7fdf
	srl a		;7fe0   ; A: entre 2
	srl a		;7fe2   ; A: entre 2
	srl a		;7fe4   ; A: entre 2
	ld e,a			;7fe6
pinta_el_bosque_6:
	ld a,d			;7fe7
	exx			;7fe8   ; vuelve a los de antes
	add a,e			;7fe9
	exx			;7fea   ; cambia al otro juego de registros
	ld d,a			;7feb
	inc hl			;7fec   ; HL al byte siguiente, para la proxima
	ld a,e			;7fed
	exx			;7fee   ; vuelve a los de antes
	add a,e			;7fef
	exx			;7ff0   ; cambia al otro juego de registros
	srl a		;7ff1   ; A: entre 2
	srl a		;7ff3   ; A: entre 2
	ld e,a			;7ff5
	push de			;7ff6   ; guarda DE: hace falta para otra cosa
	jr pinta_el_bosque_3		;7ff7   ; atras, a 0x7F9E
pinta_el_bosque_7:
	inc c			;7ff9
	ld a,c			;7ffa
	cp 003h		;7ffb   ; 3?
	jr nz,pinta_el_bosque_8		;7ffd   ; no: adelante, a 0x8002: por donde va la altura de cada fila
	inc b			;7fff
	ld c,000h		;8000
pinta_el_bosque_8:
	ld hl,(0803eh)		;8002   ; por donde va la altura de cada fila
	ld a,(hl)			;8005   ; lee por donde va la altura de cada fila
	inc hl			;8006   ; HL al byte siguiente de por donde va la altura de cada fila
	ld (0803eh),hl		;8007   ; guarda por donde va la altura de cada fila
	ld hl,(0803ch)		;800a   ; donde empieza la fila en la lista
	ld de,00018h		;800d   ; 24: para sumarlo
	add hl,de			;8010   ; donde empieza la fila en la lista + 24: para sumarlo
	ld (0803ch),hl		;8011   ; guarda donde empieza la fila en la lista
	exx			;8014   ; vuelve a los de antes
	ld d,a			;8015   ; por donde va la altura de cada fila, a D
	dec b			;8016
	jp nz,pinta_el_bosque_1		;8017   ; no: atras, a 0x7F70
pinta_lo_apilado:		; Arboles y fichas, cada uno con su tamanio
	pop de			;801a   ; DE otra vez, como en 0x7FF6
	pop bc			;801b   ; BC, con lo que habia en DE
	ld a,b			;801c
	cp 0ffh		;801d   ; es 0xFF?
	ret z			;801f   ; sale de pinta_lo_apilado si es igual
	ld a,c			;8020
	or a			;8021   ; A es cero?
	jr nz,pinta_lo_apilado_1		;8022   ; no: adelante, a 0x802B: pinta una figura con mascara
	ld a,b			;8024
	pop bc			;8025   ; BC, con lo que habia en A y banderas
	call pinta_un_arbol		;8026   ; pinta un arbol
	jr pinta_lo_apilado		;8029   ; arboles y fichas, cada uno con su tamanio
pinta_lo_apilado_1:
	cp 001h		;802b   ; 1?
	ld a,b			;802d
	jr nz,pinta_lo_apilado_2		;802e   ; no: adelante, a 0x8036: pinta una figura del reves
	pop bc			;8030   ; BC, con lo que habia en DE
	call pinta_una_figura_con_mascara		;8031   ; pinta una figura con mascara
	jr pinta_lo_apilado		;8034   ; arboles y fichas, cada uno con su tamanio
pinta_lo_apilado_2:
	pop bc			;8036   ; BC, con lo que habia en DE
	call pinta_una_figura_del_reves		;8037   ; pinta una figura del reves
	jr pinta_lo_apilado		;803a   ; arboles y fichas, cada uno con su tamanio

; ----------------------------------------------------------------------
; DATOS perspectiva: Cuanto sube y cuanto se estrecha cada fila
;   0x803c..0x805a  (30 bytes)
DATA_perspectiva:
	defb 000h,000h,000h,000h,006h,00ch,011h,018h,01ch,01fh,021h,024h,025h,026h,028h,02ah	; 803c  ..........!$%&(*
	defb 000h,000h,004h,004h,004h,014h,014h,014h,01eh,01eh,01eh,023h,023h,023h	; 804c  ...........###

; ======================================================================
; CODIGO 0x805a..0x80a8  (78 bytes)
; ======================================================================


apunta_una_figura_a_su_distancia:		; En la lista de su fila
	ex af,af'			;805a   ; guarda A en el otro juego: lo que se ha avanzado
	push de			;805b   ; guarda DE: hace falta para otra cosa (lo que se ha avanzado)
	ld de,(078a5h)		;805c   ; lo que se ha avanzado
	and a			;8060   ; quita el acarreo antes de restar
	sbc hl,de		;8061   ; HL - lo que se ha avanzado
	pop de			;8063   ; DE otra vez, como en 0x805B
	ret c			;8064   ; sale de apunta_una_figura_a_su_distancia si hay acarreo
	ld a,h			;8065
	or a			;8066   ; A es cero?
	ret nz			;8067   ; sale de apunta_una_figura_a_su_distancia si no es cero
	ld a,l			;8068
	cp 00ch		;8069   ; 0x0C?
	ret nc			;806b   ; sale de apunta_una_figura_a_su_distancia si es mayor o igual
	ld hl,00300h		;806c   ; lo que hay en cada fila
	push de			;806f   ; guarda DE: hace falta para otra cosa
	or a			;8070   ; A es cero?
	jr z,apunta_una_figura_a_su_distancia_2		;8071   ; si: adelante, a 0x807A
	ld de,00018h		;8073   ; 24: para sumarlo
apunta_una_figura_a_su_distancia_1:
	add hl,de			;8076   ; lo que hay en cada fila + 24: para sumarlo
	dec a			;8077
	jr nz,apunta_una_figura_a_su_distancia_1		;8078   ; no: atras, a 0x8076
apunta_una_figura_a_su_distancia_2:
	ld a,(hl)			;807a   ; lee lo que hay en cada fila
	cp 0ffh		;807b   ; es 0xFF?
	jr z,apunta_una_figura_a_su_distancia_3		;807d   ; si: adelante, a 0x8085
	ld de,00004h		;807f   ; 4: para sumarlo
	add hl,de			;8082   ; lo que hay en cada fila + 4: para sumarlo
	jr apunta_una_figura_a_su_distancia_2		;8083   ; atras, a 0x807A
apunta_una_figura_a_su_distancia_3:
	pop de			;8085   ; DE otra vez, como en 0x806F
	ex af,af'			;8086   ; recupera el A guardado
	ld (hl),b			;8087   ; guarda B en lo que hay en cada fila
	inc hl			;8088   ; HL al byte siguiente de lo que hay en cada fila
	ld (hl),a			;8089   ; lo guarda en lo que hay en cada fila
	inc hl			;808a   ; HL al byte siguiente de lo que hay en cada fila
	ld (hl),e			;808b   ; guarda E en lo que hay en cada fila
	inc hl			;808c   ; HL al byte siguiente de lo que hay en cada fila
	ld (hl),d			;808d   ; guarda D en lo que hay en cada fila
	inc hl			;808e   ; HL al byte siguiente de lo que hay en cada fila
	ld (hl),0ffh		;808f   ; 0xFF, en lo que hay en cada fila
	ret			;8091   ; fin de apunta_una_figura_a_su_distancia
interrupcion:		; Solo cuenta cuadros
	di			;8092   ; sin interrupciones mientras: al VDP
	push af			;8093   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;8094   ; al VDP
	and a			;8096   ; es cero? (al VDP)
	jp p,interrupcion_1		;8097   ; no es la interrupcion del VDP: no hay nada que contar
	and a			;809a   ; es cero? (al VDP)
	ld a,(080a8h)		;809b   ; los cuadros que hay que esperar
	sub 001h		;809e   ; los cuadros que hay que esperar - 1
	adc a,000h		;80a0   ; los cuadros que hay que esperar + 0, con el acarreo
	ld (080a8h),a		;80a2   ; guarda los cuadros que hay que esperar
interrupcion_1:
	pop af			;80a5   ; A y banderas otra vez, como en 0x8093
	ei			;80a6   ; vuelven las interrupciones
	ret			;80a7   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS suelto_80A8: 2 bytes que nadie usa
;   0x80a8..0x80aa  (2 bytes)
DATA_suelto_80A8:
	defb 007h,000h	; 80a8

; ======================================================================
; CODIGO 0x80aa..0x8756  (1708 bytes)
; ======================================================================


numero_al_azar:		; Numero al azar
	ld bc,(07992h)		;80aa   ; un numero al azar
	ld a,r		;80ae   ; un numero al azar: el registro R
	add a,a			;80b0   ; un numero al azar + un numero al azar
	add a,c			;80b1   ; un numero al azar + un numero al azar + un numero al azar, byte bajo
	add a,b			;80b2   ; un numero al azar + un numero + un + un numero al azar, byte alto
	ld (07992h),a		;80b3   ; guarda un numero al azar
	ld a,(bc)			;80b6
	add a,c			;80b7   ; un numero al azar + un numero + un + un numero al azar, byte bajo
	sub b			;80b8   ; un numero al azar + un numero + un - un numero al azar, byte alto
	ld (07993h),a		;80b9   ; guarda otro numero al azar
	ret			;80bc   ; fin de numero_al_azar
vacia_las_listas:		; Vacia las listas
	ld hl,00300h		;80bd   ; lo que hay en cada fila
	ld de,00018h		;80c0   ; 24: para sumarlo
	ld b,00ch		;80c3   ; 12 vueltas
	ld a,0ffh		;80c5   ; 0xFF, para guardarlo en lo que hay en cada fila
vacia_las_listas_1:
	ld (hl),a			;80c7   ; lo guarda en lo que hay en cada fila
	add hl,de			;80c8   ; lo que hay en cada fila + 24: para sumarlo
	djnz vacia_las_listas_1		;80c9   ; repite desde 0x80C7, 12 vueltas: si se pulsa derecha
	call 0c309h		;80cb
	ld a,(0c362h)		;80ce   ; si se pulsa derecha
	ld b,a			;80d1   ; si se pulsa derecha, a B
	ld a,(0c361h)		;80d2   ; si se pulsa izquierda
	xor b			;80d5   ; si se pulsa izquierda, comparado, bit a bit, con si se pulsa derecha
	jr nz,vacia_las_listas_2		;80d6   ; no: adelante, a 0x80DE: si se pulsa arriba
	ld (0c362h),a		;80d8   ; guarda si se pulsa derecha
	ld (0c361h),a		;80db   ; guarda si se pulsa izquierda
vacia_las_listas_2:
	ld a,(0c35fh)		;80de   ; si se pulsa arriba
	ld b,a			;80e1   ; si se pulsa arriba, a B
	ld a,(0c360h)		;80e2   ; si se pulsa abajo
	xor b			;80e5   ; si se pulsa abajo, comparado, bit a bit, con si se pulsa arriba
	jr nz,vacia_las_listas_3		;80e6   ; no: adelante, a 0x80EE: la moto
	ld (0c35fh),a		;80e8   ; guarda si se pulsa arriba
	ld (0c360h),a		;80eb   ; guarda si se pulsa abajo
vacia_las_listas_3:
	ld hl,078a0h		;80ee   ; la moto, los disparos, los enemigos, las recogidas y la carrera
	ld a,(hl)			;80f1   ; lee la moto
	inc hl			;80f2   ; HL al byte siguiente de la moto
	or a			;80f3   ; la moto: es cero?
	ret z			;80f4   ; sale de vacia_las_listas si es cero
	ld b,a			;80f5   ; la moto, a B
vacia_las_listas_4:
	push bc			;80f6   ; guarda BC mientras llama a la BIOS
	push hl			;80f7   ; guarda HL mientras llama a la BIOS
	push hl			;80f8   ; guarda HL mientras llama a la BIOS
	ld e,(hl)			;80f9   ; E, byte bajo de la moto
	inc hl			;80fa   ; HL al byte siguiente de la moto
	ld d,(hl)			;80fb   ; D, byte alto de la moto
	dec hl			;80fc   ; HL, al byte de antes de la moto
	ld (08102h),de		;80fd   ; lo escribe dentro de la instruccion de 0x8101
	call 0003fh		;8101
	pop hl			;8104   ; HL otra vez, como en 0x80F8
	jr nc,vacia_las_listas_5		;8105   ; no: adelante, a 0x810B
	pop hl			;8107   ; HL otra vez, como en 0x80F7
	pop bc			;8108   ; BC otra vez, como en 0x80F6
	jr vacia_las_listas_6		;8109   ; adelante, a 0x8121
vacia_las_listas_5:
	inc hl			;810b   ; HL al byte siguiente, para la proxima
	inc hl			;810c   ; HL al byte siguiente, para la proxima
	ld (08119h),sp		;810d   ; lo escribe dentro de la instruccion de 0x8118
	di			;8111   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;8112
	pop de			;8113   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;8114   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;8115   ; saca BC, que se guardo antes de llegar aqui
	ld a,b			;8116
	ld b,c			;8117
	ld sp,0003fh		;8118   ; el numero se escribe aqui desde 0x810D
	ei			;811b   ; vuelven las interrupciones
	call apunta_una_figura_a_su_distancia		;811c   ; en la lista de su fila
	pop hl			;811f   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;8120   ; saca BC, que se guardo antes de llegar aqui
vacia_las_listas_6:
	ld de,00014h		;8121   ; 20: para sumarlo
	add hl,de			;8124   ; HL + 20: para sumarlo
	djnz vacia_las_listas_4		;8125   ; repite desde 0x80F6, B vueltas
	ret			;8127   ; fin de vacia_las_listas
sube_la_pantalla:		; Del bufer a la VRAM
	ld hl,008e6h		;8128
	ld de,02003h		;812b
	call 0c600h		;812e
	exx			;8131   ; cambia al otro juego de registros: el bufer de puntos
	ld hl,014c8h		;8132   ; el bufer de puntos
	ld b,00eh		;8135
	ld c,004h		;8137
sube_unas_columnas:		; Sube unas columnas
	di			;8139   ; sin interrupciones: va a usar la pila o el VDP
	ld a,b			;813a
	sub c			;813b
	jr nc,sube_unas_columnas_1		;813c   ; no: adelante, a 0x8140
	ld c,b			;813e
	xor a			;813f   ; A a cero, y sin acarreo
sube_unas_columnas_1:
	ld b,a			;8140
	exx			;8141   ; cambia al otro juego de registros
	push hl			;8142   ; guarda HL: se saca mas adelante, en otra parte
	push de			;8143   ; guarda DE: se saca mas adelante, en otra parte
	exx			;8144   ; vuelve a los de antes
	push bc			;8145   ; guarda BC: se saca mas adelante, en otra parte
	push hl			;8146   ; guarda HL: se saca mas adelante, en otra parte
	ld a,01ah		;8147
sube_unas_columnas_2:
	ex af,af'			;8149   ; guarda A en el otro juego
	exx			;814a   ; cambia al otro juego de registros
	push hl			;814b   ; guarda HL: hace falta para otra cosa
	push de			;814c   ; guarda DE: hace falta para otra cosa
	push de			;814d   ; guarda DE: hace falta para otra cosa
	ex de,hl			;814e   ; HL pasa a DE, y al reves
	call 0c453h		;814f
	ex de,hl			;8152   ; HL pasa a DE, y al reves
	exx			;8153   ; vuelve a los de antes: ocho lineas por fila de la pantalla
	pop de			;8154   ; DE otra vez: ocho lineas por fila de la pantalla
	ld a,c			;8155
	add a,a			;8156   ; ocho lineas por fila de la pantalla
	add a,a			;8157   ; ocho lineas por fila de la pantalla
	add a,a			;8158   ; ocho lineas por fila de la pantalla
	exx			;8159   ; cambia al otro juego de registros
	ld c,098h		;815a
sube_unas_columnas_3:
	outi		;815c
	dec a			;815e
	jr nz,sube_unas_columnas_3		;815f   ; no: atras, a 0x815C
	pop de			;8161   ; DE otra vez, como en 0x814C
	ld hl,00040h		;8162   ; 0x0040: a lo que se suma
	add hl,de			;8165   ; 0x0040: a lo que se suma + DE
	ex de,hl			;8166   ; HL pasa a DE, y al reves
	pop hl			;8167   ; HL otra vez, como en 0x814B
	push bc			;8168   ; guarda BC: hace falta para otra cosa
	ld bc,00070h		;8169   ; 112: para sumarlo
	add hl,bc			;816c   ; HL + 112: para sumarlo
	pop bc			;816d   ; BC otra vez, como en 0x8168
	exx			;816e   ; vuelve a los de antes
	jr sube_un_tercio_de_colores_2		;816f   ; adelante, a 0x8197
sube_un_tercio_de_colores:		; Sube un tercio de colores
	ld a,h			;8171
	add a,020h		;8172   ; A + 0x20
	ld h,a			;8174
	call 0c453h		;8175
	ex de,hl			;8178   ; HL pasa a DE, y al reves
	push hl			;8179   ; guarda HL: el bucle lo gasta
	ld b,c			;817a
	ld c,098h		;817b
sube_un_tercio_de_colores_1:
	ld a,(hl)			;817d   ; lee el byte que toca
	inc hl			;817e   ; HL al byte siguiente, para la proxima
	out (c),a		;817f
	out (c),a		;8181
	out (c),a		;8183
	out (c),a		;8185
	out (c),a		;8187
	out (c),a		;8189
	out (c),a		;818b
	out (c),a		;818d
	djnz sube_un_tercio_de_colores_1		;818f   ; repite desde 0x817D, B vueltas
	pop hl			;8191   ; HL otra vez, como en 0x8179
	ld bc,0000eh		;8192   ; 14: para sumarlo
	add hl,bc			;8195   ; HL + 14: para sumarlo
	pop bc			;8196   ; saca BC, que se guardo antes de llegar aqui
sube_un_tercio_de_colores_2:
	ex af,af'			;8197   ; guarda A en el otro juego
	dec a			;8198
	jr nz,sube_unas_columnas_2		;8199   ; no: atras, a 0x8149
	pop hl			;819b   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;819c   ; saca BC, que se guardo antes de llegar aqui
	ld a,b			;819d
	ld b,000h		;819e   ; B a cero: solo cuenta C
	add hl,bc			;81a0   ; HL + BC
	ld b,a			;81a1
	ld a,c			;81a2
	exx			;81a3   ; cambia al otro juego de registros
	cp 008h		;81a4   ; 8?
	jr z,sube_un_tercio_de_colores_3		;81a6   ; si: adelante, a 0x81B5
	pop de			;81a8   ; saca DE, que se guardo antes de llegar aqui
	ld hl,007e0h		;81a9   ; 0x07E0: a lo que se suma
	add hl,de			;81ac   ; 0x07E0: a lo que se suma + DE
	ex de,hl			;81ad   ; HL pasa a DE, y al reves
	pop hl			;81ae   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00020h		;81af   ; 32: para sumarlo
	add hl,bc			;81b2   ; HL + 32: para sumarlo
	jr sube_un_tercio_de_colores_4		;81b3   ; adelante, a 0x81C0
sube_un_tercio_de_colores_3:
	pop de			;81b5   ; saca DE, que se guardo antes de llegar aqui
	ld hl,00800h		;81b6   ; 0x0800: a lo que se suma
	add hl,de			;81b9   ; 0x0800: a lo que se suma + DE
	ex de,hl			;81ba   ; HL pasa a DE, y al reves
	pop hl			;81bb   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;81bc   ; 64: para sumarlo
	add hl,bc			;81bf   ; HL + 64: para sumarlo
sube_un_tercio_de_colores_4:
	exx			;81c0   ; vuelve a los de antes
	ld a,b			;81c1   ; 64: para sumarlo, byte alto, a A
	or a			;81c2   ; 64: para sumarlo, byte alto: es cero?
	ld c,008h		;81c3
	jp nz,sube_unas_columnas		;81c5   ; no: sube unas columnas
	ei			;81c8   ; vuelven las interrupciones
	ret			;81c9   ; fin de sube_un_tercio_de_colores
pinta_una_figura_con_mascara:		; Pinta una figura con mascara
	bit 0,b		;81ca   ; bit 0 de B?
	jp z,pinta_una_figura_con_mascara_7		;81cc   ; no: adelante, a 0x82A8: donde cae en el bufer
	call recorta_por_arriba		;81cf   ; recorta por arriba
pinta_una_figura_con_mascara_1:
	push bc			;81d2   ; guarda BC, que saldra en DE
	exx			;81d3   ; cambia al otro juego de registros
	push hl			;81d4   ; guarda HL, que saldra en DE
	exx			;81d5   ; vuelve a los de antes
	push de			;81d6   ; guarda DE: hace falta para otra cosa
	ld (0828fh),sp		;81d7   ; lo escribe dentro de la instruccion de 0x828E
	di			;81db   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;81dc
	ex de,hl			;81dd   ; HL pasa a DE, y al reves
	ld a,c			;81de
pinta_una_figura_con_mascara_2:
	ex af,af'			;81df   ; guarda A en el otro juego
	exx			;81e0   ; cambia al otro juego de registros
	ld a,(de)			;81e1   ; lee el byte que toca
	inc de			;81e2   ; DE al byte siguiente, para la proxima
	cp 011h		;81e3   ; 0x11?
	jr nz,pinta_una_figura_con_mascara_3		;81e5   ; no: adelante, a 0x81F4
	inc hl			;81e7   ; HL al byte siguiente, para la proxima
	exx			;81e8   ; vuelve a los de antes
	ld bc,00008h		;81e9   ; 8: para sumarlo
	add hl,bc			;81ec   ; HL + 8: para sumarlo
	ex af,af'			;81ed   ; recupera el A guardado
	dec a			;81ee
	jr nz,pinta_una_figura_con_mascara_2		;81ef   ; no: atras, a 0x81DF
	jp pinta_una_figura_con_mascara_6		;81f1   ; adelante, a 0x8287
pinta_una_figura_con_mascara_3:
	bit 0,a		;81f4   ; bit 0 de A?
	jr z,pinta_una_figura_con_mascara_4		;81f6   ; no: adelante, a 0x8229
	and 0feh		;81f8   ; A: solo los bits de 0xFE
	ld (hl),a			;81fa   ; lo guarda donde apunta HL
	inc hl			;81fb   ; HL al byte siguiente, para la proxima
	exx			;81fc   ; cambia al otro juego de registros
	ld b,018h		;81fd
	pop de			;81ff   ; DE otra vez, como en 0x81D6
	ld c,e			;8200
	ld a,(bc)			;8201
	ld (hl),a			;8202   ; lo guarda donde apunta HL
	ld c,d			;8203
	inc hl			;8204   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8205
	ld (hl),a			;8206   ; lo guarda donde apunta HL
	inc hl			;8207   ; HL al byte siguiente, para la proxima
	pop de			;8208   ; DE, con lo que habia en HL
	ld c,e			;8209
	ld a,(bc)			;820a
	ld (hl),a			;820b   ; lo guarda donde apunta HL
	ld c,d			;820c
	inc hl			;820d   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;820e
	ld (hl),a			;820f   ; lo guarda donde apunta HL
	inc hl			;8210   ; HL al byte siguiente, para la proxima
	pop de			;8211   ; DE, con lo que habia en BC
	ld c,e			;8212
	ld a,(bc)			;8213
	ld (hl),a			;8214   ; lo guarda donde apunta HL
	ld c,d			;8215
	inc hl			;8216   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8217
	ld (hl),a			;8218   ; lo guarda donde apunta HL
	inc hl			;8219   ; HL al byte siguiente, para la proxima
	pop de			;821a   ; saca DE, que se guardo antes de llegar aqui
	ld c,e			;821b
	ld a,(bc)			;821c
	ld (hl),a			;821d   ; lo guarda donde apunta HL
	ld c,d			;821e
	inc hl			;821f   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8220
	ld (hl),a			;8221   ; lo guarda donde apunta HL
	inc hl			;8222   ; HL al byte siguiente, para la proxima
	ex af,af'			;8223   ; guarda A en el otro juego
	dec a			;8224
	jr nz,pinta_una_figura_con_mascara_2		;8225   ; no: atras, a 0x81DF
	jr pinta_una_figura_con_mascara_6		;8227   ; adelante, a 0x8287
pinta_una_figura_con_mascara_4:
	cp 010h		;8229   ; 0x10?
	jr z,pinta_una_figura_con_mascara_5		;822b   ; si: adelante, a 0x822E
	ld (hl),a			;822d   ; lo guarda donde apunta HL
pinta_una_figura_con_mascara_5:
	inc hl			;822e   ; HL al byte siguiente, para la proxima
	exx			;822f   ; vuelve a los de antes
	ld b,018h		;8230
	pop de			;8232   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8233
	ld a,(bc)			;8234
	ld d,a			;8235
	ld c,e			;8236
	ld a,(bc)			;8237
	and (hl)			;8238
	or d			;8239
	ld (hl),a			;823a   ; lo guarda donde apunta HL
	inc hl			;823b   ; HL al byte siguiente, para la proxima
	pop de			;823c   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;823d
	ld a,(bc)			;823e
	ld d,a			;823f
	ld c,e			;8240
	ld a,(bc)			;8241
	and (hl)			;8242
	or d			;8243
	ld (hl),a			;8244   ; lo guarda donde apunta HL
	inc hl			;8245   ; HL al byte siguiente, para la proxima
	pop de			;8246   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8247
	ld a,(bc)			;8248
	ld d,a			;8249
	ld c,e			;824a
	ld a,(bc)			;824b
	and (hl)			;824c
	or d			;824d
	ld (hl),a			;824e   ; lo guarda donde apunta HL
	inc hl			;824f   ; HL al byte siguiente, para la proxima
	pop de			;8250   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8251
	ld a,(bc)			;8252
	ld d,a			;8253
	ld c,e			;8254
	ld a,(bc)			;8255
	and (hl)			;8256
	or d			;8257
	ld (hl),a			;8258   ; lo guarda donde apunta HL
	inc hl			;8259   ; HL al byte siguiente, para la proxima
	pop de			;825a   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;825b
	ld a,(bc)			;825c
	ld d,a			;825d
	ld c,e			;825e
	ld a,(bc)			;825f
	and (hl)			;8260
	or d			;8261
	ld (hl),a			;8262   ; lo guarda donde apunta HL
	inc hl			;8263   ; HL al byte siguiente, para la proxima
	pop de			;8264   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8265
	ld a,(bc)			;8266
	ld d,a			;8267
	ld c,e			;8268
	ld a,(bc)			;8269
	and (hl)			;826a
	or d			;826b
	ld (hl),a			;826c   ; lo guarda donde apunta HL
	inc hl			;826d   ; HL al byte siguiente, para la proxima
	pop de			;826e   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;826f
	ld a,(bc)			;8270
	ld d,a			;8271
	ld c,e			;8272
	ld a,(bc)			;8273
	and (hl)			;8274
	or d			;8275
	ld (hl),a			;8276   ; lo guarda donde apunta HL
	inc hl			;8277   ; HL al byte siguiente, para la proxima
	pop de			;8278   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8279
	ld a,(bc)			;827a
	ld d,a			;827b
	ld c,e			;827c
	ld a,(bc)			;827d
	and (hl)			;827e
	or d			;827f
	ld (hl),a			;8280   ; lo guarda donde apunta HL
	inc hl			;8281   ; HL al byte siguiente, para la proxima
	ex af,af'			;8282   ; recupera el A guardado
	dec a			;8283
	jp nz,pinta_una_figura_con_mascara_2		;8284   ; no: atras, a 0x81DF
pinta_una_figura_con_mascara_6:
	ld (0828ch),sp		;8287   ; lo escribe dentro de la instruccion de 0x828B
	ld hl,05053h		;828b   ; el numero se escribe aqui desde 0x8287
	ld sp,0003fh		;828e   ; el numero se escribe aqui desde 0x81D7
	ei			;8291   ; vuelven las interrupciones
	pop de			;8292   ; saca DE, que se guardo antes de llegar aqui
	ex de,hl			;8293   ; HL pasa a DE, y al reves
	ld bc,00070h		;8294   ; 112: para restarlo
	sbc hl,bc		;8297   ; HL - 112: para restarlo
	ex de,hl			;8299   ; HL pasa a DE, y al reves
	exx			;829a   ; cambia al otro juego de registros
	pop hl			;829b   ; saca HL, que se guardo antes de llegar aqui
	ld bc,0000eh		;829c   ; 14: para restarlo
	sbc hl,bc		;829f   ; HL - 14: para restarlo
	exx			;82a1   ; vuelve a los de antes
	pop bc			;82a2   ; saca BC, que se guardo antes de llegar aqui
	dec b			;82a3
	jp nz,pinta_una_figura_con_mascara_1		;82a4   ; no: atras, a 0x81D2
	ret			;82a7   ; fin de pinta_una_figura_con_mascara
pinta_una_figura_con_mascara_7:
	call donde_cae_en_el_bufer		;82a8   ; donde cae en el bufer
pinta_una_figura_con_mascara_8:
	push bc			;82ab   ; guarda BC: hace falta para otra cosa
	exx			;82ac   ; cambia al otro juego de registros
	push hl			;82ad   ; guarda HL, que saldra en BC
	exx			;82ae   ; vuelve a los de antes
	push de			;82af   ; guarda DE, que saldra en BC
	ld (08333h),sp		;82b0   ; lo escribe dentro de la instruccion de 0x8332
	di			;82b4   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;82b5
	ex de,hl			;82b6   ; HL pasa a DE, y al reves
	ld a,c			;82b7
pinta_una_figura_con_mascara_9:
	ex af,af'			;82b8   ; guarda A en el otro juego
	exx			;82b9   ; cambia al otro juego de registros
	ld a,(de)			;82ba   ; lee el byte que toca
	inc de			;82bb   ; DE al byte siguiente, para la proxima
	cp 011h		;82bc   ; 0x11?
	jr nz,pinta_una_figura_con_mascara_10		;82be   ; no: adelante, a 0x82CC
	inc hl			;82c0   ; HL al byte siguiente, para la proxima
	exx			;82c1   ; vuelve a los de antes
	ld bc,00008h		;82c2   ; 8: para sumarlo
	add hl,bc			;82c5   ; HL + 8: para sumarlo
	ex af,af'			;82c6   ; recupera el A guardado
	dec a			;82c7
	jr nz,pinta_una_figura_con_mascara_9		;82c8   ; no: atras, a 0x82B8
	jr pinta_una_figura_con_mascara_13		;82ca   ; adelante, a 0x832B
pinta_una_figura_con_mascara_10:
	bit 0,a		;82cc   ; bit 0 de A?
	jr z,pinta_una_figura_con_mascara_11		;82ce   ; no: adelante, a 0x82EF
	and 0feh		;82d0   ; A: solo los bits de 0xFE
	ld (hl),a			;82d2   ; lo guarda donde apunta HL
	inc hl			;82d3   ; HL al byte siguiente, que es el que toca
	exx			;82d4   ; cambia al otro juego de registros
	pop bc			;82d5   ; BC, con lo que habia en DE
	ld (hl),c			;82d6
	inc hl			;82d7   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;82d8
	inc hl			;82d9   ; HL al byte siguiente, que es el que toca
	pop bc			;82da   ; BC, con lo que habia en HL
	ld (hl),c			;82db
	inc hl			;82dc   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;82dd
	inc hl			;82de   ; HL al byte siguiente, que es el que toca
	pop bc			;82df   ; BC otra vez, como en 0x82AB
	ld (hl),c			;82e0
	inc hl			;82e1   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;82e2
	inc hl			;82e3   ; HL al byte siguiente, que es el que toca
	pop bc			;82e4   ; saca BC, que se guardo antes de llegar aqui
	ld (hl),c			;82e5
	inc hl			;82e6   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;82e7
	inc hl			;82e8   ; HL al byte siguiente, para la proxima
	ex af,af'			;82e9   ; guarda A en el otro juego
	dec a			;82ea
	jr nz,pinta_una_figura_con_mascara_9		;82eb   ; no: atras, a 0x82B8
	jr pinta_una_figura_con_mascara_13		;82ed   ; adelante, a 0x832B
pinta_una_figura_con_mascara_11:
	cp 010h		;82ef   ; 0x10?
	jr z,pinta_una_figura_con_mascara_12		;82f1   ; si: adelante, a 0x82F4
	ld (hl),a			;82f3   ; lo guarda donde apunta HL
pinta_una_figura_con_mascara_12:
	inc hl			;82f4   ; HL al byte siguiente, que es el que toca
	exx			;82f5   ; vuelve a los de antes
	pop bc			;82f6   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;82f7   ; lee el byte que toca
	and c			;82f8
	or b			;82f9
	ld (hl),a			;82fa   ; lo guarda donde apunta HL
	inc hl			;82fb   ; HL al byte siguiente, que es el que toca
	pop bc			;82fc   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;82fd   ; lee el byte que toca
	and c			;82fe
	or b			;82ff
	ld (hl),a			;8300   ; lo guarda donde apunta HL
	inc hl			;8301   ; HL al byte siguiente, que es el que toca
	pop bc			;8302   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8303   ; lee el byte que toca
	and c			;8304
	or b			;8305
	ld (hl),a			;8306   ; lo guarda donde apunta HL
	inc hl			;8307   ; HL al byte siguiente, que es el que toca
	pop bc			;8308   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8309   ; lee el byte que toca
	and c			;830a
	or b			;830b
	ld (hl),a			;830c   ; lo guarda donde apunta HL
	inc hl			;830d   ; HL al byte siguiente, que es el que toca
	pop bc			;830e   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;830f   ; lee el byte que toca
	and c			;8310
	or b			;8311
	ld (hl),a			;8312   ; lo guarda donde apunta HL
	inc hl			;8313   ; HL al byte siguiente, que es el que toca
	pop bc			;8314   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8315   ; lee el byte que toca
	and c			;8316
	or b			;8317
	ld (hl),a			;8318   ; lo guarda donde apunta HL
	inc hl			;8319   ; HL al byte siguiente, que es el que toca
	pop bc			;831a   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;831b   ; lee el byte que toca
	and c			;831c
	or b			;831d
	ld (hl),a			;831e   ; lo guarda donde apunta HL
	inc hl			;831f   ; HL al byte siguiente, que es el que toca
	pop bc			;8320   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8321   ; lee el byte que toca
	and c			;8322
	or b			;8323
	ld (hl),a			;8324   ; lo guarda donde apunta HL
	inc hl			;8325   ; HL al byte siguiente, para la proxima
	ex af,af'			;8326   ; recupera el A guardado
	dec a			;8327
	jp nz,pinta_una_figura_con_mascara_9		;8328   ; no: atras, a 0x82B8
pinta_una_figura_con_mascara_13:
	ld (08330h),sp		;832b   ; lo escribe dentro de la instruccion de 0x832F
	ld hl,05053h		;832f   ; el numero se escribe aqui desde 0x832B
	ld sp,0003fh		;8332   ; el numero se escribe aqui desde 0x82B0
	ei			;8335   ; vuelven las interrupciones
	pop de			;8336   ; saca DE, que se guardo antes de llegar aqui
	ld bc,00070h		;8337   ; 112: para sumarlo
	ex de,hl			;833a   ; HL pasa a DE, y al reves
	add hl,bc			;833b   ; HL + 112: para sumarlo
	ex de,hl			;833c   ; HL pasa a DE, y al reves
	exx			;833d   ; cambia al otro juego de registros
	pop hl			;833e   ; saca HL, que se guardo antes de llegar aqui
	ld bc,0000eh		;833f   ; 14: para sumarlo
	add hl,bc			;8342   ; HL + 14: para sumarlo
	exx			;8343   ; vuelve a los de antes
	pop bc			;8344   ; saca BC, que se guardo antes de llegar aqui
	dec b			;8345
	jp nz,pinta_una_figura_con_mascara_8		;8346   ; no: atras, a 0x82AB
	ret			;8349   ; fin de pinta_una_figura_con_mascara
pinta_un_arbol:		; Pinta un arbol
	bit 0,b		;834a   ; bit 0 de B?
	jp z,pinta_un_arbol_7		;834c   ; no: adelante, a 0x842F: donde cae en el bufer
	call recorta_por_arriba		;834f   ; recorta por arriba
pinta_un_arbol_1:
	push bc			;8352   ; guarda BC, que saldra en DE
	exx			;8353   ; cambia al otro juego de registros
	push hl			;8354   ; guarda HL, que saldra en DE
	exx			;8355   ; vuelve a los de antes
	push de			;8356   ; guarda DE: hace falta para otra cosa
	ld (08416h),sp		;8357   ; lo escribe dentro de la instruccion de 0x8415
	di			;835b   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;835c
	ex de,hl			;835d   ; HL pasa a DE, y al reves
	ld a,c			;835e
pinta_un_arbol_2:
	ex af,af'			;835f   ; guarda A en el otro juego
	exx			;8360   ; cambia al otro juego de registros
	ld a,(de)			;8361   ; lee el byte que toca
	inc de			;8362   ; DE al byte siguiente, para la proxima
	cp 011h		;8363   ; 0x11?
	jr nz,pinta_un_arbol_3		;8365   ; no: adelante, a 0x8374
	inc hl			;8367   ; HL al byte siguiente, para la proxima
	exx			;8368   ; vuelve a los de antes
	ld bc,00009h		;8369   ; 9: para sumarlo
	add hl,bc			;836c   ; HL + 9: para sumarlo
	ex af,af'			;836d   ; recupera el A guardado
	dec a			;836e
	jr nz,pinta_un_arbol_2		;836f   ; no: atras, a 0x835F
	jp pinta_un_arbol_6		;8371   ; adelante, a 0x840E
pinta_un_arbol_3:
	bit 0,a		;8374   ; bit 0 de A?
	jr z,pinta_un_arbol_4		;8376   ; no: adelante, a 0x83AB
	and 0feh		;8378   ; A: solo los bits de 0xFE
	ld (hl),a			;837a   ; lo guarda donde apunta HL
	inc hl			;837b   ; HL al byte siguiente, para la proxima
	exx			;837c   ; cambia al otro juego de registros
	ld b,018h		;837d
	pop de			;837f   ; DE otra vez, como en 0x8356
	ld c,e			;8380
	ld a,(bc)			;8381
	ld (hl),a			;8382   ; lo guarda donde apunta HL
	ld c,d			;8383
	inc hl			;8384   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8385
	ld (hl),a			;8386   ; lo guarda donde apunta HL
	inc hl			;8387   ; HL al byte siguiente, para la proxima
	pop de			;8388   ; DE, con lo que habia en HL
	ld c,e			;8389
	ld a,(bc)			;838a
	ld (hl),a			;838b   ; lo guarda donde apunta HL
	ld c,d			;838c
	inc hl			;838d   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;838e
	ld (hl),a			;838f   ; lo guarda donde apunta HL
	inc hl			;8390   ; HL al byte siguiente, para la proxima
	pop de			;8391   ; DE, con lo que habia en BC
	ld c,e			;8392
	ld a,(bc)			;8393
	ld (hl),a			;8394   ; lo guarda donde apunta HL
	ld c,d			;8395
	inc hl			;8396   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8397
	ld (hl),a			;8398   ; lo guarda donde apunta HL
	inc hl			;8399   ; HL al byte siguiente, para la proxima
	pop de			;839a   ; saca DE, que se guardo antes de llegar aqui
	ld c,e			;839b
	ld a,(bc)			;839c
	ld (hl),a			;839d   ; lo guarda donde apunta HL
	ld c,d			;839e
	inc hl			;839f   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;83a0
	ld (hl),a			;83a1   ; lo guarda donde apunta HL
	inc hl			;83a2   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;83a3   ; lo guarda donde apunta HL
	inc hl			;83a4   ; HL al byte siguiente, para la proxima
	ex af,af'			;83a5   ; guarda A en el otro juego
	dec a			;83a6
	jr nz,pinta_un_arbol_2		;83a7   ; no: atras, a 0x835F
	jr pinta_un_arbol_6		;83a9   ; adelante, a 0x840E
pinta_un_arbol_4:
	cp 010h		;83ab   ; 0x10?
	jr z,pinta_un_arbol_5		;83ad   ; si: adelante, a 0x83B0
	ld (hl),a			;83af   ; lo guarda donde apunta HL
pinta_un_arbol_5:
	inc hl			;83b0   ; HL al byte siguiente, para la proxima
	exx			;83b1   ; vuelve a los de antes
	ld b,018h		;83b2
	pop de			;83b4   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83b5
	ld a,(bc)			;83b6
	ld d,a			;83b7
	ld c,e			;83b8
	ld a,(bc)			;83b9
	and (hl)			;83ba
	or d			;83bb
	ld (hl),a			;83bc   ; lo guarda donde apunta HL
	inc hl			;83bd   ; HL al byte siguiente, para la proxima
	pop de			;83be   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83bf
	ld a,(bc)			;83c0
	ld d,a			;83c1
	ld c,e			;83c2
	ld a,(bc)			;83c3
	and (hl)			;83c4
	or d			;83c5
	ld (hl),a			;83c6   ; lo guarda donde apunta HL
	inc hl			;83c7   ; HL al byte siguiente, para la proxima
	pop de			;83c8   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83c9
	ld a,(bc)			;83ca
	ld d,a			;83cb
	ld c,e			;83cc
	ld a,(bc)			;83cd
	and (hl)			;83ce
	or d			;83cf
	ld (hl),a			;83d0   ; lo guarda donde apunta HL
	inc hl			;83d1   ; HL al byte siguiente, para la proxima
	pop de			;83d2   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83d3
	ld a,(bc)			;83d4
	ld d,a			;83d5
	ld c,e			;83d6
	ld a,(bc)			;83d7
	and (hl)			;83d8
	or d			;83d9
	ld (hl),a			;83da   ; lo guarda donde apunta HL
	inc hl			;83db   ; HL al byte siguiente, para la proxima
	pop de			;83dc   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83dd
	ld a,(bc)			;83de
	ld d,a			;83df
	ld c,e			;83e0
	ld a,(bc)			;83e1
	and (hl)			;83e2
	or d			;83e3
	ld (hl),a			;83e4   ; lo guarda donde apunta HL
	inc hl			;83e5   ; HL al byte siguiente, para la proxima
	pop de			;83e6   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83e7
	ld a,(bc)			;83e8
	ld d,a			;83e9
	ld c,e			;83ea
	ld a,(bc)			;83eb
	and (hl)			;83ec
	or d			;83ed
	ld (hl),a			;83ee   ; lo guarda donde apunta HL
	inc hl			;83ef   ; HL al byte siguiente, para la proxima
	pop de			;83f0   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83f1
	ld a,(bc)			;83f2
	ld d,a			;83f3
	ld c,e			;83f4
	ld a,(bc)			;83f5
	and (hl)			;83f6
	or d			;83f7
	ld (hl),a			;83f8   ; lo guarda donde apunta HL
	inc hl			;83f9   ; HL al byte siguiente, para la proxima
	pop de			;83fa   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83fb
	ld a,(bc)			;83fc
	ld d,a			;83fd
	ld c,e			;83fe
	ld a,(bc)			;83ff
	and (hl)			;8400
	or d			;8401
	ld (hl),a			;8402   ; lo guarda donde apunta HL
	inc hl			;8403   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8404
	and (hl)			;8405
	or d			;8406
	ld (hl),a			;8407   ; lo guarda donde apunta HL
	inc hl			;8408   ; HL al byte siguiente, para la proxima
	ex af,af'			;8409   ; recupera el A guardado
	dec a			;840a
	jp nz,pinta_un_arbol_2		;840b   ; no: atras, a 0x835F
pinta_un_arbol_6:
	ld (08413h),sp		;840e   ; lo escribe dentro de la instruccion de 0x8412
	ld hl,05053h		;8412   ; el numero se escribe aqui desde 0x840E
	ld sp,0003fh		;8415   ; el numero se escribe aqui desde 0x8357
	ei			;8418   ; vuelven las interrupciones
	pop de			;8419   ; saca DE, que se guardo antes de llegar aqui
	ex de,hl			;841a   ; HL pasa a DE, y al reves
	ld bc,00070h		;841b   ; 112: para restarlo
	sbc hl,bc		;841e   ; HL - 112: para restarlo
	ex de,hl			;8420   ; HL pasa a DE, y al reves
	exx			;8421   ; cambia al otro juego de registros
	pop hl			;8422   ; saca HL, que se guardo antes de llegar aqui
	ld bc,0000eh		;8423   ; 14: para restarlo
	sbc hl,bc		;8426   ; HL - 14: para restarlo
	exx			;8428   ; vuelve a los de antes
	pop bc			;8429   ; saca BC, que se guardo antes de llegar aqui
	dec b			;842a
	jp nz,pinta_un_arbol_1		;842b   ; no: atras, a 0x8352
	ret			;842e   ; fin de pinta_un_arbol
pinta_un_arbol_7:
	call donde_cae_en_el_bufer		;842f   ; donde cae en el bufer
pinta_un_arbol_8:
	push bc			;8432   ; guarda BC: hace falta para otra cosa
	exx			;8433   ; cambia al otro juego de registros
	push hl			;8434   ; guarda HL, que saldra en BC
	exx			;8435   ; vuelve a los de antes
	push de			;8436   ; guarda DE, que saldra en BC
	ld (084c1h),sp		;8437   ; lo escribe dentro de la instruccion de 0x84C0
	di			;843b   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;843c
	ex de,hl			;843d   ; HL pasa a DE, y al reves
	ld a,c			;843e
pinta_un_arbol_9:
	ex af,af'			;843f   ; guarda A en el otro juego
	exx			;8440   ; cambia al otro juego de registros
	ld a,(de)			;8441   ; lee el byte que toca
	inc de			;8442   ; DE al byte siguiente, para la proxima
	cp 011h		;8443   ; 0x11?
	jr nz,pinta_un_arbol_10		;8445   ; no: adelante, a 0x8453
	inc hl			;8447   ; HL al byte siguiente, para la proxima
	exx			;8448   ; vuelve a los de antes
	ld bc,00009h		;8449   ; 9: para sumarlo
	add hl,bc			;844c   ; HL + 9: para sumarlo
	ex af,af'			;844d   ; recupera el A guardado
	dec a			;844e
	jr nz,pinta_un_arbol_9		;844f   ; no: atras, a 0x843F
	jr pinta_un_arbol_13		;8451   ; adelante, a 0x84B9
pinta_un_arbol_10:
	bit 0,a		;8453   ; bit 0 de A?
	jr z,pinta_un_arbol_11		;8455   ; no: adelante, a 0x8478
	and 0feh		;8457   ; A: solo los bits de 0xFE
	ld (hl),a			;8459   ; lo guarda donde apunta HL
	inc hl			;845a   ; HL al byte siguiente, que es el que toca
	exx			;845b   ; cambia al otro juego de registros
	pop bc			;845c   ; BC, con lo que habia en DE
	ld (hl),c			;845d
	inc hl			;845e   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;845f
	inc hl			;8460   ; HL al byte siguiente, que es el que toca
	pop bc			;8461   ; BC, con lo que habia en HL
	ld (hl),c			;8462
	inc hl			;8463   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8464
	inc hl			;8465   ; HL al byte siguiente, que es el que toca
	pop bc			;8466   ; BC otra vez, como en 0x8432
	ld (hl),c			;8467
	inc hl			;8468   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8469
	inc hl			;846a   ; HL al byte siguiente, que es el que toca
	pop bc			;846b   ; saca BC, que se guardo antes de llegar aqui
	ld (hl),c			;846c
	inc hl			;846d   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;846e
	inc hl			;846f   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8470
	inc hl			;8471   ; HL al byte siguiente, para la proxima
	ex af,af'			;8472   ; guarda A en el otro juego
	dec a			;8473
	jr nz,pinta_un_arbol_9		;8474   ; no: atras, a 0x843F
	jr pinta_un_arbol_13		;8476   ; adelante, a 0x84B9
pinta_un_arbol_11:
	cp 010h		;8478   ; 0x10?
	jr z,pinta_un_arbol_12		;847a   ; si: adelante, a 0x847D
	ld (hl),a			;847c   ; lo guarda donde apunta HL
pinta_un_arbol_12:
	inc hl			;847d   ; HL al byte siguiente, que es el que toca
	exx			;847e   ; vuelve a los de antes
	pop bc			;847f   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8480   ; lee el byte que toca
	and c			;8481
	or b			;8482
	ld (hl),a			;8483   ; lo guarda donde apunta HL
	inc hl			;8484   ; HL al byte siguiente, que es el que toca
	pop bc			;8485   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8486   ; lee el byte que toca
	and c			;8487
	or b			;8488
	ld (hl),a			;8489   ; lo guarda donde apunta HL
	inc hl			;848a   ; HL al byte siguiente, que es el que toca
	pop bc			;848b   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;848c   ; lee el byte que toca
	and c			;848d
	or b			;848e
	ld (hl),a			;848f   ; lo guarda donde apunta HL
	inc hl			;8490   ; HL al byte siguiente, que es el que toca
	pop bc			;8491   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8492   ; lee el byte que toca
	and c			;8493
	or b			;8494
	ld (hl),a			;8495   ; lo guarda donde apunta HL
	inc hl			;8496   ; HL al byte siguiente, que es el que toca
	pop bc			;8497   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8498   ; lee el byte que toca
	and c			;8499
	or b			;849a
	ld (hl),a			;849b   ; lo guarda donde apunta HL
	inc hl			;849c   ; HL al byte siguiente, que es el que toca
	pop bc			;849d   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;849e   ; lee el byte que toca
	and c			;849f
	or b			;84a0
	ld (hl),a			;84a1   ; lo guarda donde apunta HL
	inc hl			;84a2   ; HL al byte siguiente, que es el que toca
	pop bc			;84a3   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;84a4   ; lee el byte que toca
	and c			;84a5
	or b			;84a6
	ld (hl),a			;84a7   ; lo guarda donde apunta HL
	inc hl			;84a8   ; HL al byte siguiente, que es el que toca
	pop bc			;84a9   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;84aa   ; lee el byte que toca
	and c			;84ab
	or b			;84ac
	ld (hl),a			;84ad   ; lo guarda donde apunta HL
	inc hl			;84ae   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;84af   ; lee el byte que toca
	and c			;84b0
	or b			;84b1
	ld (hl),a			;84b2   ; lo guarda donde apunta HL
	inc hl			;84b3   ; HL al byte siguiente, para la proxima
	ex af,af'			;84b4   ; recupera el A guardado
	dec a			;84b5
	jp nz,pinta_un_arbol_9		;84b6   ; no: atras, a 0x843F
pinta_un_arbol_13:
	ld (084beh),sp		;84b9   ; lo escribe dentro de la instruccion de 0x84BD
	ld hl,05053h		;84bd   ; el numero se escribe aqui desde 0x84B9
	ld sp,0003fh		;84c0   ; el numero se escribe aqui desde 0x8437
	ei			;84c3   ; vuelven las interrupciones
	pop de			;84c4   ; saca DE, que se guardo antes de llegar aqui
	ld bc,00070h		;84c5   ; 112: para sumarlo
	ex de,hl			;84c8   ; HL pasa a DE, y al reves
	add hl,bc			;84c9   ; HL + 112: para sumarlo
	ex de,hl			;84ca   ; HL pasa a DE, y al reves
	exx			;84cb   ; cambia al otro juego de registros
	pop hl			;84cc   ; saca HL, que se guardo antes de llegar aqui
	ld bc,0000eh		;84cd   ; 14: para sumarlo
	add hl,bc			;84d0   ; HL + 14: para sumarlo
	exx			;84d1   ; vuelve a los de antes
	pop bc			;84d2   ; saca BC, que se guardo antes de llegar aqui
	dec b			;84d3
	jp nz,pinta_un_arbol_8		;84d4   ; no: atras, a 0x8432
	ret			;84d7   ; fin de pinta_un_arbol
pinta_una_figura_del_reves:		; Pinta una figura del reves
	bit 0,b		;84d8   ; bit 0 de B?
	jp z,pinta_una_figura_del_reves_7		;84da   ; no: adelante, a 0x85A9: donde cae en el bufer
	call recorta_por_arriba		;84dd   ; recorta por arriba
pinta_una_figura_del_reves_1:
	push bc			;84e0   ; guarda BC, que saldra en DE
	exx			;84e1   ; cambia al otro juego de registros
	push hl			;84e2   ; guarda HL, que saldra en DE
	exx			;84e3   ; vuelve a los de antes
	push de			;84e4   ; guarda DE: hace falta para otra cosa
	ld (08590h),sp		;84e5   ; lo escribe dentro de la instruccion de 0x858F
	di			;84e9   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;84ea
	ex de,hl			;84eb   ; HL pasa a DE, y al reves
	ld a,c			;84ec
pinta_una_figura_del_reves_2:
	ex af,af'			;84ed   ; guarda A en el otro juego
	exx			;84ee   ; cambia al otro juego de registros
	ld a,(de)			;84ef   ; lee el byte que toca
	inc de			;84f0   ; DE al byte siguiente, para la proxima
	cp 011h		;84f1   ; 0x11?
	jr nz,pinta_una_figura_del_reves_3		;84f3   ; no: adelante, a 0x8502
	inc hl			;84f5   ; HL al byte siguiente, para la proxima
	exx			;84f6   ; vuelve a los de antes
	ld bc,00007h		;84f7   ; 7: para sumarlo
	add hl,bc			;84fa   ; HL + 7: para sumarlo
	ex af,af'			;84fb   ; recupera el A guardado
	dec a			;84fc
	jr nz,pinta_una_figura_del_reves_2		;84fd   ; no: atras, a 0x84ED
	jp pinta_una_figura_del_reves_6		;84ff   ; adelante, a 0x8588
pinta_una_figura_del_reves_3:
	bit 0,a		;8502   ; bit 0 de A?
	jr z,pinta_una_figura_del_reves_4		;8504   ; no: adelante, a 0x8533
	and 0feh		;8506   ; A: solo los bits de 0xFE
	ld (hl),a			;8508   ; lo guarda donde apunta HL
	inc hl			;8509   ; HL al byte siguiente, para la proxima
	exx			;850a   ; cambia al otro juego de registros
	ld b,018h		;850b
	pop de			;850d   ; DE otra vez, como en 0x84E4
	ld c,e			;850e
	ld a,(bc)			;850f
	ld (hl),a			;8510   ; lo guarda donde apunta HL
	ld c,d			;8511
	inc hl			;8512   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8513
	ld (hl),a			;8514   ; lo guarda donde apunta HL
	inc hl			;8515   ; HL al byte siguiente, para la proxima
	pop de			;8516   ; DE, con lo que habia en HL
	ld c,e			;8517
	ld a,(bc)			;8518
	ld (hl),a			;8519   ; lo guarda donde apunta HL
	ld c,d			;851a
	inc hl			;851b   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;851c
	ld (hl),a			;851d   ; lo guarda donde apunta HL
	inc hl			;851e   ; HL al byte siguiente, para la proxima
	pop de			;851f   ; DE, con lo que habia en BC
	ld c,e			;8520
	ld a,(bc)			;8521
	ld (hl),a			;8522   ; lo guarda donde apunta HL
	ld c,d			;8523
	inc hl			;8524   ; HL al byte siguiente, que es el que toca
	ld a,(bc)			;8525
	ld (hl),a			;8526   ; lo guarda donde apunta HL
	inc hl			;8527   ; HL al byte siguiente, para la proxima
	pop de			;8528   ; saca DE, que se guardo antes de llegar aqui
	ld c,e			;8529
	ld a,(bc)			;852a
	ld (hl),a			;852b   ; lo guarda donde apunta HL
	inc hl			;852c   ; HL al byte siguiente, para la proxima
	ex af,af'			;852d   ; guarda A en el otro juego
	dec a			;852e
	jr nz,pinta_una_figura_del_reves_2		;852f   ; no: atras, a 0x84ED
	jr pinta_una_figura_del_reves_6		;8531   ; adelante, a 0x8588
pinta_una_figura_del_reves_4:
	cp 010h		;8533   ; 0x10?
	jr z,pinta_una_figura_del_reves_5		;8535   ; si: adelante, a 0x8538
	ld (hl),a			;8537   ; lo guarda donde apunta HL
pinta_una_figura_del_reves_5:
	inc hl			;8538   ; HL al byte siguiente, para la proxima
	exx			;8539   ; vuelve a los de antes
	ld b,018h		;853a
	pop de			;853c   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;853d
	ld a,(bc)			;853e
	ld d,a			;853f
	ld c,e			;8540
	ld a,(bc)			;8541
	and (hl)			;8542
	or d			;8543
	ld (hl),a			;8544   ; lo guarda donde apunta HL
	inc hl			;8545   ; HL al byte siguiente, para la proxima
	pop de			;8546   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8547
	ld a,(bc)			;8548
	ld d,a			;8549
	ld c,e			;854a
	ld a,(bc)			;854b
	and (hl)			;854c
	or d			;854d
	ld (hl),a			;854e   ; lo guarda donde apunta HL
	inc hl			;854f   ; HL al byte siguiente, para la proxima
	pop de			;8550   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8551
	ld a,(bc)			;8552
	ld d,a			;8553
	ld c,e			;8554
	ld a,(bc)			;8555
	and (hl)			;8556
	or d			;8557
	ld (hl),a			;8558   ; lo guarda donde apunta HL
	inc hl			;8559   ; HL al byte siguiente, para la proxima
	pop de			;855a   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;855b
	ld a,(bc)			;855c
	ld d,a			;855d
	ld c,e			;855e
	ld a,(bc)			;855f
	and (hl)			;8560
	or d			;8561
	ld (hl),a			;8562   ; lo guarda donde apunta HL
	inc hl			;8563   ; HL al byte siguiente, para la proxima
	pop de			;8564   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8565
	ld a,(bc)			;8566
	ld d,a			;8567
	ld c,e			;8568
	ld a,(bc)			;8569
	and (hl)			;856a
	or d			;856b
	ld (hl),a			;856c   ; lo guarda donde apunta HL
	inc hl			;856d   ; HL al byte siguiente, para la proxima
	pop de			;856e   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;856f
	ld a,(bc)			;8570
	ld d,a			;8571
	ld c,e			;8572
	ld a,(bc)			;8573
	and (hl)			;8574
	or d			;8575
	ld (hl),a			;8576   ; lo guarda donde apunta HL
	inc hl			;8577   ; HL al byte siguiente, para la proxima
	pop de			;8578   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8579
	ld a,(bc)			;857a
	ld d,a			;857b
	ld c,e			;857c
	ld a,(bc)			;857d
	and (hl)			;857e
	or d			;857f
	ld (hl),a			;8580   ; lo guarda donde apunta HL
	inc hl			;8581   ; HL al byte siguiente, para la proxima
	pop de			;8582   ; saca DE, que se guardo antes de llegar aqui
	ex af,af'			;8583   ; recupera el A guardado
	dec a			;8584
	jp nz,pinta_una_figura_del_reves_2		;8585   ; no: atras, a 0x84ED
pinta_una_figura_del_reves_6:
	ld (0858dh),sp		;8588   ; lo escribe dentro de la instruccion de 0x858C
	ld hl,05053h		;858c   ; el numero se escribe aqui desde 0x8588
	ld sp,0003fh		;858f   ; el numero se escribe aqui desde 0x84E5
	ei			;8592   ; vuelven las interrupciones
	pop de			;8593   ; saca DE, que se guardo antes de llegar aqui
	ex de,hl			;8594   ; HL pasa a DE, y al reves
	ld bc,00070h		;8595   ; 112: para restarlo
	sbc hl,bc		;8598   ; HL - 112: para restarlo
	ex de,hl			;859a   ; HL pasa a DE, y al reves
	exx			;859b   ; cambia al otro juego de registros
	pop hl			;859c   ; saca HL, que se guardo antes de llegar aqui
	ld bc,0000eh		;859d   ; 14: para restarlo
	sbc hl,bc		;85a0   ; HL - 14: para restarlo
	exx			;85a2   ; vuelve a los de antes
	pop bc			;85a3   ; saca BC, que se guardo antes de llegar aqui
	dec b			;85a4
	jp nz,pinta_una_figura_del_reves_1		;85a5   ; no: atras, a 0x84E0
	ret			;85a8   ; fin de pinta_una_figura_del_reves
pinta_una_figura_del_reves_7:
	call donde_cae_en_el_bufer		;85a9   ; donde cae en el bufer
pinta_una_figura_del_reves_8:
	push bc			;85ac   ; guarda BC: hace falta para otra cosa
	exx			;85ad   ; cambia al otro juego de registros
	push hl			;85ae   ; guarda HL, que saldra en BC
	exx			;85af   ; vuelve a los de antes
	push de			;85b0   ; guarda DE, que saldra en BC
	ld (0862dh),sp		;85b1   ; lo escribe dentro de la instruccion de 0x862C
	di			;85b5   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;85b6
	ex de,hl			;85b7   ; HL pasa a DE, y al reves
	ld a,c			;85b8
pinta_una_figura_del_reves_9:
	ex af,af'			;85b9   ; guarda A en el otro juego
	exx			;85ba   ; cambia al otro juego de registros
	ld a,(de)			;85bb   ; lee el byte que toca
	inc de			;85bc   ; DE al byte siguiente, para la proxima
	cp 011h		;85bd   ; 0x11?
	jr nz,pinta_una_figura_del_reves_10		;85bf   ; no: adelante, a 0x85CD
	inc hl			;85c1   ; HL al byte siguiente, para la proxima
	exx			;85c2   ; vuelve a los de antes
	ld bc,00007h		;85c3   ; 7: para sumarlo
	add hl,bc			;85c6   ; HL + 7: para sumarlo
	ex af,af'			;85c7   ; recupera el A guardado
	dec a			;85c8
	jr nz,pinta_una_figura_del_reves_9		;85c9   ; no: atras, a 0x85B9
	jr pinta_una_figura_del_reves_13		;85cb   ; adelante, a 0x8625
pinta_una_figura_del_reves_10:
	bit 0,a		;85cd   ; bit 0 de A?
	jr z,pinta_una_figura_del_reves_11		;85cf   ; no: adelante, a 0x85EE
	and 0feh		;85d1   ; A: solo los bits de 0xFE
	ld (hl),a			;85d3   ; lo guarda donde apunta HL
	inc hl			;85d4   ; HL al byte siguiente, que es el que toca
	exx			;85d5   ; cambia al otro juego de registros
	pop bc			;85d6   ; BC, con lo que habia en DE
	ld (hl),c			;85d7
	inc hl			;85d8   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;85d9
	inc hl			;85da   ; HL al byte siguiente, que es el que toca
	pop bc			;85db   ; BC, con lo que habia en HL
	ld (hl),c			;85dc
	inc hl			;85dd   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;85de
	inc hl			;85df   ; HL al byte siguiente, que es el que toca
	pop bc			;85e0   ; BC otra vez, como en 0x85AC
	ld (hl),c			;85e1
	inc hl			;85e2   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;85e3
	inc hl			;85e4   ; HL al byte siguiente, que es el que toca
	pop bc			;85e5   ; saca BC, que se guardo antes de llegar aqui
	ld (hl),c			;85e6
	inc hl			;85e7   ; HL al byte siguiente, para la proxima
	ex af,af'			;85e8   ; guarda A en el otro juego
	dec a			;85e9
	jr nz,pinta_una_figura_del_reves_9		;85ea   ; no: atras, a 0x85B9
	jr pinta_una_figura_del_reves_13		;85ec   ; adelante, a 0x8625
pinta_una_figura_del_reves_11:
	cp 010h		;85ee   ; 0x10?
	jr z,pinta_una_figura_del_reves_12		;85f0   ; si: adelante, a 0x85F3
	ld (hl),a			;85f2   ; lo guarda donde apunta HL
pinta_una_figura_del_reves_12:
	inc hl			;85f3   ; HL al byte siguiente, que es el que toca
	exx			;85f4   ; vuelve a los de antes
	pop bc			;85f5   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;85f6   ; lee el byte que toca
	and c			;85f7
	or b			;85f8
	ld (hl),a			;85f9   ; lo guarda donde apunta HL
	inc hl			;85fa   ; HL al byte siguiente, que es el que toca
	pop bc			;85fb   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;85fc   ; lee el byte que toca
	and c			;85fd
	or b			;85fe
	ld (hl),a			;85ff   ; lo guarda donde apunta HL
	inc hl			;8600   ; HL al byte siguiente, que es el que toca
	pop bc			;8601   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8602   ; lee el byte que toca
	and c			;8603
	or b			;8604
	ld (hl),a			;8605   ; lo guarda donde apunta HL
	inc hl			;8606   ; HL al byte siguiente, que es el que toca
	pop bc			;8607   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8608   ; lee el byte que toca
	and c			;8609
	or b			;860a
	ld (hl),a			;860b   ; lo guarda donde apunta HL
	inc hl			;860c   ; HL al byte siguiente, que es el que toca
	pop bc			;860d   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;860e   ; lee el byte que toca
	and c			;860f
	or b			;8610
	ld (hl),a			;8611   ; lo guarda donde apunta HL
	inc hl			;8612   ; HL al byte siguiente, que es el que toca
	pop bc			;8613   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8614   ; lee el byte que toca
	and c			;8615
	or b			;8616
	ld (hl),a			;8617   ; lo guarda donde apunta HL
	inc hl			;8618   ; HL al byte siguiente, que es el que toca
	pop bc			;8619   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;861a   ; lee el byte que toca
	and c			;861b
	or b			;861c
	ld (hl),a			;861d   ; lo guarda donde apunta HL
	inc hl			;861e   ; HL al byte siguiente, para la proxima
	pop bc			;861f   ; saca BC, que se guardo antes de llegar aqui
	ex af,af'			;8620   ; recupera el A guardado
	dec a			;8621
	jp nz,pinta_una_figura_del_reves_9		;8622   ; no: atras, a 0x85B9
pinta_una_figura_del_reves_13:
	ld (0862ah),sp		;8625   ; lo escribe dentro de la instruccion de 0x8629
	ld hl,05053h		;8629   ; el numero se escribe aqui desde 0x8625
	ld sp,0003fh		;862c   ; el numero se escribe aqui desde 0x85B1
	ei			;862f   ; vuelven las interrupciones
	pop de			;8630   ; saca DE, que se guardo antes de llegar aqui
	ld bc,00070h		;8631   ; 112: para sumarlo
	ex de,hl			;8634   ; HL pasa a DE, y al reves
	add hl,bc			;8635   ; HL + 112: para sumarlo
	ex de,hl			;8636   ; HL pasa a DE, y al reves
	exx			;8637   ; cambia al otro juego de registros
	pop hl			;8638   ; saca HL, que se guardo antes de llegar aqui
	ld bc,0000eh		;8639   ; 14: para sumarlo
	add hl,bc			;863c   ; HL + 14: para sumarlo
	exx			;863d   ; vuelve a los de antes
	pop bc			;863e   ; saca BC, que se guardo antes de llegar aqui
	dec b			;863f
	jp nz,pinta_una_figura_del_reves_8		;8640   ; no: atras, a 0x85AC
	ret			;8643   ; fin de pinta_una_figura_del_reves
donde_cae_en_el_bufer:		; Donde cae en el bufer
	ex af,af'			;8644   ; guarda A en el otro juego
	ld a,e			;8645
	push de			;8646   ; guarda DE: hace falta para otra cosa
	ld l,a			;8647
	ld h,000h		;8648   ; H a cero, para multiplicar solo L
	ld e,l			;864a
	ld d,h			;864b   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;864c   ; HL x 2, y ya esta
	add hl,de			;864d   ; HL + DE
	add hl,hl			;864e   ; HL x 2, y ya esta
	add hl,de			;864f   ; HL + DE
	add hl,hl			;8650   ; HL x 2, y ya esta
	pop de			;8651   ; DE otra vez, como en 0x8646
	ld a,d			;8652
	and 007h		;8653   ; A: solo los bits de 7
	ld e,d			;8655
	srl e		;8656   ; E: entre 2
	srl e		;8658   ; E: entre 2
	srl e		;865a   ; E: entre 2
	ld d,000h		;865c   ; D a cero: solo cuenta E
	add hl,de			;865e   ; HL + DE
	ex de,hl			;865f   ; HL pasa a DE, y al reves
	ld hl,014c8h		;8660   ; el bufer de puntos
	add hl,de			;8663   ; el bufer de puntos + DE
	push hl			;8664   ; guarda HL, que saldra en DE
	exx			;8665   ; cambia al otro juego de registros
	pop de			;8666   ; DE, con lo que habia en HL
	cp 004h		;8667   ; 4?
	jr c,donde_cae_en_el_bufer_1		;8669   ; si: adelante, a 0x866C
	inc de			;866b   ; DE al byte siguiente, para la proxima
donde_cae_en_el_bufer_1:
	exx			;866c   ; vuelve a los de antes
	ex de,hl			;866d   ; HL pasa a DE, y al reves
	add hl,hl			;866e   ; HL x 2, y quedan 2
	add hl,hl			;866f   ; HL x 2, y quedan 1
	add hl,hl			;8670   ; HL x 2, y ya esta
	ld e,a			;8671
	ld d,000h		;8672   ; D a cero: solo cuenta E
	add hl,de			;8674   ; HL + DE
	ld de,008e6h		;8675   ; 2278: para sumarlo
	add hl,de			;8678   ; HL + 2278: para sumarlo
	ex de,hl			;8679   ; HL pasa a DE, y al reves
	ex af,af'			;867a   ; recupera el A guardado
	ld l,a			;867b
	ld h,000h		;867c   ; H a cero, para multiplicar solo L
	add hl,hl			;867e   ; HL x 2, y quedan 1
	add hl,hl			;867f   ; HL x 2, y ya esta
	ld bc,01900h		;8680   ; la lista de figuras
	add hl,bc			;8683   ; HL + la lista de figuras
	ld b,(hl)			;8684   ; B, de la lista de figuras
	inc hl			;8685   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8686   ; C, de la lista de figuras
	inc hl			;8687   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8688   ; lee el byte que toca
	inc hl			;8689   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;868a   ; H, de la lista de figuras
	ld l,a			;868b   ; la lista de figuras, a L
	push hl			;868c   ; guarda HL: el bucle lo gasta
	push hl			;868d   ; guarda HL: el bucle lo gasta
	push bc			;868e   ; guarda BC: hace falta para otra cosa
	exx			;868f   ; cambia al otro juego de registros
	pop bc			;8690   ; BC otra vez, como en 0x868E
	xor a			;8691   ; A a cero, y sin acarreo
donde_cae_en_el_bufer_2:
	add a,c			;8692
	djnz donde_cae_en_el_bufer_2		;8693   ; repite desde 0x8692, B vueltas
	ld c,a			;8695
	pop hl			;8696   ; HL otra vez, como en 0x868D
	add hl,bc			;8697   ; HL + BC
	ex (sp),hl			;8698
	ex de,hl			;8699   ; HL pasa a DE, y al reves
	exx			;869a   ; vuelve a los de antes
	pop hl			;869b   ; HL otra vez, como en 0x868C
	ret			;869c   ; fin de donde_cae_en_el_bufer
recorta_por_arriba:		; Recorta por arriba
	call donde_cae_en_el_bufer		;869d   ; donde cae en el bufer
	ld a,b			;86a0
	dec a			;86a1
	push hl			;86a2   ; guarda HL: hace falta para otra cosa
	push de			;86a3   ; guarda DE: hace falta para otra cosa
	ld l,a			;86a4
	ld h,000h		;86a5   ; H a cero, para multiplicar solo L
	ld e,l			;86a7
	ld d,h			;86a8   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;86a9   ; HL x 2, y ya esta
	add hl,de			;86aa   ; HL + DE
	add hl,hl			;86ab   ; HL x 2, y ya esta
	add hl,de			;86ac   ; HL + DE
	add hl,hl			;86ad   ; HL x 2, y ya esta
	pop de			;86ae   ; DE otra vez, como en 0x86A3
	push hl			;86af   ; guarda HL, que saldra en BC
	exx			;86b0   ; cambia al otro juego de registros
	pop bc			;86b1   ; BC, con lo que habia en HL
	add hl,bc			;86b2   ; HL + BC
	exx			;86b3   ; vuelve a los de antes
	add hl,hl			;86b4   ; x 8: BC, con lo que habia en HL
	add hl,hl			;86b5   ; x 8: BC, con lo que habia en HL
	add hl,hl			;86b6   ; x 8: BC, con lo que habia en HL
	add hl,de			;86b7   ; HL + DE
	ex de,hl			;86b8   ; HL pasa a DE, y al reves
	pop hl			;86b9   ; HL otra vez, como en 0x86A2
	ret			;86ba   ; fin de recorta_por_arriba
mueve_la_barra_de_energia:		; Mueve la barra de energia
	ld hl,0c302h		;86bb   ; la energia
	ld a,(hl)			;86be   ; lee la energia
	inc hl			;86bf   ; HL al byte siguiente de la energia
	ld b,(hl)			;86c0   ; B, de la energia
	sub b			;86c1   ; la energia - la energia
	ret z			;86c2   ; sale de mueve_la_barra_de_energia si es cero
	jr c,mueve_la_barra_de_energia_1		;86c3   ; si: adelante, a 0x86CD
	cp 005h		;86c5   ; la energia - la energia: 5?
	jr c,mueve_la_barra_de_energia_2		;86c7   ; si: adelante, a 0x86D3
	ld a,004h		;86c9
	jr mueve_la_barra_de_energia_2		;86cb   ; adelante, a 0x86D3
mueve_la_barra_de_energia_1:
	cp 0fch		;86cd   ; la energia - la energia: 0xFC?
	jr nc,mueve_la_barra_de_energia_2		;86cf   ; no: adelante, a 0x86D3
	ld a,0fch		;86d1   ; 0xFC, para guardarlo en la energia
mueve_la_barra_de_energia_2:
	add a,b			;86d3   ; 0xFC, para guardarlo en la energia + la energia
	ld (hl),a			;86d4   ; lo guarda en la energia
	cp 03fh		;86d5   ; 0xFC + la energia: 0x3F?
	jr c,mueve_la_barra_de_energia_3		;86d7   ; si: adelante, a 0x86DB
	ld a,03fh		;86d9
mueve_la_barra_de_energia_3:
	di			;86db   ; sin interrupciones: va a usar la pila o el VDP
	push af			;86dc   ; guarda A y banderas: hace falta para otra cosa
	ld de,09a0ah		;86dd
	call 0c600h		;86e0
	pop af			;86e3   ; A y banderas otra vez, como en 0x86DC
	ld c,a			;86e4
	srl a		;86e5   ; entre 8: A y banderas otra vez, como
	srl a		;86e7   ; entre 8: A y banderas otra vez, como
	srl a		;86e9   ; entre 8: A y banderas otra vez, como
	ld b,a			;86eb
	jr z,mueve_la_barra_de_energia_5		;86ec   ; si: adelante, a 0x8709: mascaras de borde
	ld a,0ffh		;86ee
mueve_la_barra_de_energia_4:
	ex de,hl			;86f0   ; HL pasa a DE, y al reves
	ld e,a			;86f1
	call 0c453h		;86f2
	ld a,e			;86f5
	out (098h),a		;86f6   ; a la VRAM
	nop			;86f8
	nop			;86f9
	nop			;86fa
	out (098h),a		;86fb   ; a la VRAM
	nop			;86fd
	nop			;86fe
	nop			;86ff
	out (098h),a		;8700   ; a la VRAM
	ld de,00040h		;8702   ; 64: para sumarlo
	add hl,de			;8705   ; HL + 64: para sumarlo
	ex de,hl			;8706   ; HL pasa a DE, y al reves
	djnz mueve_la_barra_de_energia_4		;8707   ; repite desde 0x86F0, B vueltas: a la VRAM
mueve_la_barra_de_energia_5:
	ld a,c			;8709
	and 007h		;870a   ; A: solo los bits de 7
	jr z,mueve_la_barra_de_energia_6		;870c   ; si: adelante, a 0x872D
	ld hl,08756h		;870e   ; mascaras de borde
	push bc			;8711   ; guarda BC: hace falta para otra cosa
	ld c,a			;8712
	add hl,bc			;8713   ; mascaras de borde + BC
	ld a,(hl)			;8714   ; lee mascaras de borde
	ex de,hl			;8715   ; HL pasa a DE: mascaras de borde
	ld e,a			;8716   ; mascaras de borde, a E
	call 0c453h		;8717
	ld a,e			;871a
	out (098h),a		;871b   ; a la VRAM
	nop			;871d
	nop			;871e
	nop			;871f
	out (098h),a		;8720   ; a la VRAM
	nop			;8722
	nop			;8723
	nop			;8724
	out (098h),a		;8725   ; a la VRAM
	ld de,00040h		;8727   ; 64: para sumarlo
	add hl,de			;872a   ; HL + 64: para sumarlo
	ex de,hl			;872b   ; HL pasa a DE, y al reves
	pop bc			;872c   ; BC otra vez, como en 0x8711
mueve_la_barra_de_energia_6:
	ld a,03fh		;872d   ; 0x3F menos C
	sub c			;872f   ; 0x3F menos C - C
	srl a		;8730   ; A: entre 2
	srl a		;8732   ; A: entre 2
	srl a		;8734   ; A: entre 2
	jr z,mueve_la_barra_de_energia_8		;8736   ; si: adelante, a 0x8754
	ld b,a			;8738
	ld a,000h		;8739
mueve_la_barra_de_energia_7:
	ex de,hl			;873b   ; HL pasa a DE, y al reves
	ld e,a			;873c
	call 0c453h		;873d
	ld a,e			;8740
	out (098h),a		;8741   ; a la VRAM
	nop			;8743
	nop			;8744
	nop			;8745
	out (098h),a		;8746   ; a la VRAM
	nop			;8748
	nop			;8749
	nop			;874a
	out (098h),a		;874b   ; a la VRAM
	ld de,00040h		;874d   ; 64: para sumarlo
	add hl,de			;8750   ; HL + 64: para sumarlo
	ex de,hl			;8751   ; HL pasa a DE, y al reves
	djnz mueve_la_barra_de_energia_7		;8752   ; repite desde 0x873B, B vueltas: a la VRAM
mueve_la_barra_de_energia_8:
	ei			;8754   ; vuelven las interrupciones
	ret			;8755   ; fin de mueve_la_barra_de_energia

; ----------------------------------------------------------------------
; DATOS mascaras_de_borde: Mascaras de borde
;   0x8756..0x875e  (8 bytes)
DATA_mascaras_de_borde:
	defb 000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 8756  ........

; ======================================================================
; CODIGO 0x875e..0x879d  (63 bytes)
; ======================================================================


cuenta_las_vidas:		; De una en una
	ld hl,0c306h		;875e   ; las vidas
	ld a,(hl)			;8761   ; lee las vidas
	sub 001h		;8762   ; las vidas - 1
	adc a,000h		;8764   ; las vidas + 0, con el acarreo
	inc hl			;8766   ; HL al byte siguiente de las vidas
	ld b,(hl)			;8767   ; B, de las vidas
	cp b			;8768   ; las vidas, contra las vidas
	ret z			;8769   ; sale de cuenta_las_vidas si es igual
	jr c,cuenta_las_vidas_1		;876a   ; si: adelante, a 0x876E
	inc b			;876c   ; las vidas + 1
	inc b			;876d   ; las vidas + 1
cuenta_las_vidas_1:
	dec b			;876e   ; las vidas - 1
	ld (hl),b			;876f   ; guarda las vidas en las vidas
	ld a,004h		;8770   ; 4, a comparar con las vidas
	cp b			;8772   ; 4, a comparar con las vidas, contra las vidas
	jr nc,cuenta_las_vidas_2		;8773   ; no: adelante, a 0x8776
	ld b,a			;8775   ; 4, a comparar con las vidas, a B
cuenta_las_vidas_2:
	di			;8776   ; sin interrupciones mientras: dieciseis bytes por calavera
	push bc			;8777   ; guarda BC: hace falta para otra cosa (dieciseis bytes por calavera)
	ld de,0b001h		;8778
	call 0c600h		;877b
	pop bc			;877e   ; BC otra vez: dieciseis bytes por calavera
	ld a,b			;877f
	add a,a			;8780   ; dieciseis bytes por calavera
	add a,a			;8781   ; dieciseis bytes por calavera
	add a,a			;8782   ; dieciseis bytes por calavera
	add a,a			;8783   ; dieciseis bytes por calavera
	ld c,a			;8784
	ld b,000h		;8785   ; B a cero: solo cuenta C
	ld hl,0879dh		;8787   ; cuatro dibujos
	add hl,bc			;878a   ; cuatro dibujos + BC
	ex de,hl			;878b   ; HL pasa a DE: cuatro dibujos
	call 0c453h		;878c
	ex de,hl			;878f   ; HL pasa a DE, y al reves
	ld a,010h		;8790
	ld c,098h		;8792
cuenta_las_vidas_3:
	outi		;8794
	nop			;8796
	nop			;8797
	dec a			;8798
	jr nz,cuenta_las_vidas_3		;8799   ; no: atras, a 0x8794
	ei			;879b   ; vuelven las interrupciones
	ret			;879c   ; fin de cuenta_las_vidas

; ----------------------------------------------------------------------
; DATOS calaveras_de_las_vidas: Cuatro dibujos
;   0x879d..0x87dd  (64 bytes)
DATA_calaveras_de_las_vidas:
	defb 0ffh,0abh,003h,000h,03ch,066h,042h,042h,042h,0e7h,0e7h,0e7h,07eh,03ch,000h,000h	; 879d  ....<fBBB...~<..
	defb 0ffh,0abh,003h,000h,018h,03ch,008h,008h,008h,01ch,01ch,01ch,01ch,03ch,000h,000h	; 87ad  .....<.......<..
	defb 0ffh,0abh,003h,000h,01ch,026h,044h,004h,008h,038h,070h,0e0h,0feh,0feh,000h,000h	; 87bd  .....&D..8p.....
	defb 0ffh,0abh,003h,000h,07eh,046h,00ch,008h,01ch,00eh,047h,0c7h,0feh,03ch,000h,000h	; 87cd  ....~F....G..<..

; ======================================================================
; CODIGO 0x87dd..0x8853  (118 bytes)
; ======================================================================


mueve_la_barra_de_los_disparos:		; Mueve la barra de los disparos
	ld hl,0c304h		;87dd   ; los disparos que quedan
	ld a,(hl)			;87e0   ; lee los disparos que quedan
	srl a		;87e1   ; entre 8: los disparos que quedan
	srl a		;87e3   ; entre 8: los disparos que quedan
	srl a		;87e5   ; entre 8: los disparos que quedan
	inc hl			;87e7   ; HL al byte siguiente de los disparos que quedan
	ld b,(hl)			;87e8   ; B, de los disparos que quedan
	sub b			;87e9   ; los disparos que quedan - los disparos que quedan
	ret z			;87ea   ; sale de mueve_la_barra_de_los_disparos si es cero
	dec b			;87eb   ; los disparos que quedan - 1
	jr c,mueve_la_barra_de_los_disparos_1		;87ec   ; si: adelante, a 0x87F0
	inc b			;87ee   ; los disparos que quedan + 1
	inc b			;87ef   ; los disparos que quedan + 1
mueve_la_barra_de_los_disparos_1:
	ld a,b			;87f0   ; los disparos que quedan, a A
	ld (hl),a			;87f1   ; lo guarda en los disparos que quedan
	cp 060h		;87f2   ; los disparos que quedan: 0x60?
	jr c,mueve_la_barra_de_los_disparos_2		;87f4   ; si: adelante, a 0x87F8
	ld a,060h		;87f6
mueve_la_barra_de_los_disparos_2:
	di			;87f8   ; sin interrupciones mientras: pinta un cargador
	push af			;87f9   ; guarda A y banderas: hace falta para otra cosa (pinta un cargador)
	ld de,09313h		;87fa
	call 0c600h		;87fd
	pop af			;8800   ; A y banderas otra vez: pinta un cargador
	push af			;8801   ; guarda A y banderas mientras llama a pinta_un_cargador
	call pinta_un_cargador		;8802   ; pinta un cargador
	pop af			;8805   ; A y banderas otra vez, como en 0x8801
	sub 004h		;8806   ; A - 4
	jr nc,mueve_la_barra_de_los_disparos_3		;8808   ; no: adelante, a 0x880B: pinta un cargador
	xor a			;880a   ; A a cero, para pinta un cargador
mueve_la_barra_de_los_disparos_3:
	push af			;880b   ; guarda A y banderas mientras llama a pinta_un_cargador
	call pinta_un_cargador		;880c   ; pinta un cargador
	pop af			;880f   ; A y banderas otra vez, como en 0x880B
	sub 004h		;8810   ; A - 4
	jr nc,pinta_un_cargador		;8812   ; no: pinta un cargador
	xor a			;8814   ; A a cero, y sin acarreo
pinta_un_cargador:		; Pinta un cargador
	cp 005h		;8815   ; 5?
	jr c,pinta_un_cargador_1		;8817   ; si: adelante, a 0x881B: cuarenta y ocho bytes por dibujo
	ld a,004h		;8819
pinta_un_cargador_1:
	ld c,a			;881b
	add a,a			;881c   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,c			;881d
	add a,a			;881e   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;881f   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8820   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8821   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	ld hl,08853h		;8822   ; los dibujos de la barra
	ld b,000h		;8825   ; 0 vueltas
	ld c,a			;8827
	add hl,bc			;8828   ; los dibujos de la barra + BC
	ex de,hl			;8829   ; HL pasa a DE: los dibujos de la barra
	call 0c453h		;882a
	ex de,hl			;882d   ; HL pasa a DE, y al reves
	push hl			;882e   ; guarda HL: el bucle lo gasta
	ld c,098h		;882f
	ld b,030h		;8831   ; 48 vueltas
pinta_un_cargador_2:
	outi		;8833
	inc hl			;8835   ; HL al byte siguiente, para la proxima
	djnz pinta_un_cargador_2		;8836   ; repite desde 0x8833, 48 vueltas
	ex de,hl			;8838   ; HL pasa a DE, y al reves
	ld bc,00040h		;8839   ; 64: para sumarlo
	add hl,bc			;883c   ; HL + 64: para sumarlo
	call 0c453h		;883d
	ex de,hl			;8840   ; HL pasa a DE, y al reves
	pop hl			;8841   ; HL otra vez: 48 vueltas
	inc hl			;8842   ; HL al byte siguiente, para la proxima
	ld c,098h		;8843
	ld b,030h		;8845   ; 48 vueltas
pinta_un_cargador_3:
	outi		;8847
	inc hl			;8849   ; HL al byte siguiente, para la proxima
	djnz pinta_un_cargador_3		;884a   ; repite desde 0x8847, 48 vueltas
	ld hl,00040h		;884c   ; 0x0040: a lo que se suma
	add hl,de			;884f   ; 0x0040: a lo que se suma + DE
	ex de,hl			;8850   ; HL pasa a DE, y al reves
	ei			;8851   ; vuelven las interrupciones
	ret			;8852   ; fin de pinta_un_cargador

; ----------------------------------------------------------------------
; DATOS cargadores: Los dibujos de la barra
;   0x8853..0x8943  (240 bytes)
DATA_cargadores:
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,004h,002h,004h,006h,004h	; 8853  .....D..........
	defb 006h,004h,006h,004h,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 8863  ......8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8873  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,074h,002h,014h,006h,004h	; 8883  .....D.....t....
	defb 006h,004h,006h,004h,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 8893  ......8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88a3  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,002h,004h,003h,074h,006h,004h	; 88b3  .....D.......t..
	defb 007h,064h,006h,03ch,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 88c3  .d.<..8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88d3  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,074h,002h,014h,006h,004h	; 88e3  .....D.....t....
	defb 007h,07ch,006h,014h,00dh,004h,038h,074h,050h,01ch,058h,008h,02ch,018h,017h,030h	; 88f3  .|....8tP.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8903  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,002h,004h,003h,074h,006h,004h	; 8913  .....D.......t..
	defb 007h,064h,006h,03ch,00dh,004h,038h,064h,054h,07ch,059h,088h,02dh,0d8h,017h,030h	; 8923  .d.<..8dT|Y.-..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8933  ...@............

; ======================================================================
; CODIGO 0x8943..0x897b  (56 bytes)
; ======================================================================


apaga_la_pantalla:		; Apaga la pantalla
	call 0b72fh		;8943
	ei			;8946   ; vuelven las interrupciones
	ld hl,014c8h		;8947   ; el bufer de puntos
	ld bc,0016ch		;894a
apaga_la_pantalla_1:
	ld a,(hl)			;894d   ; lee el bufer de puntos
	and 0f0h		;894e   ; el bufer de puntos: solo los bits de 0xF0
	ld (hl),a			;8950   ; lo guarda en el bufer de puntos
	inc hl			;8951   ; HL al byte siguiente de el bufer de puntos
	dec bc			;8952   ; BC, al byte de antes
	ld a,c			;8953
	or b			;8954
	jr nz,apaga_la_pantalla_1		;8955   ; no: atras, a 0x894D
	halt			;8957
	halt			;8958
	halt			;8959
	halt			;895a
	halt			;895b
	ld hl,008f5h		;895c
	ld b,010h		;895f   ; 16 vueltas
apaga_la_pantalla_2:
	push bc			;8961   ; guarda BC mientras llama a sube_la_pantalla
	push hl			;8962   ; guarda HL mientras llama a sube_la_pantalla
	ld bc,000b6h		;8963
	ld de,00010h		;8966   ; 16: para sumarlo
apaga_la_pantalla_3:
	ld (hl),000h		;8969
	add hl,de			;896b   ; HL + 16: para sumarlo
	dec bc			;896c   ; BC, al byte de antes
	ld a,c			;896d
	or b			;896e
	jr nz,apaga_la_pantalla_3		;896f   ; no: atras, a 0x8969
	halt			;8971
	call sube_la_pantalla		;8972   ; del bufer a la VRAM
	pop hl			;8975   ; HL otra vez, como en 0x8962
	dec hl			;8976   ; HL, al byte de antes
	pop bc			;8977   ; BC otra vez, como en 0x8961
	djnz apaga_la_pantalla_2		;8978   ; repite desde 0x8961, 16 vueltas
	ret			;897a   ; fin de apaga_la_pantalla

; ----------------------------------------------------------------------
; DATOS trozo_897B: Un trozo de programa que nadie ejecuta
;   0x897b..0x8987  (12 bytes)
DATA_trozo_897B:
	defb 03ah,01ch,08ah,0b7h,028h,006h,0c9h,03ah,01ch,08ah,0b7h,0c8h	; 897b  :...(..:....

; ======================================================================
; CODIGO 0x8987..0x8a1c  (149 bytes)
; ======================================================================


pinta_por_donde_vas:		; El punto que parpadea en la linea del panel
	ld a,(08a1ch)		;8987   ; si el punto parpadea
	xor 001h		;898a   ; si el punto parpadea, con los bits de 1 del reves
	ld (08a1ch),a		;898c   ; guarda si el punto parpadea
	di			;898f   ; sin interrupciones mientras: lo que se ha avanzado
	jr z,pinta_por_donde_vas_1		;8990   ; si: adelante, a 0x89C8: donde esta el punto
	ld hl,(078a5h)		;8992   ; lo que se ha avanzado
	ld a,l			;8995   ; lo que se ha avanzado, byte bajo, a A
	srl h		;8996   ; entre 2: lo que se ha avanzado
	rra			;8998   ; lo que se ha avanzado, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;8999   ; entre 2: lo que se ha avanzado
	rra			;899b   ; lo que se ha avanzado, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;899c   ; entre 2: lo que se ha avanzado
	rra			;899e   ; lo que se ha avanzado, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;899f   ; lo que se ha avanzado, byte alto: entre 2
	rra			;89a1   ; lo que se ha avanzado, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;89a2   ; lo que se ha avanzado, byte alto: entre 2
	rra			;89a4   ; lo que se ha avanzado, byte bajo: a la derecha: el bit 0 sale al acarreo
	ld l,a			;89a5   ; lo que se ha avanzado, byte bajo, a L
	srl l		;89a6   ; lo que se ha avanzado, byte bajo: entre 2
	add a,l			;89a8   ; lo que se ha avanzado, byte bajo + lo que se ha avanzado, byte bajo
	srl l		;89a9   ; lo que se ha avanzado, byte bajo: entre 2
	srl l		;89ab   ; lo que se ha avanzado, byte bajo: entre 2
	sub l			;89ad   ; lo que se ha avanzado + lo que se ha - lo que se ha avanzado, byte bajo
	ld c,a			;89ae   ; lo que se ha avanzado + lo - lo que se ha avanzado, a C
	srl a		;89af   ; lo que se ha avanzado + lo - lo que se ha avanzado: entre 2
	srl a		;89b1   ; lo que se ha avanzado + lo - lo que se ha avanzado: entre 2
	srl a		;89b3   ; lo que se ha avanzado + lo - lo que se ha avanzado: entre 2
	di			;89b5   ; sin interrupciones mientras: donde esta el punto
	ld de,0ac10h		;89b6
	add a,e			;89b9   ; lo que se ha avanzado + lo - lo que se + E
	ld e,a			;89ba
	call 0c600h		;89bb
	ex de,hl			;89be   ; HL pasa a DE, y al reves
	ld (08a1dh),hl		;89bf   ; guarda donde esta el punto
	ld a,c			;89c2
	and 007h		;89c3   ; A: solo los bits de 7
	ld (08a1fh),a		;89c5   ; guarda que punto es
pinta_por_donde_vas_1:
	di			;89c8   ; sin interrupciones mientras: donde esta el punto
	ld hl,(08a1dh)		;89c9   ; donde esta el punto
	ld a,(08a1fh)		;89cc   ; que punto es
	ld b,a			;89cf   ; que punto es, a B
	ex af,af'			;89d0   ; guarda A en el otro juego
	xor a			;89d1   ; A a cero, y sin acarreo
	ld c,a			;89d2
	ld a,0c0h		;89d3
pinta_por_donde_vas_2:
	rra			;89d5   ; A: a la derecha: el bit 0 sale al acarreo
	rr c		;89d6   ; C: a la derecha, con el acarreo
	djnz pinta_por_donde_vas_2		;89d8   ; repite desde 0x89D5, B vueltas
	ld b,a			;89da
	call 0c460h		;89db
	di			;89de   ; sin interrupciones mientras: a la VRAM
	in a,(098h)		;89df   ; a la VRAM
	nop			;89e1
	nop			;89e2
	nop			;89e3
	xor b			;89e4
	ld b,a			;89e5
	call 0c453h		;89e6
	ld a,b			;89e9
	out (098h),a		;89ea   ; a la VRAM
	nop			;89ec
	nop			;89ed
	nop			;89ee
	out (098h),a		;89ef   ; a la VRAM
	nop			;89f1
	nop			;89f2
	nop			;89f3
	out (098h),a		;89f4   ; a la VRAM
	ld de,00040h		;89f6   ; 64: para sumarlo
	add hl,de			;89f9   ; HL + 64: para sumarlo
	call 0c460h		;89fa
	di			;89fd   ; sin interrupciones mientras: a la VRAM
	in a,(098h)		;89fe   ; a la VRAM
	nop			;8a00
	nop			;8a01
	nop			;8a02
	xor c			;8a03
	ld c,a			;8a04
	call 0c453h		;8a05
	ld a,c			;8a08
	out (098h),a		;8a09   ; a la VRAM
	nop			;8a0b
	nop			;8a0c
	nop			;8a0d
	out (098h),a		;8a0e   ; a la VRAM
	nop			;8a10
	nop			;8a11
	nop			;8a12
	out (098h),a		;8a13   ; a la VRAM
	nop			;8a15
	nop			;8a16
	nop			;8a17
	nop			;8a18
	nop			;8a19
	ei			;8a1a   ; vuelven las interrupciones
	ret			;8a1b   ; fin de pinta_por_donde_vas

; ----------------------------------------------------------------------
; DATOS punto_del_panel: Punto del panel
;   0x8a1c..0x8a20  (4 bytes)
DATA_punto_del_panel:
	defb 000h,000h,000h,000h	; 8a1c

; ======================================================================
; CODIGO 0x8a20..0x8a41  (33 bytes)
; ======================================================================


pide_un_sonido:		; Si no suena otro de mas prisa
	push af			;8a20   ; guarda A y banderas: hace falta para otra cosa (el sonido que suena)
	push bc			;8a21   ; guarda BC: hace falta para otra cosa (el sonido que suena)
	ld b,a			;8a22
	ld a,(08a41h)		;8a23   ; el sonido que suena
	cp b			;8a26   ; el sonido que suena, contra B
	jr nc,pide_un_sonido_1		;8a27   ; no: adelante, a 0x8A3A: el sonido que se pide
	ld a,(08a42h)		;8a29   ; el sonido que se pide
	cp 0ffh		;8a2c   ; es 0xFF? (el sonido que se pide)
	jr nz,pide_un_sonido_2		;8a2e   ; no: adelante, a 0x8A3E
	push hl			;8a30   ; guarda HL: hace falta para otra cosa (por donde va el sonido)
	ld hl,(08a43h)		;8a31   ; por donde va el sonido
	ld a,(hl)			;8a34   ; lee por donde va el sonido
	pop hl			;8a35   ; HL otra vez: el sonido que se pide
	cp 0ffh		;8a36   ; es 0xFF?
	jr nz,pide_un_sonido_2		;8a38   ; no: adelante, a 0x8A3E
pide_un_sonido_1:
	ld a,b			;8a3a
	ld (08a42h),a		;8a3b   ; guarda el sonido que se pide
pide_un_sonido_2:
	pop bc			;8a3e   ; BC otra vez, como en 0x8A21
	pop af			;8a3f   ; A y banderas otra vez, como en 0x8A20
	ret			;8a40   ; fin de pide_un_sonido

; ----------------------------------------------------------------------
; DATOS sonido_en_curso: Sonido en curso
;   0x8a41..0x8a46  (5 bytes)
DATA_sonido_en_curso:
	defb 000h,0ffh,042h,08ah,000h	; 8a41

; ======================================================================
; CODIGO 0x8a46..0x8a68  (34 bytes)
; ======================================================================


toca_los_sonidos:		; Toca los sonidos
	ld hl,08a42h		;8a46   ; el sonido que se pide
	ld a,(hl)			;8a49   ; lee el sonido que se pide
	cp 0ffh		;8a4a   ; es 0xFF?
	jr z,toca_los_sonidos_1		;8a4c   ; si: adelante, a 0x8A64
	ld (hl),0ffh		;8a4e   ; 0xFF, en el sonido que se pide
	ld hl,08a68h		;8a50   ; la voz y la partitura
	ld b,a			;8a53   ; el sonido que se pide, a B
	add a,a			;8a54   ; x 2: el sonido que se pide
	add a,b			;8a55   ; el sonido que se pide + el sonido que + el sonido que se pide
	add a,l			;8a56   ; el sonido que se pide + el + el sonido + la voz y la partitura, byte bajo
	ld l,a			;8a57   ; el sonido que se pide + el + + la voz y la, a L
	ld a,h			;8a58
	adc a,000h		;8a59   ; A + 0, con el acarreo
	ld h,a			;8a5b
	ld a,(hl)			;8a5c   ; lee el byte que toca
	inc hl			;8a5d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8a5e   ; E, byte bajo de la direccion leida
	inc hl			;8a5f   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8a60   ; D, byte alto de la direccion leida
	call 0b776h		;8a61
toca_los_sonidos_1:
	call 0b7c1h		;8a64
	ret			;8a67   ; fin de toca_los_sonidos

; ----------------------------------------------------------------------
; DATOS sonidos: La voz y la partitura
;   0x8a68..0x8b21  (185 bytes)
DATA_sonidos:
	defb 000h,000h,000h,000h,008h,08bh,000h,014h,08bh,000h,0aeh,08ah,000h,0efh,08ah,000h	; 8a68  ................
	defb 07dh,08ah,000h,0a1h,08ah,085h,064h,083h,001h,081h,001h,080h,005h,087h,002h,088h	; 8a78  }.....d.........
	defb 024h,083h,002h,081h,008h,080h,005h,087h,003h,028h,084h,08bh,085h,032h,083h,005h	; 8a88  $........(...2..
	defb 081h,001h,080h,00fh,087h,005h,088h,028h,08bh,085h,064h,083h,001h,081h,001h,080h	; 8a98  .......(..d.....
	defb 006h,089h,000h,088h,014h,08bh,083h,001h,081h,001h,080h,005h,087h,002h,088h,038h	; 8aa8  ...............8
	defb 083h,001h,081h,008h,080h,005h,087h,003h,03ch,08bh,085h,064h,081h,009h,083h,001h	; 8ab8  ........<..d....
	defb 080h,00ch,087h,006h,088h,01eh,081h,009h,088h,014h,087h,004h,088h,028h,08bh,085h	; 8ac8  .............(..
	defb 064h,081h,001h,083h,001h,080h,00ah,087h,001h,019h,01ah,01bh,084h,01ch,01dh,01eh	; 8ad8  d...............
	defb 084h,088h,027h,084h,088h,027h,08bh,085h,064h,083h,001h,081h,001h,080h,00fh,087h	; 8ae8  ..'..'..d.......
	defb 003h,088h,05ah,08bh,083h,003h,081h,001h,080h,005h,087h,002h,088h,028h,084h,08bh	; 8af8  ..Z..........(..
	defb 085h,064h,083h,001h,081h,001h,080h,007h,087h,003h,014h,08bh,085h,064h,081h,001h	; 8b08  .d...........d..
	defb 083h,003h,080h,00bh,087h,006h,088h,028h,08bh	; 8b18  .......(.

; ======================================================================
; CODIGO 0x8b21..0x8eee  (973 bytes)
; ======================================================================


tabla_de_bytes_girados:		; 256, en 0x1800
	ld hl,01800h		;8b21   ; los bytes girados
	ld b,000h		;8b24   ; 0 vueltas
tabla_de_bytes_girados_1:
	ld a,000h		;8b26
	bit 0,l		;8b28   ; bit 0 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_2		;8b2a   ; no: adelante, a 0x8B2E
	set 7,a		;8b2c   ; pone el bit 7 de A
tabla_de_bytes_girados_2:
	bit 1,l		;8b2e   ; bit 1 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_3		;8b30   ; no: adelante, a 0x8B34
	set 6,a		;8b32   ; pone el bit 6 de A
tabla_de_bytes_girados_3:
	bit 2,l		;8b34   ; bit 2 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_4		;8b36   ; no: adelante, a 0x8B3A
	set 5,a		;8b38   ; pone el bit 5 de A
tabla_de_bytes_girados_4:
	bit 3,l		;8b3a   ; bit 3 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_5		;8b3c   ; no: adelante, a 0x8B40
	set 4,a		;8b3e   ; pone el bit 4 de A
tabla_de_bytes_girados_5:
	bit 4,l		;8b40   ; bit 4 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_6		;8b42   ; no: adelante, a 0x8B46
	set 3,a		;8b44   ; pone el bit 3 de A
tabla_de_bytes_girados_6:
	bit 5,l		;8b46   ; bit 5 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_7		;8b48   ; no: adelante, a 0x8B4C
	set 2,a		;8b4a   ; pone el bit 2 de A
tabla_de_bytes_girados_7:
	bit 6,l		;8b4c   ; bit 6 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_8		;8b4e   ; no: adelante, a 0x8B52
	set 1,a		;8b50   ; pone el bit 1 de A
tabla_de_bytes_girados_8:
	bit 7,l		;8b52   ; bit 7 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_9		;8b54   ; no: adelante, a 0x8B58
	set 0,a		;8b56   ; pone el bit 0 de A
tabla_de_bytes_girados_9:
	ld (hl),a			;8b58   ; lo guarda en los bytes girados
	inc l			;8b59   ; los bytes girados, byte bajo + 1
	djnz tabla_de_bytes_girados_1		;8b5a   ; repite desde 0x8B26, 256 vueltas
	ret			;8b5c   ; fin de tabla_de_bytes_girados
pinta_la_mirilla_de_la_moto:		; Pinta la mirilla de la moto
	inc hl			;8b5d   ; HL al byte siguiente, para la proxima
	inc hl			;8b5e   ; HL al byte siguiente, para la proxima
	ld de,(078a3h)		;8b5f   ; donde esta la moto
	ld a,(0c363h)		;8b63   ; si se pulsa disparo
	or a			;8b66   ; si se pulsa disparo: es cero?
	jr z,pinta_la_mirilla_de_la_moto_1		;8b67   ; si: adelante, a 0x8B77: lo que se ha avanzado
	ld a,e			;8b69   ; donde esta la moto, byte bajo, a A
	and 0fch		;8b6a   ; donde esta la moto, byte bajo: solo los bits de 0xFC
	ld e,a			;8b6c   ; donde esta la moto, byte bajo, a E
	ld a,d			;8b6d
	add a,003h		;8b6e   ; A + 3
	and 0f8h		;8b70   ; A: solo los bits de 0xF8
	ld d,a			;8b72
	ld (078a3h),de		;8b73   ; guarda donde esta la moto
pinta_la_mirilla_de_la_moto_1:
	ld (hl),e			;8b77   ; guarda donde esta la moto, byte bajo
	inc hl			;8b78   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8b79
	inc hl			;8b7a   ; HL al byte siguiente, que es el que toca
	ld bc,(078a5h)		;8b7b   ; lo que se ha avanzado
	ld (hl),c			;8b7f   ; guarda lo que se ha avanzado, byte bajo
	inc hl			;8b80   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8b81   ; guarda lo que se ha avanzado, byte alto
	inc hl			;8b82   ; HL al byte siguiente, que es el que toca
	ld a,(078a7h)		;8b83   ; los puntos sueltos de la moto
	ld (hl),a			;8b86   ; lo guarda donde apunta HL: los puntos sueltos de la moto
	inc hl			;8b87   ; HL al byte siguiente, para la proxima
	or a			;8b88   ; los puntos sueltos de la moto: es cero?
	ld a,e			;8b89   ; donde esta la moto, byte bajo, a A
	jr z,pinta_la_mirilla_de_la_moto_2		;8b8a   ; si: adelante, a 0x8B8E: el dibujo de la moto
	xor 003h		;8b8c   ; donde esta la moto, byte bajo, con los bits de 3 del reves
pinta_la_mirilla_de_la_moto_2:
	and 003h		;8b8e   ; donde esta la moto, byte bajo: solo los bits de 3
	ld e,a			;8b90   ; donde esta la moto, byte bajo, a E
	ld a,(078a8h)		;8b91   ; el dibujo de la moto
	add a,e			;8b94   ; el dibujo de la moto + donde esta la moto, byte bajo
	ld (hl),a			;8b95   ; lo guarda donde apunta HL: el dibujo de la moto
	call monta_el_mapa_de_choques		;8b96   ; doce filas de once por cinco
	ld de,(078a3h)		;8b99   ; donde esta la moto
	call marca_un_disparo_enemigo		;8b9d   ; marca un disparo enemigo
	and a			;8ba0   ; sale sin acarreo, y con Z si A es cero
	ret			;8ba1   ; sale con Z si A es cero, y sin acarreo de pinta_la_mirilla_de_la_moto
moto_de_lorna:		; Teclas, choques e inercia
	push hl			;8ba2   ; guarda HL mientras llama a que_hay_en_un_sitio_cercano
	push hl			;8ba3   ; guarda HL: hace falta para otra cosa (si se pulsa arriba)
	ld bc,00007h		;8ba4   ; 7: para sumarlo
	add hl,bc			;8ba7   ; HL + 7: para sumarlo
	ld a,(0c35fh)		;8ba8   ; si se pulsa arriba
	or a			;8bab   ; si se pulsa arriba: es cero?
	ld a,000h		;8bac   ; 0, para guardarlo donde apunta HL
	jr z,moto_de_lorna_1		;8bae   ; si: adelante, a 0x8BB2: si se pulsa izquierda
	ld a,004h		;8bb0   ; 4, para guardarlo donde apunta HL
moto_de_lorna_1:
	ld (hl),a			;8bb2   ; lo guarda donde apunta HL
	dec hl			;8bb3   ; HL, al byte de antes de 7: para sumarlo
	ld a,(0c361h)		;8bb4   ; si se pulsa izquierda
	ld c,a			;8bb7   ; si se pulsa izquierda, a C
	ld a,(0c362h)		;8bb8   ; si se pulsa derecha
	xor c			;8bbb   ; si se pulsa derecha, comparado, bit a bit, con si se pulsa izquierda
	ld (hl),c			;8bbc   ; guarda si se pulsa izquierda en 7: para sumarlo
	inc hl			;8bbd   ; HL al byte siguiente, que es el que toca
	jr z,moto_de_lorna_2		;8bbe   ; si: adelante, a 0x8BC2: la espera de la moto nueva
	ld (hl),008h		;8bc0   ; 8, en 7: para sumarlo
moto_de_lorna_2:
	ld a,(079a6h)		;8bc2   ; la espera de la moto nueva
	sub 001h		;8bc5   ; la espera de la moto nueva - 1
	adc a,000h		;8bc7   ; la espera de la moto nueva + 0, con el acarreo
	ld (079a6h),a		;8bc9   ; guarda la espera de la moto nueva
	jr z,moto_de_lorna_3		;8bcc   ; si: adelante, a 0x8BD6: donde esta la moto
	pop hl			;8bce   ; HL otra vez, como en 0x8BA3
	ld bc,0000ah		;8bcf   ; 10: para sumarlo
	add hl,bc			;8bd2   ; HL + 10: para sumarlo
	jp empuja_la_moto		;8bd3   ; suma lo que piden las teclas, con tope
moto_de_lorna_3:
	ld de,(078a3h)		;8bd6   ; donde esta la moto
	ld a,e			;8bda   ; donde esta la moto, byte bajo, a A
	add a,006h		;8bdb   ; donde esta la moto, byte bajo + 6
	ld e,a			;8bdd   ; donde esta la moto, byte bajo, a E
	ld a,d			;8bde
	add a,004h		;8bdf   ; A + 4
	ld d,a			;8be1
	ld bc,00302h		;8be2
	call que_hay_en_un_sitio_cercano		;8be5   ; que hay en un sitio cercano
	pop hl			;8be8   ; HL otra vez, como en 0x8BA2
	ld bc,0000ah		;8be9   ; 10: para sumarlo
	add hl,bc			;8bec   ; HL + 10: para sumarlo
	push af			;8bed   ; guarda A y banderas, que saldra en HL
	bit 7,a		;8bee   ; bit 7 de A?
	jr z,moto_de_lorna_5		;8bf0   ; no: adelante, a 0x8C14
	push af			;8bf2   ; guarda A y banderas mientras llama a pide_un_sonido
	ld a,002h		;8bf3
	call pide_un_sonido		;8bf5   ; si no suena otro de mas prisa
	pop af			;8bf8   ; A y banderas otra vez: la energia
	cp 08fh		;8bf9   ; 0x8F?
	jr z,moto_de_lorna_4		;8bfb   ; si: adelante, a 0x8C0B: la energia
	ld a,(0c302h)		;8bfd   ; la energia
	cp 00ch		;8c00   ; la energia: 0x0C?
	jr c,moto_de_lorna_4		;8c02   ; si: adelante, a 0x8C0B: la energia
	sub 00bh		;8c04   ; la energia - 0x0B
	ld (0c302h),a		;8c06   ; guarda la energia
	jr moto_de_lorna_5		;8c09   ; adelante, a 0x8C14
moto_de_lorna_4:
	xor a			;8c0b   ; A a cero, para la energia
	ld (0c302h),a		;8c0c   ; guarda la energia
	pop hl			;8c0f   ; HL, con lo que habia en A y banderas
	pop hl			;8c10   ; saca HL, que se guardo antes de llegar aqui
	jp moto_que_explota		;8c11   ; moto que explota
moto_de_lorna_5:
	pop af			;8c14   ; saca A y banderas, que se guardo antes de llegar aqui
	and 07fh		;8c15   ; A: solo los bits de 0x7F
	cp 000h		;8c17   ; 0?
	jr z,empuja_la_moto		;8c19   ; si: suma lo que piden las teclas, con tope
	push af			;8c1b   ; guarda A y banderas mientras llama a pide_un_sonido
	push hl			;8c1c   ; guarda HL mientras llama a pide_un_sonido
	ld a,002h		;8c1d
	call pide_un_sonido		;8c1f   ; si no suena otro de mas prisa
	pop hl			;8c22   ; HL otra vez, como en 0x8C1C
	pop af			;8c23   ; A y banderas otra vez, como en 0x8C1B
	cp 001h		;8c24   ; 1?
	jr nz,moto_de_lorna_6		;8c26   ; no: adelante, a 0x8C2F
	inc hl			;8c28   ; HL al byte siguiente, para la proxima
	inc hl			;8c29   ; HL al byte siguiente, que es el que toca
	ld (hl),0d8h		;8c2a
	inc hl			;8c2c   ; HL al byte siguiente, para la proxima
	jr moto_de_lorna_7		;8c2d   ; adelante, a 0x8C38
moto_de_lorna_6:
	cp 002h		;8c2f   ; 2?
	jr nz,moto_de_lorna_8		;8c31   ; no: adelante, a 0x8C4B
	inc hl			;8c33   ; HL al byte siguiente, para la proxima
	inc hl			;8c34   ; HL al byte siguiente, que es el que toca
	ld (hl),028h		;8c35
	inc hl			;8c37   ; HL al byte siguiente, que es el que toca
moto_de_lorna_7:
	xor a			;8c38   ; A a cero, para si se pulsa arriba
	ld (hl),000h		;8c39
	dec hl			;8c3b   ; HL, al byte de antes
	dec hl			;8c3c   ; HL, al byte de antes
	dec hl			;8c3d   ; HL, al byte de antes
	ld (0c35fh),a		;8c3e   ; guarda si se pulsa arriba
	ld (0c360h),a		;8c41   ; guarda si se pulsa abajo
	ld a,003h		;8c44   ; 3, para la espera despues de un choque
	ld (079a5h),a		;8c46   ; guarda la espera despues de un choque
	jr empuja_la_moto		;8c49   ; suma lo que piden las teclas, con tope
moto_de_lorna_8:
	cp 004h		;8c4b   ; 4?
	jr nz,moto_de_lorna_9		;8c4d   ; no: adelante, a 0x8C54
	ld (hl),028h		;8c4f
	inc hl			;8c51   ; HL al byte siguiente, para la proxima
	jr moto_de_lorna_10		;8c52   ; adelante, a 0x8C5B: si se pulsa derecha
moto_de_lorna_9:
	cp 003h		;8c54   ; 3?
	jr nz,empuja_la_moto		;8c56   ; no: suma lo que piden las teclas, con tope
	ld (hl),0d8h		;8c58
	inc hl			;8c5a   ; HL al byte siguiente, que es el que toca
moto_de_lorna_10:
	xor a			;8c5b   ; A a cero, y sin acarreo
	ld (hl),a			;8c5c   ; lo guarda donde apunta HL
	dec hl			;8c5d   ; HL, al byte de antes
	ld (0c362h),a		;8c5e   ; guarda si se pulsa derecha
	ld (0c361h),a		;8c61   ; guarda si se pulsa izquierda
	ld a,002h		;8c64   ; 2, para la espera despues de un choque
	ld (079a5h),a		;8c66   ; guarda la espera despues de un choque
empuja_la_moto:		; Suma lo que piden las teclas, con tope
	ld a,(079a5h)		;8c69   ; la espera despues de un choque
	sub 001h		;8c6c   ; la espera despues de un choque - 1
	adc a,000h		;8c6e   ; la espera despues de un choque + 0, con el acarreo
	ld (079a5h),a		;8c70   ; guarda la espera despues de un choque
	jr nz,empuja_la_moto_11		;8c73   ; no: adelante, a 0x8CD8: con velocidad y resto
	ld a,(0c362h)		;8c75   ; si se pulsa derecha
	ld c,a			;8c78   ; si se pulsa derecha, a C
	ld a,(0c361h)		;8c79   ; si se pulsa izquierda
	neg		;8c7c   ; si se pulsa izquierda, con el signo cambiado
	add a,c			;8c7e   ; si se pulsa izquierda + si se pulsa derecha
	add a,a			;8c7f   ; si se pulsa izquierda + si se pulsa + si se pulsa izquierda + si se pulsa
	add a,a			;8c80   ; si se pulsa izquierda + si se + si se + si se pulsa izquierda + si se + si se
	add a,a			;8c81   ; si se pulsa izquierda + si se + si se + si se pulsa izquierda + si se + si se
	add a,a			;8c82   ; si se pulsa izquierda + si se + si se + si se pulsa izquierda + si se + si se
	add a,(hl)			;8c83   ; si se pulsa izquierda + si se + si se + 10: para sumarlo
	or a			;8c84   ; si se pulsa izquierda + si se + 10: para sumarlo: es cero?
	jp p,empuja_la_moto_3		;8c85   ; la velocidad es positiva: otro tope
	neg		;8c88   ; si se pulsa izquierda + si se + 10: para sumarlo, con el signo cambiado
	cp 028h		;8c8a   ; si se pulsa izquierda + si se + 10: para sumarlo: 0x28?
	jr c,empuja_la_moto_1		;8c8c   ; si: adelante, a 0x8C90
	ld a,028h		;8c8e
empuja_la_moto_1:
	sub 005h		;8c90   ; A - 5
	jr nc,empuja_la_moto_2		;8c92   ; no: adelante, a 0x8C95
	xor a			;8c94   ; A a cero, y sin acarreo
empuja_la_moto_2:
	neg		;8c95   ; A, con el signo cambiado
	jr empuja_la_moto_5		;8c97   ; adelante, a 0x8CA4: si se pulsa abajo
empuja_la_moto_3:
	cp 028h		;8c99   ; si se pulsa izquierda + si se + 10: para sumarlo: 0x28?
	jr c,empuja_la_moto_4		;8c9b   ; si: adelante, a 0x8C9F
	ld a,028h		;8c9d   ; 0x28, para guardarlo donde apunta HL
empuja_la_moto_4:
	sub 005h		;8c9f   ; 0x28, para guardarlo donde apunta HL - 5
	jr nc,empuja_la_moto_5		;8ca1   ; no: adelante, a 0x8CA4: si se pulsa abajo
	xor a			;8ca3   ; A a cero, y sin acarreo
empuja_la_moto_5:
	ld (hl),a			;8ca4   ; lo guarda donde apunta HL
	inc hl			;8ca5   ; HL al byte siguiente, para la proxima
	inc hl			;8ca6   ; HL al byte siguiente, para la proxima
	ld a,(0c360h)		;8ca7   ; si se pulsa abajo
	ld c,a			;8caa   ; si se pulsa abajo, a C
	ld a,(0c35fh)		;8cab   ; si se pulsa arriba
	neg		;8cae   ; si se pulsa arriba, con el signo cambiado
	add a,c			;8cb0   ; si se pulsa arriba + si se pulsa abajo
	add a,a			;8cb1   ; si se pulsa arriba + si se pulsa abajo + si se pulsa arriba + si se pulsa abajo
	add a,a			;8cb2   ; si se pulsa arriba + si se + si se + si se pulsa arriba + si se + si se
	add a,a			;8cb3   ; si se pulsa arriba + si se + + si se + si se pulsa arriba + si se + + si se
	add a,a			;8cb4   ; si se pulsa arriba + si se + + si se + si se pulsa arriba + si se + + si se
	add a,a			;8cb5   ; si se pulsa arriba + si se + + si se + si se pulsa arriba + si se + + si se
	add a,(hl)			;8cb6   ; si se pulsa arriba + si se + + si se + 10: para sumarlo
	or a			;8cb7   ; si se pulsa arriba + si se + + 10: para sumarlo: es cero?
	jp p,empuja_la_moto_8		;8cb8   ; la velocidad es positiva: otro tope
	neg		;8cbb   ; si se pulsa arriba + si se + + 10: para sumarlo, con el signo cambiado
	cp 028h		;8cbd   ; si se pulsa arriba + si se + + 10: para sumarlo: 0x28?
	jr c,empuja_la_moto_6		;8cbf   ; si: adelante, a 0x8CC3
	ld a,028h		;8cc1
empuja_la_moto_6:
	sub 005h		;8cc3   ; A - 5
	jr nc,empuja_la_moto_7		;8cc5   ; no: adelante, a 0x8CC8
	xor a			;8cc7   ; A a cero, y sin acarreo
empuja_la_moto_7:
	neg		;8cc8   ; A, con el signo cambiado
	jr empuja_la_moto_10		;8cca   ; adelante, a 0x8CD7: con velocidad y resto
empuja_la_moto_8:
	cp 028h		;8ccc   ; si se pulsa arriba + si se + + 10: para sumarlo: 0x28?
	jr c,empuja_la_moto_9		;8cce   ; si: adelante, a 0x8CD2
	ld a,028h		;8cd0   ; 0x28, para guardarlo donde apunta HL
empuja_la_moto_9:
	sub 005h		;8cd2   ; 0x28, para guardarlo donde apunta HL - 5
	jr nc,empuja_la_moto_10		;8cd4   ; no: adelante, a 0x8CD7: con velocidad y resto
	xor a			;8cd6   ; A a cero, y sin acarreo
empuja_la_moto_10:
	ld (hl),a			;8cd7   ; lo guarda donde apunta HL
empuja_la_moto_11:
	pop hl			;8cd8   ; saca HL, que se guardo antes de llegar aqui
	call mueve_una_ficha		;8cd9   ; con velocidad y resto, en las tres direcciones
	scf			;8cdc   ; acarreo: empuja_la_moto dice que no
	ret			;8cdd   ; sale con acarreo de empuja_la_moto
moto_que_explota:		; Moto que explota
	call mueve_una_ficha		;8cde   ; con velocidad y resto, en las tres direcciones
	ld a,(078a3h)		;8ce1   ; donde esta la moto
	and 0fch		;8ce4   ; donde esta la moto: solo los bits de 0xFC
	ld (078a3h),a		;8ce6   ; guarda donde esta la moto
	xor a			;8ce9   ; A a cero, para los puntos sueltos de la moto
	ld (078a7h),a		;8cea   ; guarda los puntos sueltos de la moto
vuelve_a_estar_de_pie:		; Vuelve a estar de pie
	ld de,explota_la_moto		;8ced   ; la rutina: una vida menos
	ld (hl),e			;8cf0   ; guarda una vida menos, byte bajo
	inc hl			;8cf1   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8cf2   ; guarda una vida menos, byte alto
	ld bc,00008h		;8cf3   ; 8: para sumarlo
	add hl,bc			;8cf6   ; HL + 8: para sumarlo
	ld a,000h		;8cf7   ; 0, para guardarlo donde apunta HL
	ld (hl),a			;8cf9   ; lo guarda donde apunta HL
	dec hl			;8cfa   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8cfb   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8cfc   ; de la lista de su animacion
	dec hl			;8cff   ; HL, al byte de antes
	ld (hl),a			;8d00   ; lo guarda donde apunta HL: de la lista de su animacion
	inc hl			;8d01   ; HL al byte siguiente, para la proxima
	inc hl			;8d02   ; HL al byte siguiente, para la proxima
	inc hl			;8d03   ; HL al byte siguiente, que es el que toca
	xor a			;8d04   ; A a cero, y sin acarreo
	ld (hl),a			;8d05   ; lo guarda donde apunta HL
	inc hl			;8d06   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8d07   ; lo guarda donde apunta HL
	inc hl			;8d08   ; HL al byte siguiente, que es el que toca
	ld (hl),00ah		;8d09
	inc hl			;8d0b   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8d0c   ; lo guarda donde apunta HL
	xor a			;8d0d   ; A a cero, para si se pulsa disparo
	ld (0c363h),a		;8d0e   ; guarda si se pulsa disparo
	scf			;8d11   ; acarreo: vuelve_a_estar_de_pie dice que no
	ret			;8d12   ; sale con acarreo de vuelve_a_estar_de_pie
explota_la_moto:		; Una vida menos
	xor a			;8d13   ; A a cero, para si se pulsa disparo
	ld (0c363h),a		;8d14   ; guarda si se pulsa disparo
	push hl			;8d17   ; guarda HL mientras llama a mueve_una_ficha y siguiente_dibujo
	call mueve_una_ficha		;8d18   ; con velocidad y resto, en las tres direcciones
	ld bc,00008h		;8d1b   ; 8: para sumarlo
	add hl,bc			;8d1e   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8d1f   ; de la lista de su animacion
	dec hl			;8d22   ; HL, al byte de antes
	ld (hl),a			;8d23   ; lo guarda donde apunta HL: de la lista de su animacion
	pop hl			;8d24   ; HL otra vez: apaga la pantalla
	ccf			;8d25   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8d26   ; sale de explota_la_moto si hay acarreo
muerta:		; Una vida menos, y sigue una pantalla antes
	push hl			;8d27   ; guarda HL mientras llama a apaga_la_pantalla
	call apaga_la_pantalla		;8d28   ; apaga la pantalla
	pop hl			;8d2b   ; HL otra vez: las vidas
	ld a,(0c306h)		;8d2c   ; las vidas
	sub 001h		;8d2f   ; las vidas - 1
	adc a,000h		;8d31   ; las vidas + 0, con el acarreo
	ld (0c306h),a		;8d33   ; guarda las vidas
	call moto_nueva		;8d36   ; moto nueva
	ld a,03fh		;8d39   ; 0x3F, para la energia
	ld (0c302h),a		;8d3b   ; guarda la energia
	scf			;8d3e   ; acarreo: muerta dice que no
	ret			;8d3f   ; sale con acarreo de muerta
moto_nueva:		; Moto nueva
	ld de,moto_de_lorna		;8d40   ; la rutina: teclas, choques e inercia
	ld (hl),e			;8d43   ; guarda teclas, choques e inercia, byte bajo
	inc hl			;8d44   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8d45   ; guarda teclas, choques e inercia, byte alto
	inc hl			;8d46   ; HL al byte siguiente, que es el que toca
coloca_a_lorna:		; Y trae las dos pantallas
	ld de,02830h		;8d47
	ld (hl),e			;8d4a
	inc hl			;8d4b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8d4c
	ld bc,00007h		;8d4d   ; 7: para sumarlo
	add hl,bc			;8d50   ; HL + 7: para sumarlo
	ld (hl),a			;8d51   ; lo guarda donde apunta HL
	inc hl			;8d52   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8d53   ; lo guarda donde apunta HL
	inc hl			;8d54   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8d55   ; lo guarda donde apunta HL
	inc hl			;8d56   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8d57   ; lo guarda donde apunta HL
	ld a,014h		;8d58   ; 0x14, para la espera de la moto nueva
	ld (079a6h),a		;8d5a   ; guarda la espera de la moto nueva
	xor a			;8d5d   ; A a cero, para si se pulsa disparo
	ld (0c363h),a		;8d5e   ; guarda si se pulsa disparo
	ld hl,07941h		;8d61   ; los enemigos
	ld b,004h		;8d64   ; 4 vueltas
coloca_a_lorna_1:
	ld de,09052h		;8d66   ; la rutina: enemigo guardado
	ld (hl),e			;8d69   ; guarda enemigo guardado, byte bajo en los enemigos
	inc hl			;8d6a   ; HL al byte siguiente de los enemigos
	ld (hl),d			;8d6b   ; guarda enemigo guardado, byte alto en los enemigos
	ld de,00013h		;8d6c   ; 19: para sumarlo
	add hl,de			;8d6f   ; los enemigos + 19: para sumarlo
	djnz coloca_a_lorna_1		;8d70   ; repite desde 0x8D66, 4 vueltas: la rutina: enemigo guardado
	ld hl,07905h		;8d72   ; las recogidas
	ld b,003h		;8d75   ; 3 vueltas
coloca_a_lorna_2:
	ld de,08f3dh		;8d77   ; la rutina: recogida guardada
	ld (hl),e			;8d7a   ; guarda recogida guardada, byte bajo en las recogidas
	inc hl			;8d7b   ; HL al byte siguiente de las recogidas
	ld (hl),d			;8d7c   ; guarda recogida guardada, byte alto en las recogidas
	ld de,00013h		;8d7d   ; 19: para sumarlo
	add hl,de			;8d80   ; las recogidas + 19: para sumarlo
	djnz coloca_a_lorna_2		;8d81   ; repite desde 0x8D77, 3 vueltas: la rutina: recogida guardada
	scf			;8d83   ; acarreo: coloca_a_lorna dice que no
	ret			;8d84   ; sale con acarreo de coloca_a_lorna
disparo_guardado:		; Gasta uno de los que quedan
	ld a,(0c363h)		;8d85   ; si se pulsa disparo
	or a			;8d88   ; si se pulsa disparo: es cero?
	scf			;8d89   ; acarreo: disparo_guardado dice que no
	ret z			;8d8a   ; sale de disparo_guardado si es cero
	ld a,(0c304h)		;8d8b   ; los disparos que quedan
	or a			;8d8e   ; los disparos que quedan: es cero?
	scf			;8d8f   ; acarreo: disparo_guardado dice que no
	ret z			;8d90   ; sale de disparo_guardado si es cero
	sub 001h		;8d91   ; los disparos que quedan - 1
	adc a,000h		;8d93   ; los disparos que quedan + 0, con el acarreo
	ld (0c304h),a		;8d95   ; guarda los disparos que quedan
	ld a,000h		;8d98   ; 0, para la espera entre disparos
	ld (079a7h),a		;8d9a   ; guarda la espera entre disparos
	push hl			;8d9d   ; guarda HL mientras llama a pide_un_sonido
	ld bc,disparo_que_vuela		;8d9e
	ld (hl),c			;8da1   ; guarda hacia el fondo, byte bajo
	inc hl			;8da2   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8da3   ; guarda hacia el fondo, byte alto
	inc hl			;8da4   ; HL al byte siguiente, para la proxima
	ld de,(078a3h)		;8da5   ; donde esta la moto
	ld a,e			;8da9   ; donde esta la moto, byte bajo, a A
	sub 004h		;8daa   ; donde esta la moto, byte bajo - 4
	ld (hl),a			;8dac   ; lo guarda donde apunta HL: donde esta la moto
	inc hl			;8dad   ; HL al byte siguiente, que es el que toca
	ld a,d			;8dae   ; donde esta la moto, byte alto, a A
	add a,008h		;8daf   ; donde esta la moto, byte alto + 8
	ld (hl),a			;8db1   ; lo guarda donde apunta HL
	inc hl			;8db2   ; HL al byte siguiente, para la proxima
	ld de,(078a5h)		;8db3   ; lo que se ha avanzado
	ex de,hl			;8db7   ; HL pasa a DE: lo que se ha avanzado
	ld bc,(079a8h)		;8db8   ; lo que avanza el disparo
	add hl,bc			;8dbc   ; lo que se ha avanzado + lo que avanza el disparo
	ex de,hl			;8dbd   ; HL pasa a DE: lo que avanza el disparo
	inc bc			;8dbe   ; BC, uno mas de lo que avanza el disparo
	inc bc			;8dbf   ; BC, uno mas de lo que avanza el disparo
	ld (079a8h),bc		;8dc0   ; guarda lo que avanza el disparo
	ld (hl),e			;8dc4   ; guarda lo que se ha avanzado, byte bajo
	inc hl			;8dc5   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8dc6   ; guarda lo que se ha avanzado, byte alto
	inc hl			;8dc7   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8dc8
	inc hl			;8dca   ; HL al byte siguiente, para la proxima
	ld d,012h		;8dcb
	ld e,00ah		;8dcd
	ld a,(0c362h)		;8dcf   ; si se pulsa derecha
	or a			;8dd2   ; si se pulsa derecha: es cero?
	jr nz,disparo_guardado_1		;8dd3   ; no: adelante, a 0x8DE3
	ld d,012h		;8dd5
	ld e,0f6h		;8dd7
	ld a,(0c361h)		;8dd9   ; si se pulsa izquierda
	or a			;8ddc   ; si se pulsa izquierda: es cero?
	jr nz,disparo_guardado_1		;8ddd   ; no: adelante, a 0x8DE3
	ld d,012h		;8ddf
	ld e,000h		;8de1
disparo_guardado_1:
	ld (hl),d			;8de3
	inc hl			;8de4   ; HL al byte siguiente, para la proxima
	inc hl			;8de5   ; HL al byte siguiente, para la proxima
	inc hl			;8de6   ; HL al byte siguiente, que es el que toca
	xor a			;8de7   ; A a cero, y sin acarreo
	ld (hl),e			;8de8
	inc hl			;8de9   ; HL al byte siguiente, que es el que toca
	xor a			;8dea   ; A a cero, y sin acarreo
	ld (hl),a			;8deb   ; lo guarda donde apunta HL
	inc hl			;8dec   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8ded   ; lo guarda donde apunta HL
	inc hl			;8dee   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8def   ; lo guarda donde apunta HL
	inc hl			;8df0   ; HL al byte siguiente, que es el que toca
	ld (hl),020h		;8df1
	inc hl			;8df3   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8df4   ; lo guarda donde apunta HL
	ld a,005h		;8df5
	call pide_un_sonido		;8df7   ; si no suena otro de mas prisa
	pop hl			;8dfa   ; HL otra vez, como en 0x8D9D
disparo_que_vuela:		; Hacia el fondo
	push hl			;8dfb   ; guarda HL mientras llama a marca_un_disparo_tuyo
el_que_te_agarra:		; El que te agarra
	inc hl			;8dfc   ; HL al byte siguiente, para la proxima
	inc hl			;8dfd   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8dfe   ; E, byte bajo de la direccion leida
	inc hl			;8dff   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8e00   ; D, byte alto de la direccion leida
	inc hl			;8e01   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8e02   ; lee el byte que toca
	inc hl			;8e03   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8e04
	ld l,a			;8e05
	call marca_un_disparo_tuyo		;8e06   ; marca un disparo tuyo
	pop hl			;8e09   ; HL otra vez: acelera y mueve una ficha
	call acelera_y_mueve_una_ficha		;8e0a   ; acelera y mueve una ficha
	ret nc			;8e0d   ; sale de el_que_te_agarra si acelera_y_mueve_una_ficha vuelve con NC
	ld bc,disparo_guardado		;8e0e
	ld (hl),c			;8e11   ; guarda gasta uno de los que quedan, byte bajo
	inc hl			;8e12   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8e13   ; guarda gasta uno de los que quedan, byte alto
	scf			;8e14   ; acarreo: el_que_te_agarra dice que no
	ret			;8e15   ; sale con acarreo de el_que_te_agarra
mueve_una_ficha:		; Con velocidad y resto, en las tres direcciones
	push hl			;8e16   ; guarda HL: hace falta para otra cosa
	ld bc,0000ah		;8e17   ; 10: para sumarlo
	add hl,bc			;8e1a   ; HL + 10: para sumarlo
	ld a,(hl)			;8e1b   ; lee el byte que toca
	inc hl			;8e1c   ; HL al byte siguiente, para la proxima
	or a			;8e1d   ; 10: para sumarlo: es cero?
	jp p,mueve_una_ficha_1		;8e1e   ; avanza en positivo: se reparte sin cambiar el signo
	neg		;8e21   ; 10: para sumarlo, con el signo cambiado
	add a,(hl)			;8e23   ; 10: para sumarlo + 10: para sumarlo
	ld e,a			;8e24   ; 10: para sumarlo + 10: para sumarlo, a E
	srl e		;8e25   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl e		;8e27   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl e		;8e29   ; 10: para sumarlo + 10: para sumarlo: entre 2
	and 007h		;8e2b   ; 10: para sumarlo + 10: para sumarlo: solo los bits de 7
	ld (hl),a			;8e2d   ; lo guarda donde apunta HL
	inc hl			;8e2e   ; HL al byte siguiente, para la proxima
	ld a,e			;8e2f   ; 10: para sumarlo + 10: para sumarlo, a A
	neg		;8e30   ; 10: para sumarlo + 10: para sumarlo, con el signo cambiado
	ld e,a			;8e32   ; 10: para sumarlo + 10: para sumarlo, a E
	jr mueve_una_ficha_2		;8e33   ; adelante, a 0x8E41: avanza en positivo
mueve_una_ficha_1:
	add a,(hl)			;8e35   ; 10: para sumarlo + 10: para sumarlo
	ld e,a			;8e36   ; 10: para sumarlo + 10: para sumarlo, a E
	srl e		;8e37   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl e		;8e39   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl e		;8e3b   ; 10: para sumarlo + 10: para sumarlo: entre 2
	and 007h		;8e3d   ; 10: para sumarlo + 10: para sumarlo: solo los bits de 7
	ld (hl),a			;8e3f   ; lo guarda donde apunta HL
	inc hl			;8e40   ; HL al byte siguiente, que es el que toca
mueve_una_ficha_2:
	ld a,(hl)			;8e41   ; lee el byte que toca
	add a,004h		;8e42   ; 10: para sumarlo + 4
	inc hl			;8e44   ; HL al byte siguiente, para la proxima
	or a			;8e45   ; 10: para sumarlo: es cero?
	jp p,mueve_una_ficha_3		;8e46   ; avanza en positivo: se reparte sin cambiar el signo
	neg		;8e49   ; 10: para sumarlo, con el signo cambiado
	add a,(hl)			;8e4b   ; 10: para sumarlo + 10: para sumarlo
	ld d,a			;8e4c   ; 10: para sumarlo + 10: para sumarlo, a D
	srl d		;8e4d   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl d		;8e4f   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl d		;8e51   ; 10: para sumarlo + 10: para sumarlo: entre 2
	and 007h		;8e53   ; 10: para sumarlo + 10: para sumarlo: solo los bits de 7
	ld (hl),a			;8e55   ; lo guarda donde apunta HL
	inc hl			;8e56   ; HL al byte siguiente, para la proxima
	ld a,d			;8e57   ; 10: para sumarlo + 10: para sumarlo, a A
	neg		;8e58   ; 10: para sumarlo + 10: para sumarlo, con el signo cambiado
	ld d,a			;8e5a   ; 10: para sumarlo + 10: para sumarlo, a D
	jr mueve_una_ficha_4		;8e5b   ; adelante, a 0x8E69
mueve_una_ficha_3:
	add a,(hl)			;8e5d   ; 10: para sumarlo + 10: para sumarlo
	ld d,a			;8e5e   ; 10: para sumarlo + 10: para sumarlo, a D
	srl d		;8e5f   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl d		;8e61   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl d		;8e63   ; 10: para sumarlo + 10: para sumarlo: entre 2
	and 007h		;8e65   ; 10: para sumarlo + 10: para sumarlo: solo los bits de 7
	ld (hl),a			;8e67   ; lo guarda donde apunta HL
	inc hl			;8e68   ; HL al byte siguiente, que es el que toca
mueve_una_ficha_4:
	ld a,(hl)			;8e69   ; lee el byte que toca
	inc hl			;8e6a   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;8e6b   ; 10: para sumarlo + 10: para sumarlo
	ld c,a			;8e6c   ; 10: para sumarlo + 10: para sumarlo, a C
	srl c		;8e6d   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl c		;8e6f   ; 10: para sumarlo + 10: para sumarlo: entre 2
	srl c		;8e71   ; 10: para sumarlo + 10: para sumarlo: entre 2
	and 007h		;8e73   ; 10: para sumarlo + 10: para sumarlo: solo los bits de 7
	ld (hl),a			;8e75   ; lo guarda donde apunta HL
	inc hl			;8e76   ; HL al byte siguiente, para la proxima
	ld a,c			;8e77   ; 10: para sumarlo + 10: para sumarlo, a A
	ex af,af'			;8e78   ; guarda A en el otro juego
	ld c,00eh		;8e79
	and a			;8e7b   ; quita el acarreo antes de restar
	sbc hl,bc		;8e7c   ; 10: para sumarlo - BC
	ld a,(hl)			;8e7e   ; lee el byte que toca
	add a,e			;8e7f   ; 10: para sumarlo + 10: para sumarlo + 10: para sumarlo
	cp 054h		;8e80   ; 10: para sumarlo + 10: 0x54?
	jr c,mueve_una_ficha_5		;8e82   ; si: adelante, a 0x8E8A
	ld a,054h		;8e84   ; 0x54, para guardarlo donde apunta HL
	jp p,mueve_una_ficha_5		;8e86   ; se ha pasado de la derecha: se queda en el borde
	xor a			;8e89   ; A a cero, y sin acarreo
mueve_una_ficha_5:
	ld (hl),a			;8e8a   ; lo guarda donde apunta HL
	inc hl			;8e8b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8e8c   ; lee el byte que toca
	add a,d			;8e8d   ; 10: para sumarlo + 10: para sumarlo + 10: para sumarlo
	cp 048h		;8e8e   ; 10: para sumarlo + 10: 0x48?
	jr c,mueve_una_ficha_6		;8e90   ; si: adelante, a 0x8E98
	ld a,048h		;8e92   ; 0x48, para guardarlo donde apunta HL
	jp p,mueve_una_ficha_6		;8e94   ; se ha pasado de abajo: se queda en el borde
	xor a			;8e97   ; A a cero, y sin acarreo
mueve_una_ficha_6:
	ld (hl),a			;8e98   ; lo guarda donde apunta HL
	inc hl			;8e99   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8e9a   ; E, byte bajo de la direccion leida
	inc hl			;8e9b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8e9c   ; D, byte alto de la direccion leida
	ex de,hl			;8e9d   ; HL pasa a DE, y al reves
	ex af,af'			;8e9e   ; recupera el A guardado
	ld c,a			;8e9f   ; 10: para sumarlo + 10: para sumarlo, a C
	add hl,bc			;8ea0   ; HL + BC
	ex de,hl			;8ea1   ; HL pasa a DE, y al reves
	ld (hl),d			;8ea2   ; guarda D en 10: para sumarlo
	dec hl			;8ea3   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),e			;8ea4   ; guarda E en 10: para sumarlo
	inc de			;8ea5   ; DE al byte siguiente, para la proxima
	inc de			;8ea6   ; DE al byte siguiente, para la proxima
	ld hl,(078a5h)		;8ea7   ; lo que se ha avanzado
	ex de,hl			;8eaa   ; HL pasa a DE: lo que se ha avanzado
	sbc hl,de		;8eab   ; HL - lo que se ha avanzado
	ex de,hl			;8ead   ; HL pasa a DE, y al reves
	pop hl			;8eae   ; HL otra vez, como en 0x8E16
	ret c			;8eaf   ; sale de mueve_una_ficha si hay acarreo
	ld a,d			;8eb0
	or a			;8eb1   ; sin acarreo
	scf			;8eb2   ; acarreo: mueve_una_ficha dice que no
	ret nz			;8eb3   ; sale de mueve_una_ficha si no es cero
	ld a,e			;8eb4
	cp 010h		;8eb5   ; 0x10?
	ccf			;8eb7   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;8eb8   ; sale con el acarreo del reves de mueve_una_ficha
acelera_y_mueve_una_ficha:		; Acelera y mueve una ficha
	ld bc,0000ch		;8eb9   ; 12: para sumarlo
	add hl,bc			;8ebc   ; HL + 12: para sumarlo
	ld a,(hl)			;8ebd   ; lee el byte que toca
	inc hl			;8ebe   ; HL al byte siguiente, para la proxima
	or a			;8ebf   ; 12: para sumarlo: es cero?
	ld a,004h		;8ec0   ; 4, para guardarlo donde apunta HL
	jp m,acelera_y_mueve_una_ficha_1		;8ec2   ; viene hacia la moto: gana velocidad
	neg		;8ec5   ; 4, para guardarlo donde apunta HL, con el signo cambiado
acelera_y_mueve_una_ficha_1:
	add a,(hl)			;8ec7   ; 4, para guardarlo donde apunta HL + 12: para sumarlo
	ld (hl),a			;8ec8   ; lo guarda donde apunta HL
	and a			;8ec9   ; mira si A es cero
	inc c			;8eca   ; 12: para sumarlo, byte bajo + 1
	sbc hl,bc		;8ecb   ; 12: para sumarlo - 12: para sumarlo
	jp mueve_una_ficha		;8ecd   ; con velocidad y resto, en las tres direcciones
lee_el_guion:		; Lo que toca a esta distancia
	ld hl,(078a5h)		;8ed0   ; lo que se ha avanzado
	ld de,(06d6ch)		;8ed3   ; a que distancia toca lo siguiente
	sbc hl,de		;8ed7   ; lo que se ha avanzado - a que distancia toca lo siguiente
	ret c			;8ed9   ; sale de lee_el_guion si hay acarreo: a que distancia toca lo siguiente
	ld hl,(06d6eh)		;8eda   ; por donde va el guion
lee_el_guion_1:
	ld a,(hl)			;8edd   ; lee por donde va el guion
	inc hl			;8ede   ; HL al byte siguiente de por donde va el guion
	cp 000h		;8edf   ; por donde va el guion: 0?
	jr z,$+38		;8ee1   ; si: adelante, a 0x8F07: por donde va el guion
	cp 0ffh		;8ee3   ; es 0xFF?
	jr nz,$+10		;8ee5   ; no: adelante, a 0x8EEF
	ld a,001h		;8ee7   ; 1, para si se ha llegado al final
	ld (07991h),a		;8ee9   ; guarda si se ha llegado al final
	jr $+27		;8eec   ; adelante, a 0x8F07: por donde va el guion

; ----------------------------------------------------------------------
; DATOS suelto_8EEE: Un byte que nadie usa
;   0x8eee..0x8eef  (1 bytes)
DATA_suelto_8EEE:
	defb 0c9h	; 8eee

; ======================================================================
; CODIGO 0x8eef..0x8f1d  (46 bytes)
; ======================================================================


lee_el_guion_2:
	push hl			;8eef   ; guarda HL: hace falta para otra cosa
	ld c,a			;8ef0   ; por donde va el guion, a C
	and 007h		;8ef1   ; por donde va el guion: solo los bits de 7
	add a,a			;8ef3   ; por donde va el guion + por donde va el guion
	ld e,a			;8ef4   ; por donde va el guion + por donde va el guion, a E
	ld d,000h		;8ef5   ; D a cero: solo cuenta E
	ld hl,08f1dh		;8ef7   ; tres rutinas
	add hl,de			;8efa   ; tres rutinas + DE
	ld a,(hl)			;8efb   ; lee tres rutinas
	inc hl			;8efc   ; HL al byte siguiente de tres rutinas
	ld h,(hl)			;8efd   ; H, de tres rutinas
	ld l,a			;8efe   ; tres rutinas, a L
	ld a,c			;8eff   ; por donde va el guion, a A
	ld (08f05h),hl		;8f00   ; lo escribe dentro de la instruccion de 0x8F04
	pop hl			;8f03   ; HL otra vez, como en 0x8EEF
	call 0003fh		;8f04
lee_el_guion_3:
	ld a,(hl)			;8f07   ; lee el byte que toca
	inc hl			;8f08   ; HL al byte siguiente, para la proxima
	or a			;8f09   ; A es cero?
	jr z,$-45		;8f0a   ; si: atras, a 0x8EDD
	ld (06d6eh),hl		;8f0c   ; guarda por donde va el guion
	ld l,a			;8f0f
	ld h,000h		;8f10   ; H a cero, para multiplicar solo L
	add hl,hl			;8f12   ; x 4: por donde va el guion
	add hl,hl			;8f13   ; x 4: por donde va el guion
	ld de,(06d6ch)		;8f14   ; a que distancia toca lo siguiente
	add hl,de			;8f18   ; HL + a que distancia toca lo siguiente
	ld (06d6ch),hl		;8f19   ; guarda a que distancia toca lo siguiente
	ret			;8f1c   ; fin de lee_el_guion

; ----------------------------------------------------------------------
; DATOS que_hay_en_el_guion: Tres rutinas
;   0x8f1d..0x8f23  (6 bytes)
DATA_que_hay_en_el_guion:
	defb 023h,08fh,027h,08fh,02bh,08fh	; 8f1d

; ======================================================================
; CODIGO 0x8f23..0x95cb  (1704 bytes)
; ======================================================================


guion_recogida:		; Guion recogida
	ld (07994h),a		;8f23   ; guarda que recogida toca
	ret			;8f26   ; fin de guion_recogida
guion_segundo_dato:		; Guion segundo dato
	ld (07995h),a		;8f27   ; guarda el segundo dato del guion
	ret			;8f2a   ; fin de guion_segundo_dato
guion_enemigo:		; Guion enemigo
	srl a		;8f2b   ; A: entre 2
	srl a		;8f2d   ; A: entre 2
	srl a		;8f2f   ; A: entre 2
	ld c,a			;8f31
	ld b,000h		;8f32   ; B a cero: solo cuenta C
	ex de,hl			;8f34   ; HL pasa a DE, y al reves
	ld hl,07996h		;8f35   ; que enemigos tocan
	add hl,bc			;8f38   ; que enemigos tocan + BC
	ex de,hl			;8f39   ; HL pasa a DE: que enemigos tocan
	ldi		;8f3a   ; copia un byte a que enemigos tocan
	ret			;8f3c   ; fin de guion_enemigo
recogida_guardada:		; Recogida guardada
	ld a,(07994h)		;8f3d   ; que recogida toca
	or a			;8f40   ; que recogida toca: es cero?
	scf			;8f41   ; acarreo: recogida_guardada dice que no
	ret z			;8f42   ; sale de recogida_guardada si es cero
	ld bc,recogida_que_se_acerca		;8f43
	ld (hl),c			;8f46   ; guarda recogida que se acerca, byte bajo
	inc hl			;8f47   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8f48   ; guarda recogida que se acerca, byte alto
	inc hl			;8f49   ; HL al byte siguiente, para la proxima
	and 038h		;8f4a   ; que recogida toca: solo los bits de 0x38
	srl a		;8f4c   ; que recogida toca: entre 2
	ld c,a			;8f4e   ; que recogida toca, a C
	add a,a			;8f4f   ; que recogida toca + que recogida toca
	add a,c			;8f50   ; que recogida toca + que recogida toca + que recogida toca
	ld (hl),a			;8f51   ; lo guarda donde apunta HL
	inc hl			;8f52   ; HL al byte siguiente, que es el que toca
	ld a,028h		;8f53   ; 0x28, para guardarlo donde apunta HL
	ld (hl),a			;8f55   ; lo guarda donde apunta HL
	inc hl			;8f56   ; HL al byte siguiente, para la proxima
	push hl			;8f57   ; guarda HL: hace falta para otra cosa (lo que se ha avanzado)
	ld hl,(078a5h)		;8f58   ; lo que se ha avanzado
	ld de,0000bh		;8f5b   ; 11: para sumarlo
	add hl,de			;8f5e   ; lo que se ha avanzado + 11: para sumarlo
	ex de,hl			;8f5f   ; HL pasa a DE: lo que se ha avanzado
	pop hl			;8f60   ; HL otra vez, como en 0x8F57
	ld (hl),e			;8f61   ; guarda lo que se ha avanzado, byte bajo
	inc hl			;8f62   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8f63   ; guarda lo que se ha avanzado, byte alto
	inc hl			;8f64   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8f65
	inc hl			;8f67   ; HL al byte siguiente, para la proxima
	ld a,(07994h)		;8f68   ; que recogida toca
	rlc a		;8f6b   ; que recogida toca: gira a la izquierda
	rlc a		;8f6d   ; que recogida toca: gira a la izquierda
	and 003h		;8f6f   ; que recogida toca: solo los bits de 3
	ld c,a			;8f71   ; que recogida toca, a C
	add a,a			;8f72   ; que recogida toca + que recogida toca
	add a,a			;8f73   ; que recogida toca + que recogida toca + que recogida toca + que recogida toca
	add a,016h		;8f74   ; que recogida toca + que + que recogida toca + que + 0x16
	ld (hl),a			;8f76   ; lo guarda donde apunta HL
	inc hl			;8f77   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;8f78   ; guarda que recogida toca
	inc hl			;8f79   ; HL al byte siguiente, para la proxima
	inc hl			;8f7a   ; HL al byte siguiente, que es el que toca
	xor a			;8f7b   ; A a cero, y sin acarreo
	ld (hl),a			;8f7c   ; lo guarda donde apunta HL
	inc hl			;8f7d   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8f7e   ; lo guarda donde apunta HL
	inc hl			;8f7f   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8f80   ; lo guarda donde apunta HL
	inc hl			;8f81   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8f82   ; lo guarda donde apunta HL
	inc hl			;8f83   ; HL al byte siguiente, que es el que toca
	ld (hl),006h		;8f84
	inc hl			;8f86   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8f87   ; lo guarda donde apunta HL
	xor a			;8f88   ; A a cero, para que recogida toca
	ld (07994h),a		;8f89   ; guarda que recogida toca
	ret			;8f8c   ; fin de recogida_guardada
recogida_que_se_acerca:		; Recogida que se acerca
	push hl			;8f8d   ; guarda HL mientras llama a que_hay_en_un_sitio
	inc hl			;8f8e   ; HL al byte siguiente, para la proxima
	inc hl			;8f8f   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8f90   ; E, byte bajo de la direccion leida
	inc hl			;8f91   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8f92   ; D, byte alto de la direccion leida
	inc hl			;8f93   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8f94   ; lee el byte que toca
	inc hl			;8f95   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8f96
	ld l,a			;8f97
	ld bc,00303h		;8f98
	call que_hay_en_un_sitio		;8f9b   ; cerca de la moto, en fino
	pop hl			;8f9e   ; HL otra vez: acelera y mueve una ficha
	cp 085h		;8f9f   ; 0x85?
	jr z,recogida_cogida		;8fa1   ; si: una vida, disparos o energia
	call acelera_y_mueve_una_ficha		;8fa3   ; acelera y mueve una ficha
	jp c,recogida_que_se_guarda		;8fa6   ; si: recogida que se guarda
	inc hl			;8fa9   ; HL al byte siguiente, para la proxima
	inc hl			;8faa   ; HL al byte siguiente, que es el que toca
	ld de,(078a3h)		;8fab   ; donde esta la moto
	ld a,(hl)			;8faf   ; lee el byte que toca
	inc hl			;8fb0   ; HL al byte siguiente, para la proxima
	sub 003h		;8fb1   ; A - 3
	sub e			;8fb3   ; A - donde esta la moto, byte bajo
	ret nc			;8fb4   ; sale de recogida_que_se_acerca si no hay acarreo
	neg		;8fb5   ; A, con el signo cambiado
	cp 014h		;8fb7   ; 0x14?
	ret nc			;8fb9   ; sale de recogida_que_se_acerca si es mayor o igual
	ld a,(hl)			;8fba   ; lee el byte que toca
	inc hl			;8fbb   ; HL al byte siguiente, para la proxima
	sub 014h		;8fbc   ; A - 0x14
	sub d			;8fbe   ; A - donde esta la moto, byte alto
	ret nc			;8fbf   ; sale de recogida_que_se_acerca si no hay acarreo
	neg		;8fc0   ; A, con el signo cambiado
	cp 028h		;8fc2   ; 0x28?
	ret nc			;8fc4   ; sale de recogida_que_se_acerca si es mayor o igual
	ld e,(hl)			;8fc5   ; E, byte bajo: lo que se ha avanzado
	inc hl			;8fc6   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8fc7   ; D, byte alto: lo que se ha avanzado
	ex de,hl			;8fc8   ; HL pasa a DE, y al reves
	ld bc,(078a5h)		;8fc9   ; lo que se ha avanzado
	and a			;8fcd   ; quita el acarreo antes de restar
	sbc hl,bc		;8fce   ; HL - lo que se ha avanzado
	ccf			;8fd0   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;8fd1   ; sale de recogida_que_se_acerca si no hay acarreo
	ld a,l			;8fd2
	cp 003h		;8fd3   ; 3?
	ret nc			;8fd5   ; sale de recogida_que_se_acerca si es mayor o igual
	ld bc,00009h		;8fd6   ; 9: para sumarlo
	ex de,hl			;8fd9   ; HL pasa a DE, y al reves
	add hl,bc			;8fda   ; HL + 9: para sumarlo
	ld (hl),009h		;8fdb   ; 9, en 9: para sumarlo
	inc hl			;8fdd   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8fde   ; 0, en 9: para sumarlo
	ld bc,0000fh		;8fe0   ; 15: para restarlo
	and a			;8fe3   ; quita el acarreo antes de restar
	sbc hl,bc		;8fe4   ; 9: para sumarlo - 15: para restarlo
recogida_cogida:		; Una vida, disparos o energia
	push hl			;8fe6   ; guarda HL mientras llama a pide_un_sonido
	ld a,001h		;8fe7
	call pide_un_sonido		;8fe9   ; si no suena otro de mas prisa
	pop hl			;8fec   ; HL otra vez: la rutina: recogida que se apaga
empieza_una_voltereta:		; Empieza una voltereta
	ld de,recogida_que_se_apaga		;8fed   ; la rutina: recogida que se apaga
	ld (hl),e			;8ff0   ; guarda recogida que se apaga, byte bajo
	inc hl			;8ff1   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8ff2   ; guarda recogida que se apaga, byte alto
	ld bc,00008h		;8ff3   ; 8: para sumarlo
	add hl,bc			;8ff6   ; HL + 8: para sumarlo
	ld a,019h		;8ff7   ; 0x19, para guardarlo donde apunta HL
	ld (hl),a			;8ff9   ; lo guarda donde apunta HL
	dec hl			;8ffa   ; HL, al byte de antes de 8: para sumarlo
	ld b,(hl)			;8ffb   ; B, de 8: para sumarlo
	push bc			;8ffc   ; guarda BC, que saldra en A y banderas
	ld (hl),a			;8ffd   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8ffe   ; de la lista de su animacion
	dec hl			;9001   ; HL, al byte de antes
	ld (hl),a			;9002   ; lo guarda donde apunta HL: de la lista de su animacion
	pop af			;9003   ; A y banderas, con lo que habia en BC
	cp 000h		;9004   ; 0?
	jr nz,empieza_una_voltereta_1		;9006   ; no: adelante, a 0x9014: los disparos que quedan
	ld hl,0c306h		;9008   ; las vidas
	ld a,(hl)			;900b   ; lee las vidas
	cp 004h		;900c   ; las vidas: 4?
	jr nc,empieza_una_voltereta_3		;900e   ; no: adelante, a 0x9027: la energia
	inc a			;9010   ; las vidas + 1
	ld (hl),a			;9011   ; lo guarda en las vidas
	and a			;9012   ; sale sin acarreo, y con Z si A es cero
	ret			;9013   ; sale con Z si A es cero, y sin acarreo de empieza_una_voltereta
empieza_una_voltereta_1:
	cp 002h		;9014   ; 2?
	jr nz,empieza_una_voltereta_3		;9016   ; no: adelante, a 0x9027: la energia
	ld hl,0c304h		;9018   ; los disparos que quedan
	ld a,(hl)			;901b   ; lee los disparos que quedan
	add a,040h		;901c   ; los disparos que quedan + 0x40
	cp 060h		;901e   ; los disparos que quedan: 0x60?
	jr c,empieza_una_voltereta_2		;9020   ; si: adelante, a 0x9024
	ld a,060h		;9022   ; 0x60, para guardarlo en los disparos que quedan
empieza_una_voltereta_2:
	ld (hl),a			;9024   ; lo guarda en los disparos que quedan
	and a			;9025   ; sale sin acarreo, y con Z si A es cero
	ret			;9026   ; sale con Z si A es cero, y sin acarreo de empieza_una_voltereta
empieza_una_voltereta_3:
	ld hl,0c302h		;9027   ; la energia
	ld a,(hl)			;902a   ; lee la energia
	add a,028h		;902b   ; la energia + 0x28
	cp 03fh		;902d   ; la energia: 0x3F?
	jr c,empieza_una_voltereta_4		;902f   ; si: adelante, a 0x9033
	ld a,03fh		;9031   ; 0x3F, para guardarlo en la energia
empieza_una_voltereta_4:
	ld (hl),a			;9033   ; lo guarda en la energia
	and a			;9034   ; sale sin acarreo, y con Z si A es cero
	ret			;9035   ; sale con Z si A es cero, y sin acarreo de empieza_una_voltereta
recogida_que_se_apaga:		; Recogida que se apaga
	call acelera_y_mueve_una_ficha		;9036   ; acelera y mueve una ficha
	jr c,recogida_que_se_guarda		;9039   ; si: recogida que se guarda
	ld bc,00008h		;903b   ; 8: para sumarlo
	add hl,bc			;903e   ; HL + 8: para sumarlo
	call siguiente_dibujo		;903f   ; de la lista de su animacion
	dec hl			;9042   ; HL, al byte de antes
	ld (hl),a			;9043   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9044   ; sale de recogida_que_se_apaga si no hay acarreo: de la lista de su animacion
	ld c,007h		;9045   ; 7, para recogida guardada, byte bajo
	and a			;9047   ; quita el acarreo antes de restar
	sbc hl,bc		;9048   ; HL - BC
recogida_que_se_guarda:		; Recogida que se guarda
	ld bc,recogida_guardada		;904a
	ld (hl),c			;904d   ; guarda recogida guardada, byte bajo
	inc hl			;904e   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;904f   ; guarda recogida guardada, byte alto
	and a			;9050   ; sale sin acarreo, y con Z si A es cero
	ret			;9051   ; sale con Z si A es cero, y sin acarreo de recogida_que_se_guarda
enemigo_guardado:		; Enemigo guardado
	ld bc,00010h		;9052   ; 16: para sumarlo
	add hl,bc			;9055   ; HL + 16: para sumarlo
	ld e,(hl)			;9056   ; E, de 16: para sumarlo
	ld d,000h		;9057
	sbc hl,bc		;9059   ; 16: para sumarlo - 16: para sumarlo
	ex de,hl			;905b   ; HL pasa a DE, y al reves
	ld bc,07996h		;905c   ; que enemigos tocan
	add hl,bc			;905f   ; HL + que enemigos tocan
	call numero_al_azar		;9060   ; numero al azar
	ld a,(hl)			;9063   ; lee el byte que toca
	or a			;9064   ; sin acarreo
	scf			;9065   ; acarreo: enemigo_guardado dice que no
	ret z			;9066   ; sale de enemigo_guardado si es cero
	and 00fh		;9067   ; A: solo los bits de 0x0F
	or 030h		;9069   ; A, con los bits de 0x30 puestos
	and b			;906b
	scf			;906c   ; acarreo: enemigo_guardado dice que no
	ret nz			;906d   ; sale de enemigo_guardado si no es cero
	ex de,hl			;906e   ; HL pasa a DE, y al reves
	ld bc,enemigo_que_se_acerca		;906f
	ld (hl),c			;9072   ; guarda enemigo que se acerca, byte bajo
	inc hl			;9073   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9074   ; guarda enemigo que se acerca, byte alto
	inc hl			;9075   ; HL al byte siguiente, para la proxima
	call numero_al_azar		;9076   ; numero al azar
	ld a,c			;9079
enemigo_guardado_1:
	cp 054h		;907a   ; 0x54?
	jr c,enemigo_guardado_2		;907c   ; si: adelante, a 0x9082
	sub 054h		;907e   ; A - 0x54
	jr enemigo_guardado_1		;9080   ; atras, a 0x907A
enemigo_guardado_2:
	ld (hl),a			;9082   ; lo guarda donde apunta HL
	inc hl			;9083   ; HL al byte siguiente, para la proxima
	ld a,b			;9084
enemigo_guardado_3:
	cp 048h		;9085   ; 0x48?
	jr c,enemigo_guardado_4		;9087   ; si: adelante, a 0x908D
	sub 048h		;9089   ; A - 0x48
	jr enemigo_guardado_3		;908b   ; atras, a 0x9085
enemigo_guardado_4:
	ld (hl),a			;908d   ; lo guarda donde apunta HL
	inc hl			;908e   ; HL al byte siguiente, para la proxima
	ld a,(de)			;908f   ; lee el byte que toca
	push af			;9090   ; guarda A y banderas: hace falta para otra cosa (lo que se ha avanzado)
	and 070h		;9091   ; A: solo los bits de 0x70
	cp 050h		;9093   ; 0x50?
	ld de,(078a5h)		;9095   ; lo que se ha avanzado
	jr nc,enemigo_guardado_5		;9099   ; no: adelante, a 0x90A1
	ex de,hl			;909b   ; HL pasa a DE: lo que se ha avanzado
	ld bc,0000ch		;909c   ; 12: para sumarlo
	add hl,bc			;909f   ; lo que se ha avanzado + 12: para sumarlo
	ex de,hl			;90a0   ; HL pasa a DE, y al reves
enemigo_guardado_5:
	ld (hl),e			;90a1   ; guarda lo que se ha avanzado, byte bajo
	inc hl			;90a2   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;90a3   ; guarda lo que se ha avanzado, byte alto
	inc hl			;90a4   ; HL al byte siguiente, que es el que toca
	xor a			;90a5   ; A a cero, y sin acarreo
	ld (hl),a			;90a6   ; lo guarda donde apunta HL
	inc hl			;90a7   ; HL al byte siguiente, para la proxima
	pop af			;90a8   ; A y banderas otra vez, como en 0x9090
	push af			;90a9   ; guarda A y banderas: hace falta para otra cosa
	bit 7,a		;90aa   ; bit 7 de A?
	ld a,032h		;90ac   ; 0x32, para guardarlo donde apunta HL
	jr z,enemigo_guardado_6		;90ae   ; si: adelante, a 0x90B2
	ld a,03eh		;90b0   ; 0x3E, para guardarlo donde apunta HL
enemigo_guardado_6:
	ld (hl),a			;90b2   ; lo guarda donde apunta HL
	inc hl			;90b3   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;90b4   ; lo guarda donde apunta HL
	inc hl			;90b5   ; HL al byte siguiente, que es el que toca
	ld (hl),01eh		;90b6
	inc hl			;90b8   ; HL al byte siguiente, que es el que toca
	xor a			;90b9   ; A a cero, y sin acarreo
	ld (hl),a			;90ba   ; lo guarda donde apunta HL
	inc hl			;90bb   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;90bc   ; lo guarda donde apunta HL
	inc hl			;90bd   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;90be   ; lo guarda donde apunta HL
	inc hl			;90bf   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;90c0   ; lo guarda donde apunta HL
	inc hl			;90c1   ; HL al byte siguiente, para la proxima
	pop af			;90c2   ; A y banderas otra vez, como en 0x90A9
	srl a		;90c3   ; entre 16: A y banderas otra vez, como
	srl a		;90c5   ; entre 16: A y banderas otra vez, como
	srl a		;90c7   ; entre 16: A y banderas otra vez, como
	srl a		;90c9   ; entre 16: A y banderas otra vez, como
	and 007h		;90cb   ; A: solo los bits de 7
	add a,003h		;90cd   ; A + 3
	ld (hl),a			;90cf   ; lo guarda donde apunta HL
	inc hl			;90d0   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;90d1
	and a			;90d3   ; sale sin acarreo, y con Z si A es cero
	ret			;90d4   ; sale con Z si A es cero, y sin acarreo de enemigo_guardado
enemigo_que_se_acerca:		; Enemigo que se acerca
	push hl			;90d5   ; guarda HL: hace falta para otra cosa
	ld bc,00004h		;90d6   ; 4: para sumarlo
	add hl,bc			;90d9   ; HL + 4: para sumarlo
	ld e,(hl)			;90da   ; E, byte bajo: lo que se ha avanzado
	inc hl			;90db   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;90dc   ; D, byte alto: lo que se ha avanzado
	ld bc,(078a5h)		;90dd   ; lo que se ha avanzado
	ex de,hl			;90e1   ; HL pasa a DE: lo que se ha avanzado
	sbc hl,bc		;90e2   ; HL - lo que se ha avanzado
	jr c,vuela_el_robot_1		;90e4   ; si: adelante, a 0x9115: aparta al enemigo de los arboles
	ld a,l			;90e6
	cp 001h		;90e7   ; 1?
	jr nc,vuela_el_robot_1		;90e9   ; no: adelante, a 0x9115: aparta al enemigo de los arboles
	ex de,hl			;90eb   ; HL pasa a DE, y al reves
vuela_el_robot:		; Vuela el robot
	ld bc,00004h		;90ec   ; 4: para sumarlo
	add hl,bc			;90ef   ; 4: para sumarlo + 4: para sumarlo
	ld a,(hl)			;90f0   ; lee el byte que toca
	sub 001h		;90f1   ; 4: para sumarlo - 1
	adc a,000h		;90f3   ; 4: para sumarlo + 0, con el acarreo
	ld (hl),a			;90f5   ; lo guarda donde apunta HL
	jr nz,enemigo_que_dispara		;90f6   ; no: enemigo que dispara
	ld bc,00007h		;90f8   ; 7: para sumarlo
	add hl,bc			;90fb   ; 4: para sumarlo + 7: para sumarlo
	ld e,(hl)			;90fc   ; E, de 4: para sumarlo
	ld d,000h		;90fd
	ex de,hl			;90ff   ; HL pasa a DE, y al reves
	ld bc,07996h		;9100   ; que enemigos tocan
	add hl,bc			;9103   ; HL + que enemigos tocan
	ld a,(hl)			;9104   ; lee el byte que toca
	srl a		;9105   ; que enemigos tocan: entre 2
	srl a		;9107   ; que enemigos tocan: entre 2
	srl a		;9109   ; que enemigos tocan: entre 2
	srl a		;910b   ; que enemigos tocan: entre 2
	and 007h		;910d   ; que enemigos tocan: solo los bits de 7
	add a,003h		;910f   ; que enemigos tocan + 3
	ex de,hl			;9111   ; HL pasa a DE, y al reves
	dec hl			;9112   ; HL, al byte de antes de 4: para sumarlo
	dec hl			;9113   ; HL, al byte de antes de 4: para sumarlo
	ld (hl),a			;9114   ; lo guarda donde apunta HL
vuela_el_robot_1:
	pop hl			;9115   ; HL otra vez: aparta al enemigo de los arboles
	call aparta_al_enemigo_de_los_arboles		;9116   ; aparta al enemigo de los arboles
	call frena_una_ficha		;9119   ; frena una ficha
	call choca_con_los_arboles		;911c   ; Y rebota
	jr nc,vuela_el_robot_2		;911f   ; no: adelante, a 0x9125: segun hacia donde va
	cp 085h		;9121   ; 0x85?
	jr z,enemigo_que_explota		;9123   ; si: enemigo que explota
vuela_el_robot_2:
	call inclina_el_dibujo		;9125   ; segun hacia donde va
	call acelera_y_mueve_una_ficha		;9128   ; acelera y mueve una ficha
	ret nc			;912b   ; sale de vuela_el_robot si acelera_y_mueve_una_ficha vuelve con NC
vuela_el_robot_3:
	ld bc,enemigo_guardado		;912c
	ld (hl),c			;912f   ; guarda enemigo guardado, byte bajo
	inc hl			;9130   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9131   ; guarda enemigo guardado, byte alto
	and a			;9132   ; sale sin acarreo, y con Z si A es cero
	ret			;9133   ; sale con Z si A es cero, y sin acarreo de vuela_el_robot
enemigo_que_dispara:		; Enemigo que dispara
	ld bc,00005h		;9134   ; 5: para sumarlo
	add hl,bc			;9137   ; 4: para sumarlo + 5: para sumarlo
	ld (hl),008h		;9138   ; 8, en 4: para sumarlo
	pop hl			;913a   ; saca HL, que se guardo antes de llegar aqui
	call aparta_al_enemigo_de_los_arboles		;913b   ; aparta al enemigo de los arboles
	call frena_una_ficha		;913e   ; frena una ficha
	call se_aleja_de_la_moto		;9141   ; se aleja de la moto
	call choca_con_los_arboles		;9144   ; Y rebota
	call inclina_el_dibujo		;9147   ; segun hacia donde va
	call acelera_y_mueve_una_ficha		;914a   ; acelera y mueve una ficha
	jr c,vuela_el_robot_3		;914d   ; si: atras, a 0x912C
	ld a,(07992h)		;914f   ; un numero al azar
	and 004h		;9152   ; un numero al azar: solo los bits de 4
	ret nz			;9154   ; sale de enemigo_que_dispara si no es cero: un numero al azar
	inc hl			;9155   ; HL al byte siguiente, para la proxima
	inc hl			;9156   ; HL al byte siguiente, para la proxima
	ld de,(0799bh)		;9157   ; donde se apunta el siguiente
	ldi		;915b   ; copia un byte a donde se apunta el siguiente
	ldi		;915d   ; copia un byte a donde se apunta el siguiente
	ld (0799bh),de		;915f   ; guarda donde se apunta el siguiente
	dec hl			;9163   ; HL, al byte de antes
	ld d,(hl)			;9164
	dec hl			;9165   ; HL, al byte de antes
	ld e,(hl)			;9166
	call marca_un_disparo_enemigo		;9167   ; marca un disparo enemigo
	ld hl,0799ah		;916a   ; cuantos disparos enemigos hay
	inc (hl)			;916d   ; cuantos disparos enemigos hay + 1
	and a			;916e   ; sale sin acarreo, y con Z si A es cero
	ret			;916f   ; sale con Z si A es cero, y sin acarreo de enemigo_que_dispara
enemigo_que_explota:		; Enemigo que explota
	ld bc,explosion_del_enemigo		;9170
	ld (hl),c			;9173   ; guarda explosion del enemigo, byte bajo
	inc hl			;9174   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9175   ; guarda explosion del enemigo, byte alto
	ld bc,00008h		;9176   ; 8: para sumarlo
	add hl,bc			;9179   ; HL + 8: para sumarlo
	ld a,019h		;917a   ; 0x19, para guardarlo donde apunta HL
	ld (hl),a			;917c   ; lo guarda donde apunta HL
	dec hl			;917d   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;917e   ; lo guarda donde apunta HL
	call siguiente_dibujo		;917f   ; de la lista de su animacion
	dec hl			;9182   ; HL, al byte de antes
	ld (hl),a			;9183   ; lo guarda donde apunta HL: de la lista de su animacion
	inc hl			;9184   ; HL al byte siguiente, para la proxima
	inc hl			;9185   ; HL al byte siguiente, para la proxima
	inc hl			;9186   ; HL al byte siguiente, que es el que toca
	xor a			;9187   ; A a cero, y sin acarreo
	ld (hl),a			;9188   ; lo guarda donde apunta HL
	inc hl			;9189   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;918a   ; lo guarda donde apunta HL
	inc hl			;918b   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;918c   ; lo guarda donde apunta HL
	inc hl			;918d   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;918e   ; lo guarda donde apunta HL
	inc hl			;918f   ; HL al byte siguiente, que es el que toca
	ld (hl),008h		;9190
	inc hl			;9192   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9193   ; lo guarda donde apunta HL
	ld a,004h		;9194
	call pide_un_sonido		;9196   ; si no suena otro de mas prisa
	and a			;9199   ; sale sin acarreo, y con Z si A es cero
	ret			;919a   ; sale con Z si A es cero, y sin acarreo de enemigo_que_explota
explosion_del_enemigo:		; Explosion del enemigo
	call acelera_y_mueve_una_ficha		;919b   ; acelera y mueve una ficha
	ld bc,00008h		;919e   ; 8: para sumarlo
	add hl,bc			;91a1   ; HL + 8: para sumarlo
	call siguiente_dibujo		;91a2   ; de la lista de su animacion
	dec hl			;91a5   ; HL, al byte de antes
	ld (hl),a			;91a6   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;91a7   ; sale de explosion_del_enemigo si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;91a8   ; 7: para restarlo
	and a			;91ab   ; quita el acarreo antes de restar
	sbc hl,bc		;91ac   ; HL - 7: para restarlo
	ld bc,enemigo_guardado		;91ae
	ld (hl),c			;91b1   ; guarda enemigo guardado, byte bajo
	inc hl			;91b2   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;91b3   ; guarda enemigo guardado, byte alto
	ret			;91b4   ; fin de explosion_del_enemigo
aparta_al_enemigo_de_los_arboles:		; Aparta al enemigo de los arboles
	push hl			;91b5   ; guarda HL mientras llama a que_hay_mas_lejos
	inc hl			;91b6   ; HL al byte siguiente, para la proxima
	inc hl			;91b7   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;91b8   ; lee el byte que toca
	add a,006h		;91b9   ; A + 6
	ld e,a			;91bb
	inc hl			;91bc   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;91bd
	inc hl			;91be   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;91bf   ; lee el byte que toca
	inc hl			;91c0   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;91c1
	ld l,a			;91c2
	inc hl			;91c3   ; HL al byte siguiente, para la proxima
	inc hl			;91c4   ; HL al byte siguiente, para la proxima
	ld bc,00401h		;91c5
	call que_hay_mas_lejos		;91c8   ; que hay mas lejos
	pop hl			;91cb   ; HL otra vez: numero al azar
	cp 08fh		;91cc   ; 0x8F?
	jr nz,aparta_al_enemigo_de_los_arboles_2		;91ce   ; no: adelante, a 0x91DC
	call numero_al_azar		;91d0   ; numero al azar
	ld a,b			;91d3
aparta_al_enemigo_de_los_arboles_1:
	cp 005h		;91d4   ; 5?
	jr c,aparta_al_enemigo_de_los_arboles_2		;91d6   ; si: adelante, a 0x91DC
	sub 004h		;91d8   ; A - 4
	jr aparta_al_enemigo_de_los_arboles_1		;91da   ; atras, a 0x91D4
aparta_al_enemigo_de_los_arboles_2:
	and 007h		;91dc   ; A: solo los bits de 7
	cp 000h		;91de   ; 0?
	scf			;91e0   ; acarreo: aparta_al_enemigo_de_los_arboles dice que no
	ccf			;91e1   ; el acarreo, del reves: ahora avisa de lo contrario
	ret z			;91e2   ; sale de aparta_al_enemigo_de_los_arboles si es cero
	cp 004h		;91e3   ; 4?
	jr nz,aparta_al_enemigo_de_los_arboles_4		;91e5   ; no: adelante, a 0x9200
	ld bc,0000ah		;91e7   ; 10: para sumarlo
	add hl,bc			;91ea   ; HL + 10: para sumarlo
	ld a,010h		;91eb   ; 0x10, para guardarlo donde apunta HL
	add a,(hl)			;91ed   ; 0x10, para guardarlo donde apunta HL + 10: para sumarlo
	jp m,aparta_al_enemigo_de_los_arboles_3		;91ee   ; todavia no llega al tope
	cp 028h		;91f1   ; 0x10 + 10: para sumarlo: 0x28?
	jr c,aparta_al_enemigo_de_los_arboles_3		;91f3   ; si: adelante, a 0x91F7
	ld a,028h		;91f5   ; 0x28, para guardarlo donde apunta HL
aparta_al_enemigo_de_los_arboles_3:
	ld (hl),a			;91f7   ; lo guarda donde apunta HL
	inc hl			;91f8   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;91f9   ; 0, en 10: para sumarlo
	inc c			;91fb   ; 10: para sumarlo, byte bajo + 1
	and a			;91fc   ; quita el acarreo antes de restar
	sbc hl,bc		;91fd   ; 10: para sumarlo - 10: para sumarlo
	ret			;91ff   ; fin de aparta_al_enemigo_de_los_arboles
aparta_al_enemigo_de_los_arboles_4:
	cp 003h		;9200   ; 3?
	jr nz,aparta_al_enemigo_de_los_arboles_5		;9202   ; no: adelante, a 0x9216
	ld bc,0000ah		;9204   ; 10: para sumarlo
	add hl,bc			;9207   ; HL + 10: para sumarlo
	ld a,(hl)			;9208   ; lee el byte que toca
	sub 010h		;9209   ; 10: para sumarlo - 0x10
	jp p,aparta_al_enemigo_de_los_arboles_3		;920b   ; todavia no llega al tope
	cp 0d8h		;920e   ; 10: para sumarlo: 0xD8?
	jr nc,aparta_al_enemigo_de_los_arboles_3		;9210   ; no: atras, a 0x91F7
	ld a,0d8h		;9212
	jr aparta_al_enemigo_de_los_arboles_3		;9214   ; atras, a 0x91F7
aparta_al_enemigo_de_los_arboles_5:
	cp 002h		;9216   ; 2?
	jr nz,aparta_al_enemigo_de_los_arboles_6		;9218   ; no: adelante, a 0x922C
	ld bc,0000ch		;921a   ; 12: para sumarlo
	add hl,bc			;921d   ; HL + 12: para sumarlo
	ld a,(hl)			;921e   ; lee el byte que toca
	add a,010h		;921f   ; 12: para sumarlo + 0x10
	jp p,aparta_al_enemigo_de_los_arboles_3		;9221   ; todavia no llega al tope
	cp 028h		;9224   ; 12: para sumarlo: 0x28?
	jr c,aparta_al_enemigo_de_los_arboles_3		;9226   ; si: atras, a 0x91F7
	ld a,028h		;9228
	jr aparta_al_enemigo_de_los_arboles_3		;922a   ; atras, a 0x91F7
aparta_al_enemigo_de_los_arboles_6:
	cp 001h		;922c   ; 1?
	scf			;922e   ; acarreo: aparta_al_enemigo_de_los_arboles dice que no
	ccf			;922f   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nz			;9230   ; sale de aparta_al_enemigo_de_los_arboles si no es cero
	ld bc,0000ch		;9231   ; 12: para sumarlo
	add hl,bc			;9234   ; HL + 12: para sumarlo
	ld a,(hl)			;9235   ; lee el byte que toca
	sub 010h		;9236   ; 12: para sumarlo - 0x10
	jp p,aparta_al_enemigo_de_los_arboles_3		;9238   ; todavia no llega al tope
	cp 0d8h		;923b   ; 12: para sumarlo: 0xD8?
	jr nc,aparta_al_enemigo_de_los_arboles_3		;923d   ; no: atras, a 0x91F7
	ld a,0d8h		;923f
	jr aparta_al_enemigo_de_los_arboles_3		;9241   ; atras, a 0x91F7
persigue_a_la_moto:		; Busca su altura y su lado
	inc hl			;9243   ; HL al byte siguiente, para la proxima
	inc hl			;9244   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;9245   ; C, byte bajo de la direccion leida
	inc hl			;9246   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;9247   ; B, byte alto: donde esta la moto
	dec hl			;9248   ; HL, al byte de antes
	dec hl			;9249   ; HL, al byte de antes
	dec hl			;924a   ; HL, al byte de antes
	ld a,(078a3h)		;924b   ; donde esta la moto
	sub c			;924e   ; donde esta la moto - C
	jr c,persigue_a_la_moto_2		;924f   ; si: adelante, a 0x9272
	cp 018h		;9251   ; 0x18?
	jr c,persigue_a_la_moto_1		;9253   ; si: adelante, a 0x9260: no ha cambiado de sentido
	cp 020h		;9255   ; 0x20?
	jr nc,persigue_a_la_moto_5		;9257   ; no: adelante, a 0x929B: la altura de la moto
	ld a,(07992h)		;9259   ; un numero al azar
	and 00fh		;925c   ; un numero al azar: solo los bits de 0x0F
	jr nz,persigue_a_la_moto_5		;925e   ; no: adelante, a 0x929B: la altura de la moto
persigue_a_la_moto_1:
	ld de,0000ah		;9260   ; 10: para sumarlo
	add hl,de			;9263   ; HL + 10: para sumarlo
	ld a,(hl)			;9264   ; lee el byte que toca
	sub 008h		;9265   ; 10: para sumarlo - 8
	jp p,persigue_a_la_moto_4		;9267   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 0d8h		;926a   ; 10: para sumarlo: 0xD8?
	jr nc,persigue_a_la_moto_4		;926c   ; no: adelante, a 0x9293
	ld a,0d8h		;926e
	jr persigue_a_la_moto_4		;9270   ; adelante, a 0x9293
persigue_a_la_moto_2:
	neg		;9272   ; A, con el signo cambiado
	cp 018h		;9274   ; 0x18?
	jr c,persigue_a_la_moto_3		;9276   ; si: adelante, a 0x9283: no ha cambiado de sentido
	cp 018h		;9278   ; 0x18?
	jr nc,persigue_a_la_moto_5		;927a   ; no: adelante, a 0x929B: la altura de la moto
	ld a,(07992h)		;927c   ; un numero al azar
	and 00fh		;927f   ; un numero al azar: solo los bits de 0x0F
	jr nz,persigue_a_la_moto_5		;9281   ; no: adelante, a 0x929B: la altura de la moto
persigue_a_la_moto_3:
	ld de,0000ah		;9283   ; 10: para sumarlo
	add hl,de			;9286   ; HL + 10: para sumarlo
	ld a,(hl)			;9287   ; lee el byte que toca
	add a,008h		;9288   ; 10: para sumarlo + 8
	jp m,persigue_a_la_moto_4		;928a   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 028h		;928d   ; 10: para sumarlo: 0x28?
	jr c,persigue_a_la_moto_4		;928f   ; si: adelante, a 0x9293
	ld a,028h		;9291   ; 0x28, para guardarlo donde apunta HL
persigue_a_la_moto_4:
	ld (hl),a			;9293   ; lo guarda donde apunta HL
	inc hl			;9294   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;9295   ; 0, en 10: para sumarlo
	inc e			;9297   ; 10: para sumarlo, byte bajo + 1
	and a			;9298   ; quita el acarreo antes de restar
	sbc hl,de		;9299   ; 10: para sumarlo - 10: para sumarlo
persigue_a_la_moto_5:
	ld a,(078a4h)		;929b   ; la altura de la moto
	sub b			;929e   ; la altura de la moto - B
	jr c,persigue_a_la_moto_7		;929f   ; si: adelante, a 0x92C2
	cp 020h		;92a1   ; 0x20?
	jr c,persigue_a_la_moto_6		;92a3   ; si: adelante, a 0x92B0: no ha cambiado de sentido
	cp 030h		;92a5   ; 0x30?
	jr nc,persigue_a_la_moto_10		;92a7   ; no: adelante, a 0x92EB
	ld a,(07993h)		;92a9   ; otro numero al azar
	and 00fh		;92ac   ; otro numero al azar: solo los bits de 0x0F
	jr nz,persigue_a_la_moto_10		;92ae   ; no: adelante, a 0x92EB
persigue_a_la_moto_6:
	ld bc,0000ch		;92b0   ; 12: para sumarlo
	add hl,bc			;92b3   ; 10: para sumarlo + 12: para sumarlo
	ld a,(hl)			;92b4   ; lee el byte que toca
	sub 008h		;92b5   ; 10: para sumarlo - 8
	jp p,persigue_a_la_moto_9		;92b7   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 0d8h		;92ba   ; 10: para sumarlo: 0xD8?
	jr nc,persigue_a_la_moto_9		;92bc   ; no: adelante, a 0x92E3
	ld a,0d8h		;92be
	jr persigue_a_la_moto_9		;92c0   ; adelante, a 0x92E3
persigue_a_la_moto_7:
	neg		;92c2   ; A, con el signo cambiado
	cp 020h		;92c4   ; 0x20?
	jr c,persigue_a_la_moto_8		;92c6   ; si: adelante, a 0x92D3: no ha cambiado de sentido
	cp 030h		;92c8   ; 0x30?
	jr nc,persigue_a_la_moto_10		;92ca   ; no: adelante, a 0x92EB
	ld a,(07993h)		;92cc   ; otro numero al azar
	and 00fh		;92cf   ; otro numero al azar: solo los bits de 0x0F
	jr nz,persigue_a_la_moto_10		;92d1   ; no: adelante, a 0x92EB
persigue_a_la_moto_8:
	ld bc,0000ch		;92d3   ; 12: para sumarlo
	add hl,bc			;92d6   ; 10: para sumarlo + 12: para sumarlo
	ld a,(hl)			;92d7   ; lee el byte que toca
	add a,008h		;92d8   ; 10: para sumarlo + 8
	jp m,persigue_a_la_moto_9		;92da   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 028h		;92dd   ; 10: para sumarlo: 0x28?
	jr c,persigue_a_la_moto_9		;92df   ; si: adelante, a 0x92E3
	ld a,028h		;92e1   ; 0x28, para guardarlo donde apunta HL
persigue_a_la_moto_9:
	ld (hl),a			;92e3   ; lo guarda donde apunta HL
	inc hl			;92e4   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;92e5   ; 0, en 10: para sumarlo
	inc c			;92e7   ; 12: para sumarlo, byte bajo + 1
	and a			;92e8   ; quita el acarreo antes de restar
	sbc hl,bc		;92e9   ; 10: para sumarlo - 12: para sumarlo
persigue_a_la_moto_10:
	ret			;92eb   ; fin de persigue_a_la_moto
se_aleja_de_la_moto:		; Se aleja de la moto
	inc hl			;92ec   ; HL al byte siguiente, para la proxima
	inc hl			;92ed   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;92ee   ; C, byte bajo de la direccion leida
	inc hl			;92ef   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;92f0   ; B, byte alto: donde esta la moto
	dec hl			;92f1   ; HL, al byte de antes
	dec hl			;92f2   ; HL, al byte de antes
	dec hl			;92f3   ; HL, al byte de antes
	ld a,(078a3h)		;92f4   ; donde esta la moto
	ld e,a			;92f7   ; donde esta la moto, a E
	ld a,c			;92f8
	sub e			;92f9   ; A - donde esta la moto
	jr c,se_aleja_de_la_moto_2		;92fa   ; si: adelante, a 0x931D
	cp 02ch		;92fc   ; 0x2C?
	jr c,se_aleja_de_la_moto_5		;92fe   ; si: adelante, a 0x9346: la altura de la moto
	cp 040h		;9300   ; 0x40?
	jr nc,se_aleja_de_la_moto_1		;9302   ; no: adelante, a 0x930B: no ha cambiado de sentido
	ld a,(07992h)		;9304   ; un numero al azar
	and 002h		;9307   ; un numero al azar: solo los bits de 2
	jr nz,se_aleja_de_la_moto_5		;9309   ; no: adelante, a 0x9346: la altura de la moto
se_aleja_de_la_moto_1:
	ld de,0000ah		;930b   ; 10: para sumarlo
	add hl,de			;930e   ; HL + 10: para sumarlo
	ld a,(hl)			;930f   ; lee el byte que toca
	sub 008h		;9310   ; 10: para sumarlo - 8
	jp p,se_aleja_de_la_moto_4		;9312   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 0d8h		;9315   ; 10: para sumarlo: 0xD8?
	jr nc,se_aleja_de_la_moto_4		;9317   ; no: adelante, a 0x933E
	ld a,0d8h		;9319
	jr se_aleja_de_la_moto_4		;931b   ; adelante, a 0x933E
se_aleja_de_la_moto_2:
	neg		;931d   ; A, con el signo cambiado
	cp 02ch		;931f   ; 0x2C?
	jr c,se_aleja_de_la_moto_5		;9321   ; si: adelante, a 0x9346: la altura de la moto
	cp 040h		;9323   ; 0x40?
	jr nc,se_aleja_de_la_moto_3		;9325   ; no: adelante, a 0x932E: no ha cambiado de sentido
	ld a,(07992h)		;9327   ; un numero al azar
	and 002h		;932a   ; un numero al azar: solo los bits de 2
	jr nz,se_aleja_de_la_moto_5		;932c   ; no: adelante, a 0x9346: la altura de la moto
se_aleja_de_la_moto_3:
	ld de,0000ah		;932e   ; 10: para sumarlo
	add hl,de			;9331   ; HL + 10: para sumarlo
	ld a,(hl)			;9332   ; lee el byte que toca
	add a,008h		;9333   ; 10: para sumarlo + 8
	jp m,se_aleja_de_la_moto_4		;9335   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 028h		;9338   ; 10: para sumarlo: 0x28?
	jr c,se_aleja_de_la_moto_4		;933a   ; si: adelante, a 0x933E
	ld a,028h		;933c   ; 0x28, para guardarlo donde apunta HL
se_aleja_de_la_moto_4:
	ld (hl),a			;933e   ; lo guarda donde apunta HL
	inc hl			;933f   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;9340   ; 0, en 10: para sumarlo
	inc e			;9342   ; 10: para sumarlo, byte bajo + 1
	and a			;9343   ; quita el acarreo antes de restar
	sbc hl,de		;9344   ; 10: para sumarlo - 10: para sumarlo
se_aleja_de_la_moto_5:
	ld a,(078a4h)		;9346   ; la altura de la moto
	ld d,a			;9349   ; la altura de la moto, a D
	ld a,b			;934a
	sub d			;934b   ; A - la altura de la moto
	jr c,se_aleja_de_la_moto_7		;934c   ; si: adelante, a 0x936F
	cp 020h		;934e   ; 0x20?
	jr c,se_aleja_de_la_moto_6		;9350   ; si: adelante, a 0x935D: no ha cambiado de sentido
	cp 030h		;9352   ; 0x30?
	jr nc,se_aleja_de_la_moto_10		;9354   ; no: adelante, a 0x9398
	ld a,(07993h)		;9356   ; otro numero al azar
	and 00fh		;9359   ; otro numero al azar: solo los bits de 0x0F
	jr nz,se_aleja_de_la_moto_10		;935b   ; no: adelante, a 0x9398
se_aleja_de_la_moto_6:
	ld bc,0000ch		;935d   ; 12: para sumarlo
	add hl,bc			;9360   ; 10: para sumarlo + 12: para sumarlo
	ld a,(hl)			;9361   ; lee el byte que toca
	sub 008h		;9362   ; 10: para sumarlo - 8
	jp p,se_aleja_de_la_moto_9		;9364   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 0d8h		;9367   ; 10: para sumarlo: 0xD8?
	jr nc,se_aleja_de_la_moto_9		;9369   ; no: adelante, a 0x9390
	ld a,0d8h		;936b
	jr se_aleja_de_la_moto_9		;936d   ; adelante, a 0x9390
se_aleja_de_la_moto_7:
	neg		;936f   ; A, con el signo cambiado
	cp 020h		;9371   ; 0x20?
	jr c,se_aleja_de_la_moto_8		;9373   ; si: adelante, a 0x9380: no ha cambiado de sentido
	cp 030h		;9375   ; 0x30?
	jr nc,se_aleja_de_la_moto_10		;9377   ; no: adelante, a 0x9398
	ld a,(07993h)		;9379   ; otro numero al azar
	and 00fh		;937c   ; otro numero al azar: solo los bits de 0x0F
	jr nz,se_aleja_de_la_moto_10		;937e   ; no: adelante, a 0x9398
se_aleja_de_la_moto_8:
	ld bc,0000ch		;9380   ; 12: para sumarlo
	add hl,bc			;9383   ; 10: para sumarlo + 12: para sumarlo
	ld a,(hl)			;9384   ; lee el byte que toca
	add a,008h		;9385   ; 10: para sumarlo + 8
	jp m,se_aleja_de_la_moto_9		;9387   ; no ha cambiado de sentido: no hay que mirar el tope
	cp 028h		;938a   ; 10: para sumarlo: 0x28?
	jr c,se_aleja_de_la_moto_9		;938c   ; si: adelante, a 0x9390
	ld a,028h		;938e   ; 0x28, para guardarlo donde apunta HL
se_aleja_de_la_moto_9:
	ld (hl),a			;9390   ; lo guarda donde apunta HL
	inc hl			;9391   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;9392   ; 0, en 10: para sumarlo
	inc c			;9394   ; 12: para sumarlo, byte bajo + 1
	and a			;9395   ; quita el acarreo antes de restar
	sbc hl,bc		;9396   ; 10: para sumarlo - 12: para sumarlo
se_aleja_de_la_moto_10:
	ret			;9398   ; fin de se_aleja_de_la_moto
frena_una_ficha:		; Frena una ficha
	ld bc,0000ah		;9399   ; 10: para sumarlo
	add hl,bc			;939c   ; HL + 10: para sumarlo
	ld a,(hl)			;939d   ; lee el byte que toca
	or a			;939e   ; 10: para sumarlo: es cero?
	jp p,frena_una_ficha_1		;939f   ; frena hacia cero desde el otro lado
	add a,019h		;93a2   ; 10: para sumarlo + 0x19
	jp m,frena_una_ficha_2		;93a4   ; frena hacia cero desde el otro lado
	xor a			;93a7   ; A a cero, y sin acarreo
	jr frena_una_ficha_2		;93a8   ; adelante, a 0x93B0
frena_una_ficha_1:
	sub 019h		;93aa   ; 10: para sumarlo - 0x19
	jp p,frena_una_ficha_2		;93ac   ; frena hacia cero desde el otro lado
	xor a			;93af   ; A a cero, y sin acarreo
frena_una_ficha_2:
	ld (hl),a			;93b0   ; lo guarda donde apunta HL
	inc hl			;93b1   ; HL al byte siguiente, para la proxima
	inc hl			;93b2   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;93b3   ; lee el byte que toca
	or a			;93b4   ; 10: para sumarlo: es cero?
	jp p,frena_una_ficha_3		;93b5   ; frena hacia cero desde el otro lado
	add a,019h		;93b8   ; 10: para sumarlo + 0x19
	jp m,frena_una_ficha_4		;93ba   ; frena hacia cero desde el otro lado
	xor a			;93bd   ; A a cero, y sin acarreo
	jr frena_una_ficha_4		;93be   ; adelante, a 0x93C6
frena_una_ficha_3:
	sub 019h		;93c0   ; 10: para sumarlo - 0x19
	jp p,frena_una_ficha_4		;93c2   ; frena hacia cero desde el otro lado
	xor a			;93c5   ; A a cero, y sin acarreo
frena_una_ficha_4:
	ld (hl),a			;93c6   ; lo guarda donde apunta HL
	ld bc,0000ch		;93c7   ; 12: para restarlo
	and a			;93ca   ; quita el acarreo antes de restar
	sbc hl,bc		;93cb   ; 10: para sumarlo - 12: para restarlo
	ret			;93cd   ; fin de frena_una_ficha
choca_con_los_arboles:		; Y rebota
	push hl			;93ce   ; guarda HL mientras llama a que_hay_en_un_sitio
	inc hl			;93cf   ; HL al byte siguiente, para la proxima
	inc hl			;93d0   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;93d1   ; E, byte bajo de la direccion leida
	inc hl			;93d2   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;93d3   ; D, byte alto de la direccion leida
	inc hl			;93d4   ; HL al byte siguiente, para la proxima
	ld a,e			;93d5
	add a,004h		;93d6   ; A + 4
	ld e,a			;93d8
	ld a,d			;93d9
	add a,006h		;93da   ; A + 6
	ld d,a			;93dc
	ld bc,00304h		;93dd
	ld a,(hl)			;93e0   ; lee el byte que toca
	inc hl			;93e1   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;93e2
	ld l,a			;93e3
	call que_hay_en_un_sitio		;93e4   ; cerca de la moto, en fino
	pop hl			;93e7   ; HL otra vez, como en 0x93CE
	and 07fh		;93e8   ; A: solo los bits de 0x7F
	cp 000h		;93ea   ; 0?
	scf			;93ec   ; acarreo: choca_con_los_arboles dice que no
	ccf			;93ed   ; el acarreo, del reves: ahora avisa de lo contrario
	ret z			;93ee   ; sale de choca_con_los_arboles si es cero
	ld bc,0000ah		;93ef   ; 10: para sumarlo
	add hl,bc			;93f2   ; HL + 10: para sumarlo
	cp 001h		;93f3   ; 1?
	jr nz,choca_con_los_arboles_1		;93f5   ; no: adelante, a 0x93FE
	inc hl			;93f7   ; HL al byte siguiente, para la proxima
	inc hl			;93f8   ; HL al byte siguiente, que es el que toca
	ld (hl),0c4h		;93f9   ; 0xC4, en 10: para sumarlo
	inc hl			;93fb   ; HL al byte siguiente, para la proxima
	jr choca_con_los_arboles_2		;93fc   ; adelante, a 0x9407
choca_con_los_arboles_1:
	cp 002h		;93fe   ; 2?
	jr nz,choca_con_los_arboles_3		;9400   ; no: adelante, a 0x940E
	inc hl			;9402   ; HL al byte siguiente, para la proxima
	inc hl			;9403   ; HL al byte siguiente, que es el que toca
	ld (hl),03ch		;9404   ; 0x3C, en 10: para sumarlo
	inc hl			;9406   ; HL al byte siguiente, que es el que toca
choca_con_los_arboles_2:
	xor a			;9407   ; A a cero, y sin acarreo
	ld (hl),a			;9408   ; lo guarda donde apunta HL
	dec hl			;9409   ; HL, al byte de antes de 10: para sumarlo
	dec hl			;940a   ; HL, al byte de antes de 10: para sumarlo
	dec hl			;940b   ; HL, al byte de antes de 10: para sumarlo
	jr choca_con_los_arboles_6		;940c   ; adelante, a 0x9421
choca_con_los_arboles_3:
	cp 004h		;940e   ; 4?
	jr nz,choca_con_los_arboles_4		;9410   ; no: adelante, a 0x9417
	ld (hl),03ch		;9412   ; 0x3C, en 10: para sumarlo
	inc hl			;9414   ; HL al byte siguiente, para la proxima
	jr choca_con_los_arboles_5		;9415   ; adelante, a 0x941E
choca_con_los_arboles_4:
	cp 003h		;9417   ; 3?
	jr nz,choca_con_los_arboles_6		;9419   ; no: adelante, a 0x9421
	ld (hl),0c4h		;941b   ; 0xC4, en 10: para sumarlo
	inc hl			;941d   ; HL al byte siguiente, que es el que toca
choca_con_los_arboles_5:
	xor a			;941e   ; A a cero, y sin acarreo
	ld (hl),a			;941f   ; lo guarda donde apunta HL
	dec hl			;9420   ; HL, al byte de antes de 10: para sumarlo
choca_con_los_arboles_6:
	ld bc,0000ah		;9421   ; 10: para restarlo
	and a			;9424   ; quita el acarreo antes de restar
	sbc hl,bc		;9425   ; 10: para sumarlo - 10: para restarlo
	or 080h		;9427   ; A, con los bits de 0x80 puestos
	cp 080h		;9429   ; 0x80?
	scf			;942b   ; acarreo: choca_con_los_arboles dice que no
	ret nz			;942c   ; sale de choca_con_los_arboles si no es cero
	ccf			;942d   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;942e   ; sale con el acarreo del reves de choca_con_los_arboles
inclina_el_dibujo:		; Segun hacia donde va
	ld bc,0000ah		;942f   ; 10: para sumarlo
	add hl,bc			;9432   ; HL + 10: para sumarlo
	ld de,00000h		;9433
	ld a,(hl)			;9436   ; lee el byte que toca
	inc hl			;9437   ; HL al byte siguiente, para la proxima
	inc hl			;9438   ; HL al byte siguiente, para la proxima
	or a			;9439   ; 10: para sumarlo: es cero?
	jp p,inclina_el_dibujo_1		;943a   ; se inclina hacia el lado contrario
	neg		;943d   ; 10: para sumarlo, con el signo cambiado
	cp 008h		;943f   ; 10: para sumarlo: 8?
	jr c,inclina_el_dibujo_2		;9441   ; si: adelante, a 0x944F: se inclina hacia el lado contrario
	ld de,00201h		;9443
	jr inclina_el_dibujo_2		;9446   ; adelante, a 0x944F: se inclina hacia el lado contrario
inclina_el_dibujo_1:
	cp 008h		;9448   ; 10: para sumarlo: 8?
	jr c,inclina_el_dibujo_2		;944a   ; si: adelante, a 0x944F: se inclina hacia el lado contrario
	ld de,00200h		;944c
inclina_el_dibujo_2:
	ld a,(hl)			;944f   ; lee el byte que toca
	or a			;9450   ; 10: para sumarlo: es cero?
	jp p,inclina_el_dibujo_3		;9451   ; se inclina hacia el lado contrario
	neg		;9454   ; 10: para sumarlo, con el signo cambiado
	cp 008h		;9456   ; 10: para sumarlo: 8?
	jr c,inclina_el_dibujo_3		;9458   ; si: adelante, a 0x945D: cuatro inclinaciones de lado por cada
	ld de,00100h		;945a
inclina_el_dibujo_3:
	ld a,d			;945d
	add a,a			;945e   ; cuatro inclinaciones de lado por cada una de altura
	add a,a			;945f   ; cuatro inclinaciones de lado por cada una de altura
	ld d,a			;9460
	ld bc,00004h		;9461   ; 4: para restarlo
	and a			;9464   ; quita el acarreo antes de restar
	sbc hl,bc		;9465   ; 10: para sumarlo - 4: para restarlo
	ld a,(hl)			;9467   ; lee el byte que toca
	add a,d			;9468   ; 10: para sumarlo + D
	dec hl			;9469   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),a			;946a   ; lo guarda donde apunta HL
	dec hl			;946b   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),e			;946c   ; guarda E en 10: para sumarlo
	ld c,006h		;946d
	sbc hl,bc		;946f   ; 10: para sumarlo - BC
	ret			;9471   ; fin de inclina_el_dibujo
siguiente_dibujo:		; De la lista de su animacion
	ld de,079aah		;9472   ; las animaciones
	ld c,(hl)			;9475
	ld b,000h		;9476   ; 0 vueltas
	ex de,hl			;9478   ; HL pasa a DE: 0 vueltas
	add hl,bc			;9479   ; las animaciones + BC
	ex de,hl			;947a   ; HL pasa a DE, y al reves
	ld a,(de)			;947b   ; lee el byte que toca
	cp 0ffh		;947c   ; es 0xFF?
	ccf			;947e   ; el acarreo, del reves: ahora avisa de lo contrario
	jr nz,siguiente_dibujo_1		;947f   ; no: adelante, a 0x948C
	inc hl			;9481   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;9482
	dec hl			;9483   ; HL, al byte de antes
	ld de,079aah		;9484   ; las animaciones
	ex de,hl			;9487   ; HL pasa a DE: las animaciones
	add hl,bc			;9488   ; las animaciones + BC
	ex de,hl			;9489   ; HL pasa a DE, y al reves
	ld a,(de)			;948a   ; lee el byte que toca
	scf			;948b   ; acarreo: siguiente_dibujo dice que no
siguiente_dibujo_1:
	inc c			;948c
	ld (hl),c			;948d
	ret			;948e   ; fin de siguiente_dibujo
monta_el_mapa_de_choques:		; Doce filas de once por cinco
	ld hl,00420h		;948f   ; el mapa de choques fino
	ld c,01ah		;9492
monta_el_mapa_de_choques_1:
	ld (hl),002h		;9494   ; 2, en el mapa de choques fino
	inc hl			;9496   ; HL al byte siguiente de el mapa de choques fino
	ld (hl),002h		;9497   ; 2, en el mapa de choques fino
	inc hl			;9499   ; HL al byte siguiente de el mapa de choques fino
	ld b,00ah		;949a   ; 10 vueltas
monta_el_mapa_de_choques_2:
	ld (hl),000h		;949c   ; 0, en el mapa de choques fino
	inc hl			;949e   ; HL al byte siguiente de el mapa de choques fino
	djnz monta_el_mapa_de_choques_2		;949f   ; repite desde 0x949C, 10 vueltas
	ld (hl),001h		;94a1   ; 1, en el mapa de choques fino
	inc hl			;94a3   ; HL al byte siguiente de el mapa de choques fino
	ld (hl),001h		;94a4   ; 1, en el mapa de choques fino
	inc hl			;94a6   ; HL al byte siguiente de el mapa de choques fino
	dec c			;94a7
	jr nz,monta_el_mapa_de_choques_1		;94a8   ; no: atras, a 0x9494: 10 vueltas
	ld hl,0058ch		;94aa   ; el mapa de choques reducido
	ld de,0058dh		;94ad
	ld bc,00359h		;94b0   ; 857 bytes
	ld (hl),000h		;94b3   ; 0, en el mapa de choques reducido
	ldir		;94b5   ; copia el mapa de choques reducido
	ld hl,(06eefh)		;94b7   ; las filas que se ven
monta_el_mapa_de_choques_3:
	ld a,(hl)			;94ba   ; lee las filas que se ven
	inc hl			;94bb   ; HL al byte siguiente de las filas que se ven
	cp 0ffh		;94bc   ; es 0xFF?
	jp z,reduce_el_mapa		;94be   ; si: de cada casilla, lo peor
	ld c,a			;94c1   ; las filas que se ven, a C
	push hl			;94c2   ; guarda HL: el bucle lo gasta
	bit 7,a		;94c3   ; bit 7 de las filas que se ven?
	jr nz,pone_un_arbol_del_reves		;94c5   ; si: pone un arbol del reves
	ld hl,095cbh		;94c7   ; que casillas ocupa, once por cinco
	and 078h		;94ca   ; las filas que se ven: solo los bits de 0x78
	jr z,pone_un_arbol_en_el_mapa_1		;94cc   ; si: adelante, a 0x94DB: tres casillas por sitio
	srl a		;94ce   ; las filas que se ven: entre 2
	srl a		;94d0   ; las filas que se ven: entre 2
	srl a		;94d2   ; las filas que se ven: entre 2
	ld b,a			;94d4   ; las filas que se ven, a B
	ld de,00037h		;94d5   ; 55: para sumarlo
pone_un_arbol_en_el_mapa:		; Pone un arbol en el mapa
	add hl,de			;94d8   ; HL + DE
	djnz pone_un_arbol_en_el_mapa		;94d9   ; repite desde 0x94D8, B vueltas
pone_un_arbol_en_el_mapa_1:
	push hl			;94db   ; guarda HL: hace falta para otra cosa (tres casillas por sitio)
	ld a,c			;94dc
	and 007h		;94dd   ; A: solo los bits de 7
	ld c,a			;94df
	add a,a			;94e0   ; tres casillas por sitio
	add a,c			;94e1
	push de			;94e2   ; guarda DE: hace falta para otra cosa
	ld l,a			;94e3
	ld h,000h		;94e4   ; H a cero, para multiplicar solo L
	ld e,l			;94e6
	ld d,h			;94e7   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;94e8   ; HL x 2, y ya esta
	add hl,de			;94e9   ; HL + DE
	add hl,hl			;94ea   ; HL x 2, y ya esta
	add hl,de			;94eb   ; HL + DE
	add hl,hl			;94ec   ; HL x 2, y ya esta
	pop de			;94ed   ; DE otra vez: el mapa de choques fino
	ld de,00420h		;94ee   ; el mapa de choques fino
	add hl,de			;94f1   ; HL + el mapa de choques fino
	ex de,hl			;94f2   ; HL pasa a DE: el mapa de choques fino
	pop hl			;94f3   ; HL otra vez, como en 0x94DB
	ld a,005h		;94f4
pone_un_arbol_en_el_mapa_2:
	inc de			;94f6   ; DE al byte siguiente, para la proxima
	ld bc,0000bh		;94f7   ; 11 bytes
	ldir		;94fa   ; copia BC bytes de HL a DE
	inc de			;94fc   ; DE al byte siguiente, para la proxima
	inc de			;94fd   ; DE al byte siguiente, para la proxima
	dec a			;94fe
	jr nz,pone_un_arbol_en_el_mapa_2		;94ff   ; no: atras, a 0x94F6
	pop hl			;9501   ; HL otra vez, como en 0x94C2
	jr monta_el_mapa_de_choques_3		;9502   ; atras, a 0x94BA
pone_un_arbol_del_reves:		; Pone un arbol del reves
	ld hl,095f7h		;9504
	and 078h		;9507   ; las filas que se ven: solo los bits de 0x78
	jr z,pone_un_arbol_del_reves_2		;9509   ; si: adelante, a 0x9518
	srl a		;950b   ; las filas que se ven: entre 2
	srl a		;950d   ; las filas que se ven: entre 2
	srl a		;950f   ; las filas que se ven: entre 2
	ld b,a			;9511   ; las filas que se ven, a B
	ld de,00037h		;9512   ; 55: para sumarlo
pone_un_arbol_del_reves_1:
	add hl,de			;9515   ; HL + 55: para sumarlo
	djnz pone_un_arbol_del_reves_1		;9516   ; repite desde 0x9515, B vueltas
pone_un_arbol_del_reves_2:
	push hl			;9518   ; guarda HL: hace falta para otra cosa
	ld a,c			;9519   ; las filas que se ven, a A
	and 007h		;951a   ; las filas que se ven: solo los bits de 7
	ld c,a			;951c   ; las filas que se ven, a C
	add a,a			;951d   ; las filas que se ven + las filas que se ven
	add a,c			;951e   ; las filas que se ven + las filas que se + las filas que se ven
	push de			;951f   ; guarda DE: hace falta para otra cosa
	ld l,a			;9520   ; las filas que se ven + las + las filas que se ven, a L
	ld h,000h		;9521   ; H a cero, para multiplicar solo L
	ld e,l			;9523   ; las filas que se ven + las + las filas que se ven, a E
	ld d,h			;9524   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;9525   ; HL x 2, y ya esta
	add hl,de			;9526   ; HL + DE
	add hl,hl			;9527   ; HL x 2, y ya esta
	add hl,de			;9528   ; HL + DE
	add hl,hl			;9529   ; HL x 2, y ya esta
	pop de			;952a   ; DE otra vez: el mapa de choques fino
	ld de,00420h		;952b   ; el mapa de choques fino
	add hl,de			;952e   ; HL + el mapa de choques fino
	ex de,hl			;952f   ; HL pasa a DE: el mapa de choques fino
	pop hl			;9530   ; HL otra vez: 11 vueltas
	ld a,005h		;9531
pone_un_arbol_del_reves_3:
	ex af,af'			;9533   ; guarda A en el otro juego: 11 vueltas
	inc de			;9534   ; DE al byte siguiente, para la proxima
	ld b,00bh		;9535   ; 11 vueltas
pone_un_arbol_del_reves_4:
	ld a,(hl)			;9537   ; lee el byte que toca
	cp 084h		;9538   ; 0x84?
	jr nz,pone_un_arbol_del_reves_5		;953a   ; no: adelante, a 0x9540
	ld a,083h		;953c
	jr pone_un_arbol_del_reves_6		;953e   ; adelante, a 0x9546
pone_un_arbol_del_reves_5:
	cp 083h		;9540   ; 0x83?
	jr nz,pone_un_arbol_del_reves_6		;9542   ; no: adelante, a 0x9546
	ld a,084h		;9544
pone_un_arbol_del_reves_6:
	ld (de),a			;9546   ; lo guarda donde apunta DE
	inc hl			;9547   ; HL al byte siguiente, para la proxima
	inc de			;9548   ; DE al byte siguiente, para la proxima
	djnz pone_un_arbol_del_reves_4		;9549   ; repite desde 0x9537, 11 vueltas
	inc de			;954b   ; DE al byte siguiente, para la proxima
	inc de			;954c   ; DE al byte siguiente, para la proxima
	ld c,016h		;954d
	and a			;954f   ; quita el acarreo antes de restar
	sbc hl,bc		;9550   ; HL - BC
	ex af,af'			;9552   ; recupera el A guardado
	dec a			;9553
	jr nz,pone_un_arbol_del_reves_3		;9554   ; no: atras, a 0x9533: 11 vueltas
	pop hl			;9556   ; saca HL, que se guardo antes de llegar aqui
	jp monta_el_mapa_de_choques_3		;9557   ; atras, a 0x94BA
reduce_el_mapa:		; De cada casilla, lo peor
	exx			;955a   ; cambia al otro juego de registros: el mapa de choques reducido
	ld hl,0058ch		;955b   ; el mapa de choques reducido
	ld b,00bh		;955e   ; 11 vueltas
	exx			;9560   ; vuelve a los de antes
reduce_el_mapa_1:
	ld a,(hl)			;9561   ; lee el byte que toca
	inc hl			;9562   ; HL al byte siguiente, para la proxima
	cp 0ffh		;9563   ; es 0xFF?
	jr nz,reduce_el_mapa_2		;9565   ; no: adelante, a 0x9571: que casillas ocupa, once por cinco
	exx			;9567   ; cambia al otro juego de registros
	ld de,0004eh		;9568   ; 78: para sumarlo
	add hl,de			;956b   ; el mapa de choques reducido + 78: para sumarlo
	dec b			;956c   ; 11 vueltas - 1
	exx			;956d   ; vuelve a los de antes
	jr nz,reduce_el_mapa_1		;956e   ; no: atras, a 0x9561
	ret			;9570   ; fin de reduce_el_mapa
reduce_el_mapa_2:
	ld c,a			;9571   ; el mapa de choques reducido, a C
	push hl			;9572   ; guarda HL: el bucle lo gasta
	bit 7,a		;9573   ; bit 7 del mapa de choques reducido?
	ld hl,095cbh		;9575   ; que casillas ocupa, once por cinco
	and 078h		;9578   ; el mapa de choques reducido: solo los bits de 0x78
	jr z,reduce_el_mapa_4		;957a   ; si: adelante, a 0x9589
	srl a		;957c   ; el mapa de choques reducido: entre 2
	srl a		;957e   ; el mapa de choques reducido: entre 2
	srl a		;9580   ; el mapa de choques reducido: entre 2
	ld b,a			;9582   ; el mapa de choques reducido, a B
	ld de,00037h		;9583   ; 55: para sumarlo
reduce_el_mapa_3:
	add hl,de			;9586   ; que casillas ocupa, once por cinco + 55: para sumarlo
	djnz reduce_el_mapa_3		;9587   ; repite desde 0x9586, B vueltas
reduce_el_mapa_4:
	ex de,hl			;9589   ; HL pasa a DE: que casillas ocupa, once por cinco
	ld a,c			;958a   ; el mapa de choques reducido, a A
	and 007h		;958b   ; el mapa de choques reducido: solo los bits de 7
	ld c,a			;958d   ; el mapa de choques reducido, a C
	add a,a			;958e   ; el mapa de choques reducido + el mapa de choques reducido
	add a,c			;958f   ; el mapa de choques reducido + el mapa + el mapa de choques reducido
	ld c,a			;9590   ; el mapa de choques reducido + + el mapa de, a C
	add a,a			;9591   ; el mapa de choques reducido + + el mapa + el mapa de choques reducido + + el mapa
	add a,c			;9592   ; el mapa de choques reducido + + el mapa + el mapa de choques reducido + + el mapa
	ld c,a			;9593   ; el mapa de choques reducido + + el mapa de, a C
	ld b,000h		;9594   ; 0 vueltas
	exx			;9596   ; cambia al otro juego de registros
	push hl			;9597   ; guarda HL: hace falta para otra cosa
	exx			;9598   ; vuelve a los de antes
	pop hl			;9599   ; HL otra vez: 4 vueltas
	add hl,bc			;959a   ; HL + BC
	ex de,hl			;959b   ; HL pasa a DE, y al reves
	ld c,005h		;959c
reduce_el_mapa_5:
	ld b,004h		;959e   ; 4 vueltas
	ld a,002h		;95a0   ; 2, a comparar con que casillas ocupa, once por cinco
reduce_el_mapa_6:
	cp (hl)			;95a2   ; 2, contra que casillas ocupa, once por cinco
	jr nc,reduce_el_mapa_7		;95a3   ; no: adelante, a 0x95A6: 4 vueltas
	ld a,(hl)			;95a5   ; lee el byte que toca
reduce_el_mapa_7:
	inc hl			;95a6   ; HL al byte siguiente, para la proxima
	djnz reduce_el_mapa_6		;95a7   ; repite desde 0x95A2, 4 vueltas
	ld (de),a			;95a9   ; lo guarda donde apunta DE
	inc de			;95aa   ; DE al byte siguiente, para la proxima
	ld b,004h		;95ab   ; 4 vueltas
	ld a,000h		;95ad   ; 0, a comparar con que casillas ocupa, once por cinco
reduce_el_mapa_8:
	cp (hl)			;95af   ; 0, contra que casillas ocupa, once por cinco
	jr nc,reduce_el_mapa_9		;95b0   ; no: adelante, a 0x95B3: 3 vueltas
	ld a,(hl)			;95b2   ; lee el byte que toca
reduce_el_mapa_9:
	inc hl			;95b3   ; HL al byte siguiente, para la proxima
	djnz reduce_el_mapa_8		;95b4   ; repite desde 0x95AF, 4 vueltas
	ld (de),a			;95b6   ; lo guarda donde apunta DE
	inc de			;95b7   ; DE al byte siguiente, para la proxima
	ld b,003h		;95b8   ; 3 vueltas
	ld a,001h		;95ba   ; 1, a comparar con que casillas ocupa, once por cinco
reduce_el_mapa_10:
	cp (hl)			;95bc   ; 1, contra que casillas ocupa, once por cinco
	jr nc,reduce_el_mapa_11		;95bd   ; no: adelante, a 0x95C0
	ld a,(hl)			;95bf   ; lee el byte que toca
reduce_el_mapa_11:
	inc hl			;95c0   ; HL al byte siguiente, para la proxima
	djnz reduce_el_mapa_10		;95c1   ; repite desde 0x95BC, 3 vueltas
	ld (de),a			;95c3   ; lo guarda donde apunta DE
	inc de			;95c4   ; DE al byte siguiente, para la proxima
	dec c			;95c5
	jr nz,reduce_el_mapa_5		;95c6   ; no: atras, a 0x959E: 4 vueltas
	pop hl			;95c8   ; HL otra vez, como en 0x9572
	jr reduce_el_mapa_1		;95c9   ; atras, a 0x9561

; ----------------------------------------------------------------------
; DATOS forma_de_cada_arbol: Que casillas ocupa, once por cinco
;   0x95cb..0x97ba  (495 bytes)
DATA_forma_de_cada_arbol:
	defb 083h,083h,000h,000h,083h,083h,083h,083h,083h,000h,000h,083h,083h,083h,083h,083h	; 95cb  ................
	defb 083h,083h,083h,083h,083h,083h,084h,08fh,083h,084h,084h,084h,084h,084h,08fh,083h	; 95db  ................
	defb 083h,084h,084h,084h,084h,084h,084h,000h,084h,084h,084h,084h,000h,084h,084h,000h	; 95eb  ................
	defb 000h,000h,084h,000h,084h,084h,084h,000h,000h,000h,000h,000h,000h,000h,083h,083h	; 95fb  ................
	defb 083h,083h,000h,000h,000h,000h,000h,083h,083h,083h,083h,083h,000h,000h,000h,000h	; 960b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,084h,083h,083h,083h,083h,083h,084h,084h,084h	; 961b  ................
	defb 084h,084h,000h,084h,084h,084h,084h,084h,080h,000h,000h,000h,000h,000h,000h,000h	; 962b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 963b  ................
	defb 000h,000h,000h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,08fh,08fh,08fh	; 964b  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; 965b  ................
	defb 08fh,08fh,08fh,08fh,08fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 966b  ................
	defb 083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,08fh,08fh,08fh,08fh,08fh	; 967b  ................
	defb 08fh,08fh,08fh,08fh,08fh,08fh,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h	; 968b  ................
	defb 084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,083h	; 969b  ................
	defb 000h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h,083h	; 96ab  ................
	defb 083h,083h,000h,08fh,000h,084h,000h,084h,084h,080h,08fh,080h,080h,084h,084h,084h	; 96bb  ................
	defb 084h,084h,084h,084h,084h,084h,084h,084h,000h,000h,000h,000h,000h,000h,000h,084h	; 96cb  ................
	defb 084h,084h,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,083h,000h,000h	; 96db  ................
	defb 000h,000h,000h,000h,000h,083h,083h,083h,09fh,000h,000h,000h,000h,000h,081h,081h	; 96eb  ................
	defb 000h,08fh,08fh,08fh,000h,000h,000h,000h,000h,081h,081h,000h,08fh,08fh,08fh,000h	; 96fb  ................
	defb 000h,000h,000h,000h,000h,000h,084h,084h,084h,084h,082h,082h,000h,000h,000h,000h	; 970b  ................
	defb 000h,000h,000h,000h,000h,082h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 971b  ................
	defb 082h,082h,082h,000h,000h,000h,000h,000h,000h,000h,000h,082h,082h,000h,000h,000h	; 972b  ................
	defb 000h,000h,000h,000h,000h,000h,082h,082h,000h,000h,000h,000h,000h,000h,000h,000h	; 973b  ................
	defb 000h,082h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h,082h,082h,082h,082h	; 974b  ................
	defb 082h,000h,000h,000h,000h,000h,000h,082h,082h,082h,082h,082h,000h,000h,000h,000h	; 975b  ................
	defb 000h,000h,082h,082h,082h,082h,082h,082h,000h,000h,000h,000h,000h,082h,082h,082h	; 976b  ................
	defb 082h,082h,082h,000h,000h,000h,000h,000h,08fh,08fh,08fh,08fh,08fh,084h,084h,084h	; 977b  ................
	defb 084h,084h,084h,08fh,08fh,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h,084h	; 978b  ................
	defb 084h,084h,084h,000h,000h,000h,000h,000h,000h,084h,084h,000h,000h,000h,000h,000h	; 979b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97ab  ...............

; ======================================================================
; CODIGO 0x97ba..0x994b  (401 bytes)
; ======================================================================


pone_los_disparos_enemigos:		; Pone los disparos enemigos
	ld a,(0799ah)		;97ba   ; cuantos disparos enemigos hay
	or a			;97bd   ; cuantos disparos enemigos hay: es cero?
	jr z,pone_los_disparos_enemigos_2		;97be   ; si: adelante, a 0x97D1: cuantos disparos enemigos hay
	ld hl,0799dh		;97c0   ; los disparos enemigos
	ld b,a			;97c3   ; cuantos disparos enemigos hay, a B
pone_los_disparos_enemigos_1:
	push bc			;97c4   ; guarda BC mientras llama a marca_un_disparo_enemigo
	ld e,(hl)			;97c5   ; E, byte bajo de los disparos enemigos
	inc hl			;97c6   ; HL al byte siguiente de los disparos enemigos
	ld d,(hl)			;97c7   ; D, byte alto de los disparos enemigos
	inc hl			;97c8   ; HL al byte siguiente de los disparos enemigos
	push hl			;97c9   ; guarda HL mientras llama a marca_un_disparo_enemigo
	call marca_un_disparo_enemigo		;97ca   ; marca un disparo enemigo
	pop hl			;97cd   ; HL otra vez: cuantos disparos enemigos hay
	pop bc			;97ce   ; BC otra vez: cuantos disparos enemigos hay
	djnz pone_los_disparos_enemigos_1		;97cf   ; repite desde 0x97C4, B vueltas
pone_los_disparos_enemigos_2:
	xor a			;97d1   ; A a cero, para cuantos disparos enemigos hay
	ld (0799ah),a		;97d2   ; guarda cuantos disparos enemigos hay
	ld hl,0799dh		;97d5   ; los disparos enemigos
	ld (0799bh),hl		;97d8   ; guarda donde se apunta el siguiente
	ret			;97db   ; fin de pone_los_disparos_enemigos
marca_un_disparo_enemigo:		; Marca un disparo enemigo
	ld a,e			;97dc
	add a,002h		;97dd   ; A + 2
	srl a		;97df   ; A: entre 2
	srl a		;97e1   ; A: entre 2
	push de			;97e3   ; guarda DE: hace falta para otra cosa
	ld l,a			;97e4
	ld h,000h		;97e5   ; H a cero, para multiplicar solo L
	ld e,l			;97e7
	ld d,h			;97e8   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;97e9   ; HL x 2, y ya esta
	add hl,de			;97ea   ; HL + DE
	add hl,hl			;97eb   ; HL x 2, y ya esta
	add hl,de			;97ec   ; HL + DE
	add hl,hl			;97ed   ; HL x 2, y ya esta
	pop de			;97ee   ; DE otra vez, como en 0x97E3
	ld e,d			;97ef
	ld d,000h		;97f0   ; D a cero: solo cuenta E
	srl e		;97f2   ; E: entre 2
	srl e		;97f4   ; E: entre 2
	srl e		;97f6   ; E: entre 2
	add hl,de			;97f8   ; HL + DE
	ld de,00420h		;97f9   ; el mapa de choques fino
	add hl,de			;97fc   ; HL + el mapa de choques fino
	inc hl			;97fd   ; HL al byte siguiente, que es el que toca
	ld a,003h		;97fe   ; 3, para guardarlo donde apunta HL
	ld (hl),a			;9800   ; lo guarda donde apunta HL
	inc hl			;9801   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9802   ; lo guarda donde apunta HL
	inc hl			;9803   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9804   ; lo guarda donde apunta HL
	ld bc,0000ch		;9805   ; 12: para sumarlo
	ld (hl),001h		;9808   ; 1, en el mapa de choques fino
	inc hl			;980a   ; HL al byte siguiente, para la proxima
	inc hl			;980b   ; HL al byte siguiente, que es el que toca
	ld (hl),082h		;980c   ; 0x82, en el mapa de choques fino
	ld c,00ch		;980e
	add hl,bc			;9810   ; el mapa de choques fino + BC
	ld (hl),001h		;9811   ; 1, en el mapa de choques fino
	inc hl			;9813   ; HL al byte siguiente, para la proxima
	inc hl			;9814   ; HL al byte siguiente, que es el que toca
	ld (hl),002h		;9815   ; 2, en el mapa de choques fino
	ld c,00ch		;9817
	add hl,bc			;9819   ; el mapa de choques fino + BC
	ld a,004h		;981a   ; 4, para guardarlo donde apunta HL
	ld (hl),a			;981c   ; lo guarda donde apunta HL
	inc hl			;981d   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;981e   ; lo guarda donde apunta HL
	inc hl			;981f   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9820   ; lo guarda donde apunta HL
	ret			;9821   ; fin de marca_un_disparo_enemigo
marca_un_disparo_tuyo:		; Marca un disparo tuyo
	ld a,e			;9822
	sub 002h		;9823   ; A - 2
	jp p,marca_un_disparo_tuyo_1		;9825   ; no se sale por la izquierda
	xor a			;9828   ; A a cero, y sin acarreo
marca_un_disparo_tuyo_1:
	ld e,a			;9829
	ld bc,00504h		;982a
	push de			;982d   ; guarda DE: hace falta para otra cosa (lo que se ha avanzado)
	ld de,(078a5h)		;982e   ; lo que se ha avanzado
	inc de			;9832   ; DE al byte siguiente de lo que se ha avanzado
	and a			;9833   ; quita el acarreo antes de restar
	sbc hl,de		;9834   ; HL - lo que se ha avanzado
	pop de			;9836   ; DE otra vez, como en 0x982D
	ld a,000h		;9837   ; 0 menos L
	ret c			;9839   ; sale de marca_un_disparo_tuyo si hay acarreo
	ld a,00ah		;983a   ; 0x0A menos L
	sub l			;983c   ; 0x0A menos L - L
	ld a,000h		;983d   ; 0 menos L
	ret c			;983f   ; sale de marca_un_disparo_tuyo si hay acarreo
	ld a,00bh		;9840   ; 0x0B menos L
	sub l			;9842   ; 0x0B menos L - L
	cp b			;9843
	jr nc,marca_un_disparo_tuyo_2		;9844   ; no: adelante, a 0x9847: tres por fila, para llegar a la suya
	ld b,a			;9846
marca_un_disparo_tuyo_2:
	ld a,l			;9847
	add a,a			;9848   ; tres por fila, para llegar a la suya
	add a,l			;9849
	push de			;984a   ; guarda DE: hace falta para otra cosa
	ld l,a			;984b
	ld h,000h		;984c   ; H a cero, para multiplicar solo L
	ld e,a			;984e
	ld d,h			;984f   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;9850   ; HL x 2, y ya esta
	ex de,hl			;9851   ; HL pasa a DE, y al reves
	add hl,de			;9852   ; HL + DE
	add hl,hl			;9853   ; HL x 2, y quedan 2
	add hl,hl			;9854   ; HL x 2, y quedan 1
	add hl,hl			;9855   ; HL x 2, y ya esta
	add hl,de			;9856   ; HL + DE
	pop de			;9857   ; DE otra vez, como en 0x984A
	ld a,d			;9858
	ld d,000h		;9859   ; D a cero: solo cuenta E
	srl e		;985b   ; E: entre 2
	srl e		;985d   ; E: entre 2
	add hl,de			;985f   ; HL + DE
	add hl,de			;9860   ; HL + DE
	add hl,de			;9861   ; HL + DE
	srl a		;9862   ; A: entre 2
	srl a		;9864   ; A: entre 2
	srl a		;9866   ; A: entre 2
	srl a		;9868   ; A: entre 2
	srl a		;986a   ; A: entre 2
	ld e,a			;986c
	add hl,de			;986d   ; HL + DE
	ld de,0058ch		;986e   ; el mapa de choques reducido
	add hl,de			;9871   ; HL + el mapa de choques reducido
	ld a,085h		;9872   ; 0x85, para guardarlo donde apunta HL
rellena_un_rectangulo:		; Rellena un rectangulo
	push bc			;9874   ; guarda BC: el bucle lo gasta
	ld e,l			;9875
	ld d,h			;9876
	ld b,c			;9877
rellena_un_rectangulo_1:
	ld (hl),a			;9878   ; lo guarda donde apunta HL
	inc hl			;9879   ; HL al byte siguiente, para la proxima
	inc hl			;987a   ; HL al byte siguiente, para la proxima
	inc hl			;987b   ; HL al byte siguiente, para la proxima
	djnz rellena_un_rectangulo_1		;987c   ; repite desde 0x9878, B vueltas
	ld hl,0004eh		;987e   ; 0x004E: a lo que se suma
	add hl,de			;9881   ; 0x004E: a lo que se suma + DE
	pop bc			;9882   ; BC otra vez, como en 0x9874
	djnz rellena_un_rectangulo		;9883   ; repite desde 0x9874, B vueltas
	ret			;9885   ; fin de rellena_un_rectangulo
que_hay_en_un_sitio:		; Cerca de la moto, en fino
	push de			;9886   ; guarda DE: hace falta para otra cosa (lo que se ha avanzado)
	ld de,(078a5h)		;9887   ; lo que se ha avanzado
	ex de,hl			;988b   ; HL pasa a DE: lo que se ha avanzado
	sbc hl,de		;988c   ; lo que se ha avanzado - DE
	ld a,l			;988e   ; lo que se ha avanzado, byte bajo, a A
	ex af,af'			;988f   ; guarda A en el otro juego
	ex de,hl			;9890   ; HL pasa a DE, y al reves
	pop de			;9891   ; DE otra vez, como en 0x9886
	ld a,000h		;9892
	ret c			;9894   ; sale de que_hay_en_un_sitio si hay acarreo
	ex af,af'			;9895   ; recupera el A guardado: 1 vueltas
	cp 002h		;9896   ; lo que se ha avanzado, byte bajo: 2?
	jr c,que_hay_en_un_sitio_cercano		;9898   ; si: que hay en un sitio cercano
	ld b,001h		;989a   ; 1 vueltas
	jr que_hay_mas_lejos		;989c   ; que hay mas lejos
que_hay_en_un_sitio_cercano:		; Que hay en un sitio cercano
	ld a,d			;989e
	add a,006h		;989f   ; A + 6
	ld d,a			;98a1
	and 007h		;98a2   ; A: solo los bits de 7
	cp 004h		;98a4   ; 4?
	ld a,d			;98a6
	jr c,que_hay_en_un_sitio_cercano_1		;98a7   ; si: adelante, a 0x98AB
	add a,008h		;98a9   ; A + 8
que_hay_en_un_sitio_cercano_1:
	srl a		;98ab   ; A: entre 2
	srl a		;98ad   ; A: entre 2
	srl a		;98af   ; A: entre 2
	ld d,a			;98b1
	ld a,e			;98b2
	and 004h		;98b3   ; A: solo los bits de 4
	cp 002h		;98b5   ; 2?
	ld a,e			;98b7
	jr c,que_hay_en_un_sitio_cercano_2		;98b8   ; si: adelante, a 0x98BC
	add a,004h		;98ba   ; A + 4
que_hay_en_un_sitio_cercano_2:
	srl a		;98bc   ; A: entre 2
	srl a		;98be   ; A: entre 2
	ld e,a			;98c0
	ld a,e			;98c1
	push de			;98c2   ; guarda DE: hace falta para otra cosa
	ld l,a			;98c3
	ld h,000h		;98c4   ; H a cero, para multiplicar solo L
	ld e,l			;98c6
	ld d,h			;98c7   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;98c8   ; HL x 2, y ya esta
	add hl,de			;98c9   ; HL + DE
	add hl,hl			;98ca   ; HL x 2, y ya esta
	add hl,de			;98cb   ; HL + DE
	add hl,hl			;98cc   ; HL x 2, y ya esta
	pop de			;98cd   ; DE otra vez: el mapa de choques fino
	ld e,d			;98ce
	ld d,000h		;98cf   ; D a cero: solo cuenta E
	add hl,de			;98d1   ; HL + DE
	ld de,00420h		;98d2   ; el mapa de choques fino
	add hl,de			;98d5   ; HL + el mapa de choques fino
	ld a,00eh		;98d6   ; 0x0E menos B
	sub b			;98d8   ; 0x0E menos B - B
	ld e,a			;98d9
	ld d,000h		;98da
	ld a,000h		;98dc
que_hay_en_un_sitio_cercano_3:
	push bc			;98de   ; guarda BC: el bucle lo gasta
	ld c,a			;98df
que_hay_en_un_sitio_cercano_4:
	ld a,(hl)			;98e0   ; lee el byte que toca
	inc hl			;98e1   ; HL al byte siguiente, para la proxima
	cp c			;98e2   ; el mapa de choques fino, contra C
	jr c,que_hay_en_un_sitio_cercano_5		;98e3   ; si: adelante, a 0x98E6
	ld c,a			;98e5   ; el mapa de choques fino, a C
que_hay_en_un_sitio_cercano_5:
	djnz que_hay_en_un_sitio_cercano_4		;98e6   ; repite desde 0x98E0, B vueltas
	ld a,c			;98e8   ; el mapa de choques fino, a A
	add hl,de			;98e9   ; el mapa de choques fino + DE
	pop bc			;98ea   ; BC otra vez, como en 0x98DE
	dec c			;98eb
	jr nz,que_hay_en_un_sitio_cercano_3		;98ec   ; no: atras, a 0x98DE
	ret			;98ee   ; fin de que_hay_en_un_sitio_cercano
que_hay_mas_lejos:		; Que hay mas lejos
	push de			;98ef   ; guarda DE: hace falta para otra cosa (lo que se ha avanzado)
	ld de,(078a5h)		;98f0   ; lo que se ha avanzado
	inc de			;98f4   ; DE al byte siguiente de lo que se ha avanzado
	and a			;98f5   ; quita el acarreo antes de restar
	sbc hl,de		;98f6   ; HL - lo que se ha avanzado
	pop de			;98f8   ; DE otra vez, como en 0x98EF
	ld a,000h		;98f9   ; 0 menos L
	ret c			;98fb   ; sale de que_hay_mas_lejos si hay acarreo
	ld a,00ah		;98fc   ; 0x0A menos L
	sub l			;98fe   ; 0x0A menos L - L
	ld a,000h		;98ff   ; 0 menos L
	ret c			;9901   ; sale de que_hay_mas_lejos si hay acarreo
	ld a,00bh		;9902   ; 0x0B menos L
	sub l			;9904   ; 0x0B menos L - L
	cp b			;9905   ; A, contra 1 vueltas
	jr nc,que_hay_mas_lejos_1		;9906   ; no: adelante, a 0x9909: tres por fila, para llegar a la suya
	ld b,a			;9908
que_hay_mas_lejos_1:
	ld a,l			;9909
	add a,a			;990a   ; tres por fila, para llegar a la suya
	add a,l			;990b
	push de			;990c   ; guarda DE: hace falta para otra cosa
	ld l,a			;990d
	ld h,000h		;990e   ; H a cero, para multiplicar solo L
	ld e,a			;9910
	ld d,h			;9911   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;9912   ; HL x 2, y ya esta
	ex de,hl			;9913   ; HL pasa a DE, y al reves
	add hl,de			;9914   ; HL + DE
	add hl,hl			;9915   ; HL x 2, y quedan 2
	add hl,hl			;9916   ; HL x 2, y quedan 1
	add hl,hl			;9917   ; HL x 2, y ya esta
	add hl,de			;9918   ; HL + DE
	pop de			;9919   ; DE otra vez, como en 0x990C
	ld a,d			;991a
	ld d,000h		;991b   ; D a cero: solo cuenta E
	srl e		;991d   ; E: entre 2
	srl e		;991f   ; E: entre 2
	add hl,de			;9921   ; HL + DE
	add hl,de			;9922   ; HL + DE
	add hl,de			;9923   ; HL + DE
	srl a		;9924   ; A: entre 2
	srl a		;9926   ; A: entre 2
	srl a		;9928   ; A: entre 2
	srl a		;992a   ; A: entre 2
	srl a		;992c   ; A: entre 2
	ld e,a			;992e
	add hl,de			;992f   ; HL + DE
	ld de,0058ch		;9930   ; el mapa de choques reducido
	add hl,de			;9933   ; HL + el mapa de choques reducido
	ld a,000h		;9934   ; 0, a comparar con el mapa de choques reducido
mira_un_rectangulo:		; Mira un rectangulo
	push bc			;9936   ; guarda BC: el bucle lo gasta
	ld e,l			;9937
	ld d,h			;9938
	ld b,c			;9939
mira_un_rectangulo_1:
	cp (hl)			;993a
	jr nc,mira_un_rectangulo_2		;993b   ; no: adelante, a 0x993E
	ld a,(hl)			;993d   ; lee el byte que toca
mira_un_rectangulo_2:
	inc hl			;993e   ; HL al byte siguiente, para la proxima
	inc hl			;993f   ; HL al byte siguiente, para la proxima
	inc hl			;9940   ; HL al byte siguiente, para la proxima
	djnz mira_un_rectangulo_1		;9941   ; repite desde 0x993A, B vueltas
	ld hl,0004eh		;9943   ; 0x004E: a lo que se suma
	add hl,de			;9946   ; 0x004E: a lo que se suma + DE
	pop bc			;9947   ; BC otra vez, como en 0x9936
	djnz mira_un_rectangulo		;9948   ; repite desde 0x9936, B vueltas
	ret			;994a   ; fin de mira_un_rectangulo

; ----------------------------------------------------------------------
; DATOS trozo_994B: Un trozo de programa que nadie ejecuta
;   0x994b..0x9976  (43 bytes)
DATA_trozo_994B:
	defb 0ech,0c9h,038h,0c8h,0feh,040h,0c8h,0feh,018h,0c8h,0feh,020h,0c8h,03ah,026h,073h	; 994b  ..8..@..... .:&s
	defb 057h,078h,001h,002h,001h,0e5h,0cdh,0e7h,09bh,0e1h,0feh,000h,03eh,008h,0c9h,0feh	; 995b  Wx..........>...
	defb 000h,0cah,056h,093h,0feh,018h,020h,051h,001h,07dh,099h	; 996b  ..V... Q.}.
