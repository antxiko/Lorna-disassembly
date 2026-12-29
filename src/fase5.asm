; ==========================================================================
; LORNA - MSX (Topo Soft) - la fase 5
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01ce4


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l87d6h:	equ 0x087d6
l8899h:	equ 0x08899
l94aeh:	equ 0x094ae
l96f2h:	equ 0x096f2
l984ah:	equ 0x0984a
l9895h:	equ 0x09895

; ======================================================================
; CODIGO 0x1ce4..0x1da2  (190 bytes)
; ======================================================================


empieza:		; Lo que solo se hace una vez al leer la cinta
	ld sp,0fff0h		;1ce4
	call 0c635h		;1ce7
	di			;1cea   ; sin interrupciones mientras: puntos y colores
	call 0c3e6h		;1ceb
	call ensenia_el_marcador		;1cee   ; puntos y colores, con las repeticiones apretadas
	call prepara_los_dibujos		;1cf1   ; las figuras, con su direccion definitiva y vueltas del reves
	ld a,(0c306h)		;1cf4   ; las vidas
	ld (0c307h),a		;1cf7   ; guarda las vidas que ensenia el panel
	call cuenta_las_vidas		;1cfa   ; de una en una
	ld a,(0c302h)		;1cfd   ; la energia
	inc a			;1d00   ; la energia + 1
	ld (0c303h),a		;1d01   ; guarda la energia que ensenia el panel
	call quita_las_marcas		;1d04   ; quita las marcas
	ld a,(0c304h)		;1d07   ; los disparos que quedan
	inc a			;1d0a   ; los disparos que quedan + 1
	ld (0c305h),a		;1d0b   ; guarda los disparos que ensenia el panel
	call mueve_la_barra_de_los_disparos		;1d0e   ; mueve la barra de los disparos
	call 0c65ah		;1d11
	ld hl,0c6a9h		;1d14
	call 0c487h		;1d17
	call espera		;1d1a   ; espera
	call espera		;1d1d   ; espera
	call espera		;1d20   ; espera
	jp empieza_una_partida		;1d23   ; el letrero de la fase y las cuatro teclas de las vidas infinitas
prepara_los_dibujos:		; Las figuras, con su direccion definitiva y vueltas del reves
	ld hl,(032e6h)		;1d26
	ld a,l			;1d29
	or h			;1d2a
	ret nz			;1d2b   ; sale de prepara_los_dibujos si no es cero
	call tabla_de_bytes_girados		;1d2c   ; 256, en 0x4300
	ld hl,032e4h		;1d2f   ; la lista de figuras
	ld bc,034e4h		;1d32
	ld a,046h		;1d35
prepara_los_dibujos_1:
	inc hl			;1d37   ; HL al byte siguiente de la lista de figuras
	inc hl			;1d38   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;1d39   ; E, byte bajo de la lista de figuras
	inc hl			;1d3a   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;1d3b   ; D, byte alto de la lista de figuras
	ex de,hl			;1d3c   ; HL pasa a DE: la lista de figuras
	add hl,bc			;1d3d   ; HL + mascara y puntos, dos bytes por casilla
	ex de,hl			;1d3e   ; HL pasa a DE, y al reves
	ld (hl),d			;1d3f   ; guarda mascara y puntos, dos bytes por casilla, byte alto en la lista de figuras
	dec hl			;1d40   ; HL, al byte de antes de la lista de figuras
	ld (hl),e			;1d41   ; guarda mascara y puntos, dos bytes por casilla, byte bajo en la lista de figuras
	inc hl			;1d42   ; HL al byte siguiente, para la proxima
	inc hl			;1d43   ; HL al byte siguiente, para la proxima
	dec a			;1d44
	jr nz,prepara_los_dibujos_1		;1d45   ; no: atras, a 0x1D37
	ld hl,032e4h		;1d47   ; la lista de figuras
	ld b,046h		;1d4a   ; 70 vueltas
prepara_los_dibujos_2:
	ld a,(hl)			;1d4c   ; lee la lista de figuras
	or a			;1d4d   ; la lista de figuras: es cero?
	jr z,prepara_los_dibujos_4		;1d4e   ; si: adelante, a 0x1D66: el byte de color del MSX
	push bc			;1d50   ; guarda BC mientras llama a da_la_vuelta_a_una_figura
	ld b,(hl)			;1d51   ; B, de la lista de figuras
	inc hl			;1d52   ; HL al byte siguiente de la lista de figuras
	ld c,(hl)			;1d53   ; C, de la lista de figuras
	inc hl			;1d54   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;1d55   ; E, byte bajo de la lista de figuras
	inc hl			;1d56   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;1d57   ; D, byte alto de la lista de figuras
	inc hl			;1d58   ; HL al byte siguiente de la lista de figuras
	push hl			;1d59   ; guarda HL mientras llama a da_la_vuelta_a_una_figura
prepara_los_dibujos_3:
	push bc			;1d5a   ; guarda BC mientras llama a da_la_vuelta_a_una_figura
	ld a,c			;1d5b   ; la lista de figuras, a A
	call da_la_vuelta_a_una_figura		;1d5c   ; con la tabla de bytes girados
	pop bc			;1d5f   ; BC otra vez, como en 0x1D5A
	djnz prepara_los_dibujos_3		;1d60   ; repite desde 0x1D5A, B vueltas: con la tabla de bytes girados
	pop hl			;1d62   ; HL otra vez: el byte de color del MSX
	pop bc			;1d63   ; BC otra vez: el byte de color del MSX
	djnz prepara_los_dibujos_2		;1d64   ; repite desde 0x1D4C, 70 vueltas
prepara_los_dibujos_4:
	ld de,02500h		;1d66   ; el byte de color del MSX
	ld a,0e0h		;1d69
da_la_vuelta_a_una_figura:		; Con la tabla de bytes girados
	ex af,af'			;1d6b   ; guarda A en el otro juego: los dieciseis valores de medio byte, del reves
	ld a,(de)			;1d6c   ; lee el byte de color del MSX
	bit 6,a		;1d6d   ; bit 6 de A?
	ld hl,01da2h		;1d6f   ; los dieciseis valores de medio byte, del reves
	jr nz,da_la_vuelta_a_una_figura_1		;1d72   ; no: adelante, a 0x1D77
	ld hl,01daah		;1d74   ; 0x1DAA: a lo que se suma
da_la_vuelta_a_una_figura_1:
	and 007h		;1d77   ; A: solo los bits de 7
	ld c,a			;1d79
	ld b,000h		;1d7a   ; B a cero: solo cuenta C
	add hl,bc			;1d7c   ; 0x1DAA: a lo que se suma + BC
	ld c,(hl)			;1d7d   ; C, de 0x1DAA: a lo que se suma
	ld a,(de)			;1d7e   ; lee el byte de color del MSX
	bit 7,a		;1d7f   ; bit 7 de A?
	jr z,da_la_vuelta_a_una_figura_2		;1d81   ; no: adelante, a 0x1D84
	inc c			;1d83   ; 0x1DAA: a lo que se suma + 1
da_la_vuelta_a_una_figura_2:
	and 038h		;1d84   ; A: solo los bits de 0x38
	jr z,da_la_vuelta_a_una_figura_4		;1d86   ; si: adelante, a 0x1D9A
	cp 038h		;1d88   ; 0x38?
	jr nz,da_la_vuelta_a_una_figura_3		;1d8a   ; no: adelante, a 0x1D92
	ld a,00eh		;1d8c
	or c			;1d8e   ; A, junto con 0x1DAA: a lo que se suma
	ld c,a			;1d8f
	jr da_la_vuelta_a_una_figura_4		;1d90   ; adelante, a 0x1D9A
da_la_vuelta_a_una_figura_3:
	cp 030h		;1d92   ; 0x30?
	jr nz,da_la_vuelta_a_una_figura_4		;1d94   ; no: adelante, a 0x1D9A
	ld a,00ah		;1d96
	or c			;1d98   ; A, junto con 0x1DAA: a lo que se suma
	ld c,a			;1d99
da_la_vuelta_a_una_figura_4:
	ld a,c			;1d9a
	ld (de),a			;1d9b   ; lo guarda en el byte de color del MSX
	inc de			;1d9c   ; DE al byte siguiente de el byte de color del MSX
	ex af,af'			;1d9d   ; recupera el A guardado
	dec a			;1d9e
	jr nz,da_la_vuelta_a_una_figura		;1d9f   ; no: con la tabla de bytes girados
	ret			;1da1   ; fin de da_la_vuelta_a_una_figura

; ----------------------------------------------------------------------
; DATOS mitades_giradas: Los dieciseis valores de medio byte, del reves
;   0x1da2..0x1db2  (16 bytes)
DATA_mitades_giradas:
	defb 010h,040h,060h,0d0h,020h,070h,0a0h,0e0h,010h,050h,090h,080h,020h,030h,0a0h,0f0h	; 1da2  .@`. p...P.. 0..

; ======================================================================
; CODIGO 0x1db2..0x1dfb  (73 bytes)
; ======================================================================


ensenia_el_marcador:		; Puntos y colores, con las repeticiones apretadas
	di			;1db2   ; sin interrupciones mientras: puntos y colores
	ld hl,00000h		;1db3
	call 0c453h		;1db6
	ld hl,01dfbh		;1db9   ; puntos y colores, con cuenta los que se repiten
ensenia_el_marcador_1:
	ld a,(hl)			;1dbc   ; lee puntos y colores, con cuenta los que se repiten
	cp 009h		;1dbd   ; puntos y colores, con cuenta los que se repiten: 9?
	jr z,ensenia_el_marcador_2		;1dbf   ; si: adelante, a 0x1DC6
	out (098h),a		;1dc1   ; a la VRAM
	inc hl			;1dc3   ; HL al byte siguiente de puntos y colores
	jr ensenia_el_marcador_1		;1dc4   ; atras, a 0x1DBC: a la VRAM
ensenia_el_marcador_2:
	inc hl			;1dc6   ; HL al byte siguiente de puntos y colores
	ld a,(hl)			;1dc7   ; lee puntos y colores, con cuenta los que se repiten
	inc hl			;1dc8   ; HL al byte siguiente de puntos y colores
	or a			;1dc9   ; puntos y colores, con cuenta los que se repiten: es cero?
	jr z,ensenia_el_marcador_4		;1dca   ; si: adelante, a 0x1DD6: los bytes girados
	ld b,a			;1dcc   ; puntos y colores, con cuenta los que se repiten, a B
	ld a,(hl)			;1dcd   ; lee puntos y colores, con cuenta los que se repiten
	inc hl			;1dce   ; HL al byte siguiente de puntos y colores
ensenia_el_marcador_3:
	out (098h),a		;1dcf   ; a la VRAM
	nop			;1dd1
	djnz ensenia_el_marcador_3		;1dd2   ; repite desde 0x1DCF, B vueltas: a la VRAM
	jr ensenia_el_marcador_1		;1dd4   ; atras, a 0x1DBC: a la VRAM
ensenia_el_marcador_4:
	push hl			;1dd6   ; guarda HL: hace falta para otra cosa (los bytes girados)
	ld hl,02000h		;1dd7   ; los bytes girados
	call 0c453h		;1dda
	pop hl			;1ddd   ; HL otra vez, como en 0x1DD6
ensenia_el_marcador_5:
	ld a,(hl)			;1dde   ; lee el byte que toca
	inc hl			;1ddf   ; HL al byte siguiente, para la proxima
	cp 009h		;1de0   ; 9?
	jr z,ensenia_el_marcador_6		;1de2   ; si: adelante, a 0x1DE8
	ld c,001h		;1de4
	jr ensenia_el_marcador_7		;1de6   ; adelante, a 0x1DEF: 8 vueltas
ensenia_el_marcador_6:
	ld a,(hl)			;1de8   ; lee el byte que toca
	inc hl			;1de9   ; HL al byte siguiente, para la proxima
	or a			;1dea   ; A es cero?
	ret z			;1deb   ; sale de ensenia_el_marcador si es cero
	ld c,a			;1dec
	ld a,(hl)			;1ded   ; lee el byte que toca
	inc hl			;1dee   ; HL al byte siguiente, para la proxima
ensenia_el_marcador_7:
	ld b,008h		;1def   ; 8 vueltas
ensenia_el_marcador_8:
	out (098h),a		;1df1   ; a la VRAM
	nop			;1df3
	djnz ensenia_el_marcador_8		;1df4   ; repite desde 0x1DF1, 8 vueltas: a la VRAM
	dec c			;1df6
	jr nz,ensenia_el_marcador_7		;1df7   ; no: atras, a 0x1DEF: 8 vueltas
	jr ensenia_el_marcador_5		;1df9   ; atras, a 0x1DDE

; ----------------------------------------------------------------------
; DATOS marcador_apretado: Puntos y colores, con cuenta los que se repiten;
;   luego es bufer
;   0x1dfb..0x2500  (1797 bytes)
DATA_marcador_apretado:
	defb 009h,0ffh,000h,009h,0ffh,000h,009h,0c2h,000h,0ffh,081h,009h,008h,0bdh,0bfh,080h	; 1dfb  ................
	defb 0ffh,009h,036h,000h,004h,00ch,014h,024h,054h,0b4h,074h,0f4h,004h,0fch,009h,033h	; 1e0b  ..6....$T.t....3
	defb 000h,007h,018h,027h,05fh,05fh,0bfh,0bfh,0bfh,05fh,05fh,027h,018h,007h,009h,033h	; 1e1b  ...'__...__'...3
	defb 000h,0c0h,030h,0c8h,0f4h,0f4h,0fah,0fah,0fah,0f4h,0f4h,0c8h,030h,0c0h,009h,033h	; 1e2b  ..0.........0..3
	defb 000h,0ffh,080h,009h,009h,0bdh,080h,0ffh,009h,033h,000h,0fch,004h,009h,004h,0f4h	; 1e3b  .........3......
	defb 004h,07ch,0a0h,0d0h,0e8h,004h,0fch,009h,033h,000h,0ffh,080h,0beh,0bfh,0bfh,0bfh	; 1e4b  .|......3.......
	defb 09fh,0aeh,0b6h,0bah,0bch,080h,0ffh,009h,033h,000h,0fch,004h,0f4h,074h,0b4h,0d4h	; 1e5b  ........3....t..
	defb 0e4h,0f0h,0f4h,0f4h,0f4h,004h,0fch,009h,033h,000h,003h,004h,005h,00bh,00bh,017h	; 1e6b  ........3.......
	defb 017h,02bh,02dh,05eh,05fh,080h,0ffh,009h,033h,000h,080h,040h,040h,0a0h,0a0h,0d0h	; 1e7b  .+-^_...3..@@...
	defb 0d0h,0e8h,0e8h,0f4h,074h,002h,0feh,009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h	; 1e8b  ....t...........
	defb 009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h	; 1e9b  ................
	defb 0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h,022h,000h,001h,03ch,047h,007h,003h	; 1eab  ........."..<G..
	defb 000h,001h,007h,000h,000h,000h,003h,002h,007h,00eh,008h,008h,008h,004h,000h,000h	; 1ebb  ................
	defb 000h,006h,009h,01eh,000h,001h,035h,016h,00bh,003h,000h,000h,000h,003h,008h,000h	; 1ecb  ......5.........
	defb 011h,09fh,07dh,0f6h,08dh,0fah,017h,0c7h,07fh,09bh,08fh,0f7h,0ffh,0abh,003h,000h	; 1edb  ..}.............
	defb 03ch,066h,042h,042h,042h,0e7h,0e7h,0e7h,07eh,03ch,009h,01ch,000h,080h,061h,0dfh	; 1eeb  <fBBB...~<....a.
	defb 0f9h,0f6h,063h,00fh,098h,070h,031h,0d7h,0ffh,07fh,08ah,001h,0ebh,05fh,0ffh,0ffh	; 1efb  ..c..p1......_..
	defb 0feh,0ffh,0fah,05dh,0ffh,0ffh,0bah,055h,00ah,007h,003h,018h,00bh,064h,009h,01fh	; 1f0b  ...]...U.....d..
	defb 000h,00fh,0ffh,0cfh,09fh,07fh,0ffh,09fh,017h,07dh,0feh,0ffh,0ffh,0ffh,0bfh,057h	; 1f1b  .........}.....W
	defb 0abh,0f7h,0ffh,07fh,0eah,0c5h,0aah,055h,0aah,0ddh,0bah,070h,0cah,091h,02eh,000h	; 1f2b  .......U...p....
	defb 040h,003h,009h,020h,000h,0f0h,0f8h,0beh,0dfh,0feh,0ffh,0ffh,0ffh,0bfh,0f5h,0aah	; 1f3b  @.. ............
	defb 0cdh,0fah,0fdh,0afh,045h,088h,054h,0aah,054h,0e8h,051h,0a0h,040h,038h,04ch,011h	; 1f4b  ....E.T.T.Q.@8L.
	defb 0c3h,083h,037h,067h,0c7h,007h,007h,002h,001h,009h,01bh,000h,003h,007h,00fh,01bh	; 1f5b  ..7g............
	defb 077h,0f6h,0fch,0f9h,0f1h,0e1h,0d0h,0a0h,000h,0b0h,0f5h,0a8h,040h,021h,061h,063h	; 1f6b  w...........@!ac
	defb 0e7h,08fh,08fh,01fh,03fh,07eh,0deh,0feh,0feh,07ch,0fch,0f8h,0f8h,0f0h,0e0h,080h	; 1f7b  ....?~...|......
	defb 009h,01ah,000h,001h,07fh,009h,004h,0ffh,08dh,036h,067h,063h,02fh,0efh,0f7h,0f3h	; 1f8b  .........6gc/...
	defb 0f5h,0b7h,077h,0e3h,0c3h,0d1h,0c8h,080h,095h,02bh,027h,02fh,027h,027h,057h,01bh	; 1f9b  ..w......+'/''W.
	defb 053h,039h,07ch,076h,03fh,03ah,01dh,007h,009h,01ah,000h,01dh,0feh,0efh,0f3h,0ffh	; 1fab  S9|v?:..........
	defb 0ffh,0e6h,0f2h,08dh,027h,087h,083h,0f3h,0feh,0ffh,0ffh,0f9h,0e6h,0c0h,0e4h,0f8h	; 1fbb  ....'...........
	defb 003h,003h,0ebh,0f7h,0abh,0c1h,0e1h,0f0h,0f8h,0f4h,0f0h,0e4h,008h,0d8h,0f0h,0c1h	; 1fcb  ................
	defb 009h,01ch,000h,0e0h,048h,0d0h,0d8h,0e8h,0ech,07dh,05ah,0e8h,0f9h,0e0h,080h,028h	; 1fdb  ....H....}Z....(
	defb 000h,080h,00fh,01fh,04fh,02dh,091h,0c8h,0e7h,0f3h,0fdh,0f9h,0f9h,0fbh,0f3h,027h	; 1feb  ....O-.........'
	defb 045h,00ah,000h,001h,05fh,0bfh,07fh,0bfh,005h,009h,019h,000h,001h,009h,005h,002h	; 1ffb  E..._...........
	defb 001h,000h,080h,080h,009h,007h,000h,0c0h,0e0h,0e0h,0f0h,0f8h,03ch,0ceh,0e1h,0f0h	; 200b  ............<...
	defb 0f5h,052h,097h,0ebh,017h,02fh,05fh,009h,005h,0ffh,075h,002h,009h,018h,000h,0ffh	; 201b  .R.../_...u.....
	defb 000h,0ffh,0ffh,0ffh,000h,0ffh,009h,00fh,000h,001h,003h,007h,0a7h,079h,07eh,0bfh	; 202b  .............y~.
	defb 0dfh,0efh,0ffh,0ffh,0ffh,0feh,0f2h,0f6h,0feh,0f0h,07ch,009h,018h,000h,0ffh,000h	; 203b  ..........|.....
	defb 0ffh,0ffh,0ffh,000h,0ffh,009h,008h,000h,001h,00eh,01eh,023h,060h,086h,03fh,0f9h	; 204b  ...........#`.?.
	defb 0ffh,0f7h,0a7h,04fh,09fh,05fh,09fh,03fh,03fh,03fh,07fh,009h,004h,0ffh,07fh,03eh	; 205b  ...O._.???.....>
	defb 009h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,009h,008h,000h,0d8h,08ch,0e6h	; 206b  ................
	defb 03dh,084h,099h,04fh,087h,009h,005h,0ffh,0fdh,0a2h,050h,0feh,009h,006h,0ffh,0cfh	; 207b  =..O......P.....
	defb 01eh,009h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,009h,00bh,000h,0f0h,07eh	; 208b  ...............~
	defb 009h,005h,0ffh,0bfh,07fh,0feh,0f5h,0a0h,000h,08ah,055h,00fh,08fh,0cfh,0cfh,08fh	; 209b  ..........U.....
	defb 085h,02ah,009h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,009h,00eh,000h,080h	; 20ab  .*..............
	defb 0c0h,0c0h,0c0h,088h,014h,002h,06dh,094h,000h,000h,01fh,03fh,09fh,09ah,0d9h,082h	; 20bb  ......m....?....
	defb 000h,080h,009h,018h,000h,0ffh,009h,005h,000h,0ffh,009h,014h,000h,00eh,045h,00bh	; 20cb  ..............E.
	defb 017h,0fah,0f4h,0b9h,055h,020h,040h,007h,07fh,010h,009h,018h,000h,0ffh,009h,005h	; 20db  ....U @.........
	defb 000h,0ffh,009h,015h,000h,051h,0aah,075h,03fh,07fh,02ah,055h,00ah,090h,0e8h,0e0h	; 20eb  .....Q.u?.*U....
	defb 009h,019h,000h,0ffh,009h,005h,000h,0ffh,009h,015h,000h,040h,0b4h,07ah,0b8h,05dh	; 20fb  ...........@.z.]
	defb 088h,044h,08ah,05ch,008h,010h,009h,01ah,000h,009h,005h,080h,009h,016h,000h,001h	; 210b  .D.\............
	defb 007h,061h,03bh,03dh,0bfh,017h,013h,001h,080h,009h,017h,000h,002h,003h,003h,003h	; 211b  .a;=............
	defb 002h,006h,006h,006h,00ch,038h,050h,058h,02ch,017h,00bh,004h,003h,009h,00dh,000h	; 212b  .....8PX,.......
	defb 00ah,041h,0f8h,0fch,0fch,0fdh,0fch,0f8h,0f2h,044h,000h,005h,009h,015h,000h,0f0h	; 213b  .A.......D......
	defb 044h,0fch,00ch,074h,014h,009h,005h,004h,00ch,008h,018h,030h,0e0h,040h,009h,00eh	; 214b  D..t.......0.@..
	defb 000h,082h,0edh,0e5h,050h,073h,079h,07ah,070h,0aah,010h,0a0h,040h,009h,016h,000h	; 215b  ....Psyzp...@...
	defb 002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h,050h,058h,02ch,017h,00bh,004h	; 216b  .........8PX,...
	defb 003h,009h,00ch,000h,00fh,0c4h,041h,00ah,05dh,0b8h,0d1h,080h,032h,009h,019h,000h	; 217b  ......A.]...2...
	defb 0f0h,044h,0fch,00ch,074h,014h,009h,005h,004h,00ch,008h,018h,030h,0e0h,040h,009h	; 218b  .D..t.......0.@.
	defb 00eh,000h,040h,0f8h,0fah,05fh,0aah,0d5h,02eh,01dh,001h,001h,00ah,009h,017h,000h	; 219b  ..@.._..........
	defb 002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h,050h,058h,02ch,017h,00bh,004h	; 21ab  .........8PX,...
	defb 003h,009h,00fh,000h,080h,040h,0e0h,060h,068h,060h,0e8h,050h,020h,080h,009h,015h	; 21bb  .....@.`h`.P ...
	defb 000h,0f0h,044h,0fch,00ch,074h,014h,009h,005h,004h,00ch,008h,018h,030h,0e0h,040h	; 21cb  ..D..t.......0.@
	defb 009h,0bfh,000h,001h,003h,000h,004h,006h,000h,003h,002h,002h,001h,003h,002h,001h	; 21db  ................
	defb 009h,005h,000h,003h,003h,000h,009h,005h,003h,005h,00fh,009h,019h,000h,001h,003h	; 21eb  ................
	defb 002h,003h,001h,000h,000h,038h,073h,02fh,00fh,087h,001h,00fh,004h,081h,000h,001h	; 21fb  .....8s/........
	defb 004h,00dh,006h,002h,000h,01ch,038h,078h,070h,0e0h,0c0h,009h,004h,000h,080h,000h	; 220b  ......8xp.......
	defb 000h,080h,000h,080h,009h,019h,000h,0c0h,0e0h,0a0h,0e0h,0c0h,080h,000h,08eh,0e7h	; 221b  ................
	defb 07ah,0f8h,0f1h,0c0h,0f8h,010h,0c1h,000h,0c0h,010h,0d8h,010h,0a0h,008h,01ch,01ch	; 222b  z...............
	defb 00ch,00ch,00eh,004h,001h,003h,000h,000h,001h,009h,004h,000h,001h,009h,024h,000h	; 223b  ..............$.
	defb 080h,0c0h,000h,010h,070h,000h,030h,020h,000h,060h,0a0h,080h,009h,009h,000h,080h	; 224b  ....p.0 .`......
	defb 0c0h,0c0h,040h,020h,0e0h,0f0h,009h,040h,000h,009h,000h,009h,050h,011h,041h,041h	; 225b  ..@ ...@....P.AA
	defb 009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h	; 226b  ....q....q....q.
	defb 006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h	; 227b  ...q....q....q..
	defb 011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h	; 228b  ..q....q....q...
	defb 0f1h,071h,009h,006h,011h,041h,041h,009h,0ffh,011h,009h,05ah,011h,009h,005h,0f1h	; 229b  .q...AA....Z....
	defb 011h,011h,011h,0a1h,0f1h,0a1h,0f1h,0c1h,011h,011h,011h,009h,005h,0a1h,011h,011h	; 22ab  ................
	defb 011h,009h,005h,0a1h,011h,011h,011h,009h,004h,0a1h,0f1h,011h,011h,011h,0a1h,0a1h	; 22bb  ................
	defb 0f1h,0f1h,0f1h,011h,011h,011h,0a1h,0f1h,0f1h,0f1h,0e1h,011h,011h,011h,0a1h,009h	; 22cb  ................
	defb 004h,0f1h,011h,011h,011h,0a1h,0f1h,0f1h,0f1h,0e1h,011h,011h,011h,0f1h,0e1h,0f1h	; 22db  ................
	defb 0e1h,0e1h,011h,011h,011h,0f1h,0e1h,0f1h,0e1h,0e1h,011h,011h,011h,0f1h,0e1h,0f1h	; 22eb  ................
	defb 0f1h,0f1h,011h,011h,011h,0f1h,0e1h,0f1h,0f1h,0f1h,011h,011h,0f1h,0f1h,0e1h,0f1h	; 22fb  ................
	defb 0f1h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h,0e1h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h	; 230b  .q.......q......
	defb 071h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h,071h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h	; 231b  qq......qq......
	defb 071h,071h,011h,011h,009h,004h,0e1h,0f1h,0e1h,011h,011h,071h,071h,071h,0e1h,0f1h	; 232b  qq.........qqq..
	defb 0e1h,011h,011h,071h,071h,071h,0e1h,071h,071h,011h,011h,071h,071h,071h,0e1h,071h	; 233b  ...qqq.qq..qqq.q
	defb 071h,011h,011h,071h,071h,071h,0e1h,071h,071h,011h,011h,071h,071h,071h,0e1h,071h	; 234b  q..qqq.qq..qqq.q
	defb 071h,011h,011h,071h,071h,071h,0e1h,0f1h,0f1h,011h,011h,009h,004h,0e1h,0f1h,0f1h	; 235b  q..qqq..........
	defb 011h,011h,0f1h,0f1h,009h,004h,0a1h,011h,011h,0f1h,009h,005h,041h,011h,011h,0f1h	; 236b  ............A...
	defb 009h,005h,041h,011h,011h,0f1h,009h,005h,041h,011h,011h,0f1h,009h,005h,041h,011h	; 237b  ..A.....A.....A.
	defb 011h,0f1h,0f1h,0a1h,0a1h,0f1h,0f1h,009h,000h,000h,000h,000h,000h,000h,000h,000h	; 238b  ................
	defb 0d9h,039h,0b9h,079h,0f9h,005h,085h,045h,0c5h,025h,0a5h,065h,0e5h,015h,095h,055h	; 239b  .9.y...E.%.e...U
	defb 0d5h,035h,0b5h,075h,0f5h,00dh,08dh,04dh,0cdh,02dh,0adh,06dh,0edh,01dh,09dh,05dh	; 23ab  .5.u...M.-.m...]
	defb 0ddh,03dh,0bdh,07dh,0fdh,003h,083h,043h,0c3h,023h,0a3h,063h,0e3h,013h,093h,053h	; 23bb  .=.}...C.#.c...S
	defb 0d3h,033h,0b3h,073h,0f3h,00bh,08bh,04bh,0cbh,02bh,0abh,06bh,0ebh,01bh,09bh,05bh	; 23cb  .3.s...K.+.k...[
	defb 0dbh,03bh,0bbh,07bh,0fbh,007h,087h,047h,0c7h,027h,0a7h,067h,0e7h,017h,097h,057h	; 23db  .;.{...G.'.g...W
	defb 0d7h,037h,0b7h,077h,0f7h,00fh,08fh,04fh,0cfh,02fh,0afh,06fh,0efh,01fh,09fh,05fh	; 23eb  .7.w...O./.o..._
	defb 0dfh,03fh,0bfh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23fb  .?..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 240b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 241b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 242b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,061h,070h,071h,080h	; 243b  ...........`apq.
	defb 081h,090h,091h,010h,011h,012h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 244b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 245b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 246b  ................
	defb 000h,000h,000h,000h,000h,000h,020h,021h,022h,023h,024h,030h,031h,032h,033h,034h	; 247b  ...... !"#$01234
	defb 040h,041h,042h,043h,044h,050h,051h,052h,053h,054h,000h,000h,000h,000h,000h,000h	; 248b  @ABCDPQRST......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 249b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24eb  ................
	defb 000h,000h,000h,000h,000h	; 24fb

; ----------------------------------------------------------------------
; DATOS colores_de_las_letras: El byte de color del MSX
;   0x2500..0x2600  (256 bytes)
DATA_colores_de_las_letras:
	defb 044h,041h,041h,041h,041h,041h,041h,041h,041h,004h,004h,044h,044h,044h,004h,004h	; 2500  DAAAAAAAA..DDD..
	defb 044h,044h,004h,044h,044h,044h,004h,004h,044h,004h,004h,004h,044h,044h,044h,046h	; 2510  DD.DDD..D...DDDF
	defb 046h,046h,046h,006h,006h,006h,006h,046h,046h,046h,046h,006h,006h,006h,046h,046h	; 2520  FFF....FFFF...FF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 2530  FFFFFFFFFFFFFFFF
	defb 046h,046h,006h,006h,006h,006h,042h,042h,042h,042h,042h,042h,042h,042h,043h,043h	; 2540  FF....BBBBBBBBCC
	defb 043h,006h,046h,046h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,047h	; 2550  C.FF...........G
	defb 006h,046h,046h,046h,046h,046h,046h,046h,046h,006h,006h,006h,006h,006h,006h,006h	; 2560  .FFFFFFFF.......
	defb 006h,046h,046h,006h,046h,046h,046h,046h,046h,046h,006h,046h,046h,006h,046h,046h	; 2570  .FF.FFFFFF.FF.FF
	defb 006h,047h,046h,046h,046h,046h,047h,046h,046h,046h,046h,047h,006h,006h,006h,006h	; 2580  .GFFFFGFFFFG....
	defb 047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,006h	; 2590  GGGGGFFFFFFFFFF.
	defb 047h,046h,046h,046h,046h,006h,006h,046h,046h,046h,046h,046h,046h,006h,006h,046h	; 25a0  GFFFF..FFFFFF..F
	defb 046h,046h,046h,046h,046h,046h,046h,006h,047h,046h,046h,046h,046h,046h,046h,046h	; 25b0  FFFFFFF.GFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,006h,006h,006h,046h	; 25c0  FFFFFFFFFFFF...F
	defb 006h,041h,000h,001h,000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25d0  .A..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 25f0  ................

; ----------------------------------------------------------------------
; DATOS letras_del_decorado: De ocho bytes
;   0x2600..0x2cc0  (1728 bytes)
DATA_letras_del_decorado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,055h,0aah,055h,0aah,000h,0ffh,0ffh,0ffh	; 2600  ........U.U.....
	defb 018h,00ch,00ch,006h,006h,006h,000h,006h,006h,000h,006h,000h,000h,006h,000h,002h	; 2610  ................
	defb 000h,002h,000h,002h,000h,000h,000h,000h,000h,000h,002h,000h,002h,004h,008h,008h	; 2620  ................
	defb 00ah,010h,020h,020h,020h,020h,010h,00ah,090h,000h,000h,000h,000h,000h,000h,090h	; 2630  ..    ..........
	defb 008h,004h,002h,000h,002h,000h,002h,000h,040h,020h,018h,006h,001h,000h,000h,000h	; 2640  ........@ ......
	defb 055h,0abh,015h,00ah,015h,080h,085h,080h,0ffh,07fh,0ffh,0dfh,07fh,055h,0bfh,055h	; 2650  U............U.U
	defb 0feh,0fch,0f8h,0e0h,080h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 2660  ................
	defb 020h,00ah,025h,00ah,015h,00ah,025h,00ah,055h,0ffh,0bfh,0ffh,05fh,0ffh,0bfh,0ffh	; 2670   .%...%.U..._...
	defb 080h,080h,080h,080h,080h,080h,080h,080h,001h,002h,004h,004h,004h,004h,002h,001h	; 2680  ................
	defb 015h,00bh,015h,02ah,015h,02bh,015h,002h,0ffh,07fh,0ffh,0bfh,0ffh,077h,0ffh,0aah	; 2690  ...*.+.......w..
	defb 080h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,001h,001h,001h,001h,001h,001h,001h,001h	; 26a0  ................
	defb 020h,00ah,025h,00ah,015h,00ah,025h,00ah,055h,0ffh,0bfh,0ffh,05fh,0ffh,0bfh,0ffh	; 26b0   .%...%.U..._...
	defb 080h,080h,080h,080h,080h,080h,080h,080h,025h,00ah,025h,00ah,015h,00ah,025h,00ah	; 26c0  ........%.%...%.
	defb 05fh,0ffh,0bfh,0ffh,05fh,0ffh,0bfh,0ffh,001h,03eh,040h,080h,089h,082h,085h,092h	; 26d0  _..._....>@.....
	defb 000h,00ah,005h,02ah,015h,0aah,055h,0aah,00ah,0ffh,0bbh,0ffh,05fh,0ffh,0bfh,0f7h	; 26e0  ...*..U....._...
	defb 080h,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,007h,08bh,005h,08bh,006h,08bh,005h	; 26f0  ................
	defb 000h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,07fh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2700  ................
	defb 002h,0fch,0feh,0feh,0feh,0feh,0feh,0feh,08bh,006h,08bh,005h,082h,000h,080h,055h	; 2710  ...............U
	defb 0ffh,0f7h,0ddh,077h,0aah,000h,000h,055h,0ffh,0ffh,0ddh,077h,0aah,000h,000h,055h	; 2720  ...w...U...w...U
	defb 0feh,0feh,0feh,0eeh,0b8h,000h,000h,055h,084h,000h,092h,005h,08ah,005h,08ah,005h	; 2730  .......U........
	defb 022h,088h,022h,055h,0aah,051h,0aah,055h,008h,0a2h,008h,055h,0aah,050h,0aah,055h	; 2740  "."U.Q.U...U.P.U
	defb 088h,020h,088h,054h,0aah,044h,0aah,054h,08ah,004h,08ah,005h,082h,000h,080h,055h	; 2750  . .T.D.T.......U
	defb 0aah,055h,088h,055h,0aah,000h,000h,055h,0aah,054h,0aah,044h,0a8h,000h,000h,055h	; 2760  .U.U...U.T.D...U
	defb 000h,055h,0aah,055h,0eeh,0ffh,0ffh,0ffh,000h,054h,0aah,054h,0eah,0fch,0feh,0feh	; 2770  .U.U.....T.T....
	defb 000h,005h,08ah,005h,08bh,006h,08bh,005h,000h,055h,02ah,05dh,0ffh,0ffh,0ffh,07fh	; 2780  .........U*]....
	defb 001h,020h,089h,022h,055h,0a8h,055h,0aah,008h,000h,024h,08ah,055h,0aah,055h,0a2h	; 2790  . ."U.U...$.U.U.
	defb 002h,020h,089h,022h,055h,0aah,051h,0aah,000h,049h,014h,0aah,055h,0aah,055h,0aah	; 27a0  . ."U.Q..I..U.U.
	defb 055h,0aah,055h,0aah,055h,0aeh,055h,0bfh,055h,0aah,055h,0aah,055h,0abh,05dh,0ebh	; 27b0  U.U.U.U.U.U.U.].
	defb 055h,0aah,055h,0aah,075h,0aah,055h,0bbh,055h,0aah,055h,0aah,055h,0abh,0f5h,0afh	; 27c0  U.U.u.U.U.U.U...
	defb 055h,0ebh,0fdh,0ffh,05fh,0bfh,05bh,0aeh,0ddh,0ffh,0ffh,0ffh,0ffh,0eah,0d7h,0e9h	; 27d0  U..._.[.........
	defb 075h,0feh,0ffh,0ffh,0beh,0edh,0bfh,077h,05dh,0bfh,0ffh,0dfh,0afh,05fh,0ffh,07fh	; 27e0  u......w]...._..
	defb 05dh,0fah,0fdh,0aah,0f7h,0fbh,0fah,0fdh,056h,0fbh,07fh,0efh,077h,0ffh,0bbh,0fbh	; 27f0  ].......V...w...
	defb 0aah,05dh,0b7h,07eh,0ffh,05fh,0efh,0f5h,0bah,0d5h,0afh,0dfh,0ffh,0ffh,0fah,0d7h	; 2800  .].~._..........
	defb 0ddh,0aah,055h,0aah,055h,0aah,045h,080h,0f5h,0aah,055h,0aah,055h,0aah,054h,088h	; 2810  ..U.U.E...U.U.T.
	defb 0f7h,0aah,055h,0aah,055h,0aah,015h,002h,076h,0abh,055h,0aah,055h,0aah,055h,0aah	; 2820  ..U.U...v.U.U.U.
	defb 000h,01ch,001h,03bh,07dh,0feh,0feh,07ch,01ch,000h,038h,07dh,0feh,0feh,07dh,003h	; 2830  ...;}..|..8}..}.
	defb 010h,03bh,0d7h,0efh,0f0h,0f7h,0efh,00fh,03bh,017h,00fh,0cfh,0efh,0f0h,0f7h,0efh	; 2840  .;......;.......
	defb 003h,087h,0cfh,0efh,0e1h,04eh,09fh,0bfh,080h,0c3h,0e7h,0e1h,0eeh,0dfh,03fh,0bfh	; 2850  .....N........?.
	defb 086h,0cfh,0efh,0e2h,0dch,0beh,03eh,09ch,00eh,08fh,0c2h,0dch,0beh,03eh,0beh,09ch	; 2860  ......>......>..
	defb 03eh,07eh,0fch,0fch,0fch,07ch,078h,038h,0e0h,0f8h,070h,0f8h,0fch,0fch,078h,078h	; 2870  >~...|x8..p...xx
	defb 000h,000h,070h,0b8h,07ch,0f8h,07ch,078h,0aah,054h,088h,054h,0aah,000h,001h,051h	; 2880  ..p.|.|x.T.T...Q
	defb 001h,051h,0abh,053h,0e1h,0f2h,0f1h,0f2h,080h,0f8h,0f0h,0e1h,0e1h,002h,0c3h,005h	; 2890  .Q.S............
	defb 0f3h,0f7h,0f7h,0e6h,0b8h,000h,000h,055h,08bh,006h,00bh,005h,082h,000h,080h,055h	; 28a0  .......U.......U
	defb 00ah,015h,02bh,057h,02bh,057h,02fh,056h,0aah,0ffh,0ffh,0fah,0d5h,0aah,050h,0a0h	; 28b0  ..+W+W/V......P.
	defb 0aah,0ffh,0ffh,0afh,055h,02ah,005h,002h,0a0h,0f8h,0fch,0feh,0feh,0feh,07eh,0beh	; 28c0  ....U*........~.
	defb 02fh,05eh,02dh,05fh,02eh,05eh,02eh,05eh,040h,080h,000h,000h,000h,000h,000h,000h	; 28d0  /^-_.^.^@.......
	defb 001h,000h,000h,000h,000h,000h,000h,000h,05eh,0beh,05eh,0aeh,05eh,02eh,05eh,02eh	; 28e0  ........^.^.^.^.
	defb 02eh,05eh,02eh,05eh,02eh,05eh,02eh,05eh,000h,000h,000h,000h,000h,000h,000h,000h	; 28f0  .^.^.^.^........
	defb 05eh,02eh,05eh,02eh,05eh,02eh,05eh,02eh,080h,000h,011h,044h,0aah,055h,0ffh,0ffh	; 2900  ^.^.^.^....D.U..
	defb 010h,000h,044h,011h,0aah,055h,0ffh,0ffh,000h,000h,051h,004h,0aah,055h,0ffh,0ffh	; 2910  ..D..U....Q..U..
	defb 040h,000h,011h,044h,0aah,055h,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ddh,077h,0ddh	; 2920  @..D.U........w.
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0dfh,075h,0dfh,0ffh,0ffh,0dfh,0ffh,0ffh,077h,0ddh,077h	; 2930  ......u......w.w
	defb 0ffh,0ffh,0ffh,0ddh,0ffh,077h,0ddh,077h,0aah,055h,000h,000h,000h,000h,0aah,055h	; 2940  .....w.w.U.....U
	defb 0aah,055h,000h,000h,000h,000h,0aah,055h,0aah,055h,000h,000h,000h,000h,0aah,055h	; 2950  .U.....U.U.....U
	defb 0aah,055h,000h,000h,000h,000h,0aah,055h,0eeh,0bbh,0eeh,0ffh,0ffh,0fbh,0ffh,0ffh	; 2960  .U.....U........
	defb 0eeh,0bbh,0eeh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0aeh,0fbh,0ffh,0dfh,0ffh,0ffh,0ffh	; 2970  ................
	defb 0bbh,0eeh,0bbh,0ffh,0ffh,0efh,0ffh,0ffh,040h,0aah,0e5h,0d2h,0a0h,050h,0f0h,07ah	; 2980  ........@....P.z
	defb 0b8h,0d0h,0a8h,0d8h,0fch,0fch,0f8h,0d4h,076h,0aah,054h,0aah,054h,0aah,054h,0aah	; 2990  ........v.T.T.T.
	defb 000h,0aah,055h,020h,08ah,000h,000h,0aah,000h,0aah,055h,088h,022h,000h,008h,0a9h	; 29a0  ..U ......U."...
	defb 000h,0aah,055h,088h,022h,000h,000h,02ah,000h,0aah,055h,022h,088h,000h,000h,02ah	; 29b0  ..U."..*..U"...*
	defb 055h,0ebh,07dh,07fh,01fh,03fh,03bh,00eh,01dh,01ah,00dh,08ah,087h,083h,042h,045h	; 29c0  U.}..?;.......BE
	defb 041h,022h,021h,020h,011h,010h,009h,000h,000h,000h,002h,020h,00ah,015h,03fh,07fh	; 29d0  A"! ....... ..?.
	defb 007h,03fh,07fh,0fbh,0dfh,0feh,0f7h,0ddh,000h,001h,003h,006h,00ch,018h,02ah,055h	; 29e0  .?............*U
	defb 000h,000h,000h,008h,000h,050h,0fch,0feh,0c0h,0f8h,0fch,0eeh,0feh,0bah,0feh,056h	; 29f0  .....P.........V
	defb 000h,000h,080h,0c0h,060h,030h,018h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 2a00  ....`0..........
	defb 000h,000h,020h,008h,010h,000h,000h,000h,000h,000h,0a0h,058h,0b0h,040h,000h,000h	; 2a10  .. ........X.@..
	defb 000h,000h,080h,000h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a30  ................
	defb 002h,001h,000h,001h,000h,001h,000h,000h,02ah,055h,02ah,055h,0aah,055h,02ah,005h	; 2a40  ........*U*U.U*.
	defb 000h,008h,040h,000h,012h,000h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a50  ..@...D.........
	defb 000h,008h,000h,014h,000h,000h,000h,000h,000h,009h,00ah,015h,00ah,000h,000h,000h	; 2a60  ................
	defb 000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a80  ................
	defb 000h,040h,080h,000h,080h,040h,000h,000h,028h,054h,0aah,054h,0aah,055h,0aah,050h	; 2a90  .@...@..(T.T.U.P
	defb 000h,042h,000h,010h,000h,042h,010h,000h,00ah,02fh,055h,0aah,05fh,0bfh,075h,0bbh	; 2aa0  .B...B.../U._.u.
	defb 0aah,0ffh,055h,0aah,055h,0aah,0d5h,0abh,0aah,0ffh,050h,087h,03fh,0ffh,0ffh,0ffh	; 2ab0  ..U.U.....P.?...
	defb 0aah,0ffh,0b7h,0ffh,0ffh,0ffh,0ffh,080h,075h,0ebh,077h,0eah,0ddh,0eeh,0d7h,0eah	; 2ac0  ........u.w.....
	defb 0d7h,0afh,04fh,09fh,05fh,09fh,03fh,0bfh,0feh,0f8h,0f0h,0e0h,0c0h,0c0h,080h,080h	; 2ad0  ..O._.?.........
	defb 000h,000h,000h,080h,0c0h,0e0h,070h,060h,075h,0bah,075h,0eah,074h,0aeh,05ch,0bah	; 2ae0  ......p`u.u.t.\.
	defb 03fh,07fh,07fh,07fh,0feh,0feh,0feh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 2af0  ?...............
	defb 05dh,0beh,0fdh,0feh,0ffh,0fbh,07fh,01fh,054h,0aah,075h,0f9h,07dh,0f9h,0ddh,0fbh	; 2b00  ].......T.u.}...
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0f8h,0f8h,073h,0bbh,07bh,0bbh,0dbh,0fbh,073h,0ebh	; 2b10  ........s.{...s.
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,000h,000h,01fh,03fh,018h,007h,00fh,00bh	; 2b20  ...........?....
	defb 000h,000h,000h,080h,000h,080h,0c0h,0e0h,0d7h,0e7h,0d7h,0a7h,057h,0a7h,0d7h,0e7h	; 2b30  ............W...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,017h,00bh,017h,00bh,015h,00bh,017h,02bh	; 2b40  ...............+
	defb 0d0h,0d8h,0c8h,0c0h,0c0h,080h,080h,000h,0d7h,0e7h,077h,0efh,06fh,0afh,04fh,0afh	; 2b50  ..........w.o.O.
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,017h,02bh,017h,02bh,01bh,07fh,0edh,000h	; 2b60  .........+.+....
	defb 000h,000h,080h,080h,0c0h,020h,0e0h,000h,0aah,0ffh,0d4h,0fah,0edh,0bah,0f5h,000h	; 2b70  ..... ..........
	defb 0aah,0ffh,03eh,087h,051h,0aah,055h,0aah,0aah,0ffh,0bfh,05dh,0bah,0fdh,07ah,0bfh	; 2b80  ..>.Q.U....]..z.
	defb 0a0h,0f8h,0fch,0feh,0feh,07eh,0eeh,05eh,000h,000h,000h,001h,003h,007h,00eh,006h	; 2b90  .....~.^........
	defb 055h,00ah,005h,002h,001h,002h,001h,000h,05eh,0afh,04dh,0a7h,057h,0a7h,053h,0abh	; 2ba0  U.......^.M.W.S.
	defb 0aeh,05eh,0beh,05eh,0aeh,056h,0bah,0dch,002h,000h,000h,000h,000h,020h,000h,000h	; 2bb0  .^.^.V....... ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,053h,0a9h,055h,0a9h,054h,02ah,054h,02ah	; 2bc0  ........S.U.T*T*
	defb 0fah,0f4h,0e8h,0dah,0b4h,0dah,0f6h,0eah,054h,02ah,015h,02ah,015h,02ah,015h,02ah	; 2bd0  ........T*.*.*.*
	defb 0f6h,0eah,07eh,07eh,056h,06eh,076h,0aah,000h,000h,000h,001h,000h,001h,003h,007h	; 2be0  ..~~Vnv.........
	defb 000h,000h,0f8h,0fch,018h,0e0h,0f0h,0d0h,015h,02ah,015h,00ah,015h,00ah,015h,00ah	; 2bf0  .........*......
	defb 036h,0aah,036h,0bah,03ch,0bah,02ch,0bah,00bh,01bh,013h,003h,003h,001h,001h,000h	; 2c00  6.6.<.,.........
	defb 0e8h,0d0h,0e8h,0d0h,0a8h,0d0h,0e8h,0d4h,005h,00ah,005h,00ah,005h,00ah,005h,002h	; 2c10  ................
	defb 05ch,09eh,05ah,09eh,056h,09ah,054h,09ah,000h,000h,001h,003h,007h,004h,007h,000h	; 2c20  \.Z.V.T.........
	defb 0e8h,0d4h,0e8h,0d4h,0d8h,0feh,0b7h,000h,005h,002h,005h,002h,005h,002h,005h,002h	; 2c30  ................
	defb 054h,09ah,05ch,0aeh,04eh,0aeh,04eh,0aeh,01fh,018h,014h,014h,012h,012h,011h,011h	; 2c40  T.\.N.N.........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0e0h,020h,010h,010h,008h,008h,004h,004h	; 2c50  ......... ......
	defb 010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,004h,014h,012h,012h,011h,011h	; 2c60  ................
	defb 0e8h,028h,014h,014h,00ah,00ah,005h,005h,0efh,028h,014h,014h,00ah,00ah,005h,005h	; 2c70  .(.......(......
	defb 008h,088h,044h,0a4h,042h,0a2h,051h,0a9h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c80  ..D.B.Q.........
	defb 027h,0a7h,067h,0e7h,017h,097h,057h,0d7h,037h,0b7h,077h,0f7h,00fh,08fh,04fh,0cfh	; 2c90  '.g...W.7.w...O.
	defb 02fh,0afh,06fh,0efh,01fh,09fh,05fh,0dfh,03fh,0bfh,07fh,0ffh,000h,000h,000h,000h	; 2ca0  /.o..._.?.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cb0  ................

; ----------------------------------------------------------------------
; DATOS piezas: De cuatro por cuatro letras
;   0x2cc0..0x2ff0  (816 bytes)
DATA_piezas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cc0  ................
	defb 001h,001h,001h,001h,002h,0d1h,0d1h,002h,003h,0d1h,0d1h,003h,004h,0d1h,0d1h,004h	; 2cd0  ................
	defb 005h,0d1h,0d1h,005h,006h,007h,0d1h,006h,008h,0d1h,0d1h,008h,0d1h,0d1h,0d1h,0d1h	; 2ce0  ................
	defb 001h,001h,001h,001h,0d1h,0d1h,002h,0d1h,0d1h,0d1h,003h,0d1h,0d1h,0d1h,004h,0d1h	; 2cf0  ................
	defb 0d1h,0d1h,005h,0d1h,007h,0d1h,006h,007h,0d1h,0d1h,008h,0d1h,0d1h,0d1h,0d1h,0d1h	; 2d00  ................
	defb 001h,001h,001h,001h,0d1h,002h,0d1h,0d1h,0d1h,003h,0d1h,0d1h,0d1h,004h,0d1h,0d1h	; 2d10  ................
	defb 0d1h,005h,0d1h,0d1h,0d1h,006h,007h,0d1h,0d1h,008h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h	; 2d20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,032h,033h,034h,035h,036h,037h,038h,039h	; 2d30  ........23456789
	defb 009h,00ah,00bh,00ch,00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,016h,017h,018h	; 2d40  ................
	defb 015h,019h,01ah,018h,015h,019h,01ah,018h,015h,019h,01ah,018h,015h,019h,01ah,018h	; 2d50  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h,01bh,01ch,01dh,01eh,036h,037h,038h,039h	; 2d60  ............6789
	defb 015h,016h,017h,018h,01bh,01ch,01dh,01eh,032h,033h,034h,035h,036h,037h,038h,039h	; 2d70  ........23456789
	defb 015h,019h,01ah,018h,015h,019h,01ah,018h,015h,019h,01ah,018h,011h,012h,013h,014h	; 2d80  ................
	defb 00dh,00eh,00fh,010h,011h,012h,013h,014h,015h,019h,01ah,018h,015h,019h,01ah,018h	; 2d90  ................
	defb 01fh,020h,021h,022h,023h,024h,025h,026h,021h,022h,01fh,020h,025h,026h,023h,024h	; 2da0  . !"#$%&!". %&#$
	defb 027h,028h,029h,02ah,02bh,02ch,02ch,02dh,02eh,02fh,030h,031h,025h,026h,023h,024h	; 2db0  '()*+,,-./01%&#$
	defb 03ah,03bh,03ch,03dh,03eh,03fh,040h,041h,042h,043h,044h,045h,046h,048h,04ah,04ch	; 2dc0  :;<=>?@ABCDEFHJL
	defb 061h,062h,063h,064h,065h,066h,067h,068h,069h,06ah,06bh,06ch,06dh,06eh,06fh,070h	; 2dd0  abcdefghijklmnop
	defb 000h,000h,07bh,064h,000h,07ch,067h,068h,07dh,06ah,06bh,06ch,06dh,06eh,06fh,070h	; 2de0  ..{d.|gh}jklmnop
	defb 061h,07eh,000h,000h,065h,066h,07fh,000h,069h,06ah,06bh,080h,06dh,06eh,06fh,070h	; 2df0  a~..ef..ijk.mnop
	defb 000h,000h,000h,0cch,000h,000h,000h,0cdh,000h,000h,000h,0cch,000h,000h,000h,0cdh	; 2e00  ................
	defb 000h,000h,000h,0cch,000h,000h,000h,0cdh,000h,000h,000h,0cch,000h,000h,000h,0d0h	; 2e10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cah,0cah,0cah,0cah	; 2e20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cah,0cah,0cah,0cbh	; 2e30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c9h	; 2e40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cah,0cah,0cah,0cfh	; 2e50  ................
	defb 000h,000h,000h,0cch,000h,000h,000h,0cdh,000h,000h,000h,0cch,0cah,0cah,0cah,0cbh	; 2e60  ................
	defb 027h,028h,029h,02ah,02bh,078h,02ch,02dh,02eh,02fh,030h,031h,025h,026h,023h,024h	; 2e70  '()*+x,-./01%&#$
	defb 027h,028h,029h,02ah,02bh,051h,04eh,02dh,02eh,052h,053h,031h,025h,054h,055h,024h	; 2e80  '()*+QN-.RS1%TU$
	defb 027h,028h,029h,02ah,02bh,051h,050h,02dh,02eh,052h,053h,031h,025h,054h,055h,024h	; 2e90  '()*+QP-.RS1%TU$
	defb 03ah,03bh,03ch,071h,03eh,03fh,040h,072h,042h,043h,044h,073h,046h,048h,04ah,04ch	; 2ea0  :;<q>?@rBCDsFHJL
	defb 074h,075h,076h,077h,000h,000h,000h,000h,046h,048h,04ah,04ch,046h,048h,04ah,04ch	; 2eb0  tuvw....FHJLFHJL
	defb 078h,03bh,03ch,03dh,079h,03fh,040h,041h,07ah,043h,044h,045h,046h,048h,04ah,04ch	; 2ec0  x;<=y?@AzCDEFHJL
	defb 074h,075h,076h,077h,000h,000h,000h,000h,000h,048h,04ah,04ch,046h,048h,04ah,04ch	; 2ed0  tuvw.....HJLFHJL
	defb 074h,075h,076h,077h,000h,000h,000h,000h,046h,048h,04ah,000h,046h,048h,04ah,04ch	; 2ee0  tuvw....FHJ.FHJL
	defb 074h,075h,076h,077h,000h,000h,000h,000h,000h,048h,04ah,04ch,046h,048h,04ah,04ch	; 2ef0  tuvw.....HJLFHJL
	defb 056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh,05fh,060h,05eh,05fh,05fh,060h	; 2f00  VWXYZ[\]^__`^__`
	defb 05eh,05fh,05fh,060h,05eh,05fh,05fh,060h,05eh,05fh,05fh,060h,05eh,05fh,05fh,060h	; 2f10  ^__`^__`^__`^__`
	defb 095h,096h,097h,098h,099h,09ah,09bh,09ch,09dh,09eh,09fh,0a0h,0a1h,0a2h,086h,081h	; 2f20  ................
	defb 0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah,08bh,090h,0bbh,0bch	; 2f30  ................
	defb 0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,0aeh,025h,026h,023h,024h	; 2f40  ............%&#$
	defb 0bdh,0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h,025h,026h,023h,024h	; 2f50  ............%&#$
	defb 01fh,020h,021h,022h,095h,096h,097h,098h,099h,09ah,09bh,09ch,09dh,09eh,09fh,0a0h	; 2f60  . !"............
	defb 01fh,020h,021h,022h,0afh,0b0h,0b1h,0b2h,0b3h,0b4h,0b5h,0b6h,0b7h,0b8h,0b9h,0bah	; 2f70  . !"............
	defb 0a1h,0a2h,086h,081h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,0aeh	; 2f80  ................
	defb 08bh,090h,0bbh,0bch,0bdh,0beh,0bfh,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h,0c7h,0c8h	; 2f90  ................
	defb 03ah,03bh,03ch,071h,03eh,03fh,040h,072h,042h,043h,044h,073h,046h,048h,04ah,04ch	; 2fa0  :;<q>?@rBCDsFHJL
	defb 074h,075h,076h,077h,000h,000h,000h,000h,000h,000h,000h,000h,046h,048h,04ah,04ch	; 2fb0  tuvw........FHJL
	defb 078h,03bh,03ch,071h,079h,03fh,040h,072h,07ah,043h,044h,073h,046h,048h,04ah,04ch	; 2fc0  x;<qy?@rzCDsFHJL
	defb 01fh,020h,021h,022h,023h,024h,025h,026h,042h,043h,044h,045h,046h,048h,04ah,04ch	; 2fd0  . !"#$%&BCDEFHJL
	defb 03ah,03bh,03ch,0cch,03eh,03fh,040h,0d0h,042h,043h,044h,045h,046h,048h,04ah,04ch	; 2fe0  :;<.>?@.BCDEFHJL

; ----------------------------------------------------------------------
; DATOS pantallas_distintas: De veintiocho piezas
;   0x2ff0..0x32e4  (756 bytes)
DATA_pantallas_distintas:
	defb 001h,003h,005h,001h,003h,005h,001h,002h,004h,006h,002h,004h,006h,002h,007h,007h	; 2ff0  ................
	defb 007h,007h,007h,007h,007h,000h,000h,000h,000h,000h,000h,000h,005h,005h,005h,005h	; 3000  ................
	defb 005h,005h,005h,006h,006h,006h,006h,006h,006h,006h,007h,007h,007h,007h,007h,007h	; 3010  ................
	defb 007h,000h,000h,000h,000h,000h,000h,000h,008h,008h,000h,008h,008h,000h,000h,009h	; 3020  ................
	defb 009h,000h,009h,009h,000h,000h,00ah,00ah,007h,00ah,00ah,007h,007h,000h,000h,000h	; 3030  ................
	defb 000h,000h,000h,000h,008h,008h,008h,008h,008h,008h,000h,009h,009h,009h,009h,009h	; 3040  ................
	defb 009h,000h,00ah,00ah,00ah,00ah,00ah,00ah,007h,000h,000h,000h,000h,000h,000h,000h	; 3050  ................
	defb 008h,008h,000h,008h,008h,000h,000h,00ch,00ch,000h,00ch,00ch,000h,000h,00bh,00bh	; 3060  ................
	defb 007h,00bh,00bh,007h,007h,000h,000h,000h,000h,000h,000h,000h,008h,000h,00dh,000h	; 3070  ................
	defb 008h,000h,000h,009h,000h,00ch,000h,009h,000h,000h,00ah,007h,00bh,007h,00ah,007h	; 3080  ................
	defb 007h,000h,000h,000h,000h,000h,000h,000h,00dh,000h,008h,008h,000h,00dh,000h,00ch	; 3090  ................
	defb 000h,00ch,00ch,000h,00ch,000h,00bh,007h,00ah,00ah,007h,00bh,007h,000h,000h,000h	; 30a0  ................
	defb 000h,000h,000h,000h,008h,000h,008h,000h,008h,000h,000h,00ch,000h,00ch,000h,00ch	; 30b0  ................
	defb 000h,000h,00bh,007h,00bh,007h,00bh,007h,007h,000h,000h,000h,000h,000h,000h,000h	; 30c0  ................
	defb 018h,019h,019h,017h,000h,000h,000h,014h,00fh,01dh,00fh,017h,000h,000h,015h,00eh	; 30d0  ................
	defb 00eh,00eh,00eh,000h,000h,010h,010h,010h,010h,010h,010h,010h,000h,014h,01ch,017h	; 30e0  ................
	defb 000h,000h,000h,018h,01ah,00eh,01bh,019h,017h,000h,015h,00eh,00eh,01dh,00fh,01bh	; 30f0  ................
	defb 000h,010h,010h,010h,010h,010h,010h,010h,000h,018h,01ah,00fh,01ch,017h,000h,018h	; 3100  ................
	defb 01ah,00fh,00eh,01bh,00eh,000h,015h,00fh,00eh,00fh,00eh,00fh,000h,010h,010h,010h	; 3110  ................
	defb 010h,010h,010h,010h,014h,00eh,01bh,00eh,017h,000h,000h,014h,00eh,01ch,00eh,01ch	; 3120  ................
	defb 017h,000h,015h,00fh,00eh,00fh,00eh,00eh,000h,010h,010h,01eh,01fh,020h,010h,010h	; 3130  ............. ..
	defb 018h,017h,000h,000h,000h,000h,000h,014h,00fh,017h,000h,018h,017h,000h,015h,00eh	; 3140  ................
	defb 00fh,000h,015h,00fh,000h,01eh,021h,022h,020h,010h,010h,010h,000h,000h,000h,000h	; 3150  ......!" .......
	defb 000h,000h,000h,018h,017h,018h,017h,018h,017h,000h,015h,00eh,015h,00eh,015h,00eh	; 3160  ................
	defb 000h,01eh,023h,020h,01eh,023h,020h,010h,000h,012h,011h,011h,013h,000h,000h,014h	; 3170  ..# .# .........
	defb 01ch,026h,027h,01dh,000h,000h,015h,00eh,028h,029h,00eh,000h,000h,010h,010h,010h	; 3180  .&'.....()......
	defb 010h,010h,010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,012h,011h,011h,013h	; 3190  ................
	defb 000h,000h,015h,00eh,00fh,00fh,00eh,000h,000h,010h,010h,010h,010h,010h,010h,010h	; 31a0  ................
	defb 014h,00fh,019h,017h,000h,000h,000h,014h,00eh,024h,00eh,017h,000h,000h,015h,00eh	; 31b0  .........$......
	defb 025h,00eh,00fh,000h,000h,010h,010h,010h,010h,010h,010h,010h,018h,017h,018h,017h	; 31c0  %...............
	defb 018h,017h,000h,014h,00eh,01ah,00eh,01ah,00eh,000h,015h,00eh,00eh,00eh,00eh,00eh	; 31d0  ................
	defb 000h,01eh,021h,020h,01eh,021h,020h,010h,000h,012h,011h,013h,018h,017h,000h,014h	; 31e0  ..! .! .........
	defb 00eh,014h,00fh,014h,024h,000h,015h,00fh,015h,00eh,015h,025h,000h,01eh,021h,021h	; 31f0  ....$......%..!!
	defb 020h,010h,010h,010h,014h,01dh,00eh,01bh,01dh,017h,000h,014h,024h,02ah,02bh,024h	; 3200   ...........$*+$
	defb 00fh,000h,015h,025h,02ch,02dh,025h,00eh,000h,010h,010h,010h,010h,010h,010h,010h	; 3210  ...%,-%.........
	defb 018h,017h,000h,000h,000h,018h,016h,014h,01ch,017h,000h,000h,014h,01ch,015h,00eh	; 3220  ................
	defb 01bh,000h,000h,014h,00eh,010h,010h,010h,010h,010h,032h,031h,017h,018h,016h,019h	; 3230  ..........21....
	defb 017h,000h,000h,00eh,014h,00eh,01ch,00eh,017h,000h,00fh,015h,00eh,01bh,00eh,00eh	; 3240  ................
	defb 000h,031h,010h,010h,010h,010h,010h,010h,000h,012h,013h,000h,000h,000h,012h,014h	; 3250  .1..............
	defb 00eh,01ch,000h,000h,014h,00fh,015h,00eh,00eh,000h,000h,014h,00fh,010h,010h,010h	; 3260  ................
	defb 010h,010h,032h,031h,017h,000h,018h,019h,019h,017h,000h,01ch,000h,014h,00eh,00eh	; 3270  ..21............
	defb 00eh,000h,00eh,000h,015h,024h,00eh,024h,000h,031h,010h,010h,010h,010h,010h,010h	; 3280  .....$.$.1......
	defb 018h,019h,019h,019h,01ah,01ch,000h,014h,01ch,00eh,00eh,00eh,00fh,000h,000h,015h	; 3290  ................
	defb 00fh,015h,01bh,00fh,000h,010h,01eh,01fh,020h,010h,010h,010h,014h,024h,019h,01ah	; 32a0  ........ ....$..
	defb 024h,000h,000h,014h,025h,02ah,02bh,025h,000h,000h,015h,025h,02ch,02dh,025h,000h	; 32b0  $...%*+%...%,-%.
	defb 000h,010h,010h,010h,010h,010h,010h,010h,018h,01ah,01ch,017h,000h,000h,000h,014h	; 32c0  ................
	defb 00fh,00eh,00fh,018h,017h,000h,015h,00eh,00fh,00eh,015h,024h,000h,01eh,022h,030h	; 32d0  ...........$.."0
	defb 021h,030h,02fh,020h	; 32e0

; ----------------------------------------------------------------------
; DATOS lista_de_figuras: Filas, ancho y donde esta cada una
;   0x32e4..0x34e4  (512 bytes)
DATA_lista_de_figuras:
	defb 006h,006h,000h,000h,006h,006h,034h,001h,006h,006h,068h,002h,006h,006h,0bch,003h	; 32e4  ......4...h.....
	defb 006h,006h,0f8h,004h,006h,006h,03ch,006h,006h,006h,098h,007h,006h,006h,0ach,008h	; 32f4  ......<.........
	defb 006h,006h,0b8h,009h,006h,006h,0b4h,00ah,006h,006h,040h,00ch,006h,006h,06ch,00dh	; 3304  ..........@...l.
	defb 006h,006h,0b0h,00eh,006h,006h,02ch,010h,006h,006h,068h,011h,006h,006h,08ch,012h	; 3314  ......,...h.....
	defb 006h,006h,0f0h,013h,002h,002h,034h,015h,002h,002h,078h,015h,003h,003h,0bch,015h	; 3324  ......4...x.....
	defb 003h,002h,025h,016h,006h,006h,08bh,016h,006h,007h,007h,018h,006h,007h,0c9h,019h	; 3334  ..%.............
	defb 006h,004h,09bh,01bh,006h,004h,0dbh,01ch,006h,002h,023h,01eh,006h,003h,03fh,01eh	; 3344  ..........#...?.
	defb 006h,005h,071h,01eh,006h,006h,0a7h,01eh,006h,006h,023h,01fh,006h,006h,0c7h,01fh	; 3354  ..q.......#.....
	defb 006h,005h,093h,020h,006h,005h,0c1h,021h,006h,005h,0d7h,022h,006h,005h,0f5h,023h	; 3364  ... ...!..."...#
	defb 006h,005h,043h,025h,006h,005h,079h,026h,006h,008h,03fh,027h,006h,006h,067h,028h	; 3374  ..C%..y&..?'..g(
	defb 007h,005h,0c3h,029h,007h,005h,0deh,02ah,007h,005h,039h,02ch,007h,005h,0ach,02dh	; 3384  ...)...*..9,...-
	defb 00bh,006h,02fh,02fh,00bh,006h,059h,030h,00bh,006h,0e3h,031h,00bh,006h,0a5h,033h	; 3394  ..//..Y0...1...3
	defb 00bh,006h,047h,035h,009h,003h,0e1h,036h,009h,003h,0ach,037h,000h,000h,000h,000h	; 33a4  ..G5...6...7....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3404  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3414  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3424  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3434  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3444  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3454  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3464  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3474  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3484  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3494  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 34d4  ................

; ----------------------------------------------------------------------
; DATOS figuras: Mascara y puntos, dos bytes por casilla
;   0x34e4..0x6e7f  (14747 bytes)
DATA_figuras:
	defb 080h,080h,080h,080h,080h,080h,046h,046h,047h,006h,006h,044h,046h,0c7h,0c7h,086h	; 34e4  ......FFG..DF...
	defb 086h,0c4h,046h,0c7h,047h,006h,006h,044h,047h,047h,080h,080h,080h,080h,080h,080h	; 34f4  ..F.G..DGG......
	defb 080h,080h,080h,080h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f0h,001h	; 3504  ................
	defb 0f0h,003h,0f0h,001h,0e0h,003h,0e0h,007h,0e0h,003h,0e0h,003h,0e0h,007h,0e0h,006h	; 3514  ................
	defb 0e0h,002h,0e0h,000h,0f0h,001h,0e0h,001h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h	; 3524  ................
	defb 0e0h,001h,0e0h,002h,0e0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 3534  ................
	defb 0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,001h	; 3544  ................
	defb 0e0h,001h,0c0h,001h,0c0h,00fh,0c0h,007h,0c0h,007h,0e0h,001h,0e0h,007h,0e0h,007h	; 3554  ................
	defb 0e0h,002h,0f0h,002h,080h,000h,000h,00dh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh	; 3564  .........?......
	defb 000h,0ffh,000h,0feh,0feh,0ddh,009h,031h,07bh,07fh,0efh,0ech,0ddh,0dbh,08fh,0f0h	; 3574  .......1{.......
	defb 07eh,08eh,070h,0f4h,0e4h,0eah,0deh,05bh,0bfh,0fbh,0ffh,07bh,07bh,07bh,077h,0f3h	; 3584  ~.p....[...{{{w.
	defb 0f3h,0e3h,0e1h,0e1h,002h,0e7h,0e7h,081h,0c3h,0c3h,0e1h,071h,00fh,000h,007h,0c0h	; 3594  ...........q....
	defb 003h,0e0h,007h,0c0h,007h,080h,006h,040h,000h,060h,000h,0e0h,0e3h,087h,003h,006h	; 35a4  .......@.`......
	defb 03ch,09ah,066h,0e4h,000h,0cch,000h,098h,001h,078h,001h,030h,003h,000h,007h,000h	; 35b4  <.f......x.0....
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,000h	; 35c4  ....?.?.?.?.....
	defb 01fh,000h,01fh,080h,01fh,080h,00fh,080h,00fh,080h,00fh,080h,00fh,0c0h,00fh,0c0h	; 35d4  ................
	defb 007h,0c0h,007h,0c0h,007h,000h,003h,070h,003h,0f0h,003h,0c0h,007h,0e0h,003h,0e0h	; 35e4  .......p........
	defb 001h,070h,001h,038h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,000h,087h,000h,003h,010h	; 35f4  .p.8............
	defb 003h,030h,007h,060h,007h,0c0h,00fh,080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h	; 3604  .0.`......?.....
	defb 07fh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,046h,046h,047h,006h,006h,044h	; 3614  ..........FFG..D
	defb 046h,0c7h,0c7h,086h,006h,0c4h,046h,047h,047h,000h,000h,000h,000h,080h,080h,080h	; 3624  F.....FGG.......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0feh,000h,0f8h,000h,0e0h,000h	; 3634  ................
	defb 0c0h,001h,0c0h,007h,0e0h,003h,0c0h,001h,080h,007h,080h,01fh,080h,00fh,0c0h,006h	; 3644  ................
	defb 0e0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h	; 3654  ................
	defb 0f8h,000h,0f0h,001h,0e0h,001h,0e0h,003h,0e0h,003h,0f0h,001h,0f0h,001h,0f8h,000h	; 3664  ................
	defb 0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h	; 3674  ................
	defb 0e0h,003h,0e0h,003h,0e0h,003h,0e0h,000h,0e0h,003h,0c0h,007h,0c0h,00dh,0c0h,001h	; 3684  ................
	defb 0e0h,000h,0f8h,000h,0feh,000h,0ffh,000h,080h,000h,000h,00dh,000h,03fh,000h,0ffh	; 3694  .............?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,0feh,0ddh,089h,031h,07bh,07dh,0efh,0eeh	; 36a4  ...........1{}..
	defb 0eeh,064h,06dh,071h,0beh,0cfh,0f1h,0eeh,0deh,0dch,0ech,0f4h,07ah,03eh,05fh,02fh	; 36b4  .dmq........z>_/
	defb 000h,01eh,000h,03ch,000h,07ch,000h,078h,000h,098h,001h,0e0h,001h,0f0h,000h,0f0h	; 36c4  ...<.|.x........
	defb 0c4h,08ch,0c0h,0c8h,0e4h,00ch,02eh,027h,00fh,000h,006h,0c0h,004h,0e0h,000h,0c0h	; 36d4  .......'........
	defb 000h,081h,000h,041h,000h,063h,000h,0eeh,000h,0eeh,000h,09ch,000h,00ch,000h,018h	; 36e4  ...A.c..........
	defb 000h,078h,000h,0b4h,001h,054h,001h,06ch,001h,0e8h,001h,0d8h,001h,0d0h,003h,080h	; 36f4  .x...T.l........
	defb 003h,080h,003h,0c0h,007h,0c0h,00fh,000h,01fh,000h,03fh,000h,03fh,000h,03fh,000h	; 3704  ..........?.?.?.
	defb 03fh,000h,03fh,000h,01fh,000h,01fh,000h,01fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 3714  ?.?.......?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3724  ................
	defb 0ffh,000h,07fh,000h,03fh,000h,03fh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h	; 3734  ....?.?.....?...
	defb 01fh,080h,01fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h,080h,080h,046h,046h	; 3744  ....?.........FF
	defb 047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,000h,046h,0c7h,047h,006h,006h,044h	; 3754  G..DF.....F.G..D
	defb 047h,047h,080h,080h,080h,000h,080h,080h,080h,080h,080h,080h,0fbh,000h,0f0h,000h	; 3764  GG..............
	defb 0e0h,004h,080h,007h,080h,013h,0c0h,00fh,080h,007h,000h,003h,000h,03fh,000h,01fh	; 3774  .............?..
	defb 080h,00fh,0c0h,003h,0e0h,000h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,001h	; 3784  ................
	defb 0f0h,001h,0f0h,003h,0f0h,001h,0f0h,000h,0f0h,000h,0e0h,001h,0e0h,002h,0e0h,001h	; 3794  ................
	defb 0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 37a4  ................
	defb 0f8h,000h,0f0h,001h,0e0h,003h,080h,007h,000h,007h,000h,033h,000h,03ch,000h,03fh	; 37b4  ...........3.<.?
	defb 000h,01bh,000h,00ch,000h,03ch,000h,02eh,000h,02eh,080h,007h,0f8h,000h,060h,000h	; 37c4  .....<........`.
	defb 000h,00dh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0feh,0feh,0ddh,009h	; 37d4  ...?............
	defb 031h,07bh,07fh,0efh,0ech,0ddh,0dbh,08fh,0f0h,07eh,08eh,070h,0f4h,0e4h,0eeh,0deh	; 37e4  1{.......~.p....
	defb 05fh,0bfh,0dfh,0efh,000h,077h,000h,0f3h,000h,0f1h,000h,0e0h,000h,0c0h,004h,0c0h	; 37f4  _....w..........
	defb 00ch,080h,00ch,080h,01eh,000h,01eh,080h,01eh,000h,03eh,000h,07fh,000h,07fh,000h	; 3804  ..........>.....
	defb 03fh,000h,01fh,000h,03fh,000h,01fh,000h,00fh,0c0h,007h,0e0h,007h,0c0h,007h,080h	; 3814  ?...?...........
	defb 006h,040h,000h,060h,0e0h,0e3h,087h,003h,006h,03ch,09ah,066h,000h,0e4h,000h,0cch	; 3824  .@.`.....<.f....
	defb 000h,098h,000h,078h,001h,030h,003h,000h,007h,000h,07fh,000h,07fh,000h,07fh,000h	; 3834  ...x.0..........
	defb 03fh,000h,03fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,0c0h,007h,0c0h,007h,0c0h	; 3844  ?.?.............
	defb 003h,0e0h,003h,0e0h,001h,0f0h,001h,0f0h,001h,0f8h,000h,064h,000h,03eh,000h,07ch	; 3854  ...........d.>.|
	defb 000h,078h,000h,01ch,000h,03ch,000h,03eh,000h,017h,080h,010h,0ffh,000h,0ffh,000h	; 3864  .x...<.>........
	defb 0ffh,000h,0ffh,000h,0cfh,000h,087h,000h,003h,010h,003h,030h,003h,060h,007h,0c0h	; 3874  ...........0.`..
	defb 00fh,080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 3884  ....?...........
	defb 0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h	; 3894  ........?.......
	defb 080h,080h,046h,046h,047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,044h,046h,047h	; 38a4  ..FFG..DF....DFG
	defb 047h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 38b4  G...............
	defb 0ffh,000h,0feh,000h,0f8h,000h,0e0h,000h,0c0h,001h,0c0h,007h,0e0h,003h,0c0h,001h	; 38c4  ................
	defb 080h,007h,080h,01fh,080h,00fh,0c0h,006h,0e0h,000h,0f0h,000h,0f8h,000h,0fch,000h	; 38d4  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h,0e0h,001h,0e0h,003h	; 38e4  ................
	defb 0e0h,003h,0f0h,001h,0f0h,001h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h,0feh,000h	; 38f4  ................
	defb 0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,0f0h,003h,0f0h,003h	; 3904  ................
	defb 0f0h,001h,0e0h,003h,0c0h,007h,0c0h,00dh,0c0h,001h,0e0h,000h,0f8h,000h,0feh,000h	; 3914  ................
	defb 080h,000h,000h,00dh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh	; 3924  .....?..........
	defb 0feh,0ddh,089h,031h,07bh,07dh,0efh,0eeh,0eeh,064h,06dh,071h,0beh,0cfh,0f1h,0eeh	; 3934  ...1{}...dmq....
	defb 0deh,0dch,0ech,0f4h,0f8h,07ch,07ch,03dh,000h,03dh,000h,01ch,000h,01ch,000h,03ch	; 3944  .....||=.=.....<
	defb 000h,078h,000h,078h,000h,078h,001h,078h,001h,098h,000h,060h,000h,07eh,000h,09eh	; 3954  .x.x.x.x...`.~..
	defb 001h,0b8h,001h,0bch,000h,02ch,000h,02eh,00fh,000h,006h,0c0h,004h,0e0h,000h,0c0h	; 3964  .....,..........
	defb 000h,081h,000h,041h,000h,063h,000h,0eeh,000h,0eeh,000h,09ch,000h,00ch,000h,018h	; 3974  ...A.c..........
	defb 000h,078h,001h,0b4h,001h,054h,001h,06ch,001h,0e8h,001h,0d8h,001h,0d0h,003h,080h	; 3984  .x...T.l........
	defb 003h,080h,007h,0c0h,007h,0c0h,00fh,000h,01fh,000h,03fh,000h,07fh,000h,07fh,000h	; 3994  ..........?.....
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h	; 39a4  ....?.?.?.?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39b4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,03fh,000h,01fh,000h,01fh,080h	; 39c4  ..........?.....
	defb 01fh,080h,01fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h,080h,080h,046h,046h	; 39d4  ....?.........FF
	defb 047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,000h,046h,0c7h,047h,006h,006h,044h	; 39e4  G..DF.....F.G..D
	defb 000h,080h,080h,080h,080h,000h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h	; 39f4  ................
	defb 0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,0f0h,001h,0e0h,003h	; 3a04  ................
	defb 0e0h,007h,0e0h,003h,0e0h,003h,0e0h,007h,0e0h,006h,0e0h,002h,0f0h,000h,0f8h,000h	; 3a14  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0f8h,000h,0f8h,001h,0f0h,001h,0f0h,003h,0f0h,003h	; 3a24  ................
	defb 0f0h,001h,0f8h,001h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 3a34  ................
	defb 0f0h,000h,0f0h,001h,0e0h,003h,0c0h,007h,080h,007h,080h,033h,000h,03ch,000h,03fh	; 3a44  ...........3.<.?
	defb 000h,01bh,000h,00ch,000h,03ch,000h,02eh,080h,02eh,0c0h,007h,0e0h,000h,080h,000h	; 3a54  .....<..........
	defb 000h,00dh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,0feh,0feh,0ddh,089h	; 3a64  ...?............
	defb 031h,07fh,077h,076h,037h,03bh,018h,01fh,02fh,0f1h,0f4h,0f0h,0f8h,0fah,0feh,0fah	; 3a74  1.wv7;../.......
	defb 0feh,0fbh,0ffh,0fbh,000h,07bh,000h,0f3h,000h,0f1h,000h,0e0h,000h,0c0h,000h,0c0h	; 3a84  .....{..........
	defb 00ch,080h,00ch,080h,01eh,000h,01eh,080h,01eh,000h,03fh,000h,07fh,000h,07fh,000h	; 3a94  ..........?.....
	defb 07fh,000h,03fh,000h,01ch,000h,008h,000h,000h,0c1h,000h,0e1h,000h,0c3h,000h,083h	; 3aa4  ..?.............
	defb 000h,046h,000h,06eh,0eeh,0e2h,084h,004h,00ch,01ch,098h,0c8h,001h,058h,001h,058h	; 3ab4  .F.n.........X.X
	defb 001h,018h,001h,030h,001h,0f8h,001h,0f8h,001h,020h,001h,030h,001h,060h,003h,060h	; 3ac4  ...0..... .0.`.`
	defb 003h,060h,003h,0e0h,003h,0e0h,003h,000h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0e0h	; 3ad4  .`..............
	defb 003h,0e0h,003h,0e0h,001h,0f0h,001h,0f8h,000h,078h,000h,064h,000h,03eh,000h,07ch	; 3ae4  .........x.d.>.|
	defb 000h,078h,000h,01ch,000h,03ch,000h,03eh,000h,017h,080h,010h,07fh,000h,03fh,000h	; 3af4  .x...<.>......?.
	defb 03fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 3b04  ?.?.?.?.........
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h	; 3b14  ......?.?.......
	defb 080h,080h,046h,046h,047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,044h,046h,047h	; 3b24  ..FFG..DF....DFG
	defb 047h,006h,006h,044h,080h,080h,000h,080h,000h,000h,080h,080h,080h,080h,080h,080h	; 3b34  G..D............
	defb 0ffh,000h,0fch,000h,0f0h,000h,0e0h,000h,0c0h,003h,0c0h,007h,0e0h,003h,0e0h,001h	; 3b44  ................
	defb 0c0h,003h,080h,007h,080h,00fh,080h,003h,0c0h,000h,0f0h,000h,0f0h,000h,0f8h,000h	; 3b54  ................
	defb 0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,001h	; 3b64  ................
	defb 0f0h,000h,0f0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 3b74  ................
	defb 0f8h,000h,0f0h,000h,0f0h,000h,0e0h,001h,0c0h,003h,0c0h,003h,080h,003h,080h,00ch	; 3b84  ................
	defb 080h,00fh,080h,00fh,0c0h,006h,080h,003h,080h,00fh,080h,00bh,080h,00bh,0c0h,001h	; 3b94  ................
	defb 0c0h,000h,000h,000h,000h,00fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3ba4  ................
	defb 0ffh,0ffh,0ddh,008h,032h,077h,06fh,09fh,0bch,07bh,071h,03ah,05ch,08eh,077h,0fbh	; 3bb4  ....2wo..{q:\.w.
	defb 0f8h,064h,09eh,0beh,0dfh,0dfh,0efh,0f7h,000h,077h,000h,0f3h,000h,0e1h,000h,0e0h	; 3bc4  .d.......w......
	defb 000h,0c0h,000h,0c0h,000h,0c0h,008h,080h,00ch,000h,00ch,0e0h,00ch,0c0h,00eh,000h	; 3bd4  ................
	defb 01eh,000h,01eh,080h,00fh,080h,007h,0c0h,07fh,000h,03fh,000h,01fh,000h,00fh,080h	; 3be4  ..........?.....
	defb 007h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0a0h,007h,080h,00fh,080h	; 3bf4  ................
	defb 01fh,000h,01fh,000h,01fh,000h,01fh,080h,000h,080h,000h,080h,000h,063h,000h,05eh	; 3c04  .............c.^
	defb 000h,0f0h,000h,0c0h,003h,000h,007h,000h,01fh,000h,03fh,000h,03fh,000h,01fh,000h	; 3c14  ..........?.?...
	defb 01fh,000h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h,007h,0c0h,003h,0e0h,003h,0e0h	; 3c24  ................
	defb 001h,0f0h,001h,0f0h,000h,0f8h,000h,064h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 3c34  .......d.>.|.x..
	defb 000h,03ch,000h,03eh,000h,017h,080h,010h,07fh,000h,03fh,000h,01fh,080h,01fh,000h	; 3c44  .<.>......?.....
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c54  ?...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h	; 3c64  ........?.......
	defb 07fh,000h,03fh,000h,01fh,000h,03fh,000h,080h,080h,080h,080h,080h,080h,000h,000h	; 3c74  ..?...?.........
	defb 047h,000h,080h,000h,046h,0c6h,0c7h,086h,006h,044h,046h,047h,047h,006h,086h,044h	; 3c84  G...F....DFGG..D
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h	; 3c94  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0feh,000h	; 3ca4  ................
	defb 0feh,000h,0feh,000h,0feh,000h,082h,000h,000h,000h,000h,038h,000h,006h,080h,003h	; 3cb4  ...........8....
	defb 0e0h,003h,0f0h,001h,0f0h,000h,0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h	; 3cc4  ................
	defb 0fch,000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 3cd4  ................
	defb 0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,000h,0c0h,003h	; 3ce4  ................
	defb 080h,00fh,000h,01fh,000h,01fh,000h,03fh,000h,05fh,000h,03fh,01fh,03fh,07fh,02bh	; 3cf4  .......?._.?.?.+
	defb 015h,03eh,03fh,077h,073h,06fh,0efh,0dfh,09dh,01fh,03bh,077h,077h,077h,077h,03bh	; 3d04  .>?wso....;wwww;
	defb 03ch,01eh,01eh,00fh,080h,00fh,080h,007h,080h,007h,080h,00fh,080h,00fh,000h,01eh	; 3d14  <...............
	defb 000h,01eh,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch,000h,01ch,000h,016h	; 3d24  .....>.|.x......
	defb 000h,01ah,081h,004h,00fh,000h,007h,000h,003h,0c0h,001h,0f0h,001h,0e8h,000h,0f0h	; 3d34  ................
	defb 000h,0f8h,000h,0fch,000h,0f4h,000h,0f8h,000h,0f8h,000h,0e8h,000h,0d4h,000h,0bch	; 3d44  ................
	defb 000h,078h,001h,0e8h,001h,090h,000h,0e0h,000h,0deh,000h,0deh,000h,0bch,000h,08ch	; 3d54  .x..............
	defb 000h,0c0h,001h,0c0h,003h,0e0h,003h,0e0h,003h,0f0h,001h,0f0h,001h,070h,001h,0f8h	; 3d64  .............p..
	defb 001h,0f8h,000h,078h,078h,038h,038h,03ch,03ch,07ch,07ch,004h,000h,03eh,000h,07ch	; 3d74  ...xx88<<||..>.|
	defb 000h,078h,001h,01ch,081h,01ch,080h,016h,080h,01ah,0c0h,004h,080h,080h,080h,080h	; 3d84  .x..............
	defb 080h,080h,080h,046h,046h,047h,006h,044h,080h,046h,0c7h,0c7h,086h,0c4h,080h,046h	; 3d94  ...FFG.D.F.....F
	defb 0c7h,047h,006h,044h,080h,047h,047h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3da4  .G.D.GG.........
	defb 0ffh,000h,0fch,000h,0f8h,000h,0f0h,000h,0e0h,001h,0e0h,007h,0e0h,003h,0c0h,001h	; 3db4  ................
	defb 080h,007h,080h,01fh,080h,00fh,0c0h,006h,0e0h,000h,0f0h,000h,0f8h,000h,0f0h,000h	; 3dc4  ................
	defb 0f0h,001h,0e0h,001h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h,0e0h,001h,0e0h,002h	; 3dd4  ................
	defb 0e0h,003h,0e0h,003h,0f0h,001h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h,0feh,000h	; 3de4  ................
	defb 0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h,0e0h,003h,0e0h,003h,0e0h,002h,0f0h,000h	; 3df4  ................
	defb 080h,000h,000h,00dh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh	; 3e04  .....?..........
	defb 0feh,0ddh,089h,031h,07bh,07fh,0efh,0ech,0ddh,0dbh,08fh,0f0h,07eh,08eh,070h,0f4h	; 3e14  ...1{.......~.p.
	defb 06fh,0ach,0cfh,07fh,00fh,003h,00fh,01fh,03eh,0d8h,0d1h,061h,0fbh,087h,0c5h,0f4h	; 3e24  o.......>..a....
	defb 00fh,000h,007h,0c0h,007h,0e0h,007h,0c0h,007h,080h,007h,040h,000h,060h,000h,0e0h	; 3e34  ...........@.`..
	defb 0e3h,087h,003h,006h,03ch,09ah,066h,0e4h,000h,0cch,000h,098h,000h,078h,001h,030h	; 3e44  ....<.f......x.0
	defb 001h,000h,003h,000h,07fh,000h,03fh,000h,01fh,000h,007h,080h,003h,060h,001h,0b0h	; 3e54  ......?......`..
	defb 001h,0d8h,001h,0d8h,001h,0b8h,001h,070h,003h,020h,007h,0c0h,007h,0c0h,00fh,000h	; 3e64  .......p. ......
	defb 00fh,080h,00fh,080h,007h,0c0h,003h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h	; 3e74  ................
	defb 083h,000h,003h,010h,003h,030h,003h,060h,007h,0c0h,007h,080h,00fh,000h,01fh,000h	; 3e84  .....0.`........
	defb 03fh,000h,07fh,000h,07fh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,080h,080h	; 3e94  ?...............
	defb 000h,046h,0c7h,044h,080h,000h,046h,0c7h,0c7h,044h,080h,000h,046h,047h,047h,006h	; 3ea4  .F.D..F..D..FGG.
	defb 080h,080h,080h,047h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h	; 3eb4  ...G............
	defb 0feh,000h,0fch,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,000h,0f0h,001h,0f0h,003h	; 3ec4  ................
	defb 0e0h,001h,0e0h,002h,0c0h,001h,080h,007h,080h,01fh,080h,01eh,00ch,00eh,037h,07bh	; 3ed4  ..............7{
	defb 065h,05eh,02fh,00ch,080h,002h,0c0h,00eh,080h,006h,080h,00bh,000h,01fh,000h,01ch	; 3ee4  e^/.............
	defb 000h,016h,080h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ef4  ................
	defb 0ffh,000h,0e0h,000h,080h,000h,000h,006h,000h,01fh,000h,03fh,000h,07fh,000h,0ffh	; 3f04  ...........?....
	defb 000h,07fh,000h,0ffh,0ffh,0eeh,085h,071h,0fbh,0ffh,09fh,03bh,0bch,0d3h,04fh,0beh	; 3f14  .......q...;..O.
	defb 0b9h,063h,01ch,0feh,000h,01eh,000h,0fch,000h,0f3h,000h,003h,000h,0c7h,000h,007h	; 3f24  .c..............
	defb 020h,002h,070h,082h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f34   .p.............
	defb 0ffh,000h,00fh,000h,007h,000h,003h,0e0h,003h,0f0h,003h,0e0h,003h,0c0h,003h,0a0h	; 3f44  ................
	defb 003h,0b0h,003h,070h,003h,070h,003h,0c0h,004h,080h,000h,000h,000h,001h,000h,080h	; 3f54  ...p.p..........
	defb 000h,083h,000h,07eh,000h,03ah,000h,0c6h,000h,08ch,000h,040h,001h,0e0h,007h,0e0h	; 3f64  ...~.:.....@....
	defb 007h,0c0h,007h,0c0h,007h,000h,007h,0e0h,007h,0e0h,007h,080h,00fh,0c0h,007h,0c0h	; 3f74  ................
	defb 003h,0e0h,003h,070h,0f9h,000h,000h,000h,000h,002h,000h,04eh,000h,0f8h,001h,0e0h	; 3f84  ...p.......N....
	defb 007h,080h,01fh,000h,080h,080h,080h,080h,080h,080h,046h,046h,047h,006h,006h,044h	; 3f94  ..........FFG..D
	defb 046h,0c7h,0c7h,086h,006h,000h,046h,047h,047h,006h,006h,044h,080h,080h,047h,000h	; 3fa4  F.....FGG..D..G.
	defb 000h,000h,080h,080h,047h,047h,080h,080h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h	; 3fb4  ....GG..........
	defb 0f8h,000h,0f0h,000h,0f0h,001h,0f0h,003h,0f0h,001h,0e0h,003h,0e0h,007h,0e0h,003h	; 3fc4  ................
	defb 0e0h,003h,0e0h,007h,0e0h,006h,0e0h,001h,0e0h,003h,0c0h,007h,080h,007h,000h,003h	; 3fd4  ................
	defb 000h,001h,000h,07eh,000h,03fh,000h,01fh,000h,00ch,080h,001h,0c0h,001h,0f0h,000h	; 3fe4  ...~.?..........
	defb 0f0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0e0h,001h	; 3ff4  ................
	defb 0c0h,003h,080h,007h,000h,007h,000h,033h,000h,03ch,000h,03fh,080h,01bh,000h,00ch	; 4004  .......3.<.?....
	defb 000h,03ch,000h,02eh,000h,02eh,080h,007h,0c0h,000h,000h,000h,000h,00dh,000h,03fh	; 4014  .<.............?
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,0feh,0feh,0ddh,089h,031h,07bh,0ffh,0efh	; 4024  ............1{..
	defb 0d7h,097h,01bh,0bfh,0c2h,0edh,075h,0b1h,008h,0fah,0feh,0fbh,0ffh,0fbh,07fh,07bh	; 4034  ......u........{
	defb 000h,07bh,000h,0f3h,000h,0f1h,000h,0e0h,000h,0c0h,004h,0c0h,00ch,080h,00ch,080h	; 4044  .{..............
	defb 00ch,000h,01eh,080h,01eh,000h,03eh,000h,03fh,000h,07fh,000h,03fh,000h,03fh,000h	; 4054  ......>.?...?.?.
	defb 01fh,000h,00fh,000h,007h,0c0h,007h,0e0h,007h,0c0h,007h,080h,003h,040h,003h,060h	; 4064  .............@.`
	defb 003h,0e0h,003h,0e0h,003h,080h,007h,000h,00fh,000h,007h,080h,007h,0c0h,007h,060h	; 4074  ...............`
	defb 003h,0a0h,003h,0a0h,001h,040h,000h,020h,000h,030h,000h,0feh,000h,0fbh,000h,080h	; 4084  .....@. .0......
	defb 000h,000h,000h,000h,01fh,000h,01fh,000h,00fh,000h,00fh,080h,00fh,080h,007h,0c0h	; 4094  ................
	defb 007h,0c0h,007h,0c0h,003h,0e0h,003h,0e0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,064h	; 40a4  ...............d
	defb 000h,03eh,000h,07ch,000h,078h,000h,01ch,000h,03ch,000h,03eh,000h,017h,080h,010h	; 40b4  .>.|.x...<.>....
	defb 0ffh,000h,0ffh,000h,0fch,000h,000h,000h,000h,000h,000h,071h,000h,0feh,000h,001h	; 40c4  ...........q....
	defb 000h,000h,000h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40d4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 40e4  ................
	defb 07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h	; 40f4  ..........?.?...
	defb 0ffh,000h,00fh,000h,003h,000h,001h,060h,000h,098h,000h,004h,000h,002h,000h,004h	; 4104  .......`........
	defb 000h,098h,001h,060h,003h,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4114  ...`............
	defb 080h,080h,080h,080h,080h,080h,000h,000h,047h,080h,080h,080h,046h,0c6h,0c7h,006h	; 4124  ........G...F...
	defb 006h,044h,046h,0c7h,047h,006h,006h,044h,000h,047h,000h,080h,080h,080h,080h,080h	; 4134  .DF.G..D.G......
	defb 080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 4144  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h	; 4154  ................
	defb 0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,0e0h,003h,0c0h,001h,080h,00eh,000h,038h	; 4164  ...............8
	defb 000h,060h,083h,000h,0e0h,000h,0c0h,003h,080h,00fh,000h,01fh,000h,03fh,000h,07fh	; 4174  .`...........?..
	defb 000h,01fh,000h,03fh,07fh,0ffh,0ffh,0afh,017h,03ah,07dh,0dfh,0ceh,09fh,05fh,0dfh	; 4184  ...?.....:}..._.
	defb 01bh,03fh,077h,06fh,000h,06fh,000h,06fh,000h,06fh,000h,037h,000h,038h,000h,01dh	; 4194  .?wo.o.o.o.7.8..
	defb 080h,01dh,080h,00eh,0c0h,00eh,0c0h,007h,0c0h,00fh,080h,00fh,080h,01eh,080h,01eh	; 41a4  ................
	defb 080h,01ch,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch,000h,01ch,080h,016h	; 41b4  .....>.|.x......
	defb 080h,01ah,080h,004h,01fh,000h,007h,000h,003h,0c0h,003h,0f0h,003h,0e0h,003h,0f0h	; 41c4  ................
	defb 001h,0f0h,001h,0f8h,0f0h,0f0h,0e1h,0b7h,056h,0fbh,0ffh,0cfh,000h,063h,000h,0e0h	; 41d4  ........V....c..
	defb 000h,080h,00fh,080h,01fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,0c0h,007h,0c0h	; 41e4  ................
	defb 007h,0e0h,003h,0e0h,003h,0f0h,003h,0f0h,001h,0f0h,001h,0f8h,001h,0f8h,001h,078h	; 41f4  ...............x
	defb 001h,038h,000h,038h,000h,03ch,000h,07ch,000h,07ch,000h,004h,000h,03eh,000h,07ch	; 4204  .8.8.<.|.|...>.|
	defb 000h,078h,000h,01ch,000h,01ch,000h,016h,000h,01ah,0c1h,004h,0ffh,000h,0ffh,000h	; 4214  .x..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0c1h,000h,000h,008h,000h,01ch,000h,07eh	; 4224  ...............~
	defb 000h,0feh,000h,0f8h,001h,0c0h,003h,000h,01fh,000h,01fh,080h,01fh,000h,03fh,000h	; 4234  ..............?.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h	; 4244  ................
	defb 080h,080h,046h,046h,000h,080h,080h,080h,046h,0c6h,047h,006h,006h,044h,046h,047h	; 4254  ..FF....F.G..DFG
	defb 047h,006h,086h,044h,080h,047h,047h,080h,000h,000h,080h,080h,080h,080h,080h,080h	; 4264  G..D.GG.........
	defb 087h,000h,000h,060h,000h,03ah,000h,00fh,080h,003h,0c0h,000h,0f0h,000h,0f0h,001h	; 4274  ...`.:..........
	defb 0e0h,003h,0e0h,002h,0c0h,004h,0c0h,006h,0c0h,003h,0e0h,000h,0f0h,000h,0fch,000h	; 4284  ................
	defb 0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4294  ................
	defb 0f0h,000h,060h,003h,000h,00fh,000h,09fh,000h,0bfh,000h,07fh,000h,09fh,000h,0bfh	; 42a4  ..`.............
	defb 07fh,0ffh,0ffh,0afh,017h,0fah,07dh,03fh,000h,03eh,000h,01fh,000h,01fh,080h,01fh	; 42b4  ......}?.>......
	defb 080h,01bh,000h,03fh,000h,077h,000h,06fh,000h,06fh,000h,06fh,000h,06fh,000h,037h	; 42c4  ...?.w.o.o.o.o.7
	defb 000h,038h,080h,01dh,080h,01ch,080h,00eh,0c0h,00eh,0c0h,007h,080h,00fh,080h,00fh	; 42d4  .8..............
	defb 080h,01eh,000h,01eh,000h,01ch,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 42e4  .........>.|.x..
	defb 000h,01ch,080h,016h,080h,01ah,0c0h,004h,01fh,000h,007h,000h,003h,0c0h,001h,0f0h	; 42f4  ................
	defb 001h,0e0h,001h,0f0h,001h,0f0h,001h,0f8h,001h,0e0h,000h,0f0h,000h,0f8h,000h,08ah	; 4304  ................
	defb 000h,077h,000h,0fbh,000h,0fbh,000h,0dfh,000h,06fh,000h,0e7h,000h,082h,000h,080h	; 4314  .w.......o......
	defb 000h,000h,019h,000h,00fh,080h,007h,080h,007h,0c0h,003h,0e0h,001h,0f0h,001h,0f0h	; 4324  ................
	defb 001h,0f8h,000h,0f8h,000h,0fch,000h,07ch,03ch,01eh,01eh,01eh,002h,01fh,03eh,03ch	; 4334  .......|<.....><
	defb 000h,00eh,080h,00eh,0c0h,00bh,0c0h,00dh,040h,002h,060h,000h,079h,000h,0ffh,000h	; 4344  ........@.`.y...
	defb 0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,080h,001h,060h,000h,0f8h,000h,07eh	; 4354  ...........`...~
	defb 000h,03eh,000h,018h,000h,000h,041h,000h,0e7h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4364  .>....A.........
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h	; 4374  ........?.?.....
	defb 07fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4384  ..?.?.?.........
	defb 080h,080h,080h,080h,080h,080h,000h,000h,080h,080h,080h,000h,046h,046h,047h,006h	; 4394  ............FFG.
	defb 006h,044h,046h,0c7h,0c7h,086h,006h,000h,000h,047h,047h,006h,006h,044h,080h,000h	; 43a4  .DF......GG..D..
	defb 047h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h	; 43b4  G...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h	; 43c4  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h	; 43d4  ................
	defb 0ffh,000h,0ffh,000h,0f0h,000h,0e0h,000h,080h,003h,000h,007h,000h,06fh,000h,01fh	; 43e4  .............o..
	defb 080h,007h,080h,00fh,000h,01fh,000h,03fh,000h,03fh,000h,02bh,000h,005h,080h,006h	; 43f4  .......?.?.+....
	defb 0c0h,007h,0c0h,003h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h,0e0h,001h,0e0h,001h	; 4404  ................
	defb 0c0h,003h,0c0h,003h,0c0h,006h,0c0h,006h,0c0h,006h,0c0h,007h,0c0h,003h,0e0h,003h	; 4414  ................
	defb 0e0h,003h,0c0h,003h,0c0h,003h,080h,007h,080h,00fh,080h,00fh,080h,00fh,000h,01fh	; 4424  ................
	defb 000h,01eh,000h,004h,000h,01fh,000h,03eh,000h,03ch,000h,00ch,080h,01eh,080h,016h	; 4434  .......>.<......
	defb 080h,014h,0c0h,008h,007h,000h,001h,0c0h,000h,0f0h,000h,0fch,000h,0f8h,000h,0fch	; 4444  ................
	defb 000h,0fch,000h,0feh,0f8h,0fch,0feh,0e2h,0ddh,0beh,07eh,0f7h,0fbh,0ffh,0fch,0fch	; 4454  ..........~.....
	defb 0d8h,0f8h,0b8h,07ch,0fch,0feh,0feh,07fh,08fh,0dfh,0cfh,0efh,000h,0c7h,000h,0c3h	; 4464  ...|............
	defb 000h,081h,000h,081h,000h,001h,018h,000h,018h,000h,03ch,000h,01eh,000h,03eh,000h	; 4474  ..........<...>.
	defb 03eh,000h,07eh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4484  >.~.?.?.........
	defb 0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h	; 4494  ..........?.?...
	defb 007h,000h,001h,080h,000h,0e0h,000h,078h,000h,02eh,000h,01dh,000h,0bbh,000h,0f1h	; 44a4  .......x........
	defb 000h,0e0h,000h,040h,007h,000h,01fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 44b4  ...@........?.?.
	defb 01fh,000h,01fh,000h,01fh,000h,00fh,080h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h	; 44c4  ................
	defb 003h,0e0h,003h,0e0h,001h,0f0h,001h,0f0h,000h,078h,000h,004h,000h,03eh,000h,07ch	; 44d4  .........x...>.|
	defb 000h,078h,000h,01ch,000h,01ch,000h,016h,000h,01ah,080h,004h,0ffh,000h,0ffh,000h	; 44e4  .x..............
	defb 0ffh,000h,0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,080h,001h,0e0h,000h,0f8h	; 44f4  ................
	defb 000h,07eh,000h,03eh,000h,018h,080h,000h,0c1h,000h,0e7h,000h,080h,080h,080h,080h	; 4504  .~.>............
	defb 080h,080h,000h,000h,000h,000h,080h,000h,046h,0c6h,0c7h,086h,006h,044h,046h,047h	; 4514  ........F....DFG
	defb 047h,086h,086h,044h,080h,080h,080h,000h,047h,047h,080h,080h,080h,080h,080h,080h	; 4524  G..D....GG......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0ffh,000h	; 4534  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h	; 4544  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h	; 4554  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h	; 4564  ................
	defb 0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4574  ................
	defb 0e0h,000h,0c0h,003h,080h,00fh,000h,01fh,000h,01fh,000h,03fh,000h,01fh,000h,01fh	; 4584  ...........?....
	defb 03fh,03fh,07fh,07fh,027h,02ah,00dh,01fh,01eh,01fh,01fh,01fh,01bh,03fh,077h,06fh	; 4594  ??..'*.......?wo
	defb 06fh,06fh,06fh,037h,038h,01dh,01dh,00eh,080h,00eh,080h,007h,080h,00fh,080h,00fh	; 45a4  ooo78...........
	defb 000h,01eh,000h,01eh,000h,01ch,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 45b4  .........>.|.x..
	defb 000h,01ch,000h,016h,000h,01ah,088h,004h,00fh,000h,007h,000h,003h,0c0h,003h,0f0h	; 45c4  ................
	defb 001h,0e0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,0e0h,001h,0f0h,000h,0f8h,000h,088h	; 45d4  ................
	defb 001h,070h,001h,0f0h,001h,0f8h,001h,0f8h,001h,058h,001h,0d8h,001h,098h,000h,09ch	; 45e4  .p.......X......
	defb 000h,01ch,000h,00ch,000h,08ch,000h,08eh,0d6h,0c6h,0e2h,0e4h,0f7h,0f3h,0f3h,0fbh	; 45f4  ................
	defb 0f9h,079h,039h,039h,03ch,07ch,07ch,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 4604  .y99<||..>.|.x..
	defb 000h,01ch,000h,016h,000h,01ah,0c0h,004h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 4614  ............?.?.
	defb 01fh,000h,01fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h	; 4624  ................
	defb 007h,080h,003h,060h,003h,0e0h,001h,0f0h,001h,070h,000h,078h,000h,078h,000h,07ch	; 4634  ...`.....p.x.x.|
	defb 000h,03ch,000h,038h,001h,030h,003h,020h,080h,080h,080h,080h,080h,080h,000h,046h	; 4644  .<.8.0. .......F
	defb 080h,080h,080h,080h,046h,0c6h,047h,006h,080h,080h,046h,047h,047h,086h,0c7h,047h	; 4654  ....F.G...FGG..G
	defb 080h,080h,047h,006h,0c4h,000h,080h,080h,080h,000h,044h,080h,0ffh,000h,0ffh,000h	; 4664  ..G.......D.....
	defb 0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f8h,000h,0f0h,001h,0f0h,000h	; 4674  ................
	defb 0e0h,003h,0e0h,007h,0e0h,000h,0f0h,000h,0f8h,000h,0feh,000h,0e0h,000h,0c0h,003h	; 4684  ................
	defb 080h,00fh,000h,01fh,000h,03fh,000h,07fh,000h,03fh,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4694  .....?...?......
	defb 077h,0c4h,01bh,03fh,000h,02fh,000h,02fh,000h,037h,000h,037h,000h,013h,080h,006h	; 46a4  w..?././.7.7....
	defb 080h,007h,0c0h,006h,0c0h,006h,0c0h,006h,0e0h,003h,0e0h,001h,0f0h,000h,0f8h,000h	; 46b4  ................
	defb 0fch,000h,0ffh,000h,01fh,000h,00fh,000h,007h,0c0h,003h,0e0h,003h,0e0h,003h,0e0h	; 46c4  ................
	defb 003h,0e0h,003h,0e0h,003h,0c0h,003h,0c0h,007h,0c0h,007h,080h,003h,060h,003h,0e0h	; 46d4  .............`..
	defb 003h,0e0h,003h,060h,001h,070h,001h,0b0h,001h,0b0h,001h,0b0h,000h,0c0h,000h,0f0h	; 46e4  ...`.p..........
	defb 000h,0feh,000h,0ffh,0ffh,0ffh,077h,080h,07fh,003h,030h,030h,038h,038h,000h,030h	; 46f4  ......w...0088.0
	defb 030h,038h,038h,038h,001h,038h,001h,038h,000h,038h,000h,03ch,000h,03ch,000h,038h	; 4704  0888.8.8.8.<.<.8
	defb 001h,030h,083h,020h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,01fh,000h	; 4714  .0. ............
	defb 007h,000h,003h,080h,003h,0e0h,001h,0f0h,001h,0f0h,001h,070h,000h,070h,000h,070h	; 4724  ...........p.p.p
	defb 000h,0f4h,000h,0f6h,0f7h,07ah,03bh,077h,0fah,0bah,09ch,000h,021h,000h,0ffh,000h	; 4734  .....z;w....!...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4744  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h	; 4754  ..........?.?...
	defb 00fh,000h,007h,0c0h,007h,000h,00fh,000h,07fh,000h,0ffh,000h,046h,000h,080h,080h	; 4764  ............F...
	defb 080h,080h,046h,046h,080h,080h,080h,080h,046h,0c6h,006h,006h,047h,047h,000h,006h	; 4774  ..FF....F...GG..
	defb 086h,006h,047h,000h,080h,006h,006h,080h,080h,080h,000h,044h,044h,080h,080h,080h	; 4784  ..G........DD...
	defb 0f8h,000h,0f0h,000h,0f0h,002h,0f0h,003h,0f0h,001h,0f0h,000h,0f0h,001h,0f8h,000h	; 4794  ................
	defb 0f8h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47a4  ................
	defb 0c7h,000h,000h,000h,000h,010h,000h,099h,000h,0ech,000h,076h,000h,09fh,000h,0ffh	; 47b4  ...........v....
	defb 000h,01fh,000h,027h,000h,01fh,000h,007h,080h,001h,0e0h,000h,0f0h,000h,0feh,000h	; 47c4  ...'............
	defb 0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,080h,001h,0e0h,000h,0f8h,000h,0fch	; 47d4  ................
	defb 0feh,0ffh,0f9h,0f6h,0ech,06bh,007h,007h,080h,00fh,080h,00fh,080h,00dh,080h,00eh	; 47e4  .....k..........
	defb 080h,007h,0c0h,007h,0c0h,003h,0e0h,001h,0f0h,000h,0f0h,001h,0f8h,000h,0f8h,000h	; 47f4  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,001h,0f0h,001h,0f0h,001h	; 4804  ................
	defb 0f0h,003h,0e0h,003h,0e0h,003h,0e0h,007h,0c0h,007h,0c0h,007h,080h,00fh,080h,00fh	; 4814  ................
	defb 080h,01fh,000h,01fh,000h,03ch,080h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4824  .....<.0........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,000h,000h,000h,000h	; 4834  ........?.......
	defb 000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,0f7h,0f0h,0e1h,00fh,0feh,0f8h,0e0h	; 4844  ................
	defb 000h,018h,001h,0b0h,001h,0b0h,003h,0f0h,003h,060h,003h,060h,003h,0e0h,007h,0e0h	; 4854  .........`.`....
	defb 007h,0c0h,007h,0c0h,00fh,0c0h,00fh,0c0h,00fh,080h,00fh,080h,01fh,080h,01fh,080h	; 4864  ................
	defb 01fh,080h,01fh,000h,01fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 4874  ......?.?.?.....
	defb 0f8h,000h,0c0h,000h,000h,003h,000h,003h,000h,07fh,000h,0fdh,000h,0ffh,000h,0fch	; 4884  ................
	defb 000h,0b8h,000h,003h,000h,07ch,000h,0e0h,000h,080h,003h,000h,01fh,000h,07fh,000h	; 4894  .....|..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c3h,000h	; 48a4  ................
	defb 001h,000h,000h,00ch,000h,01ch,000h,0fah,000h,0b6h,000h,0b8h,000h,0c2h,000h,0dch	; 48b4  ................
	defb 000h,0b0h,001h,0c0h,003h,0c0h,00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48c4  ................
	defb 080h,080h,080h,080h,080h,080h,046h,046h,000h,000h,080h,080h,046h,0c6h,0c7h,006h	; 48d4  ......FF....F...
	defb 080h,080h,046h,0c7h,047h,086h,044h,000h,047h,047h,000h,047h,044h,000h,080h,080h	; 48e4  ..F.G.D.GG.GD...
	defb 080h,080h,080h,080h,0ffh,000h,080h,000h,000h,000h,000h,062h,000h,07fh,000h,003h	; 48f4  ...........b....
	defb 080h,000h,0f0h,001h,0e0h,001h,0e0h,002h,0c0h,002h,0c0h,006h,0c0h,007h,0c0h,003h	; 4904  ................
	defb 0e0h,000h,0f0h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4914  ................
	defb 0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h	; 4924  ................
	defb 0ffh,000h,0ffh,000h,0e0h,000h,0c0h,003h,000h,00fh,000h,01fh,000h,0bfh,000h,07fh	; 4934  ................
	defb 000h,09fh,000h,0bfh,07fh,0ffh,0ffh,0afh,017h,0fah,07dh,03fh,03eh,01fh,01fh,01fh	; 4944  ..........}?>...
	defb 01bh,01fh,037h,02fh,000h,06fh,000h,06fh,000h,06fh,000h,037h,000h,039h,000h,00eh	; 4954  ..7/.o.o.o.7.9..
	defb 080h,000h,0e0h,000h,01fh,000h,007h,000h,001h,0c0h,000h,0f0h,000h,0e0h,000h,0f5h	; 4964  ................
	defb 000h,0f5h,000h,0fah,0e6h,0f3h,0fbh,089h,077h,0ffh,0f8h,0e0h,000h,060h,003h,0e0h	; 4974  ........w....`..
	defb 007h,080h,007h,080h,00fh,000h,007h,000h,001h,080h,000h,0e0h,0f8h,0feh,0ffh,0ffh	; 4984  ................
	defb 07fh,087h,03bh,03bh,000h,03bh,000h,015h,080h,00ch,080h,019h,080h,006h,0c0h,007h	; 4994  ..;;.;..........
	defb 0e0h,002h,0e0h,002h,0f0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49a4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,001h,000h,000h,0c0h	; 49b4  ................
	defb 000h,0feh,000h,0feh,000h,0fch,000h,01ch,000h,000h,001h,080h,00fh,080h,01fh,080h	; 49c4  ................
	defb 01fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49d4  ..?.............
	defb 0ffh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,000h,00fh,080h,007h,080h	; 49e4  ....?.?.........
	defb 007h,0c0h,003h,0c0h,003h,0b0h,003h,070h,003h,0e0h,001h,0b0h,000h,078h,000h,07eh	; 49f4  .......p.....x.~
	defb 000h,0ach,001h,020h,003h,000h,0cfh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a04  ... ............
	defb 0ffh,000h,0ffh,000h,047h,047h,047h,047h,0c0h,000h,080h,01eh,000h,03dh,000h,07ah	; 4a14  ....GGGG.....=.z
	defb 000h,078h,000h,047h,000h,056h,000h,025h,000h,01fh,000h,02eh,080h,017h,0c0h,001h	; 4a24  .x.G.V.%........
	defb 0e0h,000h,0feh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,00fh,040h,007h,0a0h	; 4a34  ........?....@..
	defb 007h,0c0h,007h,0e0h,007h,0e0h,003h,0b0h,003h,010h,003h,060h,001h,058h,000h,0b4h	; 4a44  ...........`.X..
	defb 000h,02ch,001h,018h,083h,000h,0c7h,000h,047h,047h,047h,047h,0e0h,000h,0c0h,006h	; 4a54  .,......GGGG....
	defb 080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,00fh,080h,005h,080h,013h	; 4a64  ...?............
	defb 0c0h,000h,0c0h,00bh,0e0h,005h,0e0h,005h,0e0h,005h,0f0h,000h,007h,000h,003h,020h	; 4a74  ............... 
	defb 001h,0f8h,000h,0fch,000h,0aeh,000h,0deh,000h,0feh,000h,0fah,000h,0dch,001h,0c0h	; 4a84  ................
	defb 001h,038h,001h,0f8h,003h,0f0h,003h,0f0h,003h,0f0h,007h,000h,047h,047h,080h,047h	; 4a94  .8..........GG.G
	defb 047h,080h,047h,047h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4aa4  G.GG............
	defb 000h,0fch,000h,0f8h,000h,0f0h,003h,0c0h,003h,080h,00dh,000h,03eh,000h,05ah,000h	; 4ab4  ............>.Z.
	defb 034h,000h,024h,081h,000h,0ffh,000h,0e3h,000h,0c1h,000h,080h,00ch,080h,01eh,000h	; 4ac4  4.$.............
	defb 01eh,000h,06eh,000h,0f5h,000h,0e0h,000h,080h,01eh,000h,07fh,000h,07fh,000h,0ffh	; 4ad4  ..n.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh	; 4ae4  .............?..
	defb 080h,00fh,0c0h,007h,0e0h,007h,0e0h,003h,070h,001h,078h,000h,03ch,080h,016h,080h	; 4af4  ........p.x.<...
	defb 012h,0c0h,00eh,0e1h,000h,047h,047h,047h,047h,047h,047h,0ffh,000h,0feh,000h,0fch	; 4b04  .....GGGGGG.....
	defb 000h,0f0h,000h,0e0h,002h,0c0h,00eh,080h,01fh,000h,02fh,000h,05fh,000h,05fh,000h	; 4b14  ........../._._.
	defb 04eh,000h,061h,000h,032h,080h,01ch,0c0h,000h,0e1h,000h,003h,000h,001h,078h,000h	; 4b24  N.a.2.........x.
	defb 0cch,000h,0bch,000h,0beh,000h,08eh,000h,04eh,000h,0ffh,000h,0dfh,000h,08eh,000h	; 4b34  ........N.......
	defb 084h,020h,005h,070h,003h,0f0h,003h,0f0h,003h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh	; 4b44  . .p............
	defb 000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,033h,000h,021h,000h,000h,00ch,000h	; 4b54  .........3.!....
	defb 09eh,000h,0feh,000h,0fch,001h,0f8h,003h,0e0h,007h,000h,080h,080h,080h,000h,047h	; 4b64  ...............G
	defb 047h,000h,000h,000h,000h,0c7h,0c7h,087h,087h,087h,087h,0c7h,0c7h,047h,047h,047h	; 4b74  G............GGG
	defb 047h,0c7h,0c7h,080h,080h,080h,000h,0c7h,047h,080h,080h,080h,000h,047h,047h,0ffh	; 4b84  G.......G....GG.
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,000h,000h,000h	; 4b94  ................
	defb 040h,000h,000h,000h,000h,000h,021h,000h,011h,080h,002h,0c0h,004h,0c0h,004h,0c0h	; 4ba4  @.....!.........
	defb 009h,0c0h,008h,0c0h,004h,0e0h,004h,0e0h,002h,0f0h,001h,0f8h,000h,0fch,000h,0feh	; 4bb4  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4bc4  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4bd4  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4be4  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,000h,000h,000h,000h,05eh	; 4bf4  ...............^
	defb 01fh,001h,0abh,096h,000h,000h,00ah,005h,08ah,040h,000h,011h,0eah,005h,000h,047h	; 4c04  .........@.....G
	defb 043h,045h,042h,045h,043h,045h,042h,045h,043h,045h,042h,045h,043h,045h,043h,045h	; 4c14  CEBECEBECEBECECE
	defb 042h,045h,043h,045h,042h,045h,043h,045h,043h,045h,042h,045h,043h,045h,000h,0cfh	; 4c24  BECEBECECEBECE..
	defb 0cfh,08fh,0c0h,0aah,000h,000h,0feh,0bfh,0f7h,003h,003h,073h,0b0h,055h,000h,003h	; 4c34  ...........s.U..
	defb 0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h	; 4c44  ..p.......p.....
	defb 0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h	; 4c54  ..p.......p.....
	defb 0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,0f0h,003h	; 4c64  ......p.........
	defb 0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,000h,0f0h,000h,000h,0ffh	; 4c74  ..p.......p.....
	defb 0ffh,0eeh,00eh,0afh,015h,060h,0ffh,060h,094h,000h,0edh,0ffh,07bh,07eh,000h,0ffh	; 4c84  .....`.`....{~..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,0bdh	; 4c94  ................
	defb 076h,0fdh,07ah,0edh,052h,005h,0e2h,000h,039h,000h,00ch,000h,007h,000h,041h,000h	; 4ca4  v.z.R...9.....A.
	defb 0a0h,000h,050h,003h,0a0h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4cb4  ..P.............
	defb 000h,0ffh,000h,007h,000h,003h,000h,003h,050h,003h,0a0h,003h,050h,003h,0a0h,003h	; 4cc4  ........P...P...
	defb 040h,001h,0a0h,000h,008h,000h,08ch,000h,004h,000h,00ch,000h,018h,001h,0f0h,003h	; 4cd4  @...............
	defb 000h,007h,000h,0ffh,000h,0ffh,000h,080h,080h,080h,000h,047h,047h,080h,000h,000h	; 4ce4  ...........GG...
	defb 000h,000h,0c7h,0c7h,000h,087h,087h,087h,087h,0c7h,0c7h,000h,047h,047h,047h,047h	; 4cf4  ............GGGG
	defb 0c7h,0c7h,000h,080h,080h,080h,000h,0c7h,047h,000h,080h,080h,080h,000h,047h,047h	; 4d04  ........G.....GG
	defb 080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h	; 4d14  ................
	defb 000h,000h,040h,000h,000h,000h,000h,000h,021h,000h,011h,080h,002h,0c0h,004h,080h	; 4d24  ..@.....!.......
	defb 008h,080h,011h,080h,010h,080h,010h,080h,010h,080h,008h,0c0h,007h,0e0h,000h,0f0h	; 4d34  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4d44  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4d54  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4d64  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,000h,000h,000h	; 4d74  ................
	defb 000h,05eh,01fh,001h,0abh,096h,000h,000h,00ah,005h,08ah,040h,002h,031h,0ach,017h	; 4d84  .^.........@.1..
	defb 00ah,0c0h,001h,0e0h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4d94  ................
	defb 000h,047h,043h,045h,042h,045h,043h,045h,042h,045h,043h,045h,042h,045h,043h,045h	; 4da4  .GCEBECEBECEBECE
	defb 043h,045h,042h,045h,043h,045h,042h,045h,043h,045h,043h,045h,042h,045h,043h,045h	; 4db4  CEBECEBECECEBECE
	defb 000h,0cfh,0cfh,08fh,0c0h,0aah,000h,000h,0feh,0bfh,0f7h,000h,000h,000h,040h,00ah	; 4dc4  ..............@.
	defb 0a1h,000h,050h,000h,020h,000h,008h,080h,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh	; 4dd4  ..P. ...........
	defb 000h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h	; 4de4  ....p.......p...
	defb 0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h	; 4df4  ....p.......p...
	defb 0f0h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h	; 4e04  ........p.......
	defb 0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,000h,0f0h,000h	; 4e14  ....p.......p...
	defb 000h,0ffh,0ffh,0eeh,00eh,0afh,015h,060h,0ffh,060h,094h,000h,000h,001h,007h,0ddh	; 4e24  .......`.`......
	defb 0ffh,000h,0feh,000h,058h,000h,000h,003h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4e34  ....X...........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,000h	; 4e44  ................
	defb 000h,0bdh,076h,0fdh,07ah,0edh,052h,005h,0e2h,000h,039h,000h,00ch,000h,007h,000h	; 4e54  ..v.z.R...9.....
	defb 041h,000h,0a0h,000h,050h,003h,0a0h,007h,080h,00fh,000h,03fh,000h,0ffh,000h,0ffh	; 4e64  A...P......?....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4e74  ................
	defb 000h,0ffh,000h,0ffh,000h,007h,000h,003h,000h,003h,050h,003h,0a0h,003h,050h,003h	; 4e84  ..........P...P.
	defb 0a0h,003h,040h,001h,0a0h,000h,008h,000h,08ch,000h,004h,000h,00ch,000h,018h,001h	; 4e94  ..@.............
	defb 0f0h,003h,000h,007h,000h,0ffh,000h,0ffh,000h,080h,080h,080h,000h,047h,047h,000h	; 4ea4  .............GG.
	defb 000h,000h,000h,000h,0c7h,0c7h,047h,087h,087h,087h,087h,0c7h,0c7h,000h,047h,047h	; 4eb4  ......G.......GG
	defb 047h,047h,0c7h,0c7h,000h,080h,080h,080h,000h,0c7h,047h,047h,080h,080h,080h,000h	; 4ec4  GG........GG....
	defb 047h,047h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 4ed4  GG..............
	defb 000h,000h,000h,000h,040h,000h,000h,000h,000h,000h,021h,000h,011h,080h,006h,080h	; 4ee4  ....@.....!.....
	defb 008h,000h,010h,000h,021h,000h,020h,000h,020h,000h,020h,000h,010h,080h,00ch,0c0h	; 4ef4  ....!. . . .....
	defb 003h,0e0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4f04  ................
	defb 000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4f14  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4f24  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 4f34  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,000h	; 4f44  ................
	defb 000h,000h,000h,05eh,01fh,001h,0abh,096h,000h,000h,00ah,005h,08ah,040h,000h,029h	; 4f54  ...^.........@.)
	defb 018h,0a8h,018h,001h,028h,000h,010h,000h,02ch,000h,014h,080h,00ch,080h,014h,080h	; 4f64  ....(...,.......
	defb 000h,0c1h,010h,047h,043h,045h,042h,045h,043h,045h,042h,045h,043h,045h,042h,045h	; 4f74  ...GCEBECEBECEBE
	defb 043h,045h,043h,045h,042h,045h,043h,045h,042h,045h,043h,045h,043h,045h,042h,045h	; 4f84  CECEBECEBECECEBE
	defb 043h,045h,000h,0cfh,0cfh,08fh,0c0h,0aah,000h,000h,0feh,0bfh,0f7h,000h,000h,000h	; 4f94  CE..............
	defb 080h,020h,005h,080h,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 4fa4  . ..............
	defb 000h,0ffh,000h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h	; 4fb4  ......p.......p.
	defb 0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h	; 4fc4  ......p.......p.
	defb 0f0h,003h,0f0h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h	; 4fd4  ..........p.....
	defb 0f0h,003h,0f0h,003h,0f0h,003h,070h,003h,0f0h,003h,0f0h,003h,0f0h,003h,070h,000h	; 4fe4  ......p.......p.
	defb 0f0h,000h,000h,0ffh,0ffh,0eeh,00eh,0afh,015h,060h,0ffh,060h,094h,000h,000h,002h	; 4ff4  .........`.`....
	defb 004h,008h,040h,002h,000h,01ch,000h,0f8h,000h,0f0h,000h,0f0h,003h,0f0h,003h,0f0h	; 5004  ..@.............
	defb 003h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 5014  ................
	defb 000h,000h,000h,0bdh,076h,0fdh,07ah,0edh,052h,005h,0e2h,000h,039h,000h,00ch,000h	; 5024  ....v.z.R...9...
	defb 007h,000h,041h,000h,020h,000h,050h,003h,060h,003h,050h,003h,060h,003h,050h,003h	; 5034  ..A. .P.`.P.`.P.
	defb 0b0h,003h,0e0h,007h,0e0h,007h,0e0h,007h,080h,00fh,000h,0ffh,000h,0ffh,000h,0ffh	; 5044  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,007h,000h,003h,000h,001h,050h,001h,0a0h,001h	; 5054  ............P...
	defb 050h,003h,0a0h,003h,040h,001h,0a0h,000h,008h,000h,08ch,000h,004h,000h,00ch,000h	; 5064  P...@...........
	defb 018h,001h,0f0h,003h,000h,007h,000h,0ffh,000h,0ffh,000h,000h,0c3h,043h,000h,043h	; 5074  .............C.C
	defb 0c7h,0c3h,000h,043h,0c3h,0c3h,000h,0c3h,0c3h,0c3h,000h,043h,0fbh,043h,080h,000h	; 5084  ...C.......C.C..
	defb 000h,043h,007h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch	; 5094  .C..............
	defb 000h,080h,000h,003h,04eh,039h,075h,02ah,055h,03ah,01fh,000h,02fh,000h,015h,000h	; 50a4  ....N9u*U:../...
	defb 00ah,000h,01fh,080h,00fh,080h,00fh,080h,005h,0c0h,000h,0f0h,000h,0ffh,000h,0ffh	; 50b4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 50c4  ................
	defb 000h,0feh,000h,0c0h,000h,000h,000h,000h,01ch,000h,0e1h,000h,000h,01ch,03eh,06ah	; 50d4  ..............>j
	defb 053h,016h,000h,0fah,0ffh,0ffh,0dbh,0ffh,0ffh,03fh,00ah,000h,000h,0f1h,000h,0ffh	; 50e4  S........?......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0e0h,001h,080h	; 50f4  ................
	defb 000h,000h,005h,000h,02ah,000h,057h,000h,0afh,000h,07fh,0ffh,0feh,07ch,070h,062h	; 5104  ....*.W......|pb
	defb 015h,0afh,05fh,0fdh,0fdh,0feh,0efh,0feh,0ffh,0ffh,03fh,000h,000h,080h,000h,0ffh	; 5114  .._.......?.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0f0h,03fh,04fh,0b1h	; 5124  .............?O.
	defb 0feh,0fbh,0f7h,0f4h,0e3h,07eh,00eh,0aeh,05dh,0fdh,0fdh,0feh,0ffh,0ffh,03fh,00fh	; 5134  .....~..].....?.
	defb 0f0h,0c0h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 5144  ...?............
	defb 000h,0ffh,000h,03fh,000h,003h,000h,001h,000h,000h,0e0h,000h,0f8h,000h,0fch,000h	; 5154  ...?............
	defb 0feh,000h,017h,0ffh,0cfh,087h,0a3h,08bh,047h,067h,00fh,000h,0deh,000h,0f9h,000h	; 5164  ........Gg......
	defb 0f7h,000h,0ffh,000h,00fh,000h,003h,000h,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh	; 5174  ................
	defb 000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh	; 5184  .........?.?.?.?
	defb 000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h,007h,0c0h,003h,0e0h,001h	; 5194  .?.?.?.?........
	defb 0f0h,001h,0f8h,000h,0f0h,000h,0e8h,000h,0dch,000h,03ch,000h,01eh,000h,01eh,000h	; 51a4  ..........<.....
	defb 036h,000h,026h,080h,00ch,0c0h,000h,0e1h,000h,0ffh,000h,000h,0c3h,043h,080h,043h	; 51b4  6.&..........C.C
	defb 0c7h,0c3h,000h,043h,0c3h,0c3h,000h,0c3h,0c3h,043h,000h,043h,0fbh,043h,000h,000h	; 51c4  ...C.....C.C.C..
	defb 000h,043h,007h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 51d4  .C..............
	defb 000h,000h,000h,02bh,07eh,029h,075h,03ah,055h,03eh,01fh,000h,02bh,000h,015h,000h	; 51e4  ...+~)u:U>..+...
	defb 00fh,000h,01fh,000h,00fh,080h,00bh,0c0h,000h,0e0h,000h,0ffh,000h,0ffh,000h,0feh	; 51f4  ................
	defb 000h,0fch,000h,0f0h,000h,000h,001h,000h,00ah,000h,0a1h,01ch,03eh,06ah,053h,016h	; 5204  ............>jS.
	defb 000h,000h,000h,0f5h,07fh,0ffh,0efh,0fdh,0ffh,03fh,007h,0c0h,000h,0f8h,000h,0ffh	; 5214  .........?......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,000h,080h,000h,000h	; 5224  ................
	defb 000h,000h,015h,000h,0aah,000h,057h,000h,0ffh,000h,0ffh,0ffh,0feh,078h,041h,00ah	; 5234  ......W......xA.
	defb 057h,0afh,07dh,0fdh,0feh,0feh,0f7h,0ffh,0feh,0ffh,0a8h,000h,000h,007h,000h,0ffh	; 5244  W.}.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,000h,03fh,04fh,0b1h	; 5254  .............?O.
	defb 0feh,0f5h,0efh,0e0h,0ffh,03eh,00eh,0aeh,0ddh,0fdh,0fdh,000h,0feh,000h,0ffh,000h	; 5264  .....>..........
	defb 07fh,000h,07fh,000h,01ch,000h,060h,000h,0c0h,003h,000h,03fh,000h,0ffh,000h,0ffh	; 5274  ......`....?....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,007h,000h,001h	; 5284  ................
	defb 000h,000h,0e0h,000h,0f8h,000h,0fch,000h,0feh,000h,016h,0ffh,0cfh,087h,0a3h,08bh	; 5294  ................
	defb 047h,067h,00fh,000h,0dfh,000h,0fch,000h,0f3h,000h,0ffh,000h,04fh,000h,007h,000h	; 52a4  Gg..........O...
	defb 003h,0c0h,001h,0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0ffh	; 52b4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh	; 52c4  ...............?
	defb 000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh	; 52d4  .?.?.?.?.?.?.?.?
	defb 000h,01fh,000h,00fh,000h,007h,080h,007h,0c0h,003h,0c0h,003h,0f0h,001h,0e0h,001h	; 52e4  ................
	defb 0d0h,000h,0b0h,000h,078h,000h,078h,000h,0d8h,000h,098h,000h,030h,001h,000h,003h	; 52f4  ....x.x.....0...
	defb 000h,0ffh,000h,080h,080h,042h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0c7h	; 5304  .....B..........
	defb 000h,083h,010h,081h,038h,001h,038h,000h,07ch,000h,07ch,000h,07ch,081h,038h,080h	; 5314  ....8.8.|.|.|.8.
	defb 080h,080h,080h,042h,042h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 5324  ...BB...........
	defb 080h,0efh,000h,0c7h,010h,0c7h,010h,083h,010h,083h,038h,083h,038h,083h,038h,001h	; 5334  ..........8.8.8.
	defb 03ch,001h,07ch,000h,07eh,000h,07eh,000h,07eh,000h,07eh,000h,03ch,081h,018h,0c3h	; 5344  <.|.~.~.~.~.<...
	defb 000h,080h,080h,080h,080h,080h,080h,080h,080h,042h,0f2h,080h,080h,080h,080h,080h	; 5354  .........B......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0c7h	; 5364  ................
	defb 000h,083h,010h,081h,018h,001h,038h,000h,03ch,000h,03ch,000h,07eh,000h,07eh,0ffh	; 5374  ......8.<.<.~.~.
	defb 0efh,0e7h,0c3h,0c1h,083h,0c1h,0c3h,080h,080h,080h,080h,042h,042h,080h,080h,080h	; 5384  ...........BB...
	defb 080h,042h,0f2h,080h,080h,080h,080h,042h,042h,080h,080h,080h,080h,080h,080h,080h	; 5394  .B.....BB.......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0e7h	; 53a4  ................
	defb 000h,0e0h,000h,0e0h,000h,0e0h,002h,0b0h,003h,080h,003h,080h,003h,080h,00bh,0c0h	; 53b4  ................
	defb 00dh,0c0h,006h,0e0h,007h,0e0h,003h,0e0h,003h,0f0h,001h,0e7h,000h,0c3h,000h,081h	; 53c4  ................
	defb 010h,000h,010h,000h,030h,000h,030h,000h,031h,000h,0bbh,0edh,069h,0a3h,087h,090h	; 53d4  ....0.0.1...i...
	defb 009h,0a3h,045h,0ffh,000h,0ffh,000h,01fh,000h,01fh,000h,01fh,000h,00fh,080h,00fh	; 53e4  ..E.............
	defb 080h,00fh,080h,01fh,000h,01fh,000h,01fh,000h,00fh,000h,007h,0c0h,007h,080h,00fh	; 53f4  ................
	defb 080h,01fh,000h,080h,080h,080h,047h,042h,042h,080h,080h,080h,042h,0f2h,0f2h,080h	; 5404  ......GBB...B...
	defb 080h,080h,047h,042h,042h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 5414  ..GBB...........
	defb 080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch	; 5424  ................
	defb 000h,0f8h,000h,0f8h,000h,0f0h,000h,0e0h,002h,0c0h,001h,0c0h,001h,0c0h,008h,0c0h	; 5434  ................
	defb 00ch,0c0h,006h,0e0h,007h,0e0h,007h,0a0h,003h,080h,003h,080h,001h,0c0h,00dh,0c0h	; 5444  ................
	defb 007h,0e0h,003h,0f0h,001h,0f8h,000h,001h,008h,000h,00ch,000h,04ch,000h,05ch,000h	; 5454  ............L.\.
	defb 05dh,000h,0bdh,000h,0bfh,000h,0bfh,0f7h,0e3h,0f1h,0a3h,0c1h,0c1h,041h,082h,040h	; 5464  ]............A.@
	defb 0a9h,081h,001h,0a0h,0c1h,0aah,0c1h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh	; 5474  .............?.?
	defb 000h,01fh,000h,01fh,000h,01fh,000h,01fh,000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5484  ................
	defb 040h,007h,040h,007h,0c0h,007h,0c0h,001h,080h,001h,0c0h,001h,080h,003h,060h,003h	; 5494  @.@...........`.
	defb 0e0h,007h,0c0h,007h,080h,00fh,000h,080h,080h,047h,042h,042h,042h,080h,080h,042h	; 54a4  .........GBBB..B
	defb 0f2h,0f2h,0f2h,080h,080h,047h,042h,042h,042h,080h,080h,080h,080h,080h,080h,080h	; 54b4  .....GBBB.......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh	; 54c4  ................
	defb 000h,0f6h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0a0h,002h,0a0h,002h,090h	; 54d4  ................
	defb 002h,080h,003h,0c0h,001h,0c0h,001h,0e0h,000h,0a0h,000h,090h,002h,080h,001h,080h	; 54e4  ................
	defb 001h,080h,008h,080h,00ch,0c0h,006h,0c0h,007h,0e0h,007h,0a0h,003h,080h,003h,080h	; 54f4  ................
	defb 001h,0c0h,00dh,0c0h,007h,0e0h,003h,0f0h,001h,0f8h,000h,080h,000h,000h,008h,000h	; 5504  ................
	defb 008h,000h,008h,000h,029h,000h,02dh,000h,0adh,000h,0fdh,0f7h,0e7h,0c3h,0e5h,0c9h	; 5514  ....).-.........
	defb 0c3h,0a3h,093h,0c1h,0c3h,0c1h,083h,0c1h,0c1h,041h,082h,040h,0a9h,081h,001h,0a0h	; 5524  .........A.@....
	defb 0c1h,0aah,0c1h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,037h,000h,027h	; 5534  .........?.?.7.'
	defb 000h,007h,000h,007h,040h,007h,080h,007h,080h,007h,000h,007h,040h,00dh,040h,009h	; 5544  ....@.......@.@.
	defb 0c0h,009h,0c0h,009h,080h,011h,080h,001h,000h,003h,000h,003h,040h,007h,040h,005h	; 5554  ............@.@.
	defb 0c0h,009h,0c0h,001h,080h,001h,0c0h,003h,080h,003h,060h,007h,0e0h,007h,0c0h,00fh	; 5564  ..........`.....
	defb 080h,01fh,000h,080h,080h,080h,080h,080h,047h,047h,047h,000h,047h,047h,0c7h,0c7h	; 5574  ........GGG.GG..
	defb 047h,047h,047h,0c7h,0c7h,0c7h,0c7h,047h,047h,047h,047h,047h,080h,080h,080h,080h	; 5584  GGG....GGGGG....
	defb 080h,0ffh,000h,0ffh,000h,0f8h,000h,0e0h,000h,0c0h,003h,080h,00fh,000h,01fh,000h	; 5594  ................
	defb 031h,000h,026h,000h,066h,000h,060h,000h,031h,000h,05fh,000h,02fh,000h,010h,080h	; 55a4  1.&.f.`.1._./...
	defb 00fh,0c0h,003h,0e0h,000h,0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh	; 55b4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 55c4  ................
	defb 000h,0fch,000h,0f8h,000h,0f0h,000h,0e0h,001h,0c0h,003h,0c0h,007h,0c0h,007h,0e0h	; 55d4  ................
	defb 003h,0fch,000h,0f0h,000h,000h,001h,000h,007h,000h,00bh,000h,0d3h,000h,0edh,000h	; 55e4  ................
	defb 0f1h,0f6h,0e8h,0e9h,0dah,0d1h,0b6h,060h,0ceh,021h,078h,07eh,03fh,05eh,0c0h,00ch	; 55f4  .......`.!x~?^..
	defb 00eh,080h,007h,080h,00bh,080h,00dh,080h,00ch,000h,00eh,000h,002h,000h,00ch,000h	; 5604  ................
	defb 01ch,000h,0b8h,000h,0c0h,000h,0fch,000h,068h,000h,0f0h,002h,0e0h,002h,0f0h,001h	; 5614  ........h.......
	defb 0f8h,07fh,000h,039h,000h,010h,000h,000h,082h,000h,083h,000h,0c6h,000h,0c6h,000h	; 5624  ...9............
	defb 0d7h,0ebh,0ech,0e8h,0e2h,06ch,003h,003h,001h,0c5h,0edh,0cch,018h,018h,010h,008h	; 5634  .....l..........
	defb 018h,008h,08ah,08dh,0c6h,0c7h,063h,050h,030h,018h,019h,047h,07eh,038h,02eh,03fh	; 5644  ......cP0..G~8.?
	defb 01fh,0ffh,000h,0cfh,000h,007h,000h,007h,020h,003h,0e0h,003h,0e0h,001h,050h,001h	; 5654  ........ .....P.
	defb 0f8h,000h,0ech,000h,0fch,000h,0d4h,000h,040h,001h,078h,001h,038h,000h,080h,000h	; 5664  ........@.x.8...
	defb 080h,000h,082h,000h,006h,000h,00eh,000h,01ch,000h,01ch,000h,038h,001h,078h,001h	; 5674  ............8.x.
	defb 070h,003h,0e0h,003h,0e0h,007h,040h,007h,080h,00fh,040h,00fh,000h,01fh,000h,03fh	; 5684  p.....@...@....?
	defb 000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,000h,00fh,080h,00fh	; 5694  .?.?.?.?........
	defb 0c0h,080h,080h,080h,080h,080h,047h,047h,000h,080h,000h,047h,0c7h,0c7h,047h,0c7h	; 56a4  ......GG...G..G.
	defb 047h,0c7h,0c7h,047h,047h,047h,047h,047h,000h,080h,080h,080h,080h,080h,080h,0ffh	; 56b4  G..GGGGG........
	defb 000h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,001h,0e0h,003h,0e0h,006h,0c0h,004h,0c0h	; 56c4  ................
	defb 00ch,0c0h,00ch,0c0h,006h,0c0h,00bh,0c0h,005h,0e0h,002h,0f0h,001h,0f8h,000h,0feh	; 56d4  ................
	defb 000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0ffh	; 56e4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0f8h	; 56f4  ................
	defb 000h,000h,000h,000h,003h,000h,061h,000h,0f9h,000h,0fch,000h,03eh,000h,0deh,0ddh	; 5704  ......a.....>...
	defb 01dh,03bh,0fah,0f6h,00ch,0fah,061h,019h,07eh,03fh,05eh,0c0h,08eh,00eh,00eh,080h	; 5714  .;....a.~?^.....
	defb 006h,0c0h,006h,0c0h,007h,0c0h,007h,0c0h,003h,080h,004h,080h,006h,000h,00eh,02ch	; 5724  ...............,
	defb 02ch,031h,01fh,02ah,07ch,07eh,03fh,03eh,000h,01ch,080h,008h,0c1h,000h,0c3h,000h	; 5734  ,1.*|~?>........
	defb 0e7h,000h,0e7h,000h,0e7h,000h,0f3h,074h,070h,072h,0b4h,000h,018h,010h,030h,0a0h	; 5744  .......tpr....0.
	defb 090h,061h,043h,043h,047h,057h,06ah,000h,034h,000h,03ah,000h,018h,000h,000h,001h	; 5754  .aCCGWj.4.:.....
	defb 000h,00fh,080h,00fh,080h,00fh,080h,007h,0c0h,003h,040h,003h,010h,003h,070h,007h	; 5764  ..........@...p.
	defb 0a0h,007h,0c0h,003h,060h,003h,070h,0dfh,000h,00fh,000h,007h,020h,007h,0e0h,003h	; 5774  ....`.p..... ...
	defb 060h,001h,030h,000h,0f8h,000h,074h,000h,0fch,000h,0e8h,000h,060h,000h,07ch,000h	; 5784  `.0...t.....`.|.
	defb 03ch,000h,000h,001h,030h,003h,070h,003h,0e0h,007h,0e0h,007h,0c0h,007h,0c0h,00fh	; 5794  <...0.p.........
	defb 080h,00fh,000h,01fh,000h,01fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh	; 57a4  .......?.?......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,000h,047h,000h,000h	; 57b4  .............G..
	defb 047h,047h,0c7h,0c7h,0c7h,047h,047h,0c7h,0c7h,047h,047h,047h,0c7h,000h,080h,047h	; 57c4  GG...GG..GGG...G
	defb 080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 57d4  ................
	defb 000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h,0f0h,001h,0f8h,000h,0f8h,001h,0f8h	; 57e4  ................
	defb 000h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h	; 57f4  ................
	defb 000h,0f0h,001h,0f8h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 5804  ................
	defb 000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f0h,001h,0e0h,003h,0c0h	; 5814  ................
	defb 007h,0c0h,007h,0e0h,003h,0feh,000h,0f8h,000h,0e0h,000h,000h,001h,000h,00ch,000h	; 5824  ................
	defb 03fh,000h,07fh,000h,0c7h,09bh,09bh,083h,0c7h,07fh,0beh,041h,03fh,04ch,070h,07eh	; 5834  ?..........A?Lp~
	defb 03fh,05eh,0c1h,09bh,01bh,01dh,00ch,00ch,00ch,00eh,002h,00ch,01ch,000h,0b8h,000h	; 5844  ?^..............
	defb 0c0h,000h,0fch,000h,068h,003h,0f0h,003h,0e0h,001h,0f0h,001h,0f8h,01fh,000h,00fh	; 5854  ....h...........
	defb 000h,000h,040h,000h,0c0h,000h,0e3h,000h,067h,000h,0b7h,000h,0d7h,0d3h,0ach,0a9h	; 5864  ..@.....g.......
	defb 06ah,058h,0c2h,084h,001h,003h,003h,007h,00fh,00eh,01ch,05ch,0a8h,000h,090h,000h	; 5874  jX.........\....
	defb 0c8h,000h,0c0h,001h,060h,001h,060h,003h,000h,003h,030h,000h,030h,000h,018h,000h	; 5884  ....`.`...0.0...
	defb 019h,000h,047h,000h,07eh,000h,038h,000h,02eh,000h,03fh,080h,01fh,0ffh,000h,01fh	; 5894  ..G.~.8...?.....
	defb 000h,00fh,000h,007h,0a0h,007h,0e0h,003h,0a0h,001h,090h,001h,0f8h,0d8h,03ch,074h	; 58a4  ..............<t
	defb 070h,07ch,03ch,0c0h,0c0h,001h,080h,00fh,080h,01fh,000h,01fh,000h,01fh,000h,03fh	; 58b4  p|<............?
	defb 000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh	; 58c4  .......?.?.?.?..
	defb 000h,00fh,080h,00fh,0c0h,000h,047h,080h,080h,080h,047h,0c7h,000h,080h,047h,047h	; 58d4  ......G...G...GG
	defb 0c7h,0c7h,047h,0c7h,047h,0c7h,0c7h,0c7h,0c7h,047h,047h,047h,047h,047h,080h,080h	; 58e4  ..G.G....GGGGG..
	defb 047h,000h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 58f4  G...............
	defb 000h,0f8h,001h,0f8h,001h,0f0h,003h,0f0h,003h,0f0h,001h,0f0h,002h,0f8h,001h,0fch	; 5904  ................
	defb 000h,0feh,000h,0ffh,000h,0ffh,000h,0e7h,000h,081h,000h,000h,018h,000h,07eh,000h	; 5914  ..............~.
	defb 0ffh,000h,08fh,077h,077h,007h,08eh,0feh,07dh,083h,07eh,000h,018h,080h,000h,0e4h	; 5924  ...ww...}.~.....
	defb 000h,0feh,000h,0feh,000h,0fch,000h,0feh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch	; 5934  ................
	defb 000h,0f8h,001h,0f0h,003h,0e0h,007h,0e0h,007h,0f0h,003h,0fdh,000h,0f8h,000h,0f0h	; 5944  ................
	defb 002h,0e0h,007h,0c0h,00bh,000h,013h,000h,00bh,000h,0b1h,095h,041h,041h,0cah,089h	; 5954  ............AA..
	defb 086h,000h,00eh,021h,078h,07eh,03fh,05eh,0c0h,00ch,00eh,0c0h,007h,0c0h,00bh,0c0h	; 5964  ...!x~?^........
	defb 00dh,0c0h,00ch,0c0h,00eh,0c0h,002h,080h,00ch,000h,01ch,0b8h,0c0h,0fch,068h,0f0h	; 5974  ..............h.
	defb 0e0h,0f0h,0f8h,0ffh,000h,0fch,000h,078h,000h,030h,002h,000h,003h,000h,086h,000h	; 5984  .......x.0......
	defb 0a6h,000h,097h,0cbh,0dch,0c8h,0c2h,04ch,003h,003h,001h,0c5h,0edh,0cch,00ch,00ch	; 5994  .......L........
	defb 00ch,004h,004h,003h,083h,081h,0c0h,0c0h,060h,050h,030h,018h,019h,047h,07eh,038h	; 59a4  ........`P0..G~8
	defb 02eh,03fh,01fh,0ffh,000h,0cfh,000h,007h,000h,007h,020h,007h,0e0h,007h,0e0h,003h	; 59b4  .?........ .....
	defb 050h,001h,0f8h,000h,0ech,000h,0fch,000h,0d4h,001h,040h,001h,078h,001h,038h,003h	; 59c4  P.........@.x.8.
	defb 080h,007h,080h,01fh,080h,03fh,000h,07fh,000h,0feh,000h,0f8h,000h,0a0h,001h,000h	; 59d4  .....?..........
	defb 007h,000h,05fh,000h,05fh,000h,02ch,000h,0a0h,003h,0d0h,007h,0e0h,00fh,040h,01fh	; 59e4  .._._.,.......@.
	defb 000h,03fh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h,03fh,000h,01fh	; 59f4  .?...?.?.....?..
	defb 080h,00fh,0c0h,0ffh,000h,0f1h,000h,080h,000h,000h,00eh,000h,07ch,001h,0f0h,003h	; 5a04  ............|...
	defb 0e0h,00fh,080h,01fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 5a14  ................
	defb 000h,0ffh,000h,080h,080h,080h,080h,080h,000h,000h,000h,044h,044h,044h,044h,0c4h	; 5a24  ...........DDDD.
	defb 0c4h,044h,044h,0c4h,0c4h,0c4h,044h,000h,044h,000h,044h,044h,080h,080h,080h,080h	; 5a34  .DD...D.D.DD....
	defb 080h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh	; 5a44  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0feh	; 5a54  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch	; 5a64  ................
	defb 000h,0f8h,000h,0f8h,000h,0f8h,001h,0f0h,001h,0e0h,003h,0e0h,003h,0e0h,001h,0c0h	; 5a74  ................
	defb 001h,0c0h,006h,0c0h,005h,0c0h,006h,0c0h,003h,0e0h,001h,0f0h,000h,0f8h,000h,0ffh	; 5a84  ................
	defb 000h,081h,000h,000h,038h,000h,04ch,000h,046h,000h,027h,000h,003h,080h,003h,0c0h	; 5a94  ....8.L.F.'.....
	defb 003h,0c0h,007h,080h,007h,000h,00fh,000h,01fh,000h,037h,000h,0fbh,000h,04fh,000h	; 5aa4  ..........7...O.
	defb 03bh,03ch,017h,01fh,01fh,03fh,03dh,077h,07eh,0f8h,0f2h,0e7h,0cfh,0dah,095h,0a8h	; 5ab4  ;<...?=w~.......
	defb 0b0h,000h,0d0h,000h,070h,002h,0b0h,002h,060h,007h,0c0h,00fh,000h,01fh,000h,0ffh	; 5ac4  ....p...`.......
	defb 000h,0ffh,000h,0f3h,000h,020h,000h,000h,000h,000h,00ch,000h,096h,000h,0d3h,000h	; 5ad4  ..... ..........
	defb 0ebh,0e1h,0e1h,0e3h,0e3h,0efh,0f7h,0f7h,0f7h,0f7h,0fbh,0bbh,0edh,0b5h,0feh,081h	; 5ae4  ................
	defb 019h,0f2h,040h,080h,0c0h,0c0h,060h,0a6h,0f2h,000h,079h,000h,03dh,000h,02eh,000h	; 5af4  ..@...`...y.=...
	defb 017h,000h,00fh,080h,001h,0c0h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh	; 5b04  ................
	defb 000h,03fh,000h,01fh,000h,00fh,000h,00fh,080h,007h,0c0h,007h,0c0h,007h,0c0h,007h	; 5b14  .?..............
	defb 0c0h,007h,0c0h,00fh,080h,00fh,080h,00fh,080h,00fh,080h,00fh,000h,01fh,000h,01fh	; 5b24  ................
	defb 000h,01fh,000h,01fh,000h,01fh,000h,00fh,000h,00fh,040h,00fh,040h,00fh,080h,00fh	; 5b34  ..........@.@...
	defb 000h,01fh,000h,01fh,000h,00fh,080h,007h,080h,003h,040h,001h,0a0h,000h,078h,000h	; 5b44  ..........@...x.
	defb 0ach,000h,0e6h,000h,0feh,000h,006h,000h,000h,080h,080h,080h,080h,080h,080h,080h	; 5b54  ................
	defb 000h,044h,044h,080h,080h,000h,0c4h,044h,080h,080h,000h,044h,044h,080h,080h,080h	; 5b64  .DD....D...DD...
	defb 000h,044h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 5b74  .D..............
	defb 000h,0ffh,000h,0feh,000h,0f0h,000h,080h,000h,000h,003h,000h,04fh,000h,03ch,000h	; 5b84  ............O.<.
	defb 001h,000h,027h,000h,01ch,080h,003h,0c0h,006h,0e0h,005h,0e0h,002h,0f0h,001h,0f8h	; 5b94  ..'.............
	defb 000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 5ba4  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,080h,06fh,0deh,035h,0e8h,0d0h,000h	; 5bb4  ..........o.5...
	defb 0d0h,000h,0c0h,006h,0a0h,007h,040h,00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh	; 5bc4  ......@.........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,0c0h,001h	; 5bd4  ................
	defb 0f0h,000h,0f0h,000h,0f8h,000h,034h,000h,0c4h,000h,068h,000h,0a6h,000h,0f2h,000h	; 5be4  ......4...h.....
	defb 079h,000h,03dh,000h,02eh,000h,017h,080h,00fh,0c0h,001h,0e0h,000h,0fch,000h,0ffh	; 5bf4  y.=.............
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,00fh,080h,007h,080h,003h	; 5c04  .......?........
	defb 040h,001h,0a0h,000h,078h,000h,0ach,000h,0e6h,000h,0feh,000h,006h,000h,000h,080h	; 5c14  @...x...........
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,044h,044h,044h,080h,080h,080h	; 5c24  ..........DDD...
	defb 080h,080h,044h,0c4h,0c4h,044h,000h,080h,080h,080h,044h,0c4h,0c4h,0c4h,044h,080h	; 5c34  ..D..D....D...D.
	defb 080h,080h,000h,044h,044h,044h,000h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 5c44  ...DDD..........
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h,0e0h,003h,0c0h	; 5c54  ................
	defb 006h,0c0h,005h,0c0h,002h,0e0h,003h,0e0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f0h	; 5c64  ................
	defb 000h,0e0h,001h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h,0f8h,000h,0fch,000h,0e0h	; 5c74  ................
	defb 000h,080h,000h,000h,006h,000h,01fh,000h,03fh,000h,0f9h,000h,0e7h,000h,0dfh,09fh	; 5c84  ........?.......
	defb 05fh,0bfh,0bfh,07fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,03fh,000h	; 5c94  _............??.
	defb 01fh,000h,01fh,000h,00fh,000h,00fh,080h,007h,0c0h,007h,0c0h,003h,0e0h,003h,0e0h	; 5ca4  ................
	defb 001h,0f0h,000h,0f8h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh	; 5cb4  ...............?
	defb 000h,01fh,000h,00fh,000h,001h,080h,000h,0c0h,000h,0e0h,000h,0e6h,000h,0f2h,0d9h	; 5cc4  ................
	defb 0ddh,0eeh,0efh,0f7h,0f1h,0f8h,0fch,0ffh,0fch,0fdh,0fdh,0fbh,0f7h,0f7h,0f7h,0efh	; 5cd4  ................
	defb 0e7h,0e3h,0e1h,0e1h,0e0h,0e0h,0f0h,000h,0f1h,000h,0f0h,000h,070h,000h,038h,001h	; 5ce4  ............p.8.
	defb 018h,001h,018h,001h,030h,003h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh	; 5cf4  ....0...........
	defb 000h,00fh,000h,007h,080h,007h,080h,003h,040h,001h,0a0h,000h,078h,000h,0ach,000h	; 5d04  ........@...x...
	defb 0e6h,000h,0feh,000h,006h,000h,080h,000h,040h,001h,080h,007h,0c0h,007h,0c0h,003h	; 5d14  ........@.......
	defb 0e0h,003h,090h,003h,080h,007h,000h,00fh,000h,01fh,000h,01fh,000h,00fh,080h,00fh	; 5d24  ................
	defb 080h,00fh,0c0h,00fh,040h,00fh,0c0h,00fh,080h,01fh,000h,03fh,000h,07fh,000h,0ffh	; 5d34  ....@......?....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,080h,000h,000h	; 5d44  ................
	defb 044h,044h,080h,044h,044h,044h,0c4h,044h,080h,044h,0c4h,0c4h,044h,044h,044h,000h	; 5d54  DD.DDD.D.D..DDD.
	defb 044h,044h,044h,044h,044h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh	; 5d64  DDDDD...........
	defb 000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh	; 5d74  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h	; 5d84  ................
	defb 001h,0f0h,001h,0f0h,003h,0f0h,003h,0f0h,001h,0e0h,001h,0e0h,006h,0e0h,005h,0e0h	; 5d94  ................
	defb 006h,0e0h,003h,0f0h,001h,0f8h,000h,0fch,000h,0ffh,000h,081h,000h,000h,038h,000h	; 5da4  ..............8.
	defb 04ch,000h,046h,000h,027h,000h,003h,080h,003h,0e0h,003h,0e0h,007h,0c0h,007h,080h	; 5db4  L.F.'...........
	defb 00fh,000h,01fh,000h,037h,000h,0fbh,000h,04fh,000h,03bh,000h,03ch,000h,017h,080h	; 5dc4  ....7...O.;.<...
	defb 01fh,000h,01fh,000h,03fh,000h,03dh,000h,077h,000h,07eh,0f8h,0f3h,0e0h,0cfh,0dbh	; 5dd4  ....?.=.w.~.....
	defb 092h,0afh,0b9h,000h,0d0h,000h,070h,000h,0b0h,000h,060h,006h,0c0h,00eh,000h,01eh	; 5de4  ......p...`.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,061h,000h,000h,000h,000h,00ch,000h,096h,000h	; 5df4  .......a........
	defb 0d3h,000h,0ebh,0e1h,0e1h,0e3h,0e3h,0efh,0f7h,0f7h,0f7h,0f7h,0fbh,0bbh,0edh,0b5h	; 5e04  ................
	defb 0feh,081h,019h,000h,0f2h,000h,0c0h,000h,080h,00ch,000h,00ch,080h,006h,0c0h,007h	; 5e14  ................
	defb 060h,003h,0e0h,003h,0a0h,001h,0f0h,001h,0d0h,001h,070h,000h,068h,000h,078h,000h	; 5e24  `.........p.h.x.
	defb 02ch,000h,03eh,000h,017h,080h,01bh,080h,00eh,0c0h,004h,0c0h,00fh,080h,008h,080h	; 5e34  ,.>.............
	defb 015h,0c0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh	; 5e44  .............?..
	defb 000h,00fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,080h,01fh	; 5e54  ................
	defb 080h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh	; 5e64  .......?.?.?.?..
	defb 000h,00fh,000h,00fh,040h,00fh,040h,00fh,080h,01fh,000h,03fh,000h,07fh,000h,0ffh	; 5e74  ....@.@....?....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,00fh,000h,00fh,040h,003h	; 5e84  ..............@.
	defb 040h,001h,040h,001h,0d8h,001h,0a0h,003h,0c0h,00fh,080h,00fh,080h,00fh,0c0h,00fh	; 5e94  @.@.............
	defb 040h,01fh,000h,080h,080h,080h,080h,047h,080h,000h,000h,006h,006h,080h,006h,086h	; 5ea4  @......G........
	defb 086h,046h,080h,086h,0c6h,0c6h,0c6h,080h,086h,0c6h,0c6h,047h,080h,046h,046h,047h	; 5eb4  .F.........G.FFG
	defb 080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0f8h,000h	; 5ec4  ................
	defb 080h,000h,000h,007h,000h,07fh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5ed4  ................
	defb 0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h	; 5ee4  ................
	defb 0f8h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,001h,0f0h,002h,0e0h,001h,0e0h,002h	; 5ef4  ................
	defb 0e0h,005h,0c0h,003h,0c0h,003h,0c0h,005h,080h,00ch,080h,00eh,000h,017h,000h,035h	; 5f04  ...............5
	defb 000h,0fah,000h,0fch,000h,0e0h,0fch,000h,0f0h,000h,0e0h,000h,0c0h,000h,080h,004h	; 5f14  ................
	defb 000h,00ah,000h,014h,000h,00bh,027h,053h,029h,05dh,0beh,05eh,0bfh,05fh,0efh,067h	; 5f24  ......'S)].^._.g
	defb 0f3h,07bh,03dh,09eh,0dbh,0eeh,000h,0b1h,000h,0f7h,000h,0efh,000h,055h,000h,082h	; 5f34  .{=..........U..
	defb 000h,000h,000h,000h,038h,001h,000h,008h,055h,0a8h,05ch,0feh,076h,03fh,0b0h,0c7h	; 5f44  ....8...U.\.v?..
	defb 0d8h,0b7h,0afh,06eh,06dh,06dh,066h,0a7h,0b3h,058h,0c7h,0b8h,066h,0fbh,0fdh,0feh	; 5f54  ...nmmf..X..f...
	defb 0feh,0ffh,0beh,07ch,0fbh,0ffh,000h,0a6h,04dh,0edh,0f7h,076h,077h,05bh,03bh,0c7h	; 5f64  ...|....M..vw[;.
	defb 037h,0d9h,0d8h,0ech,06ch,06ch,0edh,0e9h,0dbh,037h,0c7h,01ah,00fh,018h,000h,018h	; 5f74  7...ll...7......
	defb 001h,080h,003h,080h,003h,040h,001h,080h,001h,040h,000h,0f4h,000h,0fah,07fh,000h	; 5f84  .....@...@......
	defb 03fh,000h,01fh,000h,00fh,000h,00fh,080h,007h,0c0h,003h,060h,001h,030h,000h,048h	; 5f94  ?..........`.0.H
	defb 000h,0fch,000h,0feh,000h,0fah,000h,014h,000h,000h,001h,040h,003h,0c0h,007h,0c0h	; 5fa4  ...........@....
	defb 007h,0c0h,007h,080h,00fh,080h,00fh,000h,01fh,000h,01fh,000h,03fh,000h,080h,080h	; 5fb4  ............?...
	defb 080h,000h,047h,080h,000h,006h,006h,000h,006h,086h,086h,046h,000h,086h,0c6h,0c6h	; 5fc4  ..G........F....
	defb 0c6h,047h,0c6h,0c6h,0c6h,046h,047h,046h,046h,046h,080h,080h,080h,080h,080h,080h	; 5fd4  .G...FGFFF......
	defb 080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0f8h,000h,0f0h,000h,0e0h	; 5fe4  ................
	defb 003h,0c0h,007h,080h,00eh,080h,018h,080h,000h,0c1h,000h,0e7h,000h,0ffh,000h,0ffh	; 5ff4  ................
	defb 000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h	; 6004  ................
	defb 000h,0f8h,000h,0f0h,001h,0f0h,002h,0f0h,001h,0e0h,002h,0e0h,005h,0e0h,003h,0e0h	; 6014  ................
	defb 003h,0c0h,005h,080h,00ch,080h,00eh,000h,017h,000h,035h,000h,07ah,000h,0fch,000h	; 6024  ..........5.z...
	defb 0e0h,001h,080h,00fh,000h,01fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6034  ................
	defb 000h,0ffh,000h,0fch,000h,0e0h,000h,0c0h,000h,080h,004h,080h,00ah,000h,014h,000h	; 6044  ................
	defb 00bh,027h,053h,029h,05dh,0beh,05eh,0bfh,05fh,0efh,067h,0f3h,07bh,03dh,09eh,0dbh	; 6054  .'S)].^._.g.{=..
	defb 0eeh,000h,0b1h,000h,0f7h,000h,0efh,000h,055h,000h,082h,000h,000h,000h,000h,070h	; 6064  ........U......p
	defb 001h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6074  ................
	defb 000h,000h,008h,055h,0a8h,05ch,0feh,076h,03fh,0b0h,0c7h,0d8h,0b7h,0afh,06eh,06dh	; 6084  ...U.\.v?.....nm
	defb 06dh,066h,0a7h,0b3h,058h,0c7h,0b8h,066h,0fbh,0fdh,0feh,0feh,0ffh,0beh,07dh,0fbh	; 6094  mf..X..f......}.
	defb 0fch,000h,03fh,000h,007h,080h,000h,0f0h,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh	; 60a4  ..?.............
	defb 000h,000h,0a6h,04dh,0edh,0f7h,076h,077h,05bh,03bh,0c7h,037h,0d9h,0d8h,0ech,06ch	; 60b4  ...M..vw[;.7...l
	defb 06ch,0ech,0e8h,0d9h,037h,0c7h,01bh,00eh,03ah,000h,000h,001h,080h,007h,080h,007h	; 60c4  l...7...:.......
	defb 040h,00fh,080h,007h,000h,001h,080h,000h,0f0h,000h,01ch,001h,0e0h,001h,0f8h,000h	; 60d4  @...............
	defb 01ch,000h,000h,0c1h,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,01fh	; 60e4  ...........?....
	defb 000h,00fh,080h,007h,0c0h,003h,060h,001h,030h,000h,048h,000h,0fch,000h,0feh,000h	; 60f4  ......`.0.H.....
	defb 0fah,000h,014h,000h,000h,001h,000h,007h,000h,003h,000h,001h,070h,001h,0e0h,003h	; 6104  ............p...
	defb 0c0h,007h,080h,01fh,000h,03fh,000h,07fh,000h,080h,080h,080h,047h,080h,000h,047h	; 6114  .....?......G..G
	defb 006h,046h,080h,006h,086h,086h,046h,000h,086h,0c6h,0c6h,0c6h,047h,0c6h,0c6h,046h	; 6124  .F....F.....G..F
	defb 000h,047h,046h,046h,046h,000h,000h,080h,080h,080h,080h,080h,083h,000h,000h,020h	; 6134  .GFFF.......... 
	defb 000h,038h,080h,01eh,0c0h,00fh,0c0h,007h,0e0h,001h,0f0h,000h,0ffh,000h,0ffh,000h	; 6144  .8..............
	defb 0ffh,000h,0feh,000h,0f8h,000h,0f0h,000h,0e0h,000h,0e0h,005h,0c0h,003h,080h,005h	; 6154  ................
	defb 080h,00fh,0c0h,00fh,0c0h,004h,0e0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0f0h,001h	; 6164  ................
	defb 0f0h,002h,0e0h,001h,0e0h,002h,0c0h,005h,0c0h,003h,080h,003h,080h,005h,000h,00ch	; 6174  ................
	defb 000h,00fh,000h,037h,000h,0f5h,000h,0fah,000h,0e0h,000h,000h,0fch,000h,0c0h,000h	; 6184  ...7............
	defb 000h,000h,000h,002h,000h,024h,000h,04ah,000h,0c4h,000h,08bh,025h,093h,0a9h,05ch	; 6194  .....$.J....%..\
	defb 02eh,05fh,0bfh,05fh,0efh,067h,0f3h,078h,03eh,09fh,0dfh,0eeh,000h,0f3h,000h,0f8h	; 61a4  ._._.g.x>.......
	defb 000h,06bh,000h,0b5h,000h,0c2h,000h,000h,038h,000h,0f8h,000h,0f8h,000h,0f0h,001h	; 61b4  .k......8.......
	defb 0f0h,003h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,028h,055h,0a8h	; 61c4  .............(U.
	defb 05ch,0beh,07eh,03fh,09dh,0cfh,0eeh,0f5h,079h,06ch,09ch,0cah,0f2h,0fbh,0fah,0d8h	; 61d4  \.~?....yl......
	defb 070h,090h,0e8h,0dch,0beh,07eh,0ffh,0ffh,0bfh,05fh,06fh,0efh,000h,0efh,000h,0efh	; 61e4  p....~..._o.....
	defb 000h,0f0h,000h,0feh,000h,01fh,000h,007h,0e0h,000h,0f8h,000h,000h,0a6h,04dh,0edh	; 61f4  ..............M.
	defb 0f7h,077h,077h,05bh,070h,00fh,0b0h,06fh,05fh,0ddh,0dah,0dah,000h,0cdh,000h,04fh	; 6204  .ww[p..o_......O
	defb 000h,067h,000h,030h,000h,00fh,000h,000h,040h,000h,070h,000h,03fh,000h,03fh,000h	; 6214  .g.0....@.p.?.?.
	defb 03fh,000h,03fh,000h,01fh,000h,01fh,000h,000h,000h,000h,080h,000h,0ffh,000h,0ffh	; 6224  ?.?.............
	defb 000h,000h,000h,000h,003h,0c0h,001h,0f8h,001h,07ch,003h,000h,07fh,000h,03fh,000h	; 6234  .........|....?.
	defb 01fh,000h,01fh,000h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h,007h,060h,003h,080h	; 6244  .............`..
	defb 003h,060h,003h,0b0h,001h,0b0h,001h,0d8h,001h,0d8h,001h,0d8h,001h,0d8h,001h,0d0h	; 6254  .`..............
	defb 003h,0b0h,003h,060h,007h,080h,00fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6264  ...`....?.......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,00fh,080h,00fh,0c0h	; 6274  ........?.......
	defb 01fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h	; 6284  ..?.............
	defb 080h,080h,000h,006h,046h,047h,006h,086h,086h,046h,000h,086h,0c6h,0c6h,0c6h,047h	; 6294  ....FG...F.....G
	defb 0c6h,0c6h,046h,047h,047h,046h,046h,047h,000h,000h,080h,080h,047h,000h,080h,0ffh	; 62a4  ..FGGFFG....G...
	defb 000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,001h,0f8h	; 62b4  ................
	defb 000h,0f0h,001h,0f0h,002h,0f0h,001h,0e0h,002h,0e0h,005h,0e0h,003h,0e0h,003h,0c0h	; 62c4  ................
	defb 005h,0c0h,00ch,080h,00eh,080h,017h,000h,015h,000h,039h,000h,03eh,000h,03ch,000h	; 62d4  ..........9.>.<.
	defb 038h,000h,018h,080h,01ch,080h,00eh,0c0h,003h,0f0h,000h,0fch,000h,0ffh,000h,0ffh	; 62e4  8...............
	defb 000h,0fch,000h,0f0h,000h,0e0h,000h,0c0h,004h,080h,00ah,080h,014h,000h,00bh,020h	; 62f4  ............... 
	defb 047h,018h,037h,0afh,06eh,06dh,06dh,066h,027h,0b3h,058h,027h,098h,0dbh,0eeh,000h	; 6304  G.7.nmmf'.X'....
	defb 0b1h,000h,0f7h,000h,0efh,000h,055h,000h,082h,000h,000h,000h,000h,070h,003h,0f0h	; 6314  ......U......p..
	defb 001h,0f8h,000h,07eh,000h,03fh,000h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h,000h	; 6324  ...~.?...?......
	defb 008h,055h,0a8h,04ch,0feh,079h,027h,01fh,0cfh,034h,0d9h,0d9h,0edh,06dh,06dh,0edh	; 6334  .U.L.y'..4...mm.
	defb 0ebh,0dah,034h,0c8h,018h,066h,0fbh,0fdh,0feh,0feh,0ffh,0beh,07dh,0fbh,0f0h,000h	; 6344  ..4..f......}...
	defb 0f8h,000h,07ch,000h,01eh,000h,007h,0c0h,001h,0f8h,000h,0feh,000h,0ffh,000h,000h	; 6354  ..|.............
	defb 099h,055h,0d5h,0dfh,06bh,01dh,0fch,0fdh,0ffh,0f7h,0f9h,0ech,0ech,0dch,0dch,000h	; 6364  .U..k...........
	defb 08ch,000h,00eh,000h,006h,040h,007h,060h,001h,070h,000h,03ch,000h,01fh,000h,01fh	; 6374  .....@.`.p.<....
	defb 080h,00fh,080h,00fh,0c0h,00fh,040h,007h,080h,000h,0c0h,000h,0f0h,000h,07eh,000h	; 6384  ......@.......~.
	defb 00fh,000h,000h,000h,000h,007h,080h,003h,0e0h,003h,070h,007h,000h,0ffh,000h,01fh	; 6394  ..........p.....
	defb 000h,00fh,080h,007h,040h,007h,040h,007h,0c0h,007h,0c0h,003h,0e0h,003h,0e0h,001h	; 63a4  ....@.@.........
	defb 030h,001h,0f8h,000h,0f8h,000h,0ech,000h,050h,001h,000h,003h,000h,03fh,000h,03fh	; 63b4  0.......P....?.?
	defb 000h,011h,000h,000h,000h,000h,084h,000h,0e4h,000h,077h,000h,02fh,000h,008h,080h	; 63c4  ..........w./...
	defb 000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh	; 63d4  .............?.?
	defb 000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 63e4  .?..............
	defb 000h,0ffh,000h,0ffh,000h,03fh,000h,007h,000h,001h,080h,000h,0f0h,000h,07eh,000h	; 63f4  .....?........~.
	defb 000h,001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h	; 6404  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 6414  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 6424  ................
	defb 000h,046h,0c6h,080h,080h,080h,046h,0c6h,046h,080h,080h,080h,0c6h,0c6h,046h,080h	; 6434  .F....F.F.....F.
	defb 080h,080h,046h,0c6h,0c7h,080h,080h,080h,000h,0c7h,047h,080h,080h,080h,000h,047h	; 6444  ..F.......G....G
	defb 047h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 6454  G...............
	defb 000h,0f8h,000h,0f0h,001h,0e0h,003h,0c0h,007h,0c0h,001h,080h,00eh,080h,01eh,080h	; 6464  ................
	defb 00ch,011h,03dh,03ch,009h,032h,07bh,07ah,075h,0ffh,000h,0f8h,000h,0f0h,000h,0e0h	; 6474  ..=<.2{zu.......
	defb 002h,080h,005h,000h,002h,000h,031h,000h,078h,0f1h,024h,0cah,0dch,029h,053h,0a1h	; 6484  ......1.x.$..)S.
	defb 0c6h,000h,0afh,000h,047h,000h,09ah,000h,05ch,000h,00dh,000h,070h,000h,078h,001h	; 6494  ....G...\...p.x.
	defb 030h,000h,003h,07fh,0bdh,094h,0ceh,07fh,0ffh,07fh,0bfh,05fh,03fh,05fh,027h,052h	; 64a4  0.........._?_'R
	defb 012h,000h,05ah,000h,025h,000h,05fh,000h,0aah,000h,054h,000h,001h,000h,002h,0f8h	; 64b4  ..Z.%._...T.....
	defb 003h,007h,000h,003h,0c0h,001h,0f0h,000h,0f8h,000h,0ach,000h,066h,000h,0f2h,000h	; 64c4  ............f...
	defb 0fdh,0fbh,0f6h,0f6h,0f6h,0f8h,035h,09ah,094h,0d5h,02bh,0cbh,014h,02fh,05fh,0ffh	; 64d4  ......5...+../_.
	defb 0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,007h,000h,001h,000h,000h	; 64e4  ................
	defb 050h,03ch,05fh,0bfh,05fh,0bch,063h,096h,036h,000h,0b1h,000h,04fh,000h,07fh,000h	; 64f4  P<_._.c.6...O...
	defb 0fbh,000h,0fdh,000h,0f0h,000h,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6504  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,01fh,000h,00fh,000h,007h,0c0h,003h	; 6514  ................
	defb 0e0h,001h,0f0h,000h,078h,000h,0fch,000h,0fch,000h,0d6h,000h,0feh,000h,0feh,000h	; 6524  ....x...........
	defb 0fch,000h,0b0h,001h,000h,007h,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,080h	; 6534  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 6544  ................
	defb 080h,080h,080h,046h,046h,080h,080h,080h,046h,0c6h,046h,046h,046h,080h,046h,0c6h	; 6554  ...FF...F.FFF.F.
	defb 0c6h,0c6h,0c6h,080h,046h,046h,0c6h,0c6h,047h,080h,007h,0c7h,0c7h,047h,047h,080h	; 6564  ....FF..G....GG.
	defb 007h,047h,047h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0c0h	; 6574  .GG.............
	defb 000h,080h,000h,000h,01fh,000h,027h,000h,02dh,000h,009h,080h,008h,0c0h,004h,0e0h	; 6584  ......'.-.......
	defb 000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6594  ................
	defb 000h,0ffh,000h,0ffh,000h,0e0h,000h,0c0h,000h,080h,00fh,017h,025h,02ah,008h,0c0h	; 65a4  ............%*..
	defb 0f0h,03ch,00fh,000h,083h,000h,005h,040h,007h,0c0h,00fh,0c0h,005h,0c0h,00ah,0c0h	; 65b4  .<.....@........
	defb 000h,080h,00ah,080h,01dh,080h,01dh,080h,01dh,000h,002h,000h,037h,000h,07ah,000h	; 65c4  ............7.z.
	defb 079h,000h,032h,000h,007h,000h,072h,000h,07bh,000h,03ah,000h,045h,000h,07ah,000h	; 65d4  y.2...r.{.:.E.z.
	defb 079h,080h,032h,0ffh,000h,0fch,000h,0f8h,000h,0f8h,001h,0f0h,000h,070h,002h,030h	; 65e4  y.2..........p.0
	defb 001h,000h,003h,086h,0c7h,0ebh,075h,07ah,0ddh,0edh,033h,0dfh,0dfh,03fh,0ffh,07fh	; 65f4  ......uz..3..?..
	defb 0afh,056h,089h,045h,0aah,052h,0a5h,05eh,09fh,042h,09ch,05eh,084h,038h,0bch,044h	; 6604  .V.E.R.^.B.^.8.D
	defb 0b8h,03ch,09ch,01fh,000h,00fh,000h,007h,040h,007h,020h,007h,0a0h,007h,0c0h,00fh	; 6614  .<......@. .....
	defb 080h,01eh,000h,03ch,000h,000h,000h,000h,081h,000h,0b3h,000h,055h,000h,0d2h,000h	; 6624  ...<........U...
	defb 0e9h,000h,0f4h,0f9h,0f4h,0fah,0cch,0a6h,0b2h,05bh,026h,09dh,0d4h,029h,050h,0a9h	; 6634  .........[&..)P.
	defb 010h,001h,000h,03ch,000h,07eh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6644  ...<.~..........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,0c0h,000h,000h	; 6654  ................
	defb 003h,000h,01eh,07fh,0fch,0feh,0cch,0b6h,09bh,0abh,0b7h,0dah,0a6h,0b7h,04fh,077h	; 6664  ..............Ow
	defb 0b6h,04eh,0fch,000h,07ch,000h,0f8h,001h,078h,001h,0f8h,001h,070h,003h,0f0h,003h	; 6674  .N..|...x...p...
	defb 070h,003h,0a0h,007h,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6684  p...............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,007h,000h,003h,000h,001h	; 6694  ................
	defb 0c0h,001h,008h,001h,0a8h,001h,028h,001h,0a8h,001h,0b8h,001h,0f0h,003h,0f0h,003h	; 66a4  ......(.........
	defb 080h,007h,060h,007h,0c0h,00fh,0c0h,00fh,000h,01fh,080h,01fh,000h,03fh,000h,07fh	; 66b4  ..`..........?..
	defb 000h,07fh,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 66c4  ................
	defb 080h,080h,080h,080h,080h,080h,080h,046h,046h,046h,046h,047h,047h,046h,046h,046h	; 66d4  .......FFFFGGFFF
	defb 046h,047h,0c7h,0c6h,0c6h,046h,046h,047h,0c7h,0c6h,0c6h,0c6h,0c6h,047h,047h,046h	; 66e4  FG...FFG.....GGF
	defb 046h,046h,046h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 66f4  FFF.............
	defb 080h,080h,080h,080h,080h,0fch,000h,0f8h,000h,0f8h,001h,0fch,000h,0feh,000h,0e0h	; 6704  ................
	defb 000h,0c0h,000h,080h,00ch,080h,013h,080h,007h,0c0h,009h,0c0h,00ah,0c0h,002h,0e0h	; 6714  ................
	defb 000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,000h,000h,000h	; 6724  ................
	defb 039h,000h,04fh,000h,00fh,000h,014h,000h,028h,000h,048h,000h,044h,000h,000h,091h	; 6734  9.O.....(.H.D...
	defb 000h,0ffh,000h,0ffh,000h,0c0h,000h,080h,00fh,080h,000h,080h,007h,080h,010h,080h	; 6744  ................
	defb 015h,080h,014h,080h,01dh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h,0e0h,007h,0e0h	; 6754  ................
	defb 003h,0f0h,001h,038h,000h,00ch,000h,006h,080h,000h,060h,000h,0b0h,000h,039h,000h	; 6764  ...8......`...9.
	defb 02fh,000h,006h,000h,000h,000h,000h,000h,080h,000h,0c0h,000h,0e1h,000h,073h,000h	; 6774  /.............s.
	defb 03fh,000h,00ch,080h,000h,0e0h,000h,0c0h,000h,000h,007h,000h,01fh,000h,07fh,000h	; 6784  ?...............
	defb 0fch,000h,0e0h,001h,000h,00fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6794  ................
	defb 000h,0ffh,000h,0ffh,000h,00fh,000h,001h,080h,000h,0e0h,000h,0e8h,000h,06eh,000h	; 67a4  ..............n.
	defb 0f6h,000h,039h,000h,07fh,0cbh,0b4h,06dh,05bh,084h,0ffh,0d4h,0a0h,042h,00dh,016h	; 67b4  ..9....m[....B..
	defb 03bh,0f7h,0cfh,023h,05dh,03dh,07bh,0e7h,0c9h,096h,02eh,01dh,038h,000h,070h,000h	; 67c4  ;..#]={.....8.p.
	defb 0eeh,000h,0deh,000h,088h,000h,004h,000h,00eh,000h,01eh,080h,01dh,080h,008h,0c0h	; 67d4  ................
	defb 006h,0c0h,00fh,0c0h,00fh,0c0h,008h,0c0h,007h,0c0h,00fh,0c0h,00eh,0ffh,000h,0ffh	; 67e4  ................
	defb 000h,07fh,000h,03fh,000h,00fh,000h,003h,080h,000h,0c0h,000h,0f0h,0fch,09fh,06fh	; 67f4  ...?...........o
	defb 06fh,0dfh,02ah,015h,000h,0aah,05fh,0ffh,0f8h,0f6h,0f7h,0f8h,0ffh,0f8h,0f6h,0f7h	; 6804  o.*..._.........
	defb 0f8h,0ffh,0aah,050h,007h,0afh,05fh,0a9h,0d6h,0afh,04fh,0a0h,057h,0e7h,050h,027h	; 6814  ...P.._...O.W.P'
	defb 053h,0e8h,057h,027h,053h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6824  S.W'S...........
	defb 000h,07fh,000h,00fh,000h,007h,000h,003h,080h,001h,0f0h,001h,0f8h,001h,0f0h,001h	; 6834  ................
	defb 0a8h,001h,050h,003h,000h,007h,080h,007h,0c0h,007h,0e0h,003h,060h,003h,030h,003h	; 6844  ..P.........`.0.
	defb 0b0h,003h,070h,003h,0f0h,003h,070h,003h,020h,007h,0a0h,007h,060h,007h,0e0h,007h	; 6854  ..p...p. ...`...
	defb 0e0h,007h,040h,00fh,000h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,01fh,000h,01fh	; 6864  ..@........?....
	defb 080h,01fh,000h,01fh,000h,01fh,080h,01fh,000h,01fh,080h,01fh,080h,01fh,000h,01fh	; 6874  ................
	defb 080h,01fh,080h,03fh,000h,080h,080h,080h,046h,046h,080h,080h,000h,047h,0c7h,047h	; 6884  ...?....FF...G.G
	defb 080h,080h,047h,0c7h,0c6h,046h,080h,080h,047h,0c7h,0c6h,046h,080h,080h,047h,0c6h	; 6894  ..G..F..G..F..G.
	defb 0c6h,046h,046h,080h,080h,047h,0c6h,0c6h,0c6h,080h,080h,047h,047h,047h,046h,080h	; 68a4  .FF..G.....GGGF.
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 68b4  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,03ch,000h,04fh,000h,033h,000h	; 68c4  ..........<.O.3.
	defb 045h,000h,048h,000h,008h,081h,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 68d4  E.H.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 68e4  ................
	defb 000h,0ffh,000h,0fch,000h,0f0h,000h,0e0h,001h,0c0h,006h,080h,00fh,000h,01fh,000h	; 68f4  ................
	defb 03ah,000h,024h,000h,009h,080h,000h,012h,00ah,007h,0c0h,0e0h,078h,03ch,00fh,080h	; 6904  :.$.........x<..
	defb 007h,0e0h,003h,0f0h,001h,0f8h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh	; 6914  ................
	defb 000h,0ffh,000h,0ffh,000h,0fch,000h,0c0h,000h,000h,001h,000h,01fh,000h,06fh,0eeh	; 6924  ..............o.
	defb 05dh,031h,0eeh,0f7h,098h,03eh,05dh,0bah,0f5h,0a3h,044h,01fh,0b8h,0e1h,007h,000h	; 6934  ]1...>]...D.....
	defb 088h,000h,0c7h,000h,0ffh,000h,0feh,000h,030h,000h,000h,087h,000h,0ffh,000h,0f8h	; 6944  ........0.......
	defb 000h,0e0h,000h,080h,003h,000h,00fh,000h,03fh,000h,0ffh,000h,0cfh,000h,037h,0dbh	; 6954  ........?.....7.
	defb 066h,098h,0a2h,055h,0abh,05fh,03fh,0f9h,0f2h,0e6h,0edh,072h,09ch,0cdh,01eh,000h	; 6964  f..U._?....r....
	defb 0e6h,000h,0f5h,000h,0c6h,000h,000h,010h,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh	; 6974  ...............?
	defb 000h,01fh,000h,00fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,001h,080h,000h	; 6984  ................
	defb 00ch,03ch,0c4h,0b5h,0ebh,0f5h,0fah,0f5h,0fah,0fdh,03ah,054h,0d3h,0a3h,045h,000h	; 6994  .<........:T..E.
	defb 0aah,000h,015h,000h,04eh,000h,055h,000h,031h,000h,00ah,080h,00dh,0c0h,006h,0e0h	; 69a4  ....N.U.1.......
	defb 000h,0f0h,001h,0f8h,001h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0ffh	; 69b4  ................
	defb 000h,01fh,000h,00ch,000h,008h,0c0h,000h,0c0h,000h,0c2h,000h,087h,000h,08fh,01fh	; 69c4  ................
	defb 0bch,039h,050h,0e0h,0f0h,0f0h,0c8h,03ch,07ch,0bch,0d2h,0a7h,057h,04bh,014h,0d9h	; 69d4  .9P....<|...WK..
	defb 0d5h,08ah,065h,0f6h,0c5h,032h,0f5h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh	; 69e4  ..e..2.........?
	defb 000h,03fh,000h,01fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,0c0h,007h,0c0h,007h	; 69f4  .?..............
	defb 060h,003h,060h,003h,030h,001h,010h,000h,068h,000h,014h,000h,064h,000h,008h,001h	; 6a04  `.`.0...h...d...
	defb 000h,003h,080h,00fh,080h,007h,040h,007h,0e0h,007h,0e0h,003h,0e0h,001h,010h,001h	; 6a14  ......@.........
	defb 078h,001h,078h,001h,0b8h,003h,000h,080h,080h,080h,080h,080h,080h,080h,047h,047h	; 6a24  x.x...........GG
	defb 047h,047h,047h,080h,047h,0c7h,0c6h,0c6h,047h,080h,047h,0c7h,0c6h,046h,046h,080h	; 6a34  GGG.G...G.G..FF.
	defb 047h,046h,0c6h,0c6h,046h,080h,080h,047h,046h,0c6h,0c6h,080h,080h,080h,080h,047h	; 6a44  GF..F..GF......G
	defb 046h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 6a54  F...............
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6a64  ................
	defb 000h,0ffh,000h,0ffh,000h,0fch,000h,0f0h,000h,0e0h,001h,0c0h,006h,080h,00fh,000h	; 6a74  ................
	defb 01fh,000h,03ah,000h,024h,000h,009h,000h,000h,080h,012h,080h,00ah,0c0h,007h,0e0h	; 6a84  ..:.$...........
	defb 000h,0f0h,000h,0f0h,000h,0e0h,000h,0c0h,006h,0c0h,009h,0c0h,002h,0e0h,002h,0f0h	; 6a94  ................
	defb 000h,0f8h,000h,0fch,000h,0f8h,000h,0f0h,001h,0e0h,003h,0e0h,005h,0e0h,004h,0e0h	; 6aa4  ................
	defb 000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch	; 6ab4  ................
	defb 000h,0c0h,000h,000h,001h,000h,01fh,000h,06fh,0eeh,05dh,031h,0eeh,0f7h,098h,03eh	; 6ac4  ........o.]1...>
	defb 05dh,0bah,0f4h,0aah,057h,007h,006h,006h,00dh,0fch,0e0h,081h,041h,003h,01fh,07ch	; 6ad4  ]...W.......A..|
	defb 0e0h,001h,040h,006h,020h,00ch,080h,018h,000h,030h,001h,0f0h,002h,0f0h,000h,0f8h	; 6ae4  ..@. ....0......
	defb 000h,0f8h,000h,0e0h,000h,080h,003h,000h,00fh,000h,03fh,000h,0ffh,000h,0cfh,000h	; 6af4  ..........?.....
	defb 037h,0dbh,066h,098h,0a2h,055h,0abh,05eh,03eh,0ffh,0ffh,07fh,05fh,02fh,077h,077h	; 6b04  7.f..U.^>..._/ww
	defb 06fh,000h,0ech,000h,0cbh,000h,0dbh,000h,09ch,000h,086h,000h,081h,010h,000h,030h	; 6b14  o..............0
	defb 000h,0c0h,001h,000h,007h,000h,01fh,000h,0fch,000h,028h,001h,048h,000h,088h,000h	; 6b24  ..........(.H...
	defb 084h,03fh,000h,01fh,000h,00fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh	; 6b34  .?..............
	defb 080h,01fh,000h,007h,000h,001h,000h,000h,0f0h,000h,09ch,000h,02ah,000h,06dh,000h	; 6b44  ............*.m.
	defb 0d2h,025h,0cch,0d9h,0e6h,0e8h,0d2h,0a6h,0c5h,02ah,085h,0e6h,078h,09eh,047h,01fh	; 6b54  .%.......*..x.G.
	defb 07eh,000h,0f8h,000h,0e1h,000h,001h,008h,000h,07ch,000h,0fch,000h,0fch,000h,0fch	; 6b64  ~........|......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,00fh	; 6b74  ...........?....
	defb 080h,007h,040h,007h,080h,00fh,000h,007h,040h,003h,0e0h,001h,0f0h,001h,0e0h,000h	; 6b84  ..@.....@.......
	defb 058h,0bch,05ch,0ach,0d2h,027h,0d7h,08bh,014h,0d9h,0d5h,08ah,065h,0f6h,0c5h,032h	; 6b94  X.\..'......e..2
	defb 0f5h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,01fh,080h,00fh,080h,007h	; 6ba4  .......?........
	defb 040h,007h,0e0h,007h,0e0h,003h,0e0h,001h,010h,001h,078h,001h,078h,001h,0b8h,001h	; 6bb4  @.........x.x...
	defb 000h,080h,047h,047h,080h,0c7h,0c7h,080h,0c7h,0c7h,080h,0c7h,0c7h,080h,0c7h,0c7h	; 6bc4  ..GG............
	defb 080h,0c7h,0c7h,080h,0c7h,0c7h,080h,0c7h,0c7h,080h,047h,047h,0f8h,000h,0f0h,007h	; 6bd4  ..........GG....
	defb 0e0h,00ah,0e0h,00dh,0e0h,00eh,0e0h,00fh,0e0h,00fh,0c0h,01fh,0c0h,01fh,0c0h,01fh	; 6be4  ................
	defb 0c0h,01fh,0e0h,00fh,0f0h,007h,0f8h,003h,0fch,001h,0feh,000h,000h,0ffh,0aah,055h	; 6bf4  ...............U
	defb 0bfh,055h,0aah,0bfh,080h,0bfh,0bfh,0bfh,07fh,07fh,07fh,07fh,000h,0ffh,0aah,055h	; 6c04  .U.............U
	defb 0ffh,055h,0aah,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0aah,055h	; 6c14  .U.............U
	defb 0ffh,055h,0aah,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0fah,000h,0ffh,0aah,055h	; 6c24  .U.............U
	defb 0ffh,055h,0aah,0ffh,000h,0ffh,0ffh,0f7h,0dfh,0bfh,07fh,0ffh,000h,0ffh,0aah,055h	; 6c34  .U.............U
	defb 0ffh,055h,0aah,0ffh,000h,0ffh,07fh,0f7h,0fdh,0feh,0ffh,0ffh,000h,0ffh,0aah,055h	; 6c44  .U.............U
	defb 0ffh,055h,0aah,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0bfh,05fh,0afh,000h,0ffh,0aah,055h	; 6c54  .U........_....U
	defb 0ffh,055h,0aah,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,07fh,000h	; 6c64  .U..............
	defb 03fh,080h,01fh,040h,00fh,0a0h,007h,050h,003h,0a8h,003h,0f8h,003h,000h,001h,0fch	; 6c74  ?..@...P........
	defb 001h,0fch,001h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0feh,080h,047h,047h,047h	; 6c84  .............GGG
	defb 0c7h,0c7h,047h,0c7h,0c7h,047h,0c7h,0c7h,047h,0c7h,0c7h,047h,0c7h,0c7h,047h,0c7h	; 6c94  ..G..G..G..G..G.
	defb 0c7h,080h,0c7h,0c7h,080h,047h,047h,0f8h,000h,0f0h,007h,0e0h,00ah,0e0h,00dh,0e0h	; 6ca4  .....GG.........
	defb 00eh,0e0h,00fh,0e0h,00fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0c0h,01fh,0e0h,00fh,0f0h	; 6cb4  ................
	defb 007h,0f8h,003h,0fch,001h,0feh,000h,0ffh,000h,0ffh,000h,0e0h,000h,0c0h,000h,080h	; 6cc4  ................
	defb 01dh,000h,036h,000h,07fh,000h,07fh,07fh,03eh,01eh,080h,0c0h,055h,0aah,0ffh,080h	; 6cd4  ..6.....>...U...
	defb 0bfh,0bfh,0bfh,07fh,07fh,07fh,07fh,0ffh,000h,0ffh,000h,070h,000h,020h,000h,000h	; 6ce4  ...........p. ..
	defb 08fh,000h,09fh,000h,03fh,000h,0beh,070h,06eh,05ch,0ddh,01eh,00eh,080h,0ffh,000h	; 6cf4  ....?..pn\......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,078h,000h,000h	; 6d04  .............x..
	defb 000h,000h,087h,000h,0efh,000h,0f7h,0a5h,052h,004h,0eeh,0eeh,004h,000h,0ffh,000h	; 6d14  ........R.......
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0fah,0fch,000h,0f8h,001h,0f0h,003h,060h,005h,000h	; 6d24  .............`..
	defb 00eh,000h,09eh,000h,0cch,000h,0c0h,05dh,0beh,001h,0f6h,0f7h,006h,000h,0ffh,000h	; 6d34  .......]........
	defb 0ffh,0ffh,0f7h,0dfh,0bfh,07fh,0ffh,01fh,000h,00fh,0c0h,007h,0e0h,007h,0c0h,003h	; 6d44  ................
	defb 030h,001h,078h,001h,008h,000h,0e4h,0f0h,0e7h,01fh,000h,000h,055h,0aah,0ffh,000h	; 6d54  0.x.........U...
	defb 0ffh,07fh,0f7h,0fdh,0feh,0ffh,0ffh,0ffh,000h,0ffh,000h,0f3h,000h,0e1h,000h,0c0h	; 6d64  ................
	defb 00ch,0c0h,00eh,080h,01eh,000h,01eh,00ch,0dch,0dch,000h,001h,055h,0aah,0ffh,000h	; 6d74  ............U...
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,05fh,0afh,000h,0ffh,0aah,055h,0ffh,055h,0aah,0ffh,000h	; 6d84  ....._....U.U...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,07fh,000h,03fh,080h,01fh,040h,00fh	; 6d94  ...........?..@.
	defb 0a0h,007h,050h,003h,0a8h,003h,0f8h,003h,000h,001h,0fch,001h,0fch,001h,0fch,000h	; 6da4  ..P.............
	defb 0feh,000h,0feh,000h,0feh,000h,0feh,032h,087h,0b9h,021h,000h,080h,011h,000h,000h	; 6db4  .......2..!.....
	defb 004h,000h,004h,001h,003h,002h,001h,005h,003h,002h,001h,002h,006h,004h,000h,006h	; 6dc4  ................
	defb 001h,005h,003h,002h,007h,004h,005h,002h,003h,004h,000h,007h,001h,005h,003h,003h	; 6dd4  ................
	defb 007h,004h,005h,008h,001h,008h,005h,009h,004h,009h,002h,009h,005h,008h,001h,001h	; 6de4  ................
	defb 001h,00ah,005h,00ah,004h,00ah,00ah,00bh,04eh,04fh,050h,000h,000h,008h,008h,00ah	; 6df4  ........NOP.....
	defb 009h,004h,00bh,00ch,009h,005h,00bh,00dh,081h,081h,081h,081h,081h,082h,083h,084h	; 6e04  ................
	defb 085h,000h,001h,00ah,009h,004h,001h,00eh,086h,086h,086h,086h,086h,087h,088h,089h	; 6e14  ................
	defb 08ah,000h,004h,001h,00eh,001h,003h,00eh,08bh,08bh,08bh,08bh,08bh,08ch,08dh,08eh	; 6e24  ................
	defb 08fh,000h,004h,009h,002h,009h,005h,008h,090h,090h,090h,090h,090h,091h,092h,093h	; 6e34  ................
	defb 094h,000h,009h,008h,001h,00bh,00ch,008h,046h,047h,000h,004h,00bh,00ch,009h,005h	; 6e44  ........FG......
	defb 00bh,000h,000h,000h,000h,000h,000h,018h,048h,049h,000h,017h,016h,015h,019h,017h	; 6e54  ........HI......
	defb 016h,015h,016h,01ah,018h,015h,01ah,015h,04ah,04bh,000h,01bh,018h,019h,016h,017h	; 6e64  ........JK......
	defb 018h,015h,01bh,015h,019h,017h,017h,01bh,04ch,04dh,000h	; 6e74  ........LM.

; ----------------------------------------------------------------------
; DATOS camino: Que pantalla toca en cada sitio
;   0x6e7f..0x6ed9  (90 bytes)
DATA_camino:
	defb 015h,00dh,00ch,008h,00bh,014h,000h,000h,000h,000h,015h,00ah,009h,008h,00bh,014h	; 6e7f  ................
	defb 000h,000h,000h,000h,017h,019h,01ah,00fh,00eh,00ah,016h,000h,000h,000h,015h,011h	; 6e8f  ................
	defb 00ch,01ah,014h,000h,000h,000h,000h,000h,017h,00eh,010h,011h,012h,00eh,010h,016h	; 6e9f  ................
	defb 000h,000h,015h,00fh,012h,009h,008h,014h,000h,000h,000h,000h,017h,012h,013h,00eh	; 6eaf  ................
	defb 019h,018h,00eh,010h,016h,000h,017h,011h,00dh,013h,012h,019h,012h,00eh,016h,000h	; 6ebf  ................
	defb 017h,013h,00eh,019h,008h,00ah,00fh,00fh,000h,000h	; 6ecf  ..........

; ----------------------------------------------------------------------
; DATOS camino_del_fondo: Camino del fondo
;   0x6ed9..0x6f06  (45 bytes)
DATA_camino_del_fondo:
	defb 002h,005h,006h,003h,002h,004h,007h,006h,007h,007h,004h,004h,004h,004h,004h,004h	; 6ed9  ................
	defb 004h,004h,004h,004h,006h,005h,006h,005h,006h,004h,007h,005h,006h,002h,001h,001h	; 6ee9  ................
	defb 001h,001h,001h,000h,000h,000h,000h,000h,000h,001h,001h,000h,001h	; 6ef9  .............

; ----------------------------------------------------------------------
; DATOS interruptores: Seis: si se ha tocado, su figura y su sitio en el panel
;   0x6f06..0x6f30  (42 bytes)
DATA_interruptores:
	defb 000h,000h,011h,001h,000h,002h,001h,000h,000h,012h,001h,001h,002h,002h,000h,000h	; 6f06  ................
	defb 013h,000h,001h,001h,002h,000h,001h,013h,002h,001h,002h,002h,000h,000h,014h,000h	; 6f16  ................
	defb 003h,002h,002h,000h,001h,014h,002h,003h,002h,002h	; 6f26  ..........

; ----------------------------------------------------------------------
; DATOS lo_que_hay_en_cada_pantalla: Clase y datos; FF separa, y FE es el
;   final
;   0x6f30..0x7046  (278 bytes)
DATA_lo_que_hay_en_cada_pantalla:
	defb 0ffh,0ffh,009h,000h,0ffh,00ah,005h,001h,004h,001h,0ffh,009h,002h,004h,001h,0ffh	; 6f30  ................
	defb 004h,000h,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,001h,000h,0ffh,009h,003h,009h,008h	; 6f40  ................
	defb 001h,007h,0ffh,001h,007h,0ffh,00ah,001h,001h,001h,007h,0ffh,009h,004h,001h,007h	; 6f50  ................
	defb 0ffh,009h,006h,001h,007h,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,009h,005h,004h,000h	; 6f60  ................
	defb 0ffh,007h,030h,0ffh,007h,030h,0ffh,009h,00eh,004h,000h,0ffh,00ah,002h,001h,007h	; 6f70  ..0..0..........
	defb 010h,0ffh,009h,001h,007h,003h,0ffh,007h,003h,0ffh,0feh,0ffh,0ffh,0feh,0ffh,0ffh	; 6f80  ................
	defb 0ffh,009h,009h,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,009h,007h,001h	; 6f90  ................
	defb 007h,0ffh,001h,007h,0ffh,009h,00ah,001h,007h,0ffh,009h,00ch,001h,007h,0ffh,001h	; 6fa0  ................
	defb 007h,0ffh,001h,007h,0ffh,009h,00fh,001h,007h,0ffh,009h,010h,001h,007h,0ffh,0feh	; 6fb0  ................
	defb 0ffh,0feh,0ffh,00ah,004h,00fh,007h,030h,0ffh,009h,00bh,007h,0f0h,0ffh,004h,0f0h	; 6fc0  .......0........
	defb 0ffh,007h,010h,0ffh,009h,012h,004h,010h,0ffh,007h,010h,0ffh,0feh,0ffh,0ffh,0ffh	; 6fd0  ................
	defb 0feh,0ffh,009h,014h,004h,000h,0ffh,004h,000h,0ffh,009h,013h,004h,000h,0ffh,004h	; 6fe0  ................
	defb 000h,0ffh,004h,000h,0ffh,009h,016h,004h,000h,0ffh,004h,000h,0ffh,004h,000h,0ffh	; 6ff0  ................
	defb 009h,015h,004h,000h,0ffh,0feh,0ffh,009h,017h,001h,007h,0ffh,001h,007h,0ffh,009h	; 7000  ................
	defb 011h,001h,007h,0ffh,001h,007h,0ffh,001h,007h,0ffh,001h,007h,0ffh,009h,018h,001h	; 7010  ................
	defb 007h,0ffh,00ah,003h,001h,009h,00dh,001h,007h,0ffh,001h,007h,0ffh,0feh,0ffh,009h	; 7020  ................
	defb 019h,0ffh,0ffh,00ah,000h,001h,0ffh,0ffh,0ffh,00ch,00bh,000h,0ffh,0feh,0ffh,0ffh	; 7030  ................
	defb 0ffh,0ffh,000h,000h,000h,000h	; 7040

; ----------------------------------------------------------------------
; DATOS puertas: A que columna y a que pantalla lleva cada una
;   0x7046..0x707b  (53 bytes)
DATA_puertas:
	defb 010h,002h,000h,019h,000h,004h,006h,00bh,000h,00eh,014h,014h,000h,00fh,014h,028h	; 7046  ...............(
	defb 014h,00bh,004h,020h,014h,02ah,000h,033h,016h,02bh,014h,04dh,000h,017h,00ah,02eh	; 7056  ... .*.3.+.M....
	defb 000h,02fh,014h,048h,014h,036h,00ah,03eh,014h,03ch,000h,044h,014h,041h,014h,046h	; 7066  ./.H.6.>.<.D.A.F
	defb 014h,04ch,014h,050h,000h	; 7076

; ----------------------------------------------------------------------
; DATOS fichas_de_los_enemigos: Fichas de los enemigos
;   0x707b..0x71c7  (332 bytes)
DATA_fichas_de_los_enemigos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 707b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 708b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 709b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 710b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 711b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 712b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 713b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 714b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 715b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 716b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 717b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 718b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 719b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 71bb  ............

; ----------------------------------------------------------------------
; DATOS ficha_de_lorna: Y lo suyo
;   0x71c7..0x7204  (61 bytes)
DATA_ficha_de_lorna:
	defb 076h,084h,004h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71c7  v..8............
	defb 000h,000h,000h,000h,0afh,08dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,063h,084h,000h,000h,000h,000h,000h,000h	; 71e7  ........c.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh	; 71f7  .............

; ----------------------------------------------------------------------
; DATOS fichas_que_no_se_mueven_de_sitio: Fichas que no se mueven de sitio
;   0x7204..0x7308  (260 bytes)
DATA_fichas_que_no_se_mueven_de_sitio:
	defb 004h,093h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7204  ................
	defb 000h,000h,000h,000h,004h,093h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7214  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,093h,000h,000h,000h,000h,000h,000h	; 7224  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,093h,000h,000h	; 7234  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7244  ................
	defb 004h,093h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7254  ................
	defb 000h,000h,000h,000h,004h,093h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7264  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,09ah,000h,000h,000h,000h,000h,000h	; 7274  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,09ah,000h,000h	; 7284  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7294  ................
	defb 00ch,09ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72a4  ................
	defb 000h,000h,000h,000h,00ch,09ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,09ah,000h,000h,000h,000h,000h,000h	; 72c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,09ah,000h,000h	; 72d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72e4  ................
	defb 00ch,09ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72f4  ................
	defb 000h,000h,000h,000h	; 7304

; ----------------------------------------------------------------------
; DATOS plantillas: Lo que se copia en cada ficha
;   0x7308..0x7326  (30 bytes)
DATA_plantillas:
	defb 059h,092h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05bh,092h,000h,000h,000h,000h	; 7308  Y.........[.....
	defb 000h,015h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7318  ..AA..........

; ----------------------------------------------------------------------
; DATOS estado_de_la_fase: La camara, las luces y lo que se ha movido
;   0x7326..0x7346  (32 bytes)
DATA_estado_de_la_fase:
	defb 068h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; 7326  h...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7336  ................

; ----------------------------------------------------------------------
; DATOS animaciones: Que figura toca en cada paso; FF, y por cual sigue. Y los
;   saltos
;   0x7346..0x73de  (152 bytes)
DATA_animaciones:
	defb 000h,001h,002h,003h,004h,0ffh,000h,0ffh,005h,006h,0ffh,000h,009h,009h,000h,0ffh	; 7346  ................
	defb 005h,00ah,00ah,00ah,005h,0ffh,005h,00bh,00bh,00ch,00ch,00bh,005h,0ffh,00dh,00eh	; 7356  ................
	defb 00fh,00fh,00fh,0ffh,007h,00ah,010h,06fh,073h,0fah,000h,0fbh,000h,0fdh,0feh,0ffh	; 7366  .......os.......
	defb 001h,002h,003h,005h,006h,005h,005h,005h,005h,027h,027h,027h,024h,025h,026h,025h	; 7376  .........'''$%&%
	defb 0ffh,017h,0ffh,015h,016h,017h,0ffh,018h,018h,0ffh,018h,019h,018h,019h,019h,0ffh	; 7386  ................
	defb 01ah,01bh,01ch,01dh,01eh,01fh,0ffh,020h,021h,022h,021h,0ffh,020h,020h,020h,020h	; 7396  ....... !"!.    
	defb 020h,023h,023h,0ffh,028h,028h,02ah,02bh,02bh,0ffh,028h,029h,0ffh,02ch,02dh,02eh	; 73a6   ##.((*++.().,-.
	defb 0ffh,02eh,02fh,030h,030h,0ffh,02eh,02eh,02fh,030h,02fh,030h,0ffh,02eh,02eh,02fh	; 73b6  ../00.../0/0.../
	defb 02fh,030h,030h,0ffh,02eh,02eh,02fh,030h,02fh,02fh,030h,030h,0ffh,02eh,02dh,02eh	; 73c6  /00.../0//00..-.
	defb 02eh,0ffh,02ch,02eh,02dh,02ch,02ch,0ffh	; 73d6  ..,.-,,.

; ----------------------------------------------------------------------
; DATOS lista_de_enemigos: Lista de enemigos
;   0x73de..0x73f0  (18 bytes)
DATA_lista_de_enemigos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73de  ................
	defb 000h,000h	; 73ee

; ----------------------------------------------------------------------
; DATOS textos_de_la_fase: Y los del final
;   0x73f0..0x7484  (148 bytes)
DATA_textos_de_la_fase:
	defb 001h,00dh,020h,046h,041h,053h,045h,03eh,035h,000h,001h,009h,050h,050h,055h,04ch	; 73f0  .. FASE>5...PPUL
	defb 053h,041h,03eh,044h,049h,053h,050h,041h,052h,04fh,000h,001h,008h,058h,049h,04eh	; 7400  SA>DISPARO...XIN
	defb 054h,045h,04eh,054h,041h,04ch,04fh,03eh,044h,045h,03eh,04eh,055h,045h,056h,04fh	; 7410  TENTALO>DE>NUEVO
	defb 000h,003h,004h,038h,043h,055h,04dh,050h,04ch,049h,053h,054h,045h,03eh,054h,055h	; 7420  ...8CUMPLISTE>TU
	defb 03eh,04dh,049h,053h,049h,04fh,04eh,000h,008h,050h,048h,041h,053h,03eh,04ch,04fh	; 7430  >MISION..PHAS>LO
	defb 047h,052h,041h,044h,04fh,03eh,052h,045h,053h,043h,041h,054h,041h,052h,000h,006h	; 7440  GRADO>RESCATAR..
	defb 068h,041h,03eh,054h,055h,03eh,052h,04fh,042h,04fh,054h,000h,002h,004h,038h,04ch	; 7450  hA>TU>ROBOT...8L
	defb 041h,03eh,050h,052h,04fh,058h,049h,04dh,041h,03eh,056h,045h,05ah,000h,009h,050h	; 7460  A>PROXIMA>VEZ..P
	defb 054h,045h,03eh,053h,045h,052h,041h,03eh,04dh,041h,053h,03eh,044h,049h,046h,049h	; 7470  TE>SERA>MAS>DIFI
	defb 043h,049h,04ch,000h	; 7480

; ======================================================================
; CODIGO 0x7484..0x79a7  (1315 bytes)
; ======================================================================


empieza_una_partida:		; El letrero de la fase y las cuatro teclas de las vidas infinitas
	call 0c65ah		;7484
	ld hl,073f0h		;7487   ; Y los del final
	call 0c487h		;748a
	ld a,(0c308h)		;748d   ; si se sigue la misma partida
	or a			;7490   ; si se sigue la misma partida: es cero?
	jr z,empieza_una_partida_1		;7491   ; si: adelante, a 0x749B: si las vidas son infinitas
	call espera		;7493   ; espera
	call espera		;7496   ; espera
	jr espera_a_que_dispares_2		;7499   ; adelante, a 0x74BA: espera mucho
empieza_una_partida_1:
	ld hl,073fah		;749b
	call 0c487h		;749e
	xor a			;74a1   ; A a cero, para si las vidas son infinitas
	ld (0c301h),a		;74a2   ; guarda si las vidas son infinitas
espera_a_que_dispares:		; Y mira si se aprietan A, B, H e I
	call 0c309h		;74a5
	ld a,000h		;74a8
	call 0c397h		;74aa
	ld a,(0c363h)		;74ad   ; si se pulsa disparo
	jr nz,espera_a_que_dispares_1		;74b0   ; no: adelante, a 0x74B7: espera mucho
	ld a,001h		;74b2   ; 1, para si las vidas son infinitas
	ld (0c301h),a		;74b4   ; guarda si las vidas son infinitas
espera_a_que_dispares_1:
	or a			;74b7   ; 1, para si las vidas son infinitas: es cero?
	jr z,espera_a_que_dispares		;74b8   ; si: Y mira si se aprietan A, B, H e I
espera_a_que_dispares_2:
	call 0c65ah		;74ba
	call espera_mucho		;74bd   ; espera mucho
	call 0b72fh		;74c0
	call 0c635h		;74c3
vuelve_de_la_fase:		; Si se ha rescatado al robot, el final
	di			;74c6   ; sin interrupciones mientras: si las vidas son infinitas
	call 0c65ah		;74c7
	xor a			;74ca   ; A a cero, para si las vidas son infinitas
	ld (0c301h),a		;74cb   ; guarda si las vidas son infinitas
	ld hl,073f0h		;74ce   ; Y los del final
	call 0c487h		;74d1
	ld a,(07327h)		;74d4   ; si se ha rescatado al robot
	or a			;74d7   ; si se ha rescatado al robot: es cero?
	jr nz,pasa_a_la_fase_3		;74d8   ; no: lee la cinta
	call 0c65ah		;74da
	ld hl,0740bh		;74dd
	call 0c487h		;74e0
	call espera		;74e3   ; espera
	call espera		;74e6   ; espera
	jr empieza_una_partida		;74e9   ; el letrero de la fase y las cuatro teclas de las vidas infinitas
pasa_a_la_fase_3:		; Lee la cinta
	ld hl,07421h		;74eb
	call 0c487h		;74ee
	call espera		;74f1   ; espera
	call espera		;74f4   ; espera
	call espera		;74f7   ; espera
	call espera		;74fa   ; espera
	call 0c65ah		;74fd
	ld hl,0745ch		;7500
	call 0c487h		;7503
	call espera		;7506   ; espera
	call 0c389h		;7509
	jp empieza_una_partida		;750c   ; el letrero de la fase y las cuatro teclas de las vidas infinitas
espera:		; Espera
	xor a			;750f   ; A a cero, y sin acarreo
	ld b,a			;7510
espera_1:
	push hl			;7511   ; guarda HL: hace falta para otra cosa
	push hl			;7512   ; guarda HL: hace falta para otra cosa
	push hl			;7513   ; guarda HL: hace falta para otra cosa
	push hl			;7514   ; guarda HL: hace falta para otra cosa
	push hl			;7515   ; HL pasa a HL
	pop hl			;7516   ; y ya esta en HL
	pop hl			;7517   ; HL otra vez, como en 0x7514
	pop hl			;7518   ; HL otra vez, como en 0x7513
	pop hl			;7519   ; HL otra vez, como en 0x7512
	pop hl			;751a   ; HL otra vez, como en 0x7511
	djnz espera_1		;751b   ; repite desde 0x7511, B vueltas
	dec a			;751d
	jr nz,espera_1		;751e   ; no: atras, a 0x7511
	ret			;7520   ; fin de espera
espera_mucho:		; Espera mucho
	call 0b72fh		;7521
	call prepara_la_fase		;7524   ; vidas, energia, disparos, y las seis luces apagadas
vuelta_del_juego:		; Pausa, teclas, fichas y pantalla
	ld a,(0c364h)		;7527   ; si se pulsa pausa
	or a			;752a   ; si se pulsa pausa: es cero?
	jr z,pausa_3		;752b   ; si: adelante, a 0x7572: Y si se aprietan dos contrarias, ninguna
	call 0c635h		;752d
	di			;7530   ; sin interrupciones mientras: si se pulsa arriba
	call 0b72fh		;7531
	ld hl,0c35fh		;7534   ; si se pulsa arriba
	xor a			;7537   ; A a cero, y sin acarreo
	ld (hl),a			;7538   ; lo guarda en si se pulsa arriba
	ld d,h			;7539   ; si se pulsa arriba, byte alto, a D
	ld e,l			;753a   ; si se pulsa arriba, byte bajo, a E
	inc de			;753b   ; DE al byte siguiente, para la proxima
	ld bc,00005h		;753c   ; 5 bytes
	ldir		;753f   ; copia si se pulsa arriba
pausa:		; Pausa
	ld hl,(0c372h)		;7541   ; la tecla de pausa
	ld a,l			;7544   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7545   ; que fila del teclado
	and 0f0h		;7547   ; A: solo los bits de 0xF0
	add a,l			;7549   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;754a   ; que fila del teclado
	in a,(0a9h)		;754c   ; la fila del teclado
	and h			;754e   ; A, solo lo comun con la tecla de pausa, byte alto
	jr z,pausa		;754f   ; si: pausa
pausa_1:
	ld a,l			;7551   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7552   ; que fila del teclado
	and 0f0h		;7554   ; A: solo los bits de 0xF0
	add a,l			;7556   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7557   ; que fila del teclado
	in a,(0a9h)		;7559   ; la fila del teclado
	and h			;755b   ; A, solo lo comun con la tecla de pausa, byte alto
	jr nz,pausa_1		;755c   ; no: atras, a 0x7551: que fila del teclado
pausa_2:
	ld a,l			;755e   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;755f   ; que fila del teclado
	and 0f0h		;7561   ; A: solo los bits de 0xF0
	add a,l			;7563   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7564   ; que fila del teclado
	in a,(0a9h)		;7566   ; la fila del teclado
	and h			;7568   ; A, solo lo comun con la tecla de pausa, byte alto
	jr z,pausa_2		;7569   ; si: atras, a 0x755E: que fila del teclado
	ld hl,interrupcion		;756b   ; la rutina: solo cuenta cuadros
	call 0c628h		;756e
	ei			;7571   ; vuelven las interrupciones
pausa_3:
	call lee_las_teclas		;7572   ; Y si se aprietan dos contrarias, ninguna
una_imagen:		; Una imagen
	call cruza_una_puerta		;7575   ; Y aparece en otra pantalla
	ld a,(0c301h)		;7578   ; si las vidas son infinitas
	or a			;757b   ; si las vidas son infinitas: es cero?
	jr nz,una_imagen_1		;757c   ; no: adelante, a 0x7583: si se ha rescatado al robot
	ld a,(0c306h)		;757e   ; las vidas
	or a			;7581   ; las vidas: es cero?
	ret z			;7582   ; sale de una_imagen si es cero: las vidas
una_imagen_1:
	ld a,(07327h)		;7583   ; si se ha rescatado al robot
	or a			;7586   ; si se ha rescatado al robot: es cero?
	jr z,una_imagen_2		;7587   ; si: adelante, a 0x758D: los cuadros que hay que esperar
	call cortina_que_se_cierra		;7589   ; cortina que se cierra
	ret			;758c   ; fin de una_imagen
una_imagen_2:
	ei			;758d   ; vuelven las interrupciones
una_imagen_3:
	halt			;758e
	ld a,(079a7h)		;758f   ; los cuadros que hay que esperar
	or a			;7592   ; los cuadros que hay que esperar: es cero?
	jr nz,una_imagen_3		;7593   ; no: atras, a 0x758E: los cuadros que hay que esperar
	call numero_al_azar		;7595   ; numero al azar
	ld a,004h		;7598   ; 4, para los cuadros que hay que esperar
	ld (079a7h),a		;759a   ; guarda los cuadros que hay que esperar
	ld hl,079a8h		;759d   ; la cuenta de cuadros
	inc (hl)			;75a0   ; la cuenta de cuadros + 1
	ld hl,073efh		;75a1   ; la espera entre enemigos
	ld a,(hl)			;75a4   ; lee la espera entre enemigos
	sub 001h		;75a5   ; la espera entre enemigos - 1
	adc a,000h		;75a7   ; la espera entre enemigos + 0, con el acarreo
	ld (hl),a			;75a9   ; lo guarda en la espera entre enemigos
	call toca_los_sonidos		;75aa   ; toca los sonidos
	call sube_la_pantalla		;75ad   ; del bufer a la VRAM
	call borra_lo_marcado		;75b0   ; borra lo marcado
	call quita_las_marcas		;75b3   ; quita las marcas
	call cuenta_las_vidas		;75b6   ; de una en una
	call mueve_la_barra_de_los_disparos		;75b9   ; mueve la barra de los disparos
	jp vuelta_del_juego		;75bc   ; pausa, teclas, fichas y pantalla
prepara_la_fase:		; Vidas, energia, disparos, y las seis luces apagadas
	ld a,000h		;75bf   ; 0, para si se ha rescatado al robot
	ld (07327h),a		;75c1   ; guarda si se ha rescatado al robot
	ld de,0981bh		;75c4
	ld bc,00504h		;75c7
	di			;75ca   ; sin interrupciones mientras: 40 vueltas
prepara_la_fase_1:
	push de			;75cb   ; guarda DE: el bucle lo gasta
	call 0c61dh		;75cc
	ex de,hl			;75cf   ; HL pasa a DE, y al reves
	call 0c453h		;75d0
	ex de,hl			;75d3   ; HL pasa a DE, y al reves
	ld b,028h		;75d4   ; 40 vueltas
	ld a,040h		;75d6
prepara_la_fase_2:
	out (098h),a		;75d8   ; a la VRAM
	nop			;75da
	nop			;75db
	nop			;75dc
	djnz prepara_la_fase_2		;75dd   ; repite desde 0x75D8, 40 vueltas: a la VRAM
	pop de			;75df   ; DE otra vez: los interruptores
	inc e			;75e0
	dec c			;75e1
	jr nz,prepara_la_fase_1		;75e2   ; no: atras, a 0x75CB
	ld hl,06f06h		;75e4   ; los interruptores
	ld b,006h		;75e7   ; 6 vueltas
	ld de,00007h		;75e9   ; 7: para sumarlo
	xor a			;75ec   ; A a cero, y sin acarreo
prepara_la_fase_3:
	ld (hl),a			;75ed   ; lo guarda en los interruptores
	add hl,de			;75ee   ; los interruptores + 7: para sumarlo
	djnz prepara_la_fase_3		;75ef   ; repite desde 0x75ED, 6 vueltas: si se sigue la misma partida
	ld a,(0c308h)		;75f1   ; si se sigue la misma partida
	or a			;75f4   ; si se sigue la misma partida: es cero?
	ld a,000h		;75f5   ; 0, para si se sigue la misma partida
	ld (0c308h),a		;75f7   ; guarda si se sigue la misma partida
	jr nz,prepara_la_fase_4		;75fa   ; no: adelante, a 0x760B: la pantalla de Lorna
	ld a,004h		;75fc   ; 4, para las vidas
	ld (0c306h),a		;75fe   ; guarda las vidas
	ld a,008h		;7601   ; 8, para los disparos que quedan
	ld (0c304h),a		;7603   ; guarda los disparos que quedan
	ld a,03fh		;7606   ; 0x3F, para la energia
	ld (0c302h),a		;7608   ; guarda la energia
prepara_la_fase_4:
	ld a,001h		;760b   ; 1, para la pantalla de Lorna
	ld (071cbh),a		;760d   ; guarda la pantalla de Lorna
	xor a			;7610   ; A a cero, para la columna de Lorna
	ld (071c9h),a		;7611   ; guarda la columna de Lorna
	ld hl,071c7h		;7614   ; la ficha de Lorna
	call coloca_a_lorna		;7617   ; Y trae las dos pantallas
	ld hl,interrupcion		;761a   ; la rutina: solo cuenta cuadros
	call 0c628h		;761d
	ei			;7620   ; vuelven las interrupciones
	call cortina_que_se_abre		;7621   ; cortina que se abre
	ret			;7624   ; fin de prepara_la_fase
monta_una_pantalla:		; Veintiocho piezas, y que se puede pisar; hay sitio para dos
	push af			;7625   ; guarda A y banderas: hace falta para otra cosa (el camino)
	ld c,a			;7626
	ld b,000h		;7627   ; B a cero: solo cuenta C
	ld hl,06e7fh		;7629   ; el camino
	add hl,bc			;762c   ; el camino + BC
	ld a,(hl)			;762d   ; lee el camino
	ld l,a			;762e   ; el camino, a L
	ld h,000h		;762f   ; H a cero, para multiplicar solo L
	add hl,hl			;7631   ; x 4: el camino
	add hl,hl			;7632   ; x 4: el camino
	ld e,l			;7633   ; el camino, a E
	ld d,h			;7634   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7635   ; HL x 2, y quedan 2
	add hl,hl			;7636   ; HL x 2, y quedan 1
	add hl,hl			;7637   ; HL x 2, y ya esta
	sbc hl,de		;7638   ; HL - DE
	ld de,02ff0h		;763a   ; de veintiocho piezas
	add hl,de			;763d   ; HL + de veintiocho piezas
	exx			;763e   ; cambia al otro juego de registros: la pantalla de la camara
	pop af			;763f   ; A y banderas otra vez: la pantalla de la camara
	push af			;7640   ; guarda A y banderas mientras llama a pone_las_letras_de_las_piezas
	ld c,a			;7641
	ld a,(0733bh)		;7642   ; la pantalla de la camara
	ld de,00900h		;7645   ; el fondo y lo de delante, letra a letra
	cp c			;7648   ; la pantalla de la camara, contra C
	jr z,monta_una_pantalla_1		;7649   ; si: adelante, a 0x764E: pone las letras de las piezas
	ld de,00ac0h		;764b
monta_una_pantalla_1:
	exx			;764e   ; vuelve a los de antes: pone las letras de las piezas
	call pone_las_letras_de_las_piezas		;764f   ; pone las letras de las piezas
	pop af			;7652   ; A y banderas otra vez: la pantalla de la camara
	ld c,a			;7653
	ld a,(0733bh)		;7654   ; la pantalla de la camara
	ld hl,00580h		;7657   ; las marcas de lo que cambia
	ld de,00900h		;765a   ; el fondo y lo de delante, letra a letra
	cp c			;765d   ; la pantalla de la camara, contra C
	ld bc,00200h		;765e
	jr z,monta_una_pantalla_2		;7661   ; si: adelante, a 0x766C
	ld hl,00740h		;7663
	ld de,00ac0h		;7666
	ld bc,003c0h		;7669
monta_una_pantalla_2:
	push de			;766c   ; guarda DE, que saldra en HL
	push bc			;766d   ; guarda BC, que saldra en HL
	push hl			;766e   ; guarda HL: hace falta para otra cosa
	push de			;766f   ; guarda DE, que saldra en HL
	ld bc,001c0h		;7670
monta_una_pantalla_3:
	ld a,001h		;7673   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;7675   ; lo guarda donde apunta HL
	inc hl			;7676   ; HL al byte siguiente, para la proxima
	dec bc			;7677   ; BC, una vuelta menos
	ld a,b			;7678   ; queda algo en BC?
	or c			;7679   ; cero si los dos bytes de BC lo son
	jr nz,monta_una_pantalla_3		;767a   ; no: atras, a 0x7673
	pop hl			;767c   ; HL, con lo que habia en DE
	ld a,(07326h)		;767d   ; la altura del suelo
	srl a		;7680   ; entre 8: la altura del suelo
	srl a		;7682   ; entre 8: la altura del suelo
	srl a		;7684   ; entre 8: la altura del suelo
	ld c,a			;7686   ; la altura del suelo, a C
	add hl,bc			;7687   ; HL + BC
	ex de,hl			;7688   ; HL pasa a DE, y al reves
	pop hl			;7689   ; HL otra vez, como en 0x766E
	add hl,bc			;768a   ; HL + BC
	ld a,01ch		;768b
	ld bc,00010h		;768d
monta_una_pantalla_4:
	ex af,af'			;7690   ; guarda A en el otro juego
	ld a,(de)			;7691   ; lee el byte que toca
	cp 03eh		;7692   ; 0x3E?
	jr c,monta_una_pantalla_5		;7694   ; si: adelante, a 0x769C
	cp 042h		;7696   ; 0x42?
	jr nc,monta_una_pantalla_5		;7698   ; no: adelante, a 0x769C
	ld (hl),005h		;769a
monta_una_pantalla_5:
	add hl,bc			;769c   ; HL + BC
	ex de,hl			;769d   ; HL pasa a DE, y al reves
	add hl,bc			;769e   ; HL + BC
	ex de,hl			;769f   ; HL pasa a DE, y al reves
	ex af,af'			;76a0   ; recupera el A guardado
	dec a			;76a1
	jr nz,monta_una_pantalla_4		;76a2   ; no: atras, a 0x7690
	pop hl			;76a4   ; HL, con lo que habia en BC
	ex de,hl			;76a5   ; HL pasa a DE, y al reves
	pop hl			;76a6   ; HL, con lo que habia en DE
	ld b,024h		;76a7
	exx			;76a9   ; cambia al otro juego de registros
	ld bc,001c0h		;76aa
monta_una_pantalla_6:
	exx			;76ad   ; vuelve a los de antes
	ld c,(hl)			;76ae
	ld a,(bc)			;76af
	ld (de),a			;76b0   ; lo guarda donde apunta DE
	inc de			;76b1   ; DE al byte siguiente, para la proxima
	inc hl			;76b2   ; HL al byte siguiente, para la proxima
	exx			;76b3   ; cambia al otro juego de registros
	dec bc			;76b4   ; BC, una vuelta menos
	ld a,b			;76b5   ; queda algo en BC?
	or c			;76b6   ; cero si los dos bytes de BC lo son
	jr nz,monta_una_pantalla_6		;76b7   ; no: atras, a 0x76AD
	ret			;76b9   ; fin de monta_una_pantalla
monta_el_fondo:		; A la mitad de velocidad que lo de delante
	push af			;76ba   ; guarda A y banderas: hace falta para otra cosa (0 vueltas)
	ld c,a			;76bb
	ld b,000h		;76bc   ; 0 vueltas
	ld hl,06ed9h		;76be   ; el camino del fondo
	add hl,bc			;76c1   ; el camino del fondo + BC
	ld a,(hl)			;76c2   ; lee el camino del fondo
	ld l,a			;76c3   ; el camino del fondo, a L
	ld h,000h		;76c4   ; H a cero, para multiplicar solo L
	add hl,hl			;76c6   ; x 4: el camino del fondo
	add hl,hl			;76c7   ; x 4: el camino del fondo
	ld e,l			;76c8   ; el camino del fondo, a E
	ld d,h			;76c9   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;76ca   ; HL x 2, y quedan 2
	add hl,hl			;76cb   ; HL x 2, y quedan 1
	add hl,hl			;76cc   ; HL x 2, y ya esta
	sbc hl,de		;76cd   ; HL - DE
	ld de,02ff0h		;76cf   ; de veintiocho piezas
	add hl,de			;76d2   ; HL + de veintiocho piezas
	exx			;76d3   ; cambia al otro juego de registros: la pantalla de la camara
	pop af			;76d4   ; A y banderas otra vez: la pantalla de la camara
	ld c,a			;76d5
	ld a,(0733bh)		;76d6   ; la pantalla de la camara
	srl a		;76d9   ; entre 2: la pantalla de la camara
	ld de,00c80h		;76db   ; el fondo
	cp c			;76de   ; la pantalla de la camara, contra C
	jr z,monta_el_fondo_1		;76df   ; si: adelante, a 0x76E4: 7 vueltas
	ld de,00e40h		;76e1
monta_el_fondo_1:
	exx			;76e4   ; vuelve a los de antes: 7 vueltas
pone_las_letras_de_las_piezas:		; Pone las letras de las piezas
	ld c,004h		;76e5
pone_las_letras_de_las_piezas_1:
	ld b,007h		;76e7   ; 7 vueltas
pone_las_letras_de_las_piezas_2:
	ld a,(hl)			;76e9   ; lee el byte que toca
	inc hl			;76ea   ; HL al byte siguiente, para la proxima
	exx			;76eb   ; cambia al otro juego de registros
	ld l,a			;76ec
	ld h,000h		;76ed   ; H a cero, para multiplicar solo L
	add hl,hl			;76ef   ; HL x 2, y quedan 3
	add hl,hl			;76f0   ; HL x 2, y quedan 2
	add hl,hl			;76f1   ; HL x 2, y quedan 1
	add hl,hl			;76f2   ; HL x 2, y ya esta
	ld bc,02cc0h		;76f3
	add hl,bc			;76f6   ; HL + de cuatro por cuatro letras
	ld a,004h		;76f7
pone_las_letras_de_las_piezas_3:
	ld b,004h		;76f9   ; 4 vueltas
	ld c,b			;76fb   ; 4 vueltas, a C
pone_las_letras_de_las_piezas_4:
	ldi		;76fc   ; copia un byte de de cuatro por cuatro letras
	inc hl			;76fe   ; HL al byte siguiente, para la proxima
	inc hl			;76ff   ; HL al byte siguiente, para la proxima
	inc hl			;7700   ; HL al byte siguiente, para la proxima
	djnz pone_las_letras_de_las_piezas_4		;7701   ; repite desde 0x76FC, 4 vueltas
	ex de,hl			;7703   ; HL pasa a DE, y al reves
	ld c,00ch		;7704
	add hl,bc			;7706   ; HL + BC
	ex de,hl			;7707   ; HL pasa a DE, y al reves
	ld c,00fh		;7708
	sbc hl,bc		;770a   ; de cuatro por cuatro letras - BC
	dec a			;770c
	jr nz,pone_las_letras_de_las_piezas_3		;770d   ; no: atras, a 0x76F9: 4 vueltas
	exx			;770f   ; vuelve a los de antes
	djnz pone_las_letras_de_las_piezas_2		;7710   ; repite desde 0x76E9, 7 vueltas
	exx			;7712   ; cambia al otro juego de registros
	ex de,hl			;7713   ; HL pasa a DE, y al reves
	ld bc,001bch		;7714   ; 444: para restarlo
	sbc hl,bc		;7717   ; HL - 444: para restarlo
	ex de,hl			;7719   ; HL pasa a DE, y al reves
	exx			;771a   ; vuelve a los de antes
	dec c			;771b   ; 444: para restarlo, byte bajo - 1
	jr nz,pone_las_letras_de_las_piezas_1		;771c   ; no: atras, a 0x76E7: 7 vueltas
	ret			;771e   ; fin de pone_las_letras_de_las_piezas
borra_lo_marcado:		; Borra lo marcado
	ld de,00200h		;771f
	ld hl,00900h		;7722   ; el fondo y lo de delante, letra a letra
	ld ix,00580h		;7725   ; las marcas de lo que cambia
	exx			;7729   ; cambia al otro juego de registros: 0 vueltas
	ld de,06dech		;772a
	ld b,000h		;772d   ; 0 vueltas
	exx			;772f   ; vuelve a los de antes: 56 vueltas
	ld b,038h		;7730   ; 56 vueltas
borra_lo_marcado_1:
	push bc			;7732   ; guarda BC mientras llama a pone_una_letra_y_su_marca
	inc hl			;7733   ; HL al byte siguiente, para la proxima
	inc de			;7734   ; DE al byte siguiente, que es el que toca
	inc ix		;7735   ; IX al byte siguiente
	ld a,(de)			;7737   ; lee el byte que toca
	or a			;7738   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;7739   ; pone una letra y su marca
	ld bc,00004h		;773c   ; 4: para sumarlo
	add hl,bc			;773f   ; HL + 4: para sumarlo
	ex de,hl			;7740   ; HL pasa a DE, y al reves
	add hl,bc			;7741   ; HL + 4: para sumarlo
	ex de,hl			;7742   ; HL pasa a DE, y al reves
	add ix,bc		;7743   ; IX, 4 mas: a lo que sigue
	ld a,(de)			;7745   ; lee el byte que toca
	or a			;7746   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;7747   ; pone una letra y su marca
	inc hl			;774a   ; HL al byte siguiente, para la proxima
	inc de			;774b   ; DE al byte siguiente, que es el que toca
	inc ix		;774c   ; IX al byte siguiente
	ld a,(de)			;774e   ; lee el byte que toca
	or a			;774f   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;7750   ; pone una letra y su marca
	inc hl			;7753   ; HL al byte siguiente, para la proxima
	inc de			;7754   ; DE al byte siguiente, que es el que toca
	inc ix		;7755   ; IX al byte siguiente
	ld a,(de)			;7757   ; lee el byte que toca
	or a			;7758   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;7759   ; pone una letra y su marca
	inc hl			;775c   ; HL al byte siguiente, para la proxima
	inc hl			;775d   ; HL al byte siguiente, para la proxima
	inc de			;775e   ; DE al byte siguiente, para la proxima
	inc de			;775f   ; DE al byte siguiente, que es el que toca
	inc ix		;7760   ; IX al byte siguiente
	inc ix		;7762   ; IX al byte siguiente
	ld a,(de)			;7764   ; lee el byte que toca
	or a			;7765   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;7766   ; pone una letra y su marca
	ld bc,00005h		;7769   ; 5: para sumarlo
	add hl,bc			;776c   ; HL + 5: para sumarlo
	ex de,hl			;776d   ; HL pasa a DE, y al reves
	add hl,bc			;776e   ; HL + 5: para sumarlo
	ex de,hl			;776f   ; HL pasa a DE, y al reves
	add ix,bc		;7770   ; IX, 5 mas: a lo que sigue
	ld a,(de)			;7772   ; lee el byte que toca
	or a			;7773   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;7774   ; pone una letra y su marca
	inc hl			;7777   ; HL al byte siguiente, para la proxima
	inc de			;7778   ; DE al byte siguiente, que es el que toca
	inc ix		;7779   ; IX al byte siguiente
	ld a,(de)			;777b   ; lee el byte que toca
	or a			;777c   ; sin acarreo
	call nz,pone_una_letra_y_su_marca		;777d   ; pone una letra y su marca
	inc hl			;7780   ; HL al byte siguiente, para la proxima
	inc de			;7781   ; DE al byte siguiente, para la proxima
	inc ix		;7782   ; IX al byte siguiente
	pop bc			;7784   ; BC otra vez, como en 0x7732
	djnz borra_lo_marcado_1		;7785   ; repite desde 0x7732, 56 vueltas
	ret			;7787   ; fin de borra_lo_marcado
pone_una_letra_y_su_marca:		; Pone una letra y su marca
	ld a,(de)			;7788   ; lee el byte que toca
	inc a			;7789
	ld (de),a			;778a   ; lo guarda donde apunta DE
	exx			;778b   ; cambia al otro juego de registros
	ld l,a			;778c
	ld h,b			;778d
	add hl,de			;778e   ; HL + DE
	ld a,(hl)			;778f   ; lee el byte que toca
	exx			;7790   ; vuelve a los de antes
	or a			;7791   ; A es cero?
	jr nz,pone_una_letra_y_su_marca_1		;7792   ; no: adelante, a 0x779E
	ld a,(de)			;7794   ; lee el byte que toca
	and 0f0h		;7795   ; A: solo los bits de 0xF0
	ld (de),a			;7797   ; lo guarda donde apunta DE
	exx			;7798   ; cambia al otro juego de registros
	ld l,a			;7799
	ld h,b			;779a
	add hl,de			;779b   ; HL + DE
	ld a,(hl)			;779c   ; lee el byte que toca
	exx			;779d   ; vuelve a los de antes
pone_una_letra_y_su_marca_1:
	cp (hl)			;779e
	ret z			;779f   ; sale de pone_una_letra_y_su_marca si es igual
	ld (hl),a			;77a0   ; lo guarda donde apunta HL
	set 0,(ix+000h)		;77a1
	ret			;77a5   ; fin de pone_una_letra_y_su_marca
marca_lo_que_asoma_por_la_derecha:		; Marca lo que asoma por la derecha
	ld bc,(0733eh)		;77a6   ; donde empieza la ventana en las letras
	ld ix,00900h		;77aa   ; el fondo y lo de delante, letra a letra
	add ix,bc		;77ae   ; IX + BC
	ld hl,00580h		;77b0   ; las marcas de lo que cambia
	add hl,bc			;77b3   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;77b4
	ld b,010h		;77b6   ; 16 vueltas
marca_lo_que_asoma_por_la_derecha_1:
	ld a,(ix+000h)		;77b8
	or a			;77bb   ; A es cero?
	jr z,marca_lo_que_asoma_por_la_derecha_2		;77bc   ; si: adelante, a 0x77C6: 16 vueltas
	ld a,(ix+010h)		;77be
	or a			;77c1   ; A es cero?
	jr nz,marca_lo_que_asoma_por_la_derecha_2		;77c2   ; no: adelante, a 0x77C6: 16 vueltas
	set 0,(hl)		;77c4   ; pone el bit 0 de las marcas de lo que cambia
marca_lo_que_asoma_por_la_derecha_2:
	inc ix		;77c6   ; IX al byte siguiente
	inc hl			;77c8   ; HL al byte siguiente de las marcas de lo que cambia
	djnz marca_lo_que_asoma_por_la_derecha_1		;77c9   ; repite desde 0x77B8, 16 vueltas
	ld b,010h		;77cb   ; 16 vueltas
	dec c			;77cd
	jr nz,marca_lo_que_asoma_por_la_derecha_1		;77ce   ; no: atras, a 0x77B8
	ld bc,(0733eh)		;77d0   ; donde empieza la ventana en las letras
	ld hl,00580h		;77d4   ; las marcas de lo que cambia
	add hl,bc			;77d7   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ex de,hl			;77d8   ; HL pasa a DE: las marcas de lo que cambia
	ld bc,(07342h)		;77d9   ; donde empieza el fondo
	ld hl,00c80h		;77dd   ; el fondo
	add hl,bc			;77e0   ; el fondo + donde empieza el fondo
	ld ix,00c80h		;77e1   ; el fondo
	add ix,bc		;77e5   ; IX + BC
	call pinta_letras_del_fondo		;77e7   ; pinta letras del fondo
	jp corre_el_fondo_medio_paso_a_la_izquierda		;77ea   ; corre el fondo medio paso a la izquierda
marca_lo_que_asoma_por_la_izquierda:		; Marca lo que asoma por la izquierda
	ld bc,(0733eh)		;77ed   ; donde empieza la ventana en las letras
	ld ix,00900h		;77f1   ; el fondo y lo de delante, letra a letra
	add ix,bc		;77f5   ; IX + BC
	ld hl,00580h		;77f7   ; las marcas de lo que cambia
	add hl,bc			;77fa   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;77fb
	ld b,010h		;77fd   ; 16 vueltas
marca_lo_que_asoma_por_la_izquierda_1:
	ld a,(ix+000h)		;77ff
	or a			;7802   ; A es cero?
	jr z,marca_lo_que_asoma_por_la_izquierda_2		;7803   ; si: adelante, a 0x780D: 16 vueltas
	ld a,(ix-010h)		;7805
	or a			;7808   ; A es cero?
	jr nz,marca_lo_que_asoma_por_la_izquierda_2		;7809   ; no: adelante, a 0x780D: 16 vueltas
	set 0,(hl)		;780b   ; pone el bit 0 de las marcas de lo que cambia
marca_lo_que_asoma_por_la_izquierda_2:
	inc ix		;780d   ; IX al byte siguiente
	inc hl			;780f   ; HL al byte siguiente de las marcas de lo que cambia
	djnz marca_lo_que_asoma_por_la_izquierda_1		;7810   ; repite desde 0x77FF, 16 vueltas
	ld b,010h		;7812   ; 16 vueltas
	dec c			;7814
	jr nz,marca_lo_que_asoma_por_la_izquierda_1		;7815   ; no: atras, a 0x77FF
	ld bc,(0733eh)		;7817   ; donde empieza la ventana en las letras
	ld hl,00580h		;781b   ; las marcas de lo que cambia
	add hl,bc			;781e   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ex de,hl			;781f   ; HL pasa a DE: las marcas de lo que cambia
	ld bc,(07342h)		;7820   ; donde empieza el fondo
	ld hl,00c80h		;7824   ; el fondo
	add hl,bc			;7827   ; el fondo + donde empieza el fondo
	ld ix,00c80h		;7828   ; el fondo
	add ix,bc		;782c   ; IX + BC
	call pinta_letras_del_fondo		;782e   ; pinta letras del fondo
	jp corre_el_fondo_medio_paso_a_la_derecha		;7831   ; corre el fondo medio paso a la derecha
pinta_lo_que_se_ve:		; El fondo y lo de delante
	ld bc,(0733eh)		;7834   ; donde empieza la ventana en las letras
	ld hl,00580h		;7838   ; las marcas de lo que cambia
	add hl,bc			;783b   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ex de,hl			;783c   ; HL pasa a DE: las marcas de lo que cambia
	ld hl,00900h		;783d   ; el fondo y lo de delante, letra a letra
	add hl,bc			;7840   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ld ix,00c80h		;7841   ; el fondo
	ld bc,(07342h)		;7845   ; donde empieza el fondo
	add ix,bc		;7849   ; IX + BC
pinta_letras_del_fondo:		; Pinta letras del fondo
	exx			;784b   ; cambia al otro juego de registros: donde empieza la ventana en el bufer
	ld bc,(0733ch)		;784c   ; donde empieza la ventana en el bufer
	ld hl,01000h		;7850   ; el fondo ya mezclado
	add hl,bc			;7853   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ex de,hl			;7854   ; HL pasa a DE: el fondo ya mezclado
	ld bc,(0733eh)		;7855   ; donde empieza la ventana en las letras
	ld hl,01e8ch		;7859   ; las letras de las dos pantallas
	add hl,bc			;785c   ; las letras de las dos pantallas + donde empieza la ventana en las letras
	ld c,l			;785d   ; las letras de las dos pantallas, byte bajo, a C
	ld b,h			;785e   ; las letras de las dos pantallas, byte alto, a B
	exx			;785f   ; vuelve a los de antes: 16 vueltas
	ld c,01ch		;7860
pinta_letras_del_fondo_1:
	ld b,010h		;7862   ; 16 vueltas
pinta_letras_del_fondo_2:
	ld a,(de)			;7864   ; lee el byte que toca
	and 001h		;7865   ; A: solo los bits de 1
	jr nz,pinta_letras_del_fondo_3		;7867   ; no: adelante, a 0x7879
	inc de			;7869   ; DE al byte siguiente, para la proxima
	inc hl			;786a   ; HL al byte siguiente, para la proxima
	inc ix		;786b   ; IX al byte siguiente
	exx			;786d   ; cambia al otro juego de registros
	inc bc			;786e   ; BC, uno mas
	ld hl,000e0h		;786f   ; 0x00E0: a lo que se suma
	add hl,de			;7872   ; 0x00E0: a lo que se suma + el fondo ya mezclado
	ex de,hl			;7873   ; HL pasa a DE, y al reves
	exx			;7874   ; vuelve a los de antes
	djnz pinta_letras_del_fondo_2		;7875   ; repite desde 0x7864, 16 vueltas
	jr siguiente_fila_de_letras		;7877   ; siguiente fila de letras
pinta_letras_del_fondo_3:
	ld a,(de)			;7879   ; lee el byte que toca
	and 0feh		;787a   ; A: solo los bits de 0xFE
	ld (de),a			;787c   ; lo guarda donde apunta DE
	inc de			;787d   ; DE al byte siguiente, para la proxima
	ld a,(hl)			;787e   ; lee el byte que toca
	inc hl			;787f   ; HL al byte siguiente, para la proxima
	or a			;7880   ; las letras de las dos pantallas: es cero?
	jr nz,pinta_letras_del_fondo_4		;7881   ; no: adelante, a 0x7886
	ld a,(ix+000h)		;7883
pinta_letras_del_fondo_4:
	inc ix		;7886   ; IX al byte siguiente
	exx			;7888   ; cambia al otro juego de registros
	push bc			;7889   ; guarda BC: hace falta para otra cosa
	ld l,a			;788a
	ld h,025h		;788b
	ld a,(hl)			;788d   ; lee el byte que toca
	ld (bc),a			;788e
	ld h,000h		;788f   ; H a cero, para multiplicar solo L
	add hl,hl			;7891   ; HL x 2, y quedan 2
	add hl,hl			;7892   ; HL x 2, y quedan 1
	add hl,hl			;7893   ; HL x 2, y ya esta
	ld bc,02600h		;7894
	add hl,bc			;7897   ; HL + de ocho bytes
	ld bc,0001ch		;7898   ; 28: para sumarlo
	ex de,hl			;789b   ; HL pasa a DE, y al reves
	ld a,(de)			;789c   ; lee el byte que toca
	inc e			;789d   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;789e   ; lo guarda donde apunta HL
	add hl,bc			;789f   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78a0   ; lee el byte que toca
	inc e			;78a1   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;78a2   ; lo guarda donde apunta HL
	add hl,bc			;78a3   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78a4   ; lee el byte que toca
	inc e			;78a5   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;78a6   ; lo guarda donde apunta HL
	add hl,bc			;78a7   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78a8   ; lee el byte que toca
	inc e			;78a9   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;78aa   ; lo guarda donde apunta HL
	add hl,bc			;78ab   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78ac   ; lee el byte que toca
	inc e			;78ad   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;78ae   ; lo guarda donde apunta HL
	add hl,bc			;78af   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78b0   ; lee el byte que toca
	inc e			;78b1   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;78b2   ; lo guarda donde apunta HL
	add hl,bc			;78b3   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78b4   ; lee el byte que toca
	inc e			;78b5   ; de ocho bytes, byte bajo + 1
	ld (hl),a			;78b6   ; lo guarda donde apunta HL
	add hl,bc			;78b7   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(de)			;78b8   ; lee el byte que toca
	ld (hl),a			;78b9   ; lo guarda donde apunta HL
	add hl,bc			;78ba   ; el fondo ya mezclado + 28: para sumarlo
	ex de,hl			;78bb   ; HL pasa a DE, y al reves
	pop bc			;78bc   ; BC otra vez, como en 0x7889
	inc bc			;78bd   ; BC, uno mas
	exx			;78be   ; vuelve a los de antes
	djnz pinta_letras_del_fondo_2		;78bf   ; repite desde 0x7864, 16 vueltas
siguiente_fila_de_letras:		; Siguiente fila de letras
	exx			;78c1   ; cambia al otro juego de registros
	ex de,hl			;78c2   ; HL pasa a DE, y al reves
	ld de,00dffh		;78c3   ; 3583: para restarlo
	sbc hl,de		;78c6   ; 0x00E0: a lo que se suma - 3583: para restarlo
	ex de,hl			;78c8   ; HL pasa a DE, y al reves
	exx			;78c9   ; vuelve a los de antes
	dec c			;78ca
	jp nz,pinta_letras_del_fondo_1		;78cb   ; no: atras, a 0x7862: 16 vueltas
	ret			;78ce   ; fin de siguiente_fila_de_letras
corre_el_fondo_medio_paso_a_la_izquierda:		; Corre el fondo medio paso a la izquierda
	ld bc,(0733ch)		;78cf   ; donde empieza la ventana en el bufer
	ld hl,01000h		;78d3   ; el fondo ya mezclado
	add hl,bc			;78d6   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ld b,058h		;78d7   ; 88 vueltas
corre_el_fondo_medio_paso_a_la_izquierda_1:
	rrd		;78d9
	inc hl			;78db   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78dc
	inc hl			;78de   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78df
	inc hl			;78e1   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78e2
	inc hl			;78e4   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78e5
	inc hl			;78e7   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78e8
	inc hl			;78ea   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78eb
	inc hl			;78ed   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78ee
	inc hl			;78f0   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78f1
	inc hl			;78f3   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78f4
	inc hl			;78f6   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78f7
	inc hl			;78f9   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78fa
	inc hl			;78fc   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;78fd
	inc hl			;78ff   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;7900
	inc hl			;7902   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;7903
	inc hl			;7905   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;7906
	inc hl			;7908   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;7909
	inc hl			;790b   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;790c
	inc hl			;790e   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;790f
	inc hl			;7911   ; HL al byte siguiente de el fondo ya mezclado
	rrd		;7912
	inc hl			;7914   ; HL al byte siguiente, para la proxima
	rrd		;7915
	inc hl			;7917   ; HL al byte siguiente, para la proxima
	rrd		;7918
	inc hl			;791a   ; HL al byte siguiente, para la proxima
	rrd		;791b
	inc hl			;791d   ; HL al byte siguiente, para la proxima
	rrd		;791e
	inc hl			;7920   ; HL al byte siguiente, para la proxima
	rrd		;7921
	inc hl			;7923   ; HL al byte siguiente, para la proxima
	rrd		;7924
	inc hl			;7926   ; HL al byte siguiente, para la proxima
	rrd		;7927
	inc hl			;7929   ; HL al byte siguiente, para la proxima
	rrd		;792a
	inc hl			;792c   ; HL al byte siguiente, para la proxima
	djnz corre_el_fondo_medio_paso_a_la_izquierda_1		;792d   ; repite desde 0x78D9, 88 vueltas
	ret			;792f   ; fin de corre_el_fondo_medio_paso_a_la_izquierda
corre_el_fondo_medio_paso_a_la_derecha:		; Corre el fondo medio paso a la derecha
	ld bc,(0733ch)		;7930   ; donde empieza la ventana en el bufer
	ld hl,019a0h		;7934   ; 0x19A0: a lo que se suma
	add hl,bc			;7937   ; 0x19A0: a lo que se suma + donde empieza la ventana en el bufer
	ld b,058h		;7938   ; 88 vueltas
corre_el_fondo_medio_paso_a_la_derecha_1:
	dec hl			;793a   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;793b
	dec hl			;793d   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;793e
	dec hl			;7940   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7941
	dec hl			;7943   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7944
	dec hl			;7946   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7947
	dec hl			;7949   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;794a
	dec hl			;794c   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;794d
	dec hl			;794f   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7950
	dec hl			;7952   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7953
	dec hl			;7955   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7956
	dec hl			;7958   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7959
	dec hl			;795b   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;795c
	dec hl			;795e   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;795f
	dec hl			;7961   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7962
	dec hl			;7964   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7965
	dec hl			;7967   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7968
	dec hl			;796a   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;796b
	dec hl			;796d   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;796e
	dec hl			;7970   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7971
	dec hl			;7973   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7974
	dec hl			;7976   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7977
	dec hl			;7979   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;797a
	dec hl			;797c   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;797d
	dec hl			;797f   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7980
	dec hl			;7982   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7983
	dec hl			;7985   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7986
	dec hl			;7988   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;7989
	dec hl			;798b   ; HL, al byte de antes de 0x19A0: a lo que se suma
	rld		;798c
	djnz corre_el_fondo_medio_paso_a_la_derecha_1		;798e   ; repite desde 0x793A, 88 vueltas
	ret			;7990   ; fin de corre_el_fondo_medio_paso_a_la_derecha
interrupcion:		; Solo cuenta cuadros
	di			;7991   ; sin interrupciones mientras: al VDP
	push af			;7992   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;7993   ; al VDP
	and a			;7995   ; es cero? (al VDP)
	jp p,interrupcion_1		;7996   ; no es la interrupcion del VDP: no hay nada que contar
	and a			;7999   ; es cero? (al VDP)
	ld a,(079a7h)		;799a   ; los cuadros que hay que esperar
	sub 001h		;799d   ; los cuadros que hay que esperar - 1
	adc a,000h		;799f   ; los cuadros que hay que esperar + 0, con el acarreo
	ld (079a7h),a		;79a1   ; guarda los cuadros que hay que esperar
interrupcion_1:
	pop af			;79a4   ; A y banderas otra vez, como en 0x7992
	ei			;79a5   ; vuelven las interrupciones
	ret			;79a6   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS cuenta_de_cuadros: Cuenta de cuadros
;   0x79a7..0x79a9  (2 bytes)
DATA_cuenta_de_cuadros:
	defb 007h,000h	; 79a7

; ======================================================================
; CODIGO 0x79a9..0x8042  (1689 bytes)
; ======================================================================


numero_al_azar:		; Numero al azar
	ld bc,(07338h)		;79a9
	ld a,r		;79ad   ; un numero al azar: el registro R
	add a,a			;79af   ; un numero al azar + un numero al azar
	add a,c			;79b0   ; un numero al azar + un numero al azar + C
	add a,b			;79b1
	ld (07338h),a		;79b2
	ld a,(bc)			;79b5
	add a,c			;79b6
	sub b			;79b7
	ld (07339h),a		;79b8
	ret			;79bb   ; fin de numero_al_azar
lee_las_teclas:		; Y si se aprietan dos contrarias, ninguna
	ld a,(071c9h)		;79bc   ; la columna de Lorna
	and 001h		;79bf   ; la columna de Lorna: solo los bits de 1
	call z,0c309h		;79c1
	ld a,(0c362h)		;79c4   ; si se pulsa derecha
	ld b,a			;79c7   ; si se pulsa derecha, a B
	ld a,(0c361h)		;79c8   ; si se pulsa izquierda
	xor b			;79cb   ; si se pulsa izquierda, comparado, bit a bit, con si se pulsa derecha
	jr nz,lee_las_teclas_1		;79cc   ; no: adelante, a 0x79D4: si se pulsa arriba
	ld (0c362h),a		;79ce   ; guarda si se pulsa derecha
	ld (0c361h),a		;79d1   ; guarda si se pulsa izquierda
lee_las_teclas_1:
	ld a,(0c35fh)		;79d4   ; si se pulsa arriba
	ld b,a			;79d7   ; si se pulsa arriba, a B
	ld a,(0c360h)		;79d8   ; si se pulsa abajo
	xor b			;79db   ; si se pulsa abajo, comparado, bit a bit, con si se pulsa arriba
	jr nz,lee_las_teclas_2		;79dc   ; no: adelante, a 0x79E4
	ld (0c35fh),a		;79de   ; guarda si se pulsa arriba
	ld (0c360h),a		;79e1   ; guarda si se pulsa abajo
lee_las_teclas_2:
	ld hl,071c6h		;79e4
	ld c,003h		;79e7
lee_las_teclas_3:
	ld a,(hl)			;79e9   ; lee el byte que toca
	inc hl			;79ea   ; HL al byte siguiente, para la proxima
	or a			;79eb   ; A es cero?
	jr z,lee_las_teclas_8		;79ec   ; si: adelante, a 0x7A2C: cuantas fichas de enemigos hay
	ld b,a			;79ee
lee_las_teclas_4:
	push bc			;79ef   ; guarda BC mientras llama a la BIOS
	push hl			;79f0   ; guarda HL mientras llama a la BIOS
	push hl			;79f1   ; guarda HL mientras llama a la BIOS
	ld e,(hl)			;79f2   ; E, byte bajo de la direccion leida
	inc hl			;79f3   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;79f4   ; D, byte alto de la direccion leida
	dec hl			;79f5   ; HL, al byte de antes
	ld (079fbh),de		;79f6   ; lo escribe dentro de la instruccion de 0x79FA
	call 0003fh		;79fa
	pop hl			;79fd   ; HL otra vez, como en 0x79F1
	jr nc,lee_las_teclas_5		;79fe   ; no: adelante, a 0x7A04
	pop hl			;7a00   ; HL otra vez, como en 0x79F0
	pop bc			;7a01   ; BC otra vez, como en 0x79EF
	jr lee_las_teclas_6		;7a02   ; adelante, a 0x7A1B
lee_las_teclas_5:
	inc hl			;7a04   ; HL al byte siguiente, para la proxima
	inc hl			;7a05   ; HL al byte siguiente, para la proxima
	ld (07a10h),sp		;7a06   ; lo escribe dentro de la instruccion de 0x7A0F
	di			;7a0a   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;7a0b
	pop de			;7a0c   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;7a0d   ; saca BC, que se guardo antes de llegar aqui
	pop af			;7a0e   ; saca A y banderas, que se guardo antes de llegar aqui
	ld sp,0003fh		;7a0f   ; el numero se escribe aqui desde 0x7A06
	ei			;7a12   ; vuelven las interrupciones
	call marca_donde_pega		;7a13   ; segun el dibujo
	call pinta_una_figura		;7a16   ; con su mascara, y recortada
	pop hl			;7a19   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;7a1a   ; saca BC, que se guardo antes de llegar aqui
lee_las_teclas_6:
	ld a,(0707ah)		;7a1b
	or a			;7a1e   ; sin acarreo
	ld a,000h		;7a1f
	ld (0707ah),a		;7a21
	jr nz,lee_las_teclas_7		;7a24   ; no: adelante, a 0x7A2A: cuantas fichas de enemigos hay
	ld de,00014h		;7a26   ; 20: para sumarlo
	add hl,de			;7a29   ; HL + 20: para sumarlo
lee_las_teclas_7:
	djnz lee_las_teclas_4		;7a2a   ; repite desde 0x79EF, B vueltas
lee_las_teclas_8:
	ld hl,0707bh		;7a2c   ; cuantas fichas de enemigos hay
	dec c			;7a2f
	ld a,c			;7a30
	cp 002h		;7a31   ; 2?
	jp z,lee_las_teclas_3		;7a33   ; si: atras, a 0x79E9
	ld hl,07203h		;7a36
	or a			;7a39   ; A es cero?
	jp nz,lee_las_teclas_3		;7a3a   ; no: atras, a 0x79E9
	ret			;7a3d   ; fin de lee_las_teclas
sube_la_pantalla:		; Del bufer a la VRAM
	ld de,(0733ch)		;7a3e   ; donde empieza la ventana en el bufer
	ld hl,01000h		;7a42   ; el fondo ya mezclado
	add hl,de			;7a45   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ld de,01003h		;7a46
	call 0c600h		;7a49
	exx			;7a4c   ; cambia al otro juego de registros: donde empieza la ventana en las letras
	ld hl,01e9ch		;7a4d   ; 0x1E9C: a lo que se suma
	ld de,(0733eh)		;7a50   ; donde empieza la ventana en las letras
	add hl,de			;7a54   ; 0x1E9C: a lo que se suma + donde empieza la ventana en las letras
	ld b,010h		;7a55
	ld c,006h		;7a57
sube_unas_columnas:		; Sube unas columnas
	di			;7a59   ; sin interrupciones: va a usar la pila o el VDP
	ld a,b			;7a5a
	sub c			;7a5b
	jr nc,sube_unas_columnas_1		;7a5c   ; no: adelante, a 0x7A60
	ld c,b			;7a5e
	xor a			;7a5f   ; A a cero, y sin acarreo
sube_unas_columnas_1:
	ld b,a			;7a60
	exx			;7a61   ; cambia al otro juego de registros
	push hl			;7a62   ; guarda HL: el bucle lo gasta
	inc hl			;7a63   ; HL al byte siguiente, para la proxima
	push de			;7a64   ; guarda DE: el bucle lo gasta
	exx			;7a65   ; vuelve a los de antes
	push bc			;7a66   ; guarda BC: el bucle lo gasta
	push hl			;7a67   ; guarda HL: el bucle lo gasta
	ld a,01ah		;7a68
sube_unas_columnas_2:
	ex af,af'			;7a6a   ; guarda A en el otro juego
	exx			;7a6b   ; cambia al otro juego de registros
	push hl			;7a6c   ; guarda HL: hace falta para otra cosa
	push de			;7a6d   ; guarda DE: hace falta para otra cosa
	push de			;7a6e   ; guarda DE: hace falta para otra cosa
	ex de,hl			;7a6f   ; HL pasa a DE, y al reves
	call 0c453h		;7a70
	ex de,hl			;7a73   ; HL pasa a DE, y al reves
	exx			;7a74   ; vuelve a los de antes
	pop de			;7a75   ; DE otra vez, como en 0x7A6E
	ld a,c			;7a76
	exx			;7a77   ; cambia al otro juego de registros
	ld de,0001bh		;7a78   ; 27: para sumarlo
	ld c,098h		;7a7b
sube_unas_columnas_3:
	outi		;7a7d
	add hl,de			;7a7f   ; HL + 27: para sumarlo
	outi		;7a80
	add hl,de			;7a82   ; 27: para sumarlo + 27: para sumarlo
	outi		;7a83
	add hl,de			;7a85   ; 27: para sumarlo + 27: para sumarlo
	outi		;7a86
	add hl,de			;7a88   ; 27: para sumarlo + 27: para sumarlo
	outi		;7a89
	add hl,de			;7a8b   ; 27: para sumarlo + 27: para sumarlo
	outi		;7a8c
	add hl,de			;7a8e   ; 27: para sumarlo + 27: para sumarlo
	outi		;7a8f
	add hl,de			;7a91   ; 27: para sumarlo + 27: para sumarlo
	outi		;7a92
	add hl,de			;7a94   ; 27: para sumarlo + 27: para sumarlo
	dec a			;7a95
	jr nz,sube_unas_columnas_3		;7a96   ; no: atras, a 0x7A7D
	pop de			;7a98   ; DE otra vez, como en 0x7A6D
	ld hl,00040h		;7a99   ; 0x0040: a lo que se suma
	add hl,de			;7a9c   ; 0x0040: a lo que se suma + DE
	ex de,hl			;7a9d   ; HL pasa a DE, y al reves
	pop hl			;7a9e   ; HL otra vez, como en 0x7A6C
	inc hl			;7a9f   ; HL al byte siguiente, para la proxima
	exx			;7aa0   ; vuelve a los de antes
	push bc			;7aa1   ; guarda BC: el bucle lo gasta
	ex de,hl			;7aa2   ; HL pasa a DE, y al reves
	ld a,h			;7aa3   ; 0x0040: a lo que se suma, byte alto, a A
	add a,020h		;7aa4   ; 0x0040: a lo que se suma, byte alto + 0x20
	ld h,a			;7aa6   ; 0x0040: a lo que se suma, byte alto, a H
	call 0c453h		;7aa7
	ex de,hl			;7aaa   ; HL pasa a DE, y al reves
	push hl			;7aab   ; guarda HL: el bucle lo gasta
	ld b,c			;7aac
	ld c,098h		;7aad
sube_unas_columnas_4:
	ld a,(hl)			;7aaf   ; lee el byte que toca
	inc hl			;7ab0   ; HL al byte siguiente, para la proxima
	out (c),a		;7ab1
	nop			;7ab3
	nop			;7ab4
	out (c),a		;7ab5
	nop			;7ab7
	nop			;7ab8
	out (c),a		;7ab9
	nop			;7abb
	nop			;7abc
	out (c),a		;7abd
	nop			;7abf
	nop			;7ac0
	out (c),a		;7ac1
	nop			;7ac3
	nop			;7ac4
	out (c),a		;7ac5
	nop			;7ac7
	nop			;7ac8
	out (c),a		;7ac9
	nop			;7acb
	nop			;7acc
	out (c),a		;7acd
	nop			;7acf
	nop			;7ad0
	djnz sube_unas_columnas_4		;7ad1   ; repite desde 0x7AAF, B vueltas
	pop hl			;7ad3   ; HL otra vez, como en 0x7AAB
	ld bc,00010h		;7ad4   ; 16: para sumarlo
	add hl,bc			;7ad7   ; HL + 16: para sumarlo
	pop bc			;7ad8   ; BC otra vez, como en 0x7AA1
	ex af,af'			;7ad9   ; recupera el A guardado
	dec a			;7ada
	jr nz,sube_unas_columnas_2		;7adb   ; no: atras, a 0x7A6A
	pop hl			;7add   ; HL otra vez, como en 0x7A67
	pop bc			;7ade   ; BC otra vez, como en 0x7A66
	ld a,b			;7adf
	ld b,000h		;7ae0   ; B a cero: solo cuenta C
	add hl,bc			;7ae2   ; HL + BC
	ld b,a			;7ae3
	ld a,c			;7ae4
	exx			;7ae5   ; cambia al otro juego de registros
	cp 008h		;7ae6   ; 8?
	jr z,sube_unas_columnas_5		;7ae8   ; si: adelante, a 0x7AF7
	pop de			;7aea   ; DE otra vez, como en 0x7A64
	ld hl,007f0h		;7aeb   ; 0x07F0: a lo que se suma
	add hl,de			;7aee   ; 0x07F0: a lo que se suma + DE
	ex de,hl			;7aef   ; HL pasa a DE, y al reves
	pop hl			;7af0   ; HL otra vez, como en 0x7A62
	ld bc,00540h		;7af1   ; 1344: para sumarlo
	add hl,bc			;7af4   ; HL + 1344: para sumarlo
	jr sube_unas_columnas_6		;7af5   ; adelante, a 0x7B02
sube_unas_columnas_5:
	pop de			;7af7   ; saca DE, que se guardo antes de llegar aqui
	ld hl,00800h		;7af8   ; 0x0800: a lo que se suma
	add hl,de			;7afb   ; 0x0800: a lo que se suma + DE
	ex de,hl			;7afc   ; HL pasa a DE, y al reves
	pop hl			;7afd   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00700h		;7afe   ; 1792: para sumarlo
	add hl,bc			;7b01   ; HL + 1792: para sumarlo
sube_unas_columnas_6:
	exx			;7b02   ; vuelve a los de antes
	ld a,b			;7b03   ; 1792: para sumarlo, byte alto, a A
	or a			;7b04   ; 1792: para sumarlo, byte alto: es cero?
	ld c,008h		;7b05
	jp nz,sube_unas_columnas		;7b07   ; no: sube unas columnas
	ei			;7b0a   ; vuelven las interrupciones
	ret			;7b0b   ; fin de sube_unas_columnas
pinta_una_figura:		; Con su mascara, y recortada
	push bc			;7b0c   ; guarda BC: hace falta para otra cosa (la lista de figuras)
	ld l,a			;7b0d
	ld h,000h		;7b0e   ; H a cero, para multiplicar solo L
	add hl,hl			;7b10   ; HL x 2, y quedan 1
	add hl,hl			;7b11   ; HL x 2, y ya esta
	ld bc,032e4h		;7b12   ; la lista de figuras
	add hl,bc			;7b15   ; HL + la lista de figuras
	ld c,(hl)			;7b16   ; C, byte bajo de la direccion leida
	inc hl			;7b17   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;7b18   ; B, byte alto de la direccion leida
	inc hl			;7b19   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7b1a   ; lee el byte que toca
	inc hl			;7b1b   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7b1c   ; H, de la lista de figuras
	ld l,a			;7b1d   ; la lista de figuras, a L
	exx			;7b1e   ; cambia al otro juego de registros: la columna de la camara
	pop bc			;7b1f   ; BC otra vez: la columna de la camara
	ld a,(0733ah)		;7b20   ; la columna de la camara
	ld e,a			;7b23   ; la columna de la camara, a E
	ld a,(0733bh)		;7b24   ; la pantalla de la camara
	sub c			;7b27   ; la pantalla de la camara - C
	neg		;7b28   ; A, con el signo cambiado
	add a,a			;7b2a   ; de medias letras a puntos, para saber cuanto hay que correrla
	add a,a			;7b2b   ; de medias letras a puntos, para saber cuanto hay que correrla
	ld c,a			;7b2c
	add a,a			;7b2d   ; de medias letras a puntos, para saber cuanto hay que correrla
	add a,a			;7b2e   ; de medias letras a puntos, para saber cuanto hay que correrla
	add a,a			;7b2f   ; de medias letras a puntos, para saber cuanto hay que correrla
	sub c			;7b30
	sub e			;7b31   ; A - la columna de la camara
	exx			;7b32   ; vuelve a los de antes
	add a,e			;7b33   ; A + la columna de la camara
	ld e,a			;7b34
	push hl			;7b35   ; guarda HL: el bucle lo gasta
	push bc			;7b36   ; guarda BC: el bucle lo gasta
	ld a,b			;7b37
	ld b,c			;7b38
	ld c,a			;7b39
	xor a			;7b3a   ; A a cero, y sin acarreo
pinta_una_figura_1:
	add a,c			;7b3b
	djnz pinta_una_figura_1		;7b3c   ; repite desde 0x7B3B, B vueltas
	ld c,a			;7b3e
	add hl,bc			;7b3f   ; HL + BC
	pop bc			;7b40   ; BC otra vez, como en 0x7B36
	exx			;7b41   ; cambia al otro juego de registros
	pop hl			;7b42   ; HL otra vez, como en 0x7B35
	ld e,b			;7b43
	exx			;7b44   ; vuelve a los de antes
	ld a,b			;7b45
	ex af,af'			;7b46   ; guarda A en el otro juego
	ld a,d			;7b47
	cp 080h		;7b48   ; 0x80?
	jr nc,pinta_una_figura_2		;7b4a   ; no: adelante, a 0x7B65
	ld a,b			;7b4c
	add a,a			;7b4d   ; cada fila de la figura, por ocho lineas
	add a,a			;7b4e   ; cada fila de la figura, por ocho lineas
	add a,a			;7b4f   ; cada fila de la figura, por ocho lineas
	add a,d			;7b50
	cp 080h		;7b51   ; 0x80?
	jr c,pinta_una_figura_3		;7b53   ; si: adelante, a 0x7B83
	ld a,d			;7b55
	and 0f8h		;7b56   ; A: solo los bits de 0xF8
	ld d,a			;7b58
	ld a,080h		;7b59   ; 0x80 menos D
	sub d			;7b5b   ; 0x80 menos D - D
	srl a		;7b5c   ; A: entre 2
	srl a		;7b5e   ; A: entre 2
	srl a		;7b60   ; A: entre 2
	ld b,a			;7b62
	jr pinta_una_figura_3		;7b63   ; adelante, a 0x7B83
pinta_una_figura_2:
	neg		;7b65   ; A, con el signo cambiado
	srl a		;7b67   ; A: entre 2
	srl a		;7b69   ; A: entre 2
	srl a		;7b6b   ; A: entre 2
	ld d,a			;7b6d
	jr z,pinta_una_figura_3		;7b6e   ; si: adelante, a 0x7B83
	cp b			;7b70
	ret nc			;7b71   ; sale de pinta_una_figura si es mayor o igual
	ld a,b			;7b72
	sub d			;7b73
	ld b,a			;7b74
	ld a,d			;7b75
	exx			;7b76   ; cambia al otro juego de registros: cuenta las filas que se ven
	ex de,hl			;7b77   ; HL pasa a DE, y al reves
	exx			;7b78   ; vuelve a los de antes: cuenta las filas que se ven
	push bc			;7b79   ; guarda BC mientras llama a cuenta_las_filas_que_se_ven
	call cuenta_las_filas_que_se_ven		;7b7a   ; cuenta las filas que se ven
	pop bc			;7b7d   ; BC otra vez, como en 0x7B79
	exx			;7b7e   ; cambia al otro juego de registros
	ex de,hl			;7b7f   ; HL pasa a DE, y al reves
	exx			;7b80   ; vuelve a los de antes
	ld d,000h		;7b81
pinta_una_figura_3:
	exx			;7b83   ; cambia al otro juego de registros
	ld a,e			;7b84
	exx			;7b85   ; vuelve a los de antes
	or a			;7b86   ; A es cero?
	jp nz,pinta_una_figura_corrida_9		;7b87   ; no: adelante, a 0x7D56
	ld a,e			;7b8a
	cp 01ch		;7b8b   ; 0x1C?
	jr nc,pinta_una_figura_4		;7b8d   ; no: adelante, a 0x7B9A
	add a,c			;7b8f
	cp 01ch		;7b90   ; 0x1C?
	jr c,pinta_una_figura_6		;7b92   ; si: adelante, a 0x7BB7: pinta una figura corrida
	ld a,01ch		;7b94   ; 0x1C menos E
	sub e			;7b96   ; 0x1C menos E - E
	ld c,a			;7b97
	jr pinta_una_figura_6		;7b98   ; adelante, a 0x7BB7: pinta una figura corrida
pinta_una_figura_4:
	neg		;7b9a   ; A, con el signo cambiado
	cp c			;7b9c
	ret nc			;7b9d   ; sale de pinta_una_figura si es mayor o igual
	ld e,a			;7b9e
	ld a,c			;7b9f
	sub e			;7ba0
	ld c,a			;7ba1
	exx			;7ba2   ; cambia al otro juego de registros
	ex de,hl			;7ba3   ; HL pasa a DE, y al reves
	exx			;7ba4   ; vuelve a los de antes
	push bc			;7ba5   ; guarda BC mientras llama a cuenta_las_filas_que_se_ven
	ld b,e			;7ba6
	ex af,af'			;7ba7   ; recupera el A guardado
	ld c,a			;7ba8
	ex af,af'			;7ba9   ; guarda A en el otro juego
	xor a			;7baa   ; A a cero, para cuenta las filas que se ven
pinta_una_figura_5:
	add a,c			;7bab
	djnz pinta_una_figura_5		;7bac   ; repite desde 0x7BAB, B vueltas: cuenta las filas que se ven
	call cuenta_las_filas_que_se_ven		;7bae   ; cuenta las filas que se ven
	pop bc			;7bb1   ; BC otra vez, como en 0x7BA5
	exx			;7bb2   ; cambia al otro juego de registros: pinta una figura corrida
	ex de,hl			;7bb3   ; HL pasa a DE, y al reves
	exx			;7bb4   ; vuelve a los de antes: pinta una figura corrida
	ld e,000h		;7bb5
pinta_una_figura_6:
	call pinta_una_figura_corrida		;7bb7   ; pinta una figura corrida
	push hl			;7bba   ; guarda HL: hace falta para otra cosa
	push de			;7bbb   ; guarda DE: hace falta para otra cosa
	ld a,d			;7bbc
	srl d		;7bbd   ; D: entre 2
	srl d		;7bbf   ; D: entre 2
	srl d		;7bc1   ; D: entre 2
	and 007h		;7bc3   ; A: solo los bits de 7
	cp 004h		;7bc5   ; 4?
	jr c,pinta_una_figura_7		;7bc7   ; si: adelante, a 0x7BCA
	inc d			;7bc9
pinta_una_figura_7:
	ld a,e			;7bca
	ld l,a			;7bcb
	ld h,000h		;7bcc   ; H a cero, para multiplicar solo L
	add hl,hl			;7bce   ; HL x 2, y quedan 3
	add hl,hl			;7bcf   ; HL x 2, y quedan 2
	add hl,hl			;7bd0   ; HL x 2, y quedan 1
	add hl,hl			;7bd1   ; HL x 2, y ya esta
	ld e,d			;7bd2
	ld d,000h		;7bd3   ; D a cero: solo cuenta E
	add hl,de			;7bd5   ; HL + DE
	ld de,01e8ch		;7bd6   ; las letras de las dos pantallas
	add hl,de			;7bd9   ; HL + las letras de las dos pantallas
	ld de,(0733eh)		;7bda   ; donde empieza la ventana en las letras
	add hl,de			;7bde   ; las letras de las dos pantallas + donde empieza la ventana en las letras
	push hl			;7bdf   ; guarda HL: hace falta para otra cosa
	exx			;7be0   ; cambia al otro juego de registros
	ex de,hl			;7be1   ; HL pasa a DE, y al reves
	pop hl			;7be2   ; HL otra vez, como en 0x7BDF
	exx			;7be3   ; vuelve a los de antes
	pop de			;7be4   ; DE otra vez, como en 0x7BBB
	ld a,d			;7be5
	push de			;7be6   ; guarda DE: hace falta para otra cosa
	ld l,a			;7be7
	ld h,000h		;7be8   ; H a cero, para multiplicar solo L
	add hl,hl			;7bea   ; HL x 2, y quedan 1
	add hl,hl			;7beb   ; HL x 2, y ya esta
	ld e,l			;7bec
	ld d,h			;7bed   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7bee   ; HL x 2, y quedan 2
	add hl,hl			;7bef   ; HL x 2, y quedan 1
	add hl,hl			;7bf0   ; HL x 2, y ya esta
	sbc hl,de		;7bf1   ; HL - DE
	pop de			;7bf3   ; DE otra vez: el fondo ya mezclado
	ld d,000h		;7bf4   ; D a cero: solo cuenta E
	add hl,de			;7bf6   ; HL + DE
	ld de,01000h		;7bf7   ; el fondo ya mezclado
	add hl,de			;7bfa   ; HL + el fondo ya mezclado
	ld de,(0733ch)		;7bfb   ; donde empieza la ventana en el bufer
	add hl,de			;7bff   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ex de,hl			;7c00   ; HL pasa a DE: donde empieza la ventana en el bufer
	pop hl			;7c01   ; HL otra vez, como en 0x7BBA
	ex af,af'			;7c02   ; recupera el A guardado
	sub b			;7c03
	ld (07c9eh),a		;7c04   ; lo escribe dentro de la instruccion de 0x7C9D
pinta_una_figura_8:
	push bc			;7c07   ; guarda BC: hace falta para otra cosa
	exx			;7c08   ; cambia al otro juego de registros
	push hl			;7c09   ; guarda HL, que saldra en BC
	exx			;7c0a   ; vuelve a los de antes
	push de			;7c0b   ; guarda DE, que saldra en BC
	ld (07c91h),sp		;7c0c   ; lo escribe dentro de la instruccion de 0x7C90
	di			;7c10   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;7c11
	ex de,hl			;7c12   ; HL pasa a DE, y al reves
	ld de,0001ch		;7c13
	ld a,b			;7c16
pinta_una_figura_9:
	ex af,af'			;7c17   ; guarda A en el otro juego
	exx			;7c18   ; cambia al otro juego de registros
	ld a,(de)			;7c19   ; lee el byte que toca
	inc de			;7c1a   ; DE al byte siguiente, para la proxima
	cp 011h		;7c1b   ; 0x11?
	jr nz,pinta_una_figura_10		;7c1d   ; no: adelante, a 0x7C2B
	inc hl			;7c1f   ; HL al byte siguiente, para la proxima
	exx			;7c20   ; vuelve a los de antes
	ld bc,000e0h		;7c21   ; 224: para sumarlo
	add hl,bc			;7c24   ; el fondo ya mezclado + 224: para sumarlo
	ex af,af'			;7c25   ; recupera el A guardado
	dec a			;7c26
	jr nz,pinta_una_figura_9		;7c27   ; no: atras, a 0x7C17
	jr pinta_una_figura_13		;7c29   ; adelante, a 0x7C89
pinta_una_figura_10:
	bit 0,a		;7c2b   ; bit 0 de A?
	jr z,pinta_una_figura_11		;7c2d   ; no: adelante, a 0x7C4E
	and 0feh		;7c2f   ; A: solo los bits de 0xFE
	ld (hl),a			;7c31   ; lo guarda donde apunta HL
	inc hl			;7c32   ; HL al byte siguiente, que es el que toca
	exx			;7c33   ; cambia al otro juego de registros
	pop bc			;7c34   ; BC, con lo que habia en DE
	ld (hl),c			;7c35   ; guarda C en el fondo ya mezclado
	add hl,de			;7c36   ; el fondo ya mezclado + DE
	ld (hl),b			;7c37   ; guarda B en el fondo ya mezclado
	add hl,de			;7c38   ; el fondo ya mezclado + DE
	pop bc			;7c39   ; BC, con lo que habia en HL
	ld (hl),c			;7c3a   ; guarda C en el fondo ya mezclado
	add hl,de			;7c3b   ; el fondo ya mezclado + DE
	ld (hl),b			;7c3c   ; guarda B en el fondo ya mezclado
	add hl,de			;7c3d   ; el fondo ya mezclado + DE
	pop bc			;7c3e   ; BC otra vez, como en 0x7C07
	ld (hl),c			;7c3f   ; guarda C en el fondo ya mezclado
	add hl,de			;7c40   ; el fondo ya mezclado + DE
	ld (hl),b			;7c41   ; guarda B en el fondo ya mezclado
	add hl,de			;7c42   ; el fondo ya mezclado + DE
	pop bc			;7c43   ; saca BC, que se guardo antes de llegar aqui
	ld (hl),c			;7c44   ; guarda C en el fondo ya mezclado
	add hl,de			;7c45   ; el fondo ya mezclado + DE
	ld (hl),b			;7c46   ; guarda B en el fondo ya mezclado
	add hl,de			;7c47   ; el fondo ya mezclado + DE
	ex af,af'			;7c48   ; guarda A en el otro juego
	dec a			;7c49
	jr nz,pinta_una_figura_9		;7c4a   ; no: atras, a 0x7C17
	jr pinta_una_figura_13		;7c4c   ; adelante, a 0x7C89
pinta_una_figura_11:
	cp 010h		;7c4e   ; 0x10?
	jr z,pinta_una_figura_12		;7c50   ; si: adelante, a 0x7C53
	ld (hl),a			;7c52   ; lo guarda donde apunta HL
pinta_una_figura_12:
	inc hl			;7c53   ; HL al byte siguiente, que es el que toca
	exx			;7c54   ; vuelve a los de antes
	pop bc			;7c55   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c56   ; lee el byte que toca
	and c			;7c57   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c58   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c59   ; lo guarda donde apunta HL
	add hl,de			;7c5a   ; el fondo ya mezclado + DE
	pop bc			;7c5b   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c5c   ; lee el byte que toca
	and c			;7c5d   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c5e   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c5f   ; lo guarda donde apunta HL
	add hl,de			;7c60   ; el fondo ya mezclado + DE
	pop bc			;7c61   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c62   ; lee el byte que toca
	and c			;7c63   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c64   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c65   ; lo guarda donde apunta HL
	add hl,de			;7c66   ; el fondo ya mezclado + DE
	pop bc			;7c67   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c68   ; lee el byte que toca
	and c			;7c69   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c6a   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c6b   ; lo guarda donde apunta HL
	add hl,de			;7c6c   ; el fondo ya mezclado + DE
	pop bc			;7c6d   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c6e   ; lee el byte que toca
	and c			;7c6f   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c70   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c71   ; lo guarda donde apunta HL
	add hl,de			;7c72   ; el fondo ya mezclado + DE
	pop bc			;7c73   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c74   ; lee el byte que toca
	and c			;7c75   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c76   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c77   ; lo guarda donde apunta HL
	add hl,de			;7c78   ; el fondo ya mezclado + DE
	pop bc			;7c79   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c7a   ; lee el byte que toca
	and c			;7c7b   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c7c   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c7d   ; lo guarda donde apunta HL
	add hl,de			;7c7e   ; el fondo ya mezclado + DE
	pop bc			;7c7f   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;7c80   ; lee el byte que toca
	and c			;7c81   ; el fondo ya mezclado, solo lo comun con C
	or b			;7c82   ; el fondo ya mezclado, junto con B
	ld (hl),a			;7c83   ; lo guarda donde apunta HL
	add hl,de			;7c84   ; el fondo ya mezclado + DE
	ex af,af'			;7c85   ; recupera el A guardado
	dec a			;7c86
	jr nz,pinta_una_figura_9		;7c87   ; no: atras, a 0x7C17
pinta_una_figura_13:
	ld (07c8eh),sp		;7c89   ; lo escribe dentro de la instruccion de 0x7C8D
	ld hl,05053h		;7c8d   ; el numero se escribe aqui desde 0x7C89
	ld sp,0003fh		;7c90   ; el numero se escribe aqui desde 0x7C0C
	ei			;7c93   ; vuelven las interrupciones
	pop de			;7c94   ; saca DE, que se guardo antes de llegar aqui
	inc de			;7c95   ; DE al byte siguiente, para la proxima
	exx			;7c96   ; cambia al otro juego de registros
	pop hl			;7c97   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00010h		;7c98   ; 16: para sumarlo
	add hl,bc			;7c9b   ; HL + 16: para sumarlo
	exx			;7c9c   ; vuelve a los de antes: cuenta las filas que se ven
	ld a,03fh		;7c9d   ; el numero se escribe aqui desde 0x7C04
	or a			;7c9f   ; el numero se escribe aqui desde 0x7C04: es cero?
	call nz,cuenta_las_filas_que_se_ven		;7ca0   ; cuenta las filas que se ven
	pop bc			;7ca3   ; saca BC, que se guardo antes de llegar aqui
	dec c			;7ca4
	jp nz,pinta_una_figura_8		;7ca5   ; no: atras, a 0x7C07
	ret			;7ca8   ; fin de pinta_una_figura
pinta_una_figura_corrida:		; Pinta una figura corrida
	ld a,d			;7ca9
	and 007h		;7caa   ; A: solo los bits de 7
	jr z,pinta_una_figura_corrida_5		;7cac   ; si: adelante, a 0x7D06
	push bc			;7cae   ; guarda BC: el bucle lo gasta
	push de			;7caf   ; guarda DE: el bucle lo gasta
	push hl			;7cb0   ; guarda HL: el bucle lo gasta
	ex af,af'			;7cb1   ; guarda A en el otro juego
	ld l,a			;7cb2
	ex af,af'			;7cb3   ; recupera el A guardado
	ld a,l			;7cb4
	sub b			;7cb5
	ld (07cfbh),a		;7cb6   ; lo escribe dentro de la instruccion de 0x7CFA
	inc b			;7cb9
	srl d		;7cba   ; D: entre 2
	srl d		;7cbc   ; D: entre 2
	srl d		;7cbe   ; D: entre 2
	ld a,e			;7cc0
	ld l,a			;7cc1
	ld h,000h		;7cc2   ; H a cero, para multiplicar solo L
	add hl,hl			;7cc4   ; HL x 2, y quedan 3
	add hl,hl			;7cc5   ; HL x 2, y quedan 2
	add hl,hl			;7cc6   ; HL x 2, y quedan 1
	add hl,hl			;7cc7   ; HL x 2, y ya esta
	ld e,d			;7cc8
	ld d,000h		;7cc9   ; D a cero: solo cuenta E
	add hl,de			;7ccb   ; HL + DE
	ld de,00580h		;7ccc   ; las marcas de lo que cambia
	add hl,de			;7ccf   ; HL + las marcas de lo que cambia
	ld de,(0733eh)		;7cd0   ; donde empieza la ventana en las letras
	add hl,de			;7cd4   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;7cd5   ; cambia al otro juego de registros
	push hl			;7cd6   ; guarda HL, que saldra en IX
	exx			;7cd7   ; vuelve a los de antes
	pop ix		;7cd8   ; IX, con lo que habia en HL
	ld e,c			;7cda
	ld d,b			;7cdb
	ld a,010h		;7cdc   ; 0x10 menos D
	sub d			;7cde   ; 0x10 menos D - D
	ld (07cf8h),a		;7cdf   ; lo escribe dentro de la instruccion de 0x7CF7
	ld a,011h		;7ce2
pinta_una_figura_corrida_1:
	ld b,d			;7ce4
	ld c,011h		;7ce5
pinta_una_figura_corrida_2:
	cp c			;7ce7
	ld c,(ix+000h)		;7ce8
	inc ix		;7ceb   ; IX al byte siguiente
	jr nz,pinta_una_figura_corrida_3		;7ced   ; no: adelante, a 0x7CF2
	cp c			;7cef
	jr z,pinta_una_figura_corrida_4		;7cf0   ; si: adelante, a 0x7CF4
pinta_una_figura_corrida_3:
	set 0,(hl)		;7cf2   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_corrida_4:
	inc hl			;7cf4   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_corrida_2		;7cf5   ; repite desde 0x7CE7, B vueltas
	ld c,03fh		;7cf7   ; el numero se escribe aqui desde 0x7CDF
	add hl,bc			;7cf9   ; las marcas de lo que cambia + BC
	ld c,03fh		;7cfa   ; el numero se escribe aqui desde 0x7CB6
	dec bc			;7cfc   ; BC, al byte de antes
	add ix,bc		;7cfd   ; IX + BC
	dec e			;7cff
	jr nz,pinta_una_figura_corrida_1		;7d00   ; no: atras, a 0x7CE4
	pop hl			;7d02   ; HL otra vez, como en 0x7CB0
	pop de			;7d03   ; DE otra vez, como en 0x7CAF
	pop bc			;7d04   ; BC otra vez, como en 0x7CAE
	ret			;7d05   ; fin de pinta_una_figura_corrida
pinta_una_figura_corrida_5:
	push bc			;7d06   ; guarda BC: el bucle lo gasta
	push de			;7d07   ; guarda DE: el bucle lo gasta
	push hl			;7d08   ; guarda HL: el bucle lo gasta
	ex af,af'			;7d09   ; guarda A en el otro juego
	ld l,a			;7d0a
	ex af,af'			;7d0b   ; recupera el A guardado
	ld a,l			;7d0c
	sub b			;7d0d
	ld (07d4ch),a		;7d0e   ; lo escribe dentro de la instruccion de 0x7D4B
	srl d		;7d11   ; D: entre 2
	srl d		;7d13   ; D: entre 2
	srl d		;7d15   ; D: entre 2
	ld a,e			;7d17
	ld l,a			;7d18
	ld h,000h		;7d19   ; H a cero, para multiplicar solo L
	add hl,hl			;7d1b   ; HL x 2, y quedan 3
	add hl,hl			;7d1c   ; HL x 2, y quedan 2
	add hl,hl			;7d1d   ; HL x 2, y quedan 1
	add hl,hl			;7d1e   ; HL x 2, y ya esta
	ld e,d			;7d1f
	ld d,000h		;7d20   ; D a cero: solo cuenta E
	add hl,de			;7d22   ; HL + DE
	ld de,00580h		;7d23   ; las marcas de lo que cambia
	add hl,de			;7d26   ; HL + las marcas de lo que cambia
	ld de,(0733eh)		;7d27   ; donde empieza la ventana en las letras
	add hl,de			;7d2b   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;7d2c   ; cambia al otro juego de registros
	push hl			;7d2d   ; guarda HL, que saldra en IX
	exx			;7d2e   ; vuelve a los de antes
	pop ix		;7d2f   ; IX, con lo que habia en HL
	ld e,c			;7d31
	ld d,b			;7d32
	ld a,010h		;7d33   ; 0x10 menos D
	sub d			;7d35   ; 0x10 menos D - D
	ld (07d49h),a		;7d36   ; lo escribe dentro de la instruccion de 0x7D48
	ld a,080h		;7d39
pinta_una_figura_corrida_6:
	ld b,d			;7d3b
pinta_una_figura_corrida_7:
	cp (ix+000h)		;7d3c
	inc ix		;7d3f   ; IX al byte siguiente
	jr z,pinta_una_figura_corrida_8		;7d41   ; si: adelante, a 0x7D45
	set 0,(hl)		;7d43   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_corrida_8:
	inc hl			;7d45   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_corrida_7		;7d46   ; repite desde 0x7D3C, B vueltas
	ld c,03fh		;7d48   ; el numero se escribe aqui desde 0x7D36
	add hl,bc			;7d4a   ; las marcas de lo que cambia + BC
	ld c,03fh		;7d4b   ; el numero se escribe aqui desde 0x7D0E
	add ix,bc		;7d4d   ; IX + BC
	dec e			;7d4f
	jr nz,pinta_una_figura_corrida_6		;7d50   ; no: atras, a 0x7D3B
	pop hl			;7d52   ; HL otra vez, como en 0x7D08
	pop de			;7d53   ; DE otra vez, como en 0x7D07
	pop bc			;7d54   ; BC otra vez, como en 0x7D06
	ret			;7d55   ; fin de pinta_una_figura_corrida
pinta_una_figura_corrida_9:
	ld a,e			;7d56
	cp 01ch		;7d57   ; 0x1C?
	jr nc,pinta_una_figura_corrida_11		;7d59   ; no: adelante, a 0x7D7B
	add a,c			;7d5b
	sub 01ch		;7d5c   ; A - 0x1C
	jr c,pinta_una_figura_corrida_12		;7d5e   ; si: adelante, a 0x7D85: pinta una figura del reves
	jr z,pinta_una_figura_corrida_12		;7d60   ; si: adelante, a 0x7D85: pinta una figura del reves
	exx			;7d62   ; cambia al otro juego de registros
	ex de,hl			;7d63   ; HL pasa a DE, y al reves
	exx			;7d64   ; vuelve a los de antes
	push bc			;7d65   ; guarda BC mientras llama a cuenta_las_filas_que_se_ven
	ld b,a			;7d66
	ex af,af'			;7d67   ; guarda A en el otro juego
	ld c,a			;7d68
	ex af,af'			;7d69   ; recupera el A guardado
	xor a			;7d6a   ; A a cero, para cuenta las filas que se ven
pinta_una_figura_corrida_10:
	add a,c			;7d6b
	djnz pinta_una_figura_corrida_10		;7d6c   ; repite desde 0x7D6B, B vueltas: cuenta las filas que se ven
	call cuenta_las_filas_que_se_ven		;7d6e   ; cuenta las filas que se ven
	pop bc			;7d71   ; BC otra vez, como en 0x7D65
	exx			;7d72   ; cambia al otro juego de registros
	ex de,hl			;7d73   ; HL pasa a DE, y al reves
	exx			;7d74   ; vuelve a los de antes
	ld a,01ch		;7d75   ; 0x1C menos E
	sub e			;7d77   ; 0x1C menos E - E
	ld c,a			;7d78
	jr pinta_una_figura_corrida_12		;7d79   ; adelante, a 0x7D85: pinta una figura del reves
pinta_una_figura_corrida_11:
	neg		;7d7b   ; A, con el signo cambiado
	cp c			;7d7d
	ret nc			;7d7e   ; sale de pinta_una_figura_corrida si es mayor o igual
	ld e,a			;7d7f
	ld a,c			;7d80
	sub e			;7d81
	ld c,a			;7d82
	ld e,000h		;7d83
pinta_una_figura_corrida_12:
	call pinta_una_figura_del_reves		;7d85   ; pinta una figura del reves
	ld a,c			;7d88
	add a,e			;7d89
	dec a			;7d8a
	ld e,a			;7d8b
	push hl			;7d8c   ; guarda HL: hace falta para otra cosa
	push de			;7d8d   ; guarda DE: hace falta para otra cosa
	ld a,d			;7d8e
	srl d		;7d8f   ; D: entre 2
	srl d		;7d91   ; D: entre 2
	srl d		;7d93   ; D: entre 2
	and 007h		;7d95   ; A: solo los bits de 7
	cp 004h		;7d97   ; 4?
	jr c,pinta_una_figura_corrida_13		;7d99   ; si: adelante, a 0x7D9C
	inc d			;7d9b
pinta_una_figura_corrida_13:
	ld a,e			;7d9c
	ld l,a			;7d9d
	ld h,000h		;7d9e   ; H a cero, para multiplicar solo L
	add hl,hl			;7da0   ; HL x 2, y quedan 3
	add hl,hl			;7da1   ; HL x 2, y quedan 2
	add hl,hl			;7da2   ; HL x 2, y quedan 1
	add hl,hl			;7da3   ; HL x 2, y ya esta
	ld e,d			;7da4
	ld d,000h		;7da5   ; D a cero: solo cuenta E
	add hl,de			;7da7   ; HL + DE
	ld de,01e8ch		;7da8   ; las letras de las dos pantallas
	add hl,de			;7dab   ; HL + las letras de las dos pantallas
	ld de,(0733eh)		;7dac   ; donde empieza la ventana en las letras
	add hl,de			;7db0   ; las letras de las dos pantallas + donde empieza la ventana en las letras
	push hl			;7db1   ; guarda HL: hace falta para otra cosa
	exx			;7db2   ; cambia al otro juego de registros
	ex de,hl			;7db3   ; HL pasa a DE, y al reves
	pop hl			;7db4   ; HL otra vez, como en 0x7DB1
	exx			;7db5   ; vuelve a los de antes
	pop de			;7db6   ; DE otra vez, como en 0x7D8D
	ld a,d			;7db7
	push de			;7db8   ; guarda DE: hace falta para otra cosa
	ld l,a			;7db9
	ld h,000h		;7dba   ; H a cero, para multiplicar solo L
	add hl,hl			;7dbc   ; HL x 2, y quedan 1
	add hl,hl			;7dbd   ; HL x 2, y ya esta
	ld e,l			;7dbe
	ld d,h			;7dbf   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7dc0   ; HL x 2, y quedan 2
	add hl,hl			;7dc1   ; HL x 2, y quedan 1
	add hl,hl			;7dc2   ; HL x 2, y ya esta
	sbc hl,de		;7dc3   ; HL - DE
	pop de			;7dc5   ; DE otra vez: el fondo ya mezclado
	ld d,000h		;7dc6   ; D a cero: solo cuenta E
	add hl,de			;7dc8   ; HL + DE
	ld de,01000h		;7dc9   ; el fondo ya mezclado
	add hl,de			;7dcc   ; HL + el fondo ya mezclado
	ld de,(0733ch)		;7dcd   ; donde empieza la ventana en el bufer
	add hl,de			;7dd1   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ex de,hl			;7dd2   ; HL pasa a DE: donde empieza la ventana en el bufer
	pop hl			;7dd3   ; HL otra vez, como en 0x7D8C
	ex af,af'			;7dd4   ; guarda A en el otro juego
	sub b			;7dd5
	ld (07ecbh),a		;7dd6   ; lo escribe dentro de la instruccion de 0x7ECA
pinta_una_figura_corrida_14:
	push bc			;7dd9   ; guarda BC, que saldra en DE
	exx			;7dda   ; cambia al otro juego de registros
	push hl			;7ddb   ; guarda HL, que saldra en DE
	exx			;7ddc   ; vuelve a los de antes
	push de			;7ddd   ; guarda DE: hace falta para otra cosa
	ld (07ebdh),sp		;7dde   ; lo escribe dentro de la instruccion de 0x7EBC
	di			;7de2   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;7de3
	ex de,hl			;7de4   ; HL pasa a DE, y al reves
	ld de,0001ch		;7de5
	ld a,b			;7de8
pinta_una_figura_corrida_15:
	ex af,af'			;7de9   ; recupera el A guardado
	exx			;7dea   ; cambia al otro juego de registros
	ld a,(de)			;7deb   ; lee el byte que toca
	inc de			;7dec   ; DE al byte siguiente, para la proxima
	cp 011h		;7ded   ; 0x11?
	jr nz,pinta_una_figura_corrida_16		;7def   ; no: adelante, a 0x7DFE
	inc hl			;7df1   ; HL al byte siguiente, para la proxima
	exx			;7df2   ; vuelve a los de antes
	ld bc,000e0h		;7df3   ; 224: para sumarlo
	add hl,bc			;7df6   ; el fondo ya mezclado + 224: para sumarlo
	ex af,af'			;7df7   ; guarda A en el otro juego
	dec a			;7df8
	jr nz,pinta_una_figura_corrida_15		;7df9   ; no: atras, a 0x7DE9
	jp pinta_una_figura_corrida_19		;7dfb   ; adelante, a 0x7EB5
pinta_una_figura_corrida_16:
	bit 0,a		;7dfe   ; bit 0 de A?
	jr z,pinta_una_figura_corrida_17		;7e00   ; no: adelante, a 0x7E3F
	and 0feh		;7e02   ; A: solo los bits de 0xFE
	ld (hl),a			;7e04   ; lo guarda donde apunta HL
	inc hl			;7e05   ; HL al byte siguiente, para la proxima
	exx			;7e06   ; cambia al otro juego de registros
	ld b,023h		;7e07
	pop de			;7e09   ; DE otra vez, como en 0x7DDD
	ld c,e			;7e0a
	ld a,(bc)			;7e0b
	ld (hl),a			;7e0c   ; lo guarda donde apunta HL
	ld c,d			;7e0d
	ld de,0001ch		;7e0e   ; 28: para sumarlo
	add hl,de			;7e11   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(bc)			;7e12
	ld (hl),a			;7e13   ; lo guarda donde apunta HL
	add hl,de			;7e14   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e15   ; DE, con lo que habia en HL
	ld c,e			;7e16
	ld a,(bc)			;7e17
	ld (hl),a			;7e18   ; lo guarda donde apunta HL
	ld c,d			;7e19
	ld de,0001ch		;7e1a   ; 28: para sumarlo
	add hl,de			;7e1d   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(bc)			;7e1e
	ld (hl),a			;7e1f   ; lo guarda donde apunta HL
	add hl,de			;7e20   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e21   ; DE, con lo que habia en BC
	ld c,e			;7e22
	ld a,(bc)			;7e23
	ld (hl),a			;7e24   ; lo guarda donde apunta HL
	ld c,d			;7e25
	ld de,0001ch		;7e26   ; 28: para sumarlo
	add hl,de			;7e29   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(bc)			;7e2a
	ld (hl),a			;7e2b   ; lo guarda donde apunta HL
	add hl,de			;7e2c   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e2d   ; saca DE, que se guardo antes de llegar aqui
	ld c,e			;7e2e
	ld a,(bc)			;7e2f
	ld (hl),a			;7e30   ; lo guarda donde apunta HL
	ld c,d			;7e31
	ld de,0001ch		;7e32   ; 28: para sumarlo
	add hl,de			;7e35   ; el fondo ya mezclado + 28: para sumarlo
	ld a,(bc)			;7e36
	ld (hl),a			;7e37   ; lo guarda donde apunta HL
	add hl,de			;7e38   ; el fondo ya mezclado + 28: para sumarlo
	ex af,af'			;7e39   ; recupera el A guardado
	dec a			;7e3a
	jr nz,pinta_una_figura_corrida_15		;7e3b   ; no: atras, a 0x7DE9
	jr pinta_una_figura_corrida_19		;7e3d   ; adelante, a 0x7EB5
pinta_una_figura_corrida_17:
	cp 010h		;7e3f   ; 0x10?
	jr z,pinta_una_figura_corrida_18		;7e41   ; si: adelante, a 0x7E44
	ld (hl),a			;7e43   ; lo guarda donde apunta HL
pinta_una_figura_corrida_18:
	inc hl			;7e44   ; HL al byte siguiente, para la proxima
	exx			;7e45   ; vuelve a los de antes
	ld b,023h		;7e46
	pop de			;7e48   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e49
	ld a,(bc)			;7e4a
	ld d,a			;7e4b
	ld c,e			;7e4c
	ld a,(bc)			;7e4d
	and (hl)			;7e4e   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e4f
	ld (hl),a			;7e50   ; lo guarda donde apunta HL
	ld de,0001ch		;7e51   ; 28: para sumarlo
	add hl,de			;7e54   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e55   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e56
	ld a,(bc)			;7e57
	ld d,a			;7e58
	ld c,e			;7e59
	ld a,(bc)			;7e5a
	and (hl)			;7e5b   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e5c
	ld (hl),a			;7e5d   ; lo guarda donde apunta HL
	ld de,0001ch		;7e5e   ; 28: para sumarlo
	add hl,de			;7e61   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e62   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e63
	ld a,(bc)			;7e64
	ld d,a			;7e65
	ld c,e			;7e66
	ld a,(bc)			;7e67
	and (hl)			;7e68   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e69
	ld (hl),a			;7e6a   ; lo guarda donde apunta HL
	ld de,0001ch		;7e6b   ; 28: para sumarlo
	add hl,de			;7e6e   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e6f   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e70
	ld a,(bc)			;7e71
	ld d,a			;7e72
	ld c,e			;7e73
	ld a,(bc)			;7e74
	and (hl)			;7e75   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e76
	ld (hl),a			;7e77   ; lo guarda donde apunta HL
	ld de,0001ch		;7e78   ; 28: para sumarlo
	add hl,de			;7e7b   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e7c   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e7d
	ld a,(bc)			;7e7e
	ld d,a			;7e7f
	ld c,e			;7e80
	ld a,(bc)			;7e81
	and (hl)			;7e82   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e83
	ld (hl),a			;7e84   ; lo guarda donde apunta HL
	ld de,0001ch		;7e85   ; 28: para sumarlo
	add hl,de			;7e88   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e89   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e8a
	ld a,(bc)			;7e8b
	ld d,a			;7e8c
	ld c,e			;7e8d
	ld a,(bc)			;7e8e
	and (hl)			;7e8f   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e90
	ld (hl),a			;7e91   ; lo guarda donde apunta HL
	ld de,0001ch		;7e92   ; 28: para sumarlo
	add hl,de			;7e95   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7e96   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7e97
	ld a,(bc)			;7e98
	ld d,a			;7e99
	ld c,e			;7e9a
	ld a,(bc)			;7e9b
	and (hl)			;7e9c   ; A, solo lo comun con el fondo ya mezclado
	or d			;7e9d
	ld (hl),a			;7e9e   ; lo guarda donde apunta HL
	ld de,0001ch		;7e9f   ; 28: para sumarlo
	add hl,de			;7ea2   ; el fondo ya mezclado + 28: para sumarlo
	pop de			;7ea3   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;7ea4
	ld a,(bc)			;7ea5
	ld d,a			;7ea6
	ld c,e			;7ea7
	ld a,(bc)			;7ea8
	and (hl)			;7ea9   ; A, solo lo comun con el fondo ya mezclado
	or d			;7eaa
	ld (hl),a			;7eab   ; lo guarda donde apunta HL
	ld de,0001ch		;7eac   ; 28: para sumarlo
	add hl,de			;7eaf   ; el fondo ya mezclado + 28: para sumarlo
	ex af,af'			;7eb0   ; guarda A en el otro juego
	dec a			;7eb1
	jp nz,pinta_una_figura_corrida_15		;7eb2   ; no: atras, a 0x7DE9
pinta_una_figura_corrida_19:
	ld (07ebah),sp		;7eb5   ; lo escribe dentro de la instruccion de 0x7EB9
	ld hl,05053h		;7eb9   ; el numero se escribe aqui desde 0x7EB5
	ld sp,0003fh		;7ebc   ; el numero se escribe aqui desde 0x7DDE
	ei			;7ebf   ; vuelven las interrupciones
	pop de			;7ec0   ; saca DE, que se guardo antes de llegar aqui
	dec de			;7ec1   ; DE, al byte de antes
	exx			;7ec2   ; cambia al otro juego de registros
	pop hl			;7ec3   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00010h		;7ec4   ; 16: para restarlo
	sbc hl,bc		;7ec7   ; HL - 16: para restarlo
	exx			;7ec9   ; vuelve a los de antes: cuenta las filas que se ven
	ld a,03fh		;7eca   ; el numero se escribe aqui desde 0x7DD6
	or a			;7ecc   ; el numero se escribe aqui desde 0x7DD6: es cero?
	call nz,cuenta_las_filas_que_se_ven		;7ecd   ; cuenta las filas que se ven
	pop bc			;7ed0   ; saca BC, que se guardo antes de llegar aqui
	dec c			;7ed1
	jp nz,pinta_una_figura_corrida_14		;7ed2   ; no: atras, a 0x7DD9
	ret			;7ed5   ; fin de pinta_una_figura_corrida
pinta_una_figura_del_reves:		; Pinta una figura del reves
	ld a,d			;7ed6
	and 007h		;7ed7   ; A: solo los bits de 7
	jr z,pinta_una_figura_del_reves_5		;7ed9   ; si: adelante, a 0x7F37
	push bc			;7edb   ; guarda BC: el bucle lo gasta
	push de			;7edc   ; guarda DE: el bucle lo gasta
	push hl			;7edd   ; guarda HL: el bucle lo gasta
	ex af,af'			;7ede   ; guarda A en el otro juego
	ld l,a			;7edf
	ex af,af'			;7ee0   ; recupera el A guardado
	ld a,l			;7ee1
	sub b			;7ee2
	ld (07f2ch),a		;7ee3   ; lo escribe dentro de la instruccion de 0x7F2B
	inc b			;7ee6
	srl d		;7ee7   ; D: entre 2
	srl d		;7ee9   ; D: entre 2
	srl d		;7eeb   ; D: entre 2
	ld a,e			;7eed
	add a,c			;7eee
	dec a			;7eef
	ld l,a			;7ef0
	ld h,000h		;7ef1   ; H a cero, para multiplicar solo L
	add hl,hl			;7ef3   ; HL x 2, y quedan 3
	add hl,hl			;7ef4   ; HL x 2, y quedan 2
	add hl,hl			;7ef5   ; HL x 2, y quedan 1
	add hl,hl			;7ef6   ; HL x 2, y ya esta
	ld e,d			;7ef7
	ld d,000h		;7ef8   ; D a cero: solo cuenta E
	add hl,de			;7efa   ; HL + DE
	ld de,00580h		;7efb   ; las marcas de lo que cambia
	add hl,de			;7efe   ; HL + las marcas de lo que cambia
	ld de,(0733eh)		;7eff   ; donde empieza la ventana en las letras
	add hl,de			;7f03   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;7f04   ; cambia al otro juego de registros
	push hl			;7f05   ; guarda HL, que saldra en IX
	exx			;7f06   ; vuelve a los de antes
	pop ix		;7f07   ; IX, con lo que habia en HL
	ld e,c			;7f09
	ld d,b			;7f0a
	ld a,010h		;7f0b   ; 0x10, para lo escribe dentro de la instruccion de 0x7F26
	add a,d			;7f0d   ; 0x10 + D
	ld (07f27h),a		;7f0e   ; lo escribe dentro de la instruccion de 0x7F26
	ld a,011h		;7f11
pinta_una_figura_del_reves_1:
	ld b,d			;7f13
	ld c,011h		;7f14
pinta_una_figura_del_reves_2:
	cp c			;7f16
	ld c,(ix+000h)		;7f17
	inc ix		;7f1a   ; IX al byte siguiente
	jr nz,pinta_una_figura_del_reves_3		;7f1c   ; no: adelante, a 0x7F21
	cp c			;7f1e
	jr z,pinta_una_figura_del_reves_4		;7f1f   ; si: adelante, a 0x7F23
pinta_una_figura_del_reves_3:
	set 0,(hl)		;7f21   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_del_reves_4:
	inc hl			;7f23   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_del_reves_2		;7f24   ; repite desde 0x7F16, B vueltas
	ld c,03fh		;7f26   ; el numero se escribe aqui desde 0x7F0E
	and a			;7f28   ; quita el acarreo antes de restar
	sbc hl,bc		;7f29   ; las marcas de lo que cambia - BC
	ld c,03fh		;7f2b   ; el numero se escribe aqui desde 0x7EE3
	dec bc			;7f2d   ; BC, al byte de antes
	add ix,bc		;7f2e   ; IX + BC
	dec e			;7f30
	jr nz,pinta_una_figura_del_reves_1		;7f31   ; no: atras, a 0x7F13
	pop hl			;7f33   ; HL otra vez, como en 0x7EDD
	pop de			;7f34   ; DE otra vez, como en 0x7EDC
	pop bc			;7f35   ; BC otra vez, como en 0x7EDB
	ret			;7f36   ; fin de pinta_una_figura_del_reves
pinta_una_figura_del_reves_5:
	push bc			;7f37   ; guarda BC: el bucle lo gasta
	push de			;7f38   ; guarda DE: el bucle lo gasta
	push hl			;7f39   ; guarda HL: el bucle lo gasta
	ex af,af'			;7f3a   ; guarda A en el otro juego
	ld l,a			;7f3b
	ex af,af'			;7f3c   ; recupera el A guardado
	ld a,l			;7f3d
	sub b			;7f3e
	ld (07f81h),a		;7f3f   ; lo escribe dentro de la instruccion de 0x7F80
	srl d		;7f42   ; D: entre 2
	srl d		;7f44   ; D: entre 2
	srl d		;7f46   ; D: entre 2
	ld a,e			;7f48
	add a,c			;7f49
	dec a			;7f4a
	ld l,a			;7f4b
	ld h,000h		;7f4c   ; H a cero, para multiplicar solo L
	add hl,hl			;7f4e   ; HL x 2, y quedan 3
	add hl,hl			;7f4f   ; HL x 2, y quedan 2
	add hl,hl			;7f50   ; HL x 2, y quedan 1
	add hl,hl			;7f51   ; HL x 2, y ya esta
	ld e,d			;7f52
	ld d,000h		;7f53   ; D a cero: solo cuenta E
	add hl,de			;7f55   ; HL + DE
	ld de,00580h		;7f56   ; las marcas de lo que cambia
	add hl,de			;7f59   ; HL + las marcas de lo que cambia
	ld de,(0733eh)		;7f5a   ; donde empieza la ventana en las letras
	add hl,de			;7f5e   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;7f5f   ; cambia al otro juego de registros
	push hl			;7f60   ; guarda HL, que saldra en IX
	exx			;7f61   ; vuelve a los de antes
	pop ix		;7f62   ; IX, con lo que habia en HL
	ld e,c			;7f64
	ld d,b			;7f65
	ld a,010h		;7f66   ; 0x10, para lo escribe dentro de la instruccion de 0x7F7B
	add a,d			;7f68   ; 0x10 + D
	ld (07f7ch),a		;7f69   ; lo escribe dentro de la instruccion de 0x7F7B
	ld a,080h		;7f6c
pinta_una_figura_del_reves_6:
	ld b,d			;7f6e
pinta_una_figura_del_reves_7:
	cp (ix+000h)		;7f6f
	inc ix		;7f72   ; IX al byte siguiente
	jr z,pinta_una_figura_del_reves_8		;7f74   ; si: adelante, a 0x7F78
	set 0,(hl)		;7f76   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_del_reves_8:
	inc hl			;7f78   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_del_reves_7		;7f79   ; repite desde 0x7F6F, B vueltas
	ld c,03fh		;7f7b   ; el numero se escribe aqui desde 0x7F69
	and a			;7f7d   ; quita el acarreo antes de restar
	sbc hl,bc		;7f7e   ; las marcas de lo que cambia - BC
	ld c,03fh		;7f80   ; el numero se escribe aqui desde 0x7F3F
	add ix,bc		;7f82   ; IX + BC
	dec e			;7f84
	jr nz,pinta_una_figura_del_reves_6		;7f85   ; no: atras, a 0x7F6E
	pop hl			;7f87   ; HL otra vez, como en 0x7F39
	pop de			;7f88   ; DE otra vez, como en 0x7F38
	pop bc			;7f89   ; BC otra vez, como en 0x7F37
	ret			;7f8a   ; fin de pinta_una_figura_del_reves
cuenta_las_filas_que_se_ven:		; Cuenta las filas que se ven
	exx			;7f8b   ; cambia al otro juego de registros
	ld b,a			;7f8c
	ld c,000h		;7f8d
cuenta_las_filas_que_se_ven_1:
	ld a,(de)			;7f8f   ; lee el byte que toca
	inc de			;7f90   ; DE al byte siguiente, para la proxima
	cp 011h		;7f91   ; 0x11?
	jr z,cuenta_las_filas_que_se_ven_2		;7f93   ; si: adelante, a 0x7F9B: cuatro bytes por casilla
	inc c			;7f95
	and 001h		;7f96   ; A: solo los bits de 1
	jr nz,cuenta_las_filas_que_se_ven_2		;7f98   ; no: adelante, a 0x7F9B: cuatro bytes por casilla
	inc c			;7f9a
cuenta_las_filas_que_se_ven_2:
	djnz cuenta_las_filas_que_se_ven_1		;7f9b   ; repite desde 0x7F8F, B vueltas
	ld a,c			;7f9d
	exx			;7f9e   ; vuelve a los de antes: cuatro bytes por casilla
	add a,a			;7f9f   ; cuatro bytes por casilla: mascara y puntos, dos y dos
	add a,a			;7fa0   ; cuatro bytes por casilla: mascara y puntos, dos y dos
	ld c,a			;7fa1
	ld b,000h		;7fa2   ; 0 vueltas
	add hl,bc			;7fa4   ; HL + BC
	add hl,bc			;7fa5   ; HL + BC
	ret			;7fa6   ; fin de cuenta_las_filas_que_se_ven
quita_las_marcas:		; Quita las marcas
	ld hl,0c302h		;7fa7   ; la energia
	ld a,(hl)			;7faa   ; lee la energia
	inc hl			;7fab   ; HL al byte siguiente de la energia
	ld b,(hl)			;7fac   ; B, de la energia
	sub b			;7fad   ; la energia - la energia
	ret z			;7fae   ; sale de quita_las_marcas si es cero
	jr c,quita_las_marcas_1		;7faf   ; si: adelante, a 0x7FB9
	cp 005h		;7fb1   ; la energia - la energia: 5?
	jr c,quita_las_marcas_2		;7fb3   ; si: adelante, a 0x7FBF
	ld a,004h		;7fb5
	jr quita_las_marcas_2		;7fb7   ; adelante, a 0x7FBF
quita_las_marcas_1:
	cp 0fch		;7fb9   ; la energia - la energia: 0xFC?
	jr nc,quita_las_marcas_2		;7fbb   ; no: adelante, a 0x7FBF
	ld a,0fch		;7fbd   ; 0xFC, para guardarlo en la energia
quita_las_marcas_2:
	add a,b			;7fbf   ; 0xFC, para guardarlo en la energia + la energia
	ld (hl),a			;7fc0   ; lo guarda en la energia
	cp 03fh		;7fc1   ; 0xFC + la energia: 0x3F?
	jr c,quita_las_marcas_3		;7fc3   ; si: adelante, a 0x7FC7
	ld a,03fh		;7fc5
quita_las_marcas_3:
	di			;7fc7   ; sin interrupciones: va a usar la pila o el VDP
	push af			;7fc8   ; guarda A y banderas: hace falta para otra cosa
	ld de,09a0ah		;7fc9
	call 0c600h		;7fcc
	pop af			;7fcf   ; A y banderas otra vez, como en 0x7FC8
	ld c,a			;7fd0
	srl a		;7fd1   ; entre 8: A y banderas otra vez, como
	srl a		;7fd3   ; entre 8: A y banderas otra vez, como
	srl a		;7fd5   ; entre 8: A y banderas otra vez, como
	ld b,a			;7fd7
	jr z,quita_las_marcas_5		;7fd8   ; si: adelante, a 0x7FF5: mascaras de borde
	ld a,0ffh		;7fda
quita_las_marcas_4:
	ex de,hl			;7fdc   ; HL pasa a DE, y al reves
	ld e,a			;7fdd
	call 0c453h		;7fde
	ld a,e			;7fe1
	out (098h),a		;7fe2   ; a la VRAM
	nop			;7fe4
	nop			;7fe5
	nop			;7fe6
	out (098h),a		;7fe7   ; a la VRAM
	nop			;7fe9
	nop			;7fea
	nop			;7feb
	out (098h),a		;7fec   ; a la VRAM
	ld de,00040h		;7fee   ; 64: para sumarlo
	add hl,de			;7ff1   ; HL + 64: para sumarlo
	ex de,hl			;7ff2   ; HL pasa a DE, y al reves
	djnz quita_las_marcas_4		;7ff3   ; repite desde 0x7FDC, B vueltas: a la VRAM
quita_las_marcas_5:
	ld a,c			;7ff5
	and 007h		;7ff6   ; A: solo los bits de 7
	jr z,quita_las_marcas_6		;7ff8   ; si: adelante, a 0x8019
	ld hl,08042h		;7ffa   ; mascaras de borde
	push bc			;7ffd   ; guarda BC: hace falta para otra cosa
	ld c,a			;7ffe
	add hl,bc			;7fff   ; mascaras de borde + BC
	ld a,(hl)			;8000   ; lee mascaras de borde
	ex de,hl			;8001   ; HL pasa a DE: mascaras de borde
	ld e,a			;8002   ; mascaras de borde, a E
	call 0c453h		;8003
	ld a,e			;8006
	out (098h),a		;8007   ; a la VRAM
	nop			;8009
	nop			;800a
	nop			;800b
	out (098h),a		;800c   ; a la VRAM
	nop			;800e
	nop			;800f
	nop			;8010
	out (098h),a		;8011   ; a la VRAM
	ld de,00040h		;8013   ; 64: para sumarlo
	add hl,de			;8016   ; HL + 64: para sumarlo
	ex de,hl			;8017   ; HL pasa a DE, y al reves
	pop bc			;8018   ; BC otra vez, como en 0x7FFD
quita_las_marcas_6:
	ld a,03fh		;8019   ; 0x3F menos C
	sub c			;801b   ; 0x3F menos C - C
	srl a		;801c   ; A: entre 2
	srl a		;801e   ; A: entre 2
	srl a		;8020   ; A: entre 2
	jr z,quita_las_marcas_8		;8022   ; si: adelante, a 0x8040
	ld b,a			;8024
	ld a,000h		;8025
quita_las_marcas_7:
	ex de,hl			;8027   ; HL pasa a DE, y al reves
	ld e,a			;8028
	call 0c453h		;8029
	ld a,e			;802c
	out (098h),a		;802d   ; a la VRAM
	nop			;802f
	nop			;8030
	nop			;8031
	out (098h),a		;8032   ; a la VRAM
	nop			;8034
	nop			;8035
	nop			;8036
	out (098h),a		;8037   ; a la VRAM
	ld de,00040h		;8039   ; 64: para sumarlo
	add hl,de			;803c   ; HL + 64: para sumarlo
	ex de,hl			;803d   ; HL pasa a DE, y al reves
	djnz quita_las_marcas_7		;803e   ; repite desde 0x8027, B vueltas: a la VRAM
quita_las_marcas_8:
	ei			;8040   ; vuelven las interrupciones
	ret			;8041   ; fin de quita_las_marcas

; ----------------------------------------------------------------------
; DATOS mascaras_de_borde: Mascaras de borde
;   0x8042..0x804a  (8 bytes)
DATA_mascaras_de_borde:
	defb 000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 8042  ........

; ======================================================================
; CODIGO 0x804a..0x808a  (64 bytes)
; ======================================================================


cuenta_las_vidas:		; De una en una
	ld hl,0c306h		;804a   ; las vidas
	ld a,(hl)			;804d   ; lee las vidas
	sub 001h		;804e   ; las vidas - 1
	adc a,000h		;8050   ; las vidas + 0, con el acarreo
	inc hl			;8052   ; HL al byte siguiente de las vidas
	ld b,(hl)			;8053   ; B, de las vidas
	cp b			;8054   ; las vidas, contra las vidas
	ret z			;8055   ; sale de cuenta_las_vidas si es igual
	jr c,cuenta_las_vidas_1		;8056   ; si: adelante, a 0x805A
	inc b			;8058   ; las vidas + 1
	inc b			;8059   ; las vidas + 1
cuenta_las_vidas_1:
	dec b			;805a   ; las vidas - 1
	ld (hl),b			;805b   ; guarda las vidas en las vidas
	ld a,004h		;805c   ; 4, a comparar con las vidas
	cp b			;805e   ; 4, a comparar con las vidas, contra las vidas
	jr nc,cuenta_las_vidas_2		;805f   ; no: adelante, a 0x8062
	ld b,a			;8061   ; 4, a comparar con las vidas, a B
cuenta_las_vidas_2:
	di			;8062   ; sin interrupciones mientras: dieciseis bytes por calavera
	push bc			;8063   ; guarda BC: hace falta para otra cosa (dieciseis bytes por calavera)
	ld de,0b001h		;8064
	call 0c600h		;8067
	pop bc			;806a   ; BC otra vez: dieciseis bytes por calavera
	ld a,b			;806b
	add a,a			;806c   ; dieciseis bytes por calavera
	add a,a			;806d   ; dieciseis bytes por calavera
	add a,a			;806e   ; dieciseis bytes por calavera
	add a,a			;806f   ; dieciseis bytes por calavera
	ld c,a			;8070
	ld b,000h		;8071   ; B a cero: solo cuenta C
	ld hl,0808ah		;8073   ; cuatro dibujos
	add hl,bc			;8076   ; cuatro dibujos + BC
	di			;8077   ; sin interrupciones: va a usar la pila o el VDP
	ex de,hl			;8078   ; HL pasa a DE: cuatro dibujos
	call 0c453h		;8079
	ex de,hl			;807c   ; HL pasa a DE, y al reves
	ld a,010h		;807d
	ld c,098h		;807f
cuenta_las_vidas_3:
	outi		;8081
	nop			;8083
	nop			;8084
	dec a			;8085
	jr nz,cuenta_las_vidas_3		;8086   ; no: atras, a 0x8081
	ei			;8088   ; vuelven las interrupciones
	ret			;8089   ; fin de cuenta_las_vidas

; ----------------------------------------------------------------------
; DATOS calaveras_de_las_vidas: Cuatro dibujos
;   0x808a..0x80ca  (64 bytes)
DATA_calaveras_de_las_vidas:
	defb 0ffh,0abh,003h,000h,03ch,066h,042h,042h,042h,0e7h,0e7h,0e7h,07eh,03ch,000h,000h	; 808a  ....<fBBB...~<..
	defb 0ffh,0abh,003h,000h,018h,03ch,008h,008h,008h,01ch,01ch,01ch,01ch,03ch,000h,000h	; 809a  .....<.......<..
	defb 0ffh,0abh,003h,000h,01ch,026h,044h,004h,008h,038h,070h,0e0h,0feh,0feh,000h,000h	; 80aa  .....&D..8p.....
	defb 0ffh,0abh,003h,000h,07eh,046h,00ch,008h,01ch,00eh,047h,0c7h,0feh,03ch,000h,000h	; 80ba  ....~F....G..<..

; ======================================================================
; CODIGO 0x80ca..0x813b  (113 bytes)
; ======================================================================


mueve_la_barra_de_los_disparos:		; Mueve la barra de los disparos
	ld hl,0c304h		;80ca   ; los disparos que quedan
	ld a,(hl)			;80cd   ; lee los disparos que quedan
	inc hl			;80ce   ; HL al byte siguiente de los disparos que quedan
	ld b,(hl)			;80cf   ; B, de los disparos que quedan
	sub b			;80d0   ; los disparos que quedan - los disparos que quedan
	ret z			;80d1   ; sale de mueve_la_barra_de_los_disparos si es cero
	dec b			;80d2   ; los disparos que quedan - 1
	jr c,mueve_la_barra_de_los_disparos_1		;80d3   ; si: adelante, a 0x80D7
	inc b			;80d5   ; los disparos que quedan + 1
	inc b			;80d6   ; los disparos que quedan + 1
mueve_la_barra_de_los_disparos_1:
	ld a,b			;80d7   ; los disparos que quedan, a A
	ld (hl),a			;80d8   ; lo guarda en los disparos que quedan
	cp 00ch		;80d9   ; los disparos que quedan: 0x0C?
	jr c,mueve_la_barra_de_los_disparos_2		;80db   ; si: adelante, a 0x80DF
	ld a,00ch		;80dd
mueve_la_barra_de_los_disparos_2:
	di			;80df   ; sin interrupciones mientras: pinta un cargador
	push af			;80e0   ; guarda A y banderas: hace falta para otra cosa (pinta un cargador)
	ld de,09313h		;80e1
	call 0c600h		;80e4
	pop af			;80e7   ; A y banderas otra vez: pinta un cargador
	push af			;80e8   ; guarda A y banderas mientras llama a pinta_un_cargador
	call pinta_un_cargador		;80e9   ; pinta un cargador
	pop af			;80ec   ; A y banderas otra vez, como en 0x80E8
	sub 004h		;80ed   ; A - 4
	jr nc,mueve_la_barra_de_los_disparos_3		;80ef   ; no: adelante, a 0x80F2: pinta un cargador
	xor a			;80f1   ; A a cero, para pinta un cargador
mueve_la_barra_de_los_disparos_3:
	push af			;80f2   ; guarda A y banderas mientras llama a pinta_un_cargador
	call pinta_un_cargador		;80f3   ; pinta un cargador
	pop af			;80f6   ; A y banderas otra vez, como en 0x80F2
	sub 004h		;80f7   ; A - 4
	jr nc,pinta_un_cargador		;80f9   ; no: pinta un cargador
	xor a			;80fb   ; A a cero, y sin acarreo
pinta_un_cargador:		; Pinta un cargador
	cp 005h		;80fc   ; 5?
	jr c,pinta_un_cargador_1		;80fe   ; si: adelante, a 0x8102: cuarenta y ocho bytes por dibujo
	ld a,004h		;8100
pinta_un_cargador_1:
	ld c,a			;8102
	add a,a			;8103   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,c			;8104
	add a,a			;8105   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8106   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8107   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8108   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	ld hl,0813bh		;8109   ; los dibujos de la barra
	ld b,000h		;810c   ; 0 vueltas
	ld c,a			;810e
	add hl,bc			;810f   ; los dibujos de la barra + BC
	di			;8110   ; sin interrupciones mientras: 48 vueltas
	ex de,hl			;8111   ; HL pasa a DE: los dibujos de la barra
	call 0c453h		;8112
	ex de,hl			;8115   ; HL pasa a DE, y al reves
	push hl			;8116   ; guarda HL: el bucle lo gasta
	ld c,098h		;8117
	ld b,030h		;8119   ; 48 vueltas
pinta_un_cargador_2:
	outi		;811b
	inc hl			;811d   ; HL al byte siguiente, para la proxima
	djnz pinta_un_cargador_2		;811e   ; repite desde 0x811B, 48 vueltas
	ex de,hl			;8120   ; HL pasa a DE, y al reves
	ld bc,00040h		;8121   ; 64: para sumarlo
	add hl,bc			;8124   ; HL + 64: para sumarlo
	call 0c453h		;8125
	ex de,hl			;8128   ; HL pasa a DE, y al reves
	pop hl			;8129   ; HL otra vez: 48 vueltas
	inc hl			;812a   ; HL al byte siguiente, para la proxima
	ld c,098h		;812b
	ld b,030h		;812d   ; 48 vueltas
pinta_un_cargador_3:
	outi		;812f
	inc hl			;8131   ; HL al byte siguiente, para la proxima
	djnz pinta_un_cargador_3		;8132   ; repite desde 0x812F, 48 vueltas
	ld hl,00040h		;8134   ; 0x0040: a lo que se suma
	add hl,de			;8137   ; 0x0040: a lo que se suma + DE
	ex de,hl			;8138   ; HL pasa a DE, y al reves
	ei			;8139   ; vuelven las interrupciones
	ret			;813a   ; fin de pinta_un_cargador

; ----------------------------------------------------------------------
; DATOS cargadores: Los dibujos de la barra
;   0x813b..0x822b  (240 bytes)
DATA_cargadores:
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,004h,002h,004h,006h,004h	; 813b  .....D..........
	defb 006h,004h,006h,004h,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 814b  ......8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 815b  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,074h,002h,014h,006h,004h	; 816b  .....D.....t....
	defb 006h,004h,006h,004h,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 817b  ......8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 818b  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,002h,004h,003h,074h,006h,004h	; 819b  .....D.......t..
	defb 007h,064h,006h,03ch,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 81ab  .d.<..8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81bb  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,074h,002h,014h,006h,004h	; 81cb  .....D.....t....
	defb 007h,07ch,006h,014h,00dh,004h,038h,074h,050h,01ch,058h,008h,02ch,018h,017h,030h	; 81db  .|....8tP.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81eb  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,002h,004h,003h,074h,006h,004h	; 81fb  .....D.......t..
	defb 007h,064h,006h,03ch,00dh,004h,038h,064h,054h,07ch,059h,088h,02dh,0d8h,017h,030h	; 820b  .d.<..8dT|Y.-..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 821b  ...@............

; ======================================================================
; CODIGO 0x822b..0x8383  (344 bytes)
; ======================================================================


cortina_que_se_cierra:		; Cortina que se cierra
	call 0b72fh		;822b
	ei			;822e   ; vuelven las interrupciones
	ld de,(0733ch)		;822f   ; donde empieza la ventana en el bufer
	ld hl,010e0h		;8233   ; 0x10E0: a lo que se suma
	add hl,de			;8236   ; 0x10E0: a lo que se suma + donde empieza la ventana en el bufer
	exx			;8237   ; cambia al otro juego de registros: donde empieza la ventana en las letras
	ld hl,01e9dh		;8238   ; 0x1E9D: a lo que se suma
	ld de,(0733eh)		;823b   ; donde empieza la ventana en las letras
	add hl,de			;823f   ; 0x1E9D: a lo que se suma + donde empieza la ventana en las letras
	ld b,010h		;8240   ; 16 vueltas
cortina_que_se_cierra_1:
	halt			;8242
	halt			;8243
	halt			;8244
	halt			;8245
	halt			;8246
	ld a,0c8h		;8247
	push bc			;8249   ; guarda BC mientras llama a sube_unas_columnas y quita_las_marcas
	exx			;824a   ; vuelve a los de antes
	push hl			;824b   ; guarda HL mientras llama a sube_unas_columnas y quita_las_marcas
	ld de,01003h		;824c
	call 0c600h		;824f
	exx			;8252   ; cambia al otro juego de registros
	push hl			;8253   ; guarda HL mientras llama a sube_unas_columnas y quita_las_marcas
	dec b			;8254
	push bc			;8255   ; guarda BC mientras llama a sube_unas_columnas y quita_las_marcas
	ld c,006h		;8256
	call nz,sube_unas_columnas		;8258   ; sube unas columnas
	call quita_las_marcas		;825b   ; quita las marcas
	exx			;825e   ; vuelve a los de antes: ocho lineas por fila de la pantalla
	pop bc			;825f   ; BC otra vez: ocho lineas por fila de la pantalla
	ld de,01003h		;8260
	ld a,b			;8263
	add a,a			;8264   ; ocho lineas por fila de la pantalla
	add a,a			;8265   ; ocho lineas por fila de la pantalla
	add a,a			;8266   ; ocho lineas por fila de la pantalla
	add a,d			;8267
	ld d,a			;8268
	call 0c600h		;8269
	ld b,01ah		;826c   ; 26 vueltas
cortina_que_se_cierra_2:
	push bc			;826e   ; guarda BC: hace falta para otra cosa
	ld a,03eh		;826f
	call 0c46bh		;8271
	ei			;8274   ; vuelven las interrupciones
	ld hl,00040h		;8275   ; 0x0040: a lo que se suma
	add hl,de			;8278   ; 0x0040: a lo que se suma + DE
	ex de,hl			;8279   ; HL pasa a DE, y al reves
	pop bc			;827a   ; BC otra vez, como en 0x826E
	djnz cortina_que_se_cierra_2		;827b   ; repite desde 0x826E, 26 vueltas
	exx			;827d   ; cambia al otro juego de registros
	pop hl			;827e   ; HL otra vez, como en 0x8253
	inc hl			;827f   ; HL al byte siguiente, para la proxima
	exx			;8280   ; vuelve a los de antes
	pop hl			;8281   ; HL otra vez, como en 0x824B
	ld de,000e0h		;8282   ; 224: para sumarlo
	add hl,de			;8285   ; HL + 224: para sumarlo
	exx			;8286   ; cambia al otro juego de registros
	pop bc			;8287   ; BC otra vez, como en 0x8249
	djnz cortina_que_se_cierra_1		;8288   ; repite desde 0x8242, B vueltas
	ret			;828a   ; fin de cortina_que_se_cierra
deshace_la_pantalla:		; A puntos sueltos, al azar
	call 0b72fh		;828b
	ei			;828e   ; vuelven las interrupciones
	ld hl,01e8ch		;828f   ; las letras de las dos pantallas
	ld bc,00380h		;8292
deshace_la_pantalla_1:
	ld a,(hl)			;8295   ; lee las letras de las dos pantallas
	and 0f0h		;8296   ; las letras de las dos pantallas: solo los bits de 0xF0
	ld (hl),a			;8298   ; lo guarda en las letras de las dos pantallas
	inc hl			;8299   ; HL al byte siguiente de las letras de las dos pantallas
	dec bc			;829a   ; BC, una vuelta menos
	ld a,b			;829b   ; queda algo en BC?
	or c			;829c   ; cero si los dos bytes de BC lo son
	jr nz,deshace_la_pantalla_1		;829d   ; no: atras, a 0x8295
	ld b,007h		;829f   ; 7 vueltas
deshace_la_pantalla_2:
	push bc			;82a1   ; guarda BC mientras llama a quita_puntos_al_azar y sube_la_pantalla
	ld de,(0733ch)		;82a2   ; donde empieza la ventana en el bufer
	ld hl,01000h		;82a6   ; el fondo ya mezclado
	add hl,de			;82a9   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ld de,00e00h		;82aa
	call quita_puntos_al_azar		;82ad   ; quita puntos al azar
	call sube_la_pantalla		;82b0   ; del bufer a la VRAM
	pop bc			;82b3   ; BC otra vez: donde empieza la ventana en el bufer
	djnz deshace_la_pantalla_2		;82b4   ; repite desde 0x82A1, 7 vueltas: donde empieza la ventana en el bufer
	ld de,(0733ch)		;82b6   ; donde empieza la ventana en el bufer
	ld hl,01000h		;82ba   ; el fondo ya mezclado
	add hl,de			;82bd   ; el fondo ya mezclado + donde empieza la ventana en el bufer
	ld e,l			;82be   ; el fondo ya mezclado, byte bajo, a E
	ld d,h			;82bf   ; el fondo ya mezclado, byte alto, a D
	inc de			;82c0   ; DE al byte siguiente, para la proxima
	ld (hl),000h		;82c1   ; 0, en el fondo ya mezclado
	ld bc,00dffh		;82c3   ; 3583 bytes
	ldir		;82c6   ; copia el fondo ya mezclado
	call sube_la_pantalla		;82c8   ; del bufer a la VRAM
	ret			;82cb   ; fin de deshace_la_pantalla
quita_puntos_al_azar:		; Quita puntos al azar
	push de			;82cc   ; guarda DE mientras llama a numero_al_azar
	push hl			;82cd   ; guarda HL mientras llama a numero_al_azar
quita_puntos_al_azar_1:
	call numero_al_azar		;82ce   ; numero al azar
	ld a,b			;82d1
	and c			;82d2
	cpl			;82d3
	and (hl)			;82d4
	ld (hl),a			;82d5   ; lo guarda donde apunta HL
	inc hl			;82d6   ; HL al byte siguiente, para la proxima
	dec de			;82d7   ; DE, una vuelta menos
	ld a,d			;82d8   ; queda algo en DE?
	or e			;82d9   ; cero si los dos bytes de DE lo son
	jr nz,quita_puntos_al_azar_1		;82da   ; no: atras, a 0x82CE: numero al azar
	pop hl			;82dc   ; HL otra vez, como en 0x82CD
	pop de			;82dd   ; DE otra vez, como en 0x82CC
	ret			;82de   ; fin de quita_puntos_al_azar
cortina_que_se_abre:		; Cortina que se abre
	call 0b72fh		;82df
	ei			;82e2   ; vuelven las interrupciones
	ld de,(0733ch)		;82e3   ; donde empieza la ventana en el bufer
	ld hl,01e00h		;82e7   ; 0x1E00: a lo que se suma
	add hl,de			;82ea   ; 0x1E00: a lo que se suma + donde empieza la ventana en el bufer
	exx			;82eb   ; cambia al otro juego de registros: donde empieza la ventana en las letras
	ld hl,01each		;82ec   ; 0x1EAC: a lo que se suma
	ld de,(0733eh)		;82ef   ; donde empieza la ventana en las letras
	add hl,de			;82f3   ; 0x1EAC: a lo que se suma + donde empieza la ventana en las letras
	ld b,010h		;82f4   ; 16 vueltas
cortina_que_se_abre_1:
	halt			;82f6
	halt			;82f7
	halt			;82f8
	halt			;82f9
	halt			;82fa
	ld a,0c8h		;82fb
	push bc			;82fd   ; guarda BC mientras llama a sube_unas_columnas
	exx			;82fe   ; vuelve a los de antes
	and a			;82ff   ; mira si A es cero
	ld de,000e0h		;8300   ; 224: para restarlo
	sbc hl,de		;8303   ; 0x1EAC: a lo que se suma - 224: para restarlo
	push hl			;8305   ; guarda HL mientras llama a sube_unas_columnas
	ld de,01003h		;8306
	call 0c600h		;8309
	exx			;830c   ; cambia al otro juego de registros
	dec hl			;830d   ; HL, al byte de antes
	push hl			;830e   ; guarda HL mientras llama a sube_unas_columnas
	ld de,01003h		;830f
	call 0c61dh		;8312
	ld a,011h		;8315   ; 0x11 menos B
	sub b			;8317   ; 0x11 menos B - B
	ld b,a			;8318
	ld c,006h		;8319
	call nz,sube_unas_columnas		;831b   ; sube unas columnas
	pop hl			;831e   ; HL otra vez, como en 0x830E
	exx			;831f   ; vuelve a los de antes
	pop hl			;8320   ; HL otra vez, como en 0x8305
	exx			;8321   ; cambia al otro juego de registros
	pop bc			;8322   ; BC otra vez, como en 0x82FD
	djnz cortina_que_se_abre_1		;8323   ; repite desde 0x82F6, 16 vueltas
	ret			;8325   ; fin de cortina_que_se_abre
tabla_de_bytes_girados:		; 256, en 0x4300
	ld hl,02300h		;8326
	ld b,000h		;8329   ; 0 vueltas
tabla_de_bytes_girados_1:
	ld a,000h		;832b
	bit 0,l		;832d   ; bit 0 de L?
	jr z,tabla_de_bytes_girados_2		;832f   ; no: adelante, a 0x8333
	set 7,a		;8331   ; pone el bit 7 de A
tabla_de_bytes_girados_2:
	bit 1,l		;8333   ; bit 1 de L?
	jr z,tabla_de_bytes_girados_3		;8335   ; no: adelante, a 0x8339
	set 6,a		;8337   ; pone el bit 6 de A
tabla_de_bytes_girados_3:
	bit 2,l		;8339   ; bit 2 de L?
	jr z,tabla_de_bytes_girados_4		;833b   ; no: adelante, a 0x833F
	set 5,a		;833d   ; pone el bit 5 de A
tabla_de_bytes_girados_4:
	bit 3,l		;833f   ; bit 3 de L?
	jr z,tabla_de_bytes_girados_5		;8341   ; no: adelante, a 0x8345
	set 4,a		;8343   ; pone el bit 4 de A
tabla_de_bytes_girados_5:
	bit 4,l		;8345   ; bit 4 de L?
	jr z,tabla_de_bytes_girados_6		;8347   ; no: adelante, a 0x834B
	set 3,a		;8349   ; pone el bit 3 de A
tabla_de_bytes_girados_6:
	bit 5,l		;834b   ; bit 5 de L?
	jr z,tabla_de_bytes_girados_7		;834d   ; no: adelante, a 0x8351
	set 2,a		;834f   ; pone el bit 2 de A
tabla_de_bytes_girados_7:
	bit 6,l		;8351   ; bit 6 de L?
	jr z,tabla_de_bytes_girados_8		;8353   ; no: adelante, a 0x8357
	set 1,a		;8355   ; pone el bit 1 de A
tabla_de_bytes_girados_8:
	bit 7,l		;8357   ; bit 7 de L?
	jr z,tabla_de_bytes_girados_9		;8359   ; no: adelante, a 0x835D
	set 0,a		;835b   ; pone el bit 0 de A
tabla_de_bytes_girados_9:
	ld (hl),a			;835d   ; lo guarda donde apunta HL
	inc l			;835e
	djnz tabla_de_bytes_girados_1		;835f   ; repite desde 0x832B, 256 vueltas
	ret			;8361   ; fin de tabla_de_bytes_girados
pide_un_sonido:		; Si no suena otro de mas prisa
	push af			;8362   ; guarda A y banderas: hace falta para otra cosa (el sonido que suena)
	push bc			;8363   ; guarda BC: hace falta para otra cosa (el sonido que suena)
	ld b,a			;8364
	ld a,(08383h)		;8365   ; el sonido que suena
	cp b			;8368   ; el sonido que suena, contra B
	jr nc,pide_un_sonido_1		;8369   ; no: adelante, a 0x837C: el sonido que se pide
	ld a,(08384h)		;836b   ; el sonido que se pide
	cp 0ffh		;836e   ; es 0xFF? (el sonido que se pide)
	jr nz,pide_un_sonido_2		;8370   ; no: adelante, a 0x8380
	push hl			;8372   ; guarda HL: hace falta para otra cosa (por donde va el sonido)
	ld hl,(08385h)		;8373   ; por donde va el sonido
	ld a,(hl)			;8376   ; lee por donde va el sonido
	pop hl			;8377   ; HL otra vez: el sonido que se pide
	cp 0ffh		;8378   ; es 0xFF?
	jr nz,pide_un_sonido_2		;837a   ; no: adelante, a 0x8380
pide_un_sonido_1:
	ld a,b			;837c
	ld (08384h),a		;837d   ; guarda el sonido que se pide
pide_un_sonido_2:
	pop bc			;8380   ; BC otra vez, como en 0x8363
	pop af			;8381   ; A y banderas otra vez, como en 0x8362
	ret			;8382   ; fin de pide_un_sonido

; ----------------------------------------------------------------------
; DATOS sonido_en_curso: Sonido en curso
;   0x8383..0x8388  (5 bytes)
DATA_sonido_en_curso:
	defb 000h,0ffh,084h,083h,000h	; 8383

; ======================================================================
; CODIGO 0x8388..0x83aa  (34 bytes)
; ======================================================================


toca_los_sonidos:		; Toca los sonidos
	ld hl,08384h		;8388   ; el sonido que se pide
	ld a,(hl)			;838b   ; lee el sonido que se pide
	cp 0ffh		;838c   ; es 0xFF?
	jr z,toca_los_sonidos_1		;838e   ; si: adelante, a 0x83A6
	ld (hl),0ffh		;8390   ; 0xFF, en el sonido que se pide
	ld hl,083aah		;8392   ; la voz y la partitura
	ld b,a			;8395   ; el sonido que se pide, a B
	add a,a			;8396   ; x 2: el sonido que se pide
	add a,b			;8397   ; el sonido que se pide + el sonido que + el sonido que se pide
	add a,l			;8398   ; el sonido que se pide + el + el sonido + la voz y la partitura, byte bajo
	ld l,a			;8399   ; el sonido que se pide + el + + la voz y la, a L
	ld a,h			;839a
	adc a,000h		;839b   ; A + 0, con el acarreo
	ld h,a			;839d
	ld a,(hl)			;839e   ; lee el byte que toca
	inc hl			;839f   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;83a0   ; E, byte bajo de la direccion leida
	inc hl			;83a1   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;83a2   ; D, byte alto de la direccion leida
	call 0b776h		;83a3
toca_los_sonidos_1:
	call 0b7c1h		;83a6
	ret			;83a9   ; fin de toca_los_sonidos

; ----------------------------------------------------------------------
; DATOS sonidos: La voz y la partitura
;   0x83aa..0x8476  (204 bytes)
DATA_sonidos:
	defb 000h,000h,000h,000h,04ah,084h,000h,056h,084h,000h,0f0h,083h,000h,031h,084h,000h	; 83aa  ....J..V.....1..
	defb 0bfh,083h,000h,0e3h,083h,085h,064h,083h,001h,081h,001h,080h,005h,087h,002h,088h	; 83ba  ......d.........
	defb 024h,083h,002h,081h,008h,080h,005h,087h,003h,028h,084h,08bh,085h,032h,083h,005h	; 83ca  $........(...2..
	defb 081h,001h,080h,00fh,087h,005h,088h,028h,08bh,085h,064h,083h,001h,081h,001h,080h	; 83da  .......(..d.....
	defb 006h,089h,000h,088h,014h,08bh,083h,001h,081h,001h,080h,005h,087h,002h,088h,038h	; 83ea  ...............8
	defb 083h,001h,081h,008h,080h,005h,087h,003h,03ch,08bh,085h,064h,081h,009h,083h,001h	; 83fa  ........<..d....
	defb 080h,00ch,087h,006h,088h,01eh,081h,009h,088h,014h,087h,004h,088h,028h,08bh,085h	; 840a  .............(..
	defb 064h,081h,001h,083h,001h,080h,00ah,087h,001h,019h,01ah,01bh,084h,01ch,01dh,01eh	; 841a  d...............
	defb 084h,088h,027h,084h,088h,027h,08bh,085h,064h,083h,001h,081h,001h,080h,00fh,087h	; 842a  ..'..'..d.......
	defb 003h,088h,05ah,08bh,083h,003h,081h,001h,080h,005h,087h,002h,088h,028h,084h,08bh	; 843a  ..Z..........(..
	defb 085h,064h,083h,001h,081h,001h,080h,007h,087h,003h,014h,08bh,085h,064h,081h,001h	; 844a  .d...........d..
	defb 083h,003h,080h,00bh,087h,006h,088h,028h,08bh,03ah,02bh,073h,0b7h,037h,0c0h,023h	; 845a  .......(.:+s.7.#
	defb 023h,0ebh,021h,0c9h,071h,001h,012h,000h,0edh,0b0h,0a7h,0c9h	; 846a  #.!.q.......

; ======================================================================
; CODIGO 0x8476..0x857c  (262 bytes)
; ======================================================================


de_pie:		; Mira el suelo y las teclas
	ld a,(0732eh)		;8476
	or a			;8479   ; A es cero?
	jr z,de_pie_1		;847a   ; si: adelante, a 0x8489: la columna de Lorna
	xor a			;847c   ; A a cero, para si se pulsa arriba
	ld (0c35fh),a		;847d   ; guarda si se pulsa arriba
	ld (0c360h),a		;8480   ; guarda si se pulsa abajo
	ld (0c363h),a		;8483   ; guarda si se pulsa disparo
	ld (0732eh),a		;8486
de_pie_1:
	xor a			;8489   ; A a cero, y sin acarreo
	ld (0732eh),a		;848a
	ld de,(071c9h)		;848d   ; la columna de Lorna
	ld bc,00602h		;8491
	ld a,(071ceh)		;8494   ; la figura de Lorna
	cp 007h		;8497   ; la figura de Lorna: 7?
	jr z,de_pie_2		;8499   ; si: adelante, a 0x849F: mira si le dan aqui
	cp 008h		;849b   ; la figura de Lorna: 8?
	jr nz,de_pie_3		;849d   ; no: adelante, a 0x84A5: mira si le dan aqui
de_pie_2:
	ld a,d			;849f   ; la columna de Lorna, byte alto, a A
	add a,018h		;84a0   ; la columna de Lorna, byte alto + 0x18
	ld d,a			;84a2   ; la columna de Lorna, byte alto, a D
	ld b,003h		;84a3
de_pie_3:
	call mira_si_le_dan_aqui		;84a5   ; mira si le dan aqui
	jp z,le_dan		;84a8   ; si: se echa atras y pierde energia
	ld de,(071c9h)		;84ab   ; la columna de Lorna
	ld a,e			;84af   ; la columna de Lorna, byte bajo, a A
	and 001h		;84b0   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,de_pie_4		;84b2   ; no: adelante, a 0x84CA: si mira a la izquierda
	inc e			;84b4   ; la columna de Lorna, byte bajo + 1
	inc e			;84b5   ; la columna de Lorna, byte bajo + 1
	ld a,d			;84b6   ; la columna de Lorna, byte alto, a A
	add a,030h		;84b7   ; la columna de Lorna, byte alto + 0x30
	ld d,a			;84b9   ; la columna de Lorna, byte alto, a D
	ld bc,00102h		;84ba
	ld a,(071cbh)		;84bd   ; la pantalla de Lorna
	push hl			;84c0   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;84c1   ; lo menor de lo que haya
	pop hl			;84c4   ; HL otra vez: si mira a la izquierda
	cp 004h		;84c5   ; 4?
	jp nz,empieza_a_caer		;84c7   ; no: empieza a caer
de_pie_4:
	ld a,(071cch)		;84ca   ; si mira a la izquierda
	ld c,a			;84cd   ; si mira a la izquierda, a C
	ld a,(0c363h)		;84ce   ; si se pulsa disparo
	ld b,a			;84d1   ; si se pulsa disparo, a B
	ld a,(0c361h)		;84d2   ; si se pulsa izquierda
	and b			;84d5   ; si se pulsa izquierda, solo lo comun con si se pulsa disparo
	and c			;84d6   ; si se pulsa izquierda, solo lo comun con si mira a la izquierda
	jp nz,da_un_golpe_1		;84d7   ; no: adelante, a 0x8829: si no hace caso al disparo
	ld a,c			;84da   ; si mira a la izquierda, a A
	xor 001h		;84db   ; si mira a la izquierda, con los bits de 1 del reves
	ld c,a			;84dd   ; si mira a la izquierda, a C
	ld a,(0c362h)		;84de   ; si se pulsa derecha
	and b			;84e1   ; si se pulsa derecha, solo lo comun con si se pulsa disparo
	and c			;84e2   ; si se pulsa derecha, solo lo comun con si mira a la izquierda
	jp nz,da_un_golpe_1		;84e3   ; no: adelante, a 0x8829: si no hace caso al disparo
	ld a,(0c35fh)		;84e6   ; si se pulsa arriba
	and b			;84e9   ; si se pulsa arriba, solo lo comun con si se pulsa disparo
	jp nz,da_golpes_seguidos_2		;84ea   ; no: adelante, a 0x8883: si no hace caso al disparo
	ld a,(0c360h)		;84ed   ; si se pulsa abajo
	and b			;84f0   ; si se pulsa abajo, solo lo comun con si se pulsa disparo
	jp nz,acaba_la_vuelta_1		;84f1   ; no: adelante, a 0x87B0: si no hace caso al disparo
	ld a,(0c360h)		;84f4   ; si se pulsa abajo
	or a			;84f7   ; si se pulsa abajo: es cero?
	jr z,mira_si_salta		;84f8   ; si: mira si salta
	xor a			;84fa   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;84fb   ; guarda si se pulsa derecha
	ld (0c361h),a		;84fe   ; guarda si se pulsa izquierda
	ld de,00007h		;8501   ; 7: para sumarlo
	add hl,de			;8504   ; HL + 7: para sumarlo
	ld a,(hl)			;8505   ; lee el byte que toca
	cp 008h		;8506   ; 7: para sumarlo: 8?
	scf			;8508   ; acarreo: de_pie dice que no
	ret z			;8509   ; sale de de_pie si es cero
	cp 007h		;850a   ; 7: para sumarlo: 7?
	ld a,007h		;850c   ; 7, para guardarlo donde apunta HL
	jr nz,de_pie_5		;850e   ; no: adelante, a 0x8512
	ld a,008h		;8510   ; 8, para guardarlo donde apunta HL
de_pie_5:
	ld (hl),a			;8512   ; lo guarda donde apunta HL
	scf			;8513   ; acarreo: de_pie dice que no
	ret			;8514   ; sale con acarreo de de_pie
mira_si_salta:		; Mira si salta
	ld a,(0c35fh)		;8515   ; si se pulsa arriba
	or a			;8518   ; si se pulsa arriba: es cero?
	jp z,anda_a_la_derecha		;8519   ; si: anda a la derecha
	ld de,0736fh		;851c
	ld (0736dh),de		;851f
	ld bc,00009h		;8523   ; 9: para sumarlo
	add hl,bc			;8526   ; HL + 9: para sumarlo
	ld a,024h		;8527   ; 0x24, para guardarlo donde apunta HL
	ld (hl),a			;8529   ; lo guarda donde apunta HL
	dec hl			;852a   ; HL, al byte de antes de 9: para sumarlo
	ld (hl),a			;852b   ; lo guarda donde apunta HL
	call siguiente_dibujo		;852c   ; de la lista de su animacion
	dec hl			;852f   ; HL, al byte de antes
	ld (hl),a			;8530   ; lo guarda donde apunta HL: de la lista de su animacion
	ld bc,00007h		;8531   ; 7: para restarlo
	and a			;8534   ; quita el acarreo antes de restar
	sbc hl,bc		;8535   ; HL - 7: para restarlo
	ld de,(071c9h)		;8537   ; la columna de Lorna
	push hl			;853b   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	push de			;853c   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	dec e			;853d   ; la columna de Lorna, byte bajo - 1
	ld bc,00501h		;853e
	ld a,(071cbh)		;8541   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8544   ; lo menor de lo que haya
	pop de			;8547   ; DE otra vez: si se pulsa izquierda
	cp 004h		;8548   ; 4?
	jr nz,mira_si_salta_1		;854a   ; no: adelante, a 0x8550: la pantalla de Lorna
	xor a			;854c   ; A a cero, para si se pulsa izquierda
	ld (0c361h),a		;854d   ; guarda si se pulsa izquierda
mira_si_salta_1:
	ld a,e			;8550
	add a,005h		;8551   ; A + 5
	ld e,a			;8553
	ld bc,00501h		;8554
	ld a,(071cbh)		;8557   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;855a   ; lo menor de lo que haya
	cp 004h		;855d   ; 4?
	jr z,mira_si_salta_2		;855f   ; si: adelante, a 0x8561: si se pulsa derecha
mira_si_salta_2:
	xor a			;8561   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8562   ; guarda si se pulsa derecha
	pop hl			;8565   ; HL otra vez: si mira a la izquierda
	ld a,(071cch)		;8566   ; si mira a la izquierda
	or a			;8569   ; si mira a la izquierda: es cero?
	ld de,0891ah		;856a   ; la rutina: salta a la derecha
	jr z,mira_si_salta_3		;856d   ; si: adelante, a 0x8572
	ld de,0896ah		;856f   ; la rutina: salta a la izquierda
mira_si_salta_3:
	ld (0857dh),de		;8572
	ld (hl),e			;8576   ; guarda salta a la izquierda, byte bajo
	inc hl			;8577   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8578   ; guarda salta a la izquierda, byte alto
	dec hl			;8579   ; HL, al byte de antes
	scf			;857a   ; acarreo: mira_si_salta dice que no
	ret			;857b   ; sale con acarreo de mira_si_salta

; ----------------------------------------------------------------------
; DATOS suelto_857C: 3 bytes que nadie usa
;   0x857c..0x857f  (3 bytes)
DATA_suelto_857C:
	defb 0c3h,03fh,000h	; 857c

; ======================================================================
; CODIGO 0x857f..0x8d9c  (2077 bytes)
; ======================================================================


anda_a_la_derecha:		; Anda a la derecha
	ld a,(0c362h)		;857f   ; si se pulsa derecha
	or a			;8582   ; si se pulsa derecha: es cero?
	jp z,anda_a_la_izquierda		;8583   ; si: anda a la izquierda
	ld a,(071cch)		;8586   ; si mira a la izquierda
	or a			;8589   ; si mira a la izquierda: es cero?
	jp nz,se_da_la_vuelta		;858a   ; no: se da la vuelta
	inc hl			;858d   ; HL al byte siguiente, para la proxima
	inc hl			;858e   ; HL al byte siguiente, para la proxima
	ld a,(071c9h)		;858f   ; la columna de Lorna
	and 001h		;8592   ; la columna de Lorna: solo los bits de 1
	jr nz,anda_a_la_derecha_1		;8594   ; no: adelante, a 0x85AB: de la lista de su animacion
	push hl			;8596   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld a,(hl)			;8597   ; lee el byte que toca
	add a,004h		;8598   ; A + 4
	ld e,a			;859a
	inc hl			;859b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;859c
	ld bc,00602h		;859d
	ld a,(071cbh)		;85a0   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;85a3   ; lo menor de lo que haya
	pop hl			;85a6   ; HL otra vez, como en 0x8596
	cp 004h		;85a7   ; 4?
	jr z,anda_a_la_derecha_2		;85a9   ; si: adelante, a 0x85AC: de la lista de su animacion
anda_a_la_derecha_1:
	inc (hl)			;85ab
anda_a_la_derecha_2:
	ld bc,00006h		;85ac   ; 6: para sumarlo
	add hl,bc			;85af   ; HL + 6: para sumarlo
	call siguiente_dibujo		;85b0   ; de la lista de su animacion
	dec hl			;85b3   ; HL, al byte de antes
	ld (hl),a			;85b4   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;85b5   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;85b6   ; sale de anda_a_la_derecha si hay acarreo
	ld a,006h		;85b7
	call pide_un_sonido		;85b9   ; si no suena otro de mas prisa
	scf			;85bc   ; acarreo: anda_a_la_derecha dice que no
	ret			;85bd   ; sale con acarreo de anda_a_la_derecha
anda_a_la_izquierda:		; Anda a la izquierda
	ld a,(0c361h)		;85be   ; si se pulsa izquierda
	or a			;85c1   ; si se pulsa izquierda: es cero?
	jp z,mira_si_golpea		;85c2   ; si: mira si golpea
	ld a,(071cch)		;85c5   ; si mira a la izquierda
	or a			;85c8   ; si mira a la izquierda: es cero?
	jp z,se_da_la_vuelta		;85c9   ; si: se da la vuelta
	inc hl			;85cc   ; HL al byte siguiente, para la proxima
	inc hl			;85cd   ; HL al byte siguiente, para la proxima
	ld a,(071c9h)		;85ce   ; la columna de Lorna
	and 001h		;85d1   ; la columna de Lorna: solo los bits de 1
	jr nz,anda_a_la_izquierda_1		;85d3   ; no: adelante, a 0x85E7: de la lista de su animacion
	push hl			;85d5   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld e,(hl)			;85d6   ; E, byte bajo: la pantalla de Lorna
	inc hl			;85d7   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;85d8   ; D, byte alto: la pantalla de Lorna
	ld bc,00602h		;85d9
	ld a,(071cbh)		;85dc   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;85df   ; lo menor de lo que haya
	pop hl			;85e2   ; HL otra vez, como en 0x85D5
	cp 004h		;85e3   ; 4?
	jr z,anda_a_la_izquierda_2		;85e5   ; si: adelante, a 0x85E8: de la lista de su animacion
anda_a_la_izquierda_1:
	dec (hl)			;85e7
anda_a_la_izquierda_2:
	ld bc,00006h		;85e8   ; 6: para sumarlo
	add hl,bc			;85eb   ; HL + 6: para sumarlo
	call siguiente_dibujo		;85ec   ; de la lista de su animacion
	dec hl			;85ef   ; HL, al byte de antes
	ld (hl),a			;85f0   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;85f1   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;85f2   ; sale de anda_a_la_izquierda si hay acarreo
	ld a,006h		;85f3
	call pide_un_sonido		;85f5   ; si no suena otro de mas prisa
	scf			;85f8   ; acarreo: anda_a_la_izquierda dice que no
	ret			;85f9   ; sale con acarreo de anda_a_la_izquierda
mira_si_golpea:		; Mira si golpea
	ld a,(0c363h)		;85fa   ; si se pulsa disparo
	or a			;85fd   ; si se pulsa disparo: es cero?
	jp nz,empieza_un_golpe		;85fe   ; no: empieza un golpe
vuelve_a_estar_de_pie:		; Vuelve a estar de pie
	ld de,08476h		;8601   ; la rutina: mira el suelo y las teclas
	ld (hl),e			;8604   ; guarda mira el suelo y las teclas, byte bajo
	inc hl			;8605   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8606   ; guarda mira el suelo y las teclas, byte alto
	ld bc,00008h		;8607   ; 8: para sumarlo
	add hl,bc			;860a   ; HL + 8: para sumarlo
	ld a,001h		;860b   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;860d   ; lo guarda donde apunta HL
	dec hl			;860e   ; HL, al byte de antes de 8: para sumarlo
	dec a			;860f   ; 1, para guardarlo donde apunta HL - 1
	ld (hl),a			;8610   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8611   ; de la lista de su animacion
	dec hl			;8614   ; HL, al byte de antes
	ld (hl),a			;8615   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;8616   ; acarreo: vuelve_a_estar_de_pie dice que no
	ret			;8617   ; sale con acarreo de vuelve_a_estar_de_pie
muere:		; Con su animacion
	ld de,0000ah		;8618   ; 10: para sumarlo
	add hl,de			;861b   ; HL + 10: para sumarlo
	ld (hl),000h		;861c   ; 0, en 10: para sumarlo
	sbc hl,de		;861e   ; 10: para sumarlo - 10: para sumarlo
	ld de,muerta		;8620   ; la rutina: una vida menos, y sigue una pantalla antes
	call enemigo_que_explota		;8623   ; enemigo que explota
	ld a,002h		;8626
	call pide_un_sonido		;8628   ; si no suena otro de mas prisa
	and a			;862b   ; sale sin acarreo, y con Z si A es cero
	ret			;862c   ; sale con Z si A es cero, y sin acarreo de muere
muerta:		; Una vida menos, y sigue una pantalla antes
	push hl			;862d   ; guarda HL mientras llama a cortina_que_se_cierra
	call cortina_que_se_cierra		;862e   ; cortina que se cierra
	pop hl			;8631   ; HL otra vez: las vidas
	ld a,(0c306h)		;8632   ; las vidas
	sub 001h		;8635   ; las vidas - 1
	adc a,000h		;8637   ; las vidas + 0, con el acarreo
	ld (0c306h),a		;8639   ; guarda las vidas
	jr nz,empieza_otra_vez_en_la_pantalla		;863c   ; no: en el lado donde haya suelo
	ld a,(0c301h)		;863e   ; si las vidas son infinitas
	or a			;8641   ; si las vidas son infinitas: es cero?
	ret z			;8642   ; sale de muerta si es cero: si las vidas son infinitas
empieza_otra_vez_en_la_pantalla:		; En el lado donde haya suelo
	ld hl,00000h		;8643
	xor a			;8646   ; A a cero, para la columna de la camara
	ld (0733ah),a		;8647   ; guarda la columna de la camara
	ld (0733ch),hl		;864a   ; guarda donde empieza la ventana en el bufer
	ld (0733eh),hl		;864d   ; guarda donde empieza la ventana en las letras
	ld (07342h),hl		;8650   ; guarda donde empieza el fondo
	ld a,(071cbh)		;8653   ; la pantalla de Lorna
	call monta_una_pantalla		;8656   ; veintiocho piezas, y que se puede pisar
	ld a,(07345h)		;8659   ; la ultima pantalla que se trajo
	ld c,a			;865c   ; la ultima pantalla que se trajo, a C
	ld a,(071cbh)		;865d   ; la pantalla de Lorna
	ld (0733bh),a		;8660   ; guarda la pantalla de la camara
	cp c			;8663   ; la pantalla de Lorna, contra la ultima pantalla que se trajo
	jr nc,empieza_otra_vez_en_la_pantalla_1		;8664   ; no: adelante, a 0x867F: la altura del suelo
	ld e,018h		;8666
	ld a,(07326h)		;8668   ; la altura del suelo
	ld d,a			;866b   ; la altura del suelo, a D
	ld a,(071cbh)		;866c   ; la pantalla de Lorna
	ld bc,00102h		;866f
	call que_hay_en_un_rectangulo		;8672   ; lo menor de lo que haya
	cp 000h		;8675   ; 0?
	ld a,016h		;8677
	jr nz,empieza_otra_vez_en_la_pantalla_2		;8679   ; no: adelante, a 0x8696: la columna de Lorna
	ld a,000h		;867b
	jr empieza_otra_vez_en_la_pantalla_2		;867d   ; adelante, a 0x8696: la columna de Lorna
empieza_otra_vez_en_la_pantalla_1:
	ld e,002h		;867f
	ld a,(07326h)		;8681   ; la altura del suelo
	ld d,a			;8684   ; la altura del suelo, a D
	ld a,(071cbh)		;8685   ; la pantalla de Lorna
	ld bc,00102h		;8688
	call que_hay_en_un_rectangulo		;868b   ; lo menor de lo que haya
	cp 000h		;868e   ; 0?
	ld a,000h		;8690   ; 0, para la columna de Lorna
	jr nz,empieza_otra_vez_en_la_pantalla_2		;8692   ; no: adelante, a 0x8696: la columna de Lorna
	ld a,016h		;8694   ; 0x16, para la columna de Lorna
empieza_otra_vez_en_la_pantalla_2:
	ld (071c9h),a		;8696   ; guarda la columna de Lorna
	ld hl,071c7h		;8699   ; la ficha de Lorna
	call coloca_a_lorna		;869c   ; Y trae las dos pantallas
	ld a,03fh		;869f   ; 0x3F, para la energia
	ld (0c302h),a		;86a1   ; guarda la energia
	call cortina_que_se_abre		;86a4   ; cortina que se abre
	scf			;86a7   ; acarreo: empieza_otra_vez_en_la_pantalla dice que no
	ret			;86a8   ; sale con acarreo de empieza_otra_vez_en_la_pantalla
coloca_a_lorna:		; Y trae las dos pantallas
	ld de,vuelve_a_estar_de_pie		;86a9   ; la rutina: vuelve a estar de pie
	ld (hl),e			;86ac   ; guarda vuelve a estar de pie, byte bajo
	inc hl			;86ad   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;86ae   ; guarda vuelve a estar de pie, byte alto
	ld bc,00007h		;86af   ; 7: para sumarlo
	add hl,bc			;86b2   ; HL + 7: para sumarlo
	ld a,001h		;86b3   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;86b5   ; lo guarda donde apunta HL
	inc hl			;86b6   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;86b7   ; lo guarda donde apunta HL
	ld hl,00000h		;86b8
	xor a			;86bb   ; A a cero, para la columna de la camara
	ld (0733ah),a		;86bc   ; guarda la columna de la camara
	ld (0733ch),hl		;86bf   ; guarda donde empieza la ventana en el bufer
	ld (0733eh),hl		;86c2   ; guarda donde empieza la ventana en las letras
	ld (07342h),hl		;86c5   ; guarda donde empieza el fondo
	ld a,(071cbh)		;86c8   ; la pantalla de Lorna
	ld (0733bh),a		;86cb   ; guarda la pantalla de la camara
	ld (071cbh),a		;86ce   ; guarda la pantalla de Lorna
	call quita_los_de_una_pantalla		;86d1   ; quita los de una pantalla
	ld a,(0733bh)		;86d4   ; la pantalla de la camara
	inc a			;86d7   ; la pantalla de la camara + 1
	call quita_los_de_una_pantalla		;86d8   ; quita los de una pantalla
	call no_deja_pasar_del_borde		;86db   ; donde la pantalla es la primera o la ultima
	ld a,000h		;86de   ; 0, para cuantas fichas de enemigos hay
	ld (0707bh),a		;86e0   ; guarda cuantas fichas de enemigos hay
	ld hl,07204h		;86e3   ; las fichas que no se mueven de sitio
	ld b,006h		;86e6   ; 6 vueltas
coloca_a_lorna_1:
	ld de,09304h		;86e8   ; la rutina: busca cual toca y le pone su rutina
	ld (hl),e			;86eb   ; guarda busca cual toca y le pone su rutina, byte bajo en las fichas que no se mueven de sitio
	inc hl			;86ec   ; HL al byte siguiente de las fichas que no se mueven de sitio
	ld (hl),d			;86ed   ; guarda busca cual toca y le pone su rutina, byte alto en las fichas que no se mueven de sitio
	ld de,00013h		;86ee   ; 19: para sumarlo
	add hl,de			;86f1   ; las fichas que no se mueven de sitio + 19: para sumarlo
	djnz coloca_a_lorna_1		;86f2   ; repite desde 0x86E8, 6 vueltas: la rutina
	ld hl,073deh		;86f4   ; la lista de enemigos
	ld de,073dfh		;86f7
	ld (hl),b			;86fa   ; guarda B en la lista de enemigos
	ld bc,0000fh		;86fb   ; 15 bytes
	ldir		;86fe   ; copia la lista de enemigos
	ld a,(0733bh)		;8700   ; la pantalla de la camara
	call monta_una_pantalla		;8703   ; veintiocho piezas, y que se puede pisar
	ld a,(0733bh)		;8706   ; la pantalla de la camara
	srl a		;8709   ; entre 2: la pantalla de la camara
	call monta_el_fondo		;870b   ; A la mitad de velocidad que lo de delante
	ld a,(0733bh)		;870e   ; la pantalla de la camara
	call trae_los_de_una_pantalla		;8711   ; enemigos, puertas, interruptores, el guardian y el robot
	ld a,(0733bh)		;8714   ; la pantalla de la camara
	inc a			;8717   ; la pantalla de la camara + 1
	call monta_una_pantalla		;8718   ; veintiocho piezas, y que se puede pisar
	ld a,(0733bh)		;871b   ; la pantalla de la camara
	srl a		;871e   ; entre 2: la pantalla de la camara
	inc a			;8720   ; la pantalla de la camara + 1
	call monta_el_fondo		;8721   ; A la mitad de velocidad que lo de delante
	ld a,(0733bh)		;8724   ; la pantalla de la camara
	inc a			;8727   ; la pantalla de la camara + 1
	call trae_los_de_una_pantalla		;8728   ; enemigos, puertas, interruptores, el guardian y el robot
	call pinta_lo_que_se_ve		;872b   ; el fondo y lo de delante
	ld a,(07326h)		;872e   ; la altura del suelo
	sub 030h		;8731   ; la altura del suelo - 0x30
	ld (071cah),a		;8733   ; guarda la altura de Lorna
	xor a			;8736   ; A a cero, para si mira a la izquierda
	ld (071cch),a		;8737   ; guarda si mira a la izquierda
	ld b,008h		;873a   ; 8 vueltas
coloca_a_lorna_2:
	push bc			;873c   ; guarda BC mientras llama a no_deja_pasar_del_borde
	call no_deja_pasar_del_borde		;873d   ; donde la pantalla es la primera o la ultima
	pop bc			;8740   ; BC otra vez: borra las marcas
	djnz coloca_a_lorna_2		;8741   ; repite desde 0x873C, 8 vueltas: donde la pantalla es la primera
	call borra_las_marcas		;8743   ; borra las marcas
	call lee_las_teclas		;8746   ; Y si se aprietan dos contrarias, ninguna
	ret			;8749   ; fin de coloca_a_lorna
se_da_la_vuelta:		; Se da la vuelta
	xor a			;874a   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;874b   ; guarda si se pulsa derecha
	ld (0c361h),a		;874e   ; guarda si se pulsa izquierda
	ld de,hace_caso_al_salto		;8751   ; la rutina: hace caso al salto
	ld (hl),e			;8754   ; guarda hace caso al salto, byte bajo
	inc hl			;8755   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8756   ; guarda hace caso al salto, byte alto
	ld bc,00008h		;8757   ; 8: para sumarlo
	add hl,bc			;875a   ; HL + 8: para sumarlo
	ld (hl),006h		;875b   ; 6, en 8: para sumarlo
	dec hl			;875d   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),008h		;875e   ; 8, en 8: para sumarlo
	call siguiente_dibujo		;8760   ; de la lista de su animacion
	dec hl			;8763   ; HL, al byte de antes
	ld (hl),a			;8764   ; lo guarda donde apunta HL: de la lista de su animacion
	ld a,001h		;8765   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;8767   ; guarda si no hace caso al disparo
	scf			;876a   ; acarreo: se_da_la_vuelta dice que no
	ret			;876b   ; sale con acarreo de se_da_la_vuelta
hace_caso_al_salto:		; Hace caso al salto
	ld a,001h		;876c   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;876e   ; guarda si no hace caso al disparo
media_vuelta:		; Media vuelta
	xor a			;8771   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8772   ; guarda si se pulsa derecha
	ld (0c361h),a		;8775   ; guarda si se pulsa izquierda
	ld de,00008h		;8778   ; 8: para sumarlo
	add hl,de			;877b   ; HL + 8: para sumarlo
	call siguiente_dibujo		;877c   ; de la lista de su animacion
	dec hl			;877f   ; HL, al byte de antes
	ld (hl),a			;8780   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8781   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8782   ; sale de media_vuelta si hay acarreo
	dec hl			;8783   ; HL, al byte de antes
	dec hl			;8784   ; HL, al byte de antes
	ld a,(hl)			;8785   ; lee el byte que toca
	xor 001h		;8786   ; A, con los bits de 1 del reves
	ld (hl),a			;8788   ; lo guarda donde apunta HL
	ld de,00005h		;8789   ; 5: para restarlo
	sbc hl,de		;878c   ; HL - 5: para restarlo
	ld de,acaba_la_vuelta		;878e   ; la rutina: acaba la vuelta
	ld (hl),e			;8791   ; guarda acaba la vuelta, byte bajo
	inc hl			;8792   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8793   ; guarda acaba la vuelta, byte alto
	scf			;8794   ; acarreo: media_vuelta dice que no
	ret			;8795   ; sale con acarreo de media_vuelta
acaba_la_vuelta:		; Acaba la vuelta
	xor a			;8796   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8797   ; guarda si se pulsa derecha
	ld (0c361h),a		;879a   ; guarda si se pulsa izquierda
	ld de,00008h		;879d   ; 8: para sumarlo
	add hl,de			;87a0   ; HL + 8: para sumarlo
	call siguiente_dibujo		;87a1   ; de la lista de su animacion
	dec hl			;87a4   ; HL, al byte de antes
	ld (hl),a			;87a5   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;87a6   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;87a7   ; sale de acaba_la_vuelta si hay acarreo
	ld de,00007h		;87a8   ; 7: para restarlo
	sbc hl,de		;87ab   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;87ad   ; vuelve a estar de pie
acaba_la_vuelta_1:
	ld a,001h		;87b0   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;87b2   ; guarda si no hace caso al disparo
empieza_a_disparar:		; Gasta una bala
	ld a,(0c304h)		;87b5   ; los disparos que quedan
	or a			;87b8   ; los disparos que quedan: es cero?
	jp z,vuelve_a_estar_de_pie		;87b9   ; si: vuelve a estar de pie
	dec a			;87bc   ; los disparos que quedan - 1
	ld (0c304h),a		;87bd   ; guarda los disparos que quedan
	ld a,005h		;87c0
	call pide_un_sonido		;87c2   ; si no suena otro de mas prisa
	ld de,l87d6h		;87c5
	ld (hl),e			;87c8
	inc hl			;87c9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;87ca
	ld bc,00008h		;87cb   ; 8: para sumarlo
	add hl,bc			;87ce   ; HL + 8: para sumarlo
	ld a,00bh		;87cf   ; 0x0B, para guardarlo donde apunta HL
	ld (hl),a			;87d1   ; lo guarda donde apunta HL
	dec hl			;87d2   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;87d3   ; lo guarda donde apunta HL
	sbc hl,bc		;87d4   ; 8: para sumarlo - 8: para sumarlo
L_87D6:
	ld a,001h		;87d6   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;87d8   ; guarda si no hace caso al disparo
dispara:		; Dispara
	call mira_si_le_dan		;87db   ; de pie
	jp z,le_dan		;87de   ; si: se echa atras y pierde energia
	ld de,00008h		;87e1   ; 8: para sumarlo
	add hl,de			;87e4   ; HL + 8: para sumarlo
	call siguiente_dibujo		;87e5   ; de la lista de su animacion
	dec hl			;87e8   ; HL, al byte de antes
	ld (hl),a			;87e9   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;87ea   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;87eb   ; sale de dispara si hay acarreo
	ld de,00007h		;87ec   ; 7: para restarlo
	and a			;87ef   ; quita el acarreo antes de restar
	sbc hl,de		;87f0   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;87f2   ; vuelve a estar de pie
empieza_un_golpe:		; Empieza un golpe
	ld a,004h		;87f5
	call pide_un_sonido		;87f7   ; si no suena otro de mas prisa
	ld de,da_un_golpe		;87fa   ; la rutina: da un golpe
	ld (hl),e			;87fd   ; guarda da un golpe, byte bajo
	inc hl			;87fe   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;87ff   ; guarda da un golpe, byte alto
	ld bc,00008h		;8800   ; 8: para sumarlo
	add hl,bc			;8803   ; HL + 8: para sumarlo
	ld a,010h		;8804   ; 0x10, para guardarlo donde apunta HL
	ld (hl),a			;8806   ; lo guarda donde apunta HL
	dec hl			;8807   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8808   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8809   ; de la lista de su animacion
	dec hl			;880c   ; HL, al byte de antes
	ld (hl),a			;880d   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;880e   ; acarreo: empieza_un_golpe dice que no
	ret			;880f   ; sale con acarreo de empieza_un_golpe
da_un_golpe:		; Da un golpe
	call mira_si_le_dan		;8810   ; de pie
	jp z,le_dan		;8813   ; si: se echa atras y pierde energia
	ld de,00008h		;8816   ; 8: para sumarlo
	add hl,de			;8819   ; HL + 8: para sumarlo
	call siguiente_dibujo		;881a   ; de la lista de su animacion
	dec hl			;881d   ; HL, al byte de antes
	ld (hl),a			;881e   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;881f   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8820   ; sale de da_un_golpe si hay acarreo
	ld de,00007h		;8821   ; 7: para restarlo
	sbc hl,de		;8824   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;8826   ; vuelve a estar de pie
da_un_golpe_1:
	ld a,001h		;8829   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;882b   ; guarda si no hace caso al disparo
empieza_a_dar_golpes_seguidos:		; Empieza a dar golpes seguidos
	xor a			;882e   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;882f   ; guarda si se pulsa derecha
	ld (0c361h),a		;8832   ; guarda si se pulsa izquierda
	ld de,quieta_con_el_disparo		;8835   ; la rutina: quieta con el disparo
	ld (hl),e			;8838   ; guarda quieta con el disparo, byte bajo
	inc hl			;8839   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;883a   ; guarda quieta con el disparo, byte alto
	ld bc,00008h		;883b   ; 8: para sumarlo
	add hl,bc			;883e   ; HL + 8: para sumarlo
	ld a,016h		;883f   ; 0x16, para guardarlo donde apunta HL
	ld (hl),a			;8841   ; lo guarda donde apunta HL
	dec hl			;8842   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8843   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8844   ; de la lista de su animacion
	dec hl			;8847   ; HL, al byte de antes
	ld (hl),a			;8848   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;8849   ; acarreo: empieza_a_dar_golpes_seguidos dice que no
	ret			;884a   ; sale con acarreo de empieza_a_dar_golpes_seguidos
quieta_con_el_disparo:		; Quieta con el disparo
	ld a,001h		;884b   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;884d   ; guarda si no hace caso al disparo
da_golpes_seguidos:		; Da golpes seguidos
	xor a			;8850   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8851   ; guarda si se pulsa derecha
	ld (0c361h),a		;8854   ; guarda si se pulsa izquierda
	call mira_si_le_dan		;8857   ; de pie
	jp z,le_dan		;885a   ; si: se echa atras y pierde energia
	ld de,00008h		;885d   ; 8: para sumarlo
	add hl,de			;8860   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8861   ; de la lista de su animacion
	dec hl			;8864   ; HL, al byte de antes
	ld (hl),a			;8865   ; lo guarda donde apunta HL: de la lista de su animacion
	jr c,da_golpes_seguidos_1		;8866   ; si: adelante, a 0x887A
	cp 00ch		;8868   ; 0x0C?
	scf			;886a   ; acarreo: da_golpes_seguidos dice que no
	ret nz			;886b   ; sale de da_golpes_seguidos si no es cero
	ld a,(079a8h)		;886c   ; la cuenta de cuadros
	and 001h		;886f   ; la cuenta de cuadros: solo los bits de 1
	scf			;8871   ; acarreo: da_golpes_seguidos dice que no
	ret nz			;8872   ; sale de da_golpes_seguidos si no es cero
	ld a,004h		;8873
	call pide_un_sonido		;8875   ; si no suena otro de mas prisa
	scf			;8878   ; acarreo: da_golpes_seguidos dice que no
	ret			;8879   ; sale con acarreo de da_golpes_seguidos
da_golpes_seguidos_1:
	ld de,00007h		;887a   ; 7: para restarlo
	and a			;887d   ; quita el acarreo antes de restar
	sbc hl,de		;887e   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;8880   ; vuelve a estar de pie
da_golpes_seguidos_2:
	ld a,001h		;8883   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;8885   ; guarda si no hace caso al disparo
empieza_una_voltereta:		; Empieza una voltereta
	ld de,l8899h		;8888
	ld (hl),e			;888b
	inc hl			;888c   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;888d
	ld bc,00008h		;888e   ; 8: para sumarlo
	add hl,bc			;8891   ; HL + 8: para sumarlo
	ld a,01eh		;8892   ; 0x1E, para guardarlo donde apunta HL
	ld (hl),a			;8894   ; lo guarda donde apunta HL
	dec hl			;8895   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8896   ; lo guarda donde apunta HL
	sbc hl,bc		;8897   ; 8: para sumarlo - 8: para sumarlo
L_8899:
	ld a,001h		;8899   ; 1, para si no hace caso al disparo
	ld (0732ch),a		;889b   ; guarda si no hace caso al disparo
patada_en_voltereta:		; Patada en voltereta
	ld de,(071c9h)		;889e   ; la columna de Lorna
	ld a,e			;88a2   ; la columna de Lorna, byte bajo, a A
	and 001h		;88a3   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,patada_en_voltereta_1		;88a5   ; no: adelante, a 0x88BD: de pie
	inc e			;88a7   ; la columna de Lorna, byte bajo + 1
	inc e			;88a8   ; la columna de Lorna, byte bajo + 1
	ld a,d			;88a9   ; la columna de Lorna, byte alto, a A
	add a,030h		;88aa   ; la columna de Lorna, byte alto + 0x30
	ld d,a			;88ac   ; la columna de Lorna, byte alto, a D
	ld bc,00102h		;88ad
	ld a,(071cbh)		;88b0   ; la pantalla de Lorna
	push hl			;88b3   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;88b4   ; lo menor de lo que haya
	pop hl			;88b7   ; HL otra vez: de pie
	cp 004h		;88b8   ; 4?
	jp nz,empieza_a_caer		;88ba   ; no: empieza a caer
patada_en_voltereta_1:
	call mira_si_le_dan		;88bd   ; de pie
	jp z,le_dan		;88c0   ; si: se echa atras y pierde energia
	xor a			;88c3   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;88c4   ; guarda si se pulsa derecha
	inc a			;88c7
	ld (0c361h),a		;88c8   ; guarda si se pulsa izquierda
	ld de,(071c9h)		;88cb   ; la columna de Lorna
	ld a,(071cch)		;88cf   ; si mira a la izquierda
	neg		;88d2   ; si mira a la izquierda, con el signo cambiado
	jr nz,patada_en_voltereta_2		;88d4   ; no: adelante, a 0x88E4
	xor a			;88d6   ; A a cero, para si se pulsa izquierda
	ld (0c361h),a		;88d7   ; guarda si se pulsa izquierda
	inc a			;88da
	ld (0c362h),a		;88db   ; guarda si se pulsa derecha
	ld a,e			;88de   ; la columna de Lorna, byte bajo, a A
	add a,004h		;88df   ; la columna de Lorna, byte bajo + 4
	ld e,a			;88e1   ; la columna de Lorna, byte bajo, a E
	ld a,001h		;88e2
patada_en_voltereta_2:
	ex af,af'			;88e4   ; guarda A en el otro juego
	ld a,e			;88e5   ; la columna de Lorna, byte bajo, a A
	and 001h		;88e6   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,patada_en_voltereta_3		;88e8   ; no: adelante, a 0x88F9
	push hl			;88ea   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld bc,00602h		;88eb
	ld a,(071cbh)		;88ee   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;88f1   ; lo menor de lo que haya
	pop hl			;88f4   ; HL otra vez, como en 0x88EA
	cp 004h		;88f5   ; 4?
	jr z,patada_en_voltereta_4		;88f7   ; si: adelante, a 0x890E: vuelve a estar de pie
patada_en_voltereta_3:
	ex af,af'			;88f9   ; recupera el A guardado
	inc hl			;88fa   ; HL al byte siguiente, para la proxima
	inc hl			;88fb   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;88fc
	ld (hl),a			;88fd   ; lo guarda donde apunta HL
	ld de,00006h		;88fe   ; 6: para sumarlo
	add hl,de			;8901   ; HL + 6: para sumarlo
	call siguiente_dibujo		;8902   ; de la lista de su animacion
	dec hl			;8905   ; HL, al byte de antes
	ld (hl),a			;8906   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8907   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8908   ; sale de patada_en_voltereta si hay acarreo
	ld de,00007h		;8909   ; 7: para restarlo
	sbc hl,de		;890c   ; HL - 7: para restarlo
patada_en_voltereta_4:
	call vuelve_a_estar_de_pie		;890e   ; vuelve a estar de pie
	ld (hl),007h		;8911
	ld a,006h		;8913
	call pide_un_sonido		;8915   ; si no suena otro de mas prisa
	scf			;8918   ; acarreo: patada_en_voltereta dice que no
	ret			;8919   ; sale con acarreo de patada_en_voltereta
salta_a_la_derecha:		; Salta a la derecha
	ld a,(071cch)		;891a   ; si mira a la izquierda
	or a			;891d   ; si mira a la izquierda: es cero?
	jr z,salta_a_la_derecha_1		;891e   ; si: adelante, a 0x8925: si se pulsa derecha
	xor a			;8920   ; A a cero, para si mira a la izquierda
	ld (071cch),a		;8921   ; guarda si mira a la izquierda
	ret			;8924   ; fin de salta_a_la_derecha
salta_a_la_derecha_1:
	xor a			;8925   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8926   ; guarda si se pulsa derecha
	ld (0c361h),a		;8929   ; guarda si se pulsa izquierda
	call mira_si_le_dan		;892c   ; de pie
	jp z,le_dan		;892f   ; si: se echa atras y pierde energia
	ld de,(071c9h)		;8932   ; la columna de Lorna
	ld a,e			;8936   ; la columna de Lorna, byte bajo, a A
	and 001h		;8937   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,salta_a_la_derecha_2		;8939   ; no: adelante, a 0x8956: si se pulsa derecha
	ld a,e			;893b   ; la columna de Lorna, byte bajo, a A
	add a,005h		;893c   ; la columna de Lorna, byte bajo + 5
	ld e,a			;893e   ; la columna de Lorna, byte bajo, a E
	ld bc,(0736dh)		;893f
	ld a,(bc)			;8943
	add a,d			;8944   ; la columna de Lorna, byte bajo + D
	ld d,a			;8945
	ld bc,00602h		;8946
	ld a,(071cbh)		;8949   ; la pantalla de Lorna
	push hl			;894c   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;894d   ; lo menor de lo que haya
	pop hl			;8950   ; HL otra vez: si se pulsa derecha
	cp 004h		;8951   ; 4?
	jp z,empieza_a_caer		;8953   ; si: empieza a caer
salta_a_la_derecha_2:
	ld a,001h		;8956   ; 1, para si se pulsa derecha
	ld (0c362h),a		;8958   ; guarda si se pulsa derecha
	call paso_del_salto		;895b   ; de una lista
	inc hl			;895e   ; HL al byte siguiente, para la proxima
	inc hl			;895f   ; HL al byte siguiente, para la proxima
	inc (hl)			;8960
	dec hl			;8961   ; HL, al byte de antes
	dec hl			;8962   ; HL, al byte de antes
	cp 004h		;8963   ; 4?
	jp z,pisa_el_suelo		;8965   ; si: pisa el suelo
	and a			;8968   ; sale sin acarreo, y con Z si A es cero
	ret			;8969   ; sale con Z si A es cero, y sin acarreo de salta_a_la_derecha
salta_a_la_izquierda:		; Salta a la izquierda
	ld a,(071cch)		;896a   ; si mira a la izquierda
	or a			;896d   ; si mira a la izquierda: es cero?
	jr nz,salta_a_la_izquierda_1		;896e   ; no: adelante, a 0x8976: si se pulsa derecha
	ld a,001h		;8970   ; 1, para si mira a la izquierda
	ld (071cch),a		;8972   ; guarda si mira a la izquierda
	ret			;8975   ; fin de salta_a_la_izquierda
salta_a_la_izquierda_1:
	xor a			;8976   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8977   ; guarda si se pulsa derecha
	ld (0c361h),a		;897a   ; guarda si se pulsa izquierda
	call mira_si_le_dan		;897d   ; de pie
	jp z,le_dan		;8980   ; si: se echa atras y pierde energia
	ld de,(071c9h)		;8983   ; la columna de Lorna
	ld a,e			;8987   ; la columna de Lorna, byte bajo, a A
	and 001h		;8988   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,salta_a_la_izquierda_2		;898a   ; no: adelante, a 0x89A4: si se pulsa izquierda
	dec e			;898c   ; la columna de Lorna, byte bajo - 1
	ld bc,(0736dh)		;898d
	ld a,(bc)			;8991
	add a,d			;8992   ; la columna de Lorna, byte bajo + la columna de Lorna, byte alto
	ld d,a			;8993   ; la columna de Lorna, a D
	ld bc,00602h		;8994
	ld a,(071cbh)		;8997   ; la pantalla de Lorna
	push hl			;899a   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;899b   ; lo menor de lo que haya
	pop hl			;899e   ; HL otra vez: si se pulsa izquierda
	cp 004h		;899f   ; 4?
	jp z,empieza_a_caer		;89a1   ; si: empieza a caer
salta_a_la_izquierda_2:
	ld a,001h		;89a4   ; 1, para si se pulsa izquierda
	ld (0c361h),a		;89a6   ; guarda si se pulsa izquierda
	call paso_del_salto		;89a9   ; de una lista
	inc hl			;89ac   ; HL al byte siguiente, para la proxima
	inc hl			;89ad   ; HL al byte siguiente, para la proxima
	dec (hl)			;89ae
	dec hl			;89af   ; HL, al byte de antes
	dec hl			;89b0   ; HL, al byte de antes
	cp 004h		;89b1   ; 4?
	jp z,pisa_el_suelo		;89b3   ; si: pisa el suelo
	and a			;89b6   ; sale sin acarreo, y con Z si A es cero
	ret			;89b7   ; sale con Z si A es cero, y sin acarreo de salta_a_la_izquierda
paso_del_salto:		; De una lista
	push hl			;89b8   ; guarda HL mientras llama a siguiente_dibujo y que_hay_en_un_rectangulo
	inc hl			;89b9   ; HL al byte siguiente, para la proxima
	inc hl			;89ba   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;89bb
	inc e			;89bc
	inc e			;89bd
	inc hl			;89be   ; HL al byte siguiente, para la proxima
	ld bc,(0736dh)		;89bf
	ld a,(bc)			;89c3
	inc bc			;89c4   ; BC, uno mas
	ld (0736dh),bc		;89c5
	add a,(hl)			;89c9
	ld (hl),a			;89ca   ; lo guarda donde apunta HL
	add a,030h		;89cb   ; A + 0x30
	ld d,a			;89cd
	ld a,(bc)			;89ce
	or a			;89cf   ; A es cero?
	jr nz,paso_del_salto_1		;89d0   ; no: adelante, a 0x89E2
	inc bc			;89d2   ; BC, uno mas
	ld (0736dh),bc		;89d3
	push de			;89d7   ; guarda DE mientras llama a siguiente_dibujo
	ld bc,00005h		;89d8   ; 5: para sumarlo
	add hl,bc			;89db   ; HL + 5: para sumarlo
	call siguiente_dibujo		;89dc   ; de la lista de su animacion
	dec hl			;89df   ; HL, al byte de antes
	ld (hl),a			;89e0   ; lo guarda donde apunta HL: de la lista de su animacion
	pop de			;89e1   ; DE otra vez, como en 0x89D7
paso_del_salto_1:
	ld a,e			;89e2
	and 001h		;89e3   ; A: solo los bits de 1
	ld a,000h		;89e5
	jr nz,paso_del_salto_2		;89e7   ; no: adelante, a 0x89FE
	ld a,d			;89e9
	and 0f8h		;89ea   ; A: solo los bits de 0xF8
	ld d,a			;89ec
	ld a,(07326h)		;89ed   ; la altura del suelo
	cp d			;89f0   ; la altura del suelo, contra D
	ld a,000h		;89f1
	jr nz,paso_del_salto_2		;89f3   ; no: adelante, a 0x89FE
	ld bc,00102h		;89f5
	ld a,(071cbh)		;89f8   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;89fb   ; lo menor de lo que haya
paso_del_salto_2:
	pop hl			;89fe   ; HL otra vez, como en 0x89B8
	ret			;89ff   ; fin de paso_del_salto
empieza_a_caer:		; Empieza a caer
	ld de,cae		;8a00   ; la rutina: cae
	ld (hl),e			;8a03   ; guarda cae, byte bajo
	inc hl			;8a04   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8a05   ; guarda cae, byte alto
	ld bc,00006h		;8a06   ; 6: para sumarlo
	add hl,bc			;8a09   ; HL + 6: para sumarlo
	ld (hl),000h		;8a0a   ; 0, en 6: para sumarlo
	ld c,007h		;8a0c
	sbc hl,bc		;8a0e   ; 6: para sumarlo - BC
cae:		; Cae
	call mira_si_le_dan		;8a10   ; de pie
	jp z,le_dan		;8a13   ; si: se echa atras y pierde energia
	ld de,(071c9h)		;8a16   ; la columna de Lorna
	ld a,e			;8a1a   ; la columna de Lorna, byte bajo, a A
	and 001h		;8a1b   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,cae_1		;8a1d   ; no: adelante, a 0x8A3C
	ld a,d			;8a1f   ; la columna de Lorna, byte alto, a A
	and 0f8h		;8a20   ; la columna de Lorna, byte alto: solo los bits de 0xF8
	add a,030h		;8a22   ; la columna de Lorna, byte alto + 0x30
	ld d,a			;8a24   ; la columna de Lorna, byte alto, a D
	ld a,(07326h)		;8a25   ; la altura del suelo
	cp d			;8a28   ; la altura del suelo, contra la columna de Lorna, byte alto
	jr nz,cae_1		;8a29   ; no: adelante, a 0x8A3C
	ld bc,00102h		;8a2b
	inc e			;8a2e
	inc e			;8a2f
	ld a,(071cbh)		;8a30   ; la pantalla de Lorna
	push hl			;8a33   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;8a34   ; lo menor de lo que haya
	pop hl			;8a37   ; HL otra vez, como en 0x8A33
	cp 004h		;8a38   ; 4?
	jr z,pisa_el_suelo		;8a3a   ; si: pisa el suelo
cae_1:
	inc hl			;8a3c   ; HL al byte siguiente, para la proxima
	inc hl			;8a3d   ; HL al byte siguiente, para la proxima
	inc hl			;8a3e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8a3f   ; lee el byte que toca
	and 0f8h		;8a40   ; A: solo los bits de 0xF8
	add a,008h		;8a42   ; A + 8
	ld (hl),a			;8a44   ; lo guarda donde apunta HL
	ret			;8a45   ; fin de cae
pisa_el_suelo:		; Pisa el suelo
	inc hl			;8a46   ; HL al byte siguiente, para la proxima
	inc hl			;8a47   ; HL al byte siguiente, que es el que toca
	ld a,(071cch)		;8a48   ; si mira a la izquierda
	add a,(hl)			;8a4b   ; si mira a la izquierda + .
	and 0feh		;8a4c   ; A: solo los bits de 0xFE
	ld (hl),a			;8a4e   ; lo guarda donde apunta HL: si mira a la izquierda
	inc hl			;8a4f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8a50   ; lee el byte que toca
	and 0f8h		;8a51   ; A: solo los bits de 0xF8
	ld (hl),a			;8a53   ; lo guarda donde apunta HL
	ld bc,00006h		;8a54   ; 6: para sumarlo
	add hl,bc			;8a57   ; HL + 6: para sumarlo
	ld a,001h		;8a58   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;8a5a   ; lo guarda donde apunta HL
	dec hl			;8a5b   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),a			;8a5c   ; lo guarda donde apunta HL
	dec hl			;8a5d   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),007h		;8a5e   ; 7, en 6: para sumarlo
	ld bc,00006h		;8a60   ; 6: para restarlo
	and a			;8a63   ; quita el acarreo antes de restar
	sbc hl,bc		;8a64   ; 6: para sumarlo - 6: para restarlo
	ld de,08476h		;8a66   ; la rutina: mira el suelo y las teclas
	ld (hl),d			;8a69   ; guarda mira el suelo y las teclas, byte alto en 6: para sumarlo
	dec hl			;8a6a   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),e			;8a6b   ; guarda mira el suelo y las teclas, byte bajo en 6: para sumarlo
	ld a,006h		;8a6c
	call pide_un_sonido		;8a6e   ; si no suena otro de mas prisa
	scf			;8a71   ; acarreo: pisa_el_suelo dice que no
	ret			;8a72   ; sale con acarreo de pisa_el_suelo
mira_si_le_dan:		; De pie
	ld bc,00502h		;8a73
	ld de,(071c9h)		;8a76   ; la columna de Lorna
	ld a,(071c9h)		;8a7a   ; la columna de Lorna
	and 001h		;8a7d   ; la columna de Lorna: solo los bits de 1
	ld a,000h		;8a7f   ; 0, a comparar con la columna de Lorna, byte alto
	ret nz			;8a81   ; sale de mira_si_le_dan si no es cero
	ld a,(07326h)		;8a82   ; la altura del suelo
	sub 028h		;8a85   ; la altura del suelo - 0x28
	cp d			;8a87   ; la altura del suelo, contra la columna de Lorna, byte alto
	jr nc,mira_si_le_dan_aqui		;8a88   ; no: mira si le dan aqui
	xor a			;8a8a   ; A a cero, y sin acarreo
	ld a,000h		;8a8b
	ret			;8a8d   ; fin de mira_si_le_dan
mira_si_le_dan_aqui:		; Mira si le dan aqui
	ld a,(071c9h)		;8a8e   ; la columna de Lorna
	and 001h		;8a91   ; la columna de Lorna: solo los bits de 1
	ld a,000h		;8a93
	ret nz			;8a95   ; sale de mira_si_le_dan_aqui si no es cero
	push bc			;8a96   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	push hl			;8a97   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	inc e			;8a98   ; la columna de Lorna, byte bajo + 1
	inc e			;8a99   ; la columna de Lorna, byte bajo + 1
	ld a,(071cbh)		;8a9a   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8a9d   ; lo menor de lo que haya
	pop hl			;8aa0   ; HL otra vez, como en 0x8A97
	pop bc			;8aa1   ; BC otra vez, como en 0x8A96
	cp 048h		;8aa2   ; 0x48?
	ret z			;8aa4   ; sale de mira_si_le_dan_aqui si es igual
	cp 050h		;8aa5   ; 0x50?
	ret z			;8aa7   ; sale de mira_si_le_dan_aqui si es igual
	cp 028h		;8aa8   ; 0x28?
	ret z			;8aaa   ; sale de mira_si_le_dan_aqui si es igual
	cp 030h		;8aab   ; 0x30?
	ret			;8aad   ; sale con las banderas de esa comparacion de mira_si_le_dan_aqui
le_dan:		; Se echa atras y pierde energia
	cp 000h		;8aae   ; 0?
	jr z,pierde_energia_1		;8ab0   ; si: adelante, a 0x8B0E: la energia
	cp 048h		;8ab2   ; 0x48?
	jr nz,le_dan_1		;8ab4   ; no: adelante, a 0x8ABC: la energia
	xor a			;8ab6   ; A a cero, para la energia
	ld (0c302h),a		;8ab7   ; guarda la energia
	ld a,028h		;8aba   ; 0x28, para la energia
le_dan_1:
	cp 050h		;8abc   ; 0x28, para la energia: 0x50?
	jr nz,le_dan_2		;8abe   ; no: adelante, a 0x8AC6: la rutina: retrocede a la izquierda
	xor a			;8ac0   ; A a cero, para la energia
	ld (0c302h),a		;8ac1   ; guarda la energia
	ld a,030h		;8ac4
le_dan_2:
	cp 028h		;8ac6   ; 0x28?
	jr z,retrocede_a_la_izquierda_1		;8ac8   ; si: adelante, a 0x8ADE: la rutina: retrocede a la derecha
	cp 030h		;8aca   ; 0x30?
	ret nz			;8acc   ; sale de le_dan si no es igual
	ld de,retrocede_a_la_izquierda		;8acd   ; la rutina: retrocede a la izquierda
	ld (hl),e			;8ad0   ; guarda retrocede a la izquierda, byte bajo
	inc hl			;8ad1   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8ad2   ; guarda retrocede a la izquierda, byte alto
	inc hl			;8ad3   ; HL al byte siguiente, para la proxima
	dec (hl)			;8ad4
	scf			;8ad5   ; acarreo: le_dan dice que no
	ret			;8ad6   ; sale con acarreo de le_dan
retrocede_a_la_izquierda:		; Retrocede a la izquierda
	inc hl			;8ad7   ; HL al byte siguiente, para la proxima
	inc hl			;8ad8   ; HL al byte siguiente, para la proxima
	dec (hl)			;8ad9
	dec hl			;8ada   ; HL, al byte de antes
	dec hl			;8adb   ; HL, al byte de antes
	jr pierde_energia		;8adc   ; pierde energia
retrocede_a_la_izquierda_1:
	ld de,retrocede_a_la_derecha		;8ade   ; la rutina: retrocede a la derecha
	ld (hl),e			;8ae1   ; guarda retrocede a la derecha, byte bajo
	inc hl			;8ae2   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8ae3   ; guarda retrocede a la derecha, byte alto
	inc hl			;8ae4   ; HL al byte siguiente, para la proxima
	inc (hl)			;8ae5
	scf			;8ae6   ; acarreo: retrocede_a_la_izquierda dice que no
	ret			;8ae7   ; sale con acarreo de retrocede_a_la_izquierda
retrocede_a_la_derecha:		; Retrocede a la derecha
	inc hl			;8ae8   ; HL al byte siguiente, para la proxima
	inc hl			;8ae9   ; HL al byte siguiente, para la proxima
	inc (hl)			;8aea
	dec hl			;8aeb   ; HL, al byte de antes
	dec hl			;8aec   ; HL, al byte de antes
pierde_energia:		; Pierde energia
	push hl			;8aed   ; guarda HL: hace falta para otra cosa (la altura del suelo)
	call 0c309h		;8aee
	pop hl			;8af1   ; HL otra vez: la altura del suelo
	ld a,(07326h)		;8af2   ; la altura del suelo
	sub 030h		;8af5   ; la altura del suelo - 0x30
	ld (071cah),a		;8af7   ; guarda la altura de Lorna
	ld a,(0c302h)		;8afa   ; la energia
	cp 010h		;8afd   ; la energia: 0x10?
	jr c,pierde_energia_1		;8aff   ; si: adelante, a 0x8B0E: la energia
	sub 00fh		;8b01   ; la energia - 0x0F
	ld (0c302h),a		;8b03   ; guarda la energia
	ld a,002h		;8b06
	call pide_un_sonido		;8b08   ; si no suena otro de mas prisa
	jp vuelve_a_estar_de_pie		;8b0b   ; vuelve a estar de pie
pierde_energia_1:
	xor a			;8b0e   ; A a cero, para la energia
	ld (0c302h),a		;8b0f   ; guarda la energia
	jp muere		;8b12   ; con su animacion
aparece_la_piedra:		; Por un lado, botando
	ld a,(073efh)		;8b15   ; la espera entre enemigos
	or a			;8b18   ; la espera entre enemigos: es cero?
	scf			;8b19   ; acarreo: aparece_la_piedra dice que no
	ret nz			;8b1a   ; sale de aparece_la_piedra si no es cero
	ld bc,0000bh		;8b1b   ; 11: para sumarlo
	add hl,bc			;8b1e   ; HL + 11: para sumarlo
	call numero_al_azar		;8b1f   ; numero al azar
	and 0fch		;8b22   ; A: solo los bits de 0xFC
	and (hl)			;8b24
	scf			;8b25   ; acarreo: aparece_la_piedra dice que no
	ret nz			;8b26   ; sale de aparece_la_piedra si no es cero
	ld a,(hl)			;8b27   ; lee el byte que toca
	and 003h		;8b28   ; A: solo los bits de 3
	call z,numero_al_azar		;8b2a   ; numero al azar
	and 001h		;8b2d   ; A: solo los bits de 1
	push af			;8b2f   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0f6h		;8b30   ; 0xF6, para guardarlo donde apunta HL
	jr nz,aparece_la_piedra_1		;8b32   ; no: adelante, a 0x8B36
	ld a,00ah		;8b34   ; 0x0A, para guardarlo donde apunta HL
aparece_la_piedra_1:
	inc hl			;8b36   ; HL al byte siguiente, que es el que toca
	ld (hl),006h		;8b37
	inc hl			;8b39   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8b3a   ; lo guarda donde apunta HL
	inc hl			;8b3b   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8b3c
	inc hl			;8b3e   ; HL al byte siguiente, que es el que toca
	ld (hl),004h		;8b3f
	inc hl			;8b41   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8b42
	ld bc,00007h		;8b44   ; 7: para restarlo
	sbc hl,bc		;8b47   ; HL - 7: para restarlo
	ld a,03ch		;8b49   ; 0x3C, para guardarlo donde apunta HL
	ld (hl),a			;8b4b   ; lo guarda donde apunta HL
	dec hl			;8b4c   ; HL, al byte de antes
	ld (hl),a			;8b4d   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8b4e   ; de la lista de su animacion
	dec hl			;8b51   ; HL, al byte de antes
	ld (hl),a			;8b52   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;8b53   ; HL, al byte de antes
	dec hl			;8b54   ; HL, al byte de antes
	dec hl			;8b55   ; HL, al byte de antes
	ld a,(07326h)		;8b56   ; la altura del suelo
	sub 058h		;8b59   ; la altura del suelo - 0x58
	ld d,a			;8b5b   ; la altura del suelo, a D
	pop af			;8b5c   ; A y banderas otra vez: la columna de la camara
	ld e,01bh		;8b5d
	jr nz,aparece_la_piedra_2		;8b5f   ; no: adelante, a 0x8B63: la columna de la camara
	ld e,0fdh		;8b61
aparece_la_piedra_2:
	ld a,(0733ah)		;8b63   ; la columna de la camara
	add a,e			;8b66   ; la columna de la camara + E
	ld e,a			;8b67
	ld a,(0733bh)		;8b68   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;8b6b   ; si se pasa de columna
	ld (hl),a			;8b6e   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;8b6f   ; HL, al byte de antes
	ld (hl),d			;8b70
	dec hl			;8b71   ; HL, al byte de antes
	ld (hl),e			;8b72
	dec hl			;8b73   ; HL, al byte de antes
	ld de,rueda_la_piedra		;8b74   ; la rutina: rueda la piedra
	ld (hl),d			;8b77   ; guarda rueda la piedra, byte alto
	dec hl			;8b78   ; HL, al byte de antes
	ld (hl),e			;8b79   ; guarda rueda la piedra, byte bajo
rueda_la_piedra:		; Rueda la piedra
	ld bc,0000ch		;8b7a   ; 12: para sumarlo
	add hl,bc			;8b7d   ; HL + 12: para sumarlo
	ld a,(hl)			;8b7e   ; lee el byte que toca
	sub 001h		;8b7f   ; 12: para sumarlo - 1
	adc a,000h		;8b81   ; 12: para sumarlo + 0, con el acarreo
	ld (hl),a			;8b83   ; lo guarda donde apunta HL
	jr nz,bota_la_piedra_2		;8b84   ; no: adelante, a 0x8BB7
	ld (hl),005h		;8b86   ; 5, en 12: para sumarlo
	inc hl			;8b88   ; HL al byte siguiente, para la proxima
	call numero_al_azar		;8b89   ; numero al azar
	ld a,c			;8b8c
	and 003h		;8b8d   ; A: solo los bits de 3
	add a,a			;8b8f   ; un impulso al azar, siempre par
	add a,005h		;8b90   ; A + 5
	ld c,a			;8b92
	ld a,(hl)			;8b93   ; lee el byte que toca
	or a			;8b94   ; sin acarreo
	ld a,c			;8b95
	jp p,bota_la_piedra		;8b96   ; salta: bota la piedra
	neg		;8b99   ; A, con el signo cambiado
bota_la_piedra:		; Bota la piedra
	ld (hl),a			;8b9b   ; lo guarda donde apunta HL
	inc hl			;8b9c   ; HL al byte siguiente, que es el que toca
	xor a			;8b9d   ; A a cero, y sin acarreo
	ld (hl),a			;8b9e   ; lo guarda donde apunta HL
	inc hl			;8b9f   ; HL al byte siguiente, para la proxima
	ld a,c			;8ba0
	and 002h		;8ba1   ; A: solo los bits de 2
	inc a			;8ba3
	ld c,a			;8ba4
	ld a,b			;8ba5
	and 003h		;8ba6   ; A: solo los bits de 3
	ld a,c			;8ba8
	jr z,bota_la_piedra_1		;8ba9   ; si: adelante, a 0x8BAD
	neg		;8bab   ; A, con el signo cambiado
bota_la_piedra_1:
	ld (hl),a			;8bad   ; lo guarda donde apunta HL
	inc hl			;8bae   ; HL al byte siguiente, que es el que toca
	xor a			;8baf   ; A a cero, y sin acarreo
	ld (hl),a			;8bb0   ; lo guarda donde apunta HL
	ld bc,00004h		;8bb1   ; 4: para restarlo
	and a			;8bb4   ; quita el acarreo antes de restar
	sbc hl,bc		;8bb5   ; HL - 4: para restarlo
bota_la_piedra_2:
	inc hl			;8bb7   ; HL al byte siguiente, para la proxima
	inc hl			;8bb8   ; HL al byte siguiente, para la proxima
	inc hl			;8bb9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8bba   ; lee el byte que toca
	ld bc,0000ch		;8bbb   ; 12: para restarlo
	and a			;8bbe   ; quita el acarreo antes de restar
	sbc hl,bc		;8bbf   ; HL - 12: para restarlo
	add a,(hl)			;8bc1
	add a,00ah		;8bc2   ; A + 0x0A
	jp m,bota_la_piedra_3		;8bc4   ; se saldria por arriba: se queda como esta
	ld c,a			;8bc7
	ld a,(07326h)		;8bc8   ; la altura del suelo
	sub 058h		;8bcb   ; la altura del suelo - 0x58
	cp c			;8bcd   ; la altura del suelo, contra C
	jr nc,bota_la_piedra_3		;8bce   ; no: adelante, a 0x8BD9: tu golpe, tu disparo o el suelo
	add a,018h		;8bd0   ; la altura del suelo + 0x18
	cp c			;8bd2   ; la altura del suelo, contra C
	jr c,bota_la_piedra_3		;8bd3   ; si: adelante, a 0x8BD9: tu golpe, tu disparo o el suelo
	ld a,c			;8bd5
	sub 00ah		;8bd6   ; A - 0x0A
	ld (hl),a			;8bd8   ; lo guarda donde apunta HL
bota_la_piedra_3:
	dec hl			;8bd9   ; HL, al byte de antes
	dec hl			;8bda   ; HL, al byte de antes
	dec hl			;8bdb   ; HL, al byte de antes
	call que_toca_un_enemigo		;8bdc   ; tu golpe, tu disparo o el suelo
	jr nz,bota_la_piedra_4		;8bdf   ; no: adelante, a 0x8BE6
	cp 000h		;8be1   ; 0?
	jp z,el_que_te_agarra_2		;8be3   ; si: adelante, a 0x996A
bota_la_piedra_4:
	inc hl			;8be6   ; HL al byte siguiente, para la proxima
	inc hl			;8be7   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8be8
	inc hl			;8be9   ; HL al byte siguiente, para la proxima
	inc hl			;8bea   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8beb
	inc hl			;8bec   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8bed   ; lee el byte que toca
	ld bc,00003h		;8bee   ; 3: para sumarlo
	add hl,bc			;8bf1   ; HL + 3: para sumarlo
	or a			;8bf2   ; sin acarreo
	ld a,005h		;8bf3
	jr z,bota_la_piedra_5		;8bf5   ; si: adelante, a 0x8BF9: si se pasa de columna
	ld a,0fdh		;8bf7
bota_la_piedra_5:
	add a,e			;8bf9
	ld e,a			;8bfa
	ld a,d			;8bfb
	call sigue_en_otra_pantalla		;8bfc   ; si se pasa de columna
	ld c,a			;8bff
	ld a,(071cbh)		;8c00   ; la pantalla de Lorna
	cp c			;8c03   ; la pantalla de Lorna, contra C
	jr nz,bota_la_piedra_6		;8c04   ; no: adelante, a 0x8C2D: de la lista de su animacion
	ld a,(0c362h)		;8c06   ; si se pulsa derecha
	ld c,a			;8c09   ; si se pulsa derecha, a C
	ld a,(0c361h)		;8c0a   ; si se pulsa izquierda
	neg		;8c0d   ; si se pulsa izquierda, con el signo cambiado
	add a,c			;8c0f   ; si se pulsa izquierda + si se pulsa derecha
	ld c,a			;8c10   ; si se pulsa izquierda + si se pulsa derecha, a C
	ld a,(071c9h)		;8c11   ; la columna de Lorna
	add a,c			;8c14   ; la columna de Lorna + si se pulsa izquierda + si se pulsa
	srl a		;8c15   ; la columna de Lorna + si se pulsa izquierda + si: entre 2
	srl e		;8c17   ; E: entre 2
	cp e			;8c19   ; la columna de Lorna + si se pulsa, contra E
	jr nz,bota_la_piedra_6		;8c1a   ; no: adelante, a 0x8C2D: de la lista de su animacion
	ld (hl),039h		;8c1c
	ld bc,00004h		;8c1e   ; 4: para sumarlo
	add hl,bc			;8c21   ; HL + 4: para sumarlo
	ld (hl),010h		;8c22   ; 0x10, en 4: para sumarlo
	inc hl			;8c24   ; HL al byte siguiente, para la proxima
	inc hl			;8c25   ; HL al byte siguiente, para la proxima
	inc hl			;8c26   ; HL al byte siguiente, que es el que toca
	ld (hl),008h		;8c27   ; 8, en 4: para sumarlo
	ld c,007h		;8c29
	sbc hl,bc		;8c2b   ; 4: para sumarlo - BC
bota_la_piedra_6:
	call siguiente_dibujo		;8c2d   ; de la lista de su animacion
	ld c,a			;8c30
	ld b,(hl)			;8c31
	push bc			;8c32   ; guarda BC mientras llama a anda_un_enemigo
	push hl			;8c33   ; guarda HL mientras llama a anda_un_enemigo
	ld bc,00008h		;8c34   ; 8: para restarlo
	and a			;8c37   ; quita el acarreo antes de restar
	sbc hl,bc		;8c38   ; HL - 8: para restarlo
	call anda_un_enemigo		;8c3a   ; con la camara y su velocidad
	pop hl			;8c3d   ; HL otra vez, como en 0x8C33
	pop bc			;8c3e   ; BC otra vez, como en 0x8C32
	ld (hl),b			;8c3f
	dec hl			;8c40   ; HL, al byte de antes
	ld (hl),c			;8c41
	and a			;8c42   ; sale sin acarreo, y con Z si A es cero
	ret			;8c43   ; sale con Z si A es cero, y sin acarreo de bota_la_piedra
interruptor_que_espera:		; Lorna, justo delante
	ld de,(071c9h)		;8c44   ; la columna de Lorna
	ld a,(07326h)		;8c48   ; la altura del suelo
	sub 030h		;8c4b   ; la altura del suelo - 0x30
	cp d			;8c4d   ; la altura del suelo, contra la columna de Lorna, byte alto
	scf			;8c4e   ; acarreo: interruptor_que_espera dice que no
	ccf			;8c4f   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nz			;8c50   ; sale de interruptor_que_espera si no es cero
	ld a,(071cbh)		;8c51   ; la pantalla de Lorna
	inc e			;8c54   ; la columna de Lorna, byte bajo + 1
	inc e			;8c55   ; la columna de Lorna, byte bajo + 1
	call columna_en_la_ventana		;8c56   ; columna en la ventana
	ld c,e			;8c59
	inc hl			;8c5a   ; HL al byte siguiente, para la proxima
	inc hl			;8c5b   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8c5c
	inc hl			;8c5d   ; HL al byte siguiente, para la proxima
	inc hl			;8c5e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8c5f   ; lee el byte que toca: columna en la ventana
	call columna_en_la_ventana		;8c60   ; columna en la ventana
	ld a,e			;8c63
	cp c			;8c64
	scf			;8c65   ; acarreo: interruptor_que_espera dice que no
	ccf			;8c66   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nz			;8c67   ; sale de interruptor_que_espera si no es cero
	ld bc,00004h		;8c68   ; 4: para restarlo
	sbc hl,bc		;8c6b   ; HL - 4: para restarlo
	ld de,interruptor_encendido		;8c6d   ; la rutina: interruptor encendido
	ld (hl),e			;8c70   ; guarda interruptor encendido, byte bajo
	inc hl			;8c71   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8c72   ; guarda interruptor encendido, byte alto
	ld c,009h		;8c73
	add hl,bc			;8c75   ; HL + BC
	ld a,(hl)			;8c76   ; lee el byte que toca
	ld c,a			;8c77
	add a,a			;8c78   ; siete bytes por interruptor: por ocho menos uno
	add a,c			;8c79
	add a,a			;8c7a   ; siete bytes por interruptor: por ocho menos uno
	add a,c			;8c7b
	ld c,a			;8c7c
	ld hl,06f06h		;8c7d   ; los interruptores
	add hl,bc			;8c80   ; los interruptores + BC
	ld (hl),001h		;8c81   ; 1, en los interruptores
	inc hl			;8c83   ; HL al byte siguiente de los interruptores
	inc hl			;8c84   ; HL al byte siguiente de los interruptores
	inc hl			;8c85   ; HL al byte siguiente de los interruptores
	ld de,0981bh		;8c86
	ld a,(hl)			;8c89   ; lee los interruptores
	inc hl			;8c8a   ; HL al byte siguiente de los interruptores
	add a,e			;8c8b   ; los interruptores + E
	ld e,a			;8c8c
	ld a,(hl)			;8c8d   ; lee los interruptores
	inc hl			;8c8e   ; HL al byte siguiente de los interruptores
	add a,a			;8c8f   ; x 8: los interruptores
	add a,a			;8c90   ; x 8: los interruptores
	add a,a			;8c91   ; x 8: los interruptores
	add a,d			;8c92   ; los interruptores + los + los + los + D
	ld d,a			;8c93
	ld c,(hl)			;8c94   ; C, byte bajo de los interruptores
	inc hl			;8c95   ; HL al byte siguiente de los interruptores
	ld b,(hl)			;8c96   ; B, byte alto de los interruptores
	di			;8c97   ; sin interrupciones: va a usar la pila o el VDP
enciende_una_luz:		; Abajo, en el panel
	push bc			;8c98   ; guarda BC: el bucle lo gasta
	push de			;8c99   ; guarda DE: el bucle lo gasta
enciende_una_luz_1:
	push bc			;8c9a   ; guarda BC: el bucle lo gasta
	push de			;8c9b   ; guarda DE: el bucle lo gasta
	call 0c61dh		;8c9c
	ex de,hl			;8c9f   ; HL pasa a DE, y al reves
	call 0c453h		;8ca0
	ex de,hl			;8ca3   ; HL pasa a DE, y al reves
	ld b,008h		;8ca4   ; 8 vueltas
	ld a,0a0h		;8ca6
enciende_una_luz_2:
	out (098h),a		;8ca8   ; a la VRAM
	nop			;8caa
	nop			;8cab
	nop			;8cac
	djnz enciende_una_luz_2		;8cad   ; repite desde 0x8CA8, 8 vueltas: a la VRAM
	pop de			;8caf   ; DE otra vez, como en 0x8C9B
	inc e			;8cb0
	pop bc			;8cb1   ; BC otra vez, como en 0x8C9A
	dec c			;8cb2
	jr nz,enciende_una_luz_1		;8cb3   ; no: atras, a 0x8C9A
	pop de			;8cb5   ; DE otra vez, como en 0x8C99
	ld a,d			;8cb6
	add a,008h		;8cb7   ; A + 8
	ld d,a			;8cb9
	pop bc			;8cba   ; BC otra vez: si no suena otro de mas prisa
	djnz enciende_una_luz		;8cbb   ; repite desde 0x8C98, B vueltas
	ld a,001h		;8cbd
	call pide_un_sonido		;8cbf   ; si no suena otro de mas prisa
interruptor_encendido:		; Interruptor encendido
	ei			;8cc2   ; vuelven las interrupciones
	scf			;8cc3   ; acarreo: interruptor_encendido dice que no
	ret			;8cc4   ; sale con acarreo de interruptor_encendido
paso_con_caida:		; Su velocidad y su gravedad, en treintaidosavos
	push hl			;8cc5   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld de,0000ch		;8cc6   ; 12: para sumarlo
	add hl,de			;8cc9   ; HL + 12: para sumarlo
	ld a,(hl)			;8cca   ; lee el byte que toca
	inc hl			;8ccb   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;8ccc   ; 12: para sumarlo + 12: para sumarlo
	ld c,a			;8ccd   ; 12: para sumarlo + 12: para sumarlo, a C
	and 01fh		;8cce   ; 12: para sumarlo + 12: para sumarlo: solo los bits de 0x1F
	ld (hl),a			;8cd0   ; lo guarda donde apunta HL
	inc hl			;8cd1   ; HL al byte siguiente, para la proxima
	inc hl			;8cd2   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8cd3   ; lee el byte que toca
	dec hl			;8cd4   ; HL, al byte de antes de 12: para sumarlo
	or a			;8cd5   ; 12: para sumarlo: es cero?
	jp m,paso_con_caida_1		;8cd6   ; la caida es hacia arriba: no hay tope
	cp 06eh		;8cd9   ; 12: para sumarlo: 0x6E?
	jr c,paso_con_caida_1		;8cdb   ; si: adelante, a 0x8CDF
	ld a,06eh		;8cdd   ; 0x6E, para guardarlo donde apunta HL
paso_con_caida_1:
	add a,(hl)			;8cdf   ; 0x6E, para guardarlo donde apunta HL + 12: para sumarlo
	inc hl			;8ce0   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8ce1   ; lo guarda donde apunta HL
	inc hl			;8ce2   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;8ce3   ; 0x6E + 12: para sumarlo + 12: para sumarlo
	ld b,a			;8ce4   ; 0x6E + 12: para sumarlo + 12: para sumarlo, a B
	and 007h		;8ce5   ; 0x6E + 12: para sumarlo + 12: para sumarlo: solo los bits de 7
	ld (hl),a			;8ce7   ; lo guarda donde apunta HL
	ld e,005h		;8ce8
	sbc hl,de		;8cea   ; 12: para sumarlo - DE
	ld d,(hl)			;8cec   ; D, de 12: para sumarlo
	dec hl			;8ced   ; HL, al byte de antes de 12: para sumarlo
	ld e,(hl)			;8cee   ; E, de 12: para sumarlo
	dec hl			;8cef   ; HL, al byte de antes de 12: para sumarlo
	ld a,b			;8cf0   ; 0x6E + 12: para sumarlo + 12: para sumarlo, a A
	or a			;8cf1   ; 0x6E + 12: para sumarlo + 12: para sumarlo: es cero?
	jp p,paso_con_caida_2		;8cf2   ; la caida es hacia arriba: no hay tope
	neg		;8cf5   ; 0x6E + 12: para sumarlo + 12: para sumarlo, con el signo cambiado
	cp 01eh		;8cf7   ; 0x6E + 12: para sumarlo + 12: para sumarlo: 0x1E?
	jr nc,paso_con_caida_3		;8cf9   ; no: adelante, a 0x8D07
	inc de			;8cfb   ; DE al byte siguiente, para la proxima
	inc de			;8cfc   ; DE al byte siguiente, para la proxima
	jr paso_con_caida_3		;8cfd   ; adelante, a 0x8D07
paso_con_caida_2:
	inc de			;8cff   ; DE al byte siguiente, para la proxima
	inc de			;8d00   ; DE al byte siguiente, para la proxima
	cp 01eh		;8d01   ; 0x6E + 12: para sumarlo + 12: para sumarlo: 0x1E?
	jr c,paso_con_caida_3		;8d03   ; si: adelante, a 0x8D07
	inc de			;8d05   ; DE al byte siguiente, para la proxima
	inc de			;8d06   ; DE al byte siguiente, para la proxima
paso_con_caida_3:
	inc de			;8d07   ; DE al byte siguiente, para la proxima
	ex de,hl			;8d08   ; HL pasa a DE, y al reves
	ldd		;8d09
	inc bc			;8d0b   ; BC, uno mas
	ldd		;8d0c
	inc bc			;8d0e   ; BC, uno mas
	ex de,hl			;8d0f   ; HL pasa a DE, y al reves
	ld de,00005h		;8d10   ; 5: para restarlo
	and a			;8d13   ; quita el acarreo antes de restar
	sbc hl,de		;8d14   ; 12: para sumarlo - 5: para restarlo
	sra c		;8d16   ; 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra c		;8d18   ; 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra c		;8d1a   ; 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra c		;8d1c   ; 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra c		;8d1e   ; 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra b		;8d20   ; 0x6E + 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra b		;8d22   ; 0x6E + 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	sra b		;8d24   ; 0x6E + 12: para sumarlo + 12: para sumarlo: entre 2, con signo
	push bc			;8d26   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	ld a,c			;8d27   ; 12: para sumarlo + 12: para sumarlo, a A
	add a,(hl)			;8d28   ; 12: para sumarlo + 12: para sumarlo + 12: para sumarlo
	ld e,a			;8d29   ; 12 + 12: para sumarlo, a E
	inc hl			;8d2a   ; HL al byte siguiente, que es el que toca
	ld a,b			;8d2b   ; 0x6E + 12: para sumarlo + 12: para sumarlo, a A
	add a,(hl)			;8d2c   ; 0x6E + 12 + 12: para sumarlo
	inc hl			;8d2d   ; HL al byte siguiente, que es el que toca
	ld d,a			;8d2e   ; 0x6E + 12 + 12: para sumarlo, a D
	ld a,(hl)			;8d2f   ; lee el byte que toca
	ld bc,00202h		;8d30
	call que_hay_en_un_rectangulo		;8d33   ; lo menor de lo que haya
	pop bc			;8d36   ; BC otra vez, como en 0x8D26
	pop hl			;8d37   ; HL otra vez, como en 0x8CC5
	cp 000h		;8d38   ; 0?
	jr z,paso_con_caida_4		;8d3a   ; si: adelante, a 0x8D41
	ld a,001h		;8d3c
	or a			;8d3e   ; sin acarreo
	scf			;8d3f   ; acarreo: paso_con_caida dice que no
	ret			;8d40   ; sale con acarreo de paso_con_caida
paso_con_caida_4:
	inc hl			;8d41   ; HL al byte siguiente, para la proxima
	inc hl			;8d42   ; HL al byte siguiente, que es el que toca
	ld a,c			;8d43
	add a,(hl)			;8d44
	inc hl			;8d45   ; HL al byte siguiente, que es el que toca
	ld e,a			;8d46
	ld a,b			;8d47
	add a,(hl)			;8d48
	ld (hl),a			;8d49   ; lo guarda donde apunta HL
	inc hl			;8d4a   ; HL al byte siguiente, que es el que toca
	ld d,a			;8d4b
	ld a,(hl)			;8d4c   ; lee el byte que toca: si se pasa de columna
	call sigue_en_otra_pantalla		;8d4d   ; si se pasa de columna
	ld (hl),a			;8d50   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;8d51   ; HL, al byte de antes
	dec hl			;8d52   ; HL, al byte de antes
	ld (hl),e			;8d53
	dec hl			;8d54   ; HL, al byte de antes
	dec hl			;8d55   ; HL, al byte de antes
	call columna_en_la_ventana		;8d56   ; columna en la ventana
	ld a,e			;8d59
	add a,005h		;8d5a   ; A + 5
	cp 021h		;8d5c   ; 0x21?
	jr c,paso_con_caida_6		;8d5e   ; si: adelante, a 0x8D63
paso_con_caida_5:
	xor a			;8d60   ; A a cero, y sin acarreo
	ccf			;8d61   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;8d62   ; sale con el acarreo del reves de paso_con_caida
paso_con_caida_6:
	ld a,d			;8d63
	add a,008h		;8d64   ; A + 8
	cp 087h		;8d66   ; 0x87?
	jr nc,paso_con_caida_5		;8d68   ; no: atras, a 0x8D60
	or a			;8d6a   ; sin acarreo; Z si A es cero
	ret			;8d6b   ; fin de paso_con_caida
sigue_en_otra_pantalla:		; Si se pasa de columna
	push af			;8d6c   ; guarda A y banderas: hace falta para otra cosa (no se ha salido por la izquierda)
	ld a,e			;8d6d
	or a			;8d6e   ; sin acarreo
	jp p,sigue_en_otra_pantalla_1		;8d6f   ; no se ha salido por la izquierda
	add a,01ch		;8d72   ; A + 0x1C
	ld e,a			;8d74
	pop af			;8d75   ; A y banderas otra vez, como en 0x8D6C
	dec a			;8d76
	ret			;8d77   ; fin de sigue_en_otra_pantalla
sigue_en_otra_pantalla_1:
	cp 01ch		;8d78   ; 0x1C?
	jr c,sigue_en_otra_pantalla_2		;8d7a   ; si: adelante, a 0x8D82
	sub 01ch		;8d7c   ; A - 0x1C
	ld e,a			;8d7e
	pop af			;8d7f   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;8d80
	ret			;8d81   ; fin de sigue_en_otra_pantalla
sigue_en_otra_pantalla_2:
	pop af			;8d82   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;8d83   ; fin de sigue_en_otra_pantalla
columna_en_la_ventana:		; Columna en la ventana
	push bc			;8d84   ; guarda BC: hace falta para otra cosa (la columna de la camara)
	ld b,a			;8d85
	ld a,(0733ah)		;8d86   ; la columna de la camara
	ld c,a			;8d89   ; la columna de la camara, a C
	ld a,(0733bh)		;8d8a   ; la pantalla de la camara
	sub b			;8d8d   ; la pantalla de la camara - B
	neg		;8d8e   ; A, con el signo cambiado
	add a,a			;8d90   ; veintiocho columnas por pantalla: por 32 menos por 4
	add a,a			;8d91   ; veintiocho columnas por pantalla: por 32 menos por 4
	ld b,a			;8d92
	add a,a			;8d93   ; veintiocho columnas por pantalla: por 32 menos por 4
	add a,a			;8d94   ; veintiocho columnas por pantalla: por 32 menos por 4
	add a,a			;8d95   ; veintiocho columnas por pantalla: por 32 menos por 4
	sub b			;8d96
	sub c			;8d97   ; A - la columna de la camara
	add a,e			;8d98
	ld e,a			;8d99
	pop bc			;8d9a   ; BC otra vez, como en 0x8D84
	ret			;8d9b   ; fin de columna_en_la_ventana

; ----------------------------------------------------------------------
; DATOS trozo_8D9C: Un trozo de programa que nadie ejecuta
;   0x8d9c..0x8daf  (19 bytes)
DATA_trozo_8D9C:
	defb 0c5h,047h,03ah,03bh,073h,090h,0edh,044h,087h,087h,047h,087h,087h,087h,090h,083h	; 8d9c  .G:;s..D..G.....
	defb 05fh,0c1h,0c9h	; 8dac

; ======================================================================
; CODIGO 0x8daf..0x9136  (903 bytes)
; ======================================================================


no_deja_pasar_del_borde:		; Donde la pantalla es la primera o la ultima
	xor a			;8daf   ; A a cero, para si no se pasa por la izquierda
	ld (07329h),a		;8db0   ; guarda si no se pasa por la izquierda
	ld a,(071c9h)		;8db3   ; la columna de Lorna
	cp 008h		;8db6   ; la columna de Lorna: 8?
	jr nc,no_deja_pasar_del_borde_2		;8db8   ; no: adelante, a 0x8DCA: si no se pasa por la izquierda
	ld a,(071cbh)		;8dba   ; la pantalla de Lorna
	add a,00ah		;8dbd   ; la pantalla de Lorna + 0x0A
no_deja_pasar_del_borde_1:
	sub 00ah		;8dbf   ; la pantalla de Lorna - 0x0A
	jr c,no_deja_pasar_del_borde_2		;8dc1   ; si: adelante, a 0x8DCA: si no se pasa por la izquierda
	jr nz,no_deja_pasar_del_borde_1		;8dc3   ; no: atras, a 0x8DBF: si no se pasa por la izquierda
	ld a,001h		;8dc5   ; 1, para si no se pasa por la izquierda
	ld (07329h),a		;8dc7   ; guarda si no se pasa por la izquierda
no_deja_pasar_del_borde_2:
	ld a,(07329h)		;8dca   ; si no se pasa por la izquierda
	or a			;8dcd   ; si no se pasa por la izquierda: es cero?
	jr z,no_deja_pasar_del_borde_3		;8dce   ; si: adelante, a 0x8DDE: si no se pasa por la derecha
	ld a,(071c9h)		;8dd0   ; la columna de Lorna
	cp 004h		;8dd3   ; la columna de Lorna: 4?
	jr nc,no_deja_pasar_del_borde_3		;8dd5   ; no: adelante, a 0x8DDE: si no se pasa por la derecha
	ld a,004h		;8dd7   ; 4, para la columna de Lorna
	ld (071c9h),a		;8dd9   ; guarda la columna de Lorna
	jr mueve_la_camara		;8ddc   ; Y si hace falta trae la pantalla siguiente
no_deja_pasar_del_borde_3:
	ld a,(07328h)		;8dde   ; si no se pasa por la derecha
	or a			;8de1   ; si no se pasa por la derecha: es cero?
	jr z,mueve_la_camara		;8de2   ; si: Y si hace falta trae la pantalla siguiente
	ld a,(071c9h)		;8de4   ; la columna de Lorna
	cp 012h		;8de7   ; la columna de Lorna: 0x12?
	jr c,mueve_la_camara		;8de9   ; si: Y si hace falta trae la pantalla siguiente
	ld a,012h		;8deb   ; 0x12, para la columna de Lorna
	ld (071c9h),a		;8ded   ; guarda la columna de Lorna
mueve_la_camara:		; Y si hace falta trae la pantalla siguiente
	ld a,(071cbh)		;8df0   ; la pantalla de Lorna
	ld d,a			;8df3   ; la pantalla de Lorna, a D
	ld a,(071c9h)		;8df4   ; la columna de Lorna
	ld e,a			;8df7   ; la columna de Lorna, a E
	or a			;8df8   ; la columna de Lorna: es cero?
	jp p,mueve_la_camara_1		;8df9   ; no ha cambiado de pantalla por la izquierda
	ld a,d			;8dfc   ; la pantalla de Lorna, a A
	or a			;8dfd   ; la pantalla de Lorna: es cero?
	ld a,e			;8dfe   ; la columna de Lorna, a A
	ld e,000h		;8dff
	jr z,mueve_la_camara_2		;8e01   ; si: adelante, a 0x8E11: la columna de Lorna
	dec d			;8e03   ; la pantalla de Lorna - 1
	add a,01ch		;8e04   ; la columna de Lorna + 0x1C
	ld e,a			;8e06   ; la columna de Lorna, a E
	jr mueve_la_camara_2		;8e07   ; adelante, a 0x8E11: la columna de Lorna
mueve_la_camara_1:
	cp 01ch		;8e09   ; la columna de Lorna: 0x1C?
	jr c,mueve_la_camara_2		;8e0b   ; si: adelante, a 0x8E11: la columna de Lorna
	sub 01ch		;8e0d   ; la columna de Lorna - 0x1C
	ld e,a			;8e0f   ; la columna de Lorna, a E
	inc d			;8e10   ; la pantalla de Lorna + 1
mueve_la_camara_2:
	ld a,e			;8e11   ; la columna de Lorna, a A
	ld (071c9h),a		;8e12   ; guarda la columna de Lorna
	ld a,d			;8e15   ; la pantalla de Lorna, a A
	ld (071cbh),a		;8e16   ; guarda la pantalla de Lorna
	ld a,(0733ah)		;8e19   ; la columna de la camara
	ld c,a			;8e1c   ; la columna de la camara, a C
	ld a,(0733bh)		;8e1d   ; la pantalla de la camara
	ld b,a			;8e20   ; la pantalla de la camara, a B
	ld a,d			;8e21   ; la pantalla de Lorna, a A
	sub b			;8e22   ; la pantalla de Lorna - la pantalla de la camara
	jr z,mueve_la_camara_3		;8e23   ; si: adelante, a 0x8E27
	ld a,01ch		;8e25   ; 0x1C menos la columna de la camara
mueve_la_camara_3:
	add a,e			;8e27   ; 0x1C menos la columna de la camara + la columna de Lorna
	sub c			;8e28   ; 0x1C menos la columna de la + la - la columna de la camara
	ld c,a			;8e29   ; 0x1C menos la columna de la + - la columna de la, a C
	ld a,(07341h)		;8e2a
	ld b,a			;8e2d
	cp c			;8e2e   ; A, contra 0x1C menos la columna de la + - la
	ld a,00eh		;8e2f   ; 0x0E, a comparar con 0x1C menos la columna de la + - la columna de la
	jr z,mueve_la_camara_4		;8e31   ; si: adelante, a 0x8E35: si no se pasa por la derecha
	ld a,00eh		;8e33   ; 0x0E, a comparar con 0x1C menos la columna de la + - la columna de la
mueve_la_camara_4:
	cp c			;8e35   ; 0x0E, contra 0x1C menos la columna de la + - la
	jr nc,mueve_la_camara_5		;8e36   ; no: adelante, a 0x8E3F
	ld a,(07328h)		;8e38   ; si no se pasa por la derecha
	or a			;8e3b   ; si no se pasa por la derecha: es cero?
	jr nz,mueve_la_camara_5		;8e3c   ; no: adelante, a 0x8E3F
	dec c			;8e3e   ; 0x1C menos la columna de la + - la columna de la - 1
mueve_la_camara_5:
	ld a,b			;8e3f
	cp c			;8e40   ; A, contra 0x1C menos la columna de la + - la
	ld a,007h		;8e41   ; 7, a comparar con 0x1C menos la columna de la + - la columna de la
	jr z,mueve_la_camara_6		;8e43   ; si: adelante, a 0x8E47: si no se pasa por la izquierda
	ld a,007h		;8e45   ; 7, a comparar con 0x1C menos la columna de la + - la columna de la
mueve_la_camara_6:
	cp c			;8e47   ; 7, contra 0x1C menos la columna de la + - la
	jr c,mueve_la_camara_7		;8e48   ; si: adelante, a 0x8E52
	inc c			;8e4a   ; 0x1C menos la columna de la + - la columna de la + 1
	ld a,(07329h)		;8e4b   ; si no se pasa por la izquierda
	or a			;8e4e   ; si no se pasa por la izquierda: es cero?
	jr z,mueve_la_camara_7		;8e4f   ; si: adelante, a 0x8E52
	dec c			;8e51   ; 0x1C menos la columna de la + - la columna de la - 1
mueve_la_camara_7:
	ld a,c			;8e52   ; 0x1C menos la columna de la + - la columna de la, a A
	ld (07341h),a		;8e53
	ld a,e			;8e56   ; la columna de Lorna, a A
	sub c			;8e57   ; la columna de Lorna - 0x1C menos la columna de la + - la
	ld e,a			;8e58   ; la columna de Lorna - 0x1C menos la columna de la, a E
	or a			;8e59   ; la columna de Lorna - 0x1C menos la columna de la: es cero?
	jp p,mueve_la_camara_8		;8e5a   ; no ha cambiado de pantalla por la izquierda
	ld a,d			;8e5d   ; la pantalla de Lorna, a A
	or a			;8e5e   ; la pantalla de Lorna: es cero?
	ld a,e			;8e5f   ; la columna de Lorna - 0x1C menos la columna de la, a A
	ld e,000h		;8e60
	jr z,mueve_la_camara_9		;8e62   ; si: adelante, a 0x8E72: la columna de la camara
	dec d			;8e64   ; la pantalla de Lorna - 1
	add a,01ch		;8e65   ; la columna de Lorna - 0x1C menos la columna de la + 0x1C
	ld e,a			;8e67   ; la columna de Lorna - 0x1C menos la columna de la, a E
	jr mueve_la_camara_9		;8e68   ; adelante, a 0x8E72: la columna de la camara
mueve_la_camara_8:
	cp 01ch		;8e6a   ; la columna de Lorna - 0x1C menos la columna de la: 0x1C?
	jr c,mueve_la_camara_9		;8e6c   ; si: adelante, a 0x8E72: la columna de la camara
	sub 01ch		;8e6e   ; la columna de Lorna - 0x1C menos la columna de la - 0x1C
	ld e,a			;8e70   ; la columna de Lorna - 0x1C menos la columna de la, a E
	inc d			;8e71   ; la pantalla de Lorna + 1
mueve_la_camara_9:
	ld a,(0733ah)		;8e72   ; la columna de la camara
	sub e			;8e75   ; la columna de la camara - la columna de Lorna - 0x1C menos la
	neg		;8e76   ; la columna de la camara - la columna de Lorna -, con el signo cambiado
	ld (07340h),a		;8e78
	ld c,a			;8e7b   ; la columna de la camara - la columna de Lorna -, a C
	jp z,donde_empieza_la_ventana		;8e7c   ; si: donde empieza la ventana
	ld a,(0733bh)		;8e7f   ; la pantalla de la camara
	cp d			;8e82   ; la pantalla de la camara, contra la pantalla de Lorna
	jr z,mueve_la_camara_10		;8e83   ; si: adelante, a 0x8E8B: la columna de la camara
	ld c,001h		;8e85
	jr c,mueve_la_camara_10		;8e87   ; si: adelante, a 0x8E8B: la columna de la camara
	ld c,0ffh		;8e89
mueve_la_camara_10:
	ld a,e			;8e8b   ; la columna de Lorna - 0x1C menos la columna de la, a A
	ld (0733ah),a		;8e8c   ; guarda la columna de la camara
	ld a,c			;8e8f
	ld (07340h),a		;8e90
	push de			;8e93   ; guarda DE mientras llama a marca_lo_que_asoma_por_la_izquierda y marca_lo_que_asoma_por_la_derecha
	exx			;8e94   ; cambia al otro juego de registros: la camara va hacia la izquierda
	or a			;8e95   ; sin acarreo
	jp p,mueve_la_camara_15		;8e96   ; la camara va hacia la izquierda
	ld hl,(0733eh)		;8e99   ; donde empieza la ventana en las letras
	ld bc,00010h		;8e9c   ; 16: para restarlo
	and a			;8e9f   ; quita el acarreo antes de restar
	sbc hl,bc		;8ea0   ; donde empieza la ventana en las letras - 16: para restarlo
	jr c,mueve_la_camara_12		;8ea2   ; si: adelante, a 0x8EAF: la columna de la camara
	ld bc,00580h		;8ea4   ; las marcas de lo que cambia
	add hl,bc			;8ea7   ; donde empieza la ventana en las letras + las marcas de lo que cambia
	ld b,010h		;8ea8   ; 16 vueltas
mueve_la_camara_11:
	set 0,(hl)		;8eaa   ; pone el bit 0 de donde empieza la ventana en las letras
	inc hl			;8eac   ; HL al byte siguiente de donde empieza la ventana en las letras
	djnz mueve_la_camara_11		;8ead   ; repite desde 0x8EAA, 16 vueltas: la columna de la camara
mueve_la_camara_12:
	ld a,(0733ah)		;8eaf   ; la columna de la camara
	and 001h		;8eb2   ; la columna de la camara: solo los bits de 1
	jr z,mueve_la_camara_19		;8eb4   ; si: adelante, a 0x8F15: donde empieza la ventana en las letras
	call marca_lo_que_asoma_por_la_izquierda		;8eb6   ; marca lo que asoma por la izquierda
	ld bc,(0733eh)		;8eb9   ; donde empieza la ventana en las letras
	ld hl,00900h		;8ebd   ; el fondo y lo de delante, letra a letra
	add hl,bc			;8ec0   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ex de,hl			;8ec1   ; HL pasa a DE: el fondo y lo de delante, letra a letra
	ld hl,00580h		;8ec2   ; las marcas de lo que cambia
	add hl,bc			;8ec5   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;8ec6
	ld b,010h		;8ec8   ; 16 vueltas
mueve_la_camara_13:
	ld a,(de)			;8eca   ; lee el byte que toca
	inc de			;8ecb   ; DE al byte siguiente, para la proxima
	or a			;8ecc   ; A es cero?
	jr z,mueve_la_camara_14		;8ecd   ; si: adelante, a 0x8ED1: 16 vueltas
	set 0,(hl)		;8ecf   ; pone el bit 0 de las marcas de lo que cambia
mueve_la_camara_14:
	inc hl			;8ed1   ; HL al byte siguiente de las marcas de lo que cambia
	djnz mueve_la_camara_13		;8ed2   ; repite desde 0x8ECA, 16 vueltas
	ld b,010h		;8ed4   ; 16 vueltas
	dec c			;8ed6
	jr nz,mueve_la_camara_13		;8ed7   ; no: atras, a 0x8ECA
	jr mueve_la_camara_22		;8ed9   ; adelante, a 0x8F35: la pantalla de la camara
mueve_la_camara_15:
	ld hl,(0733eh)		;8edb   ; donde empieza la ventana en las letras
	ld bc,00740h		;8ede   ; 1856: para sumarlo
	add hl,bc			;8ee1   ; donde empieza la ventana en las letras + 1856: para sumarlo
	ld b,010h		;8ee2   ; 16 vueltas
mueve_la_camara_16:
	set 0,(hl)		;8ee4   ; pone el bit 0 de donde empieza la ventana en las letras
	inc hl			;8ee6   ; HL al byte siguiente de donde empieza la ventana en las letras
	djnz mueve_la_camara_16		;8ee7   ; repite desde 0x8EE4, 16 vueltas: la columna de la camara
	ld a,(0733ah)		;8ee9   ; la columna de la camara
	and 001h		;8eec   ; la columna de la camara: solo los bits de 1
	jr z,mueve_la_camara_19		;8eee   ; si: adelante, a 0x8F15: donde empieza la ventana en las letras
	call marca_lo_que_asoma_por_la_derecha		;8ef0   ; marca lo que asoma por la derecha
	ld bc,(0733eh)		;8ef3   ; donde empieza la ventana en las letras
	ld hl,00900h		;8ef7   ; el fondo y lo de delante, letra a letra
	add hl,bc			;8efa   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ex de,hl			;8efb   ; HL pasa a DE: el fondo y lo de delante, letra a letra
	ld hl,00580h		;8efc   ; las marcas de lo que cambia
	add hl,bc			;8eff   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;8f00
	ld b,010h		;8f02   ; 16 vueltas
mueve_la_camara_17:
	ld a,(de)			;8f04   ; lee el byte que toca
	inc de			;8f05   ; DE al byte siguiente, para la proxima
	or a			;8f06   ; A es cero?
	jr z,mueve_la_camara_18		;8f07   ; si: adelante, a 0x8F0B: 16 vueltas
	set 0,(hl)		;8f09   ; pone el bit 0 de las marcas de lo que cambia
mueve_la_camara_18:
	inc hl			;8f0b   ; HL al byte siguiente de las marcas de lo que cambia
	djnz mueve_la_camara_17		;8f0c   ; repite desde 0x8F04, 16 vueltas
	ld b,010h		;8f0e   ; 16 vueltas
	dec c			;8f10
	jr nz,mueve_la_camara_17		;8f11   ; no: atras, a 0x8F04
	jr mueve_la_camara_22		;8f13   ; adelante, a 0x8F35: la pantalla de la camara
mueve_la_camara_19:
	ld bc,(0733eh)		;8f15   ; donde empieza la ventana en las letras
	ld hl,00900h		;8f19   ; el fondo y lo de delante, letra a letra
	add hl,bc			;8f1c   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ex de,hl			;8f1d   ; HL pasa a DE: el fondo y lo de delante, letra a letra
	ld hl,00580h		;8f1e   ; las marcas de lo que cambia
	add hl,bc			;8f21   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;8f22
	ld b,010h		;8f24   ; 16 vueltas
mueve_la_camara_20:
	ld a,(de)			;8f26   ; lee el byte que toca
	inc de			;8f27   ; DE al byte siguiente, para la proxima
	or a			;8f28   ; la columna de la camara: es cero?
	jr nz,mueve_la_camara_21		;8f29   ; no: adelante, a 0x8F2D
	set 0,(hl)		;8f2b   ; pone el bit 0 de las marcas de lo que cambia
mueve_la_camara_21:
	inc hl			;8f2d   ; HL al byte siguiente de las marcas de lo que cambia
	djnz mueve_la_camara_20		;8f2e   ; repite desde 0x8F26, 16 vueltas
	dec c			;8f30
	ld b,010h		;8f31
	jr nz,mueve_la_camara_20		;8f33   ; no: atras, a 0x8F26
mueve_la_camara_22:
	exx			;8f35   ; vuelve a los de antes: la pantalla de la camara
	pop de			;8f36   ; DE otra vez: la pantalla de la camara
	ld a,(0733bh)		;8f37   ; la pantalla de la camara
	cp d			;8f3a   ; la pantalla de la camara, contra D
	jp z,donde_empieza_la_ventana		;8f3b   ; si: donde empieza la ventana
	ld e,a			;8f3e   ; la pantalla de la camara, a E
	ld a,d			;8f3f
	ld (0733bh),a		;8f40   ; guarda la pantalla de la camara
	jr c,mueve_la_camara_23		;8f43   ; si: adelante, a 0x8FA7
	ld de,003c0h		;8f45
	ld hl,00200h		;8f48
	ld bc,001c0h		;8f4b   ; 448 bytes
	ldir		;8f4e   ; copia BC bytes de HL a DE
	ld de,0204ch		;8f50
	ld hl,01e8ch		;8f53   ; las letras de las dos pantallas
	ld bc,001c0h		;8f56   ; 448 bytes
	ldir		;8f59   ; copia las letras de las dos pantallas
	ld de,00ac0h		;8f5b
	ld hl,00900h		;8f5e   ; el fondo y lo de delante, letra a letra
	ld bc,001c0h		;8f61   ; 448 bytes
	ldir		;8f64   ; copia el fondo y lo de delante, letra a letra
	ld a,(0733bh)		;8f66   ; la pantalla de la camara
	and 003h		;8f69   ; la pantalla de la camara: solo los bits de 3
	cp 003h		;8f6b   ; la pantalla de la camara: 3?
	call z,marca_todo		;8f6d   ; marca todo
	ld hl,00580h		;8f70   ; las marcas de lo que cambia
	ld de,00740h		;8f73
	ld bc,001c0h		;8f76   ; 448 bytes
	ldir		;8f79   ; copia las marcas de lo que cambia
	ld a,(0733bh)		;8f7b   ; la pantalla de la camara
	inc a			;8f7e   ; la pantalla de la camara + 1
	call quita_los_de_una_pantalla		;8f7f   ; quita los de una pantalla
	ld a,(0733bh)		;8f82   ; la pantalla de la camara
	call monta_una_pantalla		;8f85   ; veintiocho piezas, y que se puede pisar
	ld a,(0733bh)		;8f88   ; la pantalla de la camara
	call trae_los_de_una_pantalla		;8f8b   ; enemigos, puertas, interruptores, el guardian y el robot
	ld a,(0733bh)		;8f8e   ; la pantalla de la camara
	srl a		;8f91   ; entre 2: la pantalla de la camara
	jp nc,donde_empieza_la_ventana		;8f93   ; no: donde empieza la ventana
	ld de,00e40h		;8f96
	ld hl,00c80h		;8f99   ; el fondo
	ld bc,001c0h		;8f9c   ; 448 bytes
	ldir		;8f9f   ; copia el fondo
	call monta_el_fondo		;8fa1   ; A la mitad de velocidad que lo de delante
	jp donde_empieza_la_ventana		;8fa4   ; donde empieza la ventana
mueve_la_camara_23:
	ld hl,003c0h		;8fa7
	ld de,00200h		;8faa
	ld bc,001c0h		;8fad   ; 448 bytes
	ldir		;8fb0   ; copia BC bytes de HL a DE
	ld hl,0204ch		;8fb2
	ld de,01e8ch		;8fb5   ; las letras de las dos pantallas
	ld bc,001c0h		;8fb8   ; 448 bytes
	ldir		;8fbb   ; copia BC bytes de HL a DE en: las letras de las dos pantallas
	ld hl,00ac0h		;8fbd
	ld de,00900h		;8fc0   ; el fondo y lo de delante, letra a letra
	ld bc,001c0h		;8fc3   ; 448 bytes
	ldir		;8fc6   ; copia BC bytes de HL a DE en: el fondo y lo de delante
	ld a,(0733bh)		;8fc8   ; la pantalla de la camara
	and 003h		;8fcb   ; la pantalla de la camara: solo los bits de 3
	call z,marca_todo		;8fcd   ; marca todo
	ld hl,00740h		;8fd0
	ld de,00580h		;8fd3   ; las marcas de lo que cambia
	ld bc,001c0h		;8fd6   ; 448 bytes
	ldir		;8fd9   ; copia BC bytes de HL a DE en: las marcas de lo que cambia
	ld a,(0733bh)		;8fdb   ; la pantalla de la camara
	call quita_los_de_una_pantalla		;8fde   ; quita los de una pantalla
	ld a,(0733bh)		;8fe1   ; la pantalla de la camara
	inc a			;8fe4   ; la pantalla de la camara + 1
	call monta_una_pantalla		;8fe5   ; veintiocho piezas, y que se puede pisar
	ld a,(0733bh)		;8fe8   ; la pantalla de la camara
	inc a			;8feb   ; la pantalla de la camara + 1
	call trae_los_de_una_pantalla		;8fec   ; enemigos, puertas, interruptores, el guardian y el robot
	ld a,(0733bh)		;8fef   ; la pantalla de la camara
	srl a		;8ff2   ; entre 2: la pantalla de la camara
	jr c,donde_empieza_la_ventana		;8ff4   ; si: donde empieza la ventana
	ld hl,00e40h		;8ff6
	ld de,00c80h		;8ff9   ; el fondo
	ld bc,001c0h		;8ffc   ; 448 bytes
	ldir		;8fff   ; copia BC bytes de HL a DE en: el fondo
	inc a			;9001   ; la pantalla de la camara + 1
	call monta_el_fondo		;9002   ; A la mitad de velocidad que lo de delante
donde_empieza_la_ventana:		; Donde empieza la ventana
	ld a,(0733bh)		;9005   ; la pantalla de la camara
	and 003h		;9008   ; la pantalla de la camara: solo los bits de 3
	push de			;900a   ; guarda DE: hace falta para otra cosa
	ld l,a			;900b   ; la pantalla de la camara, a L
	ld h,000h		;900c   ; H a cero, para multiplicar solo L
	add hl,hl			;900e   ; x 4: la pantalla de la camara
	add hl,hl			;900f   ; x 4: la pantalla de la camara
	ld e,l			;9010   ; la pantalla de la camara, a E
	ld d,h			;9011   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;9012   ; HL x 2, y quedan 2
	add hl,hl			;9013   ; HL x 2, y quedan 1
	add hl,hl			;9014   ; HL x 2, y ya esta
	sbc hl,de		;9015   ; HL - DE
	pop de			;9017   ; DE otra vez: la columna de la camara
	ld a,(0733ah)		;9018   ; la columna de la camara
	ld d,000h		;901b   ; D a cero: solo cuenta E
	ld e,a			;901d   ; la columna de la camara, a E
	add hl,de			;901e   ; HL + DE
	ld (0733ch),hl		;901f   ; guarda donde empieza la ventana en el bufer
	ld a,(0733ah)		;9022   ; la columna de la camara
	ld l,a			;9025   ; la columna de la camara, a L
	ld h,000h		;9026   ; H a cero, para multiplicar solo L
	add hl,hl			;9028   ; x 16: la columna de la camara
	add hl,hl			;9029   ; x 16: la columna de la camara
	add hl,hl			;902a   ; x 16: la columna de la camara
	add hl,hl			;902b   ; x 16: la columna de la camara
	ld (0733eh),hl		;902c   ; guarda donde empieza la ventana en las letras
	ld a,(0733bh)		;902f   ; la pantalla de la camara
	and 001h		;9032   ; la pantalla de la camara: solo los bits de 1
	ld a,(0733ah)		;9034   ; la columna de la camara
	jr z,donde_empieza_la_ventana_1		;9037   ; si: adelante, a 0x903B
	add a,01ch		;9039   ; la columna de la camara + 0x1C
donde_empieza_la_ventana_1:
	srl a		;903b   ; la columna de la camara: entre 2
	ld l,a			;903d   ; la columna de la camara, a L
	ld h,000h		;903e   ; H a cero, para multiplicar solo L
	add hl,hl			;9040   ; HL x 2, y quedan 3
	add hl,hl			;9041   ; HL x 2, y quedan 2
	add hl,hl			;9042   ; HL x 2, y quedan 1
	add hl,hl			;9043   ; HL x 2, y ya esta
	ld (07342h),hl		;9044   ; guarda donde empieza el fondo
	call pinta_lo_que_se_ve		;9047   ; el fondo y lo de delante
	call borra_las_marcas		;904a   ; borra las marcas
	ld a,(071cch)		;904d   ; si mira a la izquierda
	ld b,a			;9050   ; si mira a la izquierda, a B
	ld a,(071cbh)		;9051   ; la pantalla de Lorna
	ld c,a			;9054   ; la pantalla de Lorna, a C
	ld a,(071ceh)		;9055   ; la figura de Lorna
	ld de,(071c9h)		;9058   ; la columna de Lorna
	call marca_donde_pega		;905c   ; segun el dibujo
	scf			;905f   ; acarreo: donde_empieza_la_ventana dice que no
	ret			;9060   ; sale con acarreo de donde_empieza_la_ventana
marca_todo:		; Marca todo
	ld bc,(0733eh)		;9061   ; donde empieza la ventana en las letras
	ld hl,00580h		;9065   ; las marcas de lo que cambia
	add hl,bc			;9068   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;9069
	ld b,010h		;906b   ; 16 vueltas
marca_todo_1:
	set 0,(hl)		;906d   ; pone el bit 0 de las marcas de lo que cambia
	inc hl			;906f   ; HL al byte siguiente de las marcas de lo que cambia
	djnz marca_todo_1		;9070   ; repite desde 0x906D, 16 vueltas: 16 vueltas
	ld b,010h		;9072   ; 16 vueltas
	dec c			;9074
	jr nz,marca_todo_1		;9075   ; no: atras, a 0x906D: 16 vueltas
	ret			;9077   ; fin de marca_todo
quita_los_de_una_pantalla:		; Quita los de una pantalla
	ld c,a			;9078
	ld a,(0707bh)		;9079   ; cuantas fichas de enemigos hay
	or a			;907c   ; cuantas fichas de enemigos hay: es cero?
	ret z			;907d   ; sale de quita_los_de_una_pantalla si es cero: cuantas fichas de enemigos hay
	ld b,a			;907e   ; cuantas fichas de enemigos hay, a B
	ld hl,07082h		;907f
	ld de,00013h		;9082
quita_los_de_una_pantalla_1:
	ld a,(hl)			;9085   ; lee el byte que toca
	inc hl			;9086   ; HL al byte siguiente, que es el que toca
	cp 0ffh		;9087   ; es 0xFF?
	jr nz,quita_los_de_una_pantalla_5		;9089   ; no: adelante, a 0x90CB
	ld a,(hl)			;908b   ; lee el byte que toca
	cp c			;908c
	jr z,quita_los_de_una_pantalla_5		;908d   ; si: adelante, a 0x90CB
	push hl			;908f   ; guarda HL, que saldra en DE
	ld a,b			;9090   ; cuantas fichas de enemigos hay, a A
	exx			;9091   ; cambia al otro juego de registros
	ld c,a			;9092   ; cuantas fichas de enemigos hay, a C
	pop de			;9093   ; DE, con lo que habia en HL
	exx			;9094   ; vuelve a los de antes
	add hl,de			;9095   ; HL + DE
	dec b			;9096   ; cuantas fichas de enemigos hay - 1
	jr z,quita_los_de_una_pantalla_3		;9097   ; si: adelante, a 0x90A2
quita_los_de_una_pantalla_2:
	ld a,(hl)			;9099   ; lee el byte que toca
	inc hl			;909a   ; HL al byte siguiente, para la proxima
	cp 0ffh		;909b   ; es 0xFF?
	jr z,quita_los_de_una_pantalla_3		;909d   ; si: adelante, a 0x90A2
	add hl,de			;909f   ; HL + DE
	djnz quita_los_de_una_pantalla_2		;90a0   ; repite desde 0x9099, B vueltas
quita_los_de_una_pantalla_3:
	ld a,b			;90a2
	push hl			;90a3   ; guarda HL: hace falta para otra cosa
	exx			;90a4   ; cambia al otro juego de registros
	pop hl			;90a5   ; HL otra vez, como en 0x90A3
	ld b,a			;90a6
	sub c			;90a7   ; A - cuantas fichas de enemigos hay
	neg		;90a8   ; A, con el signo cambiado
	ld c,a			;90aa
	ld a,(0707bh)		;90ab   ; cuantas fichas de enemigos hay
	sub c			;90ae   ; cuantas fichas de enemigos hay - C
	ld (0707bh),a		;90af   ; guarda cuantas fichas de enemigos hay
	ld a,b			;90b2
	or a			;90b3   ; A es cero?
	ret z			;90b4   ; sale de quita_los_de_una_pantalla si es cero
	push hl			;90b5   ; guarda HL: el bucle lo gasta
	push de			;90b6   ; guarda DE: el bucle lo gasta
	ld hl,00000h		;90b7   ; 0: a lo que se suma
	ld de,00014h		;90ba   ; 20: para sumarlo
quita_los_de_una_pantalla_4:
	add hl,de			;90bd   ; 0: a lo que se suma + 20: para sumarlo
	djnz quita_los_de_una_pantalla_4		;90be   ; repite desde 0x90BD, B vueltas
	ld c,l			;90c0   ; 0: a lo que se suma, byte bajo, a C
	ld b,h			;90c1   ; 0: a lo que se suma, byte alto, a B
	pop de			;90c2   ; DE otra vez, como en 0x90B6
	pop hl			;90c3   ; HL otra vez, como en 0x90B5
	ldir		;90c4   ; copia BC bytes de HL a DE
	exx			;90c6   ; vuelve a los de antes
	ld a,c			;90c7
	jp quita_los_de_una_pantalla		;90c8   ; quita los de una pantalla
quita_los_de_una_pantalla_5:
	add hl,de			;90cb   ; HL + DE
	djnz quita_los_de_una_pantalla_1		;90cc   ; repite desde 0x9085, B vueltas
	ret			;90ce   ; fin de quita_los_de_una_pantalla
trae_los_de_una_pantalla:		; Enemigos, puertas, interruptores, el guardian y el robot
	ld (07344h),a		;90cf   ; guarda la pantalla que se trae
	ld a,(071cbh)		;90d2   ; la pantalla de Lorna
	ld (07345h),a		;90d5   ; guarda la ultima pantalla que se trajo
	ld hl,073deh		;90d8   ; la lista de enemigos
	ld b,008h		;90db   ; 8 vueltas
trae_los_de_una_pantalla_1:
	res 0,(hl)		;90dd   ; quita el bit 0 de la lista de enemigos
	inc hl			;90df   ; HL al byte siguiente de la lista de enemigos
	inc hl			;90e0   ; HL al byte siguiente de la lista de enemigos
	djnz trae_los_de_una_pantalla_1		;90e1   ; repite desde 0x90DD, 8 vueltas: cuantas fichas de enemigos hay
	ld hl,0707bh		;90e3   ; cuantas fichas de enemigos hay
	ld b,(hl)			;90e6   ; B, de cuantas fichas de enemigos hay
	inc (hl)			;90e7   ; cuantas fichas de enemigos hay + 1
	inc hl			;90e8   ; HL al byte siguiente de cuantas fichas de enemigos hay
	ld a,b			;90e9   ; cuantas fichas de enemigos hay, a A
	or a			;90ea   ; cuantas fichas de enemigos hay: es cero?
	jr z,trae_los_de_una_pantalla_3		;90eb   ; si: adelante, a 0x90F3: lo que se copia en cada ficha
	ld de,00014h		;90ed   ; 20: para sumarlo
trae_los_de_una_pantalla_2:
	add hl,de			;90f0   ; cuantas fichas de enemigos hay + 20: para sumarlo
	djnz trae_los_de_una_pantalla_2		;90f1   ; repite desde 0x90F0, B vueltas: lo que se copia en cada ficha
trae_los_de_una_pantalla_3:
	ex de,hl			;90f3   ; HL pasa a DE: cuantas fichas de enemigos hay
	ld hl,07308h		;90f4   ; lo que se copia en cada ficha
	ld bc,00007h		;90f7   ; 7 bytes
	ldir		;90fa   ; copia lo que se copia en cada ficha
	ld a,(07344h)		;90fc   ; la pantalla que se trae
	ld (de),a			;90ff   ; lo guarda donde apunta DE: la pantalla que se trae
	ld hl,0000dh		;9100   ; 0x000D: a lo que se suma
	add hl,de			;9103   ; 0x000D: a lo que se suma + DE
	ex de,hl			;9104   ; HL pasa a DE, y al reves
	xor a			;9105   ; A a cero, para si no se pasa por la derecha
	ld (07328h),a		;9106   ; guarda si no se pasa por la derecha
	ld a,(07344h)		;9109   ; la pantalla que se trae
	call busca_su_lista		;910c   ; busca su lista
	ld a,(hl)			;910f   ; lee el byte que toca
	cp 0feh		;9110   ; 0xFE?
	jr nz,monta_lo_de_la_pantalla		;9112   ; no: una lista de clases y datos
	ld a,001h		;9114   ; 1, para si no se pasa por la derecha
	ld (07328h),a		;9116   ; guarda si no se pasa por la derecha
	ret			;9119   ; fin de trae_los_de_una_pantalla
monta_lo_de_la_pantalla:		; Una lista de clases y datos
	ld a,(hl)			;911a   ; lee el byte que toca
	cp 0ffh		;911b   ; es 0xFF?
	ret z			;911d   ; sale de monta_lo_de_la_pantalla si es igual
	push hl			;911e   ; guarda HL: hace falta para otra cosa (dos bytes por direccion de la tabla)
	add a,a			;911f   ; dos bytes por direccion de la tabla
	ld l,a			;9120
	ld h,000h		;9121
	ld bc,09136h		;9123
	add hl,bc			;9126   ; HL + trece
	ld a,(hl)			;9127   ; lee el byte que toca
	inc hl			;9128   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;9129   ; H, de trece
	ld l,a			;912a   ; trece, a L
	ld (09132h),hl		;912b   ; lo escribe dentro de la instruccion de 0x9131
	pop hl			;912e   ; HL otra vez, como en 0x911E
	ld a,(hl)			;912f   ; lee el byte que toca
	inc hl			;9130   ; HL al byte siguiente, para la proxima
	call 0003fh		;9131
	jr monta_lo_de_la_pantalla		;9134   ; una lista de clases y datos

; ----------------------------------------------------------------------
; DATOS que_monta_cada_clase: Trece
;   0x9136..0x9150  (26 bytes)
DATA_que_monta_cada_clase:
	defb 000h,000h,050h,091h,050h,091h,000h,000h,050h,091h,050h,091h,050h,091h,050h,091h	; 9136  ..P.P...P.P.P.P.
	defb 050h,091h,069h,091h,099h,091h,0e7h,091h,020h,092h	; 9146  P.i..... .

; ======================================================================
; CODIGO 0x9150..0x92c6  (374 bytes)
; ======================================================================


monta_un_enemigo:		; Monta un enemigo
	dec a			;9150
	add a,a			;9151   ; dos bytes por direccion de la tabla
	ld c,a			;9152
	ld b,000h		;9153   ; B a cero: solo cuenta C
	ld de,073deh		;9155   ; la lista de enemigos
	ex de,hl			;9158   ; HL pasa a DE: la lista de enemigos
	add hl,bc			;9159   ; la lista de enemigos + BC
monta_un_enemigo_1:
	bit 0,(hl)		;915a   ; bit 0 de la lista de enemigos?
	inc hl			;915c   ; HL al byte siguiente, para la proxima
	inc hl			;915d   ; HL al byte siguiente, para la proxima
	jr nz,monta_un_enemigo_1		;915e   ; no: atras, a 0x915A
	dec hl			;9160   ; HL, al byte de antes de la lista de enemigos
	dec hl			;9161   ; HL, al byte de antes de la lista de enemigos
	set 0,(hl)		;9162   ; pone el bit 0 de la lista de enemigos
	inc hl			;9164   ; HL al byte siguiente, para la proxima
	ex de,hl			;9165   ; HL pasa a DE, y al reves
	ldi		;9166   ; copia un byte a la lista de enemigos
	ret			;9168   ; fin de monta_un_enemigo
monta_una_puerta:		; Donde esta y adonde lleva
	ld a,(hl)			;9169   ; lee el byte que toca
	inc hl			;916a   ; HL al byte siguiente, para la proxima
	push hl			;916b   ; guarda HL: el bucle lo gasta
	ld c,a			;916c
	ld b,000h		;916d   ; B a cero: solo cuenta C
	ld hl,07046h		;916f   ; las puertas
	add hl,bc			;9172   ; las puertas + BC
	add hl,bc			;9173   ; las puertas + BC
	push hl			;9174   ; guarda HL: hace falta para otra cosa
	ld hl,07312h		;9175
	ld bc,0000ah		;9178
	ldi		;917b   ; copia un byte
	ldi		;917d   ; copia un byte
	ex (sp),hl			;917f
	ldi		;9180   ; copia un byte
	ex (sp),hl			;9182
	inc hl			;9183   ; HL al byte siguiente, para la proxima
	ldi		;9184   ; copia un byte
	ex (sp),hl			;9186
	ldi		;9187   ; copia un byte
	pop hl			;9189   ; HL otra vez, como en 0x9174
	inc hl			;918a   ; HL al byte siguiente, para la proxima
	ldir		;918b   ; copia BC bytes de HL a DE
	ld (de),a			;918d   ; lo guarda donde apunta DE
	ld hl,0000ah		;918e   ; 0x000A: a lo que se suma
	add hl,de			;9191   ; 0x000A: a lo que se suma + DE
	ex de,hl			;9192   ; HL pasa a DE, y al reves
	ld hl,0707bh		;9193   ; cuantas fichas de enemigos hay
	inc (hl)			;9196   ; cuantas fichas de enemigos hay + 1
	pop hl			;9197   ; HL otra vez, como en 0x916B
	ret			;9198   ; fin de monta_una_puerta
monta_un_interruptor:		; Si no se ha tocado ya
	ld a,(hl)			;9199   ; lee el byte que toca
	inc hl			;919a   ; HL al byte siguiente, para la proxima
	ex de,hl			;919b   ; HL pasa a DE, y al reves
	ld bc,0000ah		;919c   ; 10: para sumarlo
	add hl,bc			;919f   ; HL + 10: para sumarlo
	ld (hl),a			;91a0   ; lo guarda donde apunta HL
	sbc hl,bc		;91a1   ; 10: para sumarlo - 10: para sumarlo
	ex de,hl			;91a3   ; HL pasa a DE, y al reves
	exx			;91a4   ; cambia al otro juego de registros: dos bytes por direccion de la tabla
	ld c,a			;91a5
	add a,a			;91a6   ; dos bytes por direccion de la tabla
	add a,c			;91a7
	add a,a			;91a8   ; dos bytes por direccion de la tabla
	add a,c			;91a9
	ld c,a			;91aa
	ld b,000h		;91ab   ; B a cero: solo cuenta C
	ld hl,06f06h		;91ad   ; los interruptores
	add hl,bc			;91b0   ; los interruptores + BC
	ld a,(hl)			;91b1   ; lee los interruptores
	inc hl			;91b2   ; HL al byte siguiente de los interruptores
	or a			;91b3   ; los interruptores: es cero?
	exx			;91b4   ; vuelve a los de antes
	ld a,(hl)			;91b5   ; lee el byte que toca
	inc hl			;91b6   ; HL al byte siguiente, para la proxima
	ret nz			;91b7   ; sale de monta_un_interruptor si no es cero
	ex de,hl			;91b8   ; HL pasa a DE, y al reves
	ld bc,08c44h		;91b9
	ld (hl),c			;91bc   ; guarda lorna, justo delante, byte bajo en 10: para sumarlo
	inc hl			;91bd   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;91be   ; guarda lorna, justo delante, byte alto en 10: para sumarlo
	inc hl			;91bf   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;91c0   ; lo guarda donde apunta HL
	inc hl			;91c1   ; HL al byte siguiente, que es el que toca
	ld a,(07326h)		;91c2   ; la altura del suelo
	sub 010h		;91c5   ; la altura del suelo - 0x10
	ld (hl),a			;91c7   ; lo guarda donde apunta HL: la altura del suelo
	inc hl			;91c8   ; HL al byte siguiente, que es el que toca
	ld a,(07344h)		;91c9   ; la pantalla que se trae
	ld (hl),a			;91cc   ; lo guarda donde apunta HL: la pantalla que se trae
	inc hl			;91cd   ; HL al byte siguiente, que es el que toca
	exx			;91ce   ; cambia al otro juego de registros
	ld a,(hl)			;91cf   ; lee el byte que toca
	inc hl			;91d0   ; HL al byte siguiente, que es el que toca
	exx			;91d1   ; vuelve a los de antes
	ld (hl),a			;91d2   ; lo guarda donde apunta HL
	inc hl			;91d3   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;91d4   ; lo guarda donde apunta HL
	inc hl			;91d5   ; HL al byte siguiente, que es el que toca
	exx			;91d6   ; cambia al otro juego de registros
	ld a,(hl)			;91d7   ; lee el byte que toca
	exx			;91d8   ; vuelve a los de antes
	ld (hl),a			;91d9   ; lo guarda donde apunta HL
	ld bc,0000dh		;91da   ; 13: para sumarlo
	add hl,bc			;91dd   ; 10: para sumarlo + 13: para sumarlo
	ex de,hl			;91de   ; HL pasa a DE, y al reves
	ld a,(0707bh)		;91df   ; cuantas fichas de enemigos hay
	inc a			;91e2   ; cuantas fichas de enemigos hay + 1
	ld (0707bh),a		;91e3   ; guarda cuantas fichas de enemigos hay
	ret			;91e6   ; fin de monta_un_interruptor
monta_al_guardian:		; Aguanta doce golpes
	ld a,(hl)			;91e7   ; lee el byte que toca
	inc hl			;91e8   ; HL al byte siguiente, para la proxima
	push hl			;91e9   ; guarda HL mientras llama a siguiente_dibujo
	ex de,hl			;91ea   ; HL pasa a DE, y al reves
	ld de,0962ah		;91eb   ; la rutina: guardian
	ld (hl),e			;91ee   ; guarda guardian, byte bajo
	inc hl			;91ef   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;91f0   ; guarda guardian, byte alto
	inc hl			;91f1   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;91f2   ; lo guarda donde apunta HL
	inc hl			;91f3   ; HL al byte siguiente, que es el que toca
	ld a,(07326h)		;91f4   ; la altura del suelo
	sub 030h		;91f7   ; la altura del suelo - 0x30
	ld (hl),a			;91f9   ; lo guarda donde apunta HL: la altura del suelo
	inc hl			;91fa   ; HL al byte siguiente, que es el que toca
	ld a,(07344h)		;91fb   ; la pantalla que se trae
	ld (hl),a			;91fe   ; lo guarda donde apunta HL: la pantalla que se trae
	inc hl			;91ff   ; HL al byte siguiente, que es el que toca
	xor a			;9200   ; A a cero, y sin acarreo
	ld (hl),a			;9201   ; lo guarda donde apunta HL
	inc hl			;9202   ; HL al byte siguiente, para la proxima
	inc hl			;9203   ; HL al byte siguiente, para la proxima
	inc hl			;9204   ; HL al byte siguiente, que es el que toca
	ld a,06dh		;9205   ; 0x6D, para guardarlo donde apunta HL
	ld (hl),a			;9207   ; lo guarda donde apunta HL
	inc hl			;9208   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9209   ; lo guarda donde apunta HL
	dec hl			;920a   ; HL, al byte de antes
	call siguiente_dibujo		;920b   ; de la lista de su animacion
	dec hl			;920e   ; HL, al byte de antes
	ld (hl),a			;920f   ; lo guarda donde apunta HL: de la lista de su animacion
	ld de,00005h		;9210   ; 5: para sumarlo
	add hl,de			;9213   ; HL + 5: para sumarlo
	ld (hl),00ch		;9214   ; 0x0C, en 5: para sumarlo
	ld e,008h		;9216
	add hl,de			;9218   ; 5: para sumarlo + DE
	ex de,hl			;9219   ; HL pasa a DE, y al reves
	ld hl,0707bh		;921a   ; cuantas fichas de enemigos hay
	inc (hl)			;921d   ; cuantas fichas de enemigos hay + 1
	pop hl			;921e   ; HL otra vez, como en 0x91E9
	ret			;921f   ; fin de monta_al_guardian
monta_al_robot:		; El que hay que rescatar
	push hl			;9220   ; guarda HL: hace falta para otra cosa (la rutina)
	ex de,hl			;9221   ; HL pasa a DE, y al reves
	ld de,09733h		;9222   ; la rutina: con las seis luces encendidas y Lorna delante
	ld (hl),e			;9225   ; guarda con las seis luces encendidas y Lorna delante
	inc hl			;9226   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9227   ; guarda con las seis luces encendidas y Lorna delante
	inc hl			;9228   ; HL al byte siguiente, que es el que toca
	ld (hl),00ch		;9229
	inc hl			;922b   ; HL al byte siguiente, que es el que toca
	ld a,(07326h)		;922c   ; la altura del suelo
	sub 010h		;922f   ; la altura del suelo - 0x10
	ld (hl),a			;9231   ; lo guarda donde apunta HL: la altura del suelo
	inc hl			;9232   ; HL al byte siguiente, que es el que toca
	ld a,(07344h)		;9233   ; la pantalla que se trae
	ld (hl),a			;9236   ; lo guarda donde apunta HL: la pantalla que se trae
	inc hl			;9237   ; HL al byte siguiente, que es el que toca
	xor a			;9238   ; A a cero, y sin acarreo
	ld (hl),a			;9239   ; lo guarda donde apunta HL
	inc hl			;923a   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;923b   ; lo guarda donde apunta HL
	inc hl			;923c   ; HL al byte siguiente, que es el que toca
	ld (hl),031h		;923d
	ld de,0000dh		;923f   ; 13: para sumarlo
	add hl,de			;9242   ; HL + 13: para sumarlo
	ex de,hl			;9243   ; HL pasa a DE, y al reves
	ld hl,0707bh		;9244   ; cuantas fichas de enemigos hay
	inc (hl)			;9247   ; cuantas fichas de enemigos hay + 1
	pop hl			;9248   ; HL otra vez, como en 0x9220
	ret			;9249   ; fin de monta_al_robot
busca_su_lista:		; Busca su lista
	ld b,a			;924a
	ld hl,06f30h		;924b   ; lo que hay en cada pantalla
	or a			;924e   ; A es cero?
	ret z			;924f   ; sale de busca_su_lista si es cero: lo que hay en cada pantalla
	ld a,0ffh		;9250   ; 0xFF, a comparar con lo que hay en cada pantalla
busca_su_lista_1:
	cp (hl)			;9252   ; 0xFF, contra lo que hay en cada pantalla
	inc hl			;9253   ; HL al byte siguiente de lo que hay en cada pantalla
	jr nz,busca_su_lista_1		;9254   ; no: atras, a 0x9252
	djnz busca_su_lista_1		;9256   ; repite desde 0x9252, B vueltas
	ret			;9258   ; fin de busca_su_lista
no_hace_nada:		; No hace nada
	scf			;9259   ; acarreo: no_hace_nada dice que no
	ret			;925a   ; sale con acarreo de no_hace_nada
puerta_cerrada:		; Puerta cerrada
	inc hl			;925b   ; HL al byte siguiente, para la proxima
	inc hl			;925c   ; HL al byte siguiente, que es el que toca
	ld a,(071c9h)		;925d   ; la columna de Lorna
	cp (hl)			;9260   ; la columna de Lorna, contra .
	inc hl			;9261   ; HL al byte siguiente, para la proxima
	inc hl			;9262   ; HL al byte siguiente, para la proxima
	jr nz,puerta_cerrada_1		;9263   ; no: adelante, a 0x926F
	ld a,(071cbh)		;9265   ; la pantalla de Lorna
	cp 020h		;9268   ; la pantalla de Lorna: 0x20?
	jr z,puerta_cerrada_1		;926a   ; si: adelante, a 0x926F
	cp (hl)			;926c   ; la pantalla de Lorna, contra .
	jr z,puerta_delante		;926d   ; si: se cruza con el disparo, quieta
puerta_cerrada_1:
	ld bc,00005h		;926f   ; 5: para sumarlo
	add hl,bc			;9272   ; HL + 5: para sumarlo
	ld (hl),041h		;9273   ; 0x41, en 5: para sumarlo
	dec hl			;9275   ; HL, al byte de antes de 5: para sumarlo
	ld (hl),043h		;9276   ; 0x43, en 5: para sumarlo
	call siguiente_dibujo		;9278   ; de la lista de su animacion
	dec hl			;927b   ; HL, al byte de antes
	ld (hl),a			;927c   ; lo guarda donde apunta HL: de la lista de su animacion
	and a			;927d   ; sale sin acarreo, y con Z si A es cero
	ret			;927e   ; sale con Z si A es cero, y sin acarreo de puerta_cerrada
puerta_delante:		; Se cruza con el disparo, quieta
	ld bc,00004h		;927f   ; 4: para sumarlo
	add hl,bc			;9282   ; HL + 4: para sumarlo
	call siguiente_dibujo		;9283   ; de la lista de su animacion
	dec hl			;9286   ; HL, al byte de antes
	ld (hl),a			;9287   ; lo guarda donde apunta HL: de la lista de su animacion
	ld a,(0c363h)		;9288   ; si se pulsa disparo
	or a			;928b   ; si se pulsa disparo: es cero?
	ret z			;928c   ; sale de puerta_delante si es cero: si se pulsa disparo
	ld a,(0732ch)		;928d   ; si no hace caso al disparo
	or a			;9290   ; si no hace caso al disparo: es cero?
	ld a,000h		;9291   ; 0, para si no hace caso al disparo
	ld (0732ch),a		;9293   ; guarda si no hace caso al disparo
	ret nz			;9296   ; sale de puerta_delante si no es cero: si no hace caso al disparo
	ld a,(0c362h)		;9297   ; si se pulsa derecha
	or a			;929a   ; si se pulsa derecha: es cero?
	ret nz			;929b   ; sale de puerta_delante si no es cero: si se pulsa derecha
	ld a,(0c361h)		;929c   ; si se pulsa izquierda
	or a			;929f   ; si se pulsa izquierda: es cero?
	ret nz			;92a0   ; sale de puerta_delante si no es cero: si se pulsa izquierda
	ld a,(0c35fh)		;92a1   ; si se pulsa arriba
	or a			;92a4   ; si se pulsa arriba: es cero?
	ret nz			;92a5   ; sale de puerta_delante si no es cero: si se pulsa arriba
	ld a,(0c360h)		;92a6   ; si se pulsa abajo
	or a			;92a9   ; si se pulsa abajo: es cero?
	ret nz			;92aa   ; sale de puerta_delante si no es cero: si se pulsa abajo
	ld a,(071cah)		;92ab   ; la altura de Lorna
	ld c,a			;92ae   ; la altura de Lorna, a C
	ld a,(07326h)		;92af   ; la altura del suelo
	sub 030h		;92b2   ; la altura del suelo - 0x30
	cp c			;92b4   ; la altura del suelo, contra la altura de Lorna
	ret nz			;92b5   ; sale de puerta_delante si no es igual
	xor a			;92b6   ; A a cero, para si se pulsa disparo
	ld (0c363h),a		;92b7   ; guarda si se pulsa disparo
	ld bc,00003h		;92ba   ; 3: para sumarlo
	add hl,bc			;92bd   ; HL + 3: para sumarlo
	ld a,(hl)			;92be   ; lee el byte que toca
	xor 001h		;92bf   ; 3: para sumarlo, con los bits de 1 del reves
	ld (092c6h),a		;92c1   ; guarda la puerta que se cruza
	and a			;92c4   ; sale sin acarreo, y con Z si A es cero
	ret			;92c5   ; sale con Z si A es cero, y sin acarreo de puerta_delante

; ----------------------------------------------------------------------
; DATOS puerta_que_se_cruza: Puerta que se cruza
;   0x92c6..0x92c7  (1 bytes)
DATA_puerta_que_se_cruza:
	defb 0ffh	; 92c6

; ======================================================================
; CODIGO 0x92c7..0x9344  (125 bytes)
; ======================================================================


cruza_una_puerta:		; Y aparece en otra pantalla
	ld a,(092c6h)		;92c7   ; la puerta que se cruza
	cp 0ffh		;92ca   ; es 0xFF? (la puerta que se cruza)
	ret z			;92cc   ; sale de cruza_una_puerta si es igual (la puerta que se cruza)
	add a,a			;92cd   ; x 2: la puerta que se cruza
	ld c,a			;92ce   ; la puerta que se cruza + la puerta que se cruza, a C
	ld b,000h		;92cf   ; 0 vueltas
	ld hl,07046h		;92d1   ; las puertas
	add hl,bc			;92d4   ; las puertas + BC
	ld e,(hl)			;92d5   ; E, de las puertas
	inc hl			;92d6   ; HL al byte siguiente de las puertas
	ld a,(07326h)		;92d7   ; la altura del suelo
	ld d,a			;92da   ; la altura del suelo, a D
	ld (071c9h),de		;92db   ; guarda la columna de Lorna
	ld a,(hl)			;92df   ; lee las puertas
	ld (071cbh),a		;92e0   ; guarda la pantalla de Lorna
	call deshace_la_pantalla		;92e3   ; A puntos sueltos, al azar
	ld a,001h		;92e6   ; 1, para si se acaba de cruzar una puerta
	ld (0732bh),a		;92e8   ; guarda si se acaba de cruzar una puerta
	ld hl,071c7h		;92eb   ; la ficha de Lorna
	call coloca_a_lorna		;92ee   ; Y trae las dos pantallas
	halt			;92f1
	halt			;92f2
	halt			;92f3
	halt			;92f4
	xor a			;92f5   ; A a cero, para si se acaba de cruzar una puerta
	ld (0732bh),a		;92f6   ; guarda si se acaba de cruzar una puerta
	ld a,0ffh		;92f9   ; 0xFF, para la puerta que se cruza
	ld (092c6h),a		;92fb   ; guarda la puerta que se cruza
	ld a,0ffh		;92fe   ; 0xFF, para el sonido que se pide
	ld (08384h),a		;9300   ; guarda el sonido que se pide
	ret			;9303   ; fin de cruza_una_puerta
enemigo_guardado:		; Busca cual toca y le pone su rutina
	ld de,(07334h)		;9304   ; de donde sale el disparo enemigo
	ld a,d			;9308   ; DE es cero? (de donde sale el disparo enemigo)
	or e			;9309   ; cero si los dos bytes de DE lo son
	jp nz,disparo_enemigo		;930a   ; no: disparo enemigo
	ld a,(073efh)		;930d   ; la espera entre enemigos
	or a			;9310   ; la espera entre enemigos: es cero?
	scf			;9311   ; acarreo: enemigo_guardado dice que no
	ret nz			;9312   ; sale de enemigo_guardado si no es cero
	push hl			;9313   ; guarda HL: el bucle lo gasta
	ld hl,073deh		;9314   ; la lista de enemigos
	ld b,008h		;9317   ; 8 vueltas
enemigo_guardado_1:
	ld a,(hl)			;9319   ; lee la lista de enemigos
	cp 001h		;931a   ; la lista de enemigos: 1?
	jr z,pone_su_rutina		;931c   ; si: pone su rutina
	inc hl			;931e   ; HL al byte siguiente de la lista de enemigos
	inc hl			;931f   ; HL al byte siguiente de la lista de enemigos
	djnz enemigo_guardado_1		;9320   ; repite desde 0x9319, 8 vueltas
	pop hl			;9322   ; HL otra vez, como en 0x9313
	scf			;9323   ; acarreo: enemigo_guardado dice que no
	ret			;9324   ; sale con acarreo de enemigo_guardado
pone_su_rutina:		; Pone su rutina
	ld (hl),003h		;9325   ; 3, en la lista de enemigos
	inc hl			;9327   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9328   ; E, de la lista de enemigos
	ld a,009h		;9329   ; 9 menos 8 vueltas
	sub b			;932b   ; 9 menos 8 vueltas - 8 vueltas
	ld c,a			;932c   ; 9 menos 8 vueltas - 8 vueltas, a C
	ld b,000h		;932d   ; B a cero: solo cuenta C
	ld hl,09344h		;932f   ; nueve
	add hl,bc			;9332   ; nueve + BC
	add hl,bc			;9333   ; nueve + BC
	ld c,(hl)			;9334   ; C, byte bajo de nueve
	inc hl			;9335   ; HL al byte siguiente de nueve
	ld b,(hl)			;9336   ; B, byte alto de nueve
	pop hl			;9337   ; saca HL, que se guardo antes de llegar aqui
	ld (hl),c			;9338   ; guarda nueve
	inc hl			;9339   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;933a   ; guarda nueve
	ld bc,00009h		;933b   ; 9: para sumarlo
	add hl,bc			;933e   ; HL + 9: para sumarlo
	ld (hl),a			;933f   ; lo guarda donde apunta HL
	inc hl			;9340   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;9341   ; guarda la lista de enemigos en 9: para sumarlo
	scf			;9342   ; acarreo: pone_su_rutina dice que no
	ret			;9343   ; sale con acarreo de pone_su_rutina

; ----------------------------------------------------------------------
; DATOS rutina_de_cada_enemigo: Nueve
;   0x9344..0x9356  (18 bytes)
DATA_rutina_de_cada_enemigo:
	defb 000h,000h,0c2h,093h,0c2h,093h,000h,000h,015h,08bh,015h,08bh,015h,08bh,08bh,097h	; 9344  ................
	defb 08bh,097h	; 9354

; ======================================================================
; CODIGO 0x9356..0x9392  (60 bytes)
; ======================================================================


enemigo_que_se_guarda:		; Enemigo que se guarda
	ld de,09304h		;9356   ; la rutina: busca cual toca y le pone su rutina
	push hl			;9359   ; guarda HL: hace falta para otra cosa
	ld (hl),e			;935a   ; guarda busca cual toca y le pone su rutina, byte bajo
	inc hl			;935b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;935c   ; guarda busca cual toca y le pone su rutina, byte alto
	ld bc,00009h		;935d   ; 9: para sumarlo
	add hl,bc			;9360   ; HL + 9: para sumarlo
	ld a,(hl)			;9361   ; lee el byte que toca
	dec a			;9362   ; 9: para sumarlo - 1
	add a,a			;9363   ; 9: para sumarlo + 9: para sumarlo
	ld hl,073deh		;9364   ; la lista de enemigos
	ld c,a			;9367   ; 9: para sumarlo + 9: para sumarlo, a C
	add hl,bc			;9368   ; la lista de enemigos + BC
	ld a,(hl)			;9369   ; lee la lista de enemigos
	and 001h		;936a   ; la lista de enemigos: solo los bits de 1
	ld (hl),a			;936c   ; lo guarda en la lista de enemigos
	pop hl			;936d   ; HL otra vez, como en 0x9359
	ret			;936e   ; fin de enemigo_que_se_guarda
enemigo_que_explota:		; Enemigo que explota
	ld bc,0000ah		;936f   ; 10: para sumarlo
	add hl,bc			;9372   ; HL + 10: para sumarlo
	ld a,(hl)			;9373   ; lee el byte que toca
	push hl			;9374   ; guarda HL: hace falta para otra cosa
	ld hl,09397h		;9375   ; 0x9397: a lo que se suma
	ld c,a			;9378   ; 10: para sumarlo, a C
	add hl,bc			;9379   ; 0x9397: a lo que se suma + BC
	ld a,(hl)			;937a   ; lee el byte que toca
	pop hl			;937b   ; HL otra vez, como en 0x9374
	dec hl			;937c   ; HL, al byte de antes
	dec hl			;937d   ; HL, al byte de antes
	dec hl			;937e   ; HL, al byte de antes
	ld (hl),a			;937f   ; lo guarda donde apunta HL
	ld c,005h		;9380
	add hl,bc			;9382   ; HL + BC
	ld (hl),e			;9383
	inc hl			;9384   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9385
	ld c,00ch		;9386
	sbc hl,bc		;9388   ; HL - BC
	ld de,0939fh		;938a   ; la rutina: suelo que cae
	ld (hl),d			;938d   ; guarda suelo que cae, byte alto
	dec hl			;938e   ; HL, al byte de antes
	ld (hl),e			;938f   ; guarda suelo que cae, byte bajo
	jr $+15		;9390   ; suelo que cae

; ----------------------------------------------------------------------
; DATOS trozo_9392: Un trozo de programa que nadie ejecuta
;   0x9392..0x939f  (13 bytes)
DATA_trozo_9392:
	defb 0cdh,0fah,099h,037h,0c9h,000h,000h,000h,020h,000h,000h,000h,028h	; 9392  ...7.... ...(

; ======================================================================
; CODIGO 0x939f..0x99b6  (1559 bytes)
; ======================================================================


suelo_que_cae:		; Suelo que cae
	inc hl			;939f   ; HL al byte siguiente, para la proxima
	inc hl			;93a0   ; HL al byte siguiente, para la proxima
	inc hl			;93a1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;93a2   ; lee el byte que toca
	add a,008h		;93a3   ; A + 8
	ld (hl),a			;93a5   ; lo guarda donde apunta HL
	cp 080h		;93a6   ; 0x80?
	jr nc,vuelve_a_su_dibujo		;93a8   ; no: vuelve a su dibujo
	dec hl			;93aa   ; HL, al byte de antes
	dec hl			;93ab   ; HL, al byte de antes
	dec hl			;93ac   ; HL, al byte de antes
	call apunta_una_ficha_de_mas		;93ad   ; apunta una ficha de mas
	scf			;93b0   ; acarreo: suelo_que_cae dice que no
	ret			;93b1   ; sale con acarreo de suelo_que_cae
vuelve_a_su_dibujo:		; Vuelve a su dibujo
	ld bc,00009h		;93b2   ; 9: para sumarlo
	add hl,bc			;93b5   ; HL + 9: para sumarlo
	ld e,(hl)			;93b6   ; E, byte bajo de la direccion leida
	inc hl			;93b7   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;93b8   ; D, byte alto de la direccion leida
	ld c,00dh		;93b9
	sbc hl,bc		;93bb   ; 9: para sumarlo - BC
	ld (hl),e			;93bd   ; guarda 9: para sumarlo en 9: para sumarlo
	inc hl			;93be   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;93bf   ; guarda 9: para sumarlo en 9: para sumarlo
suelo_caido:		; Suelo caido
	scf			;93c0   ; acarreo: suelo_caido dice que no
	ret			;93c1   ; sale con acarreo de suelo_caido
aparece_el_que_dispara:		; Aparece el que dispara
	ld a,(073efh)		;93c2   ; la espera entre enemigos
	or a			;93c5   ; la espera entre enemigos: es cero?
	scf			;93c6   ; acarreo: aparece_el_que_dispara dice que no
	ret nz			;93c7   ; sale de aparece_el_que_dispara si no es cero
	ld bc,0000bh		;93c8   ; 11: para sumarlo
	add hl,bc			;93cb   ; HL + 11: para sumarlo
	call numero_al_azar		;93cc   ; numero al azar
	and 0fch		;93cf   ; A: solo los bits de 0xFC
	and (hl)			;93d1
	scf			;93d2   ; acarreo: aparece_el_que_dispara dice que no
	ret nz			;93d3   ; sale de aparece_el_que_dispara si no es cero
	ld a,(hl)			;93d4   ; lee el byte que toca
	and 003h		;93d5   ; A: solo los bits de 3
	call z,numero_al_azar		;93d7   ; numero al azar
	and 001h		;93da   ; A: solo los bits de 1
	push af			;93dc   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0f6h		;93dd   ; 0xF6, para guardarlo donde apunta HL
	jr nz,aparece_el_que_dispara_1		;93df   ; no: adelante, a 0x93E3
	ld a,00ah		;93e1   ; 0x0A, para guardarlo donde apunta HL
aparece_el_que_dispara_1:
	inc hl			;93e3   ; HL al byte siguiente, que es el que toca
	ld (hl),001h		;93e4
	inc hl			;93e6   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;93e7   ; lo guarda donde apunta HL
	inc hl			;93e8   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;93e9
	ld bc,00005h		;93eb   ; 5: para restarlo
	sbc hl,bc		;93ee   ; HL - 5: para restarlo
	ld a,047h		;93f0   ; 0x47, para guardarlo donde apunta HL
	ld (hl),a			;93f2   ; lo guarda donde apunta HL
	dec hl			;93f3   ; HL, al byte de antes
	ld (hl),a			;93f4   ; lo guarda donde apunta HL
	call siguiente_dibujo		;93f5   ; de la lista de su animacion
	dec hl			;93f8   ; HL, al byte de antes
	ld (hl),a			;93f9   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;93fa   ; HL, al byte de antes
	dec hl			;93fb   ; HL, al byte de antes
	dec hl			;93fc   ; HL, al byte de antes
	ld a,(07326h)		;93fd   ; la altura del suelo
	sub 040h		;9400   ; la altura del suelo - 0x40
	ld d,a			;9402   ; la altura del suelo, a D
	pop af			;9403   ; A y banderas otra vez: la columna de la camara
	ld e,0fdh		;9404
	jr z,aparece_el_que_dispara_2		;9406   ; si: adelante, a 0x940A: la columna de la camara
	ld e,01bh		;9408
aparece_el_que_dispara_2:
	ld a,(0733ah)		;940a   ; la columna de la camara
	add a,e			;940d   ; la columna de la camara + E
	ld e,a			;940e
	ld a,(0733bh)		;940f   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;9412   ; si se pasa de columna
	ld (hl),a			;9415   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;9416   ; HL, al byte de antes
	ld (hl),d			;9417
	dec hl			;9418   ; HL, al byte de antes
	ld (hl),e			;9419
	dec hl			;941a   ; HL, al byte de antes
	ld de,el_que_dispara		;941b   ; la rutina: el que dispara
	ld (hl),d			;941e   ; guarda el que dispara, byte alto
	dec hl			;941f   ; HL, al byte de antes
	ld (hl),e			;9420   ; guarda el que dispara, byte bajo
	ret			;9421   ; fin de aparece_el_que_dispara
el_que_dispara:		; El que dispara
	ld a,(079a8h)		;9422   ; la cuenta de cuadros
	and 003h		;9425   ; la cuenta de cuadros: solo los bits de 3
	ld (0732ah),a		;9427   ; guarda si hay que saltarse la marca
	call que_toca_un_enemigo		;942a   ; tu golpe, tu disparo o el suelo
	jr nz,el_que_dispara_1		;942d   ; no: adelante, a 0x9434
	cp 000h		;942f   ; 0?
	jp z,el_que_te_agarra_2		;9431   ; si: adelante, a 0x996A
el_que_dispara_1:
	inc hl			;9434   ; HL al byte siguiente, para la proxima
	inc hl			;9435   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9436
	inc hl			;9437   ; HL al byte siguiente, para la proxima
	inc hl			;9438   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9439   ; lee el byte que toca
	inc hl			;943a   ; HL al byte siguiente, que es el que toca
	ex af,af'			;943b   ; guarda A en el otro juego
	ld a,(hl)			;943c   ; lee el byte que toca
	push af			;943d   ; guarda A y banderas mientras llama a columna_en_la_ventana
	ex af,af'			;943e   ; recupera el A guardado
	ld bc,00005h		;943f   ; 5: para restarlo
	and a			;9442   ; quita el acarreo antes de restar
	sbc hl,bc		;9443   ; HL - 5: para restarlo
	call columna_en_la_ventana		;9445   ; columna en la ventana
	ld c,e			;9448
	ld b,d			;9449
	ld a,(071cbh)		;944a   ; la pantalla de Lorna
	ld de,(071c9h)		;944d   ; la columna de Lorna
	call columna_en_la_ventana		;9451   ; columna en la ventana
	pop af			;9454   ; A y banderas otra vez, como en 0x943D
	or a			;9455   ; A es cero?
	jr nz,el_que_dispara_2		;9456   ; no: adelante, a 0x945F
	ld a,e			;9458
	sub c			;9459
	jp c,anda_un_enemigo		;945a   ; si: con la camara y su velocidad
	jr el_que_dispara_3		;945d   ; adelante, a 0x9464: la espera entre enemigos
el_que_dispara_2:
	ld a,c			;945f
	sub e			;9460
	jp c,anda_un_enemigo		;9461   ; si: con la camara y su velocidad
el_que_dispara_3:
	cp 007h		;9464   ; 7?
	jp nc,anda_un_enemigo		;9466   ; no: con la camara y su velocidad
	cp 002h		;9469   ; 2?
	jp c,anda_un_enemigo		;946b   ; si: con la camara y su velocidad
	ld a,(073efh)		;946e   ; la espera entre enemigos
	or a			;9471   ; la espera entre enemigos: es cero?
	jp nz,anda_un_enemigo		;9472   ; no: con la camara y su velocidad
	call numero_al_azar		;9475   ; numero al azar
	ld a,b			;9478
	and 002h		;9479   ; A: solo los bits de 2
	jp nz,anda_un_enemigo		;947b   ; no: con la camara y su velocidad
	push hl			;947e   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	inc hl			;947f   ; HL al byte siguiente, para la proxima
	inc hl			;9480   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9481
	inc hl			;9482   ; HL al byte siguiente, para la proxima
	inc hl			;9483   ; HL al byte siguiente, que es el que toca
	ld a,(07326h)		;9484   ; la altura del suelo
	ld d,a			;9487   ; la altura del suelo, a D
	ld c,(hl)			;9488
	inc hl			;9489   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;948a   ; lee el byte que toca
	or a			;948b   ; A es cero?
	jr z,el_que_dispara_4		;948c   ; si: adelante, a 0x9492: lo menor de lo que haya
	inc e			;948e
	inc e			;948f
	inc e			;9490
	inc e			;9491
el_que_dispara_4:
	ld a,c			;9492
	ld bc,00102h		;9493
	call que_hay_en_un_rectangulo		;9496   ; lo menor de lo que haya
	pop hl			;9499   ; HL otra vez, como en 0x947E
	cp 000h		;949a   ; 0?
	jp z,anda_un_enemigo		;949c   ; si: con la camara y su velocidad
	ld bc,l94aeh		;949f   ; 27474 menos, al sumarlo
	ld (hl),c			;94a2   ; guarda 27474 menos, al sumarlo, byte bajo
	inc hl			;94a3   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;94a4   ; guarda 27474 menos, al sumarlo, byte alto
	ld bc,00007h		;94a5   ; 7: para sumarlo
	add hl,bc			;94a8   ; HL + 7: para sumarlo
	ld (hl),04ah		;94a9   ; 0x4A, en 7: para sumarlo
	inc c			;94ab   ; 7: para sumarlo, byte bajo + 1
	sbc hl,bc		;94ac   ; 7: para sumarlo - 7: para sumarlo
L_94AE:
	ld bc,00008h		;94ae   ; 8: para sumarlo
	add hl,bc			;94b1   ; 7: para sumarlo + 8: para sumarlo
	call siguiente_dibujo		;94b2   ; de la lista de su animacion
	dec hl			;94b5   ; HL, al byte de antes
	ld (hl),a			;94b6   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;94b7   ; sale de el_que_dispara si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;94b8   ; 7: para restarlo
	and a			;94bb   ; quita el acarreo antes de restar
	sbc hl,bc		;94bc   ; HL - 7: para restarlo
	ld bc,espera_con_las_piernas_abiertas		;94be
	ld (hl),c			;94c1   ; guarda espera con las piernas abiertas, byte bajo
	inc hl			;94c2   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;94c3   ; guarda espera con las piernas abiertas, byte alto
	inc hl			;94c4   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;94c5   ; E, byte bajo: de donde sale el disparo enemigo
	inc hl			;94c6   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;94c7   ; D, byte alto: de donde sale el disparo enemigo
	inc hl			;94c8   ; HL al byte siguiente, que es el que toca
	ld (07334h),de		;94c9   ; guarda de donde sale el disparo enemigo
	ld a,(hl)			;94cd   ; lee el byte que toca: en que pantalla sale
	ld (07336h),a		;94ce   ; guarda en que pantalla sale
	inc hl			;94d1   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;94d2   ; lee el byte que toca: hacia donde va
	ld (07337h),a		;94d3   ; guarda hacia donde va
	ld a,01eh		;94d6   ; 0x1E, para la espera entre enemigos
	ld (073efh),a		;94d8   ; guarda la espera entre enemigos
	and a			;94db   ; sale sin acarreo, y con Z si A es cero
	ret			;94dc   ; sale con Z si A es cero, y sin acarreo de el_que_dispara
espera_con_las_piernas_abiertas:		; Espera con las piernas abiertas
	ld a,(079a8h)		;94dd   ; la cuenta de cuadros
	and 003h		;94e0   ; la cuenta de cuadros: solo los bits de 3
	ld (0732ah),a		;94e2   ; guarda si hay que saltarse la marca
	call que_toca_un_enemigo		;94e5   ; tu golpe, tu disparo o el suelo
	jp nz,anda_un_enemigo		;94e8   ; no: con la camara y su velocidad
	cp 000h		;94eb   ; 0?
	jp z,el_que_te_agarra_2		;94ed   ; si: adelante, a 0x996A
	jp anda_un_enemigo		;94f0   ; con la camara y su velocidad
disparo_enemigo:		; Disparo enemigo
	ld de,(07334h)		;94f3   ; de donde sale el disparo enemigo
	ld a,e			;94f7   ; DE es cero? (de donde sale el disparo enemigo)
	or d			;94f8   ; cero si los dos bytes de DE lo son
	scf			;94f9   ; acarreo: disparo_enemigo dice que no
	ret z			;94fa   ; sale de disparo_enemigo si es cero
	ld bc,aterriza_un_enemigo		;94fb
	ld (hl),c			;94fe   ; guarda aterriza un enemigo, byte bajo
	inc hl			;94ff   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9500   ; guarda aterriza un enemigo, byte alto
	inc hl			;9501   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;9502   ; guarda de donde sale el disparo enemigo, byte bajo
	inc hl			;9503   ; HL al byte siguiente, que es el que toca
	ld a,d			;9504   ; de donde sale el disparo enemigo, byte alto, a A
	add a,010h		;9505   ; de donde sale el disparo enemigo, byte alto + 0x10
	ld (hl),a			;9507   ; lo guarda donde apunta HL
	inc hl			;9508   ; HL al byte siguiente, que es el que toca
	ld a,(07336h)		;9509   ; en que pantalla sale
	ld (hl),a			;950c   ; lo guarda donde apunta HL: en que pantalla sale
	inc hl			;950d   ; HL al byte siguiente, que es el que toca
	ld a,(07337h)		;950e   ; hacia donde va
	ld (hl),a			;9511   ; lo guarda donde apunta HL: hacia donde va
	ld bc,00009h		;9512   ; 9: para sumarlo
	add hl,bc			;9515   ; HL + 9: para sumarlo
	ld (hl),000h		;9516   ; 0, en 9: para sumarlo
	dec hl			;9518   ; HL, al byte de antes de 9: para sumarlo
	or a			;9519   ; hacia donde va: es cero?
	ld a,004h		;951a   ; 4, para guardarlo donde apunta HL
	jr z,disparo_enemigo_1		;951c   ; si: adelante, a 0x9520
	ld a,0fch		;951e   ; 0xFC, para guardarlo donde apunta HL
disparo_enemigo_1:
	ld (hl),a			;9520   ; lo guarda donde apunta HL
	dec hl			;9521   ; HL, al byte de antes de 9: para sumarlo
	ld (hl),001h		;9522   ; 1, en 9: para sumarlo
	dec hl			;9524   ; HL, al byte de antes de 9: para sumarlo
	dec hl			;9525   ; HL, al byte de antes de 9: para sumarlo
	ld (hl),003h		;9526   ; 3, en 9: para sumarlo
	dec hl			;9528   ; HL, al byte de antes de 9: para sumarlo
	ld a,050h		;9529   ; 0x50, para guardarlo donde apunta HL
	ld (hl),a			;952b   ; lo guarda donde apunta HL
	dec hl			;952c   ; HL, al byte de antes de 9: para sumarlo
	ld (hl),a			;952d   ; lo guarda donde apunta HL
	call siguiente_dibujo		;952e   ; de la lista de su animacion
	dec hl			;9531   ; HL, al byte de antes
	ld (hl),a			;9532   ; lo guarda donde apunta HL: de la lista de su animacion
	ld hl,00000h		;9533
	ld (07334h),hl		;9536   ; guarda de donde sale el disparo enemigo
	and a			;9539   ; sale sin acarreo, y con Z si A es cero
	ret			;953a   ; sale con Z si A es cero, y sin acarreo de disparo_enemigo
aterriza_un_enemigo:		; Aterriza un enemigo
	ld bc,00008h		;953b   ; 8: para sumarlo
	add hl,bc			;953e   ; HL + 8: para sumarlo
	call siguiente_dibujo		;953f   ; de la lista de su animacion
	dec hl			;9542   ; HL, al byte de antes
	ld (hl),a			;9543   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9544   ; sale de aterriza_un_enemigo si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;9545   ; 7: para restarlo
	and a			;9548   ; quita el acarreo antes de restar
	sbc hl,bc		;9549   ; HL - 7: para restarlo
	ld de,se_pone_en_guardia		;954b   ; la rutina: se pone en guardia
	ld (hl),e			;954e   ; guarda se pone en guardia, byte bajo
	inc hl			;954f   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9550   ; guarda se pone en guardia, byte alto
	inc hl			;9551   ; HL al byte siguiente, que es el que toca
	ld a,(07337h)		;9552   ; hacia donde va
	or a			;9555   ; hacia donde va: es cero?
	ld a,(hl)			;9556   ; lee el byte que toca
	jr z,aterriza_un_enemigo_1		;9557   ; si: adelante, a 0x955B: la altura del suelo
	add a,004h		;9559   ; A + 4
aterriza_un_enemigo_1:
	sub 002h		;955b   ; A - 2
	ld (hl),a			;955d   ; lo guarda donde apunta HL
	inc hl			;955e   ; HL al byte siguiente, que es el que toca
	ld a,(07326h)		;955f   ; la altura del suelo
	sub 028h		;9562   ; la altura del suelo - 0x28
	ld (hl),a			;9564   ; lo guarda donde apunta HL: la altura del suelo
	ld bc,00006h		;9565   ; 6: para sumarlo
	add hl,bc			;9568   ; HL + 6: para sumarlo
	ld a,057h		;9569   ; 0x57, para guardarlo donde apunta HL
	ld (hl),a			;956b   ; lo guarda donde apunta HL
	dec hl			;956c   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),a			;956d   ; lo guarda donde apunta HL
	call siguiente_dibujo		;956e   ; de la lista de su animacion
	dec hl			;9571   ; HL, al byte de antes
	ld (hl),a			;9572   ; lo guarda donde apunta HL: de la lista de su animacion
	ld a,003h		;9573
	call pide_un_sonido		;9575   ; si no suena otro de mas prisa
	and a			;9578   ; sale sin acarreo, y con Z si A es cero
	ret			;9579   ; sale con Z si A es cero, y sin acarreo de aterriza_un_enemigo
se_pone_en_guardia:		; Se pone en guardia
	ld a,(071ceh)		;957a   ; la figura de Lorna
	cp 00ah		;957d   ; la figura de Lorna: 0x0A?
	jr z,se_pone_en_guardia_1		;957f   ; si: adelante, a 0x9587
	call que_toca_un_enemigo		;9581   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;9584   ; si: adelante, a 0x996A
se_pone_en_guardia_1:
	inc hl			;9587   ; HL al byte siguiente, para la proxima
	inc hl			;9588   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9589
	inc hl			;958a   ; HL al byte siguiente, para la proxima
	inc hl			;958b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;958c   ; lee el byte que toca
	inc hl			;958d   ; HL al byte siguiente, que es el que toca
	ex af,af'			;958e   ; guarda A en el otro juego
	ld a,(hl)			;958f   ; lee el byte que toca
	push af			;9590   ; guarda A y banderas mientras llama a columna_en_la_ventana
	ex af,af'			;9591   ; recupera el A guardado
	ld bc,00005h		;9592   ; 5: para restarlo
	and a			;9595   ; quita el acarreo antes de restar
	sbc hl,bc		;9596   ; HL - 5: para restarlo
	call columna_en_la_ventana		;9598   ; columna en la ventana
	ld c,e			;959b
	ld b,d			;959c
	ld a,(071cbh)		;959d   ; la pantalla de Lorna
	ld de,(071c9h)		;95a0   ; la columna de Lorna
	call columna_en_la_ventana		;95a4   ; columna en la ventana
	pop af			;95a7   ; A y banderas otra vez: si se pulsa derecha
	or a			;95a8   ; A es cero?
	jr nz,embiste_a_la_derecha_3		;95a9   ; no: adelante, a 0x95EF: si se pulsa izquierda
	ld a,(0c362h)		;95ab   ; si se pulsa derecha
	add a,c			;95ae   ; si se pulsa derecha + C
	cp e			;95af
	jp nc,anda_un_enemigo		;95b0   ; no: con la camara y su velocidad
	add a,003h		;95b3   ; A + 3
	cp e			;95b5
	jp c,anda_un_enemigo		;95b6   ; si: con la camara y su velocidad
	ld bc,00008h		;95b9   ; 8: para sumarlo
	add hl,bc			;95bc   ; HL + 8: para sumarlo
	ld (hl),05ch		;95bd   ; 0x5C, en 8: para sumarlo
	dec c			;95bf   ; 8: para sumarlo, byte bajo - 1
	sbc hl,bc		;95c0   ; 8: para sumarlo - 8: para sumarlo
	ld bc,embiste_a_la_derecha		;95c2
	ld (hl),b			;95c5   ; guarda embiste a la derecha, byte alto en 8: para sumarlo
	dec hl			;95c6   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),c			;95c7   ; guarda embiste a la derecha, byte bajo en 8: para sumarlo
embiste_a_la_derecha:		; Embiste a la derecha
	ld a,(071ceh)		;95c8   ; la figura de Lorna
	cp 00ah		;95cb   ; la figura de Lorna: 0x0A?
	jr z,embiste_a_la_derecha_1		;95cd   ; si: adelante, a 0x95D5: de la lista de su animacion
	call que_toca_un_enemigo		;95cf   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;95d2   ; si: adelante, a 0x996A
embiste_a_la_derecha_1:
	inc hl			;95d5   ; HL al byte siguiente, para la proxima
	inc hl			;95d6   ; HL al byte siguiente, para la proxima
	ld bc,00006h		;95d7   ; 6: para sumarlo
	add hl,bc			;95da   ; HL + 6: para sumarlo
	call siguiente_dibujo		;95db   ; de la lista de su animacion
	dec hl			;95de   ; HL, al byte de antes
	ld (hl),a			;95df   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;95e0   ; sale de embiste_a_la_derecha si no hay acarreo: de la lista de su animacion
embiste_a_la_derecha_2:
	ld bc,00007h		;95e1   ; 7: para restarlo
	and a			;95e4   ; quita el acarreo antes de restar
	sbc hl,bc		;95e5   ; HL - 7: para restarlo
	ld bc,se_pone_en_guardia		;95e7
	ld (hl),c			;95ea   ; guarda se pone en guardia, byte bajo
	inc hl			;95eb   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;95ec   ; guarda se pone en guardia, byte alto
	and a			;95ed   ; sale sin acarreo, y con Z si A es cero
	ret			;95ee   ; sale con Z si A es cero, y sin acarreo de embiste_a_la_derecha
embiste_a_la_derecha_3:
	ld a,(0c361h)		;95ef   ; si se pulsa izquierda
	add a,e			;95f2   ; si se pulsa izquierda + E
	add a,003h		;95f3   ; A + 3
	cp c			;95f5
	jp c,anda_un_enemigo		;95f6   ; si: con la camara y su velocidad
	sub 002h		;95f9   ; A - 2
	cp c			;95fb
	jp nc,anda_un_enemigo		;95fc   ; no: con la camara y su velocidad
	ld bc,00008h		;95ff   ; 8: para sumarlo
	add hl,bc			;9602   ; HL + 8: para sumarlo
	ld (hl),05ch		;9603   ; 0x5C, en 8: para sumarlo
	dec c			;9605   ; 8: para sumarlo, byte bajo - 1
	sbc hl,bc		;9606   ; 8: para sumarlo - 8: para sumarlo
	ld bc,embiste_a_la_izquierda		;9608
	ld (hl),b			;960b   ; guarda embiste a la izquierda, byte alto en 8: para sumarlo
	dec hl			;960c   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),c			;960d   ; guarda embiste a la izquierda, byte bajo en 8: para sumarlo
embiste_a_la_izquierda:		; Embiste a la izquierda
	ld a,(071ceh)		;960e   ; la figura de Lorna
	cp 00ah		;9611   ; la figura de Lorna: 0x0A?
	jr z,embiste_a_la_izquierda_1		;9613   ; si: adelante, a 0x961B: de la lista de su animacion
	call que_toca_un_enemigo		;9615   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;9618   ; si: adelante, a 0x996A
embiste_a_la_izquierda_1:
	inc hl			;961b   ; HL al byte siguiente, para la proxima
	inc hl			;961c   ; HL al byte siguiente, para la proxima
	ld bc,00006h		;961d   ; 6: para sumarlo
	add hl,bc			;9620   ; HL + 6: para sumarlo
	call siguiente_dibujo		;9621   ; de la lista de su animacion
	dec hl			;9624   ; HL, al byte de antes
	ld (hl),a			;9625   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9626   ; sale de embiste_a_la_izquierda si no hay acarreo: de la lista de su animacion
	jp embiste_a_la_derecha_2		;9627   ; atras, a 0x95E1
guardian:		; Guardian
	inc hl			;962a   ; HL al byte siguiente, para la proxima
	inc hl			;962b   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;962c
	inc hl			;962d   ; HL al byte siguiente, para la proxima
	inc hl			;962e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;962f   ; lee el byte que toca: columna en la ventana
	call columna_en_la_ventana		;9630   ; columna en la ventana
	ld c,e			;9633
	ld de,(071c9h)		;9634   ; la columna de Lorna
	ld a,(071cbh)		;9638   ; la pantalla de Lorna
	call columna_en_la_ventana		;963b   ; columna en la ventana
	ld a,c			;963e
	sub e			;963f
	cp 003h		;9640   ; 3?
	ret nc			;9642   ; sale de guardian si es mayor o igual
	ld bc,00004h		;9643   ; 4: para restarlo
	and a			;9646   ; quita el acarreo antes de restar
	sbc hl,bc		;9647   ; HL - 4: para restarlo
	ld de,guardian_ataca		;9649   ; la rutina: guardian ataca
	ld (hl),e			;964c   ; guarda guardian ataca, byte bajo
	inc hl			;964d   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;964e   ; guarda guardian ataca, byte alto
	and a			;964f   ; sale sin acarreo, y con Z si A es cero
	ret			;9650   ; sale con Z si A es cero, y sin acarreo de guardian
guardian_ataca:		; Guardian ataca
	push hl			;9651   ; guarda HL mientras llama a columna_en_la_ventana
	inc hl			;9652   ; HL al byte siguiente, para la proxima
	inc hl			;9653   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9654
	inc hl			;9655   ; HL al byte siguiente, para la proxima
	inc hl			;9656   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9657   ; lee el byte que toca: columna en la ventana
	call columna_en_la_ventana		;9658   ; columna en la ventana
	ld c,e			;965b
	ld de,(071c9h)		;965c   ; la columna de Lorna
	ld a,(071cbh)		;9660   ; la pantalla de Lorna
	call columna_en_la_ventana		;9663   ; columna en la ventana
	ld a,c			;9666
	sub e			;9667
	jr c,acaba_su_golpe_1		;9668   ; si: adelante, a 0x9698: tu golpe, tu disparo o el suelo
	cp 007h		;966a   ; 7?
	jr c,acaba_su_golpe_1		;966c   ; si: adelante, a 0x9698: tu golpe, tu disparo o el suelo
	ld bc,00005h		;966e   ; 5: para sumarlo
	add hl,bc			;9671   ; HL + 5: para sumarlo
	ld a,092h		;9672   ; 0x92, para guardarlo donde apunta HL
	ld (hl),a			;9674   ; lo guarda donde apunta HL
	dec hl			;9675   ; HL, al byte de antes de 5: para sumarlo
	inc a			;9676   ; 0x92, para guardarlo donde apunta HL + 1
	ld (hl),a			;9677   ; lo guarda donde apunta HL
	pop hl			;9678   ; HL otra vez: la rutina: acaba su golpe
	ld de,acaba_su_golpe		;9679   ; la rutina: acaba su golpe
	ld (hl),e			;967c   ; guarda acaba su golpe, byte bajo
	inc hl			;967d   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;967e   ; guarda acaba su golpe, byte alto
	dec hl			;967f   ; HL, al byte de antes
acaba_su_golpe:		; Acaba su golpe
	ld bc,00008h		;9680   ; 8: para sumarlo
	add hl,bc			;9683   ; HL + 8: para sumarlo
	call siguiente_dibujo		;9684   ; de la lista de su animacion
	dec hl			;9687   ; HL, al byte de antes
	ld (hl),a			;9688   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9689   ; sale de acaba_su_golpe si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;968a   ; 7: para restarlo
	and a			;968d   ; quita el acarreo antes de restar
	sbc hl,bc		;968e   ; HL - 7: para restarlo
	ld de,guardian		;9690   ; la rutina: guardian
	ld (hl),e			;9693   ; guarda guardian, byte bajo
	inc hl			;9694   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9695   ; guarda guardian, byte alto
	and a			;9696   ; sale sin acarreo, y con Z si A es cero
	ret			;9697   ; sale con Z si A es cero, y sin acarreo de acaba_su_golpe
acaba_su_golpe_1:
	dec hl			;9698   ; HL, al byte de antes
	dec hl			;9699   ; HL, al byte de antes
	dec hl			;969a   ; HL, al byte de antes
	dec hl			;969b   ; HL, al byte de antes
	call que_toca_un_enemigo		;969c   ; tu golpe, tu disparo o el suelo
	pop hl			;969f   ; saca HL, que se guardo antes de llegar aqui
	jr nz,guardian_se_mueve		;96a0   ; no: guardian se mueve
	ld bc,0000ch		;96a2   ; 12: para sumarlo
	add hl,bc			;96a5   ; HL + 12: para sumarlo
	ld a,(hl)			;96a6   ; lee el byte que toca
	sub 001h		;96a7   ; 12: para sumarlo - 1
	jr z,guardian_cae		;96a9   ; si: guardian cae
	jr nc,guardian_tocado		;96ab   ; no: un golpe menos
guardian_cae:		; Guardian cae
	dec hl			;96ad   ; HL, al byte de antes de 12: para sumarlo
	dec hl			;96ae   ; HL, al byte de antes de 12: para sumarlo
	dec hl			;96af   ; HL, al byte de antes de 12: para sumarlo
	ld a,092h		;96b0   ; 0x92, para guardarlo donde apunta HL
	ld (hl),a			;96b2   ; lo guarda donde apunta HL
	dec hl			;96b3   ; HL, al byte de antes de 12: para sumarlo
	inc a			;96b4   ; 0x92, para guardarlo donde apunta HL + 1
	ld (hl),a			;96b5   ; lo guarda donde apunta HL
	ld c,008h		;96b6   ; 8, para guardian en el suelo
	and a			;96b8   ; quita el acarreo antes de restar
	sbc hl,bc		;96b9   ; 12: para sumarlo - BC
	ld bc,guardian_en_el_suelo		;96bb
	ld (hl),c			;96be   ; guarda guardian en el suelo, byte bajo en 12: para sumarlo
	inc hl			;96bf   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;96c0   ; guarda guardian en el suelo, byte alto en 12: para sumarlo
	dec hl			;96c1   ; HL, al byte de antes de 12: para sumarlo
guardian_en_el_suelo:		; Guardian en el suelo
	ld bc,00008h		;96c2   ; 8: para sumarlo
	add hl,bc			;96c5   ; 12: para sumarlo + 8: para sumarlo
	call siguiente_dibujo		;96c6   ; de la lista de su animacion
	dec hl			;96c9   ; HL, al byte de antes
	ld (hl),a			;96ca   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;96cb   ; sale de guardian_en_el_suelo si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;96cc   ; 7: para restarlo
	and a			;96cf   ; quita el acarreo antes de restar
	sbc hl,bc		;96d0   ; HL - 7: para restarlo
	ld bc,guardian_que_parpadea		;96d2
	ld (hl),c			;96d5   ; guarda guardian que parpadea, byte bajo
	inc hl			;96d6   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;96d7   ; guarda guardian que parpadea, byte alto
	xor a			;96d8   ; A a cero, para la cuenta de cuadros
	ld (079a8h),a		;96d9   ; guarda la cuenta de cuadros
guardian_que_parpadea:		; Guardian que parpadea
	ld a,001h		;96dc   ; 1, para si hay que saltarse la marca
	ld (0732ah),a		;96de   ; guarda si hay que saltarse la marca
	ld a,(079a8h)		;96e1   ; la cuenta de cuadros
	ld c,a			;96e4   ; la cuenta de cuadros, a C
	and 001h		;96e5   ; la cuenta de cuadros: solo los bits de 1
	ret z			;96e7   ; sale de guardian_que_parpadea si es cero
	ld a,c			;96e8   ; la cuenta de cuadros, a A
	cp 00ah		;96e9   ; la cuenta de cuadros: 0x0A?
	ret c			;96eb   ; sale de guardian_que_parpadea si es menor
	ld bc,l96f2h		;96ec
	ld (hl),c			;96ef
	inc hl			;96f0   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;96f1
L_96F2:
	scf			;96f2   ; acarreo: guardian_que_parpadea dice que no
	ret			;96f3   ; sale con acarreo de guardian_que_parpadea
guardian_tocado:		; Un golpe menos
	ld (hl),a			;96f4   ; lo guarda donde apunta HL
	dec hl			;96f5   ; HL, al byte de antes de 12: para sumarlo
	dec hl			;96f6   ; HL, al byte de antes de 12: para sumarlo
	dec hl			;96f7   ; HL, al byte de antes de 12: para sumarlo
	dec hl			;96f8   ; HL, al byte de antes de 12: para sumarlo
	ld a,08dh		;96f9   ; 0x8D, para guardarlo donde apunta HL
	ld (hl),a			;96fb   ; lo guarda donde apunta HL
	inc hl			;96fc   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;96fd   ; lo guarda donde apunta HL
	ld c,009h		;96fe
	and a			;9700   ; quita el acarreo antes de restar
	sbc hl,bc		;9701   ; 12: para sumarlo - BC
guardian_se_mueve:		; Guardian se mueve
	ld bc,00008h		;9703   ; 8: para sumarlo
	add hl,bc			;9706   ; HL + 8: para sumarlo
	call siguiente_dibujo		;9707   ; de la lista de su animacion
	dec hl			;970a   ; HL, al byte de antes
	ld (hl),a			;970b   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;970c   ; sale de guardian_se_mueve si no hay acarreo: de la lista de su animacion
	call numero_al_azar		;970d   ; numero al azar
	ld a,b			;9710
	and 003h		;9711   ; A: solo los bits de 3
	cp 000h		;9713   ; 0?
	ld c,071h		;9715
	jr z,guardian_se_mueve_1		;9717   ; si: adelante, a 0x9727
	ld c,076h		;9719
	cp 001h		;971b   ; 1?
	jr z,guardian_se_mueve_1		;971d   ; si: adelante, a 0x9727
	ld c,07dh		;971f
	cp 002h		;9721   ; 2?
	jr z,guardian_se_mueve_1		;9723   ; si: adelante, a 0x9727
	ld c,084h		;9725
guardian_se_mueve_1:
	inc hl			;9727   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;9728
	inc hl			;9729   ; HL al byte siguiente, que es el que toca
	ld (hl),c			;972a
	dec hl			;972b   ; HL, al byte de antes
	call siguiente_dibujo		;972c   ; de la lista de su animacion
	dec hl			;972f   ; HL, al byte de antes
	ld (hl),a			;9730   ; lo guarda donde apunta HL: de la lista de su animacion
	and a			;9731   ; sale sin acarreo, y con Z si A es cero
	ret			;9732   ; sale con Z si A es cero, y sin acarreo de guardian_se_mueve
robot_que_espera:		; Con las seis luces encendidas y Lorna delante
	inc hl			;9733   ; HL al byte siguiente, para la proxima
	inc hl			;9734   ; HL al byte siguiente, para la proxima
	inc hl			;9735   ; HL al byte siguiente, para la proxima
	inc hl			;9736   ; HL al byte siguiente, que es el que toca
	ld a,(071cbh)		;9737   ; la pantalla de Lorna
	cp (hl)			;973a   ; la pantalla de Lorna, contra .
	ccf			;973b   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;973c   ; sale de robot_que_espera si no hay acarreo: la pantalla de Lorna
	ld a,(071c9h)		;973d   ; la columna de Lorna
	cp 00fh		;9740   ; la columna de Lorna: 0x0F?
	ccf			;9742   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;9743   ; sale de robot_que_espera si no hay acarreo: la columna de Lorna
	exx			;9744   ; cambia al otro juego de registros: los interruptores
	ld de,00007h		;9745   ; 7: para sumarlo
	ld hl,06f06h		;9748   ; los interruptores
	ld b,006h		;974b   ; 6 vueltas
robot_que_espera_1:
	ld a,(hl)			;974d   ; lee los interruptores
	or a			;974e   ; los interruptores: es cero?
	ret z			;974f   ; sale de robot_que_espera si es cero
	add hl,de			;9750   ; los interruptores + 7: para sumarlo
	djnz robot_que_espera_1		;9751   ; repite desde 0x974D, 6 vueltas
	exx			;9753   ; vuelve a los de antes
	dec hl			;9754   ; HL, al byte de antes de los interruptores
	dec hl			;9755   ; HL, al byte de antes de los interruptores
	dec hl			;9756   ; HL, al byte de antes de los interruptores
	ld bc,robot_que_despierta		;9757
	ld (hl),b			;975a   ; guarda robot que despierta, byte alto en los interruptores
	dec hl			;975b   ; HL, al byte de antes de los interruptores
	ld (hl),c			;975c   ; guarda robot que despierta, byte bajo en los interruptores
	xor a			;975d   ; A a cero, para la cuenta de cuadros
	ld (079a8h),a		;975e   ; guarda la cuenta de cuadros
robot_que_despierta:		; Robot que despierta
	ld bc,00007h		;9761   ; 7: para sumarlo
	add hl,bc			;9764   ; los interruptores + 7: para sumarlo
	ld (hl),031h		;9765   ; 0x31, en los interruptores
	ld a,(079a8h)		;9767   ; la cuenta de cuadros
	ld e,a			;976a   ; la cuenta de cuadros, a E
	and 001h		;976b   ; la cuenta de cuadros: solo los bits de 1
	ret z			;976d   ; sale de robot_que_despierta si es cero
	ld (hl),032h		;976e   ; 0x32, en los interruptores
	ld a,00ah		;9770   ; 0x0A, a comparar con la cuenta de cuadros
	cp e			;9772   ; 0x0A, contra la cuenta de cuadros
	ret nc			;9773   ; sale de robot_que_despierta si es mayor o igual
	and a			;9774   ; quita el acarreo antes de restar
	sbc hl,bc		;9775   ; los interruptores - 7: para sumarlo
	ld bc,robot_rescatado		;9777
	ld (hl),c			;977a   ; guarda se acabo la fase, byte bajo en los interruptores
	inc hl			;977b   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;977c   ; guarda se acabo la fase, byte alto en los interruptores
robot_rescatado:		; Se acabo la fase
	ld a,(079a8h)		;977d   ; la cuenta de cuadros
	cp 014h		;9780   ; la cuenta de cuadros: 0x14?
	ccf			;9782   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;9783   ; sale de robot_rescatado si no hay acarreo: la cuenta de cuadros
	ld a,001h		;9784   ; 1, para si se ha rescatado al robot
	ld (07327h),a		;9786   ; guarda si se ha rescatado al robot
	and a			;9789   ; sale sin acarreo, y con Z si A es cero
	ret			;978a   ; sale con Z si A es cero, y sin acarreo de robot_rescatado
aparece_el_que_salta:		; Aparece el que salta
	ld a,(073efh)		;978b   ; la espera entre enemigos
	or a			;978e   ; la espera entre enemigos: es cero?
	scf			;978f   ; acarreo: aparece_el_que_salta dice que no
	ret nz			;9790   ; sale de aparece_el_que_salta si no es cero
	ld bc,0000bh		;9791   ; 11: para sumarlo
	add hl,bc			;9794   ; HL + 11: para sumarlo
	call numero_al_azar		;9795   ; numero al azar
	and 0fch		;9798   ; A: solo los bits de 0xFC
	and (hl)			;979a
	scf			;979b   ; acarreo: aparece_el_que_salta dice que no
	ret nz			;979c   ; sale de aparece_el_que_salta si no es cero
	ld a,(hl)			;979d   ; lee el byte que toca
	and 003h		;979e   ; A: solo los bits de 3
	call z,numero_al_azar		;97a0   ; numero al azar
	and 001h		;97a3   ; A: solo los bits de 1
	push af			;97a5   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0f9h		;97a6   ; 0xF9, para guardarlo donde apunta HL
	jr nz,aparece_el_que_salta_1		;97a8   ; no: adelante, a 0x97AC
	ld a,007h		;97aa   ; 7, para guardarlo donde apunta HL
aparece_el_que_salta_1:
	inc hl			;97ac   ; HL al byte siguiente, que es el que toca
	ld (hl),001h		;97ad
	inc hl			;97af   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;97b0   ; lo guarda donde apunta HL
	inc hl			;97b1   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;97b2
	ld bc,00005h		;97b4   ; 5: para restarlo
	sbc hl,bc		;97b7   ; HL - 5: para restarlo
	ld a,06ah		;97b9   ; 0x6A, para guardarlo donde apunta HL
	ld (hl),a			;97bb   ; lo guarda donde apunta HL
	dec hl			;97bc   ; HL, al byte de antes
	ld (hl),a			;97bd   ; lo guarda donde apunta HL
	call siguiente_dibujo		;97be   ; de la lista de su animacion
	dec hl			;97c1   ; HL, al byte de antes
	ld (hl),a			;97c2   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;97c3   ; HL, al byte de antes
	dec hl			;97c4   ; HL, al byte de antes
	dec hl			;97c5   ; HL, al byte de antes
	ld a,(07326h)		;97c6   ; la altura del suelo
	sub 028h		;97c9   ; la altura del suelo - 0x28
	ld d,a			;97cb   ; la altura del suelo, a D
	pop af			;97cc   ; A y banderas otra vez: busca sitio por la derecha
	jr z,aparece_el_que_salta_2		;97cd   ; si: adelante, a 0x97D8: busca sitio por la izquierda
	call busca_sitio_por_la_derecha		;97cf   ; busca sitio por la derecha
	scf			;97d2   ; acarreo: aparece_el_que_salta dice que no
	ret z			;97d3   ; sale de aparece_el_que_salta si es cero: busca sitio por la derecha
	ld e,01bh		;97d4
	jr aparece_el_que_salta_3		;97d6   ; adelante, a 0x97DF: la columna de la camara
aparece_el_que_salta_2:
	call busca_sitio_por_la_izquierda		;97d8   ; busca sitio por la izquierda
	scf			;97db   ; acarreo: aparece_el_que_salta dice que no
	ret z			;97dc   ; sale de aparece_el_que_salta si es cero: busca sitio por la izquierda
	ld e,0fdh		;97dd
aparece_el_que_salta_3:
	ld a,(0733ah)		;97df   ; la columna de la camara
	add a,e			;97e2   ; la columna de la camara + E
	ld e,a			;97e3
	ld a,(0733bh)		;97e4   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;97e7   ; si se pasa de columna
	ld (hl),a			;97ea   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;97eb   ; HL, al byte de antes
	ld (hl),d			;97ec
	dec hl			;97ed   ; HL, al byte de antes
	ld (hl),e			;97ee
	dec hl			;97ef   ; HL, al byte de antes
	ld de,el_que_salta		;97f0   ; la rutina: el que salta
	ld (hl),d			;97f3   ; guarda el que salta, byte alto
	dec hl			;97f4   ; HL, al byte de antes
	ld (hl),e			;97f5   ; guarda el que salta, byte bajo
	ld a,01eh		;97f6   ; 0x1E, para la espera entre enemigos
	ld (073efh),a		;97f8   ; guarda la espera entre enemigos
	ret			;97fb   ; fin de aparece_el_que_salta
el_que_salta:		; El que salta
	ld a,(071ceh)		;97fc   ; la figura de Lorna
	cp 00ah		;97ff   ; la figura de Lorna: 0x0A?
	jr z,el_que_salta_1		;9801   ; si: adelante, a 0x9809
	call que_toca_un_enemigo		;9803   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;9806   ; si: adelante, a 0x996A
el_que_salta_1:
	inc hl			;9809   ; HL al byte siguiente, para la proxima
	inc hl			;980a   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;980b
	inc hl			;980c   ; HL al byte siguiente, para la proxima
	inc hl			;980d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;980e   ; lee el byte que toca
	inc hl			;980f   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9810   ; guarda A en el otro juego
	ld a,(hl)			;9811   ; lee el byte que toca
	push af			;9812   ; guarda A y banderas mientras llama a columna_en_la_ventana
	ex af,af'			;9813   ; recupera el A guardado
	ld bc,00005h		;9814   ; 5: para restarlo
	and a			;9817   ; quita el acarreo antes de restar
	sbc hl,bc		;9818   ; HL - 5: para restarlo
	call columna_en_la_ventana		;981a   ; columna en la ventana
	ld c,e			;981d
	ld b,d			;981e
	ld a,(071cbh)		;981f   ; la pantalla de Lorna
	ld de,(071c9h)		;9822   ; la columna de Lorna
	call columna_en_la_ventana		;9826   ; columna en la ventana
	pop af			;9829   ; A y banderas otra vez: si se pulsa derecha
	or a			;982a   ; A es cero?
	jr nz,el_que_salta_4		;982b   ; no: adelante, a 0x9876: si se pulsa izquierda
	ld a,(0c362h)		;982d   ; si se pulsa derecha
	add a,c			;9830   ; si se pulsa derecha + C
	cp e			;9831
	jp nc,anda_un_enemigo		;9832   ; no: con la camara y su velocidad
	add a,004h		;9835   ; A + 4
	cp e			;9837
	jp c,anda_un_enemigo		;9838   ; si: con la camara y su velocidad
	ld bc,00008h		;983b   ; 8: para sumarlo
	add hl,bc			;983e   ; HL + 8: para sumarlo
	ld (hl),064h		;983f   ; 0x64, en 8: para sumarlo
	dec c			;9841   ; 8: para sumarlo, byte bajo - 1
	sbc hl,bc		;9842   ; 8: para sumarlo - 8: para sumarlo
	ld bc,l984ah		;9844
	ld (hl),b			;9847   ; guarda B en 8: para sumarlo
	dec hl			;9848   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),c			;9849   ; guarda C en 8: para sumarlo
L_984A:
	ld a,(071ceh)		;984a   ; la figura de Lorna
	cp 00ah		;984d   ; la figura de Lorna: 0x0A?
	jr z,el_que_salta_2		;984f   ; si: adelante, a 0x9857: si se pulsa derecha
	call que_toca_un_enemigo		;9851   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;9854   ; si: adelante, a 0x996A
el_que_salta_2:
	inc hl			;9857   ; HL al byte siguiente, para la proxima
	inc hl			;9858   ; HL al byte siguiente, que es el que toca
	ld a,(0c362h)		;9859   ; si se pulsa derecha
	add a,(hl)			;985c   ; si se pulsa derecha + .
	ld (hl),a			;985d   ; lo guarda donde apunta HL: si se pulsa derecha
	ld bc,00006h		;985e   ; 6: para sumarlo
	add hl,bc			;9861   ; HL + 6: para sumarlo
	call siguiente_dibujo		;9862   ; de la lista de su animacion
	dec hl			;9865   ; HL, al byte de antes
	ld (hl),a			;9866   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9867   ; sale de el_que_salta si no hay acarreo: de la lista de su animacion
el_que_salta_3:
	ld bc,00007h		;9868   ; 7: para restarlo
	and a			;986b   ; quita el acarreo antes de restar
	sbc hl,bc		;986c   ; HL - 7: para restarlo
	ld bc,enemigo_que_anda		;986e
	ld (hl),c			;9871   ; guarda enemigo que anda, byte bajo
	inc hl			;9872   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9873   ; guarda enemigo que anda, byte alto
	and a			;9874   ; sale sin acarreo, y con Z si A es cero
	ret			;9875   ; sale con Z si A es cero, y sin acarreo de el_que_salta
el_que_salta_4:
	ld a,(0c361h)		;9876   ; si se pulsa izquierda
	add a,e			;9879   ; si se pulsa izquierda + E
	add a,002h		;987a   ; A + 2
	cp c			;987c
	jp c,anda_un_enemigo		;987d   ; si: con la camara y su velocidad
	sub 002h		;9880   ; A - 2
	cp c			;9882
	jp nc,anda_un_enemigo		;9883   ; no: con la camara y su velocidad
	ld bc,00008h		;9886   ; 8: para sumarlo
	add hl,bc			;9889   ; HL + 8: para sumarlo
	ld (hl),064h		;988a   ; 0x64, en 8: para sumarlo
	dec c			;988c   ; 8: para sumarlo, byte bajo - 1
	sbc hl,bc		;988d   ; 8: para sumarlo - 8: para sumarlo
	ld bc,l9895h		;988f
	ld (hl),b			;9892   ; guarda B en 8: para sumarlo
	dec hl			;9893   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),c			;9894   ; guarda C en 8: para sumarlo
L_9895:
	ld a,(071ceh)		;9895   ; la figura de Lorna
	cp 00ah		;9898   ; la figura de Lorna: 0x0A?
	jr z,el_que_salta_5		;989a   ; si: adelante, a 0x98A2: si se pulsa izquierda
	call que_toca_un_enemigo		;989c   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;989f   ; si: adelante, a 0x996A
el_que_salta_5:
	inc hl			;98a2   ; HL al byte siguiente, para la proxima
	inc hl			;98a3   ; HL al byte siguiente, que es el que toca
	ld a,(0c361h)		;98a4   ; si se pulsa izquierda
	neg		;98a7   ; si se pulsa izquierda, con el signo cambiado
	add a,(hl)			;98a9   ; si se pulsa izquierda + .
	ld (hl),a			;98aa   ; lo guarda donde apunta HL: si se pulsa izquierda
	ld bc,00006h		;98ab   ; 6: para sumarlo
	add hl,bc			;98ae   ; HL + 6: para sumarlo
	call siguiente_dibujo		;98af   ; de la lista de su animacion
	dec hl			;98b2   ; HL, al byte de antes
	ld (hl),a			;98b3   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;98b4   ; sale de el_que_salta si no hay acarreo: de la lista de su animacion
	jp el_que_salta_3		;98b5   ; atras, a 0x9868
enemigo_que_anda:		; Enemigo que anda
	call que_toca_un_enemigo		;98b8   ; tu golpe, tu disparo o el suelo
	jp z,el_que_te_agarra_2		;98bb   ; si: adelante, a 0x996A
anda_un_enemigo:		; Con la camara y su velocidad
	ld bc,0000dh		;98be   ; 13: para sumarlo
	add hl,bc			;98c1   ; HL + 13: para sumarlo
	ld a,(hl)			;98c2   ; lee el byte que toca
	or a			;98c3   ; 13: para sumarlo: es cero?
	ld d,000h		;98c4
	jp p,anda_un_enemigo_1		;98c6   ; va hacia la derecha: el resto se reparte sin cambiar el signo
	ld d,001h		;98c9
anda_un_enemigo_1:
	ld a,(07340h)		;98cb
	add a,a			;98ce   ; lo que se ha movido la camara, en puntos
	add a,a			;98cf   ; lo que se ha movido la camara, en puntos
	add a,(hl)			;98d0   ; A + 13: para sumarlo
	inc hl			;98d1   ; HL al byte siguiente, para la proxima
	or a			;98d2   ; sin acarreo
	jp p,anda_un_enemigo_2		;98d3   ; va hacia la derecha: el resto se reparte sin cambiar el signo
	sub (hl)			;98d6   ; A - 13: para sumarlo
	neg		;98d7   ; A, con el signo cambiado
	ld c,a			;98d9
	srl a		;98da   ; A: entre 2
	srl a		;98dc   ; A: entre 2
	srl a		;98de   ; A: entre 2
	neg		;98e0   ; A, con el signo cambiado
	ld e,a			;98e2
	ld a,c			;98e3
	jr anda_un_enemigo_3		;98e4   ; adelante, a 0x98EE
anda_un_enemigo_2:
	add a,(hl)			;98e6   ; A + 13: para sumarlo
	ld e,a			;98e7
	srl e		;98e8   ; E: entre 2
	srl e		;98ea   ; E: entre 2
	srl e		;98ec   ; E: entre 2
anda_un_enemigo_3:
	and 007h		;98ee   ; A: solo los bits de 7
	ld (hl),a			;98f0   ; lo guarda donde apunta HL
	ld bc,00006h		;98f1   ; 6: para restarlo
	sbc hl,bc		;98f4   ; 13: para sumarlo - 6: para restarlo
	ld a,e			;98f6
	or a			;98f7   ; sin acarreo
	push de			;98f8   ; guarda DE mientras llama a siguiente_dibujo
	call siguiente_dibujo		;98f9   ; de la lista de su animacion
	dec hl			;98fc   ; HL, al byte de antes
	ld (hl),a			;98fd   ; lo guarda donde apunta HL: de la lista de su animacion
	inc hl			;98fe   ; HL al byte siguiente, para la proxima
	pop de			;98ff   ; DE otra vez, como en 0x98F8
	ld a,d			;9900
	ex af,af'			;9901   ; guarda A en el otro juego
	ld c,006h		;9902
	and a			;9904   ; quita el acarreo antes de restar
	sbc hl,bc		;9905   ; HL - BC
	ld a,e			;9907
	add a,(hl)			;9908
	ld e,a			;9909
	inc hl			;990a   ; HL al byte siguiente, para la proxima
	inc hl			;990b   ; HL al byte siguiente, para la proxima
	inc hl			;990c   ; HL al byte siguiente, que es el que toca
	ex af,af'			;990d   ; recupera el A guardado
	ld (hl),a			;990e   ; lo guarda donde apunta HL
	dec hl			;990f   ; HL, al byte de antes
	ld a,(hl)			;9910   ; lee el byte que toca: si se pasa de columna
	call sigue_en_otra_pantalla		;9911   ; si se pasa de columna
	ld (hl),a			;9914   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;9915   ; HL, al byte de antes
	dec hl			;9916   ; HL, al byte de antes
	ld (hl),e			;9917
	and a			;9918   ; sale sin acarreo, y con Z si A es cero
	ret			;9919   ; sale con Z si A es cero, y sin acarreo de anda_un_enemigo
que_toca_un_enemigo:		; Tu golpe, tu disparo o el suelo
	ld a,(079a8h)		;991a   ; la cuenta de cuadros
	and 001h		;991d   ; la cuenta de cuadros: solo los bits de 1
	ret nz			;991f   ; sale de que_toca_un_enemigo si no es cero: la cuenta de cuadros
	push hl			;9920   ; guarda HL mientras llama a columna_en_la_ventana
el_que_te_agarra:		; El que te agarra
	inc hl			;9921   ; HL al byte siguiente, para la proxima
	inc hl			;9922   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9923   ; E, byte bajo de la direccion leida
	inc hl			;9924   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9925   ; D, byte alto: columna en la ventana
	inc hl			;9926   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9927   ; lee el byte que toca
	push de			;9928   ; guarda DE mientras llama a columna_en_la_ventana
	call columna_en_la_ventana		;9929   ; columna en la ventana
	ld a,e			;992c
	add a,007h		;992d   ; A + 7
	cp 02ah		;992f   ; 0x2A?
	pop de			;9931   ; DE otra vez, como en 0x9928
	jr c,el_que_te_agarra_1		;9932   ; si: adelante, a 0x9939
	pop hl			;9934   ; HL otra vez, como en 0x9920
	xor a			;9935   ; A a cero, y sin acarreo
	ld a,000h		;9936
	ret			;9938   ; fin de el_que_te_agarra
el_que_te_agarra_1:
	ld a,(hl)			;9939   ; lee el byte que toca
	inc hl			;993a   ; HL al byte siguiente, que es el que toca
	ex af,af'			;993b   ; guarda A en el otro juego
	ld a,(hl)			;993c   ; lee el byte que toca
	or a			;993d   ; sin acarreo
	inc e			;993e
	inc e			;993f
	ex af,af'			;9940   ; recupera el A guardado
	ld bc,00402h		;9941
	push af			;9944   ; guarda A y banderas, que saldra en BC
	push de			;9945   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;9946   ; lo menor de lo que haya
	pop de			;9949   ; DE otra vez, como en 0x9945
	pop bc			;994a   ; BC, con lo que habia en A y banderas
	pop hl			;994b   ; saca HL, que se guardo antes de llegar aqui
	cp 038h		;994c   ; 0x38?
	ret z			;994e   ; sale de el_que_te_agarra si es igual
	cp 040h		;994f   ; 0x40?
	ret z			;9951   ; sale de el_que_te_agarra si es igual
	cp 018h		;9952   ; 0x18?
	ret z			;9954   ; sale de el_que_te_agarra si es igual
	cp 020h		;9955   ; 0x20?
	ret z			;9957   ; sale de el_que_te_agarra si es igual
	ld a,(07326h)		;9958   ; la altura del suelo
	ld d,a			;995b   ; la altura del suelo, a D
	ld a,b			;995c
	ld bc,00102h		;995d
	push hl			;9960   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;9961   ; lo menor de lo que haya
	pop hl			;9964   ; HL otra vez, como en 0x9960
	cp 000h		;9965   ; 0?
	ld a,008h		;9967
	ret			;9969   ; fin de el_que_te_agarra
el_que_te_agarra_2:
	cp 000h		;996a   ; 0?
	jp z,enemigo_que_se_guarda		;996c   ; si: enemigo que se guarda
	cp 018h		;996f   ; 0x18?
	jr nz,$+83		;9971   ; no: enemigo echado a la izquierda
enemigo_echado_a_la_derecha:		; Enemigo echado a la derecha
	ld bc,sigue_echado_a_la_derecha		;9973
	ld (hl),c			;9976   ; guarda sigue echado a la derecha, byte bajo
	inc hl			;9977   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9978   ; guarda sigue echado a la derecha, byte alto
	inc hl			;9979   ; HL al byte siguiente, para la proxima
	inc (hl)			;997a
	and a			;997b   ; sale sin acarreo, y con Z si A es cero
	ret			;997c   ; sale con Z si A es cero, y sin acarreo de enemigo_echado_a_la_derecha
sigue_echado_a_la_derecha:		; Sigue echado a la derecha
	inc hl			;997d   ; HL al byte siguiente, para la proxima
	inc hl			;997e   ; HL al byte siguiente, para la proxima
	inc (hl)			;997f
enemigo_que_cae_al_morir:		; Enemigo que cae al morir
	ld bc,00008h		;9980   ; 8: para sumarlo
	add hl,bc			;9983   ; HL + 8: para sumarlo
	ld a,(hl)			;9984   ; lee el byte que toca
	add a,a			;9985   ; 8: para sumarlo + 8: para sumarlo
	ld c,a			;9986   ; 8: para sumarlo + 8: para sumarlo, a C
	ex de,hl			;9987   ; HL pasa a DE, y al reves
	ld hl,099b6h		;9988   ; como sigue cada enemigo
	add hl,bc			;998b   ; como sigue cada enemigo + BC
	ld a,(hl)			;998c   ; lee como sigue cada enemigo
	inc hl			;998d   ; HL al byte siguiente de como sigue cada enemigo
	ld h,(hl)			;998e   ; H, de como sigue cada enemigo
	ld l,a			;998f   ; como sigue cada enemigo, a L
	ex de,hl			;9990   ; HL pasa a DE, y al reves
	inc hl			;9991   ; HL al byte siguiente, para la proxima
	inc hl			;9992   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9993   ; lee el byte que toca
	sub 001h		;9994   ; 8: para sumarlo - 1
	adc a,000h		;9996   ; 8: para sumarlo + 0, con el acarreo
	jr z,enemigo_que_cae_al_morir_1		;9998   ; si: adelante, a 0x99A5: enemigo que se guarda
	ld (hl),a			;999a   ; lo guarda donde apunta HL
	ld bc,0000ch		;999b   ; 12: para restarlo
	and a			;999e   ; quita el acarreo antes de restar
	sbc hl,bc		;999f   ; 8: para sumarlo - 12: para restarlo
	ld (hl),e			;99a1   ; guarda E en 8: para sumarlo
	inc hl			;99a2   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;99a3   ; guarda D en 8: para sumarlo
	ret			;99a4   ; fin de enemigo_que_cae_al_morir
enemigo_que_cae_al_morir_1:
	ld bc,0000ch		;99a5   ; 12: para restarlo
	and a			;99a8   ; quita el acarreo antes de restar
	sbc hl,bc		;99a9   ; 8: para sumarlo - 12: para restarlo
	call enemigo_que_se_guarda		;99ab   ; enemigo que se guarda
	ld de,09304h		;99ae   ; la rutina: busca cual toca y le pone su rutina
	call enemigo_que_explota		;99b1   ; enemigo que explota
	and a			;99b4   ; sale sin acarreo, y con Z si A es cero
	ret			;99b5   ; sale con Z si A es cero, y sin acarreo de enemigo_que_cae_al_morir

; ----------------------------------------------------------------------
; DATOS como_sigue_cada_enemigo: Como sigue cada enemigo
;   0x99b6..0x99c4  (14 bytes)
DATA_como_sigue_cada_enemigo:
	defb 000h,000h,022h,094h,022h,094h,07ah,095h,07ah,08bh,07ah,08bh,07ah,08bh	; 99b6  ..".".z.z.z.z.

; ======================================================================
; CODIGO 0x99c4..0x9a36  (114 bytes)
; ======================================================================


enemigo_echado_a_la_izquierda:		; Enemigo echado a la izquierda
	cp 020h		;99c4   ; 0x20?
	jr nz,sigue_echado_a_la_izquierda_1		;99c6   ; no: adelante, a 0x99D7
enemigo_echado_a_la_izquierda_1:
	ld bc,sigue_echado_a_la_izquierda		;99c8
	ld (hl),c			;99cb   ; guarda sigue echado a la izquierda, byte bajo
	inc hl			;99cc   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;99cd   ; guarda sigue echado a la izquierda, byte alto
	inc hl			;99ce   ; HL al byte siguiente, para la proxima
	dec (hl)			;99cf
	and a			;99d0   ; sale sin acarreo, y con Z si A es cero
	ret			;99d1   ; sale con Z si A es cero, y sin acarreo de enemigo_echado_a_la_izquierda
sigue_echado_a_la_izquierda:		; Sigue echado a la izquierda
	inc hl			;99d2   ; HL al byte siguiente, para la proxima
	inc hl			;99d3   ; HL al byte siguiente, para la proxima
	dec (hl)			;99d4
	jr $-85		;99d5   ; enemigo que cae al morir
sigue_echado_a_la_izquierda_1:
	ex af,af'			;99d7   ; guarda A en el otro juego
	ld bc,0000ch		;99d8   ; 12: para sumarlo
	add hl,bc			;99db   ; HL + 12: para sumarlo
	ld a,(hl)			;99dc   ; lee el byte que toca
	sub 002h		;99dd   ; 12: para sumarlo - 2
	jr nc,sigue_echado_a_la_izquierda_2		;99df   ; no: adelante, a 0x99E2
	xor a			;99e1   ; A a cero, y sin acarreo
sigue_echado_a_la_izquierda_2:
	ld (hl),a			;99e2   ; lo guarda donde apunta HL
	sbc hl,bc		;99e3   ; 12: para sumarlo - 12: para sumarlo
	ex af,af'			;99e5   ; recupera el A guardado
	cp 038h		;99e6   ; 0x38?
	jp z,enemigo_echado_a_la_derecha		;99e8   ; si: enemigo echado a la derecha
	cp 040h		;99eb   ; 0x40?
	jr z,enemigo_echado_a_la_izquierda_1		;99ed   ; si: atras, a 0x99C8
	call enemigo_que_se_guarda		;99ef   ; enemigo que se guarda
	ld de,09304h		;99f2   ; la rutina: busca cual toca y le pone su rutina
	call enemigo_que_explota		;99f5   ; enemigo que explota
	and a			;99f8   ; sale sin acarreo, y con Z si A es cero
	ret			;99f9   ; sale con Z si A es cero, y sin acarreo de sigue_echado_a_la_izquierda
apunta_una_ficha_de_mas:		; Apunta una ficha de mas
	ex de,hl			;99fa   ; HL pasa a DE, y al reves
	ld hl,09a37h		;99fb
	ld a,(hl)			;99fe   ; lee el byte que toca
	inc (hl)			;99ff
	inc hl			;9a00   ; HL al byte siguiente, para la proxima
	add a,a			;9a01   ; dos bytes por ficha apuntada
	ld c,a			;9a02
	ld b,000h		;9a03   ; B a cero: solo cuenta C
	add hl,bc			;9a05   ; HL + BC
	ld (hl),e			;9a06
	inc hl			;9a07   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9a08
	ex de,hl			;9a09   ; HL pasa a DE, y al reves
	scf			;9a0a   ; acarreo: apunta_una_ficha_de_mas dice que no
	ret			;9a0b   ; sale con acarreo de apunta_una_ficha_de_mas
saca_una_ficha_de_mas:		; Saca una ficha de mas
	ex de,hl			;9a0c   ; HL pasa a DE, y al reves
	ld hl,09a36h		;9a0d   ; fichas de mas
	ld a,(hl)			;9a10   ; lee fichas de mas
	inc (hl)			;9a11   ; fichas de mas + 1
	inc hl			;9a12   ; HL al byte siguiente de fichas de mas
	cp (hl)			;9a13   ; fichas de mas, contra fichas de mas
	jr nz,saca_una_ficha_de_mas_1		;9a14   ; no: adelante, a 0x9A1C
	xor a			;9a16   ; A a cero, y sin acarreo
	ld (hl),a			;9a17   ; lo guarda en fichas de mas
	dec hl			;9a18   ; HL, al byte de antes de fichas de mas
	ld (hl),a			;9a19   ; lo guarda en fichas de mas
	scf			;9a1a   ; acarreo: saca_una_ficha_de_mas dice que no
	ret			;9a1b   ; sale con acarreo de saca_una_ficha_de_mas
saca_una_ficha_de_mas_1:
	inc hl			;9a1c   ; HL al byte siguiente, para la proxima
	add a,a			;9a1d   ; fichas de mas + fichas de mas
	ld c,a			;9a1e   ; fichas de mas + fichas de mas, a C
	ld b,000h		;9a1f   ; B a cero: solo cuenta C
	add hl,bc			;9a21   ; fichas de mas + BC
	ld a,(hl)			;9a22   ; lee el byte que toca
	inc hl			;9a23   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;9a24   ; H, de fichas de mas
	ld l,a			;9a25   ; fichas de mas, a L
	ld bc,00012h		;9a26   ; 18 bytes
	inc hl			;9a29   ; HL al byte siguiente, para la proxima
	inc hl			;9a2a   ; HL al byte siguiente, para la proxima
	inc de			;9a2b   ; DE al byte siguiente, para la proxima
	inc de			;9a2c   ; DE al byte siguiente, para la proxima
	ldir		;9a2d   ; copia BC bytes de HL a DE
	ld a,001h		;9a2f   ; 1, para si hay que saltarse la marca
	ld (0732ah),a		;9a31   ; guarda si hay que saltarse la marca
	and a			;9a34   ; sale sin acarreo, y con Z si A es cero
	ret			;9a35   ; sale con Z si A es cero, y sin acarreo de saca_una_ficha_de_mas

; ----------------------------------------------------------------------
; DATOS fichas_de_mas: Fichas de mas
;   0x9a36..0x9a4c  (22 bytes)
DATA_fichas_de_mas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a36  ................
	defb 000h,000h,000h,000h,000h,000h	; 9a46

; ======================================================================
; CODIGO 0x9a4c..0x9b33  (231 bytes)
; ======================================================================


busca_sitio_por_la_derecha:		; Busca sitio por la derecha
	push de			;9a4c   ; guarda DE mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	push hl			;9a4d   ; guarda HL mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	ld a,(071c9h)		;9a4e   ; la columna de Lorna
	add a,004h		;9a51   ; la columna de Lorna + 4
	ld e,a			;9a53   ; la columna de Lorna, a E
	ld a,(07326h)		;9a54   ; la altura del suelo
	ld d,a			;9a57   ; la altura del suelo, a D
	ld a,(071cbh)		;9a58   ; la pantalla de Lorna
	push af			;9a5b   ; guarda A y banderas, que saldra en BC
	push de			;9a5c   ; guarda DE mientras llama a columna_en_la_ventana
	call columna_en_la_ventana		;9a5d   ; columna en la ventana
	ld a,e			;9a60
	pop de			;9a61   ; DE otra vez, como en 0x9A5C
	pop bc			;9a62   ; BC, con lo que habia en A y banderas
	sub 01ch		;9a63   ; A - 0x1C
	jr nc,busca_sitio_por_la_derecha_2		;9a65   ; no: adelante, a 0x9A82
	neg		;9a67   ; A, con el signo cambiado
	srl a		;9a69   ; A: entre 2
	jr z,busca_sitio_por_la_derecha_2		;9a6b   ; si: adelante, a 0x9A82
	ld c,b			;9a6d
	ld b,a			;9a6e
busca_sitio_por_la_derecha_1:
	push bc			;9a6f   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	push de			;9a70   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	ld a,c			;9a71
	ld bc,00102h		;9a72
	call que_hay_en_un_rectangulo		;9a75   ; lo menor de lo que haya
	pop de			;9a78   ; DE otra vez, como en 0x9A70
	pop bc			;9a79   ; BC otra vez, como en 0x9A6F
	cp 000h		;9a7a   ; 0?
	jr z,busca_sitio_por_la_derecha_3		;9a7c   ; si: adelante, a 0x9A85
	inc e			;9a7e
	inc e			;9a7f
	djnz busca_sitio_por_la_derecha_1		;9a80   ; repite desde 0x9A6F, B vueltas: lo menor de lo que haya
busca_sitio_por_la_derecha_2:
	ld a,001h		;9a82
	or a			;9a84   ; A es cero?
busca_sitio_por_la_derecha_3:
	pop hl			;9a85   ; HL otra vez, como en 0x9A4D
	pop de			;9a86   ; DE otra vez, como en 0x9A4C
	ret			;9a87   ; fin de busca_sitio_por_la_derecha
busca_sitio_por_la_izquierda:		; Busca sitio por la izquierda
	push de			;9a88   ; guarda DE mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	push hl			;9a89   ; guarda HL mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	ld a,(071c9h)		;9a8a   ; la columna de Lorna
	inc a			;9a8d   ; la columna de Lorna + 1
	inc a			;9a8e   ; la columna de Lorna + 1
	ld e,a			;9a8f   ; la columna de Lorna, a E
	ld a,(07326h)		;9a90   ; la altura del suelo
	ld d,a			;9a93   ; la altura del suelo, a D
	ld a,(071cbh)		;9a94   ; la pantalla de Lorna
	push af			;9a97   ; guarda A y banderas, que saldra en BC
	push de			;9a98   ; guarda DE mientras llama a columna_en_la_ventana
	call columna_en_la_ventana		;9a99   ; columna en la ventana
	ld a,e			;9a9c
	pop de			;9a9d   ; DE otra vez: esta fuera de la ventana: vale
	pop bc			;9a9e   ; BC, con lo que habia en A y banderas
	or a			;9a9f   ; sin acarreo
	jp m,busca_sitio_por_la_izquierda_2		;9aa0   ; esta fuera de la ventana: vale
	srl a		;9aa3   ; A: entre 2
	jr z,busca_sitio_por_la_izquierda_2		;9aa5   ; si: adelante, a 0x9ABC
	ld c,b			;9aa7
	ld b,a			;9aa8
busca_sitio_por_la_izquierda_1:
	push bc			;9aa9   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	push de			;9aaa   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	ld a,c			;9aab
	ld bc,00102h		;9aac
	call que_hay_en_un_rectangulo		;9aaf   ; lo menor de lo que haya
	pop de			;9ab2   ; DE otra vez, como en 0x9AAA
	pop bc			;9ab3   ; BC otra vez, como en 0x9AA9
	cp 000h		;9ab4   ; 0?
	jr z,busca_sitio_por_la_izquierda_3		;9ab6   ; si: adelante, a 0x9ABF
	dec e			;9ab8
	dec e			;9ab9
	djnz busca_sitio_por_la_izquierda_1		;9aba   ; repite desde 0x9AA9, B vueltas: lo menor de lo que haya
busca_sitio_por_la_izquierda_2:
	ld a,001h		;9abc
	or a			;9abe   ; A es cero?
busca_sitio_por_la_izquierda_3:
	pop hl			;9abf   ; HL otra vez, como en 0x9A89
	pop de			;9ac0   ; DE otra vez, como en 0x9A88
	ret			;9ac1   ; fin de busca_sitio_por_la_izquierda
siguiente_dibujo:		; De la lista de su animacion
	ld de,07346h		;9ac2   ; que figura toca en cada paso
	ld c,(hl)			;9ac5
	ld b,000h		;9ac6   ; B a cero: solo cuenta C
	ex de,hl			;9ac8   ; HL pasa a DE, y al reves
	add hl,bc			;9ac9   ; que figura toca en cada paso + BC
	ex de,hl			;9aca   ; HL pasa a DE, y al reves
	ld a,(de)			;9acb   ; lee el byte que toca
	cp 0ffh		;9acc   ; es 0xFF?
	ccf			;9ace   ; el acarreo, del reves: ahora avisa de lo contrario
	jr nz,siguiente_dibujo_1		;9acf   ; no: adelante, a 0x9ADC
	inc hl			;9ad1   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;9ad2
	dec hl			;9ad3   ; HL, al byte de antes
	ld de,07346h		;9ad4   ; que figura toca en cada paso
	ex de,hl			;9ad7   ; HL pasa a DE: que figura toca en cada paso
	add hl,bc			;9ad8   ; que figura toca en cada paso + BC
	ex de,hl			;9ad9   ; HL pasa a DE, y al reves
	ld a,(de)			;9ada   ; lee el byte que toca
	scf			;9adb   ; acarreo: siguiente_dibujo dice que no
siguiente_dibujo_1:
	inc c			;9adc
	ld (hl),c			;9add
	ret			;9ade   ; fin de siguiente_dibujo
marca_donde_pega:		; Segun el dibujo
	ld l,a			;9adf
	ld a,(0732ah)		;9ae0   ; si hay que saltarse la marca
	or a			;9ae3   ; si hay que saltarse la marca: es cero?
	ld a,000h		;9ae4   ; 0, para si hay que saltarse la marca
	ld (0732ah),a		;9ae6   ; guarda si hay que saltarse la marca
	ld a,l			;9ae9
	ret nz			;9aea   ; sale de marca_donde_pega si no es cero: si hay que saltarse la marca
	exx			;9aeb   ; cambia al otro juego de registros: figura, marca, medidas y sitio
	ld hl,09b33h		;9aec   ; figura, marca, medidas y sitio
	ld de,00006h		;9aef
	ld b,015h		;9af2   ; 21 vueltas
marca_donde_pega_1:
	cp (hl)			;9af4   ; A, contra figura, marca, medidas y sitio
	jr nz,marca_donde_pega_3		;9af5   ; no: adelante, a 0x9B2E
	push af			;9af7   ; guarda A y banderas mientras llama a marca_un_rectangulo
	push bc			;9af8   ; guarda BC mientras llama a marca_un_rectangulo
	push hl			;9af9   ; guarda HL mientras llama a marca_un_rectangulo
	inc hl			;9afa   ; HL al byte siguiente de figura, marca, medidas y sitio
	ld a,(hl)			;9afb   ; lee figura, marca, medidas y sitio
	ex af,af'			;9afc   ; guarda A en el otro juego
	inc hl			;9afd   ; HL al byte siguiente de figura, marca, medidas y sitio
	ld c,(hl)			;9afe   ; C, byte bajo de figura, marca, medidas y sitio
	inc hl			;9aff   ; HL al byte siguiente de figura, marca, medidas y sitio
	ld b,(hl)			;9b00   ; B, byte alto de figura, marca, medidas y sitio
	inc hl			;9b01   ; HL al byte siguiente de figura, marca, medidas y sitio
	ld e,(hl)			;9b02   ; E, de figura, marca, medidas y sitio
	inc hl			;9b03   ; HL al byte siguiente de figura, marca, medidas y sitio
	ld a,(hl)			;9b04   ; lee figura, marca, medidas y sitio
	add a,a			;9b05   ; x 8: figura, marca, medidas y sitio
	add a,a			;9b06   ; x 8: figura, marca, medidas y sitio
	add a,a			;9b07   ; x 8: figura, marca, medidas y sitio
	ld d,a			;9b08   ; figura + figura + figura + figura, a D
	exx			;9b09   ; vuelve a los de antes
	ld a,b			;9b0a   ; figura, marca, medidas y sitio, a A
	exx			;9b0b   ; cambia al otro juego de registros
	or a			;9b0c   ; figura, marca, medidas y sitio: es cero?
	jr z,marca_donde_pega_2		;9b0d   ; si: adelante, a 0x9B18
	ld a,006h		;9b0f   ; 6 menos figura, marca, medidas y sitio
	sub e			;9b11   ; 6 menos figura, marca, medidas y sitio - figura, marca, medidas y sitio
	sub c			;9b12   ; 6 menos figura - figura - figura, marca, medidas y sitio
	ld e,a			;9b13   ; 6 menos figura - figura - figura, a E
	ex af,af'			;9b14   ; recupera el A guardado
	add a,008h		;9b15   ; figura, marca, medidas y sitio + 8
	ex af,af'			;9b17   ; guarda A en el otro juego
marca_donde_pega_2:
	exx			;9b18   ; vuelve a los de antes
	push de			;9b19   ; guarda DE, que saldra en HL
	exx			;9b1a   ; cambia al otro juego de registros
	pop hl			;9b1b   ; HL, con lo que habia en DE
	ld a,e			;9b1c   ; 6 menos figura - figura - figura, a A
	add a,l			;9b1d   ; 6 menos figura - figura - figura + L
	ld e,a			;9b1e
	ld a,d			;9b1f   ; figura + figura + figura + figura, a A
	add a,h			;9b20   ; figura + figura + figura + figura + H
	ld d,a			;9b21
	exx			;9b22   ; vuelve a los de antes: marca un rectangulo
	ld a,c			;9b23   ; figura, marca, medidas y sitio, a A
	exx			;9b24   ; cambia al otro juego de registros: marca un rectangulo
	call marca_un_rectangulo		;9b25   ; marca un rectangulo
	pop hl			;9b28   ; HL otra vez, como en 0x9AF9
	pop bc			;9b29   ; BC otra vez, como en 0x9AF8
	pop af			;9b2a   ; A y banderas otra vez, como en 0x9AF7
	ld de,00006h		;9b2b   ; 6: para sumarlo
marca_donde_pega_3:
	add hl,de			;9b2e   ; HL + 6: para sumarlo
	djnz marca_donde_pega_1		;9b2f   ; repite desde 0x9AF4, 21 vueltas
	exx			;9b31   ; vuelve a los de antes
	ret			;9b32   ; fin de marca_donde_pega

; ----------------------------------------------------------------------
; DATOS donde_pega_cada_figura: Figura, marca, medidas y sitio
;   0x9b33..0x9bb1  (126 bytes)
DATA_donde_pega_cada_figura:
	defb 00ah,018h,002h,001h,001h,001h,00ch,018h,003h,002h,003h,003h,00fh,018h,002h,002h	; 9b33  ................
	defb 003h,000h,009h,038h,014h,002h,004h,003h,018h,028h,003h,001h,003h,003h,020h,008h	; 9b43  ...8.....(.... .
	defb 004h,001h,000h,002h,021h,008h,004h,001h,000h,002h,022h,008h,004h,001h,000h,002h	; 9b53  ....!.....".....
	defb 023h,028h,003h,001h,003h,003h,027h,048h,003h,001h,002h,005h,028h,008h,002h,007h	; 9b63  #(....'H....(...
	defb 002h,0feh,029h,008h,002h,007h,002h,0feh,02ah,008h,002h,007h,002h,0feh,02bh,028h	; 9b73  ..).....*.....+(
	defb 003h,002h,004h,002h,02ch,008h,002h,005h,005h,000h,02dh,008h,002h,005h,005h,000h	; 9b83  ....,.....-.....
	defb 02eh,008h,002h,005h,005h,000h,02fh,008h,002h,005h,005h,000h,030h,008h,002h,005h	; 9b93  ....../.....0...
	defb 005h,000h,02fh,030h,002h,004h,001h,001h,030h,030h,002h,004h,001h,001h	; 9ba3  ../0....00....

; ======================================================================
; CODIGO 0x9bb1..0x9cbc  (267 bytes)
; ======================================================================


marca_un_rectangulo:		; Marca un rectangulo
	ex af,af'			;9bb1   ; guarda A en el otro juego
	ld (09bc7h),a		;9bb2   ; lo escribe dentro de la instruccion de 0x9BC6
	ex af,af'			;9bb5   ; recupera el A guardado: si se pasa de columna
	push bc			;9bb6   ; guarda BC mientras llama a sigue_en_otra_pantalla
	call sigue_en_otra_pantalla		;9bb7   ; si se pasa de columna
	pop bc			;9bba   ; BC otra vez: recortado a las dos pantallas
	call rectangulo_en_casillas		;9bbb   ; recortado a las dos pantallas
	ld a,010h		;9bbe   ; 0x10 menos B
	sub b			;9bc0   ; 0x10 menos B - B
	ld e,a			;9bc1
marca_un_rectangulo_1:
	ld d,b			;9bc2
marca_un_rectangulo_2:
	ld a,(hl)			;9bc3   ; lee el byte que toca
	and 007h		;9bc4   ; A: solo los bits de 7
	or 03fh		;9bc6   ; el numero se escribe aqui desde 0x9BB2
	ld (hl),a			;9bc8   ; lo guarda donde apunta HL
	inc hl			;9bc9   ; HL al byte siguiente, para la proxima
	djnz marca_un_rectangulo_2		;9bca   ; repite desde 0x9BC3, B vueltas
	ld b,d			;9bcc
	ld d,000h		;9bcd   ; D a cero: solo cuenta E
	add hl,de			;9bcf   ; HL + DE
	dec c			;9bd0
	jr nz,marca_un_rectangulo_1		;9bd1   ; no: atras, a 0x9BC2
	ret			;9bd3   ; fin de marca_un_rectangulo
borra_las_marcas:		; Borra las marcas
	ld hl,00580h		;9bd4   ; las marcas de lo que cambia
	ld bc,00380h		;9bd7
	ld e,007h		;9bda
borra_las_marcas_1:
	ld a,(hl)			;9bdc   ; lee las marcas de lo que cambia
	and e			;9bdd   ; las marcas de lo que cambia, solo lo comun con E
	ld (hl),a			;9bde   ; lo guarda en las marcas de lo que cambia
	inc hl			;9bdf   ; HL al byte siguiente de las marcas de lo que cambia
	dec bc			;9be0   ; BC, una vuelta menos
	ld a,b			;9be1   ; queda algo en BC?
	or c			;9be2   ; cero si los dos bytes de BC lo son
	jr nz,borra_las_marcas_1		;9be3   ; no: atras, a 0x9BDC
	scf			;9be5   ; acarreo: borra_las_marcas dice que no
	ret			;9be6   ; sale con acarreo de borra_las_marcas
que_hay_en_un_rectangulo:		; Lo menor de lo que haya
	call rectangulo_en_casillas		;9be7   ; recortado a las dos pantallas
	ld a,010h		;9bea   ; 0x10 menos B
	sub b			;9bec   ; 0x10 menos B - B
	ld e,a			;9bed
	ld a,0ffh		;9bee
que_hay_en_un_rectangulo_1:
	push bc			;9bf0   ; guarda BC: el bucle lo gasta
	ld c,a			;9bf1
que_hay_en_un_rectangulo_2:
	ld a,(hl)			;9bf2   ; lee el byte que toca
	inc hl			;9bf3   ; HL al byte siguiente, para la proxima
	and 0fch		;9bf4   ; A: solo los bits de 0xFC
	cp 000h		;9bf6   ; 0?
	jr z,que_hay_en_un_rectangulo_3		;9bf8   ; si: adelante, a 0x9BFE
	cp c			;9bfa
	jr nc,que_hay_en_un_rectangulo_3		;9bfb   ; no: adelante, a 0x9BFE
	ld c,a			;9bfd
que_hay_en_un_rectangulo_3:
	djnz que_hay_en_un_rectangulo_2		;9bfe   ; repite desde 0x9BF2, B vueltas
	ld a,c			;9c00
	add hl,de			;9c01   ; HL + DE
	pop bc			;9c02   ; BC otra vez, como en 0x9BF0
	dec c			;9c03
	jr nz,que_hay_en_un_rectangulo_1		;9c04   ; no: atras, a 0x9BF0
	cp 011h		;9c06   ; 0x11?
	jr nc,que_hay_en_un_rectangulo_4		;9c08   ; no: adelante, a 0x9C0D
	ld a,004h		;9c0a
	ret			;9c0c   ; fin de que_hay_en_un_rectangulo
que_hay_en_un_rectangulo_4:
	cp 0ffh		;9c0d   ; es 0xFF?
	ret nz			;9c0f   ; sale de que_hay_en_un_rectangulo si no es igual
	ld a,000h		;9c10
	ret			;9c12   ; fin de que_hay_en_un_rectangulo
rectangulo_en_casillas:		; Recortado a las dos pantallas
	call sigue_en_otra_pantalla		;9c13   ; si se pasa de columna
	call columna_en_la_ventana		;9c16   ; columna en la ventana
	ld a,d			;9c19
	cp 0a8h		;9c1a   ; 0xA8?
	jr nc,rectangulo_en_casillas_1		;9c1c   ; no: adelante, a 0x9C1E
rectangulo_en_casillas_1:
	ld a,d			;9c1e
	cp 0a0h		;9c1f   ; 0xA0?
	jr nc,rectangulo_en_casillas_4		;9c21   ; no: adelante, a 0x9C41
	cp 080h		;9c23   ; 0x80?
	jr nc,rectangulo_en_casillas_2		;9c25   ; no: adelante, a 0x9C3A
	srl a		;9c27   ; A: entre 2
	srl a		;9c29   ; A: entre 2
	srl a		;9c2b   ; A: entre 2
	ld d,a			;9c2d
	add a,b			;9c2e
	cp 010h		;9c2f   ; 0x10?
	jr c,rectangulo_en_casillas_6		;9c31   ; si: adelante, a 0x9C57: asoma por la izquierda: hay que recortarlo
	ld a,010h		;9c33   ; 0x10 menos D
	sub d			;9c35   ; 0x10 menos D - D
	jr z,rectangulo_en_casillas_2		;9c36   ; si: adelante, a 0x9C3A
	jr nc,rectangulo_en_casillas_3		;9c38   ; no: adelante, a 0x9C3E
rectangulo_en_casillas_2:
	ld d,00fh		;9c3a
	ld a,001h		;9c3c
rectangulo_en_casillas_3:
	ld b,a			;9c3e
	jr rectangulo_en_casillas_6		;9c3f   ; adelante, a 0x9C57: asoma por la izquierda: hay que recortarlo
rectangulo_en_casillas_4:
	neg		;9c41   ; A, con el signo cambiado
	srl a		;9c43   ; A: entre 2
	srl a		;9c45   ; A: entre 2
	srl a		;9c47   ; A: entre 2
	and a			;9c49   ; mira si A es cero
	cp b			;9c4a
	ld d,a			;9c4b
	jr nc,rectangulo_en_casillas_5		;9c4c   ; no: adelante, a 0x9C52
	ld d,000h		;9c4e
	ld b,001h		;9c50
rectangulo_en_casillas_5:
	ld a,b			;9c52
	sub d			;9c53
	ld b,a			;9c54
	ld d,000h		;9c55
rectangulo_en_casillas_6:
	ld a,c			;9c57
	ld a,e			;9c58
	or a			;9c59   ; sin acarreo
	jp m,rectangulo_en_casillas_8		;9c5a   ; asoma por la izquierda: hay que recortarlo
	cp 01ch		;9c5d   ; 0x1C?
	jr c,rectangulo_en_casillas_7		;9c5f   ; si: adelante, a 0x9C63
	ld a,01bh		;9c61   ; 0x1B menos E
rectangulo_en_casillas_7:
	ld e,a			;9c63   ; 0x1B menos E, a E
	add a,c			;9c64   ; 0x1B menos E + C
	sub 01ch		;9c65   ; A - 0x1C
	jr c,rectangulo_en_casillas_10		;9c67   ; si: adelante, a 0x9C7E
	ld a,01ch		;9c69   ; 0x1C menos 0x1B menos E
	sub e			;9c6b   ; 0x1C menos 0x1B menos E - 0x1B menos E
	ld c,a			;9c6c   ; 0x1C menos 0x1B menos E - 0x1B menos E, a C
	jr rectangulo_en_casillas_10		;9c6d   ; adelante, a 0x9C7E
rectangulo_en_casillas_8:
	neg		;9c6f   ; A, con el signo cambiado
	cp c			;9c71
	ld e,a			;9c72
	jr c,rectangulo_en_casillas_9		;9c73   ; si: adelante, a 0x9C79
	ld c,001h		;9c75
	ld e,000h		;9c77
rectangulo_en_casillas_9:
	ld a,c			;9c79
	sub e			;9c7a
	ld c,a			;9c7b
	ld e,000h		;9c7c
rectangulo_en_casillas_10:
	ld a,e			;9c7e
	ld l,a			;9c7f
	ld h,000h		;9c80   ; H a cero, para multiplicar solo L
	add hl,hl			;9c82   ; HL x 2, y quedan 3
	add hl,hl			;9c83   ; HL x 2, y quedan 2
	add hl,hl			;9c84   ; HL x 2, y quedan 1
	add hl,hl			;9c85   ; HL x 2, y ya esta
	ld a,d			;9c86
	ld de,00580h		;9c87   ; las marcas de lo que cambia
	add hl,de			;9c8a   ; HL + las marcas de lo que cambia
	ld de,(0733eh)		;9c8b   ; donde empieza la ventana en las letras
	add hl,de			;9c8f   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld e,a			;9c90
	ld d,000h		;9c91   ; D a cero: solo cuenta E
	add hl,de			;9c93   ; las marcas de lo que cambia + DE
	ret			;9c94   ; fin de rectangulo_en_casillas
resto_de_una_musica:		; De otra version: apunta a sitios donde aqui no hay musica
	ld hl,09cd9h		;9c95
	ld a,(hl)			;9c98   ; lee el byte que toca
	or a			;9c99   ; A es cero?
	ret nz			;9c9a   ; sale de resto_de_una_musica si no es cero
	inc a			;9c9b
	ld (hl),a			;9c9c   ; lo guarda donde apunta HL
	di			;9c9d   ; sin interrupciones: va a usar la pila o el VDP
	ld a,000h		;9c9e
	ld de,0a523h		;9ca0
	call 09d37h		;9ca3
	inc a			;9ca6
	ld de,0a556h		;9ca7
	call 09d37h		;9caa
	inc a			;9cad
	ld de,0a597h		;9cae
	call 09d37h		;9cb1
	ld hl,09ce5h		;9cb4
	call 0ab10h		;9cb7
	halt			;9cba
	ret			;9cbb   ; fin de resto_de_una_musica

; ----------------------------------------------------------------------
; DATOS trozo_9CBC: Un trozo de programa que nadie ejecuta
;   0x9cbc..0x9ce4  (40 bytes)
DATA_trozo_9CBC:
	defb 021h,0d9h,09ch,07eh,0b7h,0c8h,0afh,077h,0f3h,03eh,000h,011h,000h,000h,0cdh,037h	; 9cbc  !..~...w.>.....7
	defb 09dh,03ch,0cdh,037h,09dh,03ch,0cdh,037h,09dh,0cdh,056h,09dh,0c9h,000h,08eh,00ch	; 9ccc  .<.7.<.7..V.....
	defb 08ch,000h,08eh,000h,08ch,002h,08ch,003h	; 9cdc  ........
