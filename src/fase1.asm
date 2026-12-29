; ==========================================================================
; LORNA - MSX (Topo Soft) - las fases 1 y 2
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01a00


; ======================================================================
; CODIGO 0x1a00..0x1a93  (147 bytes)
; ======================================================================


empieza:		; Lo que solo se hace una vez al leer la cinta
	call 0c3e6h		;1a00
	call 0c635h		;1a03
	di			;1a06   ; sin interrupciones mientras: puntos y colores
	ld sp,0fff0h		;1a07
	call ensenia_el_marcador		;1a0a   ; puntos y colores, con las repeticiones apretadas
	call prepara_los_dibujos		;1a0d   ; las figuras, con su direccion definitiva y vueltas del reves
	call 0c65ah		;1a10
	ld hl,0c6a9h		;1a13
	call 0c487h		;1a16
	call espera		;1a19   ; espera
	call espera		;1a1c   ; espera
	call espera		;1a1f   ; espera
	jp empieza_una_partida		;1a22   ; el letrero de la fase y las tres teclas de las vidas infinitas
prepara_los_dibujos:		; Las figuras, con su direccion definitiva y vueltas del reves
	ld hl,(038eah)		;1a25
	ld a,l			;1a28
	or h			;1a29
	ret nz			;1a2a   ; sale de prepara_los_dibujos si no es cero
	call tabla_de_bytes_girados		;1a2b   ; 256, en 0x2000
	ld hl,038e8h		;1a2e   ; la lista de figuras
	ld bc,03a00h		;1a31
	ld a,046h		;1a34
prepara_los_dibujos_1:
	inc hl			;1a36   ; HL al byte siguiente de la lista de figuras
	inc hl			;1a37   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;1a38   ; E, byte bajo de la lista de figuras
	inc hl			;1a39   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;1a3a   ; D, byte alto de la lista de figuras
	ex de,hl			;1a3b   ; HL pasa a DE: la lista de figuras
	add hl,bc			;1a3c   ; HL + mascara y puntos, dos bytes por casilla
	ex de,hl			;1a3d   ; HL pasa a DE, y al reves
	ld (hl),d			;1a3e   ; guarda mascara y puntos, dos bytes por casilla, byte alto en la lista de figuras
	dec hl			;1a3f   ; HL, al byte de antes de la lista de figuras
	ld (hl),e			;1a40   ; guarda mascara y puntos, dos bytes por casilla, byte bajo en la lista de figuras
	inc hl			;1a41   ; HL al byte siguiente, para la proxima
	inc hl			;1a42   ; HL al byte siguiente, para la proxima
	dec a			;1a43
	jr nz,prepara_los_dibujos_1		;1a44   ; no: atras, a 0x1A36
	ld hl,038e8h		;1a46   ; la lista de figuras
	ld b,046h		;1a49   ; 70 vueltas
prepara_los_dibujos_2:
	ld a,(hl)			;1a4b   ; lee la lista de figuras
	or a			;1a4c   ; la lista de figuras: es cero?
	jr z,prepara_los_dibujos_4		;1a4d   ; si: adelante, a 0x1A65: el byte de color del MSX
	push bc			;1a4f   ; guarda BC mientras llama a da_la_vuelta_a_una_figura
	ld b,(hl)			;1a50   ; B, de la lista de figuras
	inc hl			;1a51   ; HL al byte siguiente de la lista de figuras
	ld c,(hl)			;1a52   ; C, de la lista de figuras
	inc hl			;1a53   ; HL al byte siguiente de la lista de figuras
	ld e,(hl)			;1a54   ; E, byte bajo de la lista de figuras
	inc hl			;1a55   ; HL al byte siguiente de la lista de figuras
	ld d,(hl)			;1a56   ; D, byte alto de la lista de figuras
	inc hl			;1a57   ; HL al byte siguiente de la lista de figuras
	push hl			;1a58   ; guarda HL mientras llama a da_la_vuelta_a_una_figura
prepara_los_dibujos_3:
	push bc			;1a59   ; guarda BC mientras llama a da_la_vuelta_a_una_figura
	ld a,c			;1a5a   ; la lista de figuras, a A
	call da_la_vuelta_a_una_figura		;1a5b   ; con la tabla de bytes girados
	pop bc			;1a5e   ; BC otra vez, como en 0x1A59
	djnz prepara_los_dibujos_3		;1a5f   ; repite desde 0x1A59, B vueltas: con la tabla de bytes girados
	pop hl			;1a61   ; HL otra vez: el byte de color del MSX
	pop bc			;1a62   ; BC otra vez: el byte de color del MSX
	djnz prepara_los_dibujos_2		;1a63   ; repite desde 0x1A4B, 70 vueltas
prepara_los_dibujos_4:
	ld de,02100h		;1a65   ; el byte de color del MSX
	ld a,0e0h		;1a68
	call da_la_vuelta_a_una_figura		;1a6a   ; con la tabla de bytes girados
	ld de,02d00h		;1a6d   ; el byte de color del MSX
	ld a,0e0h		;1a70
da_la_vuelta_a_una_figura:		; Con la tabla de bytes girados
	ex af,af'			;1a72   ; guarda A en el otro juego: los dieciseis valores de medio byte, del reves
	ld a,(de)			;1a73   ; lee el byte de color del MSX
	bit 6,a		;1a74   ; bit 6 de A?
	ld hl,01a93h		;1a76   ; los dieciseis valores de medio byte, del reves
	jr nz,da_la_vuelta_a_una_figura_1		;1a79   ; no: adelante, a 0x1A7E
	ld hl,01a9bh		;1a7b   ; 0x1A9B: a lo que se suma
da_la_vuelta_a_una_figura_1:
	and 007h		;1a7e   ; A: solo los bits de 7
	ld c,a			;1a80
	ld b,000h		;1a81   ; B a cero: solo cuenta C
	add hl,bc			;1a83   ; 0x1A9B: a lo que se suma + BC
	ld c,(hl)			;1a84   ; C, de 0x1A9B: a lo que se suma
	ld a,(de)			;1a85   ; lee el byte de color del MSX
	bit 7,a		;1a86   ; bit 7 de A?
	jr z,da_la_vuelta_a_una_figura_2		;1a88   ; no: adelante, a 0x1A8B
	inc c			;1a8a   ; 0x1A9B: a lo que se suma + 1
da_la_vuelta_a_una_figura_2:
	ld a,c			;1a8b   ; 0x1A9B: a lo que se suma, a A
	ld (de),a			;1a8c   ; lo guarda en el byte de color del MSX
	inc de			;1a8d   ; DE al byte siguiente de el byte de color del MSX
	ex af,af'			;1a8e   ; recupera el A guardado
	dec a			;1a8f
	jr nz,da_la_vuelta_a_una_figura		;1a90   ; no: con la tabla de bytes girados
	ret			;1a92   ; fin de da_la_vuelta_a_una_figura

; ----------------------------------------------------------------------
; DATOS mitades_giradas: Los dieciseis valores de medio byte, del reves
;   0x1a93..0x1aa3  (16 bytes)
DATA_mitades_giradas:
	defb 010h,040h,060h,0d0h,020h,070h,0a0h,0e0h,010h,050h,090h,080h,020h,030h,0a0h,0f0h	; 1a93  .@`. p...P.. 0..

; ======================================================================
; CODIGO 0x1aa3..0x1b28  (133 bytes)
; ======================================================================


tabla_de_bytes_girados:		; 256, en 0x2000
	ld hl,02000h		;1aa3   ; los bytes girados
	ld b,000h		;1aa6   ; 0 vueltas
tabla_de_bytes_girados_1:
	ld a,000h		;1aa8
	bit 0,l		;1aaa   ; bit 0 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_2		;1aac   ; no: adelante, a 0x1AB0
	set 7,a		;1aae   ; pone el bit 7 de A
tabla_de_bytes_girados_2:
	bit 1,l		;1ab0   ; bit 1 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_3		;1ab2   ; no: adelante, a 0x1AB6
	set 6,a		;1ab4   ; pone el bit 6 de A
tabla_de_bytes_girados_3:
	bit 2,l		;1ab6   ; bit 2 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_4		;1ab8   ; no: adelante, a 0x1ABC
	set 5,a		;1aba   ; pone el bit 5 de A
tabla_de_bytes_girados_4:
	bit 3,l		;1abc   ; bit 3 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_5		;1abe   ; no: adelante, a 0x1AC2
	set 4,a		;1ac0   ; pone el bit 4 de A
tabla_de_bytes_girados_5:
	bit 4,l		;1ac2   ; bit 4 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_6		;1ac4   ; no: adelante, a 0x1AC8
	set 3,a		;1ac6   ; pone el bit 3 de A
tabla_de_bytes_girados_6:
	bit 5,l		;1ac8   ; bit 5 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_7		;1aca   ; no: adelante, a 0x1ACE
	set 2,a		;1acc   ; pone el bit 2 de A
tabla_de_bytes_girados_7:
	bit 6,l		;1ace   ; bit 6 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_8		;1ad0   ; no: adelante, a 0x1AD4
	set 1,a		;1ad2   ; pone el bit 1 de A
tabla_de_bytes_girados_8:
	bit 7,l		;1ad4   ; bit 7 de los bytes girados, byte bajo?
	jr z,tabla_de_bytes_girados_9		;1ad6   ; no: adelante, a 0x1ADA
	set 0,a		;1ad8   ; pone el bit 0 de A
tabla_de_bytes_girados_9:
	ld (hl),a			;1ada   ; lo guarda en los bytes girados
	inc l			;1adb   ; los bytes girados, byte bajo + 1
	djnz tabla_de_bytes_girados_1		;1adc   ; repite desde 0x1AA8, 256 vueltas
	ret			;1ade   ; fin de tabla_de_bytes_girados
ensenia_el_marcador:		; Puntos y colores, con las repeticiones apretadas
	di			;1adf   ; sin interrupciones mientras: puntos y colores
	ld hl,00000h		;1ae0
	call 0c453h		;1ae3
	ld hl,01b28h		;1ae6   ; puntos y colores, con cuenta los que se repiten
ensenia_el_marcador_1:
	ld a,(hl)			;1ae9   ; lee puntos y colores, con cuenta los que se repiten
	cp 009h		;1aea   ; puntos y colores, con cuenta los que se repiten: 9?
	jr z,ensenia_el_marcador_2		;1aec   ; si: adelante, a 0x1AF3
	out (098h),a		;1aee   ; a la VRAM
	inc hl			;1af0   ; HL al byte siguiente de puntos y colores
	jr ensenia_el_marcador_1		;1af1   ; atras, a 0x1AE9: a la VRAM
ensenia_el_marcador_2:
	inc hl			;1af3   ; HL al byte siguiente de puntos y colores
	ld a,(hl)			;1af4   ; lee puntos y colores, con cuenta los que se repiten
	inc hl			;1af5   ; HL al byte siguiente de puntos y colores
	or a			;1af6   ; puntos y colores, con cuenta los que se repiten: es cero?
	jr z,ensenia_el_marcador_4		;1af7   ; si: adelante, a 0x1B03: los bytes girados
	ld b,a			;1af9   ; puntos y colores, con cuenta los que se repiten, a B
	ld a,(hl)			;1afa   ; lee puntos y colores, con cuenta los que se repiten
	inc hl			;1afb   ; HL al byte siguiente de puntos y colores
ensenia_el_marcador_3:
	out (098h),a		;1afc   ; a la VRAM
	nop			;1afe
	djnz ensenia_el_marcador_3		;1aff   ; repite desde 0x1AFC, B vueltas: a la VRAM
	jr ensenia_el_marcador_1		;1b01   ; atras, a 0x1AE9: a la VRAM
ensenia_el_marcador_4:
	push hl			;1b03   ; guarda HL: hace falta para otra cosa (los bytes girados)
	ld hl,02000h		;1b04   ; los bytes girados
	call 0c453h		;1b07
	pop hl			;1b0a   ; HL otra vez, como en 0x1B03
ensenia_el_marcador_5:
	ld a,(hl)			;1b0b   ; lee el byte que toca
	inc hl			;1b0c   ; HL al byte siguiente, para la proxima
	cp 009h		;1b0d   ; 9?
	jr z,ensenia_el_marcador_6		;1b0f   ; si: adelante, a 0x1B15
	ld c,001h		;1b11
	jr ensenia_el_marcador_7		;1b13   ; adelante, a 0x1B1C: 8 vueltas
ensenia_el_marcador_6:
	ld a,(hl)			;1b15   ; lee el byte que toca
	inc hl			;1b16   ; HL al byte siguiente, para la proxima
	or a			;1b17   ; A es cero?
	ret z			;1b18   ; sale de ensenia_el_marcador si es cero
	ld c,a			;1b19
	ld a,(hl)			;1b1a   ; lee el byte que toca
	inc hl			;1b1b   ; HL al byte siguiente, para la proxima
ensenia_el_marcador_7:
	ld b,008h		;1b1c   ; 8 vueltas
ensenia_el_marcador_8:
	out (098h),a		;1b1e   ; a la VRAM
	nop			;1b20
	djnz ensenia_el_marcador_8		;1b21   ; repite desde 0x1B1E, 8 vueltas: a la VRAM
	dec c			;1b23
	jr nz,ensenia_el_marcador_7		;1b24   ; no: atras, a 0x1B1C: 8 vueltas
	jr ensenia_el_marcador_5		;1b26   ; atras, a 0x1B0B

; ----------------------------------------------------------------------
; DATOS marcador_apretado: Puntos y colores, con cuenta los que se repiten;
;   luego es bufer
;   0x1b28..0x2100  (1496 bytes)
DATA_marcador_apretado:
	defb 009h,0ffh,000h,009h,0ffh,000h,009h,0c2h,000h,0ffh,081h,009h,008h,0bdh,0bfh,080h	; 1b28  ................
	defb 0ffh,009h,036h,000h,004h,00ch,014h,024h,054h,0b4h,074h,0f4h,004h,0fch,009h,033h	; 1b38  ..6....$T.t....3
	defb 000h,007h,018h,027h,05fh,05fh,0bfh,0bfh,0bfh,05fh,05fh,027h,018h,007h,009h,033h	; 1b48  ...'__...__'...3
	defb 000h,0c0h,030h,0c8h,0f4h,0f4h,0fah,0fah,0fah,0f4h,0f4h,0c8h,030h,0c0h,009h,033h	; 1b58  ..0.........0..3
	defb 000h,0ffh,080h,009h,009h,0bdh,080h,0ffh,009h,033h,000h,0fch,004h,009h,004h,0f4h	; 1b68  .........3......
	defb 004h,07ch,0a0h,0d0h,0e8h,004h,0fch,009h,033h,000h,0ffh,080h,0beh,0bfh,0bfh,0bfh	; 1b78  .|......3.......
	defb 09fh,0aeh,0b6h,0bah,0bch,080h,0ffh,009h,033h,000h,0fch,004h,0f4h,074h,0b4h,0d4h	; 1b88  ........3....t..
	defb 0e4h,0f0h,0f4h,0f4h,0f4h,004h,0fch,009h,033h,000h,003h,004h,005h,00bh,00bh,017h	; 1b98  ........3.......
	defb 017h,02bh,02dh,05eh,05fh,080h,0ffh,009h,033h,000h,080h,040h,040h,0a0h,0a0h,0d0h	; 1ba8  .+-^_...3..@@...
	defb 0d0h,0e8h,0e8h,0f4h,074h,002h,0feh,009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h	; 1bb8  ....t...........
	defb 009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h	; 1bc8  ................
	defb 0ffh,000h,009h,0ffh,000h,009h,0ffh,000h,009h,022h,000h,001h,03ch,047h,007h,003h	; 1bd8  ........."..<G..
	defb 000h,001h,007h,000h,000h,000h,003h,002h,007h,00eh,008h,008h,008h,004h,000h,000h	; 1be8  ................
	defb 000h,006h,009h,01eh,000h,001h,035h,016h,00bh,003h,000h,000h,000h,003h,008h,000h	; 1bf8  ......5.........
	defb 011h,09fh,07dh,0f6h,08dh,0fah,017h,0c7h,07fh,09bh,08fh,0f7h,0ffh,0abh,003h,000h	; 1c08  ..}.............
	defb 03ch,066h,042h,042h,042h,0e7h,0e7h,0e7h,07eh,03ch,009h,01ch,000h,080h,061h,0dfh	; 1c18  <fBBB...~<....a.
	defb 0f9h,0f6h,063h,00fh,098h,070h,031h,0d7h,0ffh,07fh,08ah,001h,0ebh,05fh,0ffh,0ffh	; 1c28  ..c..p1......_..
	defb 0feh,0ffh,0fah,05dh,0ffh,0ffh,0bah,055h,00ah,007h,003h,018h,00bh,064h,009h,01fh	; 1c38  ...]...U.....d..
	defb 000h,00fh,0ffh,0cfh,09fh,07fh,0ffh,09fh,017h,07dh,0feh,0ffh,0ffh,0ffh,0bfh,057h	; 1c48  .........}.....W
	defb 0abh,0f7h,0ffh,07fh,0eah,0c5h,0aah,055h,0aah,0ddh,0bah,070h,0cah,091h,02eh,000h	; 1c58  .......U...p....
	defb 040h,003h,009h,020h,000h,0f0h,0f8h,0beh,0dfh,0feh,0ffh,0ffh,0ffh,0bfh,0f5h,0aah	; 1c68  @.. ............
	defb 0cdh,0fah,0fdh,0afh,045h,088h,054h,0aah,054h,0e8h,051h,0a0h,040h,038h,04ch,011h	; 1c78  ....E.T.T.Q.@8L.
	defb 0c3h,083h,037h,067h,0c7h,007h,007h,002h,001h,009h,01bh,000h,003h,007h,00fh,01bh	; 1c88  ..7g............
	defb 077h,0f6h,0fch,0f9h,0f1h,0e1h,0d0h,0a0h,000h,0b0h,0f5h,0a8h,040h,021h,061h,063h	; 1c98  w...........@!ac
	defb 0e7h,08fh,08fh,01fh,03fh,07eh,0deh,0feh,0feh,07ch,0fch,0f8h,0f8h,0f0h,0e0h,080h	; 1ca8  ....?~...|......
	defb 009h,01ah,000h,001h,07fh,009h,004h,0ffh,08dh,036h,067h,063h,02fh,0efh,0f7h,0f3h	; 1cb8  .........6gc/...
	defb 0f5h,0b7h,077h,0e3h,0c3h,0d1h,0c8h,080h,095h,02bh,027h,02fh,027h,027h,057h,01bh	; 1cc8  ..w......+'/''W.
	defb 053h,039h,07ch,076h,03fh,03ah,01dh,007h,009h,01ah,000h,01dh,0feh,0efh,0f3h,0ffh	; 1cd8  S9|v?:..........
	defb 0ffh,0e6h,0f2h,08dh,027h,087h,083h,0f3h,0feh,0ffh,0ffh,0f9h,0e6h,0c0h,0e4h,0f8h	; 1ce8  ....'...........
	defb 003h,003h,0ebh,0f7h,0abh,0c1h,0e1h,0f0h,0f8h,0f4h,0f0h,0e4h,008h,0d8h,0f0h,0c1h	; 1cf8  ................
	defb 009h,01ch,000h,0e0h,048h,0d0h,0d8h,0e8h,0ech,07dh,05ah,0e8h,0f9h,0e0h,080h,028h	; 1d08  ....H....}Z....(
	defb 000h,080h,00fh,01fh,04fh,02dh,091h,0c8h,0e7h,0f3h,0fdh,0f9h,0f9h,0fbh,0f3h,027h	; 1d18  ....O-.........'
	defb 045h,00ah,000h,001h,05fh,0bfh,07fh,0bfh,005h,009h,019h,000h,001h,009h,005h,002h	; 1d28  E..._...........
	defb 001h,000h,080h,080h,009h,007h,000h,0c0h,0e0h,0e0h,0f0h,0f8h,03ch,0ceh,0e1h,0f0h	; 1d38  ............<...
	defb 0f5h,052h,097h,0ebh,017h,02fh,05fh,009h,005h,0ffh,075h,002h,009h,018h,000h,0ffh	; 1d48  .R.../_...u.....
	defb 000h,0ffh,0ffh,0ffh,000h,0ffh,009h,00fh,000h,001h,003h,007h,0a7h,079h,07eh,0bfh	; 1d58  .............y~.
	defb 0dfh,0efh,0ffh,0ffh,0ffh,0feh,0f2h,0f6h,0feh,0f0h,07ch,009h,018h,000h,0ffh,000h	; 1d68  ..........|.....
	defb 0ffh,0ffh,0ffh,000h,0ffh,009h,008h,000h,001h,00eh,01eh,023h,060h,086h,03fh,0f9h	; 1d78  ...........#`.?.
	defb 0ffh,0f7h,0a7h,04fh,09fh,05fh,09fh,03fh,03fh,03fh,07fh,009h,004h,0ffh,07fh,03eh	; 1d88  ...O._.???.....>
	defb 009h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,009h,008h,000h,0d8h,08ch,0e6h	; 1d98  ................
	defb 03dh,084h,099h,04fh,087h,009h,005h,0ffh,0fdh,0a2h,050h,0feh,009h,006h,0ffh,0cfh	; 1da8  =..O......P.....
	defb 01eh,009h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,009h,00bh,000h,0f0h,07eh	; 1db8  ...............~
	defb 009h,005h,0ffh,0bfh,07fh,0feh,0f5h,0a0h,000h,08ah,055h,00fh,08fh,0cfh,0cfh,08fh	; 1dc8  ..........U.....
	defb 085h,02ah,009h,018h,000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh,009h,00eh,000h,080h	; 1dd8  .*..............
	defb 0c0h,0c0h,0c0h,088h,014h,002h,06dh,094h,000h,000h,01fh,03fh,09fh,09ah,0d9h,082h	; 1de8  ......m....?....
	defb 000h,080h,009h,018h,000h,0ffh,009h,005h,000h,0ffh,009h,00dh,000h,001h,003h,001h	; 1df8  ................
	defb 009h,004h,000h,00eh,045h,00bh,017h,0fah,0f4h,0b9h,055h,020h,040h,007h,07fh,010h	; 1e08  ....E.....U @...
	defb 009h,018h,000h,0ffh,009h,005h,000h,0ffh,009h,015h,000h,051h,0aah,075h,03fh,07fh	; 1e18  ...........Q.u?.
	defb 02ah,055h,00ah,090h,0e8h,0e0h,009h,019h,000h,0ffh,009h,005h,000h,0ffh,009h,015h	; 1e28  *U..............
	defb 000h,040h,0b4h,07ah,0b8h,05dh,088h,044h,08ah,05ch,008h,010h,009h,01ah,000h,009h	; 1e38  .@.z.].D.\......
	defb 005h,080h,009h,016h,000h,001h,007h,061h,03bh,03dh,0bfh,017h,013h,001h,080h,009h	; 1e48  .......a;=......
	defb 017h,000h,002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h,050h,058h,02ch,017h	; 1e58  ...........8PX,.
	defb 00bh,004h,003h,009h,00dh,000h,00ah,041h,0f8h,0fch,0fch,0fdh,0fch,0f8h,0f2h,044h	; 1e68  .......A.......D
	defb 000h,005h,009h,015h,000h,0f0h,044h,0fch,00ch,074h,014h,009h,005h,004h,00ch,008h	; 1e78  ......D..t......
	defb 018h,030h,0e0h,040h,009h,00eh,000h,082h,0edh,0e5h,050h,073h,079h,07ah,070h,0aah	; 1e88  .0.@......Psyzp.
	defb 010h,0a0h,040h,009h,016h,000h,002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h	; 1e98  ..@............8
	defb 050h,058h,02ch,017h,00bh,004h,003h,009h,00ch,000h,00fh,0c4h,041h,00ah,05dh,0b8h	; 1ea8  PX,.........A.].
	defb 0d1h,080h,032h,009h,019h,000h,0f0h,044h,0fch,00ch,074h,014h,009h,005h,004h,00ch	; 1eb8  ..2....D..t.....
	defb 008h,018h,030h,0e0h,040h,009h,00eh,000h,040h,0f8h,0fah,05fh,0aah,0d5h,02eh,01dh	; 1ec8  ..0.@...@.._....
	defb 001h,001h,00ah,009h,017h,000h,002h,003h,003h,003h,002h,006h,006h,006h,00ch,038h	; 1ed8  ...............8
	defb 050h,058h,02ch,017h,00bh,004h,003h,009h,00fh,000h,080h,040h,0e0h,060h,068h,060h	; 1ee8  PX,........@.`h`
	defb 0e8h,050h,020h,080h,009h,015h,000h,0f0h,044h,0fch,00ch,074h,014h,009h,005h,004h	; 1ef8  .P .....D..t....
	defb 00ch,008h,018h,030h,0e0h,040h,009h,047h,000h,002h,003h,002h,009h,075h,000h,001h	; 1f08  ...0.@.G.....u..
	defb 003h,000h,004h,006h,000h,003h,002h,002h,001h,003h,002h,001h,009h,005h,000h,003h	; 1f18  ................
	defb 003h,000h,009h,005h,003h,005h,00fh,009h,019h,000h,001h,003h,002h,003h,001h,000h	; 1f28  ................
	defb 000h,038h,073h,02fh,00fh,087h,001h,00fh,004h,081h,000h,001h,004h,00dh,006h,002h	; 1f38  .8s/............
	defb 000h,01ch,038h,078h,070h,0e0h,0c0h,009h,004h,000h,080h,000h,000h,080h,000h,080h	; 1f48  ..8xp...........
	defb 009h,019h,000h,0c0h,0e0h,0a0h,0e0h,0c0h,080h,000h,08eh,0e7h,07ah,0f8h,0f1h,0c0h	; 1f58  ............z...
	defb 0f8h,010h,0c1h,000h,0c0h,010h,0d8h,010h,0a0h,008h,01ch,01ch,00ch,00ch,00eh,004h	; 1f68  ................
	defb 001h,003h,000h,000h,001h,009h,004h,000h,001h,009h,024h,000h,080h,0c0h,000h,010h	; 1f78  ..........$.....
	defb 070h,000h,030h,020h,000h,060h,0a0h,080h,009h,009h,000h,080h,0c0h,0c0h,040h,020h	; 1f88  p.0 .`........@ 
	defb 0e0h,0f0h,009h,040h,000h,009h,000h,009h,050h,011h,041h,041h,009h,006h,011h,0f1h	; 1f98  ...@....P.AA....
	defb 071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h	; 1fa8  q....q....q....q
	defb 009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h	; 1fb8  ....q....q....q.
	defb 006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h,011h,0f1h,071h,009h,006h	; 1fc8  ...q....q....q..
	defb 011h,041h,041h,009h,0ffh,011h,009h,05ah,011h,009h,005h,0f1h,011h,011h,011h,0a1h	; 1fd8  .AA....Z........
	defb 0f1h,0a1h,0f1h,0c1h,011h,011h,011h,009h,005h,0a1h,011h,011h,011h,009h,005h,0a1h	; 1fe8  ................
	defb 011h,011h,011h,009h,004h,0a1h,0f1h,011h,011h,011h,0a1h,0a1h,0f1h,0f1h,0f1h,011h	; 1ff8  ................
	defb 011h,011h,0a1h,0f1h,0f1h,0f1h,0e1h,011h,011h,011h,0a1h,009h,004h,0f1h,011h,011h	; 2008  ................
	defb 011h,0a1h,0f1h,0f1h,0f1h,0e1h,011h,011h,011h,0f1h,0e1h,0f1h,0e1h,0e1h,011h,011h	; 2018  ................
	defb 011h,0f1h,0e1h,0f1h,0e1h,0e1h,011h,011h,011h,0f1h,0e1h,0f1h,0f1h,0f1h,011h,011h	; 2028  ................
	defb 011h,0f1h,0e1h,0f1h,0f1h,0f1h,011h,011h,0f1h,0f1h,0e1h,0f1h,0f1h,071h,011h,011h	; 2038  .............q..
	defb 0f1h,0f1h,0e1h,0e1h,0e1h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h,071h,071h,011h,011h	; 2048  .....q......qq..
	defb 0f1h,0f1h,0e1h,0e1h,071h,071h,011h,011h,0f1h,0f1h,0e1h,0e1h,071h,071h,011h,011h	; 2058  ....qq......qq..
	defb 009h,004h,0e1h,0f1h,0e1h,011h,011h,071h,071h,071h,0e1h,0f1h,0e1h,011h,011h,071h	; 2068  .......qqq.....q
	defb 071h,071h,0e1h,071h,071h,011h,011h,071h,071h,071h,0e1h,071h,071h,011h,011h,071h	; 2078  qq.qq..qqq.qq..q
	defb 071h,071h,0e1h,071h,071h,011h,011h,071h,071h,071h,0e1h,071h,071h,011h,011h,071h	; 2088  qq.qq..qqq.qq..q
	defb 071h,071h,0e1h,0f1h,0f1h,011h,011h,009h,004h,0e1h,0f1h,0f1h,011h,011h,0f1h,0f1h	; 2098  qq..............
	defb 009h,004h,0a1h,011h,011h,0f1h,009h,005h,041h,011h,011h,0f1h,009h,005h,041h,011h	; 20a8  ........A.....A.
	defb 011h,0f1h,009h,005h,041h,011h,011h,0f1h,009h,005h,041h,011h,011h,0f1h,0f1h,0a1h	; 20b8  ....A.....A.....
	defb 0a1h,0f1h,0f1h,009h,000h,000h,000h,000h,000h,000h,011h,010h,0ffh,000h,0ffh,000h	; 20c8  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0feh,000h,0ffh,000h	; 20d8  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 20e8  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 20f8  ........

; ----------------------------------------------------------------------
; DATOS colores_de_las_letras_fase_1: El byte de color del MSX
;   0x2100..0x21e0  (224 bytes)
DATA_colores_de_las_letras_fase_1:
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 2100  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,004h,004h,044h,007h,007h,007h,007h,007h,007h,007h,007h,004h	; 2110  DDDD..D.........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,046h,046h,046h,046h,046h,046h,046h,046h	; 2120  ........FFFFFFFF
	defb 046h,046h,046h,046h,006h,006h,006h,006h,006h,006h,006h,006h,004h,004h,004h,044h	; 2130  FFFF...........D
	defb 004h,004h,004h,044h,007h,047h,004h,007h,047h,004h,007h,047h,004h,007h,047h,004h	; 2140  ...D.G..G..G..G.
	defb 007h,047h,004h,007h,047h,004h,007h,007h,047h,047h,007h,047h,047h,047h,046h,046h	; 2150  .G..G...GG.GGGFF
	defb 046h,046h,044h,044h,007h,047h,007h,047h,007h,047h,007h,047h,047h,007h,047h,007h	; 2160  FFDD.G.G.G.GG.G.
	defb 007h,047h,006h,007h,047h,047h,006h,007h,007h,047h,047h,004h,004h,004h,004h,004h	; 2170  .G..GG...GG.....
	defb 004h,047h,004h,047h,004h,047h,004h,047h,047h,047h,047h,047h,004h,047h,004h,004h	; 2180  .G.G.G.GGGGG.G..
	defb 006h,004h,006h,006h,006h,006h,006h,006h,046h,046h,046h,046h,044h,044h,004h,004h	; 2190  ........FFFFDD..
	defb 004h,004h,004h,004h,004h,046h,046h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 21a0  .....FF.........
	defb 006h,046h,006h,006h,007h,007h,007h,047h,007h,047h,007h,047h,007h,047h,007h,047h	; 21b0  .F.....G.G.G.G.G
	defb 007h,047h,007h,007h,047h,047h,046h,007h,047h,047h,047h,046h,007h,007h,007h,047h	; 21c0  .G..GGF.GGGF...G
	defb 047h,047h,047h,007h,047h,047h,047h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21d0  GGG.GGG.........

; ----------------------------------------------------------------------
; DATOS letras_fase_1: 216, de ocho bytes
;   0x21e0..0x28a0  (1728 bytes)
DATA_letras_fase_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,055h,0fbh,0d5h,0a3h,0c7h,08bh,0d7h,08fh	; 21e0  ........U.......
	defb 0efh,0ddh,0fbh,0dfh,0bbh,0bfh,0b3h,031h,0aeh,0fbh,0b5h,0dah,0afh,056h,0afh,0c6h	; 21f0  .......1.....V..
	defb 0b1h,0dah,073h,0beh,075h,0f2h,035h,06ah,017h,02eh,05ch,079h,031h,003h,007h,00dh	; 2200  ..s.u.5j..\y1...
	defb 039h,031h,099h,091h,0b9h,0b0h,061h,070h,0aeh,0cch,0a8h,0c0h,0a0h,0c0h,0a0h,0c0h	; 2210  91....ap........
	defb 038h,03ch,014h,00ch,014h,00ch,01ch,028h,017h,00bh,017h,00bh,017h,00dh,017h,00bh	; 2220  8<.....(........
	defb 061h,032h,039h,010h,039h,030h,021h,072h,080h,0c0h,0a0h,0c0h,060h,0c0h,0e0h,0c0h	; 2230  a29.90!r....`...
	defb 018h,018h,030h,030h,030h,060h,040h,000h,017h,00bh,007h,00bh,006h,00ah,00eh,006h	; 2240  ..000`@.........
	defb 063h,041h,062h,053h,061h,030h,020h,030h,000h,0c0h,020h,090h,0e0h,040h,0e0h,0d0h	; 2250  cAbSa0 0.. ..@..
	defb 00bh,016h,00ch,01ch,00ch,016h,00ch,018h,038h,030h,018h,00ch,008h,010h,018h,020h	; 2260  ........80..... 
	defb 0e0h,070h,060h,060h,040h,060h,020h,010h,038h,030h,030h,038h,058h,070h,038h,038h	; 2270  .p``@` .8008Xp88
	defb 000h,001h,000h,001h,000h,001h,002h,001h,080h,080h,080h,080h,080h,080h,080h,080h	; 2280  ................
	defb 020h,030h,018h,018h,00ch,004h,004h,004h,00ah,009h,00ah,009h,002h,011h,000h,011h	; 2290   0..............
	defb 080h,080h,080h,080h,0c0h,040h,0c0h,040h,000h,000h,000h,000h,000h,000h,001h,001h	; 22a0  .....@.@........
	defb 000h,020h,048h,004h,08ah,004h,002h,021h,0a0h,060h,0a0h,060h,030h,050h,030h,018h	; 22b0  . H....!.`.`0P0.
	defb 000h,002h,000h,004h,004h,000h,008h,010h,012h,021h,010h,028h,044h,028h,044h,0a2h	; 22c0  .........!.(D(D.
	defb 0a8h,014h,084h,042h,052h,021h,021h,041h,000h,000h,0c0h,020h,000h,000h,000h,040h	; 22d0  ...BR!!A... ...@
	defb 000h,010h,000h,004h,080h,040h,092h,000h,008h,000h,080h,001h,000h,020h,009h,000h	; 22e0  .....@....... ..
	defb 000h,000h,000h,004h,000h,020h,004h,049h,008h,000h,000h,000h,020h,000h,000h,010h	; 22f0  ..... .I.... ...
	defb 024h,049h,022h,055h,0aah,055h,0aah,055h,04ah,014h,0aah,055h,0aah,055h,0aah,055h	; 2300  $I"U.U.UJ..U.U.U
	defb 021h,054h,0aah,055h,0aah,054h,0aah,055h,020h,054h,0aah,055h,0aah,055h,0aah,055h	; 2310  !T.U.T.U T.U.U.U
	defb 02ah,055h,0aah,055h,0aah,055h,03ah,054h,0aah,055h,08ah,014h,0aah,0d5h,02bh,01dh	; 2320  *U.U.U:T.U....+.
	defb 0aah,054h,0aah,055h,03eh,0fdh,0eah,07fh,08ah,055h,0aah,051h,0a6h,07fh,0bbh,054h	; 2330  .T.U>....U.Q...T
	defb 0aah,055h,0aah,055h,0afh,05fh,0afh,056h,0abh,055h,0beh,0ffh,0f8h,053h,0abh,0d5h	; 2340  .U.U._.V.U...S..
	defb 0aeh,0d5h,0ebh,0ddh,06fh,0b7h,0afh,057h,0abh,055h,0fah,0d5h,0aeh,0d7h,0aeh,0d5h	; 2350  ....o..W.U......
	defb 0adh,065h,099h,04ah,0a0h,051h,0bfh,0e8h,0efh,0ddh,0aah,055h,0eah,055h,0afh,0feh	; 2360  .e.J.Q.....U.U..
	defb 0ebh,0f5h,0abh,05dh,0eah,0f5h,0ebh,0ffh,0fah,0f5h,0eeh,05dh,0aah,055h,0fah,01fh	; 2370  ...].......].U..
	defb 047h,03fh,0f6h,0fdh,0fah,0f5h,0feh,0dch,05fh,00bh,050h,02fh,057h,02fh,01bh,02fh	; 2380  G?......_.P/W/./
	defb 0a8h,002h,055h,0feh,0fbh,0feh,0ffh,0fah,003h,014h,00fh,017h,00bh,097h,00bh,006h	; 2390  ..U.............
	defb 05ah,05ch,068h,0ach,0b0h,014h,000h,000h,015h,005h,016h,004h,008h,000h,000h,000h	; 23a0  Z\h.............
	defb 0ech,0aeh,0ech,04ah,040h,000h,000h,000h,08ah,002h,002h,004h,000h,000h,000h,000h	; 23b0  ...J@...........
	defb 014h,0aeh,07fh,0d4h,06ah,095h,05ah,024h,04ah,0a4h,00ah,04dh,0b3h,048h,00ah,060h	; 23c0  ....j.Z$J..M.H.`
	defb 002h,015h,0aah,055h,0e2h,074h,04ah,051h,022h,054h,0aah,0d4h,0a8h,0d4h,028h,010h	; 23d0  ...U.tJQ"T....(.
	defb 081h,010h,002h,040h,000h,008h,000h,000h,0a0h,004h,002h,000h,008h,000h,000h,008h	; 23e0  ...@............
	defb 0a8h,004h,002h,010h,080h,040h,020h,040h,0a8h,014h,018h,01ch,014h,01ch,014h,01ch	; 23f0  .....@ @........
	defb 000h,000h,000h,000h,000h,002h,000h,002h,020h,020h,020h,0a0h,060h,0e0h,060h,0e0h	; 2400  ........   .`.`.
	defb 00ch,00ch,018h,008h,018h,018h,018h,008h,001h,002h,001h,002h,011h,012h,011h,012h	; 2410  ................
	defb 060h,0e0h,060h,0e0h,060h,0e0h,060h,0e0h,008h,008h,000h,000h,008h,000h,008h,000h	; 2420  `.`.`.`.........
	defb 011h,012h,011h,012h,011h,012h,011h,012h,060h,0e0h,060h,0e0h,060h,0e0h,060h,0e0h	; 2430  ........`.`.`.`.
	defb 000h,008h,008h,00ch,00ch,00ch,008h,008h,011h,012h,011h,012h,009h,008h,010h,012h	; 2440  ................
	defb 060h,0e0h,060h,0e0h,060h,0e0h,060h,060h,000h,008h,000h,000h,008h,000h,008h,008h	; 2450  `.`.`.``........
	defb 011h,012h,011h,012h,011h,012h,009h,008h,060h,0e0h,060h,0e0h,060h,0e0h,060h,0e0h	; 2460  ........`.`.`.`.
	defb 008h,008h,008h,008h,000h,008h,000h,008h,010h,012h,011h,022h,025h,042h,045h,042h	; 2470  ..........."%BEB
	defb 060h,060h,020h,0b0h,070h,0b0h,078h,098h,002h,014h,002h,008h,021h,010h,004h,040h	; 2480  `` .p.x.....!..@
	defb 000h,000h,000h,008h,000h,001h,001h,002h,081h,088h,094h,08bh,095h,00ah,011h,02ah	; 2490  ...............*
	defb 07ch,0beh,06fh,075h,0dah,0c5h,062h,0e1h,000h,000h,000h,080h,0c0h,040h,0a0h,070h	; 24a0  |.ou..b......@.p
	defb 08ch,010h,011h,020h,041h,042h,085h,082h,059h,039h,068h,0a8h,048h,050h,091h,091h	; 24b0  ... AB..Y9h.HP..
	defb 070h,0b0h,0f0h,0b8h,058h,0bch,05eh,02ah,0b8h,05ch,0ach,054h,02eh,056h,02bh,01dh	; 24c0  p...X.^*.\.T.V+.
	defb 02ah,055h,02ah,055h,0aah,055h,03ah,054h,0aah,055h,08ah,014h,0aah,0d5h,02bh,01dh	; 24d0  *U*U.U:T.U....+.
	defb 0aah,054h,0aah,055h,03eh,0fdh,0eah,07fh,08ah,055h,0aah,051h,0a6h,07fh,0bbh,054h	; 24e0  .T.U>....U.Q...T
	defb 01dh,00eh,01dh,00ah,01ch,00ah,01ch,02ah,050h,0a0h,050h,048h,028h,024h,004h,000h	; 24f0  .......*P.PH($..
	defb 000h,000h,004h,002h,017h,00fh,037h,06bh,000h,0a0h,030h,0b0h,0f0h,0f0h,0f0h,0f0h	; 2500  ......7k..0.....
	defb 067h,073h,037h,01bh,00ch,007h,011h,006h,0f0h,0f0h,0f0h,0f0h,0f0h,090h,0f8h,018h	; 2510  gs7.............
	defb 017h,003h,017h,003h,017h,00fh,037h,06bh,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 2520  ......7k........
	defb 017h,003h,015h,023h,067h,063h,067h,06fh,0e8h,0f1h,0f3h,0f6h,0fdh,0eah,0fch,0d8h	; 2530  ...#gcgo........
	defb 075h,0e8h,050h,080h,000h,000h,000h,000h,037h,01ah,00fh,024h,013h,02fh,007h,02fh	; 2540  u.P.....7..$././
	defb 030h,0e0h,090h,070h,0f0h,0f0h,0f0h,0f0h,000h,000h,001h,002h,000h,002h,024h,000h	; 2550  0..p..........$.
	defb 04fh,09fh,03fh,03bh,03dh,01dh,041h,02ah,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,078h,0fch	; 2560  O.?;=.A*......x.
	defb 000h,080h,000h,000h,010h,000h,000h,000h,004h,088h,000h,048h,080h,049h,091h,00bh	; 2570  ...........H.I..
	defb 057h,0bfh,07fh,08eh,005h,06eh,0ffh,0ffh,0fch,0fch,04eh,09fh,03fh,0afh,01bh,0afh	; 2580  W....n....N.?...
	defb 088h,000h,012h,085h,0cah,0e5h,0e2h,0f0h,092h,021h,047h,08eh,00dh,01dh,039h,0b9h	; 2590  .........!G...9.
	defb 07fh,03bh,077h,0f5h,076h,033h,0f0h,0e3h,0d5h,0cbh,0c5h,0e2h,0e5h,0e2h,0f1h,0f2h	; 25a0  .;w.v3..........
	defb 0f0h,078h,0f8h,0f8h,0bch,0fch,07eh,0deh,014h,0aeh,07fh,0d4h,06ah,095h,05ah,024h	; 25b0  .x....~.....j.Z$
	defb 04ah,0a4h,00ah,04dh,0b3h,048h,00ah,060h,014h,0aeh,07fh,0d4h,06ah,095h,05ah,024h	; 25c0  J..M.H.`....j.Z$
	defb 004h,020h,081h,000h,000h,000h,010h,000h,015h,02ah,014h,00ah,015h,00ah,004h,00ah	; 25d0  . .......*......
	defb 081h,010h,00ah,040h,000h,008h,000h,000h,002h,006h,002h,004h,002h,006h,006h,007h	; 25e0  ...@............
	defb 005h,00ah,004h,00ah,004h,00ah,006h,00ah,002h,005h,07bh,0cdh,084h,0c2h,076h,032h	; 25f0  ..........{...v2
	defb 004h,00ah,014h,008h,014h,008h,014h,008h,006h,002h,006h,006h,00ch,00eh,01ch,01ch	; 2600  ................
	defb 014h,008h,014h,008h,01ch,008h,014h,008h,000h,000h,000h,001h,00fh,03fh,07ah,0f4h	; 2610  .............?z.
	defb 038h,070h,0f8h,0d0h,0a0h,040h,000h,000h,000h,000h,000h,000h,015h,07fh,0fdh,0a2h	; 2620  8p...@..........
	defb 001h,003h,016h,0aeh,078h,0f0h,000h,000h,0a0h,0c0h,080h,000h,000h,000h,000h,000h	; 2630  ....x...........
	defb 014h,00ch,014h,00ch,014h,008h,010h,008h,000h,000h,000h,000h,000h,000h,003h,01eh	; 2640  ................
	defb 014h,028h,050h,028h,018h,028h,010h,038h,000h,000h,002h,000h,000h,000h,000h,000h	; 2650  .(P(.(.8........
	defb 000h,010h,000h,004h,080h,040h,092h,000h,00ah,010h,048h,012h,028h,095h,028h,054h	; 2660  .....@....H.(.(T
	defb 000h,000h,000h,004h,000h,020h,004h,049h,008h,000h,000h,000h,020h,000h,000h,010h	; 2670  ..... .I.... ...
	defb 024h,049h,022h,055h,0aah,055h,0aah,055h,04ah,014h,0aah,055h,0aah,055h,0aah,055h	; 2680  $I"U.U.UJ..U.U.U
	defb 021h,054h,0aah,055h,0aah,054h,0aah,055h,020h,054h,0aah,055h,0aah,055h,0aah,055h	; 2690  !T.U.T.U T.U.U.U
	defb 02ah,055h,0aah,055h,0aah,055h,03ah,054h,0aah,055h,08ah,014h,0aah,0d5h,02bh,01dh	; 26a0  *U.U.U:T.U....+.
	defb 0aah,054h,0aah,055h,03eh,0fdh,0eah,07fh,08ah,055h,0aah,051h,0a6h,07fh,0bbh,054h	; 26b0  .T.U>....U.Q...T
	defb 022h,054h,0aah,0d4h,0a8h,0d4h,028h,010h,0a8h,014h,018h,01ch,014h,01ch,014h,01ch	; 26c0  "T....(.........
	defb 00ch,00ch,018h,008h,018h,018h,018h,008h,008h,008h,000h,000h,008h,000h,008h,000h	; 26d0  ................
	defb 000h,008h,008h,00ch,00ch,00ch,008h,008h,000h,008h,000h,000h,008h,000h,008h,008h	; 26e0  ................
	defb 008h,008h,008h,008h,000h,008h,000h,008h,002h,014h,002h,008h,021h,010h,004h,040h	; 26f0  ............!..@
	defb 000h,000h,002h,000h,000h,000h,040h,000h,0a8h,057h,0fah,0d0h,0a8h,0d0h,0ach,0d4h	; 2700  ......@..W......
	defb 0f8h,0f4h,0eeh,05ch,0aah,055h,0fah,01fh,0abh,05eh,0f8h,004h,025h,04ah,015h,00ah	; 2710  ...\.U...^..%J..
	defb 0ffh,006h,090h,0e8h,071h,0e8h,071h,0e0h,0feh,085h,013h,094h,057h,0aah,055h,08ah	; 2720  ....q.q.....W.U.
	defb 01eh,051h,009h,02ah,0a0h,0f9h,074h,0e8h,005h,00ah,005h,00ah,022h,012h,000h,002h	; 2730  .Q.*..t....."...
	defb 071h,0e0h,051h,0e0h,040h,020h,040h,000h,055h,0aah,045h,02ah,005h,020h,004h,000h	; 2740  q.Q.@ @.U.E*. ..
	defb 070h,0e8h,070h,0e8h,050h,009h,002h,008h,070h,0e8h,070h,0e8h,050h,00ch,004h,00ch	; 2750  p.p.P...p.p.P...
	defb 005h,001h,003h,001h,001h,000h,000h,000h,02dh,025h,019h,00ah,020h,011h,01fh,008h	; 2760  ........-%.. ...
	defb 007h,01fh,016h,00dh,00ah,045h,04eh,04ch,00ah,004h,010h,004h,000h,004h,000h,000h	; 2770  .....ENL........
	defb 00ah,009h,00ah,009h,00ah,009h,00ah,009h,080h,080h,080h,080h,080h,080h,080h,080h	; 2780  ................
	defb 000h,000h,000h,000h,000h,000h,004h,002h,010h,000h,014h,0a4h,014h,0bch,05ch,0bch	; 2790  ..............\.
	defb 005h,002h,015h,002h,015h,08bh,015h,08bh,07ch,0fch,0bch,0fch,0fch,0fch,0fch,0fch	; 27a0  ........|.......
	defb 015h,08bh,015h,08ah,015h,08bh,015h,08ah,0fch,07ch,0fch,0ech,0fch,07ch,0fch,0fch	; 27b0  .........|...|..
	defb 015h,08bh,015h,08ah,015h,08bh,015h,0abh,0fch,07eh,0feh,0fah,0fbh,0f7h,0dfh,0ffh	; 27c0  .........~......
	defb 015h,08bh,015h,08ah,015h,08bh,015h,0abh,0ffh,07eh,0feh,0fch,0fah,0ceh,0feh,0feh	; 27d0  .........~......
	defb 015h,08bh,015h,08ah,015h,08bh,015h,0abh,0feh,07eh,0feh,0feh,0feh,0ffh,0bfh,0ffh	; 27e0  .........~......
	defb 001h,001h,002h,002h,004h,008h,009h,010h,017h,02dh,057h,02fh,05bh,0afh,05fh,0bfh	; 27f0  .........-W/[._.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,095h,08ah,085h,0c2h,0c5h,0e0h,0f1h	; 2800  ................
	defb 000h,042h,0a8h,054h,080h,051h,086h,048h,011h,012h,025h,023h,047h,08bh,017h,01fh	; 2810  .B.T.Q.H..%#G...
	defb 07fh,0ffh,06fh,0dfh,09bh,097h,097h,027h,0ffh,0ffh,0dbh,0e3h,0f5h,0c2h,0b9h,0fch	; 2820  ..o....'........
	defb 0f8h,0f8h,0fch,0fch,07eh,0eeh,07fh,0afh,08ah,055h,0aah,051h,0a6h,07fh,0bbh,054h	; 2830  ....~....U.Q...T
	defb 090h,011h,0a2h,021h,042h,045h,042h,045h,0beh,07eh,0dch,07ch,0f8h,0b8h,0f0h,0b0h	; 2840  ...!BEBE.~.|....
	defb 007h,02dh,047h,00bh,057h,0bfh,017h,0bdh,0eeh,0e6h,0f6h,0ech,0ffh,0ffh,0ffh,0ffh	; 2850  .-G.W...........
	defb 05dh,02fh,015h,02bh,015h,08ah,095h,08ah,0c2h,0e1h,0f2h,079h,0fch,0fch,0beh,0feh	; 2860  ]/.+.......y....
	defb 000h,01fh,02fh,02fh,02fh,02fh,01fh,000h,060h,0b7h,0dbh,0dbh,0edh,0edh,0edh,018h	; 2870  ..////..`.......
	defb 060h,0b7h,0dbh,0dbh,0edh,0edh,0edh,018h,000h,0f8h,0f4h,0f4h,0f4h,0f4h,0f8h,000h	; 2880  `...............
	defb 0a5h,01ah,02ch,02ch,058h,058h,0b5h,04ah,047h,000h,000h,000h,000h,000h,000h,000h	; 2890  ..,,XX.JG.......

; ----------------------------------------------------------------------
; DATOS piezas_fase_1: De cuatro por cuatro letras
;   0x28a0..0x2b40  (672 bytes)
DATA_piezas_fase_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28a0  ................
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,000h	; 28b0  ................
	defb 010h,011h,012h,000h,013h,014h,015h,000h,016h,017h,018h,000h,019h,01ah,01bh,000h	; 28c0  ................
	defb 01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,027h,028h,029h,02ah,02bh	; 28d0  .... !"#$%&'()*+
	defb 02ch,02dh,02eh,02fh,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh	; 28e0  ,-./0123456789:;
	defb 001h,002h,003h,004h,03ch,03dh,03eh,03fh,040h,041h,042h,043h,000h,044h,045h,046h	; 28f0  ....<=>?@ABC.DEF
	defb 000h,047h,048h,049h,000h,04ah,04bh,04ch,000h,04dh,04eh,04fh,000h,050h,051h,052h	; 2900  .GHI.JKL.MNO.PQR
	defb 000h,053h,054h,055h,056h,057h,058h,059h,05ah,05bh,05ch,05dh,05eh,05fh,060h,061h	; 2910  .STUVWXYZ[\]^_`a
	defb 001h,002h,003h,002h,002h,006h,006h,007h,006h,062h,063h,00bh,00ah,064h,065h,00fh	; 2920  .........bc..de.
	defb 00eh,066h,067h,011h,011h,068h,069h,000h,000h,066h,067h,08dh,000h,06ah,06bh,06ch	; 2930  .fg..hi..fg..jkl
	defb 000h,06dh,06eh,000h,06fh,070h,071h,000h,073h,074h,075h,076h,077h,078h,079h,07ah	; 2940  .mn.opq.stuvwxyz
	defb 001h,002h,003h,004h,000h,000h,000h,000h,000h,000h,000h,081h,000h,000h,000h,083h	; 2950  ................
	defb 000h,000h,000h,085h,000h,000h,087h,088h,089h,08ah,08bh,000h,000h,000h,000h,000h	; 2960  ................
	defb 000h,08eh,08fh,000h,090h,091h,092h,093h,094h,095h,096h,097h,098h,099h,09ah,09bh	; 2970  ................
	defb 000h,09ch,000h,000h,000h,09dh,000h,000h,000h,09eh,000h,000h,000h,09fh,000h,000h	; 2980  ................
	defb 000h,0a0h,000h,000h,000h,0a1h,000h,000h,000h,0a2h,000h,000h,000h,0a3h,0a4h,000h	; 2990  ................
	defb 02ch,02dh,02eh,0a5h,030h,031h,032h,0a6h,034h,035h,036h,037h,038h,039h,03ah,03bh	; 29a0  ,-..012.456789:;
	defb 0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,0aeh,000h,000h,000h,000h,000h,000h,000h,000h	; 29b0  ................
	defb 0a7h,0a8h,0a9h,0aah,0abh,0ach,0adh,0afh,000h,000h,000h,0b0h,000h,000h,000h,000h	; 29c0  ................
	defb 02ch,02dh,02eh,02fh,0b1h,031h,032h,033h,0b2h,035h,036h,037h,0b3h,039h,03ah,03bh	; 29d0  ,-./.123.567.9:;
	defb 010h,011h,0b8h,0b9h,011h,000h,0bah,0bbh,000h,000h,0bah,0bbh,000h,000h,0bch,0bdh	; 29e0  ................
	defb 000h,000h,0beh,0bfh,000h,000h,0c0h,0c1h,000h,0c2h,0c3h,0c4h,0c6h,0c7h,0c8h,0c9h	; 29f0  ................
	defb 0cch,0cdh,0ceh,0cfh,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh	; 2a00  ....0123456789:;
	defb 0d0h,0d1h,02eh,02fh,030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,03ah,03bh	; 2a10  .../0123456789:;
	defb 000h,000h,0bah,0bbh,000h,000h,0bah,0bbh,000h,000h,0bah,0bbh,000h,0d2h,0d3h,0d4h	; 2a20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d5h,000h,000h,000h	; 2a30  ................
	defb 000h,09ch,000h,000h,000h,09dh,000h,000h,000h,09eh,000h,000h,000h,09fh,000h,000h	; 2a40  ................
	defb 000h,000h,08fh,000h,090h,021h,092h,093h,094h,095h,096h,097h,098h,099h,09ah,09bh	; 2a50  .....!..........
	defb 001h,002h,003h,004h,007h,07bh,07ch,07dh,07eh,07fh,080h,042h,000h,082h,000h,000h	; 2a60  .....{|}~..B....
	defb 000h,084h,000h,000h,000h,086h,000h,000h,000h,08ch,000h,000h,000h,08ch,000h,000h	; 2a70  ................
	defb 000h,08eh,08fh,000h,090h,091h,092h,093h,094h,095h,096h,097h,098h,099h,09ah,09bh	; 2a80  ................
	defb 000h,0b4h,0b5h,000h,000h,0b4h,0b5h,000h,000h,017h,018h,000h,019h,01ah,01bh,000h	; 2a90  ................
	defb 001h,002h,003h,004h,03ch,03dh,03eh,03fh,040h,014h,015h,041h,000h,0b4h,0b5h,000h	; 2aa0  ....<=>?@..A....
	defb 001h,002h,003h,004h,03ch,03dh,03eh,03fh,040h,042h,041h,041h,000h,014h,015h,000h	; 2ab0  ....<=>?@BAA....
	defb 001h,002h,003h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ac0  ................
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,0b6h,0b7h	; 2ad0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c5h,000h,000h,000h,0cah,000h,000h,000h	; 2ae0  ................
	defb 00eh,066h,067h,011h,011h,068h,069h,000h,000h,066h,067h,000h,000h,068h,069h,000h	; 2af0  .fg..hi..fg..hi.
	defb 000h,000h,0beh,0bfh,000h,000h,0c0h,0c1h,000h,0d2h,0d3h,0d4h,0c6h,0c7h,0c8h,0c9h	; 2b00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0d5h,000h,000h,000h,0cah,000h,000h,000h	; 2b10  ................
	defb 02ch,02dh,02eh,0a5h,0b1h,031h,032h,0a6h,0b2h,035h,036h,037h,0b3h,039h,03ah,03bh	; 2b20  ,-...12..567.9:;
	defb 0d6h,0d6h,0d6h,0d6h,0d6h,0d6h,0d6h,0d6h,034h,035h,036h,037h,038h,039h,03ah,03bh	; 2b30  ........456789:;

; ----------------------------------------------------------------------
; DATOS pantallas_distintas_fase_1: De veintiocho piezas
;   0x2b40..0x2d00  (448 bytes)
DATA_pantallas_distintas_fase_1:
	defb 005h,01ch,020h,01ch,005h,020h,01ch,006h,01dh,01fh,01dh,006h,01fh,01dh,007h,01eh	; 2b40  .. .. ..........
	defb 003h,00dh,007h,003h,01eh,000h,000h,000h,000h,000h,000h,000h,005h,005h,001h,01ch	; 2b50  ................
	defb 005h,021h,01ch,006h,006h,002h,01dh,006h,01fh,01dh,007h,007h,003h,01bh,007h,003h	; 2b60  .!..............
	defb 01eh,000h,000h,000h,000h,000h,000h,000h,01ch,01ch,020h,005h,01ch,001h,01ch,01dh	; 2b70  .......... .....
	defb 01dh,01fh,006h,01dh,002h,01dh,01eh,01eh,003h,007h,00dh,003h,00dh,000h,000h,000h	; 2b80  ................
	defb 000h,000h,000h,000h,005h,005h,020h,005h,020h,005h,01ch,006h,006h,01fh,006h,01fh	; 2b90  ...... . .......
	defb 006h,01dh,007h,007h,003h,007h,003h,007h,00dh,000h,000h,000h,000h,000h,000h,000h	; 2ba0  ................
	defb 022h,008h,00bh,023h,022h,008h,022h,000h,009h,00ch,014h,000h,025h,000h,000h,00ah	; 2bb0  "..#".".....%...
	defb 000h,015h,024h,00ah,000h,004h,004h,004h,016h,017h,004h,004h,008h,00bh,022h,008h	; 2bc0  ..$...........".
	defb 023h,022h,022h,009h,00ch,000h,025h,014h,000h,000h,00ah,000h,000h,00ah,015h,024h	; 2bd0  #""...%........$
	defb 000h,004h,004h,004h,004h,016h,017h,004h,008h,022h,008h,022h,008h,022h,022h,025h	; 2be0  .........".".""%
	defb 000h,025h,000h,025h,000h,000h,00ah,000h,00ah,000h,00ah,000h,000h,004h,004h,004h	; 2bf0  .%.%............
	defb 004h,004h,004h,004h,008h,023h,022h,008h,022h,023h,022h,025h,014h,000h,025h,000h	; 2c00  .....#"."#"%..%.
	defb 014h,000h,00ah,015h,024h,00ah,000h,015h,024h,004h,016h,017h,004h,004h,016h,017h	; 2c10  ....$...$.......
	defb 008h,00bh,022h,023h,022h,008h,022h,009h,00ch,000h,018h,019h,025h,000h,00ah,000h	; 2c20  .."#".".....%...
	defb 000h,015h,024h,00ah,000h,004h,029h,029h,016h,017h,004h,004h,008h,022h,008h,023h	; 2c30  ..$...)).....".#
	defb 022h,008h,022h,025h,000h,025h,014h,000h,025h,000h,00ah,000h,00ah,026h,027h,00ah	; 2c40  "."%.%..%....&'.
	defb 000h,004h,029h,029h,016h,017h,004h,004h,023h,022h,008h,00bh,008h,008h,022h,014h	; 2c50  ..))....#"....".
	defb 000h,009h,00ch,025h,025h,000h,015h,024h,00ah,000h,00ah,00ah,000h,016h,017h,011h	; 2c60  ...%%..$........
	defb 012h,028h,012h,013h,008h,00bh,008h,008h,023h,022h,008h,009h,00ch,025h,025h,014h	; 2c70  .(......#"...%%.
	defb 000h,025h,00ah,000h,00ah,00ah,015h,024h,00ah,004h,004h,004h,004h,016h,017h,004h	; 2c80  .%.....$........
	defb 008h,00bh,022h,008h,022h,008h,022h,009h,00ch,000h,025h,000h,025h,000h,00ah,000h	; 2c90  .."."."...%.%...
	defb 000h,00ah,000h,00ah,000h,010h,011h,012h,028h,011h,012h,013h,008h,022h,022h,008h	; 2ca0  ........(...."".
	defb 022h,023h,022h,025h,000h,000h,025h,000h,014h,000h,00ah,000h,000h,00ah,000h,015h	; 2cb0  "#"%..%.........
	defb 024h,004h,010h,011h,012h,013h,016h,017h,008h,022h,008h,022h,008h,022h,022h,025h	; 2cc0  $........".".""%
	defb 000h,025h,000h,025h,000h,000h,00ah,000h,00ah,000h,00ah,000h,000h,010h,012h,028h	; 2cd0  .%.%...........(
	defb 012h,028h,012h,013h,0f0h,000h,0f0h,004h,0f8h,000h,0feh,000h,0ffh,000h,080h,000h	; 2ce0  .(..............
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0c0h,000h,0cfh,000h,0cfh,000h,0c3h,000h,04fh	; 2cf0  ...............O

; ----------------------------------------------------------------------
; DATOS colores_de_las_letras_fase_2: El byte de color del MSX
;   0x2d00..0x2de0  (224 bytes)
DATA_colores_de_las_letras_fase_2:
	defb 044h,044h,044h,047h,004h,004h,004h,004h,004h,004h,004h,044h,044h,004h,004h,044h	; 2d00  DDDG.......DD..D
	defb 044h,004h,004h,044h,044h,044h,044h,044h,044h,044h,044h,004h,004h,044h,044h,044h	; 2d10  D..DDDDDDDD..DDD
	defb 004h,004h,004h,004h,004h,004h,004h,004h,044h,004h,044h,004h,044h,044h,044h,044h	; 2d20  ........D.D.DDDD
	defb 004h,004h,004h,004h,004h,044h,044h,044h,004h,004h,004h,004h,004h,004h,004h,044h	; 2d30  .....DDD.......D
	defb 044h,004h,004h,044h,044h,004h,004h,044h,044h,004h,004h,044h,044h,004h,004h,044h	; 2d40  D..DD..DD..DD..D
	defb 004h,044h,004h,004h,044h,044h,004h,044h,044h,004h,004h,044h,044h,004h,004h,004h	; 2d50  .D..DD.DD..DD...
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 2d60  ................
	defb 004h,004h,004h,004h,004h,004h,046h,046h,046h,046h,006h,006h,006h,006h,046h,046h	; 2d70  ......FFFF....FF
	defb 006h,047h,046h,046h,046h,046h,047h,046h,046h,046h,046h,047h,006h,006h,006h,006h	; 2d80  .GFFFFGFFFFG....
	defb 047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,006h	; 2d90  GGGGGFFFFFFFFFF.
	defb 047h,046h,046h,046h,046h,006h,006h,046h,046h,046h,046h,046h,046h,006h,006h,046h	; 2da0  GFFFF..FFFFFF..F
	defb 046h,046h,046h,046h,046h,046h,046h,006h,047h,046h,046h,046h,046h,046h,046h,046h	; 2db0  FFFFFFF.GFFFFFFF
	defb 003h,000h,000h,00dh,000h,000h,000h,00ch,00eh,01dh,028h,02dh,034h,013h,000h,000h	; 2dc0  ..........(-4...
	defb 000h,000h,000h,044h,04dh,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2dd0  ...DMP..........

; ----------------------------------------------------------------------
; DATOS letras_fase_2: 216, de ocho bytes
;   0x2de0..0x34a0  (1728 bytes)
DATA_letras_fase_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f0h,078h,054h,038h,01ch,02ah,01ch,02ah	; 2de0  .........xT8.*.*
	defb 01ch,038h,054h,038h,070h,0e8h,050h,0f0h,0f0h,0f8h,0f8h,07ch,07eh,032h,026h,01ch	; 2df0  .8T8p.P....|~2&.
	defb 080h,082h,080h,048h,041h,040h,024h,020h,0afh,05bh,0aeh,057h,02dh,057h,02bh,096h	; 2e00  ...HA@$ .[.W-W+.
	defb 0ffh,0ffh,0efh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e10  ................
	defb 0ffh,0ffh,0feh,0feh,0feh,0fch,0fch,0fch,020h,012h,010h,010h,008h,008h,008h,008h	; 2e20  ........ .......
	defb 02bh,015h,04bh,015h,02ah,015h,04ah,015h,0bfh,0fbh,07fh,0dfh,0ffh,0bfh,0ffh,05fh	; 2e30  +.K.*.J........_
	defb 0fch,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0f0h,009h,008h,008h,008h,008h,008h,009h,008h	; 2e40  ................
	defb 02ah,015h,04ah,015h,04ah,015h,02ah,015h,0ffh,0bbh,0ffh,05fh,0ffh,0bfh,0ffh,05fh	; 2e50  *.J.J.*...._..._
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,008h,008h,009h,008h,008h,008h,008h,008h	; 2e60  ................
	defb 04ah,015h,02ah,015h,04ah,015h,02ah,015h,0ffh,0bfh,0f7h,0bfh,0ffh,05fh,0ffh,0bfh	; 2e70  J.*.J.*......_..
	defb 0f0h,0f0h,0f0h,0ffh,0f5h,0f6h,0f7h,0f7h,000h,000h,000h,000h,0e0h,07ch,07fh,0eeh	; 2e80  .............|..
	defb 000h,000h,000h,000h,000h,000h,080h,0e0h,0ffh,0ffh,0ffh,0fdh,0f6h,0b7h,0afh,07fh	; 2e90  ................
	defb 06fh,09eh,0fdh,0ffh,0dbh,0beh,06fh,0f7h,0cfh,0fdh,0fah,06dh,0d7h,0ffh,0b7h,0e9h	; 2ea0  o.....o....m....
	defb 070h,0d8h,0ech,0deh,0aeh,0fdh,06bh,0beh,008h,00ch,03fh,0fbh,0fdh,0d7h,07eh,077h	; 2eb0  p.....k...?...~w
	defb 02ah,015h,0cah,07fh,0f3h,07fh,0fdh,0eeh,0fah,0d7h,0ffh,0edh,07ah,0dfh,0fbh,0d5h	; 2ec0  *...........z...
	defb 0fbh,0ffh,0aeh,0f7h,0feh,06bh,0f7h,0bfh,0beh,07dh,0eeh,0d7h,0efh,07eh,0f5h,05eh	; 2ed0  .....k...}...~.^
	defb 0dfh,0ffh,0bdh,06ah,0d5h,0abh,056h,0aah,0fah,0aah,06ah,0aah,0a2h,0a2h,0a0h,020h	; 2ee0  ...j..V...j.... 
	defb 029h,020h,011h,010h,008h,008h,008h,008h,07fh,015h,02ah,015h,04ah,015h,02ah,015h	; 2ef0  ) ........*.J.*.
	defb 0efh,095h,0ffh,0b7h,0ffh,05fh,0ffh,0bfh,0f5h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f00  ....._..._......
	defb 0fbh,0feh,0fbh,0deh,0fdh,0f6h,0fdh,0fbh,05ah,0aah,06ah,0aah,062h,0a2h,020h,020h	; 2f10  ........Z.j.b.  
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0edh,0fbh,0f5h,0f9h,0f5h,0f9h,0f1h,0e8h	; 2f20  ................
	defb 020h,020h,000h,000h,000h,000h,000h,000h,0f0h,0e8h,0d0h,0e0h,0d0h,0e0h,0d0h,0f0h	; 2f30    ..............
	defb 0ffh,0ffh,0ffh,0feh,0fdh,0fbh,0ffh,0ffh,0f0h,0f0h,0a0h,0f0h,0f8h,0f8h,0fch,0fch	; 2f40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,0fch,0fch,0f8h,0f8h,0f0h,0e0h,090h,0f0h	; 2f50  ................
	defb 000h,000h,000h,000h,007h,01eh,03fh,06bh,008h,008h,009h,0f0h,0f0h,050h,0f9h,0b8h	; 2f60  ......?k.....P..
	defb 0f5h,05fh,07dh,06bh,07eh,05bh,05dh,057h,06ch,0b6h,0ebh,077h,0bfh,07fh,0ffh,0ffh	; 2f70  ._}k~[]Wl..w....
	defb 04ah,015h,02ah,0c5h,0f8h,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,05dh,0bfh,077h,0feh,0ffh	; 2f80  J.*........].w..
	defb 0ffh,0ffh,0ffh,0ffh,07fh,077h,0fah,0ffh,0f0h,0f0h,0f0h,0f0h,0b0h,0c8h,0fch,0fch	; 2f90  .....w..........
	defb 055h,016h,017h,017h,006h,002h,002h,002h,0ffh,07fh,04fh,008h,082h,080h,0c0h,0c1h	; 2fa0  U.........O.....
	defb 0ffh,0ffh,0ffh,0ffh,045h,0abh,055h,02bh,0ffh,0ffh,0ffh,0ffh,07fh,0d2h,0ffh,06fh	; 2fb0  ....E.U+.......o
	defb 0ffh,0ffh,0ffh,0ffh,0fah,0afh,0ffh,0ffh,0f8h,0f0h,0e8h,0b8h,0f8h,0f8h,0fch,0fch	; 2fc0  ................
	defb 0c0h,0a4h,0a0h,0a0h,0a0h,020h,011h,010h,0fch,0fch,0fch,0feh,0feh,0feh,0ffh,0ffh	; 2fd0  ..... ..........
	defb 050h,068h,070h,038h,014h,03ch,018h,00ch,010h,009h,008h,008h,004h,004h,002h,002h	; 2fe0  Php8.<..........
	defb 057h,02dh,057h,02bh,096h,02bh,015h,04bh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,07fh	; 2ff0  W-W+.+.K........
	defb 0f8h,0f0h,0f0h,0e0h,0e0h,0e0h,0c0h,0c0h,002h,001h,001h,001h,001h,000h,000h,000h	; 3000  ................
	defb 015h,02ah,015h,00bh,025h,08bh,095h,08ah,0ffh,0efh,0ffh,07fh,0ffh,07fh,0ffh,0ffh	; 3010  .*..%...........
	defb 0c0h,080h,080h,080h,080h,000h,000h,000h,007h,01fh,03fh,07fh,0ffh,0ffh,04fh,063h	; 3020  ..........?...Oc
	defb 005h,013h,005h,08ah,0c5h,0f3h,0f8h,0ffh,0ffh,07fh,0ffh,0dfh,0ffh,07eh,0f1h,00fh	; 3030  .............~..
	defb 000h,000h,000h,000h,000h,080h,0c0h,080h,050h,058h,058h,014h,014h,016h,005h,005h	; 3040  ........PXX.....
	defb 07fh,007h,010h,04bh,016h,00bh,025h,00bh,0feh,0f1h,00fh,0ffh,0ffh,0ffh,0ffh,07fh	; 3050  ...K..%.........
	defb 085h,092h,085h,08bh,085h,092h,085h,08bh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0ffh,07fh	; 3060  ................
	defb 000h,000h,000h,000h,000h,001h,003h,001h,085h,08bh,085h,092h,005h,00bh,085h,0f0h	; 3070  ................
	defb 0ffh,07eh,0feh,0edh,0f3h,06fh,01fh,0ffh,0e0h,0f8h,0fch,0feh,0ffh,0ffh,0f2h,0ceh	; 3080  .~...o..........
	defb 07fh,08fh,080h,083h,085h,092h,085h,08bh,0feh,0e1h,01fh,0ffh,0dfh,0ffh,0ffh,07fh	; 3090  ................
	defb 03ah,0fah,0eah,0e8h,0e8h,0a0h,0a0h,080h,001h,001h,001h,001h,002h,002h,002h,004h	; 30a0  :...............
	defb 017h,00bh,025h,00bh,016h,00bh,025h,00bh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0dfh	; 30b0  ..%...%.........
	defb 080h,080h,080h,080h,0c0h,0c0h,0c0h,0e0h,080h,080h,040h,040h,020h,020h,011h,010h	; 30c0  ..........@@  ..
	defb 007h,00bh,016h,04ah,014h,02ch,018h,028h,010h,010h,010h,010h,010h,010h,010h,010h	; 30d0  ...J.,.(........
	defb 018h,048h,018h,028h,018h,048h,018h,028h,010h,030h,030h,019h,016h,011h,010h,010h	; 30e0  .H.(.H.(.00.....
	defb 01fh,04fh,01fh,02fh,07ch,0f2h,015h,02bh,000h,0c0h,0e0h,020h,040h,080h,000h,000h	; 30f0  .O./|..+... @...
	defb 016h,04ah,014h,02ch,014h,048h,018h,028h,010h,010h,010h,010h,010h,010h,010h,011h	; 3100  .J.,.H.(........
	defb 000h,003h,004h,004h,002h,001h,000h,000h,0f0h,010h,008h,004h,001h,040h,090h,082h	; 3110  .............@..
	defb 018h,048h,018h,028h,018h,048h,018h,0a8h,040h,040h,020h,020h,020h,010h,010h,010h	; 3120  .H.(.H..@@   ...
	defb 010h,010h,020h,020h,040h,040h,080h,080h,018h,048h,014h,00ch,026h,00ah,005h,003h	; 3130  ..  @@...H..&...
	defb 042h,041h,020h,022h,010h,010h,009h,008h,0feh,07eh,0fch,07ch,0b8h,078h,030h,070h	; 3140  BA ".....~.|.x0p
	defb 038h,0d0h,0a9h,054h,02bh,035h,010h,010h,0b0h,050h,030h,058h,0f0h,0c0h,030h,050h	; 3150  8..T+5...P0X..0P
	defb 008h,008h,009h,008h,008h,008h,009h,008h,0b0h,050h,030h,050h,0b0h,050h,030h,050h	; 3160  .........P0P.P0P
	defb 008h,008h,019h,00fh,00bh,008h,009h,008h,0bch,05fh,03fh,0fah,08ch,05ch,038h,058h	; 3170  ........._?..\8X
	defb 009h,008h,010h,012h,020h,021h,044h,041h,030h,050h,0b8h,058h,0bch,07ch,0beh,07eh	; 3180  .... !DA0P.X.|.~
	defb 0feh,0fdh,0fbh,0f7h,070h,0d3h,047h,04fh,0feh,0fdh,0fbh,0f7h,00ah,0c6h,026h,0d2h	; 3190  ....p.GO......&.
	defb 01eh,0fdh,0fbh,0f7h,058h,063h,067h,04fh,0feh,0fdh,0fbh,0f7h,00dh,0c7h,023h,0d3h	; 31a0  ....XcgO......#.
	defb 055h,05fh,017h,016h,00bh,007h,000h,000h,0eah,0eah,0f8h,0f8h,0f0h,0e0h,000h,000h	; 31b0  U_..............
	defb 055h,05fh,057h,016h,00bh,007h,000h,000h,0e9h,0e9h,0f9h,0f9h,0f1h,0e1h,0f1h,061h	; 31c0  U_W............a
	defb 000h,000h,000h,008h,000h,050h,0fch,0feh,0c0h,0f8h,0fch,0eeh,0feh,0bah,0feh,056h	; 31d0  .....P.........V
	defb 000h,000h,080h,0c0h,060h,030h,018h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 31e0  ....`0..........
	defb 000h,000h,020h,008h,010h,000h,000h,000h,000h,000h,0a0h,058h,0b0h,040h,000h,000h	; 31f0  .. ........X.@..
	defb 000h,000h,080h,000h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3200  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3210  ................
	defb 002h,001h,000h,001h,000h,001h,000h,000h,02ah,055h,02ah,055h,0aah,055h,02ah,005h	; 3220  ........*U*U.U*.
	defb 000h,008h,040h,000h,012h,000h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3230  ..@...D.........
	defb 000h,008h,000h,014h,000h,000h,000h,000h,000h,009h,00ah,015h,00ah,000h,000h,000h	; 3240  ................
	defb 000h,001h,000h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3250  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3260  ................
	defb 000h,040h,080h,000h,080h,040h,000h,000h,028h,054h,0aah,054h,0aah,055h,0aah,050h	; 3270  .@...@..(T.T.U.P
	defb 000h,042h,000h,010h,000h,042h,010h,000h,00ah,02fh,055h,0aah,05fh,0bfh,075h,0bbh	; 3280  .B...B.../U._.u.
	defb 0aah,0ffh,055h,0aah,055h,0aah,0d5h,0abh,0aah,0ffh,050h,087h,03fh,0ffh,0ffh,0ffh	; 3290  ..U.U.....P.?...
	defb 0aah,0ffh,0b7h,0ffh,0ffh,0ffh,0ffh,080h,075h,0ebh,077h,0eah,0ddh,0eeh,0d7h,0eah	; 32a0  ........u.w.....
	defb 0d7h,0afh,04fh,09fh,05fh,09fh,03fh,0bfh,0feh,0f8h,0f0h,0e0h,0c0h,0c0h,080h,080h	; 32b0  ..O._.?.........
	defb 000h,000h,000h,080h,0c0h,0e0h,070h,060h,075h,0bah,075h,0eah,074h,0aeh,05ch,0bah	; 32c0  ......p`u.u.t.\.
	defb 03fh,07fh,07fh,07fh,0feh,0feh,0feh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 32d0  ?...............
	defb 05dh,0beh,0fdh,0feh,0ffh,0fbh,07fh,01fh,054h,0aah,075h,0f9h,07dh,0f9h,0ddh,0fbh	; 32e0  ].......T.u.}...
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0f8h,0f8h,073h,0bbh,07bh,0bbh,0dbh,0fbh,073h,0ebh	; 32f0  ........s.{...s.
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,000h,000h,01fh,03fh,018h,007h,00fh,00bh	; 3300  ...........?....
	defb 000h,000h,000h,080h,000h,080h,0c0h,0e0h,0d7h,0e7h,0d7h,0a7h,057h,0a7h,0d7h,0e7h	; 3310  ............W...
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,017h,00bh,017h,00bh,015h,00bh,017h,02bh	; 3320  ...............+
	defb 0d0h,0d8h,0c8h,0c0h,0c0h,080h,080h,000h,0d7h,0e7h,077h,0efh,06fh,0afh,04fh,0afh	; 3330  ..........w.o.O.
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,017h,02bh,017h,02bh,01bh,07fh,0edh,000h	; 3340  .........+.+....
	defb 000h,000h,080h,080h,0c0h,020h,0e0h,000h,0aah,0ffh,0d4h,0fah,0edh,0bah,0f5h,000h	; 3350  ..... ..........
	defb 0aah,0ffh,03eh,087h,051h,0aah,055h,0aah,0aah,0ffh,0bfh,05dh,0bah,0fdh,07ah,0bfh	; 3360  ..>.Q.U....]..z.
	defb 0a0h,0f8h,0fch,0feh,0feh,07eh,0eeh,05eh,000h,000h,000h,001h,003h,007h,00eh,006h	; 3370  .....~.^........
	defb 055h,00ah,005h,002h,001h,002h,001h,000h,05eh,0afh,04dh,0a7h,057h,0a7h,053h,0abh	; 3380  U.......^.M.W.S.
	defb 0aeh,05eh,0beh,05eh,0aeh,056h,0bah,0dch,002h,000h,000h,000h,000h,020h,000h,000h	; 3390  .^.^.V....... ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,053h,0a9h,055h,0a9h,054h,02ah,054h,02ah	; 33a0  ........S.U.T*T*
	defb 0fah,0f4h,0e8h,0dah,0b4h,0dah,0f6h,0eah,054h,02ah,015h,02ah,015h,02ah,015h,02ah	; 33b0  ........T*.*.*.*
	defb 0f6h,0eah,07eh,07eh,056h,06eh,076h,0aah,000h,000h,000h,001h,000h,001h,003h,007h	; 33c0  ..~~Vnv.........
	defb 000h,000h,0f8h,0fch,018h,0e0h,0f0h,0d0h,015h,02ah,015h,00ah,015h,00ah,015h,00ah	; 33d0  .........*......
	defb 036h,0aah,036h,0bah,03ch,0bah,02ch,0bah,00bh,01bh,013h,003h,003h,001h,001h,000h	; 33e0  6.6.<.,.........
	defb 0e8h,0d0h,0e8h,0d0h,0a8h,0d0h,0e8h,0d4h,005h,00ah,005h,00ah,005h,00ah,005h,002h	; 33f0  ................
	defb 05ch,09eh,05ah,09eh,056h,09ah,054h,09ah,000h,000h,001h,003h,007h,004h,007h,000h	; 3400  \.Z.V.T.........
	defb 0e8h,0d4h,0e8h,0d4h,0d8h,0feh,0b7h,000h,005h,002h,005h,002h,005h,002h,005h,002h	; 3410  ................
	defb 054h,09ah,05ch,0aeh,04eh,0aeh,04eh,0aeh,01fh,018h,014h,014h,012h,012h,011h,011h	; 3420  T.\.N.N.........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,0e0h,020h,010h,010h,008h,008h,004h,004h	; 3430  ......... ......
	defb 010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,004h,014h,012h,012h,011h,011h	; 3440  ................
	defb 0e8h,028h,014h,014h,00ah,00ah,005h,005h,0efh,028h,014h,014h,00ah,00ah,005h,005h	; 3450  .(.......(......
	defb 008h,088h,044h,0a4h,042h,0a2h,051h,0a9h,000h,000h,000h,000h,000h,000h,000h,000h	; 3460  ..D.B.Q.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3490  ................

; ----------------------------------------------------------------------
; DATOS piezas_fase_2: De cuatro por cuatro letras
;   0x34a0..0x3740  (672 bytes)
DATA_piezas_fase_2:
	defb 001h,000h,000h,004h,002h,000h,000h,009h,003h,000h,000h,00dh,000h,000h,000h,00dh	; 34a0  ................
	defb 000h,000h,000h,00dh,000h,000h,000h,011h,000h,000h,000h,01bh,000h,000h,000h,022h	; 34b0  ..............."
	defb 000h,000h,000h,00dh,000h,000h,000h,00dh,000h,000h,000h,00dh,000h,000h,000h,00dh	; 34c0  ................
	defb 000h,000h,030h,031h,000h,000h,032h,033h,000h,000h,038h,039h,000h,000h,000h,03eh	; 34d0  ..01..23..89...>
	defb 005h,006h,007h,008h,00ah,00bh,028h,00ch,00eh,00fh,028h,010h,012h,013h,028h,010h	; 34e0  ......(...(...(.
	defb 00eh,00fh,028h,014h,012h,013h,017h,018h,01ch,01dh,01eh,01fh,023h,024h,025h,026h	; 34f0  ..(.........#$%&
	defb 00eh,00fh,028h,029h,012h,013h,028h,02bh,00eh,00fh,02ch,02dh,012h,013h,02eh,02fh	; 3500  ..()..(+..,-.../
	defb 012h,013h,028h,010h,034h,035h,036h,037h,03ah,03bh,03ch,03dh,012h,013h,028h,03fh	; 3510  ..(.4567:;<=..(?
	defb 015h,016h,000h,000h,019h,01ah,000h,000h,020h,021h,000h,000h,027h,000h,000h,000h	; 3520  ........ !..'...
	defb 02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3530  *...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3540  ................
	defb 041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah,04bh,04ch,04dh,04eh,04fh,000h	; 3550  ABCDEFGHIJKLMNO.
	defb 000h,050h,051h,000h,000h,050h,051h,000h,052h,053h,054h,055h,000h,056h,057h,058h	; 3560  .PQ..PQ.RSTU.VWX
	defb 000h,050h,051h,000h,000h,050h,051h,000h,049h,04ah,04bh,04ch,04dh,04eh,04fh,000h	; 3570  .PQ..PQ.IJKLMNO.
	defb 000h,050h,051h,000h,052h,053h,054h,055h,000h,056h,057h,058h,000h,050h,051h,000h	; 3580  .PQ.RSTU.VWX.PQ.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,076h,077h,078h,079h,07ah,07bh,07ch,07dh	; 3590  ........vwxyz{|}
	defb 00eh,00fh,028h,029h,012h,013h,028h,02bh,076h,077h,078h,079h,07ah,07bh,07ch,07dh	; 35a0  ..()..(+vwxyz{|}
	defb 000h,000h,000h,00dh,000h,000h,000h,00dh,076h,077h,078h,079h,07ah,07bh,07ch,07dh	; 35b0  ........vwxyz{|}
	defb 001h,000h,001h,000h,002h,000h,002h,000h,001h,000h,040h,000h,002h,000h,000h,000h	; 35c0  ..........@.....
	defb 001h,000h,000h,000h,002h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h	; 35d0  ........@.......
	defb 000h,000h,002h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 35e0  ......@.........
	defb 000h,000h,000h,001h,000h,000h,000h,002h,000h,000h,000h,003h,000h,000h,000h,000h	; 35f0  ................
	defb 000h,000h,000h,001h,000h,000h,000h,002h,000h,000h,000h,001h,000h,000h,000h,040h	; 3600  ...............@
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3610  ................
	defb 005h,006h,007h,008h,00ah,00bh,028h,00ch,00eh,00fh,02ch,02dh,012h,013h,02eh,02fh	; 3620  ......(...,-.../
	defb 000h,001h,000h,000h,000h,002h,000h,000h,000h,001h,000h,000h,000h,002h,000h,000h	; 3630  ................
	defb 000h,001h,000h,000h,000h,002h,000h,000h,000h,001h,000h,000h,000h,040h,000h,000h	; 3640  .............@..
	defb 000h,05dh,05eh,000h,000h,05fh,060h,000h,000h,061h,062h,063h,000h,05fh,064h,000h	; 3650  .]^.._`..abc._d.
	defb 000h,065h,060h,000h,066h,067h,068h,000h,000h,069h,060h,000h,000h,05fh,060h,000h	; 3660  .e`.fgh..i`.._`.
	defb 000h,05fh,060h,000h,000h,05fh,060h,000h,000h,05fh,060h,000h,000h,06ah,06bh,000h	; 3670  ._`.._`.._`..jk.
	defb 000h,06ch,06dh,000h,000h,06eh,06fh,000h,000h,070h,071h,000h,000h,070h,071h,000h	; 3680  .lm..no..pq..pq.
	defb 000h,072h,073h,000h,000h,070h,071h,000h,000h,070h,071h,000h,000h,070h,071h,000h	; 3690  .rs..pq..pq..pq.
	defb 000h,070h,071h,000h,000h,070h,071h,000h,000h,070h,071h,000h,000h,074h,075h,000h	; 36a0  .pq..pq..pq..tu.
	defb 000h,05fh,060h,000h,000h,061h,062h,063h,000h,05fh,064h,000h,000h,05fh,060h,000h	; 36b0  ._`..abc._d.._`.
	defb 000h,065h,060h,000h,066h,067h,068h,000h,000h,069h,060h,000h,000h,06ah,06bh,000h	; 36c0  .e`.fgh..i`..jk.
	defb 000h,070h,071h,000h,000h,06eh,06fh,000h,000h,070h,071h,000h,000h,074h,075h,000h	; 36d0  .pq..no..pq..tu.
	defb 000h,070h,071h,000h,000h,072h,073h,000h,000h,070h,071h,000h,000h,070h,071h,000h	; 36e0  .pq..rs..pq..pq.
	defb 000h,070h,071h,000h,000h,06eh,06fh,000h,000h,070h,071h,000h,000h,070h,071h,000h	; 36f0  .pq..no..pq..pq.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3710  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3720  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3730  ................

; ----------------------------------------------------------------------
; DATOS pantallas_distintas_fase_2: De veintiocho piezas
;   0x3740..0x38e4  (420 bytes)
DATA_pantallas_distintas_fase_2:
	defb 000h,004h,014h,012h,012h,012h,00ah,001h,005h,008h,013h,013h,017h,00ah,011h,010h	; 3740  ................
	defb 00fh,00fh,00fh,00fh,00fh,003h,007h,015h,00ah,00ah,016h,00ah,000h,004h,014h,012h	; 3750  ................
	defb 000h,004h,00ah,001h,005h,008h,013h,001h,005h,008h,011h,010h,00fh,00fh,011h,010h	; 3760  ................
	defb 00fh,003h,007h,016h,015h,003h,007h,00ah,012h,016h,000h,004h,016h,012h,00ah,013h	; 3770  ................
	defb 00ah,001h,005h,008h,013h,00ah,00fh,00fh,002h,006h,00fh,00fh,00fh,015h,00ah,003h	; 3780  ................
	defb 007h,00ah,016h,00ah,000h,018h,016h,012h,00ah,013h,00ah,001h,005h,008h,013h,00ah	; 3790  ................
	defb 00ah,00ah,011h,010h,00fh,00ah,00ah,00fh,00fh,003h,007h,015h,00ah,00ah,016h,00ah	; 37a0  ................
	defb 000h,004h,015h,019h,013h,012h,00ah,001h,005h,008h,01ah,00ah,013h,00ah,011h,006h	; 37b0  ................
	defb 00ah,00ah,00ah,00ah,00ah,003h,007h,00ah,00ah,00ah,00ah,00ah,012h,019h,000h,004h	; 37c0  ................
	defb 01ah,012h,00ah,013h,01ah,001h,005h,008h,013h,00ah,00fh,00fh,011h,010h,00fh,00fh	; 37d0  ................
	defb 00fh,016h,015h,003h,007h,016h,015h,00ah,000h,018h,014h,000h,004h,01ah,00ah,001h	; 37e0  ................
	defb 005h,008h,001h,005h,008h,00ah,011h,018h,00fh,002h,010h,00ah,00fh,003h,007h,015h	; 37f0  ................
	defb 003h,007h,00ah,00ah,000h,004h,00ah,012h,000h,004h,00ah,001h,005h,008h,013h,001h	; 3800  ................
	defb 005h,008h,011h,010h,00fh,00ah,011h,010h,00fh,003h,007h,016h,00ah,003h,007h,00ah	; 3810  ................
	defb 013h,012h,015h,014h,00ah,012h,00ah,00ah,013h,00ah,00ah,00ah,013h,00ah,00fh,00fh	; 3820  ................
	defb 00fh,00fh,00fh,00fh,00fh,015h,016h,00ah,00ah,015h,00ah,00ah,00bh,00ah,01bh,00bh	; 3830  ................
	defb 00ah,01eh,00ah,00ch,00ah,01ch,00dh,00ah,01fh,00ah,00dh,00ah,021h,00eh,00ah,024h	; 3840  ............!..$
	defb 00ah,00eh,00ah,022h,00dh,00ah,020h,00ah,00bh,01bh,01eh,00bh,00ah,01bh,00ah,00ch	; 3850  ...".. .........
	defb 01ch,01fh,00ch,00ah,021h,00ah,00ch,021h,024h,00dh,00ah,01ch,00ah,00dh,022h,023h	; 3860  ....!..!$....."#
	defb 00dh,00ah,022h,00ah,01ch,00ah,00bh,00ah,01eh,01eh,00ah,021h,00ah,00ch,00ah,01fh	; 3870  .."........!....
	defb 025h,00ah,021h,00ah,00dh,00ah,01fh,024h,00ah,022h,00ah,00dh,00ah,023h,020h,00ah	; 3880  %.!....$."...# .
	defb 00ah,01bh,00ah,00ah,01eh,00ah,00ah,00ah,01ch,00ah,00ah,01fh,00ah,00ah,00ah,021h	; 3890  ...............!
	defb 00ah,00ah,025h,00ah,00ah,00ah,01dh,00ah,00ah,020h,00ah,00ah,00ah,00bh,00ah,01eh	; 38a0  ..%...... ......
	defb 00ah,01bh,00ah,00ah,00ch,00ah,01fh,00ah,01ch,00ah,00ah,00ch,00ah,024h,00ah,021h	; 38b0  .............$.!
	defb 00ah,00ah,00dh,00ah,023h,00ah,022h,00ah,000h,000h,000h,000h,000h,000h,000h,000h	; 38c0  ....#.".........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38d0  ................
	defb 000h,000h,000h,000h	; 38e0

; ----------------------------------------------------------------------
; DATOS decorado_en_uso: Donde estan las pantallas y las piezas
;   0x38e4..0x38e8  (4 bytes)
DATA_decorado_en_uso:
	defb 040h,02bh,0a0h,028h	; 38e4

; ----------------------------------------------------------------------
; DATOS lista_de_figuras: Setenta: filas, ancho y donde esta
;   0x38e8..0x3a00  (280 bytes)
DATA_lista_de_figuras:
	defb 006h,006h,000h,000h,006h,006h,034h,001h,006h,006h,068h,002h,006h,006h,0bch,003h	; 38e8  ......4...h.....
	defb 006h,006h,0f8h,004h,006h,006h,03ch,006h,006h,006h,098h,007h,006h,006h,0ach,008h	; 38f8  ......<.........
	defb 006h,006h,0b8h,009h,006h,006h,0b4h,00ah,006h,006h,040h,00ch,006h,006h,06ch,00dh	; 3908  ..........@...l.
	defb 006h,006h,0b0h,00eh,006h,006h,02ch,010h,006h,006h,068h,011h,006h,006h,08ch,012h	; 3918  ......,...h.....
	defb 006h,006h,0f0h,013h,006h,006h,034h,015h,006h,006h,0b0h,016h,006h,006h,0f4h,017h	; 3928  ......4.........
	defb 006h,006h,048h,019h,006h,006h,0dch,01ah,006h,006h,068h,01ch,006h,006h,074h,01dh	; 3938  ..H.......h...t.
	defb 006h,006h,0a8h,01eh,006h,006h,004h,020h,006h,005h,050h,021h,006h,005h,066h,022h	; 3948  ....... ..P!..f"
	defb 006h,005h,064h,023h,006h,005h,08ah,024h,006h,005h,0b0h,025h,006h,006h,0b6h,026h	; 3958  ..d#...$...%...&
	defb 006h,006h,0dah,027h,006h,006h,0feh,028h,006h,006h,01ah,02ah,007h,006h,06eh,02bh	; 3968  ...'...(...*..n+
	defb 007h,006h,0b0h,02ch,007h,006h,00ah,02eh,001h,001h,094h,02fh,006h,005h,095h,02fh	; 3978  ...,......./.../
	defb 006h,005h,0d3h,030h,006h,005h,0f9h,031h,006h,005h,017h,033h,004h,004h,015h,034h	; 3988  ...0...1...3...4
	defb 004h,004h,0d5h,034h,004h,004h,095h,035h,001h,001h,055h,036h,006h,002h,056h,036h	; 3998  ...4...5..U6..V6
	defb 006h,002h,002h,037h,006h,002h,04eh,037h,003h,001h,09ah,037h,003h,001h,0bdh,037h	; 39a8  ...7..N7...7...7
	defb 002h,002h,0f0h,037h,001h,001h,024h,038h,001h,001h,025h,038h,001h,001h,026h,038h	; 39b8  ...7..$8..%8..&8
	defb 002h,002h,027h,038h,002h,002h,06bh,038h,002h,002h,0afh,038h,002h,002h,0f3h,038h	; 39c8  ..'8..k8...8...8
	defb 002h,002h,037h,039h,002h,002h,07bh,039h,000h,000h,000h,000h,000h,000h,000h,000h	; 39d8  ..79..{9........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 39e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 39f8  ........

; ----------------------------------------------------------------------
; DATOS figuras: Mascara y puntos, dos bytes por casilla
;   0x3a00..0x73bf  (14783 bytes)
DATA_figuras:
	defb 080h,080h,080h,080h,080h,080h,046h,046h,047h,006h,006h,044h,046h,0c7h,0c7h,086h	; 3a00  ......FFG..DF...
	defb 086h,0c4h,046h,0c7h,047h,006h,006h,044h,047h,047h,080h,080h,080h,080h,080h,080h	; 3a10  ..F.G..DGG......
	defb 080h,080h,080h,080h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f0h,001h	; 3a20  ................
	defb 0f0h,003h,0f0h,001h,0e0h,003h,0e0h,007h,0e0h,003h,0e0h,003h,0e0h,007h,0e0h,006h	; 3a30  ................
	defb 0e0h,002h,0e0h,000h,0f0h,001h,0e0h,001h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h	; 3a40  ................
	defb 0e0h,001h,0e0h,002h,0e0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 3a50  ................
	defb 0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,001h	; 3a60  ................
	defb 0e0h,001h,0c0h,001h,0c0h,00fh,0c0h,007h,0c0h,007h,0e0h,001h,0e0h,007h,0e0h,007h	; 3a70  ................
	defb 0e0h,002h,0f0h,002h,080h,000h,000h,00dh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh	; 3a80  .........?......
	defb 000h,0ffh,000h,0feh,0feh,0ddh,009h,031h,07bh,07fh,0efh,0ech,0ddh,0dbh,08fh,0f0h	; 3a90  .......1{.......
	defb 07eh,08eh,070h,0f4h,0e4h,0eah,0deh,05bh,0bfh,0fbh,0ffh,07bh,07bh,07bh,077h,0f3h	; 3aa0  ~.p....[...{{{w.
	defb 0f3h,0e3h,0e1h,0e1h,002h,0e7h,0e7h,081h,0c3h,0c3h,0e1h,071h,00fh,000h,007h,0c0h	; 3ab0  ...........q....
	defb 003h,0e0h,007h,0c0h,007h,080h,006h,040h,000h,060h,000h,0e0h,0e3h,087h,003h,006h	; 3ac0  .......@.`......
	defb 03ch,09ah,066h,0e4h,000h,0cch,000h,098h,001h,078h,001h,030h,003h,000h,007h,000h	; 3ad0  <.f......x.0....
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,000h	; 3ae0  ....?.?.?.?.....
	defb 01fh,000h,01fh,080h,01fh,080h,00fh,080h,00fh,080h,00fh,080h,00fh,0c0h,00fh,0c0h	; 3af0  ................
	defb 007h,0c0h,007h,0c0h,007h,000h,003h,070h,003h,0f0h,003h,0c0h,007h,0e0h,003h,0e0h	; 3b00  .......p........
	defb 001h,070h,001h,038h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,000h,087h,000h,003h,010h	; 3b10  .p.8............
	defb 003h,030h,007h,060h,007h,0c0h,00fh,080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h	; 3b20  .0.`......?.....
	defb 07fh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,046h,046h,047h,006h,006h,044h	; 3b30  ..........FFG..D
	defb 046h,0c7h,0c7h,086h,006h,0c4h,046h,047h,047h,000h,000h,000h,000h,080h,080h,080h	; 3b40  F.....FGG.......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0feh,000h,0f8h,000h,0e0h,000h	; 3b50  ................
	defb 0c0h,001h,0c0h,007h,0e0h,003h,0c0h,001h,080h,007h,080h,01fh,080h,00fh,0c0h,006h	; 3b60  ................
	defb 0e0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h	; 3b70  ................
	defb 0f8h,000h,0f0h,001h,0e0h,001h,0e0h,003h,0e0h,003h,0f0h,001h,0f0h,001h,0f8h,000h	; 3b80  ................
	defb 0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h	; 3b90  ................
	defb 0e0h,003h,0e0h,003h,0e0h,003h,0e0h,000h,0e0h,003h,0c0h,007h,0c0h,00dh,0c0h,001h	; 3ba0  ................
	defb 0e0h,000h,0f8h,000h,0feh,000h,0ffh,000h,080h,000h,000h,00dh,000h,03fh,000h,0ffh	; 3bb0  .............?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,0feh,0ddh,089h,031h,07bh,07dh,0efh,0eeh	; 3bc0  ...........1{}..
	defb 0eeh,064h,06dh,071h,0beh,0cfh,0f1h,0eeh,0deh,0dch,0ech,0f4h,07ah,03eh,05fh,02fh	; 3bd0  .dmq........z>_/
	defb 000h,01eh,000h,03ch,000h,07ch,000h,078h,000h,098h,001h,0e0h,001h,0f0h,000h,0f0h	; 3be0  ...<.|.x........
	defb 0c4h,08ch,0c0h,0c8h,0e4h,00ch,02eh,027h,00fh,000h,006h,0c0h,004h,0e0h,000h,0c0h	; 3bf0  .......'........
	defb 000h,081h,000h,041h,000h,063h,000h,0eeh,000h,0eeh,000h,09ch,000h,00ch,000h,018h	; 3c00  ...A.c..........
	defb 000h,078h,000h,0b4h,001h,054h,001h,06ch,001h,0e8h,001h,0d8h,001h,0d0h,003h,080h	; 3c10  .x...T.l........
	defb 003h,080h,003h,0c0h,007h,0c0h,00fh,000h,01fh,000h,03fh,000h,03fh,000h,03fh,000h	; 3c20  ..........?.?.?.
	defb 03fh,000h,03fh,000h,01fh,000h,01fh,000h,01fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 3c30  ?.?.......?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c40  ................
	defb 0ffh,000h,07fh,000h,03fh,000h,03fh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h	; 3c50  ....?.?.....?...
	defb 01fh,080h,01fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h,080h,080h,046h,046h	; 3c60  ....?.........FF
	defb 047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,000h,046h,0c7h,047h,006h,006h,044h	; 3c70  G..DF.....F.G..D
	defb 047h,047h,080h,080h,080h,000h,080h,080h,080h,080h,080h,080h,0fbh,000h,0f0h,000h	; 3c80  GG..............
	defb 0e0h,004h,080h,007h,080h,013h,0c0h,00fh,080h,007h,000h,003h,000h,03fh,000h,01fh	; 3c90  .............?..
	defb 080h,00fh,0c0h,003h,0e0h,000h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,001h	; 3ca0  ................
	defb 0f0h,001h,0f0h,003h,0f0h,001h,0f0h,000h,0f0h,000h,0e0h,001h,0e0h,002h,0e0h,001h	; 3cb0  ................
	defb 0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 3cc0  ................
	defb 0f8h,000h,0f0h,001h,0e0h,003h,080h,007h,000h,007h,000h,033h,000h,03ch,000h,03fh	; 3cd0  ...........3.<.?
	defb 000h,01bh,000h,00ch,000h,03ch,000h,02eh,000h,02eh,080h,007h,0f8h,000h,060h,000h	; 3ce0  .....<........`.
	defb 000h,00dh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0feh,0feh,0ddh,009h	; 3cf0  ...?............
	defb 031h,07bh,07fh,0efh,0ech,0ddh,0dbh,08fh,0f0h,07eh,08eh,070h,0f4h,0e4h,0eeh,0deh	; 3d00  1{.......~.p....
	defb 05fh,0bfh,0dfh,0efh,000h,077h,000h,0f3h,000h,0f1h,000h,0e0h,000h,0c0h,004h,0c0h	; 3d10  _....w..........
	defb 00ch,080h,00ch,080h,01eh,000h,01eh,080h,01eh,000h,03eh,000h,07fh,000h,07fh,000h	; 3d20  ..........>.....
	defb 03fh,000h,01fh,000h,03fh,000h,01fh,000h,00fh,0c0h,007h,0e0h,007h,0c0h,007h,080h	; 3d30  ?...?...........
	defb 006h,040h,000h,060h,0e0h,0e3h,087h,003h,006h,03ch,09ah,066h,000h,0e4h,000h,0cch	; 3d40  .@.`.....<.f....
	defb 000h,098h,000h,078h,001h,030h,003h,000h,007h,000h,07fh,000h,07fh,000h,07fh,000h	; 3d50  ...x.0..........
	defb 03fh,000h,03fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,0c0h,007h,0c0h,007h,0c0h	; 3d60  ?.?.............
	defb 003h,0e0h,003h,0e0h,001h,0f0h,001h,0f0h,001h,0f8h,000h,064h,000h,03eh,000h,07ch	; 3d70  ...........d.>.|
	defb 000h,078h,000h,01ch,000h,03ch,000h,03eh,000h,017h,080h,010h,0ffh,000h,0ffh,000h	; 3d80  .x...<.>........
	defb 0ffh,000h,0ffh,000h,0cfh,000h,087h,000h,003h,010h,003h,030h,003h,060h,007h,0c0h	; 3d90  ...........0.`..
	defb 00fh,080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 3da0  ....?...........
	defb 0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h	; 3db0  ........?.......
	defb 080h,080h,046h,046h,047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,044h,046h,047h	; 3dc0  ..FFG..DF....DFG
	defb 047h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 3dd0  G...............
	defb 0ffh,000h,0feh,000h,0f8h,000h,0e0h,000h,0c0h,001h,0c0h,007h,0e0h,003h,0c0h,001h	; 3de0  ................
	defb 080h,007h,080h,01fh,080h,00fh,0c0h,006h,0e0h,000h,0f0h,000h,0f8h,000h,0fch,000h	; 3df0  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h,0e0h,001h,0e0h,003h	; 3e00  ................
	defb 0e0h,003h,0f0h,001h,0f0h,001h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h,0feh,000h	; 3e10  ................
	defb 0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,0f0h,003h,0f0h,003h	; 3e20  ................
	defb 0f0h,001h,0e0h,003h,0c0h,007h,0c0h,00dh,0c0h,001h,0e0h,000h,0f8h,000h,0feh,000h	; 3e30  ................
	defb 080h,000h,000h,00dh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh	; 3e40  .....?..........
	defb 0feh,0ddh,089h,031h,07bh,07dh,0efh,0eeh,0eeh,064h,06dh,071h,0beh,0cfh,0f1h,0eeh	; 3e50  ...1{}...dmq....
	defb 0deh,0dch,0ech,0f4h,0f8h,07ch,07ch,03dh,000h,03dh,000h,01ch,000h,01ch,000h,03ch	; 3e60  .....||=.=.....<
	defb 000h,078h,000h,078h,000h,078h,001h,078h,001h,098h,000h,060h,000h,07eh,000h,09eh	; 3e70  .x.x.x.x...`.~..
	defb 001h,0b8h,001h,0bch,000h,02ch,000h,02eh,00fh,000h,006h,0c0h,004h,0e0h,000h,0c0h	; 3e80  .....,..........
	defb 000h,081h,000h,041h,000h,063h,000h,0eeh,000h,0eeh,000h,09ch,000h,00ch,000h,018h	; 3e90  ...A.c..........
	defb 000h,078h,001h,0b4h,001h,054h,001h,06ch,001h,0e8h,001h,0d8h,001h,0d0h,003h,080h	; 3ea0  .x...T.l........
	defb 003h,080h,007h,0c0h,007h,0c0h,00fh,000h,01fh,000h,03fh,000h,07fh,000h,07fh,000h	; 3eb0  ..........?.....
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h	; 3ec0  ....?.?.?.?.....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ed0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,0ffh,000h,03fh,000h,01fh,000h,01fh,080h	; 3ee0  ..........?.....
	defb 01fh,080h,01fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h,080h,080h,046h,046h	; 3ef0  ....?.........FF
	defb 047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,000h,046h,0c7h,047h,006h,006h,044h	; 3f00  G..DF.....F.G..D
	defb 000h,080h,080h,080h,080h,000h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h	; 3f10  ................
	defb 0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,0f0h,001h,0e0h,003h	; 3f20  ................
	defb 0e0h,007h,0e0h,003h,0e0h,003h,0e0h,007h,0e0h,006h,0e0h,002h,0f0h,000h,0f8h,000h	; 3f30  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0f8h,000h,0f8h,001h,0f0h,001h,0f0h,003h,0f0h,003h	; 3f40  ................
	defb 0f0h,001h,0f8h,001h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 3f50  ................
	defb 0f0h,000h,0f0h,001h,0e0h,003h,0c0h,007h,080h,007h,080h,033h,000h,03ch,000h,03fh	; 3f60  ...........3.<.?
	defb 000h,01bh,000h,00ch,000h,03ch,000h,02eh,080h,02eh,0c0h,007h,0e0h,000h,080h,000h	; 3f70  .....<..........
	defb 000h,00dh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,0feh,0feh,0ddh,089h	; 3f80  ...?............
	defb 031h,07fh,077h,076h,037h,03bh,018h,01fh,02fh,0f1h,0f4h,0f0h,0f8h,0fah,0feh,0fah	; 3f90  1.wv7;../.......
	defb 0feh,0fbh,0ffh,0fbh,000h,07bh,000h,0f3h,000h,0f1h,000h,0e0h,000h,0c0h,000h,0c0h	; 3fa0  .....{..........
	defb 00ch,080h,00ch,080h,01eh,000h,01eh,080h,01eh,000h,03fh,000h,07fh,000h,07fh,000h	; 3fb0  ..........?.....
	defb 07fh,000h,03fh,000h,01ch,000h,008h,000h,000h,0c1h,000h,0e1h,000h,0c3h,000h,083h	; 3fc0  ..?.............
	defb 000h,046h,000h,06eh,0eeh,0e2h,084h,004h,00ch,01ch,098h,0c8h,001h,058h,001h,058h	; 3fd0  .F.n.........X.X
	defb 001h,018h,001h,030h,001h,0f8h,001h,0f8h,001h,020h,001h,030h,001h,060h,003h,060h	; 3fe0  ...0..... .0.`.`
	defb 003h,060h,003h,0e0h,003h,0e0h,003h,000h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0e0h	; 3ff0  .`..............
	defb 003h,0e0h,003h,0e0h,001h,0f0h,001h,0f8h,000h,078h,000h,064h,000h,03eh,000h,07ch	; 4000  .........x.d.>.|
	defb 000h,078h,000h,01ch,000h,03ch,000h,03eh,000h,017h,080h,010h,07fh,000h,03fh,000h	; 4010  .x...<.>......?.
	defb 03fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h	; 4020  ?.?.?.?.........
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,080h,080h,080h,080h	; 4030  ......?.?.......
	defb 080h,080h,046h,046h,047h,006h,006h,044h,046h,0c7h,0c7h,086h,006h,044h,046h,047h	; 4040  ..FFG..DF....DFG
	defb 047h,006h,006h,044h,080h,080h,000h,080h,000h,000h,080h,080h,080h,080h,080h,080h	; 4050  G..D............
	defb 0ffh,000h,0fch,000h,0f0h,000h,0e0h,000h,0c0h,003h,0c0h,007h,0e0h,003h,0e0h,001h	; 4060  ................
	defb 0c0h,003h,080h,007h,080h,00fh,080h,003h,0c0h,000h,0f0h,000h,0f0h,000h,0f8h,000h	; 4070  ................
	defb 0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,001h	; 4080  ................
	defb 0f0h,000h,0f0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h	; 4090  ................
	defb 0f8h,000h,0f0h,000h,0f0h,000h,0e0h,001h,0c0h,003h,0c0h,003h,080h,003h,080h,00ch	; 40a0  ................
	defb 080h,00fh,080h,00fh,0c0h,006h,080h,003h,080h,00fh,080h,00bh,080h,00bh,0c0h,001h	; 40b0  ................
	defb 0c0h,000h,000h,000h,000h,00fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 40c0  ................
	defb 0ffh,0ffh,0ddh,008h,032h,077h,06fh,09fh,0bch,07bh,071h,03ah,05ch,08eh,077h,0fbh	; 40d0  ....2wo..{q:\.w.
	defb 0f8h,064h,09eh,0beh,0dfh,0dfh,0efh,0f7h,000h,077h,000h,0f3h,000h,0e1h,000h,0e0h	; 40e0  .d.......w......
	defb 000h,0c0h,000h,0c0h,000h,0c0h,008h,080h,00ch,000h,00ch,0e0h,00ch,0c0h,00eh,000h	; 40f0  ................
	defb 01eh,000h,01eh,080h,00fh,080h,007h,0c0h,07fh,000h,03fh,000h,01fh,000h,00fh,080h	; 4100  ..........?.....
	defb 007h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0a0h,007h,080h,00fh,080h	; 4110  ................
	defb 01fh,000h,01fh,000h,01fh,000h,01fh,080h,000h,080h,000h,080h,000h,063h,000h,05eh	; 4120  .............c.^
	defb 000h,0f0h,000h,0c0h,003h,000h,007h,000h,01fh,000h,03fh,000h,03fh,000h,01fh,000h	; 4130  ..........?.?...
	defb 01fh,000h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h,007h,0c0h,003h,0e0h,003h,0e0h	; 4140  ................
	defb 001h,0f0h,001h,0f0h,000h,0f8h,000h,064h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 4150  .......d.>.|.x..
	defb 000h,03ch,000h,03eh,000h,017h,080h,010h,07fh,000h,03fh,000h,01fh,080h,01fh,000h	; 4160  .<.>......?.....
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4170  ?...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h	; 4180  ........?.......
	defb 07fh,000h,03fh,000h,01fh,000h,03fh,000h,080h,080h,080h,080h,080h,080h,000h,000h	; 4190  ..?...?.........
	defb 047h,000h,080h,000h,046h,0c6h,0c7h,086h,006h,044h,046h,047h,047h,006h,086h,044h	; 41a0  G...F....DFGG..D
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h	; 41b0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0feh,000h	; 41c0  ................
	defb 0feh,000h,0feh,000h,0feh,000h,082h,000h,000h,000h,000h,038h,000h,006h,080h,003h	; 41d0  ...........8....
	defb 0e0h,003h,0f0h,001h,0f0h,000h,0f8h,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h	; 41e0  ................
	defb 0fch,000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 41f0  ................
	defb 0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e0h,000h,0c0h,003h	; 4200  ................
	defb 080h,00fh,000h,01fh,000h,01fh,000h,03fh,000h,05fh,000h,03fh,01fh,03fh,07fh,02bh	; 4210  .......?._.?.?.+
	defb 015h,03eh,03fh,077h,073h,06fh,0efh,0dfh,09dh,01fh,03bh,077h,077h,077h,077h,03bh	; 4220  .>?wso....;wwww;
	defb 03ch,01eh,01eh,00fh,080h,00fh,080h,007h,080h,007h,080h,00fh,080h,00fh,000h,01eh	; 4230  <...............
	defb 000h,01eh,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch,000h,01ch,000h,016h	; 4240  .....>.|.x......
	defb 000h,01ah,081h,004h,00fh,000h,007h,000h,003h,0c0h,001h,0f0h,001h,0e8h,000h,0f0h	; 4250  ................
	defb 000h,0f8h,000h,0fch,000h,0f4h,000h,0f8h,000h,0f8h,000h,0e8h,000h,0d4h,000h,0bch	; 4260  ................
	defb 000h,078h,001h,0e8h,001h,090h,000h,0e0h,000h,0deh,000h,0deh,000h,0bch,000h,08ch	; 4270  .x..............
	defb 000h,0c0h,001h,0c0h,003h,0e0h,003h,0e0h,003h,0f0h,001h,0f0h,001h,070h,001h,0f8h	; 4280  .............p..
	defb 001h,0f8h,000h,078h,078h,038h,038h,03ch,03ch,07ch,07ch,004h,000h,03eh,000h,07ch	; 4290  ...xx88<<||..>.|
	defb 000h,078h,001h,01ch,081h,01ch,080h,016h,080h,01ah,0c0h,004h,080h,080h,080h,080h	; 42a0  .x..............
	defb 080h,080h,080h,046h,046h,047h,006h,044h,080h,046h,0c7h,0c7h,086h,0c4h,080h,046h	; 42b0  ...FFG.D.F.....F
	defb 0c7h,047h,006h,044h,080h,047h,047h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 42c0  .G.D.GG.........
	defb 0ffh,000h,0fch,000h,0f8h,000h,0f0h,000h,0e0h,001h,0e0h,007h,0e0h,003h,0c0h,001h	; 42d0  ................
	defb 080h,007h,080h,01fh,080h,00fh,0c0h,006h,0e0h,000h,0f0h,000h,0f8h,000h,0f0h,000h	; 42e0  ................
	defb 0f0h,001h,0e0h,001h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h,0e0h,001h,0e0h,002h	; 42f0  ................
	defb 0e0h,003h,0e0h,003h,0f0h,001h,0f8h,000h,0fch,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4300  ................
	defb 0fch,000h,0f8h,000h,0f0h,000h,0f0h,001h,0e0h,003h,0e0h,003h,0e0h,002h,0f0h,000h	; 4310  ................
	defb 080h,000h,000h,00dh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh	; 4320  .....?..........
	defb 0feh,0ddh,089h,031h,07bh,07fh,0efh,0ech,0ddh,0dbh,08fh,0f0h,07eh,08eh,070h,0f4h	; 4330  ...1{.......~.p.
	defb 06fh,0ach,0cfh,07fh,00fh,003h,00fh,01fh,03eh,0d8h,0d1h,061h,0fbh,087h,0c5h,0f4h	; 4340  o.......>..a....
	defb 00fh,000h,007h,0c0h,007h,0e0h,007h,0c0h,007h,080h,007h,040h,000h,060h,000h,0e0h	; 4350  ...........@.`..
	defb 0e3h,087h,003h,006h,03ch,09ah,066h,0e4h,000h,0cch,000h,098h,000h,078h,001h,030h	; 4360  ....<.f......x.0
	defb 001h,000h,003h,000h,07fh,000h,03fh,000h,01fh,000h,007h,080h,003h,060h,001h,0b0h	; 4370  ......?......`..
	defb 001h,0d8h,001h,0d8h,001h,0b8h,001h,070h,003h,020h,007h,0c0h,007h,0c0h,00fh,000h	; 4380  .......p. ......
	defb 00fh,080h,00fh,080h,007h,0c0h,003h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h	; 4390  ................
	defb 083h,000h,003h,010h,003h,030h,003h,060h,007h,0c0h,007h,080h,00fh,000h,01fh,000h	; 43a0  .....0.`........
	defb 03fh,000h,07fh,000h,07fh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,080h,080h	; 43b0  ?...............
	defb 000h,046h,0c7h,044h,080h,000h,046h,0c7h,0c7h,044h,080h,000h,046h,047h,047h,006h	; 43c0  .F.D..F..D..FGG.
	defb 080h,080h,080h,047h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h	; 43d0  ...G............
	defb 0feh,000h,0fch,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,000h,0f0h,001h,0f0h,003h	; 43e0  ................
	defb 0e0h,001h,0e0h,002h,0c0h,001h,080h,007h,080h,01fh,080h,01eh,00ch,00eh,037h,07bh	; 43f0  ..............7{
	defb 065h,05eh,02fh,00ch,080h,002h,0c0h,00eh,080h,006h,080h,00bh,000h,01fh,000h,01ch	; 4400  e^/.............
	defb 000h,016h,080h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4410  ................
	defb 0ffh,000h,0e0h,000h,080h,000h,000h,006h,000h,01fh,000h,03fh,000h,07fh,000h,0ffh	; 4420  ...........?....
	defb 000h,07fh,000h,0ffh,0ffh,0eeh,085h,071h,0fbh,0ffh,09fh,03bh,0bch,0d3h,04fh,0beh	; 4430  .......q...;..O.
	defb 0b9h,063h,01ch,0feh,000h,01eh,000h,0fch,000h,0f3h,000h,003h,000h,0c7h,000h,007h	; 4440  .c..............
	defb 020h,002h,070h,082h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4450   .p.............
	defb 0ffh,000h,00fh,000h,007h,000h,003h,0e0h,003h,0f0h,003h,0e0h,003h,0c0h,003h,0a0h	; 4460  ................
	defb 003h,0b0h,003h,070h,003h,070h,003h,0c0h,004h,080h,000h,000h,000h,001h,000h,080h	; 4470  ...p.p..........
	defb 000h,083h,000h,07eh,000h,03ah,000h,0c6h,000h,08ch,000h,040h,001h,0e0h,007h,0e0h	; 4480  ...~.:.....@....
	defb 007h,0c0h,007h,0c0h,007h,000h,007h,0e0h,007h,0e0h,007h,080h,00fh,0c0h,007h,0c0h	; 4490  ................
	defb 003h,0e0h,003h,070h,0f9h,000h,000h,000h,000h,002h,000h,04eh,000h,0f8h,001h,0e0h	; 44a0  ...p.......N....
	defb 007h,080h,01fh,000h,080h,080h,080h,080h,080h,080h,046h,046h,047h,006h,006h,044h	; 44b0  ..........FFG..D
	defb 046h,0c7h,0c7h,086h,006h,000h,046h,047h,047h,006h,006h,044h,080h,080h,047h,000h	; 44c0  F.....FGG..D..G.
	defb 000h,000h,080h,080h,047h,047h,080h,080h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h	; 44d0  ....GG..........
	defb 0f8h,000h,0f0h,000h,0f0h,001h,0f0h,003h,0f0h,001h,0e0h,003h,0e0h,007h,0e0h,003h	; 44e0  ................
	defb 0e0h,003h,0e0h,007h,0e0h,006h,0e0h,001h,0e0h,003h,0c0h,007h,080h,007h,000h,003h	; 44f0  ................
	defb 000h,001h,000h,07eh,000h,03fh,000h,01fh,000h,00ch,080h,001h,0c0h,001h,0f0h,000h	; 4500  ...~.?..........
	defb 0f0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0e0h,001h	; 4510  ................
	defb 0c0h,003h,080h,007h,000h,007h,000h,033h,000h,03ch,000h,03fh,080h,01bh,000h,00ch	; 4520  .......3.<.?....
	defb 000h,03ch,000h,02eh,000h,02eh,080h,007h,0c0h,000h,000h,000h,000h,00dh,000h,03fh	; 4530  .<.............?
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,0feh,0feh,0ddh,089h,031h,07bh,0ffh,0efh	; 4540  ............1{..
	defb 0d7h,097h,01bh,0bfh,0c2h,0edh,075h,0b1h,008h,0fah,0feh,0fbh,0ffh,0fbh,07fh,07bh	; 4550  ......u........{
	defb 000h,07bh,000h,0f3h,000h,0f1h,000h,0e0h,000h,0c0h,004h,0c0h,00ch,080h,00ch,080h	; 4560  .{..............
	defb 00ch,000h,01eh,080h,01eh,000h,03eh,000h,03fh,000h,07fh,000h,03fh,000h,03fh,000h	; 4570  ......>.?...?.?.
	defb 01fh,000h,00fh,000h,007h,0c0h,007h,0e0h,007h,0c0h,007h,080h,003h,040h,003h,060h	; 4580  .............@.`
	defb 003h,0e0h,003h,0e0h,003h,080h,007h,000h,00fh,000h,007h,080h,007h,0c0h,007h,060h	; 4590  ...............`
	defb 003h,0a0h,003h,0a0h,001h,040h,000h,020h,000h,030h,000h,0feh,000h,0fbh,000h,080h	; 45a0  .....@. .0......
	defb 000h,000h,000h,000h,01fh,000h,01fh,000h,00fh,000h,00fh,080h,00fh,080h,007h,0c0h	; 45b0  ................
	defb 007h,0c0h,007h,0c0h,003h,0e0h,003h,0e0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,064h	; 45c0  ...............d
	defb 000h,03eh,000h,07ch,000h,078h,000h,01ch,000h,03ch,000h,03eh,000h,017h,080h,010h	; 45d0  .>.|.x...<.>....
	defb 0ffh,000h,0ffh,000h,0fch,000h,000h,000h,000h,000h,000h,071h,000h,0feh,000h,001h	; 45e0  ...........q....
	defb 000h,000h,000h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 45f0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 4600  ................
	defb 07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h	; 4610  ..........?.?...
	defb 0ffh,000h,00fh,000h,003h,000h,001h,060h,000h,098h,000h,004h,000h,002h,000h,004h	; 4620  .......`........
	defb 000h,098h,001h,060h,003h,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4630  ...`............
	defb 080h,080h,080h,080h,080h,080h,000h,000h,047h,080h,080h,080h,046h,0c6h,0c7h,006h	; 4640  ........G...F...
	defb 006h,044h,046h,0c7h,047h,006h,006h,044h,000h,047h,000h,080h,080h,080h,080h,080h	; 4650  .DF.G..D.G......
	defb 080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h	; 4660  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h	; 4670  ................
	defb 0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,0e0h,003h,0c0h,001h,080h,00eh,000h,038h	; 4680  ...............8
	defb 000h,060h,083h,000h,0e0h,000h,0c0h,003h,080h,00fh,000h,01fh,000h,03fh,000h,07fh	; 4690  .`...........?..
	defb 000h,01fh,000h,03fh,07fh,0ffh,0ffh,0afh,017h,03ah,07dh,0dfh,0ceh,09fh,05fh,0dfh	; 46a0  ...?.....:}..._.
	defb 01bh,03fh,077h,06fh,000h,06fh,000h,06fh,000h,06fh,000h,037h,000h,038h,000h,01dh	; 46b0  .?wo.o.o.o.7.8..
	defb 080h,01dh,080h,00eh,0c0h,00eh,0c0h,007h,0c0h,00fh,080h,00fh,080h,01eh,080h,01eh	; 46c0  ................
	defb 080h,01ch,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch,000h,01ch,080h,016h	; 46d0  .....>.|.x......
	defb 080h,01ah,080h,004h,01fh,000h,007h,000h,003h,0c0h,003h,0f0h,003h,0e0h,003h,0f0h	; 46e0  ................
	defb 001h,0f0h,001h,0f8h,0f0h,0f0h,0e1h,0b7h,056h,0fbh,0ffh,0cfh,000h,063h,000h,0e0h	; 46f0  ........V....c..
	defb 000h,080h,00fh,080h,01fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,0c0h,007h,0c0h	; 4700  ................
	defb 007h,0e0h,003h,0e0h,003h,0f0h,003h,0f0h,001h,0f0h,001h,0f8h,001h,0f8h,001h,078h	; 4710  ...............x
	defb 001h,038h,000h,038h,000h,03ch,000h,07ch,000h,07ch,000h,004h,000h,03eh,000h,07ch	; 4720  .8.8.<.|.|...>.|
	defb 000h,078h,000h,01ch,000h,01ch,000h,016h,000h,01ah,0c1h,004h,0ffh,000h,0ffh,000h	; 4730  .x..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0c1h,000h,000h,008h,000h,01ch,000h,07eh	; 4740  ...............~
	defb 000h,0feh,000h,0f8h,001h,0c0h,003h,000h,01fh,000h,01fh,080h,01fh,000h,03fh,000h	; 4750  ..............?.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h	; 4760  ................
	defb 080h,080h,046h,046h,000h,080h,080h,080h,046h,0c6h,047h,006h,006h,044h,046h,047h	; 4770  ..FF....F.G..DFG
	defb 047h,006h,086h,044h,080h,047h,047h,080h,000h,000h,080h,080h,080h,080h,080h,080h	; 4780  G..D.GG.........
	defb 087h,000h,000h,060h,000h,03ah,000h,00fh,080h,003h,0c0h,000h,0f0h,000h,0f0h,001h	; 4790  ...`.:..........
	defb 0e0h,003h,0e0h,002h,0c0h,004h,0c0h,006h,0c0h,003h,0e0h,000h,0f0h,000h,0fch,000h	; 47a0  ................
	defb 0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 47b0  ................
	defb 0f0h,000h,060h,003h,000h,00fh,000h,09fh,000h,0bfh,000h,07fh,000h,09fh,000h,0bfh	; 47c0  ..`.............
	defb 07fh,0ffh,0ffh,0afh,017h,0fah,07dh,03fh,000h,03eh,000h,01fh,000h,01fh,080h,01fh	; 47d0  ......}?.>......
	defb 080h,01bh,000h,03fh,000h,077h,000h,06fh,000h,06fh,000h,06fh,000h,06fh,000h,037h	; 47e0  ...?.w.o.o.o.o.7
	defb 000h,038h,080h,01dh,080h,01ch,080h,00eh,0c0h,00eh,0c0h,007h,080h,00fh,080h,00fh	; 47f0  .8..............
	defb 080h,01eh,000h,01eh,000h,01ch,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 4800  .........>.|.x..
	defb 000h,01ch,080h,016h,080h,01ah,0c0h,004h,01fh,000h,007h,000h,003h,0c0h,001h,0f0h	; 4810  ................
	defb 001h,0e0h,001h,0f0h,001h,0f0h,001h,0f8h,001h,0e0h,000h,0f0h,000h,0f8h,000h,08ah	; 4820  ................
	defb 000h,077h,000h,0fbh,000h,0fbh,000h,0dfh,000h,06fh,000h,0e7h,000h,082h,000h,080h	; 4830  .w.......o......
	defb 000h,000h,019h,000h,00fh,080h,007h,080h,007h,0c0h,003h,0e0h,001h,0f0h,001h,0f0h	; 4840  ................
	defb 001h,0f8h,000h,0f8h,000h,0fch,000h,07ch,03ch,01eh,01eh,01eh,002h,01fh,03eh,03ch	; 4850  .......|<.....><
	defb 000h,00eh,080h,00eh,0c0h,00bh,0c0h,00dh,040h,002h,060h,000h,079h,000h,0ffh,000h	; 4860  ........@.`.y...
	defb 0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,080h,001h,060h,000h,0f8h,000h,07eh	; 4870  ...........`...~
	defb 000h,03eh,000h,018h,000h,000h,041h,000h,0e7h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4880  .>....A.........
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,07fh,000h	; 4890  ........?.?.....
	defb 07fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 48a0  ..?.?.?.........
	defb 080h,080h,080h,080h,080h,080h,000h,000h,080h,080h,080h,000h,046h,046h,047h,006h	; 48b0  ............FFG.
	defb 006h,044h,046h,0c7h,0c7h,086h,006h,000h,000h,047h,047h,006h,006h,044h,080h,000h	; 48c0  .DF......GG..D..
	defb 047h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0ffh,000h	; 48d0  G...............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h	; 48e0  ................
	defb 0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h	; 48f0  ................
	defb 0ffh,000h,0ffh,000h,0f0h,000h,0e0h,000h,080h,003h,000h,007h,000h,06fh,000h,01fh	; 4900  .............o..
	defb 080h,007h,080h,00fh,000h,01fh,000h,03fh,000h,03fh,000h,02bh,000h,005h,080h,006h	; 4910  .......?.?.+....
	defb 0c0h,007h,0c0h,003h,0e0h,003h,0e0h,001h,0f0h,000h,0f0h,000h,0e0h,001h,0e0h,001h	; 4920  ................
	defb 0c0h,003h,0c0h,003h,0c0h,006h,0c0h,006h,0c0h,006h,0c0h,007h,0c0h,003h,0e0h,003h	; 4930  ................
	defb 0e0h,003h,0c0h,003h,0c0h,003h,080h,007h,080h,00fh,080h,00fh,080h,00fh,000h,01fh	; 4940  ................
	defb 000h,01eh,000h,004h,000h,01fh,000h,03eh,000h,03ch,000h,00ch,080h,01eh,080h,016h	; 4950  .......>.<......
	defb 080h,014h,0c0h,008h,007h,000h,001h,0c0h,000h,0f0h,000h,0fch,000h,0f8h,000h,0fch	; 4960  ................
	defb 000h,0fch,000h,0feh,0f8h,0fch,0feh,0e2h,0ddh,0beh,07eh,0f7h,0fbh,0ffh,0fch,0fch	; 4970  ..........~.....
	defb 0d8h,0f8h,0b8h,07ch,0fch,0feh,0feh,07fh,08fh,0dfh,0cfh,0efh,000h,0c7h,000h,0c3h	; 4980  ...|............
	defb 000h,081h,000h,081h,000h,001h,018h,000h,018h,000h,03ch,000h,01eh,000h,03eh,000h	; 4990  ..........<...>.
	defb 03eh,000h,07eh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49a0  >.~.?.?.........
	defb 0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h	; 49b0  ..........?.?...
	defb 007h,000h,001h,080h,000h,0e0h,000h,078h,000h,02eh,000h,01dh,000h,0bbh,000h,0f1h	; 49c0  .......x........
	defb 000h,0e0h,000h,040h,007h,000h,01fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 49d0  ...@........?.?.
	defb 01fh,000h,01fh,000h,01fh,000h,00fh,080h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h	; 49e0  ................
	defb 003h,0e0h,003h,0e0h,001h,0f0h,001h,0f0h,000h,078h,000h,004h,000h,03eh,000h,07ch	; 49f0  .........x...>.|
	defb 000h,078h,000h,01ch,000h,01ch,000h,016h,000h,01ah,080h,004h,0ffh,000h,0ffh,000h	; 4a00  .x..............
	defb 0ffh,000h,0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,080h,001h,0e0h,000h,0f8h	; 4a10  ................
	defb 000h,07eh,000h,03eh,000h,018h,080h,000h,0c1h,000h,0e7h,000h,080h,080h,080h,080h	; 4a20  .~.>............
	defb 080h,080h,000h,000h,000h,000h,080h,000h,046h,0c6h,0c7h,086h,006h,044h,046h,047h	; 4a30  ........F....DFG
	defb 047h,086h,086h,044h,080h,080h,080h,000h,047h,047h,080h,080h,080h,080h,080h,080h	; 4a40  G..D....GG......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0ffh,000h	; 4a50  ................
	defb 0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h	; 4a60  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h	; 4a70  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h	; 4a80  ................
	defb 0feh,000h,0feh,000h,0feh,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4a90  ................
	defb 0e0h,000h,0c0h,003h,080h,00fh,000h,01fh,000h,01fh,000h,03fh,000h,01fh,000h,01fh	; 4aa0  ...........?....
	defb 03fh,03fh,07fh,07fh,027h,02ah,00dh,01fh,01eh,01fh,01fh,01fh,01bh,03fh,077h,06fh	; 4ab0  ??..'*.......?wo
	defb 06fh,06fh,06fh,037h,038h,01dh,01dh,00eh,080h,00eh,080h,007h,080h,00fh,080h,00fh	; 4ac0  ooo78...........
	defb 000h,01eh,000h,01eh,000h,01ch,000h,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 4ad0  .........>.|.x..
	defb 000h,01ch,000h,016h,000h,01ah,088h,004h,00fh,000h,007h,000h,003h,0c0h,003h,0f0h	; 4ae0  ................
	defb 001h,0e0h,001h,0f0h,001h,0f0h,000h,0f8h,000h,0e0h,001h,0f0h,000h,0f8h,000h,088h	; 4af0  ................
	defb 001h,070h,001h,0f0h,001h,0f8h,001h,0f8h,001h,058h,001h,0d8h,001h,098h,000h,09ch	; 4b00  .p.......X......
	defb 000h,01ch,000h,00ch,000h,08ch,000h,08eh,0d6h,0c6h,0e2h,0e4h,0f7h,0f3h,0f3h,0fbh	; 4b10  ................
	defb 0f9h,079h,039h,039h,03ch,07ch,07ch,004h,000h,03eh,000h,07ch,000h,078h,000h,01ch	; 4b20  .y99<||..>.|.x..
	defb 000h,01ch,000h,016h,000h,01ah,0c0h,004h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 4b30  ............?.?.
	defb 01fh,000h,01fh,000h,01fh,000h,01fh,080h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h	; 4b40  ................
	defb 007h,080h,003h,060h,003h,0e0h,001h,0f0h,001h,070h,000h,078h,000h,078h,000h,07ch	; 4b50  ...`.....p.x.x.|
	defb 000h,03ch,000h,038h,001h,030h,003h,020h,080h,080h,080h,080h,080h,080h,000h,046h	; 4b60  .<.8.0. .......F
	defb 080h,080h,080h,080h,046h,0c6h,047h,006h,080h,080h,046h,047h,047h,086h,0c7h,047h	; 4b70  ....F.G...FGG..G
	defb 080h,080h,047h,006h,0c4h,000h,080h,080h,080h,000h,044h,080h,0ffh,000h,0ffh,000h	; 4b80  ..G.......D.....
	defb 0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f8h,000h,0f8h,000h,0f0h,001h,0f0h,000h	; 4b90  ................
	defb 0e0h,003h,0e0h,007h,0e0h,000h,0f0h,000h,0f8h,000h,0feh,000h,0e0h,000h,0c0h,003h	; 4ba0  ................
	defb 080h,00fh,000h,01fh,000h,03fh,000h,07fh,000h,03fh,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bb0  .....?...?......
	defb 077h,0c4h,01bh,03fh,000h,02fh,000h,02fh,000h,037h,000h,037h,000h,013h,080h,006h	; 4bc0  w..?././.7.7....
	defb 080h,007h,0c0h,006h,0c0h,006h,0c0h,006h,0e0h,003h,0e0h,001h,0f0h,000h,0f8h,000h	; 4bd0  ................
	defb 0fch,000h,0ffh,000h,01fh,000h,00fh,000h,007h,0c0h,003h,0e0h,003h,0e0h,003h,0e0h	; 4be0  ................
	defb 003h,0e0h,003h,0e0h,003h,0c0h,003h,0c0h,007h,0c0h,007h,080h,003h,060h,003h,0e0h	; 4bf0  .............`..
	defb 003h,0e0h,003h,060h,001h,070h,001h,0b0h,001h,0b0h,001h,0b0h,000h,0c0h,000h,0f0h	; 4c00  ...`.p..........
	defb 000h,0feh,000h,0ffh,0ffh,0ffh,077h,080h,07fh,003h,030h,030h,038h,038h,000h,030h	; 4c10  ......w...0088.0
	defb 030h,038h,038h,038h,001h,038h,001h,038h,000h,038h,000h,03ch,000h,03ch,000h,038h	; 4c20  0888.8.8.8.<.<.8
	defb 001h,030h,083h,020h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,01fh,000h	; 4c30  .0. ............
	defb 007h,000h,003h,080h,003h,0e0h,001h,0f0h,001h,0f0h,001h,070h,000h,070h,000h,070h	; 4c40  ...........p.p.p
	defb 000h,0f4h,000h,0f6h,0f7h,07ah,03bh,077h,0fah,0bah,09ch,000h,021h,000h,0ffh,000h	; 4c50  .....z;w....!...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4c60  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h	; 4c70  ..........?.?...
	defb 00fh,000h,007h,0c0h,007h,000h,00fh,000h,07fh,000h,0ffh,000h,046h,000h,080h,080h	; 4c80  ............F...
	defb 080h,080h,046h,046h,080h,080h,080h,080h,046h,0c6h,006h,006h,047h,047h,000h,006h	; 4c90  ..FF....F...GG..
	defb 086h,006h,047h,000h,080h,006h,006h,080h,080h,080h,000h,044h,044h,080h,080h,080h	; 4ca0  ..G........DD...
	defb 0f8h,000h,0f0h,000h,0f0h,002h,0f0h,003h,0f0h,001h,0f0h,000h,0f0h,001h,0f8h,000h	; 4cb0  ................
	defb 0f8h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4cc0  ................
	defb 0c7h,000h,000h,000h,000h,010h,000h,099h,000h,0ech,000h,076h,000h,09fh,000h,0ffh	; 4cd0  ...........v....
	defb 000h,01fh,000h,027h,000h,01fh,000h,007h,080h,001h,0e0h,000h,0f0h,000h,0feh,000h	; 4ce0  ...'............
	defb 0ffh,000h,07fh,000h,01fh,000h,007h,000h,003h,080h,001h,0e0h,000h,0f8h,000h,0fch	; 4cf0  ................
	defb 0feh,0ffh,0f9h,0f6h,0ech,06bh,007h,007h,080h,00fh,080h,00fh,080h,00dh,080h,00eh	; 4d00  .....k..........
	defb 080h,007h,0c0h,007h,0c0h,003h,0e0h,001h,0f0h,000h,0f0h,001h,0f8h,000h,0f8h,000h	; 4d10  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0f8h,001h,0f0h,001h,0f0h,001h	; 4d20  ................
	defb 0f0h,003h,0e0h,003h,0e0h,003h,0e0h,007h,0c0h,007h,0c0h,007h,080h,00fh,080h,00fh	; 4d30  ................
	defb 080h,01fh,000h,01fh,000h,03ch,080h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4d40  .....<.0........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,000h,000h,000h,000h	; 4d50  ........?.......
	defb 000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,0f7h,0f0h,0e1h,00fh,0feh,0f8h,0e0h	; 4d60  ................
	defb 000h,018h,001h,0b0h,001h,0b0h,003h,0f0h,003h,060h,003h,060h,003h,0e0h,007h,0e0h	; 4d70  .........`.`....
	defb 007h,0c0h,007h,0c0h,00fh,0c0h,00fh,0c0h,00fh,080h,00fh,080h,01fh,080h,01fh,080h	; 4d80  ................
	defb 01fh,080h,01fh,000h,01fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 4d90  ......?.?.?.....
	defb 0f8h,000h,0c0h,000h,000h,003h,000h,003h,000h,07fh,000h,0fdh,000h,0ffh,000h,0fch	; 4da0  ................
	defb 000h,0b8h,000h,003h,000h,07ch,000h,0e0h,000h,080h,003h,000h,01fh,000h,07fh,000h	; 4db0  .....|..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c3h,000h	; 4dc0  ................
	defb 001h,000h,000h,00ch,000h,01ch,000h,0fah,000h,0b6h,000h,0b8h,000h,0c2h,000h,0dch	; 4dd0  ................
	defb 000h,0b0h,001h,0c0h,003h,0c0h,00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4de0  ................
	defb 080h,080h,080h,080h,080h,080h,046h,046h,000h,000h,080h,080h,046h,0c6h,0c7h,006h	; 4df0  ......FF....F...
	defb 080h,080h,046h,0c7h,047h,086h,044h,000h,047h,047h,000h,047h,044h,000h,080h,080h	; 4e00  ..F.G.D.GG.GD...
	defb 080h,080h,080h,080h,0ffh,000h,080h,000h,000h,000h,000h,062h,000h,07fh,000h,003h	; 4e10  ...........b....
	defb 080h,000h,0f0h,001h,0e0h,001h,0e0h,002h,0c0h,002h,0c0h,006h,0c0h,007h,0c0h,003h	; 4e20  ................
	defb 0e0h,000h,0f0h,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4e30  ................
	defb 0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0ffh,000h	; 4e40  ................
	defb 0ffh,000h,0ffh,000h,0e0h,000h,0c0h,003h,000h,00fh,000h,01fh,000h,0bfh,000h,07fh	; 4e50  ................
	defb 000h,09fh,000h,0bfh,07fh,0ffh,0ffh,0afh,017h,0fah,07dh,03fh,03eh,01fh,01fh,01fh	; 4e60  ..........}?>...
	defb 01bh,01fh,037h,02fh,000h,06fh,000h,06fh,000h,06fh,000h,037h,000h,039h,000h,00eh	; 4e70  ..7/.o.o.o.7.9..
	defb 080h,000h,0e0h,000h,01fh,000h,007h,000h,001h,0c0h,000h,0f0h,000h,0e0h,000h,0f5h	; 4e80  ................
	defb 000h,0f5h,000h,0fah,0e6h,0f3h,0fbh,089h,077h,0ffh,0f8h,0e0h,000h,060h,003h,0e0h	; 4e90  ........w....`..
	defb 007h,080h,007h,080h,00fh,000h,007h,000h,001h,080h,000h,0e0h,0f8h,0feh,0ffh,0ffh	; 4ea0  ................
	defb 07fh,087h,03bh,03bh,000h,03bh,000h,015h,080h,00ch,080h,019h,080h,006h,0c0h,007h	; 4eb0  ..;;.;..........
	defb 0e0h,002h,0e0h,002h,0f0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ec0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,001h,000h,000h,0c0h	; 4ed0  ................
	defb 000h,0feh,000h,0feh,000h,0fch,000h,01ch,000h,000h,001h,080h,00fh,080h,01fh,080h	; 4ee0  ................
	defb 01fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ef0  ..?.............
	defb 0ffh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,000h,00fh,080h,007h,080h	; 4f00  ....?.?.........
	defb 007h,0c0h,003h,0c0h,003h,0b0h,003h,070h,003h,0e0h,001h,0b0h,000h,078h,000h,07eh	; 4f10  .......p.....x.~
	defb 000h,0ach,001h,020h,003h,000h,0cfh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4f20  ... ............
	defb 0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,006h,006h,006h,006h,046h,046h	; 4f30  ..............FF
	defb 046h,086h,086h,0c6h,046h,0c6h,046h,0c6h,006h,046h,046h,046h,000h,046h,046h,047h	; 4f40  F...F.F..FFF.FFG
	defb 047h,046h,080h,080h,080h,080h,080h,080h,0ffh,000h,0feh,000h,0fch,000h,0c0h,000h	; 4f50  GF..............
	defb 080h,001h,080h,019h,080h,01ch,080h,01eh,080h,01fh,080h,01dh,080h,00dh,0c0h,00eh	; 4f60  ................
	defb 0c0h,00eh,080h,00eh,080h,016h,080h,017h,080h,017h,000h,007h,000h,027h,000h,027h	; 4f70  .............'.'
	defb 000h,013h,000h,04bh,000h,043h,000h,047h,000h,02fh,000h,007h,000h,05fh,000h,047h	; 4f80  ...K.C.G./..._.G
	defb 000h,00eh,000h,03ch,000h,002h,080h,004h,0e0h,000h,0f0h,001h,0f8h,000h,0f0h,001h	; 4f90  ...<............
	defb 0f0h,002h,0f0h,001h,0e0h,002h,0e0h,003h,0c0h,005h,080h,00bh,000h,01fh,000h,027h	; 4fa0  ...............'
	defb 000h,07ah,000h,078h,000h,060h,083h,020h,0ffh,000h,000h,000h,000h,000h,000h,091h	; 4fb0  .z.x.`. ........
	defb 000h,027h,000h,07fh,000h,0fdh,000h,07eh,03eh,0bfh,0dfh,0efh,0f7h,07ah,03fh,03fh	; 4fc0  .'.....~>....z??
	defb 05fh,05fh,02fh,030h,066h,039h,056h,02ch,054h,06ch,03eh,00fh,077h,07bh,0fbh,07ah	; 4fd0  __/0f9V,Tl>.w{.z
	defb 000h,0f9h,000h,078h,000h,0f0h,001h,0f0h,003h,0e0h,007h,0e0h,007h,0c0h,003h,0c0h	; 4fe0  ...x............
	defb 0e0h,0f8h,0a4h,04fh,0efh,071h,030h,020h,0ffh,000h,03fh,000h,01fh,000h,007h,080h	; 4ff0  ...O.q0 ..?.....
	defb 003h,000h,000h,070h,000h,0e0h,000h,078h,0b6h,055h,0fdh,06fh,073h,0f8h,0bfh,0e7h	; 5000  ...p...x.U.os...
	defb 000h,0fch,000h,0fbh,000h,073h,000h,023h,000h,043h,000h,083h,000h,007h,020h,007h	; 5010  .....s.#.C.... .
	defb 060h,007h,000h,007h,000h,00fh,000h,0e0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0abh	; 5020  `...............
	defb 000h,057h,000h,007h,000h,00fh,0c0h,017h,0c0h,00fh,080h,01fh,080h,02eh,000h,01eh	; 5030  .W..............
	defb 000h,03fh,000h,07fh,000h,0fdh,000h,03ah,000h,097h,000h,083h,000h,081h,038h,001h	; 5040  .?.....:......8.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,08fh,000h,007h,000h,007h,020h,007h,060h,007h,0e0h	; 5050  ........... .`..
	defb 001h,060h,000h,080h,000h,07ch,000h,04ah,000h,0dch,000h,024h,000h,000h,000h,0c4h	; 5060  .`...|.J...$....
	defb 000h,07ch,000h,080h,001h,080h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,03fh,000h	; 5070  .|..........?.?.
	defb 03fh,000h,03fh,000h,03fh,000h,01fh,000h,00fh,000h,00fh,0c0h,00fh,0c0h,00fh,0c0h	; 5080  ?.?.?...........
	defb 00fh,0c0h,00fh,080h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,03fh,000h,01fh,000h	; 5090  ..........?.?...
	defb 00fh,000h,003h,0c0h,001h,020h,000h,078h,000h,07ch,000h,08ch,000h,084h,021h,000h	; 50a0  ..... .x.|....!.
	defb 080h,080h,080h,080h,080h,080h,006h,006h,086h,006h,080h,000h,0c6h,086h,086h,0c6h	; 50b0  ................
	defb 046h,046h,046h,0c6h,006h,046h,046h,046h,000h,046h,080h,047h,000h,080h,080h,080h	; 50c0  FFF..FFF.F.G....
	defb 080h,080h,080h,080h,0fch,000h,0f0h,000h,0e0h,000h,0e0h,007h,0e0h,007h,0e0h,007h	; 50d0  ................
	defb 0e0h,007h,0e0h,003h,0c0h,003h,0c0h,00bh,0c0h,00bh,080h,005h,080h,011h,080h,015h	; 50e0  ................
	defb 080h,015h,000h,00ah,022h,02ah,016h,04fh,047h,057h,02fh,01fh,000h,04eh,000h,047h	; 50f0  ...."*.OGW/..N.G
	defb 000h,02fh,000h,037h,000h,01eh,080h,005h,0c0h,000h,0f0h,000h,0ffh,000h,0ffh,000h	; 5100  ./.7............
	defb 0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,000h,091h,027h,07fh	; 5110  ..............'.
	defb 0beh,0dfh,0cfh,0efh,0b7h,0bbh,0bbh,0beh,0dfh,0dfh,0cfh,0e7h,0e7h,0e0h,066h,071h	; 5120  ..............fq
	defb 076h,034h,038h,07ch,01ch,07dh,09dh,03ah,0f6h,00eh,02fh,01fh,080h,00fh,080h,017h	; 5130  v48|.}.:../.....
	defb 080h,00fh,0c0h,007h,0c0h,00bh,0c0h,007h,0e0h,003h,0c0h,005h,080h,00bh,000h,017h	; 5140  ................
	defb 000h,03fh,000h,04eh,000h,0f5h,000h,0f0h,000h,0c0h,006h,040h,00fh,000h,000h,0c0h	; 5150  .?.N.......@....
	defb 000h,080h,000h,0f9h,000h,0f3h,000h,039h,000h,05ah,000h,0aah,0feh,0dfh,0ddh,03eh	; 5160  .......9.Z.....>
	defb 0bfh,0e7h,0fch,0f8h,000h,0d4h,000h,06ch,000h,098h,001h,038h,001h,030h,003h,070h	; 5170  .......l...8.0.p
	defb 003h,070h,003h,0f0h,003h,020h,000h,0c0h,000h,0f8h,000h,0ffh,000h,0ffh,000h,0abh	; 5180  .p... ..........
	defb 000h,057h,000h,00fh,000h,02fh,000h,017h,000h,0aeh,000h,09ch,000h,0a8h,001h,098h	; 5190  .W.../..........
	defb 001h,0b0h,003h,0d0h,003h,0c0h,001h,0f0h,000h,048h,000h,09ch,000h,0deh,000h,0e6h	; 51a0  .........H......
	defb 000h,062h,001h,040h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h	; 51b0  .b.@....?.?.?.?.
	defb 003h,000h,001h,080h,000h,0b8h,000h,0b0h,000h,0f4h,000h,008h,001h,080h,001h,0f8h	; 51c0  ................
	defb 001h,078h,003h,000h,0ffh,000h,07fh,000h,01fh,000h,00fh,000h,00fh,0c0h,00fh,0c0h	; 51d0  .x..............
	defb 00fh,0c0h,00fh,080h,01fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h	; 51e0  ......?.?.......
	defb 0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,006h,006h,086h,006h,000h,046h	; 51f0  ...............F
	defb 046h,086h,086h,0c6h,046h,0c6h,046h,0c6h,006h,0c6h,0c6h,046h,000h,046h,000h,000h	; 5200  F...F.F....F.F..
	defb 080h,046h,080h,080h,080h,080h,080h,080h,0feh,000h,0fch,000h,0f8h,000h,0f0h,001h	; 5210  .F..............
	defb 0f0h,003h,0e0h,002h,0e0h,000h,0e0h,004h,0c0h,004h,0c0h,00ah,0c0h,00bh,080h,005h	; 5220  ................
	defb 080h,013h,080h,011h,000h,009h,000h,027h,021h,011h,04bh,047h,023h,013h,05fh,04fh	; 5230  .......'!.KG#._O
	defb 000h,04fh,000h,023h,000h,05bh,000h,057h,000h,02fh,000h,037h,000h,01fh,080h,006h	; 5240  .O.#.[.W./.7....
	defb 0c0h,000h,0f0h,000h,0f8h,000h,0f8h,001h,0f8h,000h,0f0h,001h,0f0h,002h,0e0h,003h	; 5250  ................
	defb 0c0h,005h,080h,00bh,000h,01fh,000h,027h,000h,07ah,000h,078h,000h,060h,003h,020h	; 5260  .......'.z.x.`. 
	defb 001h,000h,000h,000h,000h,0ech,000h,07dh,000h,03fh,000h,0dfh,000h,0dfh,000h,0efh	; 5270  .......}.?......
	defb 0efh,077h,077h,0bbh,09ch,09eh,0eeh,0c7h,0e7h,0d3h,0edh,0d0h,0e0h,098h,0f8h,070h	; 5280  .ww............p
	defb 0a8h,0d4h,0fah,0ffh,0ffh,0ffh,0d5h,0a0h,000h,015h,000h,04fh,000h,0beh,000h,07ch	; 5290  ...........O...|
	defb 000h,0f8h,001h,070h,003h,0e0h,003h,0c0h,0e0h,0f8h,0a4h,04dh,0ebh,073h,033h,021h	; 52a0  ...p.......M.s3!
	defb 0ffh,000h,01fh,000h,00fh,000h,003h,0c0h,001h,080h,000h,0f8h,000h,070h,000h,098h	; 52b0  .............p..
	defb 0aeh,0d5h,0fdh,0efh,0eeh,01eh,0efh,041h,000h,080h,00ch,0c0h,007h,0c0h,003h,0e0h	; 52c0  .......A........
	defb 000h,0f0h,000h,078h,000h,07eh,000h,03fh,02dh,006h,0b2h,0fah,0f8h,0f8h,07ch,05ch	; 52d0  ...x.~.?-.....|\
	defb 02ch,05ch,02eh,016h,02eh,01eh,02eh,01eh,000h,03fh,000h,07fh,000h,0fdh,000h,03ah	; 52e0  ,\.......?.....:
	defb 000h,0d7h,000h,0c3h,000h,001h,018h,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 52f0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,007h,000h,003h,040h,003h,050h,003h,0f0h	; 5300  ...........@.P..
	defb 003h,0f0h,003h,020h,007h,080h,007h,0e0h,007h,000h,00fh,000h,0ffh,000h,0ffh,000h	; 5310  ... ............
	defb 0ffh,000h,07fh,000h,03fh,000h,01fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,000h	; 5320  ....?...........
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,00fh,000h,003h,0c0h,001h,020h,000h,078h	; 5330  ?............ .x
	defb 000h,07ch,000h,08ch,000h,084h,001h,000h,080h,080h,080h,080h,080h,080h,000h,006h	; 5340  .|..............
	defb 006h,006h,046h,046h,006h,086h,086h,0c6h,046h,0c6h,046h,086h,086h,0c6h,046h,046h	; 5350  ..FF....F.F...FF
	defb 046h,0c6h,046h,047h,047h,046h,000h,046h,047h,080h,080h,080h,0ffh,000h,0ffh,000h	; 5360  F.FGGF.FG.......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h	; 5370  ................
	defb 0fch,000h,0f8h,000h,0f0h,001h,0f0h,003h,080h,003h,000h,007h,000h,04fh,000h,03fh	; 5380  .............O.?
	defb 000h,047h,000h,03eh,000h,04eh,000h,03dh,000h,003h,080h,00fh,080h,017h,080h,00fh	; 5390  .G.>.N.=........
	defb 080h,017h,080h,00bh,0c0h,007h,0e0h,003h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,001h	; 53a0  ................
	defb 0f8h,000h,0f0h,001h,0f0h,002h,0f0h,001h,0f0h,002h,0e0h,003h,0c0h,005h,080h,00bh	; 53b0  ................
	defb 000h,01fh,000h,027h,000h,07ah,000h,078h,000h,060h,003h,020h,0ffh,000h,0feh,000h	; 53c0  ...'.z.x.`. ....
	defb 0fch,000h,0c0h,000h,080h,001h,000h,019h,000h,03ch,000h,03eh,07fh,077h,0f3h,0e9h	; 53d0  .........<.>.w..
	defb 0edh,0d6h,0d5h,0bbh,0adh,067h,07bh,0efh,0e4h,0fah,0fch,0ffh,0efh,0d7h,0f3h,0fbh	; 53e0  .....g{.........
	defb 0fdh,07ch,0fch,078h,001h,0f8h,001h,078h,001h,0f0h,003h,0f0h,003h,0e0h,007h,0e0h	; 53f0  .|.x...x........
	defb 007h,0c0h,003h,0c0h,0e0h,0f8h,0a4h,04fh,0efh,071h,030h,020h,0ffh,000h,000h,000h	; 5400  .......O.q0 ....
	defb 000h,000h,000h,091h,000h,027h,000h,07fh,000h,0fdh,000h,07eh,03eh,0bfh,0dfh,0efh	; 5410  .....'.....~>...
	defb 0f7h,0fah,07fh,07fh,0bfh,097h,067h,0b0h,0cch,06ch,0cch,09ch,0ceh,0e7h,0fbh,0fch	; 5420  ......g..l......
	defb 07fh,0bfh,05fh,00bh,000h,007h,0c0h,007h,080h,00fh,080h,017h,080h,00fh,000h,01fh	; 5430  .._.............
	defb 000h,02eh,000h,01eh,000h,03fh,000h,07fh,000h,0fdh,000h,03ah,000h,097h,000h,083h	; 5440  .....?.....:....
	defb 000h,081h,038h,001h,0ffh,000h,03fh,000h,01fh,000h,007h,080h,003h,000h,003h,070h	; 5450  ..8...?........p
	defb 000h,0e0h,000h,078h,0b6h,055h,0fdh,06fh,064h,0e4h,0f2h,0b1h,000h,0b8h,000h,098h	; 5460  ...x.U.od.......
	defb 000h,00ch,000h,007h,060h,003h,0f0h,000h,0f8h,000h,07eh,000h,03fh,000h,01fh,000h	; 5470  ....`.....~.?...
	defb 00fh,080h,007h,0c0h,003h,020h,001h,090h,000h,0d8h,000h,0dch,000h,0d4h,000h,094h	; 5480  ..... ..........
	defb 000h,0a4h,000h,088h,001h,000h,023h,000h,03fh,000h,01fh,000h,00fh,000h,003h,0c0h	; 5490  ......#.?.......
	defb 001h,020h,000h,078h,000h,07ch,000h,08ch,000h,084h,001h,000h,0ffh,000h,0ffh,000h	; 54a0  . .x.|..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,001h,000h,000h,000h,000h,03ch,000h,0cah	; 54b0  .............<..
	defb 000h,05ah,000h,0a4h,000h,020h,001h,000h,00fh,000h,01fh,000h,007h,080h,003h,040h	; 54c0  .Z... .........@
	defb 003h,090h,003h,090h,003h,0f0h,003h,0e0h,007h,000h,00fh,000h,080h,080h,080h,080h	; 54d0  ................
	defb 080h,080h,000h,006h,086h,006h,000h,046h,046h,086h,086h,0c6h,046h,0c6h,046h,0c6h	; 54e0  .......FF...F.F.
	defb 006h,0c6h,046h,046h,000h,046h,046h,047h,047h,046h,080h,080h,006h,000h,080h,080h	; 54f0  ..FF.FFGGF......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0fch,000h,0f8h,000h,0f0h,001h	; 5500  ................
	defb 0f0h,003h,0e0h,003h,0e0h,004h,0c0h,005h,0c0h,00bh,080h,008h,080h,014h,000h,013h	; 5510  ................
	defb 021h,011h,04bh,047h,023h,013h,05fh,04fh,000h,02ch,000h,01fh,000h,04fh,000h,057h	; 5520  !.KG#._O.,...O.W
	defb 000h,02fh,000h,037h,000h,01eh,080h,004h,0c0h,000h,0f0h,001h,0f8h,000h,0f0h,001h	; 5530  ./.7............
	defb 0f0h,002h,0f0h,001h,0f0h,002h,0e0h,003h,0c0h,005h,080h,00bh,000h,01fh,000h,027h	; 5540  ...............'
	defb 000h,07ah,000h,078h,000h,060h,003h,020h,0c0h,000h,080h,004h,000h,01dh,000h,03fh	; 5550  .z.x.`. .......?
	defb 000h,07fh,000h,05fh,000h,08fh,000h,08fh,0cbh,081h,0f0h,0fch,0ffh,0ffh,03fh,039h	; 5560  ..._..........?9
	defb 0f0h,0dah,0e1h,0c6h,0ebh,086h,0bdh,07bh,0f0h,0bch,0dfh,00fh,0f7h,07bh,0fbh,07ah	; 5570  .......{.....{.z
	defb 000h,0f9h,000h,078h,001h,0f0h,003h,0f0h,003h,0e0h,003h,0e0h,001h,0c0h,000h,0c0h	; 5580  ...x............
	defb 0e0h,0f8h,0a4h,04fh,0efh,071h,030h,020h,03fh,000h,003h,000h,001h,080h,000h,0b8h	; 5590  ...O.q0 ?.......
	defb 000h,0f0h,000h,0ffh,000h,0eeh,000h,0f3h,0f7h,0fah,07fh,00dh,001h,0c0h,0f0h,0ffh	; 55a0  ................
	defb 000h,07fh,000h,09fh,000h,0e0h,000h,0c0h,00fh,000h,001h,000h,000h,0c0h,000h,0fch	; 55b0  ................
	defb 07fh,00dh,004h,0e0h,0ffh,0ffh,0ffh,0abh,000h,057h,000h,007h,0c0h,00fh,0c0h,017h	; 55c0  .........W......
	defb 080h,00fh,080h,01fh,000h,02eh,000h,01eh,000h,03fh,000h,07fh,000h,0fdh,000h,03ah	; 55d0  .........?.....:
	defb 000h,097h,000h,083h,000h,081h,018h,001h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 55e0  ................
	defb 03fh,000h,03fh,000h,01fh,000h,003h,000h,001h,0c0h,000h,0a8h,000h,0aah,000h,0feh	; 55f0  ?.?.............
	defb 000h,0deh,000h,044h,000h,000h,000h,080h,001h,0feh,000h,0ffh,000h,00fh,000h,001h	; 5600  ...D............
	defb 0e0h,000h,0fch,000h,07eh,000h,03eh,000h,01fh,000h,01fh,080h,01fh,080h,01fh,000h	; 5610  ....~.>.........
	defb 00fh,000h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,00fh,080h,01fh,080h,01fh,080h	; 5620  ................
	defb 01fh,000h,03fh,000h,03fh,000h,01fh,000h,00fh,000h,003h,0c0h,001h,020h,000h,078h	; 5630  ..?.?........ .x
	defb 000h,07ch,000h,08ch,000h,084h,001h,000h,001h,000h,000h,0e0h,000h,0fch,000h,0fah	; 5640  .|..............
	defb 000h,06ch,000h,034h,000h,054h,000h,010h,001h,020h,007h,000h,08fh,000h,0ffh,000h	; 5650  .l.4.T... ......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,047h,047h	; 5660  ..............GG
	defb 0c7h,047h,047h,047h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,000h,047h,047h,047h,047h,047h	; 5670  .GGG.......GGGGG
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0feh,000h	; 5680  ................
	defb 0f0h,000h,0e0h,000h,0e0h,005h,0e0h,007h,0e0h,006h,0e0h,007h,0e0h,007h,0e0h,003h	; 5690  ................
	defb 0c0h,000h,080h,00fh,080h,01fh,080h,01fh,080h,01fh,000h,00fh,030h,03fh,03fh,03eh	; 56a0  ............0??>
	defb 076h,070h,07dh,07ch,000h,03dh,000h,03dh,000h,031h,000h,00dh,000h,03ch,000h,03dh	; 56b0  vp}|.=.=.1...<.=
	defb 000h,01bh,080h,007h,0c0h,000h,0f0h,000h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,001h	; 56c0  ................
	defb 0f0h,002h,0f0h,002h,0e0h,000h,0e0h,007h,0e0h,003h,0f0h,003h,0f0h,003h,0e0h,003h	; 56d0  ................
	defb 0e0h,007h,0e0h,007h,000h,000h,07eh,081h,037h,068h,04bh,005h,087h,0c3h,064h,001h	; 56e0  ......~.7hK...d.
	defb 0beh,0bfh,0bfh,07fh,07fh,03fh,006h,08fh,07eh,0beh,07dh,0f8h,004h,0fch,0feh,0e7h	; 56f0  .....?..~.}.....
	defb 0ebh,075h,0b5h,0d5h,0eah,072h,029h,011h,042h,072h,0e5h,0e5h,000h,0efh,0c7h,0c7h	; 5700  .u...r).Br......
	defb 047h,0cdh,0efh,0efh,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,01fh,080h,01fh,000h	; 5710  G.......?.......
	defb 01fh,080h,01fh,080h,01fh,000h,01fh,000h,00fh,000h,007h,0c0h,007h,0e0h,007h,040h	; 5720  ...............@
	defb 007h,040h,007h,0a0h,007h,0a0h,007h,060h,007h,040h,00fh,040h,007h,0c0h,007h,0e0h	; 5730  .@.....`.@.@....
	defb 003h,0e0h,003h,0f0h,003h,0e0h,003h,010h,003h,070h,003h,070h,003h,030h,003h,0a0h	; 5740  .........p.p.0..
	defb 007h,080h,00fh,0c0h,00fh,0c0h,007h,0c0h,007h,060h,007h,060h,007h,0e0h,007h,0e0h	; 5750  .........`.`....
	defb 007h,0c0h,00fh,0c0h,00fh,000h,00fh,0c0h,00fh,080h,01fh,080h,007h,080h,003h,0c0h	; 5760  ................
	defb 003h,0f0h,003h,0f0h,080h,080h,080h,080h,080h,080h,047h,047h,047h,000h,047h,047h	; 5770  ..........GGG.GG
	defb 0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,000h,000h,047h,047h,047h,047h,080h,080h,000h,047h	; 5780  ........GGGG...G
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0fch,000h,0f8h,000h,0f0h,000h	; 5790  ................
	defb 0f0h,002h,0e0h,002h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,003h,0f0h,000h,0f0h,001h	; 57a0  ................
	defb 0f0h,003h,0f0h,003h,0e0h,003h,0e0h,005h,0e0h,004h,0e0h,005h,0e0h,002h,0f0h,002h	; 57b0  ................
	defb 0f0h,003h,0f0h,003h,0f0h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,000h	; 57c0  ................
	defb 0fch,000h,0fch,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h	; 57d0  ................
	defb 0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,000h,0f0h,003h,0f0h,001h,0f8h,001h	; 57e0  ................
	defb 0f8h,001h,0f0h,001h,0f0h,003h,0f0h,003h,000h,000h,07eh,081h,037h,068h,04bh,085h	; 57f0  ..........~.7hK.
	defb 0c7h,0e3h,014h,0e0h,0f6h,0f7h,0f7h,0e7h,007h,0f3h,0f9h,0f9h,076h,07fh,0bfh,08fh	; 5800  ............v...
	defb 070h,07ch,07eh,0beh,0beh,05fh,06fh,057h,057h,097h,0abh,0abh,06bh,06bh,057h,057h	; 5810  p|~.._oWW...kkWW
	defb 000h,0bfh,0deh,0deh,09eh,0b7h,0bfh,0bfh,0ffh,000h,07fh,000h,03fh,000h,01fh,000h	; 5820  ............?...
	defb 01fh,080h,01fh,000h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,03fh,000h,07fh,000h	; 5830  ..........?.?...
	defb 03fh,000h,03fh,000h,01fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,000h,021h,000h	; 5840  ?.?...........!.
	defb 000h,000h,000h,08ch,000h,0b7h,000h,07bh,000h,07dh,000h,03ch,000h,000h,001h,000h	; 5850  .......{.}.<....
	defb 03fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,080h	; 5860  ?.?.?...........
	defb 01fh,080h,01fh,080h,01fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h	; 5870  ......?.?.?.?...
	defb 01fh,000h,00fh,000h,00fh,0c0h,00fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5880  ................
	defb 07fh,000h,01fh,000h,007h,000h,003h,0c0h,001h,0f0h,001h,068h,001h,010h,003h,000h	; 5890  ...........h....
	defb 0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,047h,047h	; 58a0  ..............GG
	defb 047h,000h,000h,047h,0c7h,0c7h,047h,0c7h,0c7h,0c7h,000h,047h,047h,000h,047h,047h	; 58b0  G..G..G....GG.GG
	defb 080h,047h,000h,080h,080h,080h,080h,047h,000h,080h,080h,080h,0ffh,000h,0fch,000h	; 58c0  .G.....G........
	defb 0f8h,000h,0f0h,000h,0f0h,002h,0e0h,002h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,003h	; 58d0  ................
	defb 0f0h,000h,0f0h,001h,0f0h,003h,0e0h,003h,0e0h,005h,0e0h,004h,0e0h,005h,0e0h,005h	; 58e0  ................
	defb 0e0h,002h,0f0h,002h,0f0h,003h,0f0h,003h,0f0h,001h,0f8h,001h,0f8h,001h,0f8h,001h	; 58f0  ................
	defb 0f8h,001h,0f8h,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h	; 5900  ................
	defb 0fch,000h,0f8h,000h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,000h,0f0h,003h	; 5910  ................
	defb 0f0h,001h,0f8h,001h,0f8h,001h,0f0h,001h,0f0h,003h,0f0h,003h,000h,000h,07eh,081h	; 5920  ..............~.
	defb 037h,068h,04bh,085h,0c7h,0e3h,014h,0e0h,0f6h,0f3h,0f4h,0ceh,000h,03eh,000h,09fh	; 5930  7hK..........>..
	defb 000h,047h,000h,0b1h,000h,07ch,000h,028h,001h,0f8h,001h,080h,078h,07ch,07ch,0beh	; 5940  .G...|.(....x||.
	defb 0beh,05fh,06fh,057h,057h,097h,0abh,0abh,06bh,06bh,057h,057h,000h,0bfh,0deh,0deh	; 5950  ._oWW...kkWW....
	defb 09eh,0b7h,0bfh,0bfh,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,01fh,080h,01fh,000h	; 5960  ........?.......
	defb 01fh,080h,01fh,080h,01fh,000h,03fh,000h,030h,000h,060h,000h,000h,007h,000h,001h	; 5970  ......?.0.`.....
	defb 000h,01eh,000h,05fh,000h,0eeh,000h,0e8h,000h,0e0h,003h,080h,00fh,000h,03fh,000h	; 5980  ..._..........?.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 5990  ............?.?.
	defb 03fh,000h,01fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h	; 59a0  ?...............
	defb 01fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,01fh,000h,00fh,000h	; 59b0  ..?.?.?.?.......
	defb 00fh,0c0h,00fh,0c0h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,0feh,000h,0fah	; 59c0  ................
	defb 000h,0aah,000h,000h,000h,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 59d0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,007h,000h,001h,000h,000h,070h,000h,0fch,000h,0feh	; 59e0  ...........p....
	defb 000h,0fch,000h,070h,001h,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 59f0  ...p............
	defb 0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h,000h,047h,047h,0c7h,0c7h,047h	; 5a00  ...........GG..G
	defb 047h,0c7h,0c7h,0c7h,0c7h,0c7h,047h,047h,047h,000h,047h,047h,080h,000h,047h,080h	; 5a10  G.....GGG.GG..G.
	defb 080h,080h,080h,000h,000h,080h,080h,080h,0ffh,000h,0fch,000h,0f8h,000h,0f8h,001h	; 5a20  ................
	defb 0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,000h,0f0h,000h,0e0h,003h	; 5a30  ................
	defb 0e0h,007h,0e0h,007h,0e0h,007h,0c0h,003h,0c0h,008h,0c0h,00fh,080h,00fh,080h,01fh	; 5a40  ................
	defb 080h,01bh,080h,018h,000h,01eh,000h,03eh,03ch,03ch,001h,019h,03dh,03ch,018h,040h	; 5a50  .......><<..=<.@
	defb 070h,060h,060h,061h,071h,051h,072h,002h,080h,000h,0f0h,003h,0f0h,001h,0f8h,001h	; 5a60  p``aqQr.........
	defb 0f8h,001h,0f0h,001h,0f0h,003h,0f0h,003h,0e0h,000h,040h,000h,000h,00fh,000h,010h	; 5a70  ..........@.....
	defb 000h,0a6h,000h,0edh,000h,0c9h,000h,0e0h,0f0h,0f8h,03ch,0c0h,0efh,0efh,0efh,0dfh	; 5a80  ..........<.....
	defb 01fh,08fh,081h,003h,05fh,03fh,05fh,0bfh,0abh,0feh,07eh,07ah,07ch,0beh,0beh,05fh	; 5a90  ...._?_...~z|.._
	defb 0afh,097h,0abh,06bh,06bh,06bh,0d7h,0d7h,000h,0dfh,0cfh,0cfh,08fh,0dbh,0dfh,0dfh	; 5aa0  ...kkk..........
	defb 01fh,000h,00fh,000h,007h,0c0h,003h,020h,003h,0f0h,003h,000h,003h,070h,003h,0b0h	; 5ab0  ....... .....p..
	defb 003h,0e0h,003h,060h,001h,080h,000h,0b8h,000h,0dch,000h,0ech,000h,0f3h,000h,0f7h	; 5ac0  ...`............
	defb 000h,0f7h,000h,0efh,000h,083h,000h,0c0h,008h,080h,01fh,080h,01fh,000h,03fh,000h	; 5ad0  ..............?.
	defb 03fh,000h,03fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h	; 5ae0  ?.?.........?.?.
	defb 01fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,01fh,000h,03fh,000h	; 5af0  ..............?.
	defb 01fh,000h,01fh,080h,01fh,000h,03fh,000h,00fh,000h,007h,080h,007h,0e0h,007h,0e0h	; 5b00  ......?.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,01fh,000h,003h,000h,000h,0c0h	; 5b10  ................
	defb 000h,0f8h,000h,0ffh,000h,0fbh,000h,07bh,000h,003h,000h,000h,0f8h,000h,0ffh,000h	; 5b20  .......{........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 5b30  ................
	defb 03fh,000h,01fh,000h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 5b40  ?.........?.....
	defb 080h,080h,080h,080h,080h,000h,004h,084h,004h,004h,004h,084h,0c4h,084h,044h,004h	; 5b50  ..............D.
	defb 0c4h,0c4h,0c4h,044h,080h,000h,000h,044h,000h,080h,080h,080h,080h,080h,0ffh,000h	; 5b60  ...D...D........
	defb 0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0f0h,000h,0e0h,000h	; 5b70  ................
	defb 0c0h,001h,080h,007h,080h,00fh,080h,00fh,080h,00fh,080h,017h,000h,01fh,03fh,03fh	; 5b80  ..............??
	defb 07bh,07dh,03ch,03eh,001h,01fh,000h,01fh,080h,008h,080h,007h,080h,00fh,000h,00fh	; 5b90  {}<>............
	defb 000h,017h,000h,01bh,080h,001h,0c0h,000h,0c0h,001h,080h,007h,000h,00fh,000h,01fh	; 5ba0  ................
	defb 000h,01fh,080h,00fh,080h,00eh,09ch,000h,008h,000h,000h,001h,000h,043h,000h,065h	; 5bb0  .............C.e
	defb 000h,05fh,000h,059h,000h,07bh,0ffh,0ffh,0fdh,0beh,0ddh,0ffh,0fbh,0dch,01fh,08fh	; 5bc0  ._.Y.{..........
	defb 081h,027h,01eh,068h,031h,047h,01fh,0bfh,0dfh,0dfh,0d8h,0c7h,09fh,08fh,000h,067h	; 5bd0  .'.h1G.........g
	defb 000h,0f3h,000h,0fbh,000h,0f9h,000h,0e1h,000h,0c0h,004h,0e0h,00eh,0a0h,07fh,000h	; 5be0  ................
	defb 03fh,000h,01fh,000h,007h,000h,001h,000h,000h,0c0h,000h,078h,000h,0feh,0f6h,0bch	; 5bf0  ?..........x....
	defb 080h,038h,0f0h,0cch,09eh,03eh,0f6h,0f6h,08ch,0ceh,006h,07ah,0fdh,0fdh,0fdh,0fbh	; 5c00  .8...>.....z....
	defb 0e3h,007h,007h,083h,0c1h,0e0h,000h,0f0h,001h,0f0h,001h,0f0h,000h,0f0h,000h,0f8h	; 5c10  ................
	defb 000h,0feh,000h,0ffh,000h,075h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 5c20  .....u..........
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h	; 5c30  ....?.?.?.?.?...
	defb 01fh,000h,01fh,000h,00fh,000h,00fh,000h,00fh,080h,007h,080h,007h,080h,007h,0c0h	; 5c40  ................
	defb 007h,0c0h,007h,080h,00fh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h	; 5c50  ................
	defb 07fh,000h,03fh,000h,03fh,000h,080h,080h,080h,080h,080h,000h,004h,004h,000h,080h	; 5c60  ..?.?...........
	defb 004h,084h,0c4h,084h,044h,004h,044h,0c4h,044h,044h,080h,080h,000h,000h,080h,080h	; 5c70  ....D.D.DD......
	defb 080h,080h,080h,080h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; 5c80  ................
	defb 0fch,000h,0f0h,000h,0e0h,001h,0c0h,007h,0c0h,00fh,0c0h,00fh,0c0h,00fh,0c0h,007h	; 5c90  ................
	defb 0c0h,00fh,080h,00fh,080h,00fh,080h,01eh,080h,01fh,080h,00fh,080h,00fh,0c0h,004h	; 5ca0  ................
	defb 0c0h,003h,0c0h,007h,0e0h,002h,0f0h,001h,0f0h,001h,0f0h,000h,0f8h,001h,0fch,000h	; 5cb0  ................
	defb 0fch,000h,0feh,000h,01ch,000h,000h,001h,000h,043h,000h,065h,000h,05fh,000h,059h	; 5cc0  .........C.e._.Y
	defb 000h,07bh,000h,0ffh,0ffh,0fdh,0beh,0ddh,0ffh,0fbh,0f4h,0c7h,0e3h,0e0h,047h,09eh	; 5cd0  .{............G.
	defb 08ah,05dh,0e3h,0c7h,0f7h,0fbh,0fbh,0fah,079h,037h,047h,03fh,000h,03fh,000h,03eh	; 5ce0  .]......y7G?.?.>
	defb 000h,01fh,080h,01eh,080h,01eh,000h,01fh,000h,03fh,080h,03dh,07fh,000h,03fh,000h	; 5cf0  .........?.=..?.
	defb 01fh,000h,003h,000h,001h,0c0h,000h,078h,000h,0feh,000h,0f6h,000h,0bch,000h,080h	; 5d00  .......x........
	defb 001h,038h,001h,0f0h,001h,0c8h,000h,09ch,000h,03ch,000h,0f4h,0f4h,04ch,0c0h,09eh	; 5d10  .8.......<...L..
	defb 07fh,0ffh,0ffh,0feh,000h,0f8h,000h,0e1h,000h,087h,000h,047h,000h,042h,000h,040h	; 5d20  ...........G.B.@
	defb 001h,040h,007h,040h,007h,040h,007h,040h,007h,040h,003h,0e0h,003h,060h,001h,0b0h	; 5d30  .@.@.@.@.@...`..
	defb 001h,0d8h,001h,048h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h	; 5d40  ...H........?.?.
	defb 03fh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h	; 5d50  ?.....?.?.?.....
	defb 0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,000h,004h,004h,000h,084h,004h,084h	; 5d60  ................
	defb 0c4h,084h,044h,004h,0c4h,0c4h,0c4h,044h,000h,000h,044h,000h,044h,080h,080h,080h	; 5d70  ..D....D..D.D...
	defb 080h,080h,0ffh,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; 5d80  ................
	defb 0f8h,000h,0f0h,000h,0e0h,000h,0c0h,003h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,003h	; 5d90  ................
	defb 0c0h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,003h,0c0h,003h,0e0h,001h	; 5da0  ................
	defb 0e0h,000h,0f0h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,001h	; 5db0  ................
	defb 080h,001h,007h,00fh,03fh,03fh,03fh,03eh,01fh,01ah,09ch,000h,008h,000h,000h,001h	; 5dc0  ....???>........
	defb 000h,043h,000h,065h,000h,05fh,000h,059h,000h,07bh,0ffh,0ffh,0fdh,0deh,0edh,0ffh	; 5dd0  .C.e._.Y.{......
	defb 0fbh,0f8h,0e3h,0f1h,0f0h,0a1h,0c2h,0e9h,0e8h,0dah,05fh,0bfh,0bfh,0d7h,06bh,0ach	; 5de0  .........._...k.
	defb 073h,0beh,000h,07dh,000h,0f8h,000h,0f0h,000h,0c0h,007h,000h,00fh,000h,01fh,000h	; 5df0  s..}............
	defb 03fh,080h,07fh,000h,03fh,000h,01fh,000h,007h,000h,001h,000h,000h,0c0h,000h,078h	; 5e00  ?...?..........x
	defb 000h,0feh,0f6h,0bch,080h,038h,0f0h,0c0h,098h,038h,0f0h,0f3h,027h,0efh,0dfh,0bfh	; 5e10  .....8...8..'...
	defb 07fh,0feh,0bch,0d0h,0e0h,0e4h,0d4h,038h,078h,0bch,000h,05ch,000h,0beh,000h,05eh	; 5e20  .......8x..\...^
	defb 000h,02fh,000h,01fh,000h,00fh,080h,00fh,0c0h,007h,0ffh,000h,0ffh,000h,0ffh,000h	; 5e30  ./..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h	; 5e40  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,00fh,000h,007h,000h,003h,0c0h,003h,0e0h	; 5e50  ................
	defb 003h,0e0h,003h,0e0h,003h,0c0h,007h,080h,00fh,000h,01fh,000h,07fh,000h,07fh,000h	; 5e60  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,000h	; 5e70  ..........?.?...
	defb 007h,000h,003h,080h,001h,0e0h,001h,0f0h,001h,050h,004h,000h,000h,080h,080h,004h	; 5e80  .........P......
	defb 084h,084h,004h,004h,004h,084h,0c4h,084h,044h,004h,044h,044h,044h,044h,080h,080h	; 5e90  ........D.DDDD..
	defb 044h,080h,080h,080h,080h,080h,080h,080h,0f8h,000h,0f0h,000h,0e0h,003h,0e0h,007h	; 5ea0  D...............
	defb 0e0h,007h,0e0h,007h,0e0h,007h,0e0h,003h,0f0h,003h,0f0h,001h,0f8h,001h,0f8h,000h	; 5eb0  ................
	defb 0fch,000h,0fch,000h,0fch,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h	; 5ec0  ................
	defb 0fch,000h,0fch,000h,0feh,000h,0ffh,000h,03fh,000h,01fh,000h,00eh,080h,006h,0c0h	; 5ed0  ........?.......
	defb 002h,0e0h,002h,0e0h,000h,0f0h,000h,0f0h,0f1h,0fbh,0fbh,0fbh,0f1h,06dh,03eh,01eh	; 5ee0  .............m>.
	defb 01eh,06eh,0feh,0f8h,0f9h,071h,000h,001h,0e0h,002h,0e0h,001h,0f0h,002h,0f0h,001h	; 5ef0  .n...q..........
	defb 0f0h,001h,0f0h,000h,0f0h,000h,0e0h,003h,0e0h,007h,0c0h,007h,080h,00fh,080h,01fh	; 5f00  ................
	defb 080h,00fh,080h,01fh,0c0h,007h,0e0h,000h,09ch,000h,000h,001h,000h,043h,000h,065h	; 5f10  .............C.e
	defb 000h,05fh,000h,059h,000h,07bh,000h,07fh,0bbh,0fdh,0feh,0fdh,0dfh,0fbh,0fch,07fh	; 5f20  ._.Y.{..........
	defb 01fh,083h,05fh,0bfh,054h,03fh,0bfh,0b7h,0d7h,0d7h,0eeh,052h,07ch,03fh,08fh,0bfh	; 5f30  .._.T?.....R|?..
	defb 000h,0ffh,000h,0feh,000h,0f1h,000h,00eh,000h,038h,000h,07ch,000h,01ch,001h,000h	; 5f40  .........8.|....
	defb 07fh,000h,03fh,000h,01fh,000h,007h,000h,001h,0c0h,000h,078h,000h,0feh,000h,0f6h	; 5f50  ..?........x....
	defb 000h,0bch,001h,080h,001h,038h,001h,0f0h,001h,0c8h,000h,09ch,000h,03ch,000h,0f4h	; 5f60  .....8.......<..
	defb 000h,0e4h,000h,01eh,000h,0deh,000h,00fh,000h,087h,000h,083h,000h,041h,004h,040h	; 5f70  .............A.@
	defb 007h,0a0h,007h,0a0h,003h,0a0h,003h,0f0h,001h,0f0h,001h,078h,001h,078h,001h,038h	; 5f80  ...........x.x.8
	defb 001h,070h,003h,0c0h,007h,080h,01fh,000h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h	; 5f90  .p......?.......
	defb 0ffh,000h,07fh,000h,03fh,000h,01fh,080h,00fh,080h,007h,0e0h,00fh,0c0h,01fh,000h	; 5fa0  ....?...........
	defb 080h,080h,080h,080h,080h,000h,004h,004h,004h,004h,004h,084h,0c4h,084h,0c4h,004h	; 5fb0  ................
	defb 044h,0c4h,044h,044h,080h,000h,044h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h	; 5fc0  D.DD..D.........
	defb 0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h,0fch,000h,0f0h,000h,0e0h,001h	; 5fd0  ................
	defb 0c0h,007h,080h,00fh,080h,00fh,080h,00fh,080h,00fh,0c0h,007h,0c0h,003h,0c0h,005h	; 5fe0  ................
	defb 0c0h,006h,0e0h,003h,0e0h,002h,0e0h,001h,0e0h,001h,0e0h,002h,0e0h,003h,0e0h,002h	; 5ff0  ................
	defb 0e0h,001h,0e0h,002h,0f0h,001h,0f0h,001h,0f0h,000h,0f0h,000h,0e0h,003h,0c0h,007h	; 6000  ................
	defb 0c0h,007h,080h,00fh,000h,01fh,000h,00fh,000h,01fh,080h,007h,0c0h,000h,09ch,000h	; 6010  ................
	defb 000h,001h,000h,043h,000h,065h,000h,05fh,000h,059h,000h,07bh,000h,07fh,0bbh,0fdh	; 6020  ...C.e._.Y.{....
	defb 0feh,0fdh,0cfh,0f3h,0f8h,0fdh,0f1h,07eh,03dh,08bh,047h,033h,0bch,0b7h,0d7h,0d7h	; 6030  .......~=.G3....
	defb 0eeh,052h,07ch,03fh,08fh,0bfh,0ffh,0feh,0f1h,00eh,038h,07ch,01ch,000h,07fh,000h	; 6040  .R|?......8|....
	defb 03fh,000h,00fh,000h,003h,000h,001h,0c0h,000h,078h,000h,0feh,000h,0f6h,000h,0bch	; 6050  ?........x......
	defb 001h,080h,001h,038h,003h,0f0h,003h,0c0h,003h,080h,003h,020h,003h,0e0h,0c0h,040h	; 6060  ...8....... ...@
	defb 083h,0efh,0f7h,0fbh,0fbh,030h,003h,080h,003h,0a0h,003h,0a0h,003h,0f0h,001h,0f0h	; 6070  .....0..........
	defb 001h,078h,001h,078h,001h,038h,001h,070h,003h,0c0h,007h,080h,00fh,000h,03fh,000h	; 6080  .x.x.8.p......?.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6090  ................
	defb 0ffh,000h,0e3h,000h,001h,000h,000h,01ch,000h,0feh,000h,0feh,000h,0feh,000h,0feh	; 60a0  ................
	defb 000h,0fch,001h,050h,003h,000h,080h,080h,080h,080h,080h,080h,047h,047h,046h,006h	; 60b0  ...P........GGF.
	defb 006h,006h,000h,047h,0c6h,086h,086h,006h,000h,046h,0c6h,046h,000h,006h,080h,080h	; 60c0  ...G.....F.F....
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0e7h,000h,0c2h,000h,0c0h,000h	; 60d0  ................
	defb 080h,009h,080h,009h,080h,009h,080h,00dh,080h,00dh,080h,00ch,080h,006h,080h,007h	; 60e0  ................
	defb 080h,002h,080h,005h,080h,007h,080h,007h,0c0h,007h,0c0h,002h,0e0h,001h,0e0h,001h	; 60f0  ................
	defb 0c0h,003h,0c0h,006h,080h,004h,080h,00bh,080h,006h,000h,00fh,000h,00bh,000h,01dh	; 6100  ................
	defb 000h,01eh,000h,01eh,000h,01dh,000h,01bh,080h,00fh,080h,00eh,0c0h,005h,0c0h,003h	; 6110  ................
	defb 0e0h,000h,0e0h,003h,0e0h,002h,0c0h,005h,0c0h,007h,080h,00fh,000h,01fh,000h,03fh	; 6120  ...............?
	defb 000h,07ah,000h,07eh,000h,03fh,000h,01fh,080h,00ah,07fh,000h,03fh,000h,03fh,000h	; 6130  .z.~.?......?.?.
	defb 01fh,000h,01fh,000h,01fh,000h,00fh,080h,003h,080h,001h,080h,000h,070h,000h,078h	; 6140  .............p.x
	defb 000h,0f8h,000h,0f0h,000h,0c0h,000h,09fh,000h,01fh,065h,0d0h,0b8h,0b0h,010h,0f0h	; 6150  ..........e.....
	defb 0fch,0f6h,06fh,09dh,06bh,0f7h,0f7h,06bh,09dh,06fh,0f7h,0fah,0fch,0f2h,015h,0aah	; 6160  ..o.k..k.o......
	defb 0efh,0cfh,000h,087h,000h,087h,000h,003h,020h,003h,030h,001h,030h,003h,010h,083h	; 6170  ........ .0.0...
	defb 018h,0c1h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h,0e1h,000h	; 6180  ................
	defb 0c1h,000h,0c0h,008h,0c0h,00ch,000h,00ch,000h,00eh,000h,00eh,000h,09eh,000h,09eh	; 6190  ................
	defb 000h,09eh,09eh,03eh,03eh,03eh,03ch,03ch,07ch,078h,001h,078h,001h,010h,001h,0a0h	; 61a0  ...>>><<|x.x....
	defb 003h,0a0h,003h,080h,007h,080h,00fh,080h,01fh,000h,01fh,000h,03fh,000h,03fh,000h	; 61b0  ............?.?.
	defb 03fh,000h,01fh,000h,03fh,000h,03fh,000h,01fh,000h,00fh,080h,007h,080h,007h,0c0h	; 61c0  ?...?.?.........
	defb 003h,0c0h,003h,060h,001h,0f0h,000h,0f8h,000h,0fch,080h,080h,080h,080h,080h,080h	; 61d0  ...`............
	defb 047h,047h,046h,086h,006h,000h,000h,047h,0c6h,086h,086h,006h,000h,046h,046h,046h	; 61e0  GGF....G.....FFF
	defb 000h,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0e6h,000h	; 61f0  ................
	defb 0c0h,000h,080h,009h,080h,009h,080h,009h,080h,00dh,080h,00dh,080h,00ch,080h,006h	; 6200  ................
	defb 080h,007h,0c0h,002h,0c0h,005h,0c0h,007h,0c0h,007h,0c0h,007h,0c0h,002h,0e0h,001h	; 6210  ................
	defb 0e0h,001h,0c0h,003h,0c0h,006h,080h,009h,080h,007h,080h,00dh,000h,01eh,017h,03ah	; 6220  ...............:
	defb 03dh,03dh,03ah,037h,01eh,01dh,080h,00bh,080h,007h,0c0h,001h,0e0h,000h,0e0h,002h	; 6230  ==:7............
	defb 0f0h,001h,0f0h,000h,0f8h,000h,0f8h,000h,0f0h,000h,0f0h,001h,0f0h,001h,0e0h,001h	; 6240  ................
	defb 0e0h,003h,0e0h,003h,0f0h,001h,07fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,000h	; 6250  ........?.?.....
	defb 00fh,080h,007h,080h,003h,080h,001h,070h,001h,078h,000h,0f8h,000h,0f0h,000h,0c0h	; 6260  .......p.x......
	defb 000h,09fh,000h,01fh,000h,065h,0d0h,0b8h,0b0h,010h,0e0h,0f8h,0ech,0deh,03ah,0d7h	; 6270  .....e........:.
	defb 0efh,0efh,0d7h,03bh,0deh,0eeh,0f4h,0f8h,0e2h,034h,0aah,0f0h,0f0h,0f0h,001h,0f0h	; 6280  ...;.....4......
	defb 001h,0f0h,001h,0e0h,001h,0e0h,000h,0d0h,000h,0f8h,000h,0fch,000h,0d6h,0ffh,000h	; 6290  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0c1h,000h,0c0h,008h,0c0h,00ch	; 62a0  ................
	defb 0c0h,00ch,000h,00eh,000h,00eh,000h,09eh,000h,09eh,000h,09eh,000h,09eh,000h,03eh	; 62b0  ...............>
	defb 000h,03eh,000h,03eh,000h,03ch,000h,03ch,000h,07ch,000h,078h,001h,0f8h,001h,010h	; 62c0  .>.>.<.<.|.x....
	defb 003h,060h,003h,060h,007h,040h,00fh,000h,01fh,000h,03fh,000h,03fh,000h,03fh,000h	; 62d0  .`.`.@....?.?.?.
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 62e0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,03fh,000h,047h,047h	; 62f0  ............?.GG
	defb 000h,080h,080h,080h,047h,0c7h,0c6h,006h,006h,006h,047h,047h,0c6h,086h,006h,006h	; 6300  ....G.....GG....
	defb 080h,080h,046h,0c6h,007h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 6310  ..F.............
	defb 080h,080h,00fh,000h,003h,060h,001h,078h,000h,03ch,000h,01eh,080h,00fh,080h,00fh	; 6320  .....`.x.<......
	defb 0c0h,007h,0e0h,003h,0e0h,003h,0f0h,001h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h	; 6330  ................
	defb 0feh,000h,0feh,000h,0feh,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h	; 6340  ................
	defb 0feh,000h,0f2h,000h,0e0h,000h,0e0h,009h,0c0h,009h,040h,00bh,000h,00bh,000h,08bh	; 6350  ..........@.....
	defb 000h,08bh,0c5h,0e5h,0e1h,0f6h,0f7h,077h,047h,03ah,079h,071h,06dh,0dbh,0fbh,0dfh	; 6360  .......wG:yqm...
	defb 0dfh,046h,000h,00fh,080h,00fh,080h,007h,0c0h,007h,0c0h,001h,0c0h,004h,0c0h,007h	; 6370  .F..............
	defb 0c0h,006h,0c0h,003h,0c0h,004h,0e0h,002h,0e0h,001h,0e0h,002h,0f0h,001h,0f0h,002h	; 6380  ................
	defb 0f0h,002h,0e0h,002h,0e0h,002h,0e0h,005h,0c0h,005h,0c0h,00dh,0c0h,00bh,0c0h,00bh	; 6390  ................
	defb 0e2h,005h,07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,00fh,080h	; 63a0  ....?.?.?.?.?...
	defb 007h,080h,003h,0b0h,001h,0d8h,001h,0b0h,001h,070h,000h,0e4h,000h,0deh,000h,09eh	; 63b0  .........p......
	defb 000h,072h,0f8h,0f0h,0d0h,0c0h,063h,0cfh,09bh,03dh,02eh,075h,07bh,07bh,075h,06eh	; 63c0  .r....c..=.u{{un
	defb 03dh,0bbh,000h,017h,000h,08fh,000h,0a3h,000h,050h,000h,0aah,000h,0f0h,001h,0f0h	; 63d0  =........P......
	defb 001h,0f0h,001h,0f0h,003h,0f0h,003h,0e0h,003h,0e0h,001h,0d0h,000h,0f8h,000h,0fch	; 63e0  ................
	defb 028h,0d6h,0ffh,000h,0ffh,000h,03fh,000h,00fh,000h,007h,0c0h,003h,0f0h,001h,0d8h	; 63f0  (.....?.........
	defb 000h,0bch,074h,0aeh,0deh,0deh,0aeh,076h,0bch,0dch,001h,0e8h,001h,0f0h,003h,0c0h	; 6400  ..t....v........
	defb 007h,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h,080h,080h	; 6410  ................
	defb 047h,047h,046h,086h,006h,006h,047h,047h,046h,086h,086h,086h,080h,000h,046h,046h	; 6420  GGF...GGF.....FF
	defb 080h,006h,080h,047h,047h,000h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h	; 6430  ...GG...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h	; 6440  ................
	defb 0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0fch,000h,0feh,000h,0f6h,000h	; 6450  ................
	defb 0e0h,000h,0c0h,009h,0c0h,009h,0c0h,009h,0c0h,00dh,0c0h,00dh,0c0h,00ch,0c0h,006h	; 6460  ................
	defb 0c0h,007h,0e0h,002h,0e0h,005h,0e0h,007h,0e0h,007h,0e0h,007h,0e0h,002h,0f0h,001h	; 6470  ................
	defb 0f0h,001h,0f0h,003h,0c0h,000h,080h,00fh,000h,03fh,000h,06fh,000h,0f6h,0b9h,0d6h	; 6480  .........?.o....
	defb 0efh,0efh,0d6h,0b9h,0f6h,0efh,000h,05fh,000h,03fh,080h,00fh,0c0h,000h,0e0h,002h	; 6490  ......._.?......
	defb 0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,003h,0f0h,003h	; 64a0  ................
	defb 0e0h,007h,0e0h,007h,0f0h,003h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,03fh,000h	; 64b0  ..........?.?.?.
	defb 01fh,080h,007h,080h,003h,080h,001h,070h,001h,078h,001h,0f8h,000h,0f0h,000h,0c0h	; 64c0  .......p.x......
	defb 000h,09fh,000h,01fh,000h,065h,000h,0d0h,000h,0b8h,001h,0b0h,001h,010h,000h,028h	; 64d0  .....e.........(
	defb 000h,0dch,000h,064h,000h,0f6h,0d2h,0bbh,07bh,07ah,0bbh,0d9h,0f4h,074h,0a8h,0dch	; 64e0  ...d....{z...t..
	defb 02ah,054h,0aah,0e0h,0e4h,0e4h,0e6h,0e6h,0ceh,0cch,0a3h,0f3h,0f9h,0ach,0ffh,000h	; 64f0  *T..............
	defb 0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh,080h,01fh,080h,01fh,080h,03fh,000h	; 6500  ....?.........?.
	defb 07eh,000h,0feh,000h,0fch,000h,0f8h,001h,0f0h,003h,040h,003h,000h,007h,000h,02fh	; 6510  ~.........@..../
	defb 000h,037h,000h,05ch,000h,06ch,001h,0f0h,003h,0c0h,00fh,000h,03fh,000h,07fh,000h	; 6520  .7.\.l......?...
	defb 07fh,000h,07fh,000h,03fh,000h,03fh,000h,01fh,080h,00fh,0c0h,007h,0e0h,0fch,000h	; 6530  ....?.?.........
	defb 0f8h,000h,0f0h,002h,0e0h,006h,0c0h,00eh,080h,00eh,080h,01eh,000h,03ch,000h,03ch	; 6540  .............<.<
	defb 000h,07ch,001h,078h,001h,0f8h,003h,0f0h,003h,0f0h,007h,0e0h,00fh,0c0h,01fh,080h	; 6550  .|.x............
	defb 03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h	; 6560  ?...............
	defb 080h,080h,080h,080h,000h,006h,006h,006h,006h,006h,046h,0c6h,0c7h,0c6h,0c6h,0c6h	; 6570  ..........F.....
	defb 047h,046h,046h,0c7h,0c7h,047h,080h,080h,080h,000h,000h,047h,080h,080h,080h,080h	; 6580  GFF..G.....G....
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6590  ................
	defb 0feh,000h,0f8h,000h,0f0h,000h,0e0h,003h,0e0h,005h,0e0h,002h,0c0h,007h,0c0h,00ah	; 65a0  ................
	defb 0c0h,005h,0c0h,008h,0c0h,00eh,0c0h,009h,0c0h,008h,080h,009h,080h,015h,080h,005h	; 65b0  ................
	defb 080h,015h,080h,004h,080h,012h,080h,00ah,0c0h,001h,0c0h,009h,0c0h,004h,0c0h,00ah	; 65c0  ................
	defb 0c0h,005h,0c0h,00bh,0c0h,005h,0c0h,00eh,0c0h,005h,0c0h,002h,0c0h,005h,0c0h,00bh	; 65d0  ................
	defb 0c0h,005h,0c0h,00ah,0c0h,005h,0e0h,006h,0e0h,005h,0e0h,002h,0e0h,005h,0e0h,002h	; 65e0  ................
	defb 0f0h,001h,0f0h,002h,0f0h,001h,0f8h,000h,080h,000h,000h,000h,000h,032h,000h,01dh	; 65f0  .............2..
	defb 000h,00eh,000h,007h,000h,0d7h,000h,0a7h,073h,0a8h,056h,0afh,05fh,0bfh,05eh,0e1h	; 6600  ........s.V._.^.
	defb 01eh,080h,080h,080h,080h,0c0h,0c0h,0c0h,061h,060h,0b0h,050h,029h,092h,04dh,0a3h	; 6610  ........a`.P).M.
	defb 04bh,0e7h,04fh,09fh,04fh,097h,04fh,090h,0dfh,09fh,04ah,09fh,0dfh,08dh,05fh,01fh	; 6620  K.O.O.O...J..._.
	defb 0ffh,000h,03fh,000h,01fh,000h,00fh,080h,007h,0c0h,003h,0e0h,001h,010h,001h,0b8h	; 6630  ..?.............
	defb 000h,0fch,000h,074h,000h,0f8h,001h,030h,000h,040h,000h,044h,000h,01ch,000h,0e4h	; 6640  ...t...0.@.D....
	defb 000h,004h,000h,004h,000h,008h,001h,008h,001h,048h,001h,048h,001h,090h,000h,090h	; 6650  .........H.H....
	defb 028h,02fh,05fh,0b0h,04ch,0bch,0bch,0deh,09eh,0deh,0dfh,0dfh,09fh,0cfh,00fh,0cfh	; 6660  (/_.L...........
	defb 000h,087h,000h,087h,000h,007h,000h,003h,000h,083h,000h,0c1h,000h,0e0h,004h,0c0h	; 6670  ................
	defb 07fh,000h,03fh,000h,01fh,080h,01fh,080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h	; 6680  ..?.......?.....
	defb 07fh,000h,03fh,000h,03fh,000h,03fh,000h,01fh,000h,01fh,080h,009h,080h,000h,0c0h	; 6690  ..?.?.?.........
	defb 000h,0c2h,000h,0e6h,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,001h,0f0h,003h,000h	; 66a0  ................
	defb 080h,000h,047h,080h,080h,080h,000h,006h,086h,006h,006h,086h,046h,0c6h,0c7h,0c6h	; 66b0  ..G.........F...
	defb 0c6h,0c6h,047h,046h,0c6h,046h,046h,046h,080h,000h,047h,047h,080h,080h,080h,080h	; 66c0  ..GF.FFF..GG....
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0feh,000h	; 66d0  ................
	defb 0feh,000h,0fch,000h,0f8h,000h,0f0h,001h,0e0h,002h,0c0h,007h,0c0h,00eh,080h,00fh	; 66e0  ................
	defb 080h,01fh,080h,01fh,080h,00fh,0c0h,003h,0e0h,000h,0ffh,000h,0ffh,000h,0feh,000h	; 66f0  ................
	defb 0feh,000h,0fch,000h,0f0h,000h,0e0h,001h,0c0h,007h,080h,00dh,000h,01ah,000h,037h	; 6700  ...............7
	defb 000h,06bh,000h,054h,000h,0aah,000h,053h,000h,0a2h,052h,0a2h,051h,081h,051h,0a1h	; 6710  .k.T...S..R.Q.Q.
	defb 050h,028h,000h,050h,000h,028h,000h,044h,000h,02ah,000h,015h,080h,00bh,080h,015h	; 6720  P(.P.(.D.*......
	defb 080h,00eh,080h,015h,080h,00ah,080h,01dh,080h,00bh,080h,01dh,080h,00ah,080h,01dh	; 6730  ................
	defb 080h,016h,01dh,032h,03dh,032h,059h,032h,079h,07ch,083h,000h,000h,000h,000h,038h	; 6740  ...2=2Y2y|.....8
	defb 000h,01eh,000h,00fh,000h,0afh,000h,0d7h,000h,0abh,073h,0a8h,0d6h,02fh,05fh,03fh	; 6750  ..........s../_?
	defb 0c6h,078h,007h,060h,060h,060h,060h,030h,0b0h,0b0h,058h,058h,02ch,014h,00ah,084h	; 6760  .x.````0..XX,...
	defb 043h,0a0h,04bh,0e7h,04fh,09fh,04fh,097h,04fh,090h,0dfh,09fh,04ah,09fh,0dfh,08dh	; 6770  C.K.O.O.O...J...
	defb 05fh,01fh,0ffh,000h,0ffh,000h,03fh,000h,01fh,000h,00fh,080h,007h,0c0h,003h,080h	; 6780  _.....?.........
	defb 001h,0f0h,001h,0b8h,001h,078h,000h,0f0h,000h,020h,000h,040h,000h,041h,000h,007h	; 6790  .....x... .@.A..
	defb 000h,079h,081h,001h,002h,002h,012h,012h,025h,025h,000h,04bh,000h,00bh,000h,017h	; 67a0  .y......%%.K....
	defb 000h,020h,000h,040h,00fh,080h,00fh,000h,00fh,0c0h,00fh,080h,00fh,0c0h,00fh,0c0h	; 67b0  . .@............
	defb 00fh,0c0h,00fh,080h,00fh,0c0h,00fh,000h,00fh,0c0h,00fh,080h,01fh,080h,01fh,000h	; 67c0  ................
	defb 01fh,000h,00fh,080h,007h,0c0h,007h,0e0h,00fh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 67d0  ................
	defb 07fh,000h,03fh,000h,03fh,000h,03fh,000h,03fh,000h,00fh,000h,007h,000h,003h,0e0h	; 67e0  ..?.?.?.?.......
	defb 001h,070h,001h,078h,001h,0f8h,001h,0f8h,001h,0f8h,001h,0f0h,003h,0e0h,007h,080h	; 67f0  .p.x............
	defb 00fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,080h,080h,080h	; 6800  ..?.............
	defb 000h,006h,047h,006h,006h,006h,046h,0c6h,0c7h,0c6h,0c6h,0c6h,047h,0c6h,0c6h,046h	; 6810  ..G...F.....G..F
	defb 046h,046h,080h,080h,046h,046h,080h,000h,080h,080h,047h,047h,080h,080h,080h,000h	; 6820  FF..FF....GG....
	defb 0c7h,047h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0f8h,000h	; 6830  .G..............
	defb 0f0h,000h,0e0h,003h,0e0h,005h,0e0h,002h,0c0h,007h,080h,00ah,000h,005h,000h,020h	; 6840  ............... 
	defb 000h,038h,000h,027h,000h,020h,000h,026h,000h,016h,080h,016h,080h,016h,080h,013h	; 6850  .8.'. .&........
	defb 080h,00bh,0c0h,00bh,0c0h,005h,0c0h,005h,0c0h,002h,0c0h,009h,0c0h,004h,0c0h,00bh	; 6860  ................
	defb 0c0h,005h,0c0h,00eh,0c0h,005h,0c0h,002h,0c0h,005h,0c0h,00bh,0c0h,005h,0c0h,00ah	; 6870  ................
	defb 0c0h,005h,0e0h,006h,0e0h,005h,0e0h,002h,0e0h,005h,0e0h,002h,0f0h,001h,0f0h,002h	; 6880  ................
	defb 0f0h,001h,0f8h,000h,080h,000h,000h,000h,000h,032h,000h,01dh,000h,00eh,000h,007h	; 6890  .........2......
	defb 000h,0d7h,000h,0a7h,073h,0a0h,05ch,0beh,07eh,0fch,078h,087h,078h,000h,000h,000h	; 68a0  ....s.\.~.x.x...
	defb 001h,001h,002h,002h,084h,080h,081h,042h,0a4h,049h,032h,085h,04bh,0e7h,04fh,09fh	; 68b0  .......B.I2.K.O.
	defb 05fh,0afh,05eh,0a1h,0bfh,0bfh,014h,0beh,0bfh,09bh,03fh,03fh,0ffh,000h,03fh,000h	; 68c0  _.^.......??..?.
	defb 01fh,000h,00fh,080h,007h,0c0h,003h,0e0h,001h,010h,000h,0b8h,0fch,074h,0f8h,0b0h	; 68d0  .............t..
	defb 044h,096h,076h,096h,016h,014h,026h,025h,026h,027h,046h,04fh,000h,081h,000h,080h	; 68e0  D.v...&%&'FO....
	defb 00ch,040h,006h,040h,007h,0e0h,007h,040h,007h,0a0h,007h,040h,003h,0a0h,003h,0d0h	; 68f0  .@.@...@...@....
	defb 003h,0b0h,001h,0b0h,001h,038h,001h,0b8h,001h,000h,001h,098h,001h,070h,003h,070h	; 6900  .....8.......p.p
	defb 001h,0e0h,000h,0f0h,000h,07ch,000h,0beh,000h,0dfh,000h,0beh,003h,000h,001h,038h	; 6910  .....|.........8
	defb 000h,060h,000h,0c0h,000h,0dfh,000h,0bfh,000h,0bfh,000h,0bfh,000h,0cfh,000h,0c0h	; 6920  .`..............
	defb 000h,070h,003h,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6930  .p..............
	defb 0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,03fh,000h,07fh,000h,0ffh,000h,0feh,000h	; 6940  ......?.?.......
	defb 000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; 6950  ................
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6960  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,083h,000h,001h,000h,000h,038h,01ch,01eh,03eh,0feh	; 6970  ...........8..>.
	defb 0feh,0feh,0fch,0f8h,001h,0c0h,003h,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6980  ................
	defb 0ffh,000h,0ffh,000h,080h,080h,000h,047h,046h,046h,006h,006h,0c6h,0c6h,046h,006h	; 6990  .......GFF....F.
	defb 006h,046h,046h,046h,000h,006h,006h,046h,046h,080h,080h,080h,080h,080h,080h,080h	; 69a0  .FFF...FF.......
	defb 080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 69b0  ................
	defb 000h,0feh,000h,0feh,000h,0fch,000h,0f8h,000h,0e0h,000h,0c0h,001h,0c0h,007h,0c0h	; 69c0  ................
	defb 007h,0e0h,000h,0c0h,000h,080h,000h,000h,003h,000h,030h,000h,038h,000h,03ch,000h	; 69d0  ..........0.8.<.
	defb 07fh,000h,077h,000h,063h,000h,060h,000h,060h,006h,060h,00fh,000h,08fh,000h,0ffh	; 69e0  ..w.c.`.`.`.....
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,0fch,000h,0f0h,000h,0e0h,000h,0c0h,003h,0c0h	; 69f0  ................
	defb 007h,0c0h,007h,0e0h,007h,0e0h,003h,0f0h,000h,0f8h,000h,0f8h,000h,0c0h,000h,000h	; 6a00  ................
	defb 000h,000h,007h,03fh,040h,0c1h,083h,087h,01fh,03fh,07fh,07fh,0ffh,0ffh,03fh,07bh	; 6a10  ...?@....?....?{
	defb 078h,070h,0f0h,002h,0e0h,006h,0e0h,006h,000h,00fh,000h,01fh,000h,0ffh,000h,0ffh	; 6a20  xp..............
	defb 000h,0ffh,000h,001h,000h,001h,028h,000h,078h,000h,0e8h,000h,0a8h,000h,0ach,000h	; 6a30  ......(.x.......
	defb 0bfh,000h,0f7h,000h,0ffh,000h,0efh,000h,0f2h,000h,03ch,000h,030h,001h,030h,001h	; 6a40  ..........<.0.0.
	defb 0f8h,000h,0f8h,000h,0f8h,000h,0fch,000h,0ech,000h,0f6h,000h,0e3h,000h,0e0h,000h	; 6a50  ................
	defb 0c0h,009h,0c0h,00fh,080h,00fh,000h,007h,0c0h,007h,0e0h,003h,0e0h,002h,070h,000h	; 6a60  ..............p.
	defb 070h,000h,038h,000h,01fh,000h,03fh,000h,03fh,000h,000h,080h,000h,0ffh,000h,0ffh	; 6a70  p.8...?.?.......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh	; 6a80  .............?..
	defb 000h,01fh,080h,00fh,080h,00fh,080h,003h,000h,001h,000h,080h,018h,000h,03ch,000h	; 6a90  ..............<.
	defb 038h,001h,030h,003h,060h,007h,040h,00fh,0c0h,00fh,080h,01fh,000h,03fh,000h,07fh	; 6aa0  8.0.`.@......?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,08fh,000h,007h,000h,003h	; 6ab0  ................
	defb 020h,003h,0f0h,003h,0f0h,003h,0c0h,007h,000h,01fh,000h,07fh,000h,0ffh,000h,0ffh	; 6ac0   ...............
	defb 000h,0ffh,000h,080h,080h,000h,000h,000h,006h,006h,046h,0c6h,046h,006h,006h,046h	; 6ad0  ..........F.F..F
	defb 046h,046h,000h,006h,000h,000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 6ae0  FF..............
	defb 080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh	; 6af0  ................
	defb 000h,0fch,000h,0f8h,000h,0f0h,000h,0f0h,003h,0f0h,000h,0f8h,000h,0fch,000h,0feh	; 6b00  ................
	defb 000h,0fch,000h,0fch,000h,0fch,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6b10  ................
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,000h,0e0h,003h,0c0h	; 6b20  ................
	defb 007h,0c0h,007h,0c0h,007h,0c0h,003h,0e0h,000h,0f0h,000h,0f8h,000h,0feh,000h,0fch	; 6b30  ................
	defb 000h,0f8h,000h,0f0h,001h,0f0h,001h,0e0h,003h,0c0h,007h,080h,00ah,000h,01bh,000h	; 6b40  ................
	defb 03dh,07eh,07fh,0ffh,0fah,03ch,03ch,01dh,01dh,000h,05ch,000h,0ech,000h,06ch,000h	; 6b50  =~...<<...\...l.
	defb 02eh,000h,00eh,080h,00eh,000h,01fh,000h,01fh,003h,000h,001h,000h,000h,028h,000h	; 6b60  ..............(.
	defb 078h,000h,0e8h,000h,0a8h,000h,0ach,000h,0bfh,000h,0f7h,000h,0ffh,000h,0efh,000h	; 6b70  x...............
	defb 0f2h,000h,03ch,000h,030h,001h,030h,001h,070h,001h,0f0h,000h,0f8h,000h,0b8h,000h	; 6b80  ..<.0.0.p.......
	defb 0b0h,001h,070h,000h,0c0h,000h,04ch,000h,09eh,000h,0c6h,000h,070h,000h,038h,001h	; 6b90  ..p...L.....p.8.
	defb 098h,001h,0e0h,001h,070h,003h,0e0h,007h,080h,00fh,000h,01fh,000h,00fh,000h,007h	; 6ba0  ....p...........
	defb 000h,003h,0e0h,001h,000h,000h,0f8h,000h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6bb0  ................
	defb 000h,0ffh,000h,07fh,000h,03fh,000h,01fh,000h,00fh,080h,00fh,080h,00fh,080h,01fh	; 6bc0  .....?..........
	defb 000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6bd0  .?..............
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh	; 6be0  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,000h,000h,000h,006h,006h	; 6bf0  ................
	defb 046h,0c6h,0c6h,006h,006h,046h,046h,046h,000h,006h,000h,000h,080h,080h,080h,080h	; 6c00  F....FFF........
	defb 080h,080h,080h,080h,080h,080h,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6c10  ................
	defb 000h,0ffh,000h,0feh,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,000h,0e0h,003h,0f0h	; 6c20  ................
	defb 000h,0f8h,000h,0fch,000h,0fch,000h,0f8h,000h,0f8h,000h,0fch,000h,0fch,000h,0feh	; 6c30  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0f8h,000h,0f0h	; 6c40  ................
	defb 000h,0e0h,000h,0c0h,003h,0c0h,007h,0c0h,007h,0c0h,007h,0e0h,003h,0f0h,000h,0f8h	; 6c50  ................
	defb 000h,0fch,000h,0fch,000h,0fch,000h,0f8h,000h,0f0h,001h,0e0h,001h,0c0h,003h,080h	; 6c60  ................
	defb 007h,000h,00ah,000h,01bh,000h,03dh,07eh,07dh,0feh,0ffh,00fh,030h,013h,00fh,07eh	; 6c70  ......=~}...0..~
	defb 0f8h,074h,03fh,00fh,011h,01eh,01fh,081h,000h,000h,000h,000h,028h,000h,078h,000h	; 6c80  .t?.........(.x.
	defb 0e8h,000h,0a8h,000h,0ach,000h,0bfh,000h,0f7h,000h,0ffh,000h,0efh,000h,0f2h,000h	; 6c90  ................
	defb 03ch,000h,030h,000h,030h,001h,070h,001h,0f0h,000h,0f8h,000h,0b8h,000h,0b0h,000h	; 6ca0  <.0.0.p.........
	defb 070h,000h,0c0h,000h,04ch,000h,09eh,000h,0c6h,000h,070h,000h,038h,000h,098h,000h	; 6cb0  p...L.....p.8...
	defb 0e0h,001h,0f0h,001h,0e0h,003h,080h,007h,000h,01fh,000h,00fh,000h,007h,000h,003h	; 6cc0  ................
	defb 0e0h,003h,0e0h,001h,010h,001h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh	; 6cd0  ................
	defb 000h,03fh,000h,01fh,000h,01fh,000h,00fh,080h,00fh,080h,01fh,080h,01fh,000h,03fh	; 6ce0  .?.............?
	defb 000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 6cf0  ................
	defb 000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh	; 6d00  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,080h,080h,000h,080h,006h,006h,046h,046h	; 6d10  ..............FF
	defb 046h,006h,006h,046h,000h,046h,000h,006h,000h,080h,080h,080h,080h,080h,080h,080h	; 6d20  F..F.F..........
	defb 080h,080h,080h,080h,080h,0feh,000h,0fch,000h,0f8h,000h,0f0h,003h,0f8h,000h,0fch	; 6d30  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0fch	; 6d40  ................
	defb 000h,0f8h,001h,0f0h,003h,0e0h,007h,0e0h,007h,0e0h,007h,0f0h,003h,0f8h,000h,0fch	; 6d50  ................
	defb 000h,0feh,000h,0feh,000h,0fch,000h,0f8h,001h,0f8h,001h,0f0h,003h,0e0h,007h,0c0h	; 6d60  ................
	defb 00fh,080h,01fh,000h,03fh,000h,07fh,000h,07fh,000h,0ffh,000h,0fah,000h,03dh,000h	; 6d70  ....?.........=.
	defb 03ch,080h,01ch,080h,01ch,080h,01ch,0c0h,00eh,0c0h,00eh,0c0h,00eh,0c0h,00fh,0c0h	; 6d80  <...............
	defb 00fh,080h,01fh,080h,01fh,0ebh,000h,0c1h,000h,080h,014h,000h,03ch,000h,074h,000h	; 6d90  ............<.t.
	defb 054h,000h,0d6h,000h,0dfh,000h,0fbh,000h,0ffh,000h,0f7h,000h,0f9h,000h,0feh,000h	; 6da0  T...............
	defb 030h,001h,030h,003h,070h,003h,0f0h,001h,0f8h,000h,0fch,000h,0deh,000h,0efh,000h	; 6db0  0.0.p...........
	defb 0c3h,000h,0c0h,01ch,080h,01fh,080h,03fh,000h,03fh,000h,07fh,000h,03fh,000h,07fh	; 6dc0  .......?.?...?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,07fh,000h,07fh,000h,007h,000h,003h	; 6dd0  ................
	defb 000h,001h,0f8h,001h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh	; 6de0  ................
	defb 000h,03fh,000h,01fh,080h,00fh,0c0h,00fh,0c0h,00fh,0c0h,01fh,000h,03fh,000h,0ffh	; 6df0  .?...........?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,07fh,000h,03fh,000h,01fh,080h,01fh,080h,03fh	; 6e00  .........?.....?
	defb 000h,07fh,000h,0ffh,000h,004h,004h,004h,004h,004h,084h,084h,004h,004h,004h,004h	; 6e10  ................
	defb 004h,080h,080h,080h,080h,09fh,000h,00fh,040h,001h,040h,000h,060h,000h,03ch,000h	; 6e20  ........@.@.`.<.
	defb 01fh,000h,00fh,000h,027h,080h,01fh,080h,00fh,080h,007h,080h,013h,0c0h,00fh,0e0h	; 6e30  ....'...........
	defb 007h,0e0h,007h,0c0h,00eh,080h,018h,080h,000h,000h,001h,000h,041h,000h,041h,000h	; 6e40  ............A.A.
	defb 063h,000h,03eh,000h,01ch,080h,000h,0c0h,000h,0f8h,001h,0f0h,003h,0f0h,003h,0f0h	; 6e50  c.>.............
	defb 003h,0f8h,000h,0ffh,000h,0f0h,000h,0e0h,004h,0c0h,006h,000h,005h,000h,007h,000h	; 6e60  ................
	defb 08fh,000h,08fh,000h,08fh,0c7h,0c3h,0e7h,0efh,0f7h,0edh,02bh,059h,05eh,0e7h,0f9h	; 6e70  ...........+Y^..
	defb 0fch,074h,076h,03ah,03ah,000h,01ch,000h,07ch,001h,0f8h,003h,0c0h,007h,020h,007h	; 6e80  .tv::...|..... .
	defb 060h,00fh,000h,0ffh,000h,01fh,000h,00fh,080h,007h,0c0h,003h,060h,003h,0f0h,001h	; 6e90  `...........`...
	defb 060h,001h,0f0h,001h,078h,001h,048h,001h,080h,001h,070h,003h,080h,007h,0c0h,00fh	; 6ea0  `...x.H...p.....
	defb 0c0h,00fh,040h,007h,040h,003h,060h,003h,0b0h,003h,0b0h,003h,040h,007h,040h,01fh	; 6eb0  ..@.@.`.....@.@.
	defb 040h,01fh,040h,01fh,040h,01fh,040h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh	; 6ec0  @.@.@.@. . . . .
	defb 020h,08fh,020h,08fh,020h,004h,004h,004h,004h,004h,084h,084h,004h,004h,004h,004h	; 6ed0   . . ...........
	defb 004h,080h,080h,080h,080h,0ffh,000h,0c7h,000h,080h,000h,080h,010h,080h,01fh,080h	; 6ee0  ................
	defb 00fh,080h,003h,080h,009h,0c0h,007h,0e0h,003h,0e0h,001h,0e0h,004h,0e0h,003h,0c0h	; 6ef0  ................
	defb 001h,080h,001h,000h,003h,000h,036h,000h,060h,000h,041h,000h,041h,000h,063h,000h	; 6f00  ......6.`.A.A.c.
	defb 03eh,000h,01ch,080h,000h,0c0h,000h,0fch,000h,0f8h,001h,0f0h,003h,0f0h,003h,0f0h	; 6f10  >...............
	defb 003h,0f8h,000h,0ffh,000h,0f8h,000h,0c0h,002h,000h,003h,000h,022h,000h,0a3h,000h	; 6f20  ............"...
	defb 0b7h,000h,0d7h,000h,0c7h,0c3h,0d3h,0e7h,0efh,0f7h,0f5h,0adh,0adh,06eh,0f3h,0fch	; 6f30  .............n..
	defb 0fch,074h,076h,03ah,03ah,000h,01ch,000h,07ch,000h,0f8h,001h,0c0h,003h,020h,00fh	; 6f40  .tv::...|..... .
	defb 060h,01fh,000h,0ffh,000h,00fh,000h,007h,040h,003h,060h,001h,0b0h,001h,0f8h,001h	; 6f50  `.......@.`.....
	defb 0b0h,000h,0f8h,000h,0bch,000h,0a4h,000h,0c0h,001h,038h,001h,080h,003h,0c0h,00fh	; 6f60  ..........8.....
	defb 0c0h,00fh,040h,007h,040h,003h,020h,003h,0d0h,003h,0d0h,003h,000h,007h,040h,00fh	; 6f70  ..@.@. .......@.
	defb 040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh,040h,01fh	; 6f80  @.@.@.@.@.@.@.@.
	defb 040h,01fh,040h,01fh,040h,004h,004h,004h,004h,004h,084h,084h,004h,004h,004h,004h	; 6f90  @.@.@...........
	defb 004h,080h,080h,080h,080h,0ffh,000h,0f1h,000h,0e0h,000h,0e0h,004h,0e0h,007h,0e0h	; 6fa0  ................
	defb 003h,0e0h,001h,0e0h,002h,0f0h,001h,0f0h,001h,0f0h,000h,0e0h,002h,0c0h,001h,080h	; 6fb0  ................
	defb 000h,000h,018h,000h,033h,000h,020h,000h,060h,000h,021h,000h,031h,000h,01fh,080h	; 6fc0  ....3. .`.!.1...
	defb 00eh,0c0h,000h,0e0h,000h,0f0h,000h,0e0h,007h,0e0h,007h,0e0h,006h,0f0h,006h,0f8h	; 6fd0  ................
	defb 000h,0ffh,000h,0ffh,000h,0feh,000h,09ch,000h,008h,001h,000h,041h,000h,0a1h,000h	; 6fe0  ............A...
	defb 0b1h,000h,0d3h,000h,0d3h,0dbh,0d9h,0e7h,06fh,0f7h,0f5h,0adh,0adh,06eh,0f7h,0f9h	; 6ff0  ........o....n..
	defb 0fch,076h,076h,03bh,03bh,000h,0fah,000h,0f6h,000h,088h,000h,040h,002h,0c0h,01eh	; 7000  .vv;;.......@...
	defb 000h,0feh,000h,0feh,000h,00fh,000h,007h,000h,003h,020h,001h,0b0h,001h,058h,000h	; 7010  .......... ...X.
	defb 0fch,000h,0d8h,000h,0fch,000h,0deh,000h,0d2h,000h,0e0h,000h,09ch,000h,080h,001h	; 7020  ................
	defb 0c0h,00fh,040h,00fh,040h,007h,060h,007h,020h,003h,0d0h,003h,0d0h,003h,000h,007h	; 7030  ..@.@.`. .......
	defb 040h,00fh,040h,01fh,040h,01fh,040h,01fh,040h,03fh,080h,03fh,080h,03fh,080h,03fh	; 7040  @.@.@.@.@?.?.?.?
	defb 080h,03fh,080h,03fh,080h,080h,080h,080h,046h,046h,046h,046h,046h,046h,046h,046h	; 7050  .?.?....FFFFFFFF
	defb 046h,046h,0ffh,000h,0ffh,000h,0fch,000h,0f0h,003h,080h,00fh,000h,07ch,080h,037h	; 7060  FF...........|.7
	defb 0c0h,00fh,0c0h,01fh,0e0h,00fh,0c0h,01fh,0e0h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7070  ................
	defb 0ffh,000h,0ffh,000h,003h,000h,001h,0fch,000h,0dah,000h,0d6h,000h,0ceh,000h,0b0h	; 7080  ................
	defb 000h,0b5h,000h,091h,000h,0d6h,000h,00ch,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7090  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,00eh,0e0h,000h,0b1h,000h,0f5h	; 70a0  ................
	defb 000h,06fh,000h,0fdh,000h,07fh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 70b0  .o..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,00fh,0e0h,007h,0f0h,007h,0f0h	; 70c0  ................
	defb 000h,078h,000h,0bfh,000h,0dfh,000h,005h,0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 70d0  .x..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 70e0  ................
	defb 0ddh,000h,000h,022h,000h,0eeh,000h,02ah,001h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 70f0  ..."...*........
	defb 0ffh,000h,080h,080h,080h,080h,046h,046h,046h,046h,080h,080h,080h,080h,0ffh,000h	; 7100  ......FFFF......
	defb 0ffh,000h,0fch,000h,0f0h,003h,0e0h,00fh,0c0h,01fh,0c0h,01eh,080h,03dh,080h,03fh	; 7110  .............=.?
	defb 080h,03dh,080h,03fh,080h,01fh,000h,07fh,000h,077h,080h,00fh,0f0h,000h,0dfh,000h	; 7120  .=.?.....w......
	defb 08bh,020h,001h,074h,000h,0aeh,001h,0dch,003h,0a8h,007h,070h,003h,0e8h,001h,0ech	; 7130  . .t.......p....
	defb 000h,0eeh,000h,0deh,001h,09ch,003h,0f8h,007h,0f0h,00fh,080h,07fh,000h,080h,080h	; 7140  ................
	defb 080h,080h,047h,047h,047h,047h,080h,080h,080h,080h,0f8h,000h,0f0h,007h,0f0h,004h	; 7150  ..GGGG..........
	defb 0e0h,009h,0e0h,008h,0c0h,013h,0c0h,010h,0c0h,017h,0c0h,010h,0c0h,017h,0c0h,010h	; 7160  ................
	defb 0e0h,00bh,0e0h,008h,0f0h,007h,0f0h,007h,0f8h,000h,003h,000h,001h,0fch,003h,008h	; 7170  ................
	defb 007h,0d0h,007h,010h,00fh,0a0h,00fh,020h,00fh,020h,00fh,020h,00fh,020h,00fh,020h	; 7180  ....... . . . . 
	defb 007h,090h,007h,010h,003h,0f8h,001h,0fch,003h,000h,047h,047h,080h,09fh,060h,000h	; 7190  ..........GG..`.
	defb 0b7h,000h,0dbh,000h,0dbh,000h,0edh,000h,0edh,000h,0edh,0e7h,018h,0ffh,000h,007h	; 71a0  ................
	defb 0f8h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f0h,007h,0f8h,0ffh,000h,047h,047h,047h	; 71b0  .............GGG
	defb 083h,000h,000h,000h,000h,07ch,080h,01fh,080h,01fh,000h,07ch,000h,000h,083h,000h	; 71c0  .....|.....|....
	defb 0ffh,000h,000h,000h,000h,000h,000h,0ffh,000h,0ffh,000h,000h,000h,000h,0ffh,000h	; 71d0  ................
	defb 0e3h,000h,001h,008h,000h,00ch,000h,0feh,000h,0feh,000h,00ch,001h,008h,0e3h,000h	; 71e0  ................
	defb 086h,006h,086h,006h,0deh,0f5h,07ah,0d5h,070h,0d3h,047h,048h,000h,050h,000h,054h	; 71f0  ......z.p.GH.P.T
	defb 000h,01ah,080h,015h,0c0h,00ah,0e0h,007h,0f0h,000h,0ffh,000h,0aah,055h,0abh,057h	; 7200  .............U.W
	defb 00ah,0c6h,0e6h,072h,000h,03ah,000h,01ah,000h,018h,001h,058h,003h,0b0h,007h,0e0h	; 7210  ...r.:.....X....
	defb 00fh,000h,0ffh,000h,080h,080h,080h,047h,047h,047h,047h,0ffh,000h,0ffh,000h,0f9h	; 7220  .......GGGG.....
	defb 000h,0f0h,000h,0e0h,006h,0c0h,009h,0c0h,008h,0e0h,004h,0e0h,004h,0e0h,004h,0c0h	; 7230  ................
	defb 00dh,080h,01eh,0c0h,000h,0e1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,03fh	; 7240  ...............?
	defb 000h,01fh,000h,00fh,0c0h,007h,020h,003h,050h,003h,050h,007h,0a0h,00fh,040h,01fh	; 7250  ...... .P.P...@.
	defb 080h,03fh,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,047h,047h,047h,047h,0ffh	; 7260  .?.........GGGG.
	defb 000h,0e3h,000h,0c0h,000h,080h,01ch,000h,022h,000h,021h,000h,020h,080h,010h,080h	; 7270  ........".!. ...
	defb 010h,0c0h,008h,0e0h,004h,0e0h,004h,0f0h,002h,0f0h,003h,0f8h,002h,0f8h,000h,09fh	; 7280  ................
	defb 000h,00fh,000h,007h,060h,003h,090h,001h,088h,001h,068h,001h,068h,001h,048h,003h	; 7290  ....`.....h.h.H.
	defb 050h,003h,090h,007h,0a0h,00fh,040h,01fh,080h,03fh,000h,07fh,000h,0ffh,000h,047h	; 72a0  P.....@..?.....G
	defb 047h,047h,047h,0ffh,000h,0fch,000h,0f0h,000h,0e0h,003h,0c0h,00ch,080h,010h,080h	; 72b0  GGG.............
	defb 010h,000h,020h,000h,020h,000h,020h,080h,010h,080h,010h,0c0h,00ch,0e0h,003h,0f0h	; 72c0  .. . . .........
	defb 000h,0fch,000h,0ffh,000h,03fh,000h,00fh,000h,007h,0c0h,003h,030h,001h,0c8h,001h	; 72d0  .....?......0...
	defb 068h,000h,024h,000h,024h,000h,004h,001h,008h,001h,008h,003h,030h,007h,0c0h,00fh	; 72e0  h.$.$.......0...
	defb 000h,03fh,000h,047h,047h,047h,047h,0ffh,000h,0ffh,000h,0fch,000h,0e0h,000h,0c0h	; 72f0  .?.GGGG.........
	defb 001h,0c0h,00ch,0c0h,006h,0e0h,000h,0c0h,001h,080h,009h,080h,011h,0c0h,000h,0feh	; 7300  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,04fh,000h,007h,000h,007h	; 7310  ...........O....
	defb 020h,007h,040h,00fh,080h,00fh,000h,007h,020h,007h,080h,00fh,080h,03fh,000h,07fh	; 7320   .@..... ....?..
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,047h,047h,047h,047h,0feh,000h,084h,000h,000h	; 7330  .......GGGG.....
	defb 071h,000h,070h,000h,018h,080h,004h,0f1h,000h,0c0h,002h,080h,00ch,000h,038h,002h	; 7340  q.p...........8.
	defb 070h,006h,060h,080h,000h,0e0h,004h,0c1h,008h,0e3h,000h,038h,000h,010h,082h,000h	; 7350  p.`........8....
	defb 0c4h,001h,088h,003h,080h,007h,000h,081h,000h,000h,020h,000h,09eh,000h,086h,000h	; 7360  .......... .....
	defb 000h,009h,040h,007h,060h,003h,070h,003h,030h,087h,000h,047h,047h,047h,047h,0fch	; 7370  ..@.`.p.0..GGGG.
	defb 000h,0c8h,001h,080h,021h,080h,010h,0c6h,000h,0ffh,000h,0bfh,000h,01fh,000h,00fh	; 7380  ....!...........
	defb 040h,007h,000h,083h,000h,083h,010h,006h,020h,00ch,000h,098h,001h,0fch,000h,07fh	; 7390  @....... .......
	defb 000h,03fh,000h,023h,000h,041h,008h,081h,018h,0c3h,000h,0e5h,000h,0f8h,000h,0f0h	; 73a0  .?.#.A..........
	defb 002h,0f8h,000h,0cdh,000h,087h,000h,083h,010h,041h,008h,021h,000h,073h,000h	; 73b0  .........A.!.s.

; ----------------------------------------------------------------------
; DATOS camino_en_uso: Lo de delante y el fondo
;   0x73bf..0x73c3  (4 bytes)
DATA_camino_en_uso:
	defb 0e8h,073h,000h,074h	; 73bf

; ----------------------------------------------------------------------
; DATOS caminos: Que pantalla toca en cada sitio, en las dos fases, y las del
;   fondo
;   0x73c3..0x740d  (74 bytes)
DATA_caminos:
	defb 006h,006h,005h,006h,004h,006h,008h,00bh,007h,004h,009h,008h,006h,009h,004h,008h	; 73c3  ................
	defb 005h,00ch,008h,009h,00eh,005h,006h,002h,002h,000h,001h,003h,000h,000h,002h,003h	; 73d3  ................
	defb 002h,000h,001h,003h,000h,008h,008h,000h,001h,007h,005h,001h,006h,003h,004h,005h	; 73e3  ................
	defb 003h,006h,008h,001h,000h,005h,007h,006h,000h,004h,008h,006h,000h,00dh,009h,00dh	; 73f3  ................
	defb 00bh,00dh,009h,00ah,00ah,00ah,009h,00ch,00dh,00ch	; 7403  ..........

; ----------------------------------------------------------------------
; DATOS cuando_sale_el_diablillo: Cuando sale el diablillo
;   0x740d..0x7437  (42 bytes)
DATA_cuando_sale_el_diablillo:
	defb 00fh,074h,003h,031h,004h,030h,005h,02fh,009h,030h,00eh,030h,00fh,02fh,010h,030h	; 740d  .t.1.0./.0.0./.0
	defb 012h,031h,013h,030h,014h,02fh,0ffh,004h,031h,005h,030h,008h,02fh,00ah,030h,00eh	; 741d  .1.0./..1.0./.0.
	defb 031h,011h,030h,012h,02fh,015h,030h,016h,02fh,0ffh	; 742d  1.0./.0./.

; ----------------------------------------------------------------------
; DATOS enemigos_por_pantalla: Clases y datos; FF separa, y FE es el final
;   0x7437..0x74fe  (199 bytes)
DATA_enemigos_por_pantalla:
	defb 039h,074h,0ffh,0ffh,009h,011h,0ffh,009h,071h,009h,031h,0ffh,009h,072h,009h,031h	; 7437  9t......q.1..r.1
	defb 0ffh,009h,072h,009h,031h,0ffh,00fh,00ch,038h,0ffh,0ffh,001h,031h,0ffh,001h,0f1h	; 7447  ..r.1...8...1...
	defb 0ffh,00fh,00ch,050h,001h,0f1h,0ffh,00fh,00ch,038h,001h,071h,0ffh,009h,070h,0ffh	; 7457  ...P.....8.q..p.
	defb 00fh,00ch,050h,009h,070h,009h,010h,0ffh,0ffh,00fh,00ch,038h,001h,0f2h,001h,071h	; 7467  ..P.p......8...q
	defb 0ffh,001h,0f2h,001h,071h,0ffh,001h,0f2h,001h,071h,0ffh,00fh,00ch,038h,0ffh,00fh	; 7477  ....q....q...8..
	defb 00ch,050h,001h,0feh,0ffh,0ffh,0ffh,004h,005h,0ffh,0feh,0ffh,0ffh,006h,031h,0ffh	; 7487  .P............1.
	defb 006h,031h,006h,031h,0ffh,010h,00ch,002h,006h,011h,006h,012h,009h,071h,0ffh,006h	; 7497  .1.1.........q..
	defb 002h,009h,072h,0ffh,006h,001h,006h,001h,009h,072h,0ffh,006h,002h,009h,072h,0ffh	; 74a7  ..r......r....r.
	defb 004h,002h,0ffh,010h,00ch,007h,0ffh,004h,006h,0ffh,010h,00ch,004h,00ch,000h,0ffh	; 74b7  ................
	defb 010h,004h,002h,00ch,000h,0ffh,006h,001h,009h,001h,0ffh,006h,0f1h,009h,0f1h,00ch	; 74c7  ................
	defb 000h,0ffh,006h,0f1h,006h,0f1h,00ch,000h,0ffh,006h,0f2h,006h,0f1h,00ch,000h,0ffh	; 74d7  ................
	defb 006h,0f2h,009h,0f1h,00ch,000h,0ffh,0ffh,00dh,000h,0ffh,010h,00ch,007h,0ffh,00dh	; 74e7  ................
	defb 001h,0ffh,00dh,016h,0ffh,0ffh,0feh	; 74f7

; ----------------------------------------------------------------------
; DATOS fichas_de_los_enemigos: Dieciocho bytes cada una
;   0x74fe..0x75c7  (201 bytes)
DATA_fichas_de_los_enemigos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 74fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 750e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 751e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 752e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 753e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 754e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 755e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 756e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 757e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 758e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 759e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75be  .........

; ----------------------------------------------------------------------
; DATOS ficha_de_lorna: Y lo suyo
;   0x75c7..0x75ec  (37 bytes)
DATA_ficha_de_lorna:
	defb 002h,08ah,089h,004h,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75c7  ....8...........
	defb 000h,000h,000h,090h,091h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75d7  ................
	defb 000h,000h,000h,000h,000h	; 75e7

; ----------------------------------------------------------------------
; DATOS fichas_que_no_se_mueven_de_sitio: Fichas que no se mueven de sitio
;   0x75ec..0x76e9  (253 bytes)
DATA_fichas_que_no_se_mueven_de_sitio:
	defb 00eh,0abh,08fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75ec  ................
	defb 000h,000h,000h,0b9h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75fc  ................
	defb 000h,000h,000h,000h,000h,035h,096h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 760c  .....5..........
	defb 000h,000h,000h,000h,000h,000h,000h,035h,096h,000h,000h,000h,000h,000h,000h,000h	; 761c  .......5........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,035h,096h,000h,000h,000h,000h,000h	; 762c  .........5......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,035h,096h,000h,000h,000h	; 763c  ...........5....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,035h,096h,000h	; 764c  .............5..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07dh	; 765c  ...............}
	defb 089h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 766c  ................
	defb 000h,01bh,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 767c  ................
	defb 000h,000h,000h,01bh,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 768c  ................
	defb 000h,000h,000h,000h,000h,01bh,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 769c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,01bh,0a0h,000h,000h,000h,000h,000h,000h,000h	; 76ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01bh,0a0h,000h,000h,000h,000h,000h	; 76bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05ah,09eh,000h,000h,000h	; 76cc  ...........Z....
	defb 000h,000h,000h,0a4h,0a4h,000h,000h,000h,000h,000h,000h,000h,000h	; 76dc  .............

; ----------------------------------------------------------------------
; DATOS plantillas: Lo que se copia en cada ficha
;   0x76e9..0x7717  (46 bytes)
DATA_plantillas:
	defb 07ah,095h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07ch,095h,000h,000h,000h,001h	; 76e9  z.........|.....
	defb 000h,033h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c8h,095h,000h,000h	; 76f9  .3..............
	defb 000h,001h,000h,032h,0cah,095h,000h,000h,000h,000h,000h,034h,0a0h,0a0h	; 7709  ...2.......4..

; ----------------------------------------------------------------------
; DATOS estado_de_la_fase: La camara y lo que se ha movido
;   0x7717..0x7732  (27 bytes)
DATA_estado_de_la_fase:
	defb 000h,050h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7717  .P..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7727  ...........

; ----------------------------------------------------------------------
; DATOS animaciones: Que figura toca en cada paso; FF, y por cual sigue. Y los
;   saltos
;   0x7732..0x77e0  (174 bytes)
DATA_animaciones:
	defb 000h,001h,002h,003h,004h,0ffh,000h,0ffh,005h,006h,0ffh,000h,009h,009h,000h,0ffh	; 7732  ................
	defb 005h,00ah,00ah,00ah,005h,0ffh,005h,00bh,00bh,00ch,00ch,00bh,005h,0ffh,00dh,00eh	; 7742  ................
	defb 00fh,00fh,00fh,0ffh,007h,00ah,010h,05bh,077h,0fah,000h,0fbh,000h,0fdh,0feh,0ffh	; 7752  .......[w.......
	defb 001h,002h,003h,005h,006h,005h,005h,005h,005h,011h,012h,013h,012h,0ffh,016h,016h	; 7762  ................
	defb 016h,016h,016h,019h,019h,0ffh,016h,016h,017h,017h,018h,018h,018h,017h,017h,0ffh	; 7772  ................
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01eh,01eh,01eh,01eh,01ah,0ffh,01dh,01dh,01dh,01dh	; 7782  ................
	defb 01dh,01eh,01eh,01bh,01bh,01ah,0ffh,01ah,01bh,01ch,01bh,0ffh,021h,021h,021h,021h	; 7792  ............!!!!
	defb 022h,022h,0ffh,01fh,020h,0ffh,023h,023h,023h,024h,024h,025h,025h,025h,024h,024h	; 77a2  "".. .###$$%%%$$
	defb 023h,023h,0ffh,023h,023h,024h,024h,025h,025h,024h,024h,025h,025h,024h,024h,023h	; 77b2  ##.##$$%%$$%%$$#
	defb 023h,0ffh,027h,028h,027h,029h,0ffh,02bh,02bh,02ch,02ch,02dh,02dh,02ch,02ch,0ffh	; 77c2  #.'(').++,,--,,.
	defb 034h,034h,034h,0ffh,038h,038h,038h,039h,039h,03ah,03bh,03ch,03dh,0ffh	; 77d2  444.88899:;<=.

; ----------------------------------------------------------------------
; DATOS lista_de_enemigos: Catorce sitios
;   0x77e0..0x77fe  (30 bytes)
DATA_lista_de_enemigos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77f0  ..............

; ----------------------------------------------------------------------
; DATOS textos_de_la_fase: Y los del final
;   0x77fe..0x7963  (357 bytes)
DATA_textos_de_la_fase:
	defb 001h,00dh,020h,046h,041h,053h,045h,03eh,031h,000h,001h,009h,050h,050h,055h,04ch	; 77fe  .. FASE>1...PPUL
	defb 053h,041h,03eh,044h,049h,053h,050h,041h,052h,04fh,000h,001h,008h,058h,049h,04eh	; 780e  SA>DISPARO...XIN
	defb 054h,045h,04eh,054h,041h,04ch,04fh,03eh,044h,045h,03eh,04eh,055h,045h,056h,04fh	; 781e  TENTALO>DE>NUEVO
	defb 000h,002h,004h,038h,043h,04fh,04eh,053h,045h,047h,055h,049h,053h,054h,045h,03eh	; 782e  ...8CONSEGUISTE>
	defb 053h,04fh,042h,052h,045h,056h,049h,056h,049h,052h,000h,00ah,050h,041h,04ch,03eh	; 783e  SOBREVIVIR..PAL>
	defb 050h,041h,04eh,054h,041h,04eh,04fh,000h,003h,004h,038h,052h,045h,043h,055h,045h	; 784e  PANTANO...8RECUE
	defb 052h,044h,041h,03eh,051h,055h,045h,03eh,04ch,041h,03eh,043h,04ch,041h,056h,045h	; 785e  RDA>QUE>LA>CLAVE
	defb 000h,009h,050h,050h,041h,052h,041h,03eh,04ch,041h,03eh,046h,041h,053h,045h,03eh	; 786e  ..PPARA>LA>FASE>
	defb 032h,03eh,045h,053h,03ah,000h,006h,068h,04ch,04fh,04ch,049h,000h,003h,004h,038h	; 787e  2>ES:..hLOLI...8
	defb 043h,04fh,04eh,053h,045h,047h,055h,049h,053h,054h,045h,03eh,041h,054h,052h,041h	; 788e  CONSEGUISTE>ATRA
	defb 056h,045h,053h,041h,052h,000h,006h,050h,045h,04ch,03eh,050h,04fh,042h,04ch,041h	; 789e  VESAR..PEL>POBLA
	defb 044h,04fh,000h,004h,068h,059h,03eh,041h,050h,04fh,044h,045h,052h,041h,052h,054h	; 78ae  DO..hY>APODERART
	defb 045h,03eh,044h,045h,03eh,055h,04eh,041h,03eh,04dh,04fh,054h,04fh,000h,003h,004h	; 78be  E>DE>UNA>MOTO...
	defb 038h,052h,045h,043h,055h,045h,052h,044h,041h,03eh,051h,055h,045h,03eh,04ch,041h	; 78ce  8RECUERDA>QUE>LA
	defb 03eh,043h,04ch,041h,056h,045h,000h,009h,050h,050h,041h,052h,041h,03eh,04ch,041h	; 78de  >CLAVE..PPARA>LA
	defb 03eh,046h,041h,053h,045h,03eh,033h,03eh,045h,053h,03ah,000h,006h,068h,050h,04ch	; 78ee  >FASE>3>ES:..hPL
	defb 041h,04eh,049h,04eh,047h,041h,000h,003h,009h,038h,051h,055h,049h,045h,052h,045h	; 78fe  ANINGA...8QUIERE
	defb 053h,03eh,056h,04fh,04ch,056h,045h,052h,03eh,041h,000h,00dh,050h,04ch,041h,03eh	; 790e  S>VOLVER>A..PLA>
	defb 046h,041h,053h,045h,03eh,031h,000h,010h,068h,053h,03fh,04eh,000h,003h,008h,038h	; 791e  FASE>1..hS?N...8
	defb 051h,055h,049h,045h,052h,045h,053h,03eh,050h,041h,053h,041h,052h,03eh,041h,03eh	; 792e  QUIERES>PASAR>A>
	defb 04ch,041h,000h,00ch,050h,046h,041h,053h,045h,03eh,033h,000h,00eh,068h,053h,03fh	; 793e  LA..PFASE>3..hS?
	defb 04eh,000h,001h,008h,040h,043h,041h,052h,047h,041h,04eh,044h,04fh,03eh,046h,041h	; 794e  N...@CARGANDO>FA
	defb 053h,045h,03eh,033h,000h	; 795e

; ======================================================================
; CODIGO 0x7963..0x7ec3  (1376 bytes)
; ======================================================================


empieza_una_partida:		; El letrero de la fase y las tres teclas de las vidas infinitas
	ld a,(0c300h)		;7963   ; la fase
	add a,030h		;7966   ; la fase + 0x30
	ld (07806h),a		;7968   ; guarda el numero de fase del letrero
	call 0c65ah		;796b
	ld hl,077feh		;796e   ; Y los del final
	call 0c487h		;7971
	ld a,(0c308h)		;7974   ; si se sigue la misma partida
	or a			;7977   ; si se sigue la misma partida: es cero?
	jr z,empieza_una_partida_1		;7978   ; si: adelante, a 0x7982: si las vidas son infinitas
	call espera		;797a   ; espera
	call espera		;797d   ; espera
	jr juega_la_fase		;7980   ; juega la fase
empieza_una_partida_1:
	ld hl,07808h		;7982
	call 0c487h		;7985
	xor a			;7988   ; A a cero, para si las vidas son infinitas
	ld (0c301h),a		;7989   ; guarda si las vidas son infinitas
espera_a_que_dispares:		; Y mira si se aprietan A, B, H e I
	call 0c309h		;798c
	ld a,000h		;798f
	call 0c397h		;7991
	ld a,(0c363h)		;7994   ; si se pulsa disparo
	jr nz,espera_a_que_dispares_1		;7997   ; no: adelante, a 0x799E: empieza la fase
	ld a,001h		;7999   ; 1, para si las vidas son infinitas
	ld (0c301h),a		;799b   ; guarda si las vidas son infinitas
espera_a_que_dispares_1:
	or a			;799e   ; 1, para si las vidas son infinitas: es cero?
	jr z,espera_a_que_dispares		;799f   ; si: Y mira si se aprietan A, B, H e I
juega_la_fase:		; Juega la fase
	call 0c65ah		;79a1
	call empieza_la_fase		;79a4   ; empieza la fase
	call 0b72fh		;79a7
	call 0c635h		;79aa
	call 0c65ah		;79ad
	ld a,(0c300h)		;79b0   ; la fase
	add a,030h		;79b3   ; la fase + 0x30
	ld (07806h),a		;79b5   ; guarda el numero de fase del letrero
	ld hl,077feh		;79b8   ; Y los del final
	call 0c487h		;79bb
	ld a,(07719h)		;79be   ; si se ha llegado al final
	or a			;79c1   ; si se ha llegado al final: es cero?
	jr nz,fase_acabada		;79c2   ; no: letrero, clave y a la siguiente
	call 0c65ah		;79c4
	ld hl,07819h		;79c7
	call 0c487h		;79ca
	call espera		;79cd   ; espera
	call espera		;79d0   ; espera
vuelve_a_la_fase_1_o_no:		; Pregunta si se quiere
	xor a			;79d3   ; A a cero, para si se sigue la misma partida
	ld (0c308h),a		;79d4   ; guarda si se sigue la misma partida
	ld a,(0c300h)		;79d7   ; la fase
	cp 001h		;79da   ; la fase: 1?
	jp z,empieza_una_partida		;79dc   ; si: el letrero de la fase y las tres teclas de las vidas infinitas
	call 0c65ah		;79df
	ld hl,07905h		;79e2
	call 0c487h		;79e5
	call espera		;79e8   ; espera
	call 0c374h		;79eb
	jp nz,empieza_una_partida		;79ee   ; no: el letrero de la fase y las tres teclas de las vidas infinitas
	ld a,001h		;79f1   ; 1, para la fase
	ld (0c300h),a		;79f3   ; guarda la fase
	jp empieza_una_partida		;79f6   ; el letrero de la fase y las tres teclas de las vidas infinitas
fase_acabada:		; Letrero, clave y a la siguiente
	ld a,001h		;79f9   ; 1, para si se sigue la misma partida
	ld (0c308h),a		;79fb   ; guarda si se sigue la misma partida
	ld a,(0c300h)		;79fe   ; la fase
	cp 002h		;7a01   ; la fase: 2?
	jr z,pasa_a_la_fase_3		;7a03   ; si: lee la cinta
	ld a,002h		;7a05   ; 2, para la fase
	ld (0c300h),a		;7a07   ; guarda la fase
	ld hl,0782fh		;7a0a
	call 0c487h		;7a0d
	call espera		;7a10   ; espera
	call espera		;7a13   ; espera
	call espera		;7a16   ; espera
	call espera		;7a19   ; espera
	call 0c65ah		;7a1c
	ld hl,07856h		;7a1f
	call 0c487h		;7a22
	call espera		;7a25   ; espera
	call 0c389h		;7a28
	jp empieza_una_partida		;7a2b   ; el letrero de la fase y las tres teclas de las vidas infinitas
pasa_a_la_fase_3:		; Lee la cinta
	ld hl,0788bh		;7a2e
	call 0c487h		;7a31
	call espera		;7a34   ; espera
	call espera		;7a37   ; espera
	call espera		;7a3a   ; espera
	call espera		;7a3d   ; espera
	call 0c65ah		;7a40
	ld hl,078cch		;7a43
	call 0c487h		;7a46
	call espera		;7a49   ; espera
	call 0c389h		;7a4c
	call 0c65ah		;7a4f
	ld hl,0792bh		;7a52
	call 0c487h		;7a55
	call 0c374h		;7a58
	jp nz,vuelve_a_la_fase_1_o_no		;7a5b   ; no: pregunta si se quiere
	ld a,003h		;7a5e   ; 3, para la fase
	ld (0c300h),a		;7a60   ; guarda la fase
	call 0c65ah		;7a63
	ld hl,07950h		;7a66
	call 0c487h		;7a69
	ld ix,00f26h		;7a6c
	push ix		;7a70   ; guarda IX: se saca mas adelante, en otra parte
	ld de,08a50h		;7a72
	ld a,082h		;7a75
	jp 0c6d2h		;7a77
espera:		; Espera
	xor a			;7a7a   ; A a cero, y sin acarreo
	ld b,a			;7a7b
espera_1:
	push hl			;7a7c   ; guarda HL: hace falta para otra cosa
	push hl			;7a7d   ; guarda HL: hace falta para otra cosa
	push hl			;7a7e   ; guarda HL: hace falta para otra cosa
	push hl			;7a7f   ; guarda HL: hace falta para otra cosa
	push hl			;7a80   ; HL pasa a HL
	pop hl			;7a81   ; y ya esta en HL
	pop hl			;7a82   ; HL otra vez, como en 0x7A7F
	pop hl			;7a83   ; HL otra vez, como en 0x7A7E
	pop hl			;7a84   ; HL otra vez, como en 0x7A7D
	pop hl			;7a85   ; HL otra vez, como en 0x7A7C
	djnz espera_1		;7a86   ; repite desde 0x7A7C, B vueltas
	dec a			;7a88
	jr nz,espera_1		;7a89   ; no: atras, a 0x7A7C
	ret			;7a8b   ; fin de espera
empieza_la_fase:		; Empieza la fase
	call 0c635h		;7a8c
	call 0b72fh		;7a8f
	call prepara_la_fase		;7a92   ; vidas, energia y los datos de la que toca
vuelta_del_juego:		; Pausa, teclas, fichas y pantalla
	ld a,(0c364h)		;7a95   ; si se pulsa pausa
	or a			;7a98   ; si se pulsa pausa: es cero?
	jr z,pausa_3		;7a99   ; si: adelante, a 0x7AE0: Y si se aprietan dos contrarias, ninguna
	call 0c635h		;7a9b
	di			;7a9e   ; sin interrupciones mientras: si se pulsa arriba
	call 0b72fh		;7a9f
	ld hl,0c35fh		;7aa2   ; si se pulsa arriba
	xor a			;7aa5   ; A a cero, y sin acarreo
	ld (hl),a			;7aa6   ; lo guarda en si se pulsa arriba
	ld d,h			;7aa7   ; si se pulsa arriba, byte alto, a D
	ld e,l			;7aa8   ; si se pulsa arriba, byte bajo, a E
	inc de			;7aa9   ; DE al byte siguiente, para la proxima
	ld bc,00005h		;7aaa   ; 5 bytes
	ldir		;7aad   ; copia si se pulsa arriba
pausa:		; Pausa
	ld hl,(0c372h)		;7aaf   ; la tecla de pausa
	ld a,l			;7ab2   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7ab3   ; que fila del teclado
	and 0f0h		;7ab5   ; A: solo los bits de 0xF0
	add a,l			;7ab7   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7ab8   ; que fila del teclado
	in a,(0a9h)		;7aba   ; la fila del teclado
	and h			;7abc   ; A, solo lo comun con la tecla de pausa, byte alto
	jr z,pausa		;7abd   ; si: pausa
pausa_1:
	ld a,l			;7abf   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7ac0   ; que fila del teclado
	and 0f0h		;7ac2   ; A: solo los bits de 0xF0
	add a,l			;7ac4   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7ac5   ; que fila del teclado
	in a,(0a9h)		;7ac7   ; la fila del teclado
	and h			;7ac9   ; A, solo lo comun con la tecla de pausa, byte alto
	jr nz,pausa_1		;7aca   ; no: atras, a 0x7ABF: que fila del teclado
pausa_2:
	ld a,l			;7acc   ; la tecla de pausa, byte bajo, a A
	in a,(0aah)		;7acd   ; que fila del teclado
	and 0f0h		;7acf   ; A: solo los bits de 0xF0
	add a,l			;7ad1   ; A + la tecla de pausa, byte bajo
	out (0aah),a		;7ad2   ; que fila del teclado
	in a,(0a9h)		;7ad4   ; la fila del teclado
	and h			;7ad6   ; A, solo lo comun con la tecla de pausa, byte alto
	jr z,pausa_2		;7ad7   ; si: atras, a 0x7ACC: que fila del teclado
	ld hl,interrupcion		;7ad9   ; la rutina: solo cuenta cuadros
	call 0c628h		;7adc
	ei			;7adf   ; vuelven las interrupciones
pausa_3:
	call lee_las_teclas		;7ae0   ; Y si se aprietan dos contrarias, ninguna
	ld a,(0c301h)		;7ae3   ; si las vidas son infinitas
	or a			;7ae6   ; si las vidas son infinitas: es cero?
	jr nz,pausa_4		;7ae7   ; no: adelante, a 0x7AEE: si se ha llegado al final
	ld a,(0c306h)		;7ae9   ; las vidas
	or a			;7aec   ; las vidas: es cero?
	ret z			;7aed   ; sale de pausa si es cero: las vidas
pausa_4:
	ld a,(07719h)		;7aee   ; si se ha llegado al final
	or a			;7af1   ; si se ha llegado al final: es cero?
	jr z,pausa_5		;7af2   ; si: adelante, a 0x7AFF: los cuadros que hay que esperar
	ld a,(075cah)		;7af4   ; la columna de Lorna
	cp 017h		;7af7   ; la columna de Lorna: 0x17?
	jr c,pausa_5		;7af9   ; si: adelante, a 0x7AFF: los cuadros que hay que esperar
	call cortina_que_se_cierra		;7afb   ; cortina que se cierra
	ret			;7afe   ; fin de pausa
pausa_5:
	ei			;7aff   ; vuelven las interrupciones
pausa_6:
	halt			;7b00
	ld a,(07ec3h)		;7b01   ; los cuadros que hay que esperar
	or a			;7b04   ; los cuadros que hay que esperar: es cero?
	jr nz,pausa_6		;7b05   ; no: atras, a 0x7B00: los cuadros que hay que esperar
	call numero_al_azar		;7b07   ; numero al azar
	ld a,004h		;7b0a   ; 4, para los cuadros que hay que esperar
	ld (07ec3h),a		;7b0c   ; guarda los cuadros que hay que esperar
	ld hl,07ec4h		;7b0f   ; la cuenta de cuadros
	inc (hl)			;7b12   ; la cuenta de cuadros + 1
	ld hl,077fdh		;7b13   ; la espera entre enemigos
	ld a,(hl)			;7b16   ; lee la espera entre enemigos
	sub 001h		;7b17   ; la espera entre enemigos - 1
	adc a,000h		;7b19   ; la espera entre enemigos + 0, con el acarreo
	ld (hl),a			;7b1b   ; lo guarda en la espera entre enemigos
	call sube_la_pantalla		;7b1c   ; del bufer a la VRAM
	call toca_los_sonidos		;7b1f   ; toca los sonidos
	call pinta_por_donde_vas		;7b22   ; el punto que parpadea en la linea del panel
	call quita_las_marcas		;7b25   ; quita las marcas
	call cuenta_las_vidas		;7b28   ; de una en una
	call mueve_la_barra_de_los_disparos		;7b2b   ; mueve la barra de los disparos
	jp vuelta_del_juego		;7b2e   ; pausa, teclas, fichas y pantalla
prepara_la_fase:		; Vidas, energia y los datos de la que toca
	ld a,(0c308h)		;7b31   ; si se sigue la misma partida
	or a			;7b34   ; si se sigue la misma partida: es cero?
	jr nz,prepara_la_fase_1		;7b35   ; no: adelante, a 0x7B46: el lado del diablillo
	ld a,003h		;7b37   ; 3, para las vidas
	ld (0c306h),a		;7b39   ; guarda las vidas
	ld a,004h		;7b3c   ; 4, para los disparos que quedan
	ld (0c304h),a		;7b3e   ; guarda los disparos que quedan
	ld a,03fh		;7b41   ; 0x3F, para la energia
	ld (0c302h),a		;7b43   ; guarda la energia
prepara_la_fase_1:
	xor a			;7b46   ; A a cero, para el lado del diablillo
	ld (0771fh),a		;7b47   ; guarda el lado del diablillo
	ld (0771ah),a		;7b4a   ; guarda hacia donde iba el que agarra
	ld a,(0c300h)		;7b4d   ; la fase
	cp 001h		;7b50   ; la fase: 1?
	jr nz,prepara_la_fase_2		;7b52   ; no: prepara la fase 2
	ld hl,073c3h		;7b54   ; que pantalla toca en cada sitio, en las dos fases, y las del fondo
	ld (073bfh),hl		;7b57   ; guarda el camino
	ld hl,073dah		;7b5a
	ld (073c1h),hl		;7b5d   ; guarda el camino del fondo
	ld hl,0740fh		;7b60
	ld (0740dh),hl		;7b63   ; guarda cuando sale el diablillo
	ld hl,07439h		;7b66
	ld (07437h),hl		;7b69   ; guarda los enemigos por pantalla
	ld a,068h		;7b6c   ; 0x68, para la altura del suelo
	ld (07718h),a		;7b6e   ; guarda la altura del suelo
	ld hl,02100h		;7b71   ; el byte de color del MSX
	ld (07da6h),hl		;7b74   ; guarda los colores de las letras
	ld hl,021e0h		;7b77   ; 216, de ocho bytes
	ld (07db1h),hl		;7b7a   ; guarda las letras
	ld hl,028a0h		;7b7d   ; de cuatro por cuatro letras
	ld (038e6h),hl		;7b80   ; guarda las piezas
	ld hl,02b40h		;7b83   ; de veintiocho piezas
	ld (038e4h),hl		;7b86   ; guarda las pantallas distintas
	jr prepara_la_fase_2_1		;7b89   ; adelante, a 0x7BC0: la pantalla de la camara
prepara_la_fase_2:		; Prepara la fase 2
	ld hl,073e8h		;7b8b
	ld (073bfh),hl		;7b8e   ; guarda el camino
	ld hl,07400h		;7b91
	ld (073c1h),hl		;7b94   ; guarda el camino del fondo
	ld hl,07424h		;7b97
	ld (0740dh),hl		;7b9a   ; guarda cuando sale el diablillo
	ld hl,07492h		;7b9d
	ld (07437h),hl		;7ba0   ; guarda los enemigos por pantalla
	ld a,050h		;7ba3   ; 0x50, para la altura del suelo
	ld (07718h),a		;7ba5   ; guarda la altura del suelo
	ld hl,02d00h		;7ba8   ; el byte de color del MSX
	ld (07da6h),hl		;7bab   ; guarda los colores de las letras
	ld hl,02de0h		;7bae   ; 216, de ocho bytes
	ld (07db1h),hl		;7bb1   ; guarda las letras
	ld hl,034a0h		;7bb4   ; de cuatro por cuatro letras
	ld (038e6h),hl		;7bb7   ; guarda las piezas
	ld hl,03740h		;7bba   ; de veintiocho piezas
	ld (038e4h),hl		;7bbd   ; guarda las pantallas distintas
prepara_la_fase_2_1:
	xor a			;7bc0   ; A a cero, para la pantalla de la camara
	ld (07728h),a		;7bc1   ; guarda la pantalla de la camara
	ld (075cch),a		;7bc4   ; guarda la pantalla de Lorna
	ld (07724h),a		;7bc7   ; guarda el ultimo enemigo del agujero
	ld hl,075c8h		;7bca
	call coloca_a_lorna		;7bcd   ; Y trae las dos pantallas
	ld hl,interrupcion		;7bd0   ; la rutina: solo cuenta cuadros
	call 0c628h		;7bd3
	ei			;7bd6   ; vuelven las interrupciones
	call cortina_que_se_abre		;7bd7   ; cortina que se abre
	ret			;7bda   ; fin de prepara_la_fase_2
monta_una_pantalla:		; Veinticuatro piezas, y que se puede pisar; hay sitio para dos
	push af			;7bdb   ; guarda A y banderas: hace falta para otra cosa (el camino)
	ld c,a			;7bdc
	ld b,000h		;7bdd   ; B a cero: solo cuenta C
	ld hl,(073bfh)		;7bdf   ; el camino
	add hl,bc			;7be2   ; el camino + BC
	ld a,(hl)			;7be3   ; lee el camino
	ld l,a			;7be4   ; el camino, a L
	ld h,000h		;7be5   ; H a cero, para multiplicar solo L
	add hl,hl			;7be7   ; x 4: el camino
	add hl,hl			;7be8   ; x 4: el camino
	ld e,l			;7be9   ; el camino, a E
	ld d,h			;7bea   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7beb   ; HL x 2, y quedan 2
	add hl,hl			;7bec   ; HL x 2, y quedan 1
	add hl,hl			;7bed   ; HL x 2, y ya esta
	sbc hl,de		;7bee   ; HL - DE
	ld de,(038e4h)		;7bf0   ; las pantallas distintas
	add hl,de			;7bf4   ; HL + las pantallas distintas
	exx			;7bf5   ; cambia al otro juego de registros: la pantalla de la camara
	pop af			;7bf6   ; A y banderas otra vez: la pantalla de la camara
	push af			;7bf7   ; guarda A y banderas mientras llama a pone_las_letras_de_las_piezas
	ld c,a			;7bf8
	ld a,(07728h)		;7bf9   ; la pantalla de la camara
	ld de,00680h		;7bfc   ; el fondo y lo de delante, letra a letra
	cp c			;7bff   ; la pantalla de la camara, contra C
	jr z,monta_una_pantalla_1		;7c00   ; si: adelante, a 0x7C05: pone las letras de las piezas
	ld de,00840h		;7c02
monta_una_pantalla_1:
	exx			;7c05   ; vuelve a los de antes: pone las letras de las piezas
	call pone_las_letras_de_las_piezas		;7c06   ; pone las letras de las piezas
	pop af			;7c09   ; A y banderas otra vez: la pantalla de la camara
	ld c,a			;7c0a
	ld a,(07728h)		;7c0b   ; la pantalla de la camara
	ld hl,00300h		;7c0e   ; las marcas de lo que cambia
	ld de,00680h		;7c11   ; el fondo y lo de delante, letra a letra
	cp c			;7c14   ; la pantalla de la camara, contra C
	jr z,monta_una_pantalla_2		;7c15   ; si: adelante, a 0x7C1D
	ld hl,004c0h		;7c17
	ld de,00840h		;7c1a
monta_una_pantalla_2:
	push hl			;7c1d   ; guarda HL: hace falta para otra cosa
	push de			;7c1e   ; guarda DE, que saldra en HL
	ld bc,001c0h		;7c1f
monta_una_pantalla_3:
	ld a,001h		;7c22   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;7c24   ; lo guarda donde apunta HL
	inc hl			;7c25   ; HL al byte siguiente, para la proxima
	dec bc			;7c26   ; BC, una vuelta menos
	ld a,b			;7c27   ; queda algo en BC?
	or c			;7c28   ; cero si los dos bytes de BC lo son
	jr nz,monta_una_pantalla_3		;7c29   ; no: atras, a 0x7C22
	pop hl			;7c2b   ; HL, con lo que habia en DE
	ld a,(07718h)		;7c2c   ; la altura del suelo
	srl a		;7c2f   ; entre 8: la altura del suelo
	srl a		;7c31   ; entre 8: la altura del suelo
	srl a		;7c33   ; entre 8: la altura del suelo
	ld c,a			;7c35   ; la altura del suelo, a C
	add hl,bc			;7c36   ; HL + BC
	ex de,hl			;7c37   ; HL pasa a DE, y al reves
	pop hl			;7c38   ; HL otra vez, como en 0x7C1D
	add hl,bc			;7c39   ; HL + BC
	ld a,01ch		;7c3a
	ld bc,00010h		;7c3c
monta_una_pantalla_4:
	ex af,af'			;7c3f   ; guarda A en el otro juego
	ld a,(de)			;7c40   ; lee el byte que toca
	cp 030h		;7c41   ; 0x30?
	jr c,monta_una_pantalla_6		;7c43   ; si: adelante, a 0x7C4F
	cp 0b4h		;7c45   ; 0xB4?
	jr nc,monta_una_pantalla_5		;7c47   ; no: adelante, a 0x7C4D
	cp 082h		;7c49   ; 0x82?
	jr nc,monta_una_pantalla_6		;7c4b   ; no: adelante, a 0x7C4F
monta_una_pantalla_5:
	ld (hl),005h		;7c4d
monta_una_pantalla_6:
	add hl,bc			;7c4f   ; HL + BC
	ex de,hl			;7c50   ; HL pasa a DE, y al reves
	add hl,bc			;7c51   ; HL + BC
	ex de,hl			;7c52   ; HL pasa a DE, y al reves
	ex af,af'			;7c53   ; recupera el A guardado
	dec a			;7c54
	jr nz,monta_una_pantalla_4		;7c55   ; no: atras, a 0x7C3F
	ret			;7c57   ; fin de monta_una_pantalla
monta_el_fondo:		; A la mitad de velocidad que lo de delante
	push af			;7c58   ; guarda A y banderas: hace falta para otra cosa (0 vueltas)
	srl a		;7c59   ; A: entre 2
	ld c,a			;7c5b
	ld b,000h		;7c5c   ; 0 vueltas
	ld hl,(073c1h)		;7c5e   ; el camino del fondo
	add hl,bc			;7c61   ; el camino del fondo + BC
	ld a,(hl)			;7c62   ; lee el camino del fondo
	ld l,a			;7c63   ; el camino del fondo, a L
	ld h,000h		;7c64   ; H a cero, para multiplicar solo L
	add hl,hl			;7c66   ; x 4: el camino del fondo
	add hl,hl			;7c67   ; x 4: el camino del fondo
	ld e,l			;7c68   ; el camino del fondo, a E
	ld d,h			;7c69   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;7c6a   ; HL x 2, y quedan 2
	add hl,hl			;7c6b   ; HL x 2, y quedan 1
	add hl,hl			;7c6c   ; HL x 2, y ya esta
	sbc hl,de		;7c6d   ; HL - DE
	ld de,(038e4h)		;7c6f   ; las pantallas distintas
	add hl,de			;7c73   ; HL + las pantallas distintas
	exx			;7c74   ; cambia al otro juego de registros: la pantalla de la camara
	pop af			;7c75   ; A y banderas otra vez: la pantalla de la camara
	ld c,a			;7c76
	ld a,(07728h)		;7c77   ; la pantalla de la camara
	srl a		;7c7a   ; entre 2: la pantalla de la camara
	ld de,00a00h		;7c7c   ; el fondo
	cp c			;7c7f   ; la pantalla de la camara, contra C
	jr z,monta_el_fondo_1		;7c80   ; si: adelante, a 0x7C85: 7 vueltas
	ld de,00bc0h		;7c82
monta_el_fondo_1:
	exx			;7c85   ; vuelve a los de antes: 7 vueltas
pone_las_letras_de_las_piezas:		; Pone las letras de las piezas
	ld c,004h		;7c86
pone_las_letras_de_las_piezas_1:
	ld b,007h		;7c88   ; 7 vueltas
pone_las_letras_de_las_piezas_2:
	ld a,(hl)			;7c8a   ; lee el byte que toca
	inc hl			;7c8b   ; HL al byte siguiente, para la proxima
	exx			;7c8c   ; cambia al otro juego de registros
	ld l,a			;7c8d
	ld h,000h		;7c8e   ; H a cero, para multiplicar solo L
	add hl,hl			;7c90   ; HL x 2, y quedan 3
	add hl,hl			;7c91   ; HL x 2, y quedan 2
	add hl,hl			;7c92   ; HL x 2, y quedan 1
	add hl,hl			;7c93   ; HL x 2, y ya esta
	ld bc,(038e6h)		;7c94   ; las piezas
	add hl,bc			;7c98   ; HL + las piezas
	ld a,004h		;7c99
pone_las_letras_de_las_piezas_3:
	ld b,004h		;7c9b   ; 4 vueltas
	ld c,b			;7c9d   ; 4 vueltas, a C
pone_las_letras_de_las_piezas_4:
	ldi		;7c9e   ; copia un byte de las piezas
	inc hl			;7ca0   ; HL al byte siguiente, para la proxima
	inc hl			;7ca1   ; HL al byte siguiente, para la proxima
	inc hl			;7ca2   ; HL al byte siguiente, para la proxima
	djnz pone_las_letras_de_las_piezas_4		;7ca3   ; repite desde 0x7C9E, 4 vueltas
	ex de,hl			;7ca5   ; HL pasa a DE, y al reves
	ld c,00ch		;7ca6
	add hl,bc			;7ca8   ; HL + BC
	ex de,hl			;7ca9   ; HL pasa a DE, y al reves
	ld c,00fh		;7caa
	sbc hl,bc		;7cac   ; las piezas - BC
	dec a			;7cae
	jr nz,pone_las_letras_de_las_piezas_3		;7caf   ; no: atras, a 0x7C9B: 4 vueltas
	exx			;7cb1   ; vuelve a los de antes
	djnz pone_las_letras_de_las_piezas_2		;7cb2   ; repite desde 0x7C8A, 7 vueltas
	exx			;7cb4   ; cambia al otro juego de registros
	ex de,hl			;7cb5   ; HL pasa a DE, y al reves
	ld bc,001bch		;7cb6   ; 444: para restarlo
	sbc hl,bc		;7cb9   ; HL - 444: para restarlo
	ex de,hl			;7cbb   ; HL pasa a DE, y al reves
	exx			;7cbc   ; vuelve a los de antes
	dec c			;7cbd   ; 444: para restarlo, byte bajo - 1
	jr nz,pone_las_letras_de_las_piezas_1		;7cbe   ; no: atras, a 0x7C88: 7 vueltas
	ret			;7cc0   ; fin de pone_las_letras_de_las_piezas
marca_lo_que_asoma_por_la_derecha:		; Marca lo que asoma por la derecha
	ld bc,(0772bh)		;7cc1   ; donde empieza la ventana en las letras
	ld ix,00680h		;7cc5   ; el fondo y lo de delante, letra a letra
	add ix,bc		;7cc9   ; IX + BC
	ld hl,00300h		;7ccb   ; las marcas de lo que cambia
	add hl,bc			;7cce   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;7ccf
	ld b,010h		;7cd1   ; 16 vueltas
marca_lo_que_asoma_por_la_derecha_1:
	ld a,(ix+000h)		;7cd3
	or a			;7cd6   ; A es cero?
	jr z,marca_lo_que_asoma_por_la_derecha_2		;7cd7   ; si: adelante, a 0x7CE1: 16 vueltas
	ld a,(ix+010h)		;7cd9
	or a			;7cdc   ; A es cero?
	jr nz,marca_lo_que_asoma_por_la_derecha_2		;7cdd   ; no: adelante, a 0x7CE1: 16 vueltas
	set 0,(hl)		;7cdf   ; pone el bit 0 de las marcas de lo que cambia
marca_lo_que_asoma_por_la_derecha_2:
	inc ix		;7ce1   ; IX al byte siguiente
	inc hl			;7ce3   ; HL al byte siguiente de las marcas de lo que cambia
	djnz marca_lo_que_asoma_por_la_derecha_1		;7ce4   ; repite desde 0x7CD3, 16 vueltas
	ld b,010h		;7ce6   ; 16 vueltas
	dec c			;7ce8
	jr nz,marca_lo_que_asoma_por_la_derecha_1		;7ce9   ; no: atras, a 0x7CD3
	ld bc,(0772bh)		;7ceb   ; donde empieza la ventana en las letras
	ld hl,00300h		;7cef   ; las marcas de lo que cambia
	add hl,bc			;7cf2   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ex de,hl			;7cf3   ; HL pasa a DE: las marcas de lo que cambia
	ld bc,(0772fh)		;7cf4   ; donde empieza el fondo
	ld hl,00a00h		;7cf8   ; el fondo
	add hl,bc			;7cfb   ; el fondo + donde empieza el fondo
	ld ix,00a00h		;7cfc   ; el fondo
	add ix,bc		;7d00   ; IX + BC
	call pinta_letras_del_fondo		;7d02   ; pinta letras del fondo
	jp pinta_letras_de_delante		;7d05   ; por un lado
marca_lo_que_asoma_por_la_izquierda:		; Marca lo que asoma por la izquierda
	ld bc,(0772bh)		;7d08   ; donde empieza la ventana en las letras
	ld ix,00680h		;7d0c   ; el fondo y lo de delante, letra a letra
	add ix,bc		;7d10   ; IX + BC
	ld hl,00300h		;7d12   ; las marcas de lo que cambia
	add hl,bc			;7d15   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;7d16
	ld b,010h		;7d18   ; 16 vueltas
marca_lo_que_asoma_por_la_izquierda_1:
	ld a,(ix+000h)		;7d1a
	or a			;7d1d   ; A es cero?
	jr z,marca_lo_que_asoma_por_la_izquierda_2		;7d1e   ; si: adelante, a 0x7D28: 16 vueltas
	ld a,(ix-010h)		;7d20
	or a			;7d23   ; A es cero?
	jr nz,marca_lo_que_asoma_por_la_izquierda_2		;7d24   ; no: adelante, a 0x7D28: 16 vueltas
	set 0,(hl)		;7d26   ; pone el bit 0 de las marcas de lo que cambia
marca_lo_que_asoma_por_la_izquierda_2:
	inc ix		;7d28   ; IX al byte siguiente
	inc hl			;7d2a   ; HL al byte siguiente de las marcas de lo que cambia
	djnz marca_lo_que_asoma_por_la_izquierda_1		;7d2b   ; repite desde 0x7D1A, 16 vueltas
	ld b,010h		;7d2d   ; 16 vueltas
	dec c			;7d2f
	jr nz,marca_lo_que_asoma_por_la_izquierda_1		;7d30   ; no: atras, a 0x7D1A
	ld bc,(0772bh)		;7d32   ; donde empieza la ventana en las letras
	ld hl,00300h		;7d36   ; las marcas de lo que cambia
	add hl,bc			;7d39   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ex de,hl			;7d3a   ; HL pasa a DE: las marcas de lo que cambia
	ld bc,(0772fh)		;7d3b   ; donde empieza el fondo
	ld hl,00a00h		;7d3f   ; el fondo
	add hl,bc			;7d42   ; el fondo + donde empieza el fondo
	ld ix,00a00h		;7d43   ; el fondo
	add ix,bc		;7d47   ; IX + BC
	call pinta_letras_del_fondo		;7d49   ; pinta letras del fondo
	jp pinta_letras_de_delante_2		;7d4c   ; por el otro
pinta_lo_que_se_ve:		; El fondo y lo de delante
	ld bc,(0772bh)		;7d4f   ; donde empieza la ventana en las letras
	ld hl,00300h		;7d53   ; las marcas de lo que cambia
	add hl,bc			;7d56   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ex de,hl			;7d57   ; HL pasa a DE: las marcas de lo que cambia
	ld hl,00680h		;7d58   ; el fondo y lo de delante, letra a letra
	add hl,bc			;7d5b   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ld ix,00a00h		;7d5c   ; el fondo
	ld bc,(0772fh)		;7d60   ; donde empieza el fondo
	add ix,bc		;7d64   ; IX + BC
pinta_letras_del_fondo:		; Pinta letras del fondo
	exx			;7d66   ; cambia al otro juego de registros: donde empieza la ventana en el bufer
	ld bc,(07729h)		;7d67   ; donde empieza la ventana en el bufer
	ld hl,00d80h		;7d6b   ; el bufer de puntos
	add hl,bc			;7d6e   ; el bufer de puntos + donde empieza la ventana en el bufer
	ex de,hl			;7d6f   ; HL pasa a DE: el bufer de puntos
	ld bc,(0772bh)		;7d70   ; donde empieza la ventana en las letras
	ld hl,01c0ch		;7d74   ; las letras de las dos pantallas
	add hl,bc			;7d77   ; las letras de las dos pantallas + donde empieza la ventana en las letras
	ld c,l			;7d78   ; las letras de las dos pantallas, byte bajo, a C
	ld b,h			;7d79   ; las letras de las dos pantallas, byte alto, a B
	exx			;7d7a   ; vuelve a los de antes: 16 vueltas
	ld c,01ch		;7d7b
pinta_letras_del_fondo_1:
	ld b,010h		;7d7d   ; 16 vueltas
pinta_letras_del_fondo_2:
	ld a,(de)			;7d7f   ; lee el byte que toca
	and 001h		;7d80   ; A: solo los bits de 1
	jr nz,pinta_letras_del_fondo_3		;7d82   ; no: adelante, a 0x7D94
	inc de			;7d84   ; DE al byte siguiente, para la proxima
	inc hl			;7d85   ; HL al byte siguiente, para la proxima
	inc ix		;7d86   ; IX al byte siguiente
	exx			;7d88   ; cambia al otro juego de registros
	inc bc			;7d89   ; BC, uno mas
	ld hl,000e0h		;7d8a   ; 0x00E0: a lo que se suma
	add hl,de			;7d8d   ; 0x00E0: a lo que se suma + el bufer de puntos
	ex de,hl			;7d8e   ; HL pasa a DE, y al reves
	exx			;7d8f   ; vuelve a los de antes
	djnz pinta_letras_del_fondo_2		;7d90   ; repite desde 0x7D7F, 16 vueltas
	jr pinta_letras_del_fondo_5		;7d92   ; adelante, a 0x7DDD
pinta_letras_del_fondo_3:
	ld a,(de)			;7d94   ; lee el byte que toca
	and 0feh		;7d95   ; A: solo los bits de 0xFE
	ld (de),a			;7d97   ; lo guarda donde apunta DE
	inc de			;7d98   ; DE al byte siguiente, para la proxima
	ld a,(hl)			;7d99   ; lee el byte que toca
	inc hl			;7d9a   ; HL al byte siguiente, para la proxima
	or a			;7d9b   ; las letras de las dos pantallas: es cero?
	jr nz,pinta_letras_del_fondo_4		;7d9c   ; no: adelante, a 0x7DA1
	ld a,(ix+000h)		;7d9e
pinta_letras_del_fondo_4:
	inc ix		;7da1   ; IX al byte siguiente
	exx			;7da3   ; cambia al otro juego de registros
	push bc			;7da4   ; guarda BC: hace falta para otra cosa
	ld hl,0003fh		;7da5
	ld l,a			;7da8
	ld a,(hl)			;7da9   ; lee el byte que toca
	ld (bc),a			;7daa
	ld h,000h		;7dab   ; H a cero, para multiplicar solo L
	add hl,hl			;7dad   ; HL x 2, y quedan 2
	add hl,hl			;7dae   ; HL x 2, y quedan 1
	add hl,hl			;7daf   ; HL x 2, y ya esta
	ld bc,0003fh		;7db0   ; 63: para sumarlo
	add hl,bc			;7db3   ; HL + 63: para sumarlo
	ld bc,0001ch		;7db4   ; 28: para sumarlo
	ex de,hl			;7db7   ; HL pasa a DE, y al reves
	ld a,(de)			;7db8   ; lee el byte que toca
	inc e			;7db9   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dba   ; lo guarda donde apunta HL
	add hl,bc			;7dbb   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dbc   ; lee el byte que toca
	inc e			;7dbd   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dbe   ; lo guarda donde apunta HL
	add hl,bc			;7dbf   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dc0   ; lee el byte que toca
	inc e			;7dc1   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dc2   ; lo guarda donde apunta HL
	add hl,bc			;7dc3   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dc4   ; lee el byte que toca
	inc e			;7dc5   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dc6   ; lo guarda donde apunta HL
	add hl,bc			;7dc7   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dc8   ; lee el byte que toca
	inc e			;7dc9   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dca   ; lo guarda donde apunta HL
	add hl,bc			;7dcb   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dcc   ; lee el byte que toca
	inc e			;7dcd   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dce   ; lo guarda donde apunta HL
	add hl,bc			;7dcf   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dd0   ; lee el byte que toca
	inc e			;7dd1   ; 63: para sumarlo, byte bajo + 1
	ld (hl),a			;7dd2   ; lo guarda donde apunta HL
	add hl,bc			;7dd3   ; el bufer de puntos + 28: para sumarlo
	ld a,(de)			;7dd4   ; lee el byte que toca
	ld (hl),a			;7dd5   ; lo guarda donde apunta HL
	add hl,bc			;7dd6   ; el bufer de puntos + 28: para sumarlo
	ex de,hl			;7dd7   ; HL pasa a DE, y al reves
	pop bc			;7dd8   ; BC otra vez, como en 0x7DA4
	inc bc			;7dd9   ; BC, uno mas
	exx			;7dda   ; vuelve a los de antes
	djnz pinta_letras_del_fondo_2		;7ddb   ; repite desde 0x7D7F, 16 vueltas
pinta_letras_del_fondo_5:
	exx			;7ddd   ; cambia al otro juego de registros
	ex de,hl			;7dde   ; HL pasa a DE, y al reves
	ld de,00dffh		;7ddf   ; 3583: para restarlo
	sbc hl,de		;7de2   ; el bufer de puntos - 3583: para restarlo
	ex de,hl			;7de4   ; HL pasa a DE, y al reves
	exx			;7de5   ; vuelve a los de antes
	dec c			;7de6
	jp nz,pinta_letras_del_fondo_1		;7de7   ; no: atras, a 0x7D7D: 16 vueltas
	ret			;7dea   ; fin de pinta_letras_del_fondo
pinta_letras_de_delante:		; Por un lado
	ld bc,(07729h)		;7deb   ; donde empieza la ventana en el bufer
	ld hl,00d80h		;7def   ; el bufer de puntos
	add hl,bc			;7df2   ; el bufer de puntos + donde empieza la ventana en el bufer
	ld b,080h		;7df3   ; 128 vueltas
pinta_letras_de_delante_1:
	rrd		;7df5
	inc hl			;7df7   ; HL al byte siguiente de el bufer de puntos
	rrd		;7df8
	inc hl			;7dfa   ; HL al byte siguiente de el bufer de puntos
	rrd		;7dfb
	inc hl			;7dfd   ; HL al byte siguiente de el bufer de puntos
	rrd		;7dfe
	inc hl			;7e00   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e01
	inc hl			;7e03   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e04
	inc hl			;7e06   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e07
	inc hl			;7e09   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e0a
	inc hl			;7e0c   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e0d
	inc hl			;7e0f   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e10
	inc hl			;7e12   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e13
	inc hl			;7e15   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e16
	inc hl			;7e18   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e19
	inc hl			;7e1b   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e1c
	inc hl			;7e1e   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e1f
	inc hl			;7e21   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e22
	inc hl			;7e24   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e25
	inc hl			;7e27   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e28
	inc hl			;7e2a   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e2b
	inc hl			;7e2d   ; HL al byte siguiente de el bufer de puntos
	rrd		;7e2e
	inc hl			;7e30   ; HL al byte siguiente, para la proxima
	rrd		;7e31
	inc hl			;7e33   ; HL al byte siguiente, para la proxima
	rrd		;7e34
	inc hl			;7e36   ; HL al byte siguiente, para la proxima
	rrd		;7e37
	inc hl			;7e39   ; HL al byte siguiente, para la proxima
	rrd		;7e3a
	inc hl			;7e3c   ; HL al byte siguiente, para la proxima
	rrd		;7e3d
	inc hl			;7e3f   ; HL al byte siguiente, para la proxima
	rrd		;7e40
	inc hl			;7e42   ; HL al byte siguiente, para la proxima
	rrd		;7e43
	inc hl			;7e45   ; HL al byte siguiente, para la proxima
	rrd		;7e46
	inc hl			;7e48   ; HL al byte siguiente, para la proxima
	djnz pinta_letras_de_delante_1		;7e49   ; repite desde 0x7DF5, 128 vueltas
	ret			;7e4b   ; fin de pinta_letras_de_delante
pinta_letras_de_delante_2:		; Por el otro
	ld bc,(07729h)		;7e4c   ; donde empieza la ventana en el bufer
	ld hl,01b80h		;7e50   ; 0x1B80: a lo que se suma
	add hl,bc			;7e53   ; 0x1B80: a lo que se suma + donde empieza la ventana en el bufer
	ld b,080h		;7e54   ; 128 vueltas
pinta_letras_de_delante_2_1:
	dec hl			;7e56   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e57
	dec hl			;7e59   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e5a
	dec hl			;7e5c   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e5d
	dec hl			;7e5f   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e60
	dec hl			;7e62   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e63
	dec hl			;7e65   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e66
	dec hl			;7e68   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e69
	dec hl			;7e6b   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e6c
	dec hl			;7e6e   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e6f
	dec hl			;7e71   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e72
	dec hl			;7e74   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e75
	dec hl			;7e77   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e78
	dec hl			;7e7a   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e7b
	dec hl			;7e7d   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e7e
	dec hl			;7e80   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e81
	dec hl			;7e83   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e84
	dec hl			;7e86   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e87
	dec hl			;7e89   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e8a
	dec hl			;7e8c   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e8d
	dec hl			;7e8f   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e90
	dec hl			;7e92   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e93
	dec hl			;7e95   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e96
	dec hl			;7e98   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e99
	dec hl			;7e9b   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e9c
	dec hl			;7e9e   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7e9f
	dec hl			;7ea1   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7ea2
	dec hl			;7ea4   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7ea5
	dec hl			;7ea7   ; HL, al byte de antes de 0x1B80: a lo que se suma
	rld		;7ea8
	djnz pinta_letras_de_delante_2_1		;7eaa   ; repite desde 0x7E56, 128 vueltas
	ret			;7eac   ; fin de pinta_letras_de_delante_2
interrupcion:		; Solo cuenta cuadros
	di			;7ead   ; sin interrupciones mientras: al VDP
	push af			;7eae   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;7eaf   ; al VDP
	and a			;7eb1   ; es cero? (al VDP)
	jp p,interrupcion_1		;7eb2   ; no es la interrupcion del VDP: no hay nada que contar
	and a			;7eb5   ; es cero? (al VDP)
	ld a,(07ec3h)		;7eb6   ; los cuadros que hay que esperar
	sub 001h		;7eb9   ; los cuadros que hay que esperar - 1
	adc a,000h		;7ebb   ; los cuadros que hay que esperar + 0, con el acarreo
	ld (07ec3h),a		;7ebd   ; guarda los cuadros que hay que esperar
interrupcion_1:
	pop af			;7ec0   ; A y banderas otra vez, como en 0x7EAE
	ei			;7ec1   ; vuelven las interrupciones
	ret			;7ec2   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS cuenta_de_cuadros: Cuenta de cuadros
;   0x7ec3..0x7ec5  (2 bytes)
DATA_cuenta_de_cuadros:
	defb 007h,000h	; 7ec3

; ======================================================================
; CODIGO 0x7ec5..0x8553  (1678 bytes)
; ======================================================================


numero_al_azar:		; Numero al azar
	ld bc,(07725h)		;7ec5   ; el sitio del azar
	ld a,r		;7ec9   ; un numero al azar: el registro R
	add a,a			;7ecb   ; un numero al azar + un numero al azar
	add a,c			;7ecc   ; un numero al azar + un numero al azar + el sitio del azar, byte bajo
	add a,b			;7ecd   ; un numero al azar + un numero + el + el sitio del azar, byte alto
	ld (07725h),a		;7ece   ; guarda el sitio del azar
	ld a,(bc)			;7ed1
	add a,c			;7ed2   ; un numero al azar + un numero + el + el sitio del azar, byte bajo
	sub b			;7ed3   ; un numero al azar + un numero + el - el sitio del azar, byte alto
	ld (07726h),a		;7ed4   ; guarda un numero al azar
	ret			;7ed7   ; fin de numero_al_azar
lee_las_teclas:		; Y si se aprietan dos contrarias, ninguna
	ld a,(075cah)		;7ed8   ; la columna de Lorna
	and 001h		;7edb   ; la columna de Lorna: solo los bits de 1
	call z,0c309h		;7edd
	ld a,(0c362h)		;7ee0   ; si se pulsa derecha
	ld b,a			;7ee3   ; si se pulsa derecha, a B
	ld a,(0c361h)		;7ee4   ; si se pulsa izquierda
	xor b			;7ee7   ; si se pulsa izquierda, comparado, bit a bit, con si se pulsa derecha
	jr nz,lee_las_teclas_1		;7ee8   ; no: adelante, a 0x7EF0: si se pulsa arriba
	ld (0c362h),a		;7eea   ; guarda si se pulsa derecha
	ld (0c361h),a		;7eed   ; guarda si se pulsa izquierda
lee_las_teclas_1:
	ld a,(0c35fh)		;7ef0   ; si se pulsa arriba
	ld b,a			;7ef3   ; si se pulsa arriba, a B
	ld a,(0c360h)		;7ef4   ; si se pulsa abajo
	xor b			;7ef7   ; si se pulsa abajo, comparado, bit a bit, con si se pulsa arriba
	jr nz,lee_las_teclas_2		;7ef8   ; no: adelante, a 0x7F00: la ficha de Lorna
	ld (0c35fh),a		;7efa   ; guarda si se pulsa arriba
	ld (0c360h),a		;7efd   ; guarda si se pulsa abajo
lee_las_teclas_2:
	ld hl,075c7h		;7f00   ; la ficha de Lorna
	ld c,003h		;7f03
mueve_los_objetos:		; A cada uno, su rutina, y lo pinta
	ld a,(hl)			;7f05   ; lee la ficha de Lorna
	inc hl			;7f06   ; HL al byte siguiente de la ficha de Lorna
	or a			;7f07   ; A es cero?
	jr z,mueve_los_objetos_4		;7f08   ; si: adelante, a 0x7F3D: cuantas fichas de enemigos hay
	ld b,a			;7f0a
mueve_los_objetos_1:
	push bc			;7f0b   ; guarda BC mientras llama a la BIOS
	push hl			;7f0c   ; guarda HL mientras llama a la BIOS
	push hl			;7f0d   ; guarda HL mientras llama a la BIOS
	ld e,(hl)			;7f0e   ; E, byte bajo de la ficha de Lorna
	inc hl			;7f0f   ; HL al byte siguiente de la ficha de Lorna
	ld d,(hl)			;7f10   ; D, byte alto de la ficha de Lorna
	dec hl			;7f11   ; HL, al byte de antes
	ld (07f17h),de		;7f12   ; lo escribe dentro de la instruccion de 0x7F16
	call 0003fh		;7f16
	pop hl			;7f19   ; HL otra vez, como en 0x7F0D
	jr nc,mueve_los_objetos_2		;7f1a   ; no: adelante, a 0x7F20
	pop hl			;7f1c   ; HL otra vez, como en 0x7F0C
	pop bc			;7f1d   ; BC otra vez, como en 0x7F0B
	jr mueve_los_objetos_3		;7f1e   ; adelante, a 0x7F37: cuantas fichas de enemigos hay
mueve_los_objetos_2:
	inc hl			;7f20   ; HL al byte siguiente, para la proxima
	inc hl			;7f21   ; HL al byte siguiente, para la proxima
	ld (07f2ch),sp		;7f22   ; lo escribe dentro de la instruccion de 0x7F2B
	di			;7f26   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;7f27
	pop de			;7f28   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;7f29   ; saca BC, que se guardo antes de llegar aqui
	pop af			;7f2a   ; saca A y banderas, que se guardo antes de llegar aqui
	ld sp,0003fh		;7f2b   ; el numero se escribe aqui desde 0x7F22
	ei			;7f2e   ; vuelven las interrupciones
	call marca_donde_pega		;7f2f   ; segun el dibujo
	call pinta_una_figura		;7f32   ; con su mascara, y recortada
	pop hl			;7f35   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;7f36   ; saca BC, que se guardo antes de llegar aqui
mueve_los_objetos_3:
	ld de,00012h		;7f37   ; 18: para sumarlo
	add hl,de			;7f3a   ; HL + 18: para sumarlo
	djnz mueve_los_objetos_1		;7f3b   ; repite desde 0x7F0B, B vueltas
mueve_los_objetos_4:
	ld hl,074feh		;7f3d   ; cuantas fichas de enemigos hay
	dec c			;7f40
	ld a,c			;7f41
	cp 002h		;7f42   ; 2?
	jp z,mueve_los_objetos		;7f44   ; si: A cada uno, su rutina, y lo pinta
	ld hl,075ech		;7f47   ; las fichas que no se mueven de sitio
	or a			;7f4a   ; A es cero?
	jp nz,mueve_los_objetos		;7f4b   ; no: A cada uno, su rutina, y lo pinta
	ret			;7f4e   ; fin de mueve_los_objetos
sube_la_pantalla:		; Del bufer a la VRAM
	ld de,(07729h)		;7f4f   ; donde empieza la ventana en el bufer
	ld hl,00d80h		;7f53   ; el bufer de puntos
	add hl,de			;7f56   ; el bufer de puntos + donde empieza la ventana en el bufer
	ld de,01003h		;7f57
	call 0c600h		;7f5a
	exx			;7f5d   ; cambia al otro juego de registros: donde empieza la ventana en las letras
	ld hl,01c1ch		;7f5e   ; 0x1C1C: a lo que se suma
	ld de,(0772bh)		;7f61   ; donde empieza la ventana en las letras
	add hl,de			;7f65   ; 0x1C1C: a lo que se suma + donde empieza la ventana en las letras
	ld b,010h		;7f66
	ld c,006h		;7f68
sube_unas_columnas:		; Sube unas columnas
	di			;7f6a   ; sin interrupciones: va a usar la pila o el VDP
	ld a,b			;7f6b
	sub c			;7f6c
	jr nc,sube_unas_columnas_1		;7f6d   ; no: adelante, a 0x7F71
	ld c,b			;7f6f
	xor a			;7f70   ; A a cero, y sin acarreo
sube_unas_columnas_1:
	ld b,a			;7f71
	exx			;7f72   ; cambia al otro juego de registros
	push hl			;7f73   ; guarda HL: el bucle lo gasta
	inc hl			;7f74   ; HL al byte siguiente, para la proxima
	push de			;7f75   ; guarda DE: el bucle lo gasta
	exx			;7f76   ; vuelve a los de antes
	push bc			;7f77   ; guarda BC: el bucle lo gasta
	push hl			;7f78   ; guarda HL: el bucle lo gasta
	ld a,01ah		;7f79
sube_unas_columnas_2:
	ex af,af'			;7f7b   ; guarda A en el otro juego
	exx			;7f7c   ; cambia al otro juego de registros
	push hl			;7f7d   ; guarda HL: hace falta para otra cosa
	push de			;7f7e   ; guarda DE: hace falta para otra cosa
	push de			;7f7f   ; guarda DE: hace falta para otra cosa
	ex de,hl			;7f80   ; HL pasa a DE, y al reves
	call 0c453h		;7f81
	ex de,hl			;7f84   ; HL pasa a DE, y al reves
	exx			;7f85   ; vuelve a los de antes
	pop de			;7f86   ; DE otra vez, como en 0x7F7F
	ld a,c			;7f87
	exx			;7f88   ; cambia al otro juego de registros
	ld de,0001bh		;7f89   ; 27: para sumarlo
	ld c,098h		;7f8c
sube_unas_columnas_3:
	outi		;7f8e
	add hl,de			;7f90   ; HL + 27: para sumarlo
	outi		;7f91
	add hl,de			;7f93   ; 27: para sumarlo + 27: para sumarlo
	outi		;7f94
	add hl,de			;7f96   ; 27: para sumarlo + 27: para sumarlo
	outi		;7f97
	add hl,de			;7f99   ; 27: para sumarlo + 27: para sumarlo
	outi		;7f9a
	add hl,de			;7f9c   ; 27: para sumarlo + 27: para sumarlo
	outi		;7f9d
	add hl,de			;7f9f   ; 27: para sumarlo + 27: para sumarlo
	outi		;7fa0
	add hl,de			;7fa2   ; 27: para sumarlo + 27: para sumarlo
	outi		;7fa3
	add hl,de			;7fa5   ; 27: para sumarlo + 27: para sumarlo
	dec a			;7fa6
	jr nz,sube_unas_columnas_3		;7fa7   ; no: atras, a 0x7F8E
	pop de			;7fa9   ; DE otra vez, como en 0x7F7E
	ld hl,00040h		;7faa   ; 0x0040: a lo que se suma
	add hl,de			;7fad   ; 0x0040: a lo que se suma + DE
	ex de,hl			;7fae   ; HL pasa a DE, y al reves
	pop hl			;7faf   ; HL otra vez, como en 0x7F7D
	inc hl			;7fb0   ; HL al byte siguiente, para la proxima
	exx			;7fb1   ; vuelve a los de antes
	push bc			;7fb2   ; guarda BC: el bucle lo gasta
	ex de,hl			;7fb3   ; HL pasa a DE, y al reves
	ld a,h			;7fb4   ; 0x0040: a lo que se suma, byte alto, a A
	add a,020h		;7fb5   ; 0x0040: a lo que se suma, byte alto + 0x20
	ld h,a			;7fb7   ; 0x0040: a lo que se suma, byte alto, a H
	call 0c453h		;7fb8
	ex de,hl			;7fbb   ; HL pasa a DE, y al reves
	push hl			;7fbc   ; guarda HL: el bucle lo gasta
	ld b,c			;7fbd
	ld c,098h		;7fbe
sube_unas_columnas_4:
	ld a,(hl)			;7fc0   ; lee el byte que toca
	inc hl			;7fc1   ; HL al byte siguiente, para la proxima
	out (c),a		;7fc2
	nop			;7fc4
	nop			;7fc5
	out (c),a		;7fc6
	nop			;7fc8
	nop			;7fc9
	out (c),a		;7fca
	nop			;7fcc
	nop			;7fcd
	out (c),a		;7fce
	nop			;7fd0
	nop			;7fd1
	out (c),a		;7fd2
	nop			;7fd4
	nop			;7fd5
	out (c),a		;7fd6
	nop			;7fd8
	nop			;7fd9
	out (c),a		;7fda
	nop			;7fdc
	nop			;7fdd
	out (c),a		;7fde
	nop			;7fe0
	nop			;7fe1
	djnz sube_unas_columnas_4		;7fe2   ; repite desde 0x7FC0, B vueltas
	pop hl			;7fe4   ; HL otra vez, como en 0x7FBC
	ld bc,00010h		;7fe5   ; 16: para sumarlo
	add hl,bc			;7fe8   ; HL + 16: para sumarlo
	pop bc			;7fe9   ; BC otra vez, como en 0x7FB2
	ex af,af'			;7fea   ; recupera el A guardado
	dec a			;7feb
	jr nz,sube_unas_columnas_2		;7fec   ; no: atras, a 0x7F7B
	pop hl			;7fee   ; HL otra vez, como en 0x7F78
	pop bc			;7fef   ; BC otra vez, como en 0x7F77
	ld a,b			;7ff0
	ld b,000h		;7ff1   ; B a cero: solo cuenta C
	add hl,bc			;7ff3   ; HL + BC
	ld b,a			;7ff4
	ld a,c			;7ff5
	exx			;7ff6   ; cambia al otro juego de registros
	cp 008h		;7ff7   ; 8?
	jr z,sube_unas_columnas_5		;7ff9   ; si: adelante, a 0x8008
	pop de			;7ffb   ; DE otra vez, como en 0x7F75
	ld hl,007f0h		;7ffc   ; 0x07F0: a lo que se suma
	add hl,de			;7fff   ; 0x07F0: a lo que se suma + DE
	ex de,hl			;8000   ; HL pasa a DE, y al reves
	pop hl			;8001   ; HL otra vez, como en 0x7F73
	ld bc,00540h		;8002   ; 1344: para sumarlo
	add hl,bc			;8005   ; HL + 1344: para sumarlo
	jr sube_unas_columnas_6		;8006   ; adelante, a 0x8013
sube_unas_columnas_5:
	pop de			;8008   ; saca DE, que se guardo antes de llegar aqui
	ld hl,00800h		;8009   ; 0x0800: a lo que se suma
	add hl,de			;800c   ; 0x0800: a lo que se suma + DE
	ex de,hl			;800d   ; HL pasa a DE, y al reves
	pop hl			;800e   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00700h		;800f   ; 1792: para sumarlo
	add hl,bc			;8012   ; HL + 1792: para sumarlo
sube_unas_columnas_6:
	exx			;8013   ; vuelve a los de antes
	ld a,b			;8014   ; 1792: para sumarlo, byte alto, a A
	or a			;8015   ; 1792: para sumarlo, byte alto: es cero?
	ld c,008h		;8016
	jp nz,sube_unas_columnas		;8018   ; no: sube unas columnas
	ei			;801b   ; vuelven las interrupciones
	ret			;801c   ; fin de sube_unas_columnas
pinta_una_figura:		; Con su mascara, y recortada
	push bc			;801d   ; guarda BC: hace falta para otra cosa (la lista de figuras)
	ld l,a			;801e
	ld h,000h		;801f   ; H a cero, para multiplicar solo L
	add hl,hl			;8021   ; HL x 2, y quedan 1
	add hl,hl			;8022   ; HL x 2, y ya esta
	ld bc,038e8h		;8023   ; la lista de figuras
	add hl,bc			;8026   ; HL + la lista de figuras
	ld c,(hl)			;8027   ; C, byte bajo de la direccion leida
	inc hl			;8028   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8029   ; B, byte alto de la direccion leida
	inc hl			;802a   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;802b   ; lee el byte que toca
	inc hl			;802c   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;802d   ; H, de la lista de figuras
	ld l,a			;802e   ; la lista de figuras, a L
	exx			;802f   ; cambia al otro juego de registros: la columna de la camara
	pop bc			;8030   ; BC otra vez: la columna de la camara
	ld a,(07727h)		;8031   ; la columna de la camara
	ld e,a			;8034   ; la columna de la camara, a E
	ld a,(07728h)		;8035   ; la pantalla de la camara
	sub c			;8038   ; la pantalla de la camara - C
	neg		;8039   ; A, con el signo cambiado
	add a,a			;803b   ; de medias letras a puntos, para saber cuanto hay que correrla
	add a,a			;803c   ; de medias letras a puntos, para saber cuanto hay que correrla
	ld c,a			;803d
	add a,a			;803e   ; de medias letras a puntos, para saber cuanto hay que correrla
	add a,a			;803f   ; de medias letras a puntos, para saber cuanto hay que correrla
	add a,a			;8040   ; de medias letras a puntos, para saber cuanto hay que correrla
	sub c			;8041
	sub e			;8042   ; A - la columna de la camara
	exx			;8043   ; vuelve a los de antes
	add a,e			;8044   ; A + la columna de la camara
	ld e,a			;8045
	push hl			;8046   ; guarda HL: el bucle lo gasta
	push bc			;8047   ; guarda BC: el bucle lo gasta
	ld a,b			;8048
	ld b,c			;8049
	ld c,a			;804a
	xor a			;804b   ; A a cero, y sin acarreo
pinta_una_figura_1:
	add a,c			;804c
	djnz pinta_una_figura_1		;804d   ; repite desde 0x804C, B vueltas
	ld c,a			;804f
	add hl,bc			;8050   ; HL + BC
	pop bc			;8051   ; BC otra vez, como en 0x8047
	exx			;8052   ; cambia al otro juego de registros
	pop hl			;8053   ; HL otra vez, como en 0x8046
	ld e,b			;8054
	exx			;8055   ; vuelve a los de antes
	ld a,b			;8056
	ex af,af'			;8057   ; guarda A en el otro juego
	ld a,d			;8058
	cp 080h		;8059   ; 0x80?
	jr nc,pinta_una_figura_2		;805b   ; no: adelante, a 0x8076
	ld a,b			;805d
	add a,a			;805e   ; cada fila de la figura, por ocho lineas
	add a,a			;805f   ; cada fila de la figura, por ocho lineas
	add a,a			;8060   ; cada fila de la figura, por ocho lineas
	add a,d			;8061
	cp 080h		;8062   ; 0x80?
	jr c,pinta_una_figura_3		;8064   ; si: adelante, a 0x8094
	ld a,d			;8066
	and 0f8h		;8067   ; A: solo los bits de 0xF8
	ld d,a			;8069
	ld a,080h		;806a   ; 0x80 menos D
	sub d			;806c   ; 0x80 menos D - D
	srl a		;806d   ; A: entre 2
	srl a		;806f   ; A: entre 2
	srl a		;8071   ; A: entre 2
	ld b,a			;8073
	jr pinta_una_figura_3		;8074   ; adelante, a 0x8094
pinta_una_figura_2:
	neg		;8076   ; A, con el signo cambiado
	srl a		;8078   ; A: entre 2
	srl a		;807a   ; A: entre 2
	srl a		;807c   ; A: entre 2
	ld d,a			;807e
	jr z,pinta_una_figura_3		;807f   ; si: adelante, a 0x8094
	cp b			;8081
	ret nc			;8082   ; sale de pinta_una_figura si es mayor o igual
	ld a,b			;8083
	sub d			;8084
	ld b,a			;8085
	ld a,d			;8086
	exx			;8087   ; cambia al otro juego de registros: cuenta las filas que se ven
	ex de,hl			;8088   ; HL pasa a DE, y al reves
	exx			;8089   ; vuelve a los de antes: cuenta las filas que se ven
	push bc			;808a   ; guarda BC mientras llama a cuenta_las_filas_que_se_ven
	call cuenta_las_filas_que_se_ven		;808b   ; cuenta las filas que se ven
	pop bc			;808e   ; BC otra vez, como en 0x808A
	exx			;808f   ; cambia al otro juego de registros
	ex de,hl			;8090   ; HL pasa a DE, y al reves
	exx			;8091   ; vuelve a los de antes
	ld d,000h		;8092
pinta_una_figura_3:
	exx			;8094   ; cambia al otro juego de registros
	ld a,e			;8095
	exx			;8096   ; vuelve a los de antes
	or a			;8097   ; A es cero?
	jp nz,pinta_una_figura_corrida_9		;8098   ; no: adelante, a 0x8267
	ld a,e			;809b
	cp 01ch		;809c   ; 0x1C?
	jr nc,pinta_una_figura_4		;809e   ; no: adelante, a 0x80AB
	add a,c			;80a0
	cp 01ch		;80a1   ; 0x1C?
	jr c,pinta_una_figura_6		;80a3   ; si: adelante, a 0x80C8: pinta una figura corrida
	ld a,01ch		;80a5   ; 0x1C menos E
	sub e			;80a7   ; 0x1C menos E - E
	ld c,a			;80a8
	jr pinta_una_figura_6		;80a9   ; adelante, a 0x80C8: pinta una figura corrida
pinta_una_figura_4:
	neg		;80ab   ; A, con el signo cambiado
	cp c			;80ad
	ret nc			;80ae   ; sale de pinta_una_figura si es mayor o igual
	ld e,a			;80af
	ld a,c			;80b0
	sub e			;80b1
	ld c,a			;80b2
	exx			;80b3   ; cambia al otro juego de registros
	ex de,hl			;80b4   ; HL pasa a DE, y al reves
	exx			;80b5   ; vuelve a los de antes
	push bc			;80b6   ; guarda BC mientras llama a cuenta_las_filas_que_se_ven
	ld b,e			;80b7
	ex af,af'			;80b8   ; recupera el A guardado
	ld c,a			;80b9
	ex af,af'			;80ba   ; guarda A en el otro juego
	xor a			;80bb   ; A a cero, para cuenta las filas que se ven
pinta_una_figura_5:
	add a,c			;80bc
	djnz pinta_una_figura_5		;80bd   ; repite desde 0x80BC, B vueltas: cuenta las filas que se ven
	call cuenta_las_filas_que_se_ven		;80bf   ; cuenta las filas que se ven
	pop bc			;80c2   ; BC otra vez, como en 0x80B6
	exx			;80c3   ; cambia al otro juego de registros: pinta una figura corrida
	ex de,hl			;80c4   ; HL pasa a DE, y al reves
	exx			;80c5   ; vuelve a los de antes: pinta una figura corrida
	ld e,000h		;80c6
pinta_una_figura_6:
	call pinta_una_figura_corrida		;80c8   ; pinta una figura corrida
	push hl			;80cb   ; guarda HL: hace falta para otra cosa
	push de			;80cc   ; guarda DE: hace falta para otra cosa
	ld a,d			;80cd
	srl d		;80ce   ; D: entre 2
	srl d		;80d0   ; D: entre 2
	srl d		;80d2   ; D: entre 2
	and 007h		;80d4   ; A: solo los bits de 7
	cp 004h		;80d6   ; 4?
	jr c,pinta_una_figura_7		;80d8   ; si: adelante, a 0x80DB
	inc d			;80da
pinta_una_figura_7:
	ld a,e			;80db
	ld l,a			;80dc
	ld h,000h		;80dd   ; H a cero, para multiplicar solo L
	add hl,hl			;80df   ; HL x 2, y quedan 3
	add hl,hl			;80e0   ; HL x 2, y quedan 2
	add hl,hl			;80e1   ; HL x 2, y quedan 1
	add hl,hl			;80e2   ; HL x 2, y ya esta
	ld e,d			;80e3
	ld d,000h		;80e4   ; D a cero: solo cuenta E
	add hl,de			;80e6   ; HL + DE
	ld de,01c0ch		;80e7   ; las letras de las dos pantallas
	add hl,de			;80ea   ; HL + las letras de las dos pantallas
	ld de,(0772bh)		;80eb   ; donde empieza la ventana en las letras
	add hl,de			;80ef   ; las letras de las dos pantallas + donde empieza la ventana en las letras
	push hl			;80f0   ; guarda HL: hace falta para otra cosa
	exx			;80f1   ; cambia al otro juego de registros
	ex de,hl			;80f2   ; HL pasa a DE, y al reves
	pop hl			;80f3   ; HL otra vez, como en 0x80F0
	exx			;80f4   ; vuelve a los de antes
	pop de			;80f5   ; DE otra vez, como en 0x80CC
	ld a,d			;80f6
	push de			;80f7   ; guarda DE: hace falta para otra cosa
	ld l,a			;80f8
	ld h,000h		;80f9   ; H a cero, para multiplicar solo L
	add hl,hl			;80fb   ; HL x 2, y quedan 1
	add hl,hl			;80fc   ; HL x 2, y ya esta
	ld e,l			;80fd
	ld d,h			;80fe   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;80ff   ; HL x 2, y quedan 2
	add hl,hl			;8100   ; HL x 2, y quedan 1
	add hl,hl			;8101   ; HL x 2, y ya esta
	sbc hl,de		;8102   ; HL - DE
	pop de			;8104   ; DE otra vez: el bufer de puntos
	ld d,000h		;8105   ; D a cero: solo cuenta E
	add hl,de			;8107   ; HL + DE
	ld de,00d80h		;8108   ; el bufer de puntos
	add hl,de			;810b   ; HL + el bufer de puntos
	ld de,(07729h)		;810c   ; donde empieza la ventana en el bufer
	add hl,de			;8110   ; el bufer de puntos + donde empieza la ventana en el bufer
	ex de,hl			;8111   ; HL pasa a DE: donde empieza la ventana en el bufer
	pop hl			;8112   ; HL otra vez, como en 0x80CB
	ex af,af'			;8113   ; recupera el A guardado
	sub b			;8114
	ld (081afh),a		;8115   ; lo escribe dentro de la instruccion de 0x81AE
pinta_una_figura_8:
	push bc			;8118   ; guarda BC: hace falta para otra cosa
	exx			;8119   ; cambia al otro juego de registros
	push hl			;811a   ; guarda HL, que saldra en BC
	exx			;811b   ; vuelve a los de antes
	push de			;811c   ; guarda DE, que saldra en BC
	ld (081a2h),sp		;811d   ; lo escribe dentro de la instruccion de 0x81A1
	di			;8121   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;8122
	ex de,hl			;8123   ; HL pasa a DE, y al reves
	ld de,0001ch		;8124
	ld a,b			;8127
pinta_una_figura_9:
	ex af,af'			;8128   ; guarda A en el otro juego
	exx			;8129   ; cambia al otro juego de registros
	ld a,(de)			;812a   ; lee el byte que toca
	inc de			;812b   ; DE al byte siguiente, para la proxima
	cp 011h		;812c   ; 0x11?
	jr nz,pinta_una_figura_10		;812e   ; no: adelante, a 0x813C
	inc hl			;8130   ; HL al byte siguiente, para la proxima
	exx			;8131   ; vuelve a los de antes
	ld bc,000e0h		;8132   ; 224: para sumarlo
	add hl,bc			;8135   ; el bufer de puntos + 224: para sumarlo
	ex af,af'			;8136   ; recupera el A guardado
	dec a			;8137
	jr nz,pinta_una_figura_9		;8138   ; no: atras, a 0x8128
	jr pinta_una_figura_13		;813a   ; adelante, a 0x819A
pinta_una_figura_10:
	bit 0,a		;813c   ; bit 0 de A?
	jr z,pinta_una_figura_11		;813e   ; no: adelante, a 0x815F
	and 0feh		;8140   ; A: solo los bits de 0xFE
	ld (hl),a			;8142   ; lo guarda donde apunta HL
	inc hl			;8143   ; HL al byte siguiente, que es el que toca
	exx			;8144   ; cambia al otro juego de registros
	pop bc			;8145   ; BC, con lo que habia en DE
	ld (hl),c			;8146   ; guarda C en el bufer de puntos
	add hl,de			;8147   ; el bufer de puntos + DE
	ld (hl),b			;8148   ; guarda B en el bufer de puntos
	add hl,de			;8149   ; el bufer de puntos + DE
	pop bc			;814a   ; BC, con lo que habia en HL
	ld (hl),c			;814b   ; guarda C en el bufer de puntos
	add hl,de			;814c   ; el bufer de puntos + DE
	ld (hl),b			;814d   ; guarda B en el bufer de puntos
	add hl,de			;814e   ; el bufer de puntos + DE
	pop bc			;814f   ; BC otra vez, como en 0x8118
	ld (hl),c			;8150   ; guarda C en el bufer de puntos
	add hl,de			;8151   ; el bufer de puntos + DE
	ld (hl),b			;8152   ; guarda B en el bufer de puntos
	add hl,de			;8153   ; el bufer de puntos + DE
	pop bc			;8154   ; saca BC, que se guardo antes de llegar aqui
	ld (hl),c			;8155   ; guarda C en el bufer de puntos
	add hl,de			;8156   ; el bufer de puntos + DE
	ld (hl),b			;8157   ; guarda B en el bufer de puntos
	add hl,de			;8158   ; el bufer de puntos + DE
	ex af,af'			;8159   ; guarda A en el otro juego
	dec a			;815a
	jr nz,pinta_una_figura_9		;815b   ; no: atras, a 0x8128
	jr pinta_una_figura_13		;815d   ; adelante, a 0x819A
pinta_una_figura_11:
	cp 010h		;815f   ; 0x10?
	jr z,pinta_una_figura_12		;8161   ; si: adelante, a 0x8164
	ld (hl),a			;8163   ; lo guarda donde apunta HL
pinta_una_figura_12:
	inc hl			;8164   ; HL al byte siguiente, que es el que toca
	exx			;8165   ; vuelve a los de antes
	pop bc			;8166   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8167   ; lee el byte que toca
	and c			;8168   ; el bufer de puntos, solo lo comun con C
	or b			;8169   ; el bufer de puntos, junto con B
	ld (hl),a			;816a   ; lo guarda donde apunta HL
	add hl,de			;816b   ; el bufer de puntos + DE
	pop bc			;816c   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;816d   ; lee el byte que toca
	and c			;816e   ; el bufer de puntos, solo lo comun con C
	or b			;816f   ; el bufer de puntos, junto con B
	ld (hl),a			;8170   ; lo guarda donde apunta HL
	add hl,de			;8171   ; el bufer de puntos + DE
	pop bc			;8172   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8173   ; lee el byte que toca
	and c			;8174   ; el bufer de puntos, solo lo comun con C
	or b			;8175   ; el bufer de puntos, junto con B
	ld (hl),a			;8176   ; lo guarda donde apunta HL
	add hl,de			;8177   ; el bufer de puntos + DE
	pop bc			;8178   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8179   ; lee el byte que toca
	and c			;817a   ; el bufer de puntos, solo lo comun con C
	or b			;817b   ; el bufer de puntos, junto con B
	ld (hl),a			;817c   ; lo guarda donde apunta HL
	add hl,de			;817d   ; el bufer de puntos + DE
	pop bc			;817e   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;817f   ; lee el byte que toca
	and c			;8180   ; el bufer de puntos, solo lo comun con C
	or b			;8181   ; el bufer de puntos, junto con B
	ld (hl),a			;8182   ; lo guarda donde apunta HL
	add hl,de			;8183   ; el bufer de puntos + DE
	pop bc			;8184   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8185   ; lee el byte que toca
	and c			;8186   ; el bufer de puntos, solo lo comun con C
	or b			;8187   ; el bufer de puntos, junto con B
	ld (hl),a			;8188   ; lo guarda donde apunta HL
	add hl,de			;8189   ; el bufer de puntos + DE
	pop bc			;818a   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;818b   ; lee el byte que toca
	and c			;818c   ; el bufer de puntos, solo lo comun con C
	or b			;818d   ; el bufer de puntos, junto con B
	ld (hl),a			;818e   ; lo guarda donde apunta HL
	add hl,de			;818f   ; el bufer de puntos + DE
	pop bc			;8190   ; saca BC, que se guardo antes de llegar aqui
	ld a,(hl)			;8191   ; lee el byte que toca
	and c			;8192   ; el bufer de puntos, solo lo comun con C
	or b			;8193   ; el bufer de puntos, junto con B
	ld (hl),a			;8194   ; lo guarda donde apunta HL
	add hl,de			;8195   ; el bufer de puntos + DE
	ex af,af'			;8196   ; recupera el A guardado
	dec a			;8197
	jr nz,pinta_una_figura_9		;8198   ; no: atras, a 0x8128
pinta_una_figura_13:
	ld (0819fh),sp		;819a   ; lo escribe dentro de la instruccion de 0x819E
	ld hl,05053h		;819e   ; el numero se escribe aqui desde 0x819A
	ld sp,0003fh		;81a1   ; el numero se escribe aqui desde 0x811D
	ei			;81a4   ; vuelven las interrupciones
	pop de			;81a5   ; saca DE, que se guardo antes de llegar aqui
	inc de			;81a6   ; DE al byte siguiente, para la proxima
	exx			;81a7   ; cambia al otro juego de registros
	pop hl			;81a8   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00010h		;81a9   ; 16: para sumarlo
	add hl,bc			;81ac   ; HL + 16: para sumarlo
	exx			;81ad   ; vuelve a los de antes: cuenta las filas que se ven
	ld a,03fh		;81ae   ; el numero se escribe aqui desde 0x8115
	or a			;81b0   ; el numero se escribe aqui desde 0x8115: es cero?
	call nz,cuenta_las_filas_que_se_ven		;81b1   ; cuenta las filas que se ven
	pop bc			;81b4   ; saca BC, que se guardo antes de llegar aqui
	dec c			;81b5
	jp nz,pinta_una_figura_8		;81b6   ; no: atras, a 0x8118
	ret			;81b9   ; fin de pinta_una_figura
pinta_una_figura_corrida:		; Pinta una figura corrida
	ld a,d			;81ba
	and 007h		;81bb   ; A: solo los bits de 7
	jr z,pinta_una_figura_corrida_5		;81bd   ; si: adelante, a 0x8217
	push bc			;81bf   ; guarda BC: el bucle lo gasta
	push de			;81c0   ; guarda DE: el bucle lo gasta
	push hl			;81c1   ; guarda HL: el bucle lo gasta
	ex af,af'			;81c2   ; guarda A en el otro juego
	ld l,a			;81c3
	ex af,af'			;81c4   ; recupera el A guardado
	ld a,l			;81c5
	sub b			;81c6
	ld (0820ch),a		;81c7   ; lo escribe dentro de la instruccion de 0x820B
	inc b			;81ca
	srl d		;81cb   ; D: entre 2
	srl d		;81cd   ; D: entre 2
	srl d		;81cf   ; D: entre 2
	ld a,e			;81d1
	ld l,a			;81d2
	ld h,000h		;81d3   ; H a cero, para multiplicar solo L
	add hl,hl			;81d5   ; HL x 2, y quedan 3
	add hl,hl			;81d6   ; HL x 2, y quedan 2
	add hl,hl			;81d7   ; HL x 2, y quedan 1
	add hl,hl			;81d8   ; HL x 2, y ya esta
	ld e,d			;81d9
	ld d,000h		;81da   ; D a cero: solo cuenta E
	add hl,de			;81dc   ; HL + DE
	ld de,00300h		;81dd   ; las marcas de lo que cambia
	add hl,de			;81e0   ; HL + las marcas de lo que cambia
	ld de,(0772bh)		;81e1   ; donde empieza la ventana en las letras
	add hl,de			;81e5   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;81e6   ; cambia al otro juego de registros
	push hl			;81e7   ; guarda HL, que saldra en IX
	exx			;81e8   ; vuelve a los de antes
	pop ix		;81e9   ; IX, con lo que habia en HL
	ld e,c			;81eb
	ld d,b			;81ec
	ld a,010h		;81ed   ; 0x10 menos D
	sub d			;81ef   ; 0x10 menos D - D
	ld (08209h),a		;81f0   ; lo escribe dentro de la instruccion de 0x8208
	ld a,011h		;81f3
pinta_una_figura_corrida_1:
	ld b,d			;81f5
	ld c,011h		;81f6
pinta_una_figura_corrida_2:
	cp c			;81f8
	ld c,(ix+000h)		;81f9
	inc ix		;81fc   ; IX al byte siguiente
	jr nz,pinta_una_figura_corrida_3		;81fe   ; no: adelante, a 0x8203
	cp c			;8200
	jr z,pinta_una_figura_corrida_4		;8201   ; si: adelante, a 0x8205
pinta_una_figura_corrida_3:
	set 0,(hl)		;8203   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_corrida_4:
	inc hl			;8205   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_corrida_2		;8206   ; repite desde 0x81F8, B vueltas
	ld c,03fh		;8208   ; el numero se escribe aqui desde 0x81F0
	add hl,bc			;820a   ; las marcas de lo que cambia + BC
	ld c,03fh		;820b   ; el numero se escribe aqui desde 0x81C7
	dec bc			;820d   ; BC, al byte de antes
	add ix,bc		;820e   ; IX + BC
	dec e			;8210
	jr nz,pinta_una_figura_corrida_1		;8211   ; no: atras, a 0x81F5
	pop hl			;8213   ; HL otra vez, como en 0x81C1
	pop de			;8214   ; DE otra vez, como en 0x81C0
	pop bc			;8215   ; BC otra vez, como en 0x81BF
	ret			;8216   ; fin de pinta_una_figura_corrida
pinta_una_figura_corrida_5:
	push bc			;8217   ; guarda BC: el bucle lo gasta
	push de			;8218   ; guarda DE: el bucle lo gasta
	push hl			;8219   ; guarda HL: el bucle lo gasta
	ex af,af'			;821a   ; guarda A en el otro juego
	ld l,a			;821b
	ex af,af'			;821c   ; recupera el A guardado
	ld a,l			;821d
	sub b			;821e
	ld (0825dh),a		;821f   ; lo escribe dentro de la instruccion de 0x825C
	srl d		;8222   ; D: entre 2
	srl d		;8224   ; D: entre 2
	srl d		;8226   ; D: entre 2
	ld a,e			;8228
	ld l,a			;8229
	ld h,000h		;822a   ; H a cero, para multiplicar solo L
	add hl,hl			;822c   ; HL x 2, y quedan 3
	add hl,hl			;822d   ; HL x 2, y quedan 2
	add hl,hl			;822e   ; HL x 2, y quedan 1
	add hl,hl			;822f   ; HL x 2, y ya esta
	ld e,d			;8230
	ld d,000h		;8231   ; D a cero: solo cuenta E
	add hl,de			;8233   ; HL + DE
	ld de,00300h		;8234   ; las marcas de lo que cambia
	add hl,de			;8237   ; HL + las marcas de lo que cambia
	ld de,(0772bh)		;8238   ; donde empieza la ventana en las letras
	add hl,de			;823c   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;823d   ; cambia al otro juego de registros
	push hl			;823e   ; guarda HL, que saldra en IX
	exx			;823f   ; vuelve a los de antes
	pop ix		;8240   ; IX, con lo que habia en HL
	ld e,c			;8242
	ld d,b			;8243
	ld a,010h		;8244   ; 0x10 menos D
	sub d			;8246   ; 0x10 menos D - D
	ld (0825ah),a		;8247   ; lo escribe dentro de la instruccion de 0x8259
	ld a,080h		;824a
pinta_una_figura_corrida_6:
	ld b,d			;824c
pinta_una_figura_corrida_7:
	cp (ix+000h)		;824d
	inc ix		;8250   ; IX al byte siguiente
	jr z,pinta_una_figura_corrida_8		;8252   ; si: adelante, a 0x8256
	set 0,(hl)		;8254   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_corrida_8:
	inc hl			;8256   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_corrida_7		;8257   ; repite desde 0x824D, B vueltas
	ld c,03fh		;8259   ; el numero se escribe aqui desde 0x8247
	add hl,bc			;825b   ; las marcas de lo que cambia + BC
	ld c,03fh		;825c   ; el numero se escribe aqui desde 0x821F
	add ix,bc		;825e   ; IX + BC
	dec e			;8260
	jr nz,pinta_una_figura_corrida_6		;8261   ; no: atras, a 0x824C
	pop hl			;8263   ; HL otra vez, como en 0x8219
	pop de			;8264   ; DE otra vez, como en 0x8218
	pop bc			;8265   ; BC otra vez, como en 0x8217
	ret			;8266   ; fin de pinta_una_figura_corrida
pinta_una_figura_corrida_9:
	ld a,e			;8267
	cp 01ch		;8268   ; 0x1C?
	jr nc,pinta_una_figura_corrida_11		;826a   ; no: adelante, a 0x828C
	add a,c			;826c
	sub 01ch		;826d   ; A - 0x1C
	jr c,pinta_una_figura_corrida_12		;826f   ; si: adelante, a 0x8296: pinta una figura del reves
	jr z,pinta_una_figura_corrida_12		;8271   ; si: adelante, a 0x8296: pinta una figura del reves
	exx			;8273   ; cambia al otro juego de registros
	ex de,hl			;8274   ; HL pasa a DE, y al reves
	exx			;8275   ; vuelve a los de antes
	push bc			;8276   ; guarda BC mientras llama a cuenta_las_filas_que_se_ven
	ld b,a			;8277
	ex af,af'			;8278   ; guarda A en el otro juego
	ld c,a			;8279
	ex af,af'			;827a   ; recupera el A guardado
	xor a			;827b   ; A a cero, para cuenta las filas que se ven
pinta_una_figura_corrida_10:
	add a,c			;827c
	djnz pinta_una_figura_corrida_10		;827d   ; repite desde 0x827C, B vueltas: cuenta las filas que se ven
	call cuenta_las_filas_que_se_ven		;827f   ; cuenta las filas que se ven
	pop bc			;8282   ; BC otra vez, como en 0x8276
	exx			;8283   ; cambia al otro juego de registros
	ex de,hl			;8284   ; HL pasa a DE, y al reves
	exx			;8285   ; vuelve a los de antes
	ld a,01ch		;8286   ; 0x1C menos E
	sub e			;8288   ; 0x1C menos E - E
	ld c,a			;8289
	jr pinta_una_figura_corrida_12		;828a   ; adelante, a 0x8296: pinta una figura del reves
pinta_una_figura_corrida_11:
	neg		;828c   ; A, con el signo cambiado
	cp c			;828e
	ret nc			;828f   ; sale de pinta_una_figura_corrida si es mayor o igual
	ld e,a			;8290
	ld a,c			;8291
	sub e			;8292
	ld c,a			;8293
	ld e,000h		;8294
pinta_una_figura_corrida_12:
	call pinta_una_figura_del_reves		;8296   ; pinta una figura del reves
	ld a,c			;8299
	add a,e			;829a
	dec a			;829b
	ld e,a			;829c
	push hl			;829d   ; guarda HL: hace falta para otra cosa
	push de			;829e   ; guarda DE: hace falta para otra cosa
	ld a,d			;829f
	srl d		;82a0   ; D: entre 2
	srl d		;82a2   ; D: entre 2
	srl d		;82a4   ; D: entre 2
	and 007h		;82a6   ; A: solo los bits de 7
	cp 004h		;82a8   ; 4?
	jr c,pinta_una_figura_corrida_13		;82aa   ; si: adelante, a 0x82AD
	inc d			;82ac
pinta_una_figura_corrida_13:
	ld a,e			;82ad
	ld l,a			;82ae
	ld h,000h		;82af   ; H a cero, para multiplicar solo L
	add hl,hl			;82b1   ; HL x 2, y quedan 3
	add hl,hl			;82b2   ; HL x 2, y quedan 2
	add hl,hl			;82b3   ; HL x 2, y quedan 1
	add hl,hl			;82b4   ; HL x 2, y ya esta
	ld e,d			;82b5
	ld d,000h		;82b6   ; D a cero: solo cuenta E
	add hl,de			;82b8   ; HL + DE
	ld de,01c0ch		;82b9   ; las letras de las dos pantallas
	add hl,de			;82bc   ; HL + las letras de las dos pantallas
	ld de,(0772bh)		;82bd   ; donde empieza la ventana en las letras
	add hl,de			;82c1   ; las letras de las dos pantallas + donde empieza la ventana en las letras
	push hl			;82c2   ; guarda HL: hace falta para otra cosa
	exx			;82c3   ; cambia al otro juego de registros
	ex de,hl			;82c4   ; HL pasa a DE, y al reves
	pop hl			;82c5   ; HL otra vez, como en 0x82C2
	exx			;82c6   ; vuelve a los de antes
	pop de			;82c7   ; DE otra vez, como en 0x829E
	ld a,d			;82c8
	push de			;82c9   ; guarda DE: hace falta para otra cosa
	ld l,a			;82ca
	ld h,000h		;82cb   ; H a cero, para multiplicar solo L
	add hl,hl			;82cd   ; HL x 2, y quedan 1
	add hl,hl			;82ce   ; HL x 2, y ya esta
	ld e,l			;82cf
	ld d,h			;82d0   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;82d1   ; HL x 2, y quedan 2
	add hl,hl			;82d2   ; HL x 2, y quedan 1
	add hl,hl			;82d3   ; HL x 2, y ya esta
	sbc hl,de		;82d4   ; HL - DE
	pop de			;82d6   ; DE otra vez: el bufer de puntos
	ld d,000h		;82d7   ; D a cero: solo cuenta E
	add hl,de			;82d9   ; HL + DE
	ld de,00d80h		;82da   ; el bufer de puntos
	add hl,de			;82dd   ; HL + el bufer de puntos
	ld de,(07729h)		;82de   ; donde empieza la ventana en el bufer
	add hl,de			;82e2   ; el bufer de puntos + donde empieza la ventana en el bufer
	ex de,hl			;82e3   ; HL pasa a DE: donde empieza la ventana en el bufer
	pop hl			;82e4   ; HL otra vez, como en 0x829D
	ex af,af'			;82e5   ; guarda A en el otro juego
	sub b			;82e6
	ld (083dch),a		;82e7   ; lo escribe dentro de la instruccion de 0x83DB
pinta_una_figura_corrida_14:
	push bc			;82ea   ; guarda BC, que saldra en DE
	exx			;82eb   ; cambia al otro juego de registros
	push hl			;82ec   ; guarda HL, que saldra en DE
	exx			;82ed   ; vuelve a los de antes
	push de			;82ee   ; guarda DE: hace falta para otra cosa
	ld (083ceh),sp		;82ef   ; lo escribe dentro de la instruccion de 0x83CD
	di			;82f3   ; sin interrupciones: va a usar la pila o el VDP
	ld sp,hl			;82f4
	ex de,hl			;82f5   ; HL pasa a DE, y al reves
	ld de,0001ch		;82f6
	ld a,b			;82f9
pinta_una_figura_corrida_15:
	ex af,af'			;82fa   ; recupera el A guardado
	exx			;82fb   ; cambia al otro juego de registros
	ld a,(de)			;82fc   ; lee el byte que toca
	inc de			;82fd   ; DE al byte siguiente, para la proxima
	cp 011h		;82fe   ; 0x11?
	jr nz,pinta_una_figura_corrida_16		;8300   ; no: adelante, a 0x830F
	inc hl			;8302   ; HL al byte siguiente, para la proxima
	exx			;8303   ; vuelve a los de antes
	ld bc,000e0h		;8304   ; 224: para sumarlo
	add hl,bc			;8307   ; el bufer de puntos + 224: para sumarlo
	ex af,af'			;8308   ; guarda A en el otro juego
	dec a			;8309
	jr nz,pinta_una_figura_corrida_15		;830a   ; no: atras, a 0x82FA
	jp pinta_una_figura_corrida_19		;830c   ; adelante, a 0x83C6
pinta_una_figura_corrida_16:
	bit 0,a		;830f   ; bit 0 de A?
	jr z,pinta_una_figura_corrida_17		;8311   ; no: adelante, a 0x8350
	and 0feh		;8313   ; A: solo los bits de 0xFE
	ld (hl),a			;8315   ; lo guarda donde apunta HL
	inc hl			;8316   ; HL al byte siguiente, para la proxima
	exx			;8317   ; cambia al otro juego de registros
	ld b,020h		;8318
	pop de			;831a   ; DE otra vez, como en 0x82EE
	ld c,e			;831b
	ld a,(bc)			;831c
	ld (hl),a			;831d   ; lo guarda donde apunta HL
	ld c,d			;831e
	ld de,0001ch		;831f   ; 28: para sumarlo
	add hl,de			;8322   ; el bufer de puntos + 28: para sumarlo
	ld a,(bc)			;8323
	ld (hl),a			;8324   ; lo guarda donde apunta HL
	add hl,de			;8325   ; el bufer de puntos + 28: para sumarlo
	pop de			;8326   ; DE, con lo que habia en HL
	ld c,e			;8327
	ld a,(bc)			;8328
	ld (hl),a			;8329   ; lo guarda donde apunta HL
	ld c,d			;832a
	ld de,0001ch		;832b   ; 28: para sumarlo
	add hl,de			;832e   ; el bufer de puntos + 28: para sumarlo
	ld a,(bc)			;832f
	ld (hl),a			;8330   ; lo guarda donde apunta HL
	add hl,de			;8331   ; el bufer de puntos + 28: para sumarlo
	pop de			;8332   ; DE, con lo que habia en BC
	ld c,e			;8333
	ld a,(bc)			;8334
	ld (hl),a			;8335   ; lo guarda donde apunta HL
	ld c,d			;8336
	ld de,0001ch		;8337   ; 28: para sumarlo
	add hl,de			;833a   ; el bufer de puntos + 28: para sumarlo
	ld a,(bc)			;833b
	ld (hl),a			;833c   ; lo guarda donde apunta HL
	add hl,de			;833d   ; el bufer de puntos + 28: para sumarlo
	pop de			;833e   ; saca DE, que se guardo antes de llegar aqui
	ld c,e			;833f
	ld a,(bc)			;8340
	ld (hl),a			;8341   ; lo guarda donde apunta HL
	ld c,d			;8342
	ld de,0001ch		;8343   ; 28: para sumarlo
	add hl,de			;8346   ; el bufer de puntos + 28: para sumarlo
	ld a,(bc)			;8347
	ld (hl),a			;8348   ; lo guarda donde apunta HL
	add hl,de			;8349   ; el bufer de puntos + 28: para sumarlo
	ex af,af'			;834a   ; recupera el A guardado
	dec a			;834b
	jr nz,pinta_una_figura_corrida_15		;834c   ; no: atras, a 0x82FA
	jr pinta_una_figura_corrida_19		;834e   ; adelante, a 0x83C6
pinta_una_figura_corrida_17:
	cp 010h		;8350   ; 0x10?
	jr z,pinta_una_figura_corrida_18		;8352   ; si: adelante, a 0x8355
	ld (hl),a			;8354   ; lo guarda donde apunta HL
pinta_una_figura_corrida_18:
	inc hl			;8355   ; HL al byte siguiente, para la proxima
	exx			;8356   ; vuelve a los de antes
	ld b,020h		;8357
	pop de			;8359   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;835a
	ld a,(bc)			;835b
	ld d,a			;835c
	ld c,e			;835d
	ld a,(bc)			;835e
	and (hl)			;835f   ; A, solo lo comun con el bufer de puntos
	or d			;8360
	ld (hl),a			;8361   ; lo guarda donde apunta HL
	ld de,0001ch		;8362   ; 28: para sumarlo
	add hl,de			;8365   ; el bufer de puntos + 28: para sumarlo
	pop de			;8366   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8367
	ld a,(bc)			;8368
	ld d,a			;8369
	ld c,e			;836a
	ld a,(bc)			;836b
	and (hl)			;836c   ; A, solo lo comun con el bufer de puntos
	or d			;836d
	ld (hl),a			;836e   ; lo guarda donde apunta HL
	ld de,0001ch		;836f   ; 28: para sumarlo
	add hl,de			;8372   ; el bufer de puntos + 28: para sumarlo
	pop de			;8373   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8374
	ld a,(bc)			;8375
	ld d,a			;8376
	ld c,e			;8377
	ld a,(bc)			;8378
	and (hl)			;8379   ; A, solo lo comun con el bufer de puntos
	or d			;837a
	ld (hl),a			;837b   ; lo guarda donde apunta HL
	ld de,0001ch		;837c   ; 28: para sumarlo
	add hl,de			;837f   ; el bufer de puntos + 28: para sumarlo
	pop de			;8380   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;8381
	ld a,(bc)			;8382
	ld d,a			;8383
	ld c,e			;8384
	ld a,(bc)			;8385
	and (hl)			;8386   ; A, solo lo comun con el bufer de puntos
	or d			;8387
	ld (hl),a			;8388   ; lo guarda donde apunta HL
	ld de,0001ch		;8389   ; 28: para sumarlo
	add hl,de			;838c   ; el bufer de puntos + 28: para sumarlo
	pop de			;838d   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;838e
	ld a,(bc)			;838f
	ld d,a			;8390
	ld c,e			;8391
	ld a,(bc)			;8392
	and (hl)			;8393   ; A, solo lo comun con el bufer de puntos
	or d			;8394
	ld (hl),a			;8395   ; lo guarda donde apunta HL
	ld de,0001ch		;8396   ; 28: para sumarlo
	add hl,de			;8399   ; el bufer de puntos + 28: para sumarlo
	pop de			;839a   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;839b
	ld a,(bc)			;839c
	ld d,a			;839d
	ld c,e			;839e
	ld a,(bc)			;839f
	and (hl)			;83a0   ; A, solo lo comun con el bufer de puntos
	or d			;83a1
	ld (hl),a			;83a2   ; lo guarda donde apunta HL
	ld de,0001ch		;83a3   ; 28: para sumarlo
	add hl,de			;83a6   ; el bufer de puntos + 28: para sumarlo
	pop de			;83a7   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83a8
	ld a,(bc)			;83a9
	ld d,a			;83aa
	ld c,e			;83ab
	ld a,(bc)			;83ac
	and (hl)			;83ad   ; A, solo lo comun con el bufer de puntos
	or d			;83ae
	ld (hl),a			;83af   ; lo guarda donde apunta HL
	ld de,0001ch		;83b0   ; 28: para sumarlo
	add hl,de			;83b3   ; el bufer de puntos + 28: para sumarlo
	pop de			;83b4   ; saca DE, que se guardo antes de llegar aqui
	ld c,d			;83b5
	ld a,(bc)			;83b6
	ld d,a			;83b7
	ld c,e			;83b8
	ld a,(bc)			;83b9
	and (hl)			;83ba   ; A, solo lo comun con el bufer de puntos
	or d			;83bb
	ld (hl),a			;83bc   ; lo guarda donde apunta HL
	ld de,0001ch		;83bd   ; 28: para sumarlo
	add hl,de			;83c0   ; el bufer de puntos + 28: para sumarlo
	ex af,af'			;83c1   ; guarda A en el otro juego
	dec a			;83c2
	jp nz,pinta_una_figura_corrida_15		;83c3   ; no: atras, a 0x82FA
pinta_una_figura_corrida_19:
	ld (083cbh),sp		;83c6   ; lo escribe dentro de la instruccion de 0x83CA
	ld hl,05053h		;83ca   ; el numero se escribe aqui desde 0x83C6
	ld sp,0003fh		;83cd   ; el numero se escribe aqui desde 0x82EF
	ei			;83d0   ; vuelven las interrupciones
	pop de			;83d1   ; saca DE, que se guardo antes de llegar aqui
	dec de			;83d2   ; DE, al byte de antes
	exx			;83d3   ; cambia al otro juego de registros
	pop hl			;83d4   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00010h		;83d5   ; 16: para restarlo
	sbc hl,bc		;83d8   ; HL - 16: para restarlo
	exx			;83da   ; vuelve a los de antes: cuenta las filas que se ven
	ld a,03fh		;83db   ; el numero se escribe aqui desde 0x82E7
	or a			;83dd   ; el numero se escribe aqui desde 0x82E7: es cero?
	call nz,cuenta_las_filas_que_se_ven		;83de   ; cuenta las filas que se ven
	pop bc			;83e1   ; saca BC, que se guardo antes de llegar aqui
	dec c			;83e2
	jp nz,pinta_una_figura_corrida_14		;83e3   ; no: atras, a 0x82EA
	ret			;83e6   ; fin de pinta_una_figura_corrida
pinta_una_figura_del_reves:		; Pinta una figura del reves
	ld a,d			;83e7
	and 007h		;83e8   ; A: solo los bits de 7
	jr z,pinta_una_figura_del_reves_5		;83ea   ; si: adelante, a 0x8448
	push bc			;83ec   ; guarda BC: el bucle lo gasta
	push de			;83ed   ; guarda DE: el bucle lo gasta
	push hl			;83ee   ; guarda HL: el bucle lo gasta
	ex af,af'			;83ef   ; guarda A en el otro juego
	ld l,a			;83f0
	ex af,af'			;83f1   ; recupera el A guardado
	ld a,l			;83f2
	sub b			;83f3
	ld (0843dh),a		;83f4   ; lo escribe dentro de la instruccion de 0x843C
	inc b			;83f7
	srl d		;83f8   ; D: entre 2
	srl d		;83fa   ; D: entre 2
	srl d		;83fc   ; D: entre 2
	ld a,e			;83fe
	add a,c			;83ff
	dec a			;8400
	ld l,a			;8401
	ld h,000h		;8402   ; H a cero, para multiplicar solo L
	add hl,hl			;8404   ; HL x 2, y quedan 3
	add hl,hl			;8405   ; HL x 2, y quedan 2
	add hl,hl			;8406   ; HL x 2, y quedan 1
	add hl,hl			;8407   ; HL x 2, y ya esta
	ld e,d			;8408
	ld d,000h		;8409   ; D a cero: solo cuenta E
	add hl,de			;840b   ; HL + DE
	ld de,00300h		;840c   ; las marcas de lo que cambia
	add hl,de			;840f   ; HL + las marcas de lo que cambia
	ld de,(0772bh)		;8410   ; donde empieza la ventana en las letras
	add hl,de			;8414   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;8415   ; cambia al otro juego de registros
	push hl			;8416   ; guarda HL, que saldra en IX
	exx			;8417   ; vuelve a los de antes
	pop ix		;8418   ; IX, con lo que habia en HL
	ld e,c			;841a
	ld d,b			;841b
	ld a,010h		;841c   ; 0x10, para lo escribe dentro de la instruccion de 0x8437
	add a,d			;841e   ; 0x10 + D
	ld (08438h),a		;841f   ; lo escribe dentro de la instruccion de 0x8437
	ld a,011h		;8422
pinta_una_figura_del_reves_1:
	ld b,d			;8424
	ld c,011h		;8425
pinta_una_figura_del_reves_2:
	cp c			;8427
	ld c,(ix+000h)		;8428
	inc ix		;842b   ; IX al byte siguiente
	jr nz,pinta_una_figura_del_reves_3		;842d   ; no: adelante, a 0x8432
	cp c			;842f
	jr z,pinta_una_figura_del_reves_4		;8430   ; si: adelante, a 0x8434
pinta_una_figura_del_reves_3:
	set 0,(hl)		;8432   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_del_reves_4:
	inc hl			;8434   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_del_reves_2		;8435   ; repite desde 0x8427, B vueltas
	ld c,03fh		;8437   ; el numero se escribe aqui desde 0x841F
	and a			;8439   ; quita el acarreo antes de restar
	sbc hl,bc		;843a   ; las marcas de lo que cambia - BC
	ld c,03fh		;843c   ; el numero se escribe aqui desde 0x83F4
	dec bc			;843e   ; BC, al byte de antes
	add ix,bc		;843f   ; IX + BC
	dec e			;8441
	jr nz,pinta_una_figura_del_reves_1		;8442   ; no: atras, a 0x8424
	pop hl			;8444   ; HL otra vez, como en 0x83EE
	pop de			;8445   ; DE otra vez, como en 0x83ED
	pop bc			;8446   ; BC otra vez, como en 0x83EC
	ret			;8447   ; fin de pinta_una_figura_del_reves
pinta_una_figura_del_reves_5:
	push bc			;8448   ; guarda BC: el bucle lo gasta
	push de			;8449   ; guarda DE: el bucle lo gasta
	push hl			;844a   ; guarda HL: el bucle lo gasta
	ex af,af'			;844b   ; guarda A en el otro juego
	ld l,a			;844c
	ex af,af'			;844d   ; recupera el A guardado
	ld a,l			;844e
	sub b			;844f
	ld (08492h),a		;8450   ; lo escribe dentro de la instruccion de 0x8491
	srl d		;8453   ; D: entre 2
	srl d		;8455   ; D: entre 2
	srl d		;8457   ; D: entre 2
	ld a,e			;8459
	add a,c			;845a
	dec a			;845b
	ld l,a			;845c
	ld h,000h		;845d   ; H a cero, para multiplicar solo L
	add hl,hl			;845f   ; HL x 2, y quedan 3
	add hl,hl			;8460   ; HL x 2, y quedan 2
	add hl,hl			;8461   ; HL x 2, y quedan 1
	add hl,hl			;8462   ; HL x 2, y ya esta
	ld e,d			;8463
	ld d,000h		;8464   ; D a cero: solo cuenta E
	add hl,de			;8466   ; HL + DE
	ld de,00300h		;8467   ; las marcas de lo que cambia
	add hl,de			;846a   ; HL + las marcas de lo que cambia
	ld de,(0772bh)		;846b   ; donde empieza la ventana en las letras
	add hl,de			;846f   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	exx			;8470   ; cambia al otro juego de registros
	push hl			;8471   ; guarda HL, que saldra en IX
	exx			;8472   ; vuelve a los de antes
	pop ix		;8473   ; IX, con lo que habia en HL
	ld e,c			;8475
	ld d,b			;8476
	ld a,010h		;8477   ; 0x10, para lo escribe dentro de la instruccion de 0x848C
	add a,d			;8479   ; 0x10 + D
	ld (0848dh),a		;847a   ; lo escribe dentro de la instruccion de 0x848C
	ld a,080h		;847d
pinta_una_figura_del_reves_6:
	ld b,d			;847f
pinta_una_figura_del_reves_7:
	cp (ix+000h)		;8480
	inc ix		;8483   ; IX al byte siguiente
	jr z,pinta_una_figura_del_reves_8		;8485   ; si: adelante, a 0x8489
	set 0,(hl)		;8487   ; pone el bit 0 de las marcas de lo que cambia
pinta_una_figura_del_reves_8:
	inc hl			;8489   ; HL al byte siguiente, para la proxima
	djnz pinta_una_figura_del_reves_7		;848a   ; repite desde 0x8480, B vueltas
	ld c,03fh		;848c   ; el numero se escribe aqui desde 0x847A
	and a			;848e   ; quita el acarreo antes de restar
	sbc hl,bc		;848f   ; las marcas de lo que cambia - BC
	ld c,03fh		;8491   ; el numero se escribe aqui desde 0x8450
	add ix,bc		;8493   ; IX + BC
	dec e			;8495
	jr nz,pinta_una_figura_del_reves_6		;8496   ; no: atras, a 0x847F
	pop hl			;8498   ; HL otra vez, como en 0x844A
	pop de			;8499   ; DE otra vez, como en 0x8449
	pop bc			;849a   ; BC otra vez, como en 0x8448
	ret			;849b   ; fin de pinta_una_figura_del_reves
cuenta_las_filas_que_se_ven:		; Cuenta las filas que se ven
	exx			;849c   ; cambia al otro juego de registros
	ld b,a			;849d
	ld c,000h		;849e
cuenta_las_filas_que_se_ven_1:
	ld a,(de)			;84a0   ; lee el byte que toca
	inc de			;84a1   ; DE al byte siguiente, para la proxima
	cp 011h		;84a2   ; 0x11?
	jr z,cuenta_las_filas_que_se_ven_2		;84a4   ; si: adelante, a 0x84AC: cuatro bytes por casilla
	inc c			;84a6
	and 001h		;84a7   ; A: solo los bits de 1
	jr nz,cuenta_las_filas_que_se_ven_2		;84a9   ; no: adelante, a 0x84AC: cuatro bytes por casilla
	inc c			;84ab
cuenta_las_filas_que_se_ven_2:
	djnz cuenta_las_filas_que_se_ven_1		;84ac   ; repite desde 0x84A0, B vueltas
	ld a,c			;84ae
	exx			;84af   ; vuelve a los de antes: cuatro bytes por casilla
	add a,a			;84b0   ; cuatro bytes por casilla: mascara y puntos, dos y dos
	add a,a			;84b1   ; cuatro bytes por casilla: mascara y puntos, dos y dos
	ld c,a			;84b2
	ld b,000h		;84b3   ; 0 vueltas
	add hl,bc			;84b5   ; HL + BC
	add hl,bc			;84b6   ; HL + BC
	ret			;84b7   ; fin de cuenta_las_filas_que_se_ven
quita_las_marcas:		; Quita las marcas
	ld hl,0c302h		;84b8   ; la energia
	ld a,(hl)			;84bb   ; lee la energia
	inc hl			;84bc   ; HL al byte siguiente de la energia
	ld b,(hl)			;84bd   ; B, de la energia
	sub b			;84be   ; la energia - la energia
	ret z			;84bf   ; sale de quita_las_marcas si es cero
	jr c,quita_las_marcas_1		;84c0   ; si: adelante, a 0x84CA
	cp 005h		;84c2   ; la energia - la energia: 5?
	jr c,quita_las_marcas_2		;84c4   ; si: adelante, a 0x84D0
	ld a,004h		;84c6
	jr quita_las_marcas_2		;84c8   ; adelante, a 0x84D0
quita_las_marcas_1:
	cp 0fch		;84ca   ; la energia - la energia: 0xFC?
	jr nc,quita_las_marcas_2		;84cc   ; no: adelante, a 0x84D0
	ld a,0fch		;84ce   ; 0xFC, para guardarlo en la energia
quita_las_marcas_2:
	add a,b			;84d0   ; 0xFC, para guardarlo en la energia + la energia
	ld (hl),a			;84d1   ; lo guarda en la energia
	cp 03fh		;84d2   ; 0xFC + la energia: 0x3F?
	jr c,quita_las_marcas_3		;84d4   ; si: adelante, a 0x84D8: la rutina: aparece el que salta
	ld a,03fh		;84d6
quita_las_marcas_3:
	di			;84d8   ; sin interrupciones mientras: la rutina: aparece el que salta
	push af			;84d9   ; guarda A y banderas: hace falta para otra cosa (la rutina: aparece el que salta)
	ld de,09a0ah		;84da   ; la rutina: aparece el que salta
	call 0c600h		;84dd
	pop af			;84e0   ; A y banderas otra vez, como en 0x84D9
	ld c,a			;84e1
	srl a		;84e2   ; entre 8: A y banderas otra vez, como
	srl a		;84e4   ; entre 8: A y banderas otra vez, como
	srl a		;84e6   ; entre 8: A y banderas otra vez, como
	ld b,a			;84e8
	jr z,quita_las_marcas_5		;84e9   ; si: adelante, a 0x8506: mascaras de borde
	ld a,0ffh		;84eb
quita_las_marcas_4:
	ex de,hl			;84ed   ; HL pasa a DE, y al reves
	ld e,a			;84ee
	call 0c453h		;84ef
	ld a,e			;84f2
	out (098h),a		;84f3   ; a la VRAM
	nop			;84f5
	nop			;84f6
	nop			;84f7
	out (098h),a		;84f8   ; a la VRAM
	nop			;84fa
	nop			;84fb
	nop			;84fc
	out (098h),a		;84fd   ; a la VRAM
	ld de,00040h		;84ff   ; 64: para sumarlo
	add hl,de			;8502   ; HL + 64: para sumarlo
	ex de,hl			;8503   ; HL pasa a DE, y al reves
	djnz quita_las_marcas_4		;8504   ; repite desde 0x84ED, B vueltas: a la VRAM
quita_las_marcas_5:
	ld a,c			;8506
	and 007h		;8507   ; A: solo los bits de 7
	jr z,quita_las_marcas_6		;8509   ; si: adelante, a 0x852A
	ld hl,08553h		;850b   ; mascaras de borde
	push bc			;850e   ; guarda BC: hace falta para otra cosa
	ld c,a			;850f
	add hl,bc			;8510   ; mascaras de borde + BC
	ld a,(hl)			;8511   ; lee mascaras de borde
	ex de,hl			;8512   ; HL pasa a DE: mascaras de borde
	ld e,a			;8513   ; mascaras de borde, a E
	call 0c453h		;8514
	ld a,e			;8517
	out (098h),a		;8518   ; a la VRAM
	nop			;851a
	nop			;851b
	nop			;851c
	out (098h),a		;851d   ; a la VRAM
	nop			;851f
	nop			;8520
	nop			;8521
	out (098h),a		;8522   ; a la VRAM
	ld de,00040h		;8524   ; 64: para sumarlo
	add hl,de			;8527   ; HL + 64: para sumarlo
	ex de,hl			;8528   ; HL pasa a DE, y al reves
	pop bc			;8529   ; BC otra vez, como en 0x850E
quita_las_marcas_6:
	ld a,03fh		;852a   ; 0x3F menos C
	sub c			;852c   ; 0x3F menos C - C
	srl a		;852d   ; A: entre 2
	srl a		;852f   ; A: entre 2
	srl a		;8531   ; A: entre 2
	jr z,quita_las_marcas_8		;8533   ; si: adelante, a 0x8551
	ld b,a			;8535
	ld a,000h		;8536
quita_las_marcas_7:
	ex de,hl			;8538   ; HL pasa a DE, y al reves
	ld e,a			;8539
	call 0c453h		;853a
	ld a,e			;853d
	out (098h),a		;853e   ; a la VRAM
	nop			;8540
	nop			;8541
	nop			;8542
	out (098h),a		;8543   ; a la VRAM
	nop			;8545
	nop			;8546
	nop			;8547
	out (098h),a		;8548   ; a la VRAM
	ld de,00040h		;854a   ; 64: para sumarlo
	add hl,de			;854d   ; HL + 64: para sumarlo
	ex de,hl			;854e   ; HL pasa a DE, y al reves
	djnz quita_las_marcas_7		;854f   ; repite desde 0x8538, B vueltas: a la VRAM
quita_las_marcas_8:
	ei			;8551   ; vuelven las interrupciones
	ret			;8552   ; fin de quita_las_marcas

; ----------------------------------------------------------------------
; DATOS mascaras_de_borde: Mascaras de borde
;   0x8553..0x855b  (8 bytes)
DATA_mascaras_de_borde:
	defb 000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 8553  ........

; ======================================================================
; CODIGO 0x855b..0x859a  (63 bytes)
; ======================================================================


cuenta_las_vidas:		; De una en una
	ld hl,0c306h		;855b   ; las vidas
	ld a,(hl)			;855e   ; lee las vidas
	sub 001h		;855f   ; las vidas - 1
	adc a,000h		;8561   ; las vidas + 0, con el acarreo
	inc hl			;8563   ; HL al byte siguiente de las vidas
	ld b,(hl)			;8564   ; B, de las vidas
	cp b			;8565   ; las vidas, contra las vidas
	ret z			;8566   ; sale de cuenta_las_vidas si es igual
	jr c,cuenta_las_vidas_1		;8567   ; si: adelante, a 0x856B
	inc b			;8569   ; las vidas + 1
	inc b			;856a   ; las vidas + 1
cuenta_las_vidas_1:
	dec b			;856b   ; las vidas - 1
	ld (hl),b			;856c   ; guarda las vidas en las vidas
	ld a,004h		;856d   ; 4, a comparar con las vidas
	cp b			;856f   ; 4, a comparar con las vidas, contra las vidas
	jr nc,cuenta_las_vidas_2		;8570   ; no: adelante, a 0x8573
	ld b,a			;8572   ; 4, a comparar con las vidas, a B
cuenta_las_vidas_2:
	di			;8573   ; sin interrupciones mientras: dieciseis bytes por calavera
	push bc			;8574   ; guarda BC: hace falta para otra cosa (dieciseis bytes por calavera)
	ld de,0b001h		;8575
	call 0c600h		;8578
	pop bc			;857b   ; BC otra vez: dieciseis bytes por calavera
	ld a,b			;857c
	add a,a			;857d   ; dieciseis bytes por calavera
	add a,a			;857e   ; dieciseis bytes por calavera
	add a,a			;857f   ; dieciseis bytes por calavera
	add a,a			;8580   ; dieciseis bytes por calavera
	ld c,a			;8581
	ld b,000h		;8582   ; B a cero: solo cuenta C
	ld hl,0859ah		;8584   ; cuatro dibujos
	add hl,bc			;8587   ; cuatro dibujos + BC
	ex de,hl			;8588   ; HL pasa a DE: cuatro dibujos
	call 0c453h		;8589
	ex de,hl			;858c   ; HL pasa a DE, y al reves
	ld a,010h		;858d
	ld c,098h		;858f
cuenta_las_vidas_3:
	outi		;8591
	nop			;8593
	nop			;8594
	dec a			;8595
	jr nz,cuenta_las_vidas_3		;8596   ; no: atras, a 0x8591
	ei			;8598   ; vuelven las interrupciones
	ret			;8599   ; fin de cuenta_las_vidas

; ----------------------------------------------------------------------
; DATOS calaveras_de_las_vidas: Cuatro dibujos
;   0x859a..0x85da  (64 bytes)
DATA_calaveras_de_las_vidas:
	defb 0ffh,0abh,003h,000h,03ch,066h,042h,042h,042h,0e7h,0e7h,0e7h,07eh,03ch,000h,000h	; 859a  ....<fBBB...~<..
	defb 0ffh,0abh,003h,000h,018h,03ch,008h,008h,008h,01ch,01ch,01ch,01ch,03ch,000h,000h	; 85aa  .....<.......<..
	defb 0ffh,0abh,003h,000h,01ch,026h,044h,004h,008h,038h,070h,0e0h,0feh,0feh,000h,000h	; 85ba  .....&D..8p.....
	defb 0ffh,0abh,003h,000h,07eh,046h,00ch,008h,01ch,00eh,047h,0c7h,0feh,03ch,000h,000h	; 85ca  ....~F....G..<..

; ======================================================================
; CODIGO 0x85da..0x864a  (112 bytes)
; ======================================================================


mueve_la_barra_de_los_disparos:		; Mueve la barra de los disparos
	ld hl,0c304h		;85da   ; los disparos que quedan
	ld a,(hl)			;85dd   ; lee los disparos que quedan
	inc hl			;85de   ; HL al byte siguiente de los disparos que quedan
	ld b,(hl)			;85df   ; B, de los disparos que quedan
	sub b			;85e0   ; los disparos que quedan - los disparos que quedan
	ret z			;85e1   ; sale de mueve_la_barra_de_los_disparos si es cero
	dec b			;85e2   ; los disparos que quedan - 1
	jr c,mueve_la_barra_de_los_disparos_1		;85e3   ; si: adelante, a 0x85E7
	inc b			;85e5   ; los disparos que quedan + 1
	inc b			;85e6   ; los disparos que quedan + 1
mueve_la_barra_de_los_disparos_1:
	ld a,b			;85e7   ; los disparos que quedan, a A
	ld (hl),a			;85e8   ; lo guarda en los disparos que quedan
	cp 00ch		;85e9   ; los disparos que quedan: 0x0C?
	jr c,mueve_la_barra_de_los_disparos_2		;85eb   ; si: adelante, a 0x85EF
	ld a,00ch		;85ed
mueve_la_barra_de_los_disparos_2:
	di			;85ef   ; sin interrupciones mientras: pinta un cargador
	push af			;85f0   ; guarda A y banderas: hace falta para otra cosa (pinta un cargador)
	ld de,09313h		;85f1
	call 0c600h		;85f4
	pop af			;85f7   ; A y banderas otra vez: pinta un cargador
	push af			;85f8   ; guarda A y banderas mientras llama a pinta_un_cargador
	call pinta_un_cargador		;85f9   ; pinta un cargador
	pop af			;85fc   ; A y banderas otra vez, como en 0x85F8
	sub 004h		;85fd   ; A - 4
	jr nc,mueve_la_barra_de_los_disparos_3		;85ff   ; no: adelante, a 0x8602: pinta un cargador
	xor a			;8601   ; A a cero, para pinta un cargador
mueve_la_barra_de_los_disparos_3:
	push af			;8602   ; guarda A y banderas mientras llama a pinta_un_cargador
	call pinta_un_cargador		;8603   ; pinta un cargador
	pop af			;8606   ; A y banderas otra vez, como en 0x8602
	sub 004h		;8607   ; A - 4
	jr nc,pinta_un_cargador		;8609   ; no: pinta un cargador
	xor a			;860b   ; A a cero, y sin acarreo
pinta_un_cargador:		; Pinta un cargador
	cp 005h		;860c   ; 5?
	jr c,pinta_un_cargador_1		;860e   ; si: adelante, a 0x8612: cuarenta y ocho bytes por dibujo
	ld a,004h		;8610
pinta_un_cargador_1:
	ld c,a			;8612
	add a,a			;8613   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,c			;8614
	add a,a			;8615   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8616   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8617   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	add a,a			;8618   ; cuarenta y ocho bytes por dibujo: por tres, y por dieciseis
	ld hl,0864ah		;8619   ; los dibujos de la barra
	ld b,000h		;861c   ; 0 vueltas
	ld c,a			;861e
	add hl,bc			;861f   ; los dibujos de la barra + BC
	ex de,hl			;8620   ; HL pasa a DE: los dibujos de la barra
	call 0c453h		;8621
	ex de,hl			;8624   ; HL pasa a DE, y al reves
	push hl			;8625   ; guarda HL: el bucle lo gasta
	ld c,098h		;8626
	ld b,030h		;8628   ; 48 vueltas
pinta_un_cargador_2:
	outi		;862a
	inc hl			;862c   ; HL al byte siguiente, para la proxima
	djnz pinta_un_cargador_2		;862d   ; repite desde 0x862A, 48 vueltas
	ex de,hl			;862f   ; HL pasa a DE, y al reves
	ld bc,00040h		;8630   ; 64: para sumarlo
	add hl,bc			;8633   ; HL + 64: para sumarlo
	call 0c453h		;8634
	ex de,hl			;8637   ; HL pasa a DE, y al reves
	pop hl			;8638   ; HL otra vez: 48 vueltas
	inc hl			;8639   ; HL al byte siguiente, para la proxima
	ld c,098h		;863a
	ld b,030h		;863c   ; 48 vueltas
pinta_un_cargador_3:
	outi		;863e
	inc hl			;8640   ; HL al byte siguiente, para la proxima
	djnz pinta_un_cargador_3		;8641   ; repite desde 0x863E, 48 vueltas
	ld hl,00040h		;8643   ; 0x0040: a lo que se suma
	add hl,de			;8646   ; 0x0040: a lo que se suma + DE
	ex de,hl			;8647   ; HL pasa a DE, y al reves
	ei			;8648   ; vuelven las interrupciones
	ret			;8649   ; fin de pinta_un_cargador

; ----------------------------------------------------------------------
; DATOS cargadores: Los dibujos de la barra: vacio, y con una a cuatro balas
;   0x864a..0x873a  (240 bytes)
DATA_cargadores:
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,004h,002h,004h,006h,004h	; 864a  .....D..........
	defb 006h,004h,006h,004h,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 865a  ......8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 866a  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,074h,002h,014h,006h,004h	; 867a  .....D.....t....
	defb 006h,004h,006h,004h,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 868a  ......8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 869a  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,002h,004h,003h,074h,006h,004h	; 86aa  .....D.......t..
	defb 007h,064h,006h,03ch,00ch,004h,038h,004h,050h,00ch,058h,008h,02ch,018h,017h,030h	; 86ba  .d.<..8.P.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ca  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,003h,074h,002h,014h,006h,004h	; 86da  .....D.....t....
	defb 007h,07ch,006h,014h,00dh,004h,038h,074h,050h,01ch,058h,008h,02ch,018h,017h,030h	; 86ea  .|....8tP.X.,..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86fa  ...@............
	defb 000h,000h,000h,0f0h,002h,044h,003h,0fch,003h,00ch,002h,004h,003h,074h,006h,004h	; 870a  .....D.......t..
	defb 007h,064h,006h,03ch,00dh,004h,038h,064h,054h,07ch,059h,088h,02dh,0d8h,017h,030h	; 871a  .d.<..8dT|Y.-..0
	defb 00bh,0e0h,004h,040h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 872a  ...@............

; ======================================================================
; CODIGO 0x873a..0x87ec  (178 bytes)
; ======================================================================


cortina_que_se_cierra:		; Cortina que se cierra
	call 0b72fh		;873a
	ei			;873d   ; vuelven las interrupciones
	ld de,(07729h)		;873e   ; donde empieza la ventana en el bufer
	ld hl,00e60h		;8742   ; 0x0E60: a lo que se suma
	add hl,de			;8745   ; 0x0E60: a lo que se suma + donde empieza la ventana en el bufer
	exx			;8746   ; cambia al otro juego de registros: donde empieza la ventana en las letras
	ld hl,01c1dh		;8747   ; 0x1C1D: a lo que se suma
	ld de,(0772bh)		;874a   ; donde empieza la ventana en las letras
	add hl,de			;874e   ; 0x1C1D: a lo que se suma + donde empieza la ventana en las letras
	ld b,010h		;874f   ; 16 vueltas
cortina_que_se_cierra_1:
	halt			;8751
	halt			;8752
	halt			;8753
	halt			;8754
	halt			;8755
	ld a,0c8h		;8756
	push bc			;8758   ; guarda BC mientras llama a sube_unas_columnas y quita_las_marcas
	exx			;8759   ; vuelve a los de antes
	push hl			;875a   ; guarda HL mientras llama a sube_unas_columnas y quita_las_marcas
	ld de,01003h		;875b
	call 0c600h		;875e
	exx			;8761   ; cambia al otro juego de registros
	push hl			;8762   ; guarda HL mientras llama a sube_unas_columnas y quita_las_marcas
	dec b			;8763
	ld c,006h		;8764
	push bc			;8766   ; guarda BC mientras llama a sube_unas_columnas y quita_las_marcas
	call nz,sube_unas_columnas		;8767   ; sube unas columnas
	call quita_las_marcas		;876a   ; quita las marcas
	exx			;876d   ; vuelve a los de antes: ocho lineas por fila de la pantalla
	pop bc			;876e   ; BC otra vez: ocho lineas por fila de la pantalla
	ld de,01003h		;876f
	ld a,b			;8772
	add a,a			;8773   ; ocho lineas por fila de la pantalla
	add a,a			;8774   ; ocho lineas por fila de la pantalla
	add a,a			;8775   ; ocho lineas por fila de la pantalla
	add a,d			;8776
	ld d,a			;8777
	call 0c600h		;8778
	ld b,01ah		;877b   ; 26 vueltas
cortina_que_se_cierra_2:
	push bc			;877d   ; guarda BC: hace falta para otra cosa
	ld a,03eh		;877e
	call 0c46bh		;8780
	ei			;8783   ; vuelven las interrupciones
	ld hl,00040h		;8784   ; 0x0040: a lo que se suma
	add hl,de			;8787   ; 0x0040: a lo que se suma + DE
	ex de,hl			;8788   ; HL pasa a DE, y al reves
	pop bc			;8789   ; BC otra vez, como en 0x877D
	djnz cortina_que_se_cierra_2		;878a   ; repite desde 0x877D, 26 vueltas
	exx			;878c   ; cambia al otro juego de registros
	pop hl			;878d   ; HL otra vez, como en 0x8762
	inc hl			;878e   ; HL al byte siguiente, para la proxima
	exx			;878f   ; vuelve a los de antes
	pop hl			;8790   ; HL otra vez, como en 0x875A
	ld de,000e0h		;8791   ; 224: para sumarlo
	add hl,de			;8794   ; HL + 224: para sumarlo
	exx			;8795   ; cambia al otro juego de registros
	pop bc			;8796   ; BC otra vez, como en 0x8758
	djnz cortina_que_se_cierra_1		;8797   ; repite desde 0x8751, B vueltas
	ret			;8799   ; fin de cortina_que_se_cierra
cortina_que_se_abre:		; Cortina que se abre
	call 0b72fh		;879a
	ei			;879d   ; vuelven las interrupciones
	ld de,(07729h)		;879e   ; donde empieza la ventana en el bufer
	ld hl,01b80h		;87a2   ; 0x1B80: a lo que se suma
	add hl,de			;87a5   ; 0x1B80: a lo que se suma + donde empieza la ventana en el bufer
	exx			;87a6   ; cambia al otro juego de registros: donde empieza la ventana en las letras
	ld hl,01c2ch		;87a7   ; 0x1C2C: a lo que se suma
	ld de,(0772bh)		;87aa   ; donde empieza la ventana en las letras
	add hl,de			;87ae   ; 0x1C2C: a lo que se suma + donde empieza la ventana en las letras
	ld b,010h		;87af   ; 16 vueltas
cortina_que_se_abre_1:
	halt			;87b1   ; un cuadro entero de espera
	halt			;87b2   ; otro mas
	halt			;87b3   ; otro: la cortina va despacio
	halt			;87b4
	halt			;87b5
	ld a,0c8h		;87b6
cortina_que_se_abre_2:
	push hl			;87b8   ; guarda HL: hace falta para otra cosa
	push hl			;87b9   ; guarda HL: hace falta para otra cosa
	push hl			;87ba   ; guarda HL: hace falta para otra cosa
	push hl			;87bb   ; HL pasa a HL
	pop hl			;87bc   ; y ya esta en HL
	pop hl			;87bd   ; HL otra vez, como en 0x87BA
	pop hl			;87be   ; HL otra vez, como en 0x87B9
	pop hl			;87bf   ; HL otra vez, como en 0x87B8
	dec a			;87c0
	jr nz,cortina_que_se_abre_2		;87c1   ; no: atras, a 0x87B8
	push bc			;87c3   ; guarda BC mientras llama a sube_unas_columnas
	exx			;87c4   ; vuelve a los de antes
	and a			;87c5   ; mira si A es cero
	ld de,000e0h		;87c6   ; 224: para restarlo
	sbc hl,de		;87c9   ; HL - 224: para restarlo
	push hl			;87cb   ; guarda HL mientras llama a sube_unas_columnas
	ld de,01003h		;87cc
	call 0c600h		;87cf
	exx			;87d2   ; cambia al otro juego de registros
	dec hl			;87d3   ; HL, al byte de antes
	push hl			;87d4   ; guarda HL mientras llama a sube_unas_columnas
	ld de,01003h		;87d5
	call 0c61dh		;87d8
	ld a,011h		;87db   ; 0x11 menos B
	sub b			;87dd   ; 0x11 menos B - B
	ld b,a			;87de
	ld c,006h		;87df
	call nz,sube_unas_columnas		;87e1   ; sube unas columnas
	pop hl			;87e4   ; HL otra vez, como en 0x87D4
	exx			;87e5   ; vuelve a los de antes
	pop hl			;87e6   ; HL otra vez, como en 0x87CB
	exx			;87e7   ; cambia al otro juego de registros
	pop bc			;87e8   ; BC otra vez, como en 0x87C3
	djnz cortina_que_se_abre_1		;87e9   ; repite desde 0x87B1, 16 vueltas: un cuadro entero de espera
	ret			;87eb   ; fin de cortina_que_se_abre

; ----------------------------------------------------------------------
; DATOS resto_87EC: Nadie lo lee
;   0x87ec..0x87f8  (12 bytes)
DATA_resto_87EC:
	defb 03ah,078h,088h,0b7h,028h,006h,0c9h,03ah,078h,088h,0b7h,0c8h	; 87ec  :x..(..:x...

; ======================================================================
; CODIGO 0x87f8..0x8878  (128 bytes)
; ======================================================================


pinta_por_donde_vas:		; El punto que parpadea en la linea del panel
	ld a,(08878h)		;87f8   ; si el punto parpadea
	xor 001h		;87fb   ; si el punto parpadea, con los bits de 1 del reves
	ld (08878h),a		;87fd   ; guarda si el punto parpadea
	jr z,pinta_por_donde_vas_1		;8800   ; si: adelante, a 0x882F: donde esta el punto
	ld a,(075cch)		;8802   ; la pantalla de Lorna
	ld c,a			;8805   ; la pantalla de Lorna, a C
	srl a		;8806   ; entre 2: la pantalla de Lorna
	add a,c			;8808   ; la pantalla de Lorna + la pantalla de Lorna
	add a,c			;8809   ; la pantalla de Lorna + la pantalla de + la pantalla de Lorna
	add a,c			;880a   ; la pantalla de Lorna + la + la pantalla + la pantalla de Lorna
	ld c,a			;880b   ; la pantalla de Lorna + la + + la pantalla de Lorna, a C
	ld a,(075cch)		;880c   ; la pantalla de Lorna
	srl a		;880f   ; entre 4: la pantalla de Lorna
	srl a		;8811   ; entre 4: la pantalla de Lorna
	neg		;8813   ; la pantalla de Lorna, con el signo cambiado
	add a,c			;8815   ; la pantalla de Lorna + la pantalla de Lorna + la + + la
	ld c,a			;8816   ; la pantalla de Lorna + la pantalla de Lorna + la, a C
	srl a		;8817   ; la pantalla de Lorna + la pantalla de Lorna + la: entre 2
	srl a		;8819   ; la pantalla de Lorna + la pantalla de Lorna + la: entre 2
	srl a		;881b   ; la pantalla de Lorna + la pantalla de Lorna + la: entre 2
	ld de,0ac10h		;881d
	add a,e			;8820   ; la pantalla de Lorna + la pantalla de + E
	ld e,a			;8821
	call 0c600h		;8822
	ex de,hl			;8825   ; HL pasa a DE, y al reves
	ld (08879h),hl		;8826   ; guarda donde esta el punto
	ld a,c			;8829
	and 007h		;882a   ; A: solo los bits de 7
	ld (0887bh),a		;882c   ; guarda que punto es
pinta_por_donde_vas_1:
	di			;882f   ; sin interrupciones mientras: donde esta el punto
	ld hl,(08879h)		;8830   ; donde esta el punto
	ld a,(0887bh)		;8833   ; que punto es
	ld b,a			;8836   ; que punto es, a B
	ex af,af'			;8837   ; guarda A en el otro juego
	xor a			;8838   ; A a cero, y sin acarreo
	ld c,a			;8839
	ld a,0c0h		;883a
pinta_por_donde_vas_2:
	rra			;883c   ; A: a la derecha: el bit 0 sale al acarreo
	rr c		;883d   ; C: a la derecha, con el acarreo
	djnz pinta_por_donde_vas_2		;883f   ; repite desde 0x883C, B vueltas
	ld b,a			;8841
	call 0c460h		;8842
	di			;8845   ; sin interrupciones mientras: a la VRAM
	in a,(098h)		;8846   ; a la VRAM
	xor b			;8848
	ld b,a			;8849
	call 0c453h		;884a
	ld a,b			;884d
	out (098h),a		;884e   ; a la VRAM
	nop			;8850
	nop			;8851
	nop			;8852
	out (098h),a		;8853   ; a la VRAM
	nop			;8855
	nop			;8856
	nop			;8857
	out (098h),a		;8858   ; a la VRAM
	ld de,00040h		;885a   ; 64: para sumarlo
	add hl,de			;885d   ; HL + 64: para sumarlo
	call 0c460h		;885e
	di			;8861   ; sin interrupciones mientras: a la VRAM
	in a,(098h)		;8862   ; a la VRAM
	xor c			;8864
	ld c,a			;8865
	call 0c453h		;8866
	ld a,c			;8869
	out (098h),a		;886a   ; a la VRAM
	nop			;886c
	nop			;886d
	nop			;886e
	out (098h),a		;886f   ; a la VRAM
	nop			;8871
	nop			;8872
	nop			;8873
	out (098h),a		;8874   ; a la VRAM
	ei			;8876   ; vuelven las interrupciones
	ret			;8877   ; fin de pinta_por_donde_vas

; ----------------------------------------------------------------------
; DATOS punto_del_panel: Punto del panel
;   0x8878..0x887c  (4 bytes)
DATA_punto_del_panel:
	defb 000h,000h,000h,000h	; 8878

; ======================================================================
; CODIGO 0x887c..0x889d  (33 bytes)
; ======================================================================


pide_un_sonido:		; Si no suena otro de mas prisa
	push af			;887c   ; guarda A y banderas: hace falta para otra cosa (el sonido que suena)
	push bc			;887d   ; guarda BC: hace falta para otra cosa (el sonido que suena)
	ld b,a			;887e
	ld a,(0889dh)		;887f   ; el sonido que suena
	cp b			;8882   ; el sonido que suena, contra B
	jr nc,pide_un_sonido_1		;8883   ; no: adelante, a 0x8896: el sonido que se pide
	ld a,(0889eh)		;8885   ; el sonido que se pide
	cp 0ffh		;8888   ; es 0xFF? (el sonido que se pide)
	jr nz,pide_un_sonido_2		;888a   ; no: adelante, a 0x889A
	push hl			;888c   ; guarda HL: hace falta para otra cosa (por donde va el sonido)
	ld hl,(0889fh)		;888d   ; por donde va el sonido
	ld a,(hl)			;8890   ; lee por donde va el sonido
	pop hl			;8891   ; HL otra vez: el sonido que se pide
	cp 0ffh		;8892   ; es 0xFF?
	jr nz,pide_un_sonido_2		;8894   ; no: adelante, a 0x889A
pide_un_sonido_1:
	ld a,b			;8896
	ld (0889eh),a		;8897   ; guarda el sonido que se pide
pide_un_sonido_2:
	pop bc			;889a   ; BC otra vez, como en 0x887D
	pop af			;889b   ; A y banderas otra vez, como en 0x887C
	ret			;889c   ; fin de pide_un_sonido

; ----------------------------------------------------------------------
; DATOS sonido_en_curso: Sonido en curso
;   0x889d..0x88a2  (5 bytes)
DATA_sonido_en_curso:
	defb 000h,0ffh,09eh,088h,000h	; 889d

; ======================================================================
; CODIGO 0x88a2..0x88c4  (34 bytes)
; ======================================================================


toca_los_sonidos:		; Toca los sonidos
	ld hl,0889eh		;88a2   ; el sonido que se pide
	ld a,(hl)			;88a5   ; lee el sonido que se pide
	cp 0ffh		;88a6   ; es 0xFF?
	jr z,toca_los_sonidos_1		;88a8   ; si: adelante, a 0x88C0
	ld (hl),0ffh		;88aa   ; 0xFF, en el sonido que se pide
	ld hl,088c4h		;88ac   ; diez
	ld b,a			;88af   ; el sonido que se pide, a B
	add a,a			;88b0   ; x 2: el sonido que se pide
	add a,b			;88b1   ; el sonido que se pide + el sonido que + el sonido que se pide
	add a,l			;88b2   ; el sonido que se pide + el + el sonido + diez, byte bajo
	ld l,a			;88b3   ; el sonido que se pide + el + + diez, byte bajo, a L
	ld a,h			;88b4
	adc a,000h		;88b5   ; A + 0, con el acarreo
	ld h,a			;88b7
	ld a,(hl)			;88b8   ; lee el byte que toca
	inc hl			;88b9   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;88ba   ; E, byte bajo de la direccion leida
	inc hl			;88bb   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;88bc   ; D, byte alto de la direccion leida
	call 0b776h		;88bd
toca_los_sonidos_1:
	call 0b7c1h		;88c0
	ret			;88c3   ; fin de toca_los_sonidos

; ----------------------------------------------------------------------
; DATOS sonidos: Diez: la voz y la partitura
;   0x88c4..0x898a  (198 bytes)
DATA_sonidos:
	defb 000h,000h,000h,000h,064h,089h,000h,070h,089h,000h,00ah,089h,000h,04bh,089h,000h	; 88c4  ....d..p.....K..
	defb 0d9h,088h,000h,0fdh,088h,085h,064h,083h,001h,081h,001h,080h,005h,087h,002h,088h	; 88d4  ......d.........
	defb 024h,083h,002h,081h,008h,080h,005h,087h,003h,028h,084h,08bh,085h,032h,083h,005h	; 88e4  $........(...2..
	defb 081h,001h,080h,00fh,087h,005h,088h,028h,08bh,085h,064h,083h,001h,081h,001h,080h	; 88f4  .......(..d.....
	defb 006h,089h,000h,088h,014h,08bh,083h,001h,081h,001h,080h,005h,087h,002h,088h,038h	; 8904  ...............8
	defb 083h,001h,081h,008h,080h,005h,087h,003h,03ch,08bh,085h,064h,081h,009h,083h,001h	; 8914  ........<..d....
	defb 080h,00ch,087h,006h,088h,01eh,081h,009h,088h,014h,087h,004h,088h,028h,08bh,085h	; 8924  .............(..
	defb 064h,081h,001h,083h,001h,080h,00ah,087h,001h,019h,01ah,01bh,084h,01ch,01dh,01eh	; 8934  d...............
	defb 084h,088h,027h,084h,088h,027h,08bh,085h,064h,083h,001h,081h,001h,080h,00fh,087h	; 8944  ..'..'..d.......
	defb 003h,088h,05ah,08bh,083h,003h,081h,001h,080h,005h,087h,002h,088h,028h,084h,08bh	; 8954  ..Z..........(..
	defb 085h,064h,083h,001h,081h,001h,080h,007h,087h,003h,014h,08bh,085h,064h,081h,001h	; 8964  .d...........d..
	defb 083h,003h,080h,00bh,087h,006h,088h,028h,08bh,023h,023h,0ebh,021h,0cah,075h,001h	; 8974  .......(.##.!.u.
	defb 010h,000h,0edh,0b0h,0a7h,0c9h	; 8984

; ======================================================================
; CODIGO 0x898a..0x8a90  (262 bytes)
; ======================================================================


de_pie:		; Mira el suelo y las teclas
	ld a,(0771bh)		;898a   ; si la tienen agarrada
	or a			;898d   ; si la tienen agarrada: es cero?
	jr z,de_pie_1		;898e   ; si: adelante, a 0x899D: si la tienen agarrada
	xor a			;8990   ; A a cero, para si se pulsa arriba
	ld (0c35fh),a		;8991   ; guarda si se pulsa arriba
	ld (0c360h),a		;8994   ; guarda si se pulsa abajo
	ld (0c363h),a		;8997   ; guarda si se pulsa disparo
	ld (0771bh),a		;899a   ; guarda si la tienen agarrada
de_pie_1:
	xor a			;899d   ; A a cero, para si la tienen agarrada
	ld (0771bh),a		;899e   ; guarda si la tienen agarrada
	ld de,(075cah)		;89a1   ; la columna de Lorna
	ld bc,00602h		;89a5
	ld a,(075cfh)		;89a8   ; la figura de Lorna
	cp 007h		;89ab   ; la figura de Lorna: 7?
	jr z,de_pie_2		;89ad   ; si: adelante, a 0x89B3: mira si le dan aqui
	cp 008h		;89af   ; la figura de Lorna: 8?
	jr nz,de_pie_3		;89b1   ; no: adelante, a 0x89B9: mira si le dan aqui
de_pie_2:
	ld a,d			;89b3   ; la columna de Lorna, byte alto, a A
	add a,018h		;89b4   ; la columna de Lorna, byte alto + 0x18
	ld d,a			;89b6   ; la columna de Lorna, byte alto, a D
	ld b,003h		;89b7
de_pie_3:
	call mira_si_le_dan_aqui		;89b9   ; mira si le dan aqui
	jp z,le_dan		;89bc   ; si: se echa atras y pierde energia
	ld de,(075cah)		;89bf   ; la columna de Lorna
	ld a,e			;89c3   ; la columna de Lorna, byte bajo, a A
	and 001h		;89c4   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,de_pie_4		;89c6   ; no: adelante, a 0x89DE: si mira a la izquierda
	inc e			;89c8   ; la columna de Lorna, byte bajo + 1
	inc e			;89c9   ; la columna de Lorna, byte bajo + 1
	ld a,d			;89ca   ; la columna de Lorna, byte alto, a A
	add a,030h		;89cb   ; la columna de Lorna, byte alto + 0x30
	ld d,a			;89cd   ; la columna de Lorna, byte alto, a D
	ld bc,00102h		;89ce
	ld a,(075cch)		;89d1   ; la pantalla de Lorna
	push hl			;89d4   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;89d5   ; lo menor de lo que haya
	pop hl			;89d8   ; HL otra vez: si mira a la izquierda
	cp 004h		;89d9   ; 4?
	jp nz,empieza_a_caer		;89db   ; no: empieza a caer
de_pie_4:
	ld a,(075cdh)		;89de   ; si mira a la izquierda
	ld c,a			;89e1   ; si mira a la izquierda, a C
	ld a,(0c363h)		;89e2   ; si se pulsa disparo
	ld b,a			;89e5   ; si se pulsa disparo, a B
	ld a,(0c361h)		;89e6   ; si se pulsa izquierda
	and b			;89e9   ; si se pulsa izquierda, solo lo comun con si se pulsa disparo
	and c			;89ea   ; si se pulsa izquierda, solo lo comun con si mira a la izquierda
	jp nz,empieza_a_dar_golpes_seguidos		;89eb   ; no: empieza a dar golpes seguidos
	ld a,c			;89ee   ; si mira a la izquierda, a A
	xor 001h		;89ef   ; si mira a la izquierda, con los bits de 1 del reves
	ld c,a			;89f1   ; si mira a la izquierda, a C
	ld a,(0c362h)		;89f2   ; si se pulsa derecha
	and b			;89f5   ; si se pulsa derecha, solo lo comun con si se pulsa disparo
	and c			;89f6   ; si se pulsa derecha, solo lo comun con si mira a la izquierda
	jp nz,empieza_a_dar_golpes_seguidos		;89f7   ; no: empieza a dar golpes seguidos
	ld a,(0c35fh)		;89fa   ; si se pulsa arriba
	and b			;89fd   ; si se pulsa arriba, solo lo comun con si se pulsa disparo
	jp nz,empieza_una_voltereta		;89fe   ; no: empieza una voltereta
	ld a,(0c360h)		;8a01   ; si se pulsa abajo
	and b			;8a04   ; si se pulsa abajo, solo lo comun con si se pulsa disparo
	jp nz,empieza_a_disparar		;8a05   ; no: gasta una bala
	ld a,(0c360h)		;8a08   ; si se pulsa abajo
	or a			;8a0b   ; si se pulsa abajo: es cero?
	jr z,mira_si_salta		;8a0c   ; si: mira si salta
	xor a			;8a0e   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8a0f   ; guarda si se pulsa derecha
	ld (0c361h),a		;8a12   ; guarda si se pulsa izquierda
	ld de,00007h		;8a15   ; 7: para sumarlo
	add hl,de			;8a18   ; HL + 7: para sumarlo
	ld a,(hl)			;8a19   ; lee el byte que toca
	cp 008h		;8a1a   ; 7: para sumarlo: 8?
	scf			;8a1c   ; acarreo: de_pie dice que no
	ret z			;8a1d   ; sale de de_pie si es cero
	cp 007h		;8a1e   ; 7: para sumarlo: 7?
	ld a,007h		;8a20   ; 7, para guardarlo donde apunta HL
	jr nz,de_pie_5		;8a22   ; no: adelante, a 0x8A26
	ld a,008h		;8a24   ; 8, para guardarlo donde apunta HL
de_pie_5:
	ld (hl),a			;8a26   ; lo guarda donde apunta HL
	scf			;8a27   ; acarreo: de_pie dice que no
	ret			;8a28   ; sale con acarreo de de_pie
mira_si_salta:		; Mira si salta
	ld a,(0c35fh)		;8a29   ; si se pulsa arriba
	or a			;8a2c   ; si se pulsa arriba: es cero?
	jp z,anda_a_la_derecha		;8a2d   ; si: anda a la derecha
	ld de,0775bh		;8a30
	ld (07759h),de		;8a33   ; guarda por donde va el salto
	ld bc,00009h		;8a37   ; 9: para sumarlo
	add hl,bc			;8a3a   ; HL + 9: para sumarlo
	ld a,024h		;8a3b   ; 0x24, para guardarlo donde apunta HL
	ld (hl),a			;8a3d   ; lo guarda donde apunta HL
	dec hl			;8a3e   ; HL, al byte de antes de 9: para sumarlo
	ld (hl),a			;8a3f   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8a40   ; de la lista de su animacion
	dec hl			;8a43   ; HL, al byte de antes
	ld (hl),a			;8a44   ; lo guarda donde apunta HL: de la lista de su animacion
	ld bc,00007h		;8a45   ; 7: para restarlo
	and a			;8a48   ; quita el acarreo antes de restar
	sbc hl,bc		;8a49   ; HL - 7: para restarlo
	ld de,(075cah)		;8a4b   ; la columna de Lorna
	push hl			;8a4f   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	push de			;8a50   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	dec e			;8a51   ; la columna de Lorna, byte bajo - 1
	ld bc,00501h		;8a52
	ld a,(075cch)		;8a55   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8a58   ; lo menor de lo que haya
	pop de			;8a5b   ; DE otra vez: si se pulsa izquierda
	cp 004h		;8a5c   ; 4?
	jr nz,mira_si_salta_1		;8a5e   ; no: adelante, a 0x8A64: la pantalla de Lorna
	xor a			;8a60   ; A a cero, para si se pulsa izquierda
	ld (0c361h),a		;8a61   ; guarda si se pulsa izquierda
mira_si_salta_1:
	ld a,e			;8a64
	add a,005h		;8a65   ; A + 5
	ld e,a			;8a67
	ld bc,00501h		;8a68
	ld a,(075cch)		;8a6b   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8a6e   ; lo menor de lo que haya
	cp 004h		;8a71   ; 4?
	jr z,mira_si_salta_2		;8a73   ; si: adelante, a 0x8A75: si se pulsa derecha
mira_si_salta_2:
	xor a			;8a75   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8a76   ; guarda si se pulsa derecha
	pop hl			;8a79   ; HL otra vez: si mira a la izquierda
	ld a,(075cdh)		;8a7a   ; si mira a la izquierda
	or a			;8a7d   ; si mira a la izquierda: es cero?
	ld de,08db0h		;8a7e   ; la rutina: salta a la derecha
	jr z,mira_si_salta_3		;8a81   ; si: adelante, a 0x8A86
	ld de,08e00h		;8a83   ; la rutina: salta a la izquierda
mira_si_salta_3:
	ld (08a91h),de		;8a86
	ld (hl),e			;8a8a   ; guarda salta a la izquierda, byte bajo
	inc hl			;8a8b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8a8c   ; guarda salta a la izquierda, byte alto
	dec hl			;8a8d   ; HL, al byte de antes
	scf			;8a8e   ; acarreo: mira_si_salta dice que no
	ret			;8a8f   ; sale con acarreo de mira_si_salta

; ----------------------------------------------------------------------
; DATOS suelto_8A90: 3 bytes que nadie usa
;   0x8a90..0x8a93  (3 bytes)
DATA_suelto_8A90:
	defb 0c3h,03fh,000h	; 8a90

; ======================================================================
; CODIGO 0x8a93..0x90b9  (1574 bytes)
; ======================================================================


anda_a_la_derecha:		; Anda a la derecha
	ld a,(0c362h)		;8a93   ; si se pulsa derecha
	or a			;8a96   ; si se pulsa derecha: es cero?
	jp z,anda_a_la_izquierda		;8a97   ; si: anda a la izquierda
	ld a,(075cdh)		;8a9a   ; si mira a la izquierda
	or a			;8a9d   ; si mira a la izquierda: es cero?
	jp nz,se_da_la_vuelta		;8a9e   ; no: se da la vuelta
	inc hl			;8aa1   ; HL al byte siguiente, para la proxima
	inc hl			;8aa2   ; HL al byte siguiente, para la proxima
	ld a,(075cah)		;8aa3   ; la columna de Lorna
	and 001h		;8aa6   ; la columna de Lorna: solo los bits de 1
	jr nz,anda_a_la_derecha_1		;8aa8   ; no: adelante, a 0x8ABF: de la lista de su animacion
	push hl			;8aaa   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld a,(hl)			;8aab   ; lee el byte que toca
	add a,004h		;8aac   ; A + 4
	ld e,a			;8aae
	inc hl			;8aaf   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8ab0
	ld bc,00602h		;8ab1
	ld a,(075cch)		;8ab4   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8ab7   ; lo menor de lo que haya
	pop hl			;8aba   ; HL otra vez, como en 0x8AAA
	cp 004h		;8abb   ; 4?
	jr z,anda_a_la_derecha_2		;8abd   ; si: adelante, a 0x8AC0: de la lista de su animacion
anda_a_la_derecha_1:
	inc (hl)			;8abf
anda_a_la_derecha_2:
	ld bc,00006h		;8ac0   ; 6: para sumarlo
	add hl,bc			;8ac3   ; HL + 6: para sumarlo
	call siguiente_dibujo		;8ac4   ; de la lista de su animacion
	dec hl			;8ac7   ; HL, al byte de antes
	ld (hl),a			;8ac8   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8ac9   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8aca   ; sale de anda_a_la_derecha si hay acarreo
	ld a,006h		;8acb
	call pide_un_sonido		;8acd   ; si no suena otro de mas prisa
	scf			;8ad0   ; acarreo: anda_a_la_derecha dice que no
	ret			;8ad1   ; sale con acarreo de anda_a_la_derecha
anda_a_la_izquierda:		; Anda a la izquierda
	ld a,(0c361h)		;8ad2   ; si se pulsa izquierda
	or a			;8ad5   ; si se pulsa izquierda: es cero?
	jp z,mira_si_golpea		;8ad6   ; si: mira si golpea
	ld a,(075cdh)		;8ad9   ; si mira a la izquierda
	or a			;8adc   ; si mira a la izquierda: es cero?
	jp z,se_da_la_vuelta		;8add   ; si: se da la vuelta
	inc hl			;8ae0   ; HL al byte siguiente, para la proxima
	inc hl			;8ae1   ; HL al byte siguiente, para la proxima
	ld a,(075cah)		;8ae2   ; la columna de Lorna
	and 001h		;8ae5   ; la columna de Lorna: solo los bits de 1
	jr nz,anda_a_la_izquierda_1		;8ae7   ; no: adelante, a 0x8AFB: de la lista de su animacion
	push hl			;8ae9   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld e,(hl)			;8aea   ; E, byte bajo: la pantalla de Lorna
	inc hl			;8aeb   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8aec   ; D, byte alto: la pantalla de Lorna
	ld bc,00602h		;8aed
	ld a,(075cch)		;8af0   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8af3   ; lo menor de lo que haya
	pop hl			;8af6   ; HL otra vez, como en 0x8AE9
	cp 004h		;8af7   ; 4?
	jr z,anda_a_la_izquierda_2		;8af9   ; si: adelante, a 0x8AFC: de la lista de su animacion
anda_a_la_izquierda_1:
	dec (hl)			;8afb
anda_a_la_izquierda_2:
	ld bc,00006h		;8afc   ; 6: para sumarlo
	add hl,bc			;8aff   ; HL + 6: para sumarlo
	call siguiente_dibujo		;8b00   ; de la lista de su animacion
	dec hl			;8b03   ; HL, al byte de antes
	ld (hl),a			;8b04   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8b05   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8b06   ; sale de anda_a_la_izquierda si hay acarreo
	ld a,006h		;8b07
	call pide_un_sonido		;8b09   ; si no suena otro de mas prisa
	scf			;8b0c   ; acarreo: anda_a_la_izquierda dice que no
	ret			;8b0d   ; sale con acarreo de anda_a_la_izquierda
mira_si_golpea:		; Mira si golpea
	ld a,(0c363h)		;8b0e   ; si se pulsa disparo
	or a			;8b11   ; si se pulsa disparo: es cero?
	jp nz,empieza_un_golpe		;8b12   ; no: empieza un golpe
vuelve_a_estar_de_pie:		; Vuelve a estar de pie
	ld de,0898ah		;8b15   ; la rutina: mira el suelo y las teclas
	ld (hl),e			;8b18   ; guarda mira el suelo y las teclas, byte bajo
	inc hl			;8b19   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8b1a   ; guarda mira el suelo y las teclas, byte alto
	ld bc,00008h		;8b1b   ; 8: para sumarlo
	add hl,bc			;8b1e   ; HL + 8: para sumarlo
	ld a,001h		;8b1f   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;8b21   ; lo guarda donde apunta HL
	dec hl			;8b22   ; HL, al byte de antes de 8: para sumarlo
	dec a			;8b23   ; 1, para guardarlo donde apunta HL - 1
	ld (hl),a			;8b24   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8b25   ; de la lista de su animacion
	dec hl			;8b28   ; HL, al byte de antes
	ld (hl),a			;8b29   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;8b2a   ; acarreo: vuelve_a_estar_de_pie dice que no
	ret			;8b2b   ; sale con acarreo de vuelve_a_estar_de_pie
muere:		; Con su animacion
	ld de,0000ah		;8b2c   ; 10: para sumarlo
	add hl,de			;8b2f   ; HL + 10: para sumarlo
	ld (hl),000h		;8b30   ; 0, en 10: para sumarlo
	sbc hl,de		;8b32   ; 10: para sumarlo - 10: para sumarlo
	ld de,muerta		;8b34   ; la rutina: una vida menos, y sigue una pantalla antes
	call enemigo_que_explota		;8b37   ; enemigo que explota
	and a			;8b3a   ; sale sin acarreo, y con Z si A es cero
	ret			;8b3b   ; sale con Z si A es cero, y sin acarreo de muere
muerta:		; Una vida menos, y sigue una pantalla antes
	push hl			;8b3c   ; guarda HL mientras llama a cortina_que_se_cierra
	call cortina_que_se_cierra		;8b3d   ; cortina que se cierra
	pop hl			;8b40   ; HL otra vez: las vidas
	ld a,(0c306h)		;8b41   ; las vidas
	sub 001h		;8b44   ; las vidas - 1
	adc a,000h		;8b46   ; las vidas + 0, con el acarreo
	ld (0c306h),a		;8b48   ; guarda las vidas
	jr nz,muerta_1		;8b4b   ; no: adelante, a 0x8B52: Y trae las dos pantallas
	ld a,(0c301h)		;8b4d   ; si las vidas son infinitas
	or a			;8b50   ; si las vidas son infinitas: es cero?
	ret z			;8b51   ; sale de muerta si es cero: si las vidas son infinitas
muerta_1:
	call coloca_a_lorna		;8b52   ; Y trae las dos pantallas
	ld a,03fh		;8b55   ; 0x3F, para la energia
	ld (0c302h),a		;8b57   ; guarda la energia
	call cortina_que_se_abre		;8b5a   ; cortina que se abre
	scf			;8b5d   ; acarreo: muerta dice que no
	ret			;8b5e   ; sale con acarreo de muerta
coloca_a_lorna:		; Y trae las dos pantallas
	ld de,vuelve_a_estar_de_pie		;8b5f   ; la rutina: vuelve a estar de pie
	ld (hl),e			;8b62   ; guarda vuelve a estar de pie, byte bajo
	inc hl			;8b63   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8b64   ; guarda vuelve a estar de pie, byte alto
	ld bc,00007h		;8b65   ; 7: para sumarlo
	add hl,bc			;8b68   ; HL + 7: para sumarlo
	ld a,001h		;8b69   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;8b6b   ; lo guarda donde apunta HL
	inc hl			;8b6c   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8b6d   ; lo guarda donde apunta HL
	ld hl,00000h		;8b6e
	xor a			;8b71   ; A a cero, para la columna de Lorna
	ld (075cah),a		;8b72   ; guarda la columna de Lorna
	ld (07727h),a		;8b75   ; guarda la columna de la camara
	ld (07729h),hl		;8b78   ; guarda donde empieza la ventana en el bufer
	ld (0772bh),hl		;8b7b   ; guarda donde empieza la ventana en las letras
	ld (0772fh),hl		;8b7e   ; guarda donde empieza el fondo
	ld a,(075cch)		;8b81   ; la pantalla de Lorna
	sub 001h		;8b84   ; la pantalla de Lorna - 1
	adc a,000h		;8b86   ; la pantalla de Lorna + 0, con el acarreo
	ld (07728h),a		;8b88   ; guarda la pantalla de la camara
	ld (075cch),a		;8b8b   ; guarda la pantalla de Lorna
	call quita_los_de_una_pantalla		;8b8e   ; quita los de una pantalla
	ld a,(07728h)		;8b91   ; la pantalla de la camara
	inc a			;8b94   ; la pantalla de la camara + 1
	call quita_los_de_una_pantalla		;8b95   ; quita los de una pantalla
	call mueve_la_camara		;8b98   ; Y si hace falta trae la pantalla siguiente
	ld a,000h		;8b9b   ; 0, para cuantas fichas de enemigos hay
	ld (074feh),a		;8b9d   ; guarda cuantas fichas de enemigos hay
	ld hl,07611h		;8ba0
	ld b,005h		;8ba3   ; 5 vueltas
coloca_a_lorna_1:
	ld de,09635h		;8ba5   ; la rutina: busca cual toca y le pone su rutina
	ld (hl),e			;8ba8   ; guarda busca cual toca y le pone su rutina, byte bajo
	inc hl			;8ba9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8baa   ; guarda busca cual toca y le pone su rutina, byte alto
	ld de,00011h		;8bab   ; 17: para sumarlo
	add hl,de			;8bae   ; HL + 17: para sumarlo
	djnz coloca_a_lorna_1		;8baf   ; repite desde 0x8BA5, 5 vueltas: la rutina
	ld hl,077e0h		;8bb1   ; la lista de enemigos
	ld de,077e1h		;8bb4
	ld (hl),b			;8bb7   ; guarda B en la lista de enemigos
	ld bc,0001bh		;8bb8   ; 27 bytes
	ldir		;8bbb   ; copia la lista de enemigos
	ld a,(07728h)		;8bbd   ; la pantalla de la camara
	call monta_una_pantalla		;8bc0   ; veinticuatro piezas, y que se puede pisar
	ld a,(07728h)		;8bc3   ; la pantalla de la camara
	call monta_el_fondo		;8bc6   ; A la mitad de velocidad que lo de delante
	ld a,(07728h)		;8bc9   ; la pantalla de la camara
	call trae_los_de_una_pantalla		;8bcc   ; sus enemigos
	ld a,(07728h)		;8bcf   ; la pantalla de la camara
	inc a			;8bd2   ; la pantalla de la camara + 1
	call monta_una_pantalla		;8bd3   ; veinticuatro piezas, y que se puede pisar
	ld a,(07728h)		;8bd6   ; la pantalla de la camara
	inc a			;8bd9   ; la pantalla de la camara + 1
	call monta_el_fondo		;8bda   ; A la mitad de velocidad que lo de delante
	ld a,(07728h)		;8bdd   ; la pantalla de la camara
	inc a			;8be0   ; la pantalla de la camara + 1
	call trae_los_de_una_pantalla		;8be1   ; sus enemigos
	call pinta_lo_que_se_ve		;8be4   ; el fondo y lo de delante
	ld a,(07718h)		;8be7   ; la altura del suelo
	sub 030h		;8bea   ; la altura del suelo - 0x30
	ld d,a			;8bec   ; la altura del suelo, a D
	ld e,000h		;8bed
	ld (075cah),de		;8bef   ; guarda la columna de Lorna
	xor a			;8bf3   ; A a cero, para si mira a la izquierda
	ld (075cdh),a		;8bf4   ; guarda si mira a la izquierda
	ld b,006h		;8bf7   ; 6 vueltas
coloca_a_lorna_2:
	push bc			;8bf9   ; guarda BC mientras llama a mueve_la_camara
	call mueve_la_camara		;8bfa   ; Y si hace falta trae la pantalla siguiente
	pop bc			;8bfd   ; BC otra vez: borra las marcas
	djnz coloca_a_lorna_2		;8bfe   ; repite desde 0x8BF9, 6 vueltas: Y si hace falta trae la pantalla
	call borra_las_marcas		;8c00   ; borra las marcas
	call lee_las_teclas		;8c03   ; Y si se aprietan dos contrarias, ninguna
	scf			;8c06   ; acarreo: coloca_a_lorna dice que no
	ret			;8c07   ; sale con acarreo de coloca_a_lorna
se_da_la_vuelta:		; Se da la vuelta
	xor a			;8c08   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8c09   ; guarda si se pulsa derecha
	ld (0c361h),a		;8c0c   ; guarda si se pulsa izquierda
	ld de,media_vuelta		;8c0f   ; la rutina: media vuelta
	ld (hl),e			;8c12   ; guarda media vuelta, byte bajo
	inc hl			;8c13   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8c14   ; guarda media vuelta, byte alto
	ld bc,00008h		;8c15   ; 8: para sumarlo
	add hl,bc			;8c18   ; HL + 8: para sumarlo
	ld (hl),006h		;8c19   ; 6, en 8: para sumarlo
	dec hl			;8c1b   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),008h		;8c1c   ; 8, en 8: para sumarlo
	call siguiente_dibujo		;8c1e   ; de la lista de su animacion
	dec hl			;8c21   ; HL, al byte de antes
	ld (hl),a			;8c22   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;8c23   ; acarreo: se_da_la_vuelta dice que no
	ret			;8c24   ; sale con acarreo de se_da_la_vuelta
media_vuelta:		; Media vuelta
	xor a			;8c25   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8c26   ; guarda si se pulsa derecha
	ld (0c361h),a		;8c29   ; guarda si se pulsa izquierda
	ld de,00008h		;8c2c   ; 8: para sumarlo
	add hl,de			;8c2f   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8c30   ; de la lista de su animacion
	dec hl			;8c33   ; HL, al byte de antes
	ld (hl),a			;8c34   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8c35   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8c36   ; sale de media_vuelta si hay acarreo
	dec hl			;8c37   ; HL, al byte de antes
	dec hl			;8c38   ; HL, al byte de antes
	ld a,(hl)			;8c39   ; lee el byte que toca
	xor 001h		;8c3a   ; A, con los bits de 1 del reves
	ld (hl),a			;8c3c   ; lo guarda donde apunta HL
	ld de,00005h		;8c3d   ; 5: para restarlo
	sbc hl,de		;8c40   ; HL - 5: para restarlo
	ld de,acaba_la_vuelta		;8c42   ; la rutina: acaba la vuelta
	ld (hl),e			;8c45   ; guarda acaba la vuelta, byte bajo
	inc hl			;8c46   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8c47   ; guarda acaba la vuelta, byte alto
	scf			;8c48   ; acarreo: media_vuelta dice que no
	ret			;8c49   ; sale con acarreo de media_vuelta
acaba_la_vuelta:		; Acaba la vuelta
	xor a			;8c4a   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8c4b   ; guarda si se pulsa derecha
	ld (0c361h),a		;8c4e   ; guarda si se pulsa izquierda
	ld de,00008h		;8c51   ; 8: para sumarlo
	add hl,de			;8c54   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8c55   ; de la lista de su animacion
	dec hl			;8c58   ; HL, al byte de antes
	ld (hl),a			;8c59   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8c5a   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8c5b   ; sale de acaba_la_vuelta si hay acarreo
	ld de,00007h		;8c5c   ; 7: para restarlo
	sbc hl,de		;8c5f   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;8c61   ; vuelve a estar de pie
empieza_a_disparar:		; Gasta una bala
	ld a,(0c304h)		;8c64   ; los disparos que quedan
	or a			;8c67   ; los disparos que quedan: es cero?
	jp z,vuelve_a_estar_de_pie		;8c68   ; si: vuelve a estar de pie
	dec a			;8c6b   ; los disparos que quedan - 1
	ld (0c304h),a		;8c6c   ; guarda los disparos que quedan
	ld a,005h		;8c6f
	call pide_un_sonido		;8c71   ; si no suena otro de mas prisa
	ld de,dispara		;8c74   ; la rutina: dispara
	ld (hl),e			;8c77   ; guarda dispara, byte bajo
	inc hl			;8c78   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8c79   ; guarda dispara, byte alto
	ld bc,00008h		;8c7a   ; 8: para sumarlo
	add hl,bc			;8c7d   ; HL + 8: para sumarlo
	ld a,00bh		;8c7e   ; 0x0B, para guardarlo donde apunta HL
	ld (hl),a			;8c80   ; lo guarda donde apunta HL
	dec hl			;8c81   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8c82   ; lo guarda donde apunta HL
	sbc hl,bc		;8c83   ; 8: para sumarlo - 8: para sumarlo
dispara:		; Dispara
	call mira_si_le_dan		;8c85   ; de pie
	jp z,le_dan		;8c88   ; si: se echa atras y pierde energia
	ld de,00008h		;8c8b   ; 8: para sumarlo
	add hl,de			;8c8e   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8c8f   ; de la lista de su animacion
	dec hl			;8c92   ; HL, al byte de antes
	ld (hl),a			;8c93   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8c94   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8c95   ; sale de dispara si hay acarreo
	ld de,00007h		;8c96   ; 7: para restarlo
	and a			;8c99   ; quita el acarreo antes de restar
	sbc hl,de		;8c9a   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;8c9c   ; vuelve a estar de pie
empieza_un_golpe:		; Empieza un golpe
	ld a,004h		;8c9f
	call pide_un_sonido		;8ca1   ; si no suena otro de mas prisa
	ld de,da_un_golpe		;8ca4   ; la rutina: da un golpe
	ld (hl),e			;8ca7   ; guarda da un golpe, byte bajo
	inc hl			;8ca8   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8ca9   ; guarda da un golpe, byte alto
	ld bc,00008h		;8caa   ; 8: para sumarlo
	add hl,bc			;8cad   ; HL + 8: para sumarlo
	ld a,010h		;8cae   ; 0x10, para guardarlo donde apunta HL
	ld (hl),a			;8cb0   ; lo guarda donde apunta HL
	dec hl			;8cb1   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8cb2   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8cb3   ; de la lista de su animacion
	dec hl			;8cb6   ; HL, al byte de antes
	ld (hl),a			;8cb7   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;8cb8   ; acarreo: empieza_un_golpe dice que no
	ret			;8cb9   ; sale con acarreo de empieza_un_golpe
da_un_golpe:		; Da un golpe
	call mira_si_le_dan		;8cba   ; de pie
	jp z,le_dan		;8cbd   ; si: se echa atras y pierde energia
	ld de,00008h		;8cc0   ; 8: para sumarlo
	add hl,de			;8cc3   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8cc4   ; de la lista de su animacion
	dec hl			;8cc7   ; HL, al byte de antes
	ld (hl),a			;8cc8   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8cc9   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8cca   ; sale de da_un_golpe si hay acarreo
	ld de,00007h		;8ccb   ; 7: para restarlo
	sbc hl,de		;8cce   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;8cd0   ; vuelve a estar de pie
empieza_a_dar_golpes_seguidos:		; Empieza a dar golpes seguidos
	xor a			;8cd3   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8cd4   ; guarda si se pulsa derecha
	ld (0c361h),a		;8cd7   ; guarda si se pulsa izquierda
	ld de,da_golpes_seguidos		;8cda   ; la rutina: da golpes seguidos
	ld (hl),e			;8cdd   ; guarda da golpes seguidos, byte bajo
	inc hl			;8cde   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8cdf   ; guarda da golpes seguidos, byte alto
	ld bc,00008h		;8ce0   ; 8: para sumarlo
	add hl,bc			;8ce3   ; HL + 8: para sumarlo
	ld a,016h		;8ce4   ; 0x16, para guardarlo donde apunta HL
	ld (hl),a			;8ce6   ; lo guarda donde apunta HL
	dec hl			;8ce7   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8ce8   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8ce9   ; de la lista de su animacion
	dec hl			;8cec   ; HL, al byte de antes
	ld (hl),a			;8ced   ; lo guarda donde apunta HL: de la lista de su animacion
	scf			;8cee   ; acarreo: empieza_a_dar_golpes_seguidos dice que no
	ret			;8cef   ; sale con acarreo de empieza_a_dar_golpes_seguidos
da_golpes_seguidos:		; Da golpes seguidos
	xor a			;8cf0   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8cf1   ; guarda si se pulsa derecha
	ld (0c361h),a		;8cf4   ; guarda si se pulsa izquierda
	call mira_si_le_dan		;8cf7   ; de pie
	jp z,le_dan		;8cfa   ; si: se echa atras y pierde energia
	ld de,00008h		;8cfd   ; 8: para sumarlo
	add hl,de			;8d00   ; HL + 8: para sumarlo
	call siguiente_dibujo		;8d01   ; de la lista de su animacion
	dec hl			;8d04   ; HL, al byte de antes
	ld (hl),a			;8d05   ; lo guarda donde apunta HL: de la lista de su animacion
	jr c,da_golpes_seguidos_1		;8d06   ; si: adelante, a 0x8D1A
	cp 00ch		;8d08   ; 0x0C?
	scf			;8d0a   ; acarreo: da_golpes_seguidos dice que no
	ret nz			;8d0b   ; sale de da_golpes_seguidos si no es cero
	ld a,(07ec4h)		;8d0c   ; la cuenta de cuadros
	and 001h		;8d0f   ; la cuenta de cuadros: solo los bits de 1
	scf			;8d11   ; acarreo: da_golpes_seguidos dice que no
	ret nz			;8d12   ; sale de da_golpes_seguidos si no es cero
	ld a,004h		;8d13
	call pide_un_sonido		;8d15   ; si no suena otro de mas prisa
	scf			;8d18   ; acarreo: da_golpes_seguidos dice que no
	ret			;8d19   ; sale con acarreo de da_golpes_seguidos
da_golpes_seguidos_1:
	ld de,00007h		;8d1a   ; 7: para restarlo
	and a			;8d1d   ; quita el acarreo antes de restar
	sbc hl,de		;8d1e   ; HL - 7: para restarlo
	jp vuelve_a_estar_de_pie		;8d20   ; vuelve a estar de pie
empieza_una_voltereta:		; Empieza una voltereta
	ld de,patada_en_voltereta		;8d23   ; la rutina: patada en voltereta
	ld (hl),e			;8d26   ; guarda patada en voltereta, byte bajo
	inc hl			;8d27   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8d28   ; guarda patada en voltereta, byte alto
	ld bc,00008h		;8d29   ; 8: para sumarlo
	add hl,bc			;8d2c   ; HL + 8: para sumarlo
	ld a,01eh		;8d2d   ; 0x1E, para guardarlo donde apunta HL
	ld (hl),a			;8d2f   ; lo guarda donde apunta HL
	dec hl			;8d30   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;8d31   ; lo guarda donde apunta HL
	sbc hl,bc		;8d32   ; 8: para sumarlo - 8: para sumarlo
patada_en_voltereta:		; Patada en voltereta
	ld de,(075cah)		;8d34   ; la columna de Lorna
	ld a,e			;8d38   ; la columna de Lorna, byte bajo, a A
	and 001h		;8d39   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,patada_en_voltereta_1		;8d3b   ; no: adelante, a 0x8D53: de pie
	inc e			;8d3d   ; la columna de Lorna, byte bajo + 1
	inc e			;8d3e   ; la columna de Lorna, byte bajo + 1
	ld a,d			;8d3f   ; la columna de Lorna, byte alto, a A
	add a,030h		;8d40   ; la columna de Lorna, byte alto + 0x30
	ld d,a			;8d42   ; la columna de Lorna, byte alto, a D
	ld bc,00102h		;8d43
	ld a,(075cch)		;8d46   ; la pantalla de Lorna
	push hl			;8d49   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;8d4a   ; lo menor de lo que haya
	pop hl			;8d4d   ; HL otra vez: de pie
	cp 004h		;8d4e   ; 4?
	jp nz,empieza_a_caer		;8d50   ; no: empieza a caer
patada_en_voltereta_1:
	call mira_si_le_dan		;8d53   ; de pie
	jp z,le_dan		;8d56   ; si: se echa atras y pierde energia
	xor a			;8d59   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8d5a   ; guarda si se pulsa derecha
	inc a			;8d5d
	ld (0c361h),a		;8d5e   ; guarda si se pulsa izquierda
	ld de,(075cah)		;8d61   ; la columna de Lorna
	ld a,(075cdh)		;8d65   ; si mira a la izquierda
	neg		;8d68   ; si mira a la izquierda, con el signo cambiado
	jr nz,patada_en_voltereta_2		;8d6a   ; no: adelante, a 0x8D7A
	xor a			;8d6c   ; A a cero, para si se pulsa izquierda
	ld (0c361h),a		;8d6d   ; guarda si se pulsa izquierda
	inc a			;8d70
	ld (0c362h),a		;8d71   ; guarda si se pulsa derecha
	ld a,e			;8d74   ; la columna de Lorna, byte bajo, a A
	add a,004h		;8d75   ; la columna de Lorna, byte bajo + 4
	ld e,a			;8d77   ; la columna de Lorna, byte bajo, a E
	ld a,001h		;8d78
patada_en_voltereta_2:
	ex af,af'			;8d7a   ; guarda A en el otro juego
	ld a,e			;8d7b   ; la columna de Lorna, byte bajo, a A
	and 001h		;8d7c   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,patada_en_voltereta_3		;8d7e   ; no: adelante, a 0x8D8F
	push hl			;8d80   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	ld bc,00602h		;8d81
	ld a,(075cch)		;8d84   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8d87   ; lo menor de lo que haya
	pop hl			;8d8a   ; HL otra vez, como en 0x8D80
	cp 004h		;8d8b   ; 4?
	jr z,patada_en_voltereta_4		;8d8d   ; si: adelante, a 0x8DA4: vuelve a estar de pie
patada_en_voltereta_3:
	ex af,af'			;8d8f   ; recupera el A guardado
	inc hl			;8d90   ; HL al byte siguiente, para la proxima
	inc hl			;8d91   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;8d92
	ld (hl),a			;8d93   ; lo guarda donde apunta HL
	ld de,00006h		;8d94   ; 6: para sumarlo
	add hl,de			;8d97   ; HL + 6: para sumarlo
	call siguiente_dibujo		;8d98   ; de la lista de su animacion
	dec hl			;8d9b   ; HL, al byte de antes
	ld (hl),a			;8d9c   ; lo guarda donde apunta HL: de la lista de su animacion
	ccf			;8d9d   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;8d9e   ; sale de patada_en_voltereta si hay acarreo
	ld de,00007h		;8d9f   ; 7: para restarlo
	sbc hl,de		;8da2   ; HL - 7: para restarlo
patada_en_voltereta_4:
	call vuelve_a_estar_de_pie		;8da4   ; vuelve a estar de pie
	ld a,006h		;8da7
	call pide_un_sonido		;8da9   ; si no suena otro de mas prisa
	ld (hl),007h		;8dac
	scf			;8dae   ; acarreo: patada_en_voltereta dice que no
	ret			;8daf   ; sale con acarreo de patada_en_voltereta
salta_a_la_derecha:		; Salta a la derecha
	ld a,(075cdh)		;8db0   ; si mira a la izquierda
	or a			;8db3   ; si mira a la izquierda: es cero?
	jr z,salta_a_la_derecha_1		;8db4   ; si: adelante, a 0x8DBB: si se pulsa derecha
	xor a			;8db6   ; A a cero, para si mira a la izquierda
	ld (075cdh),a		;8db7   ; guarda si mira a la izquierda
	ret			;8dba   ; fin de salta_a_la_derecha
salta_a_la_derecha_1:
	xor a			;8dbb   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8dbc   ; guarda si se pulsa derecha
	ld (0c361h),a		;8dbf   ; guarda si se pulsa izquierda
	call mira_si_le_dan		;8dc2   ; de pie
	jp z,le_dan		;8dc5   ; si: se echa atras y pierde energia
	ld de,(075cah)		;8dc8   ; la columna de Lorna
	ld a,e			;8dcc   ; la columna de Lorna, byte bajo, a A
	and 001h		;8dcd   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,salta_a_la_derecha_2		;8dcf   ; no: adelante, a 0x8DEC: si se pulsa derecha
	ld a,e			;8dd1   ; la columna de Lorna, byte bajo, a A
	add a,005h		;8dd2   ; la columna de Lorna, byte bajo + 5
	ld e,a			;8dd4   ; la columna de Lorna, byte bajo, a E
	ld bc,(07759h)		;8dd5   ; por donde va el salto
	ld a,(bc)			;8dd9
	add a,d			;8dda   ; la columna de Lorna, byte bajo + D
	ld d,a			;8ddb
	ld bc,00602h		;8ddc
	ld a,(075cch)		;8ddf   ; la pantalla de Lorna
	push hl			;8de2   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;8de3   ; lo menor de lo que haya
	pop hl			;8de6   ; HL otra vez: si se pulsa derecha
	cp 004h		;8de7   ; 4?
	jp z,empieza_a_caer		;8de9   ; si: empieza a caer
salta_a_la_derecha_2:
	ld a,001h		;8dec   ; 1, para si se pulsa derecha
	ld (0c362h),a		;8dee   ; guarda si se pulsa derecha
	call paso_del_salto		;8df1   ; de una lista
	inc hl			;8df4   ; HL al byte siguiente, para la proxima
	inc hl			;8df5   ; HL al byte siguiente, para la proxima
	inc (hl)			;8df6
	dec hl			;8df7   ; HL, al byte de antes
	dec hl			;8df8   ; HL, al byte de antes
	cp 004h		;8df9   ; 4?
	jp z,pisa_el_suelo		;8dfb   ; si: pisa el suelo
	and a			;8dfe   ; sale sin acarreo, y con Z si A es cero
	ret			;8dff   ; sale con Z si A es cero, y sin acarreo de salta_a_la_derecha
salta_a_la_izquierda:		; Salta a la izquierda
	ld a,(075cdh)		;8e00   ; si mira a la izquierda
	or a			;8e03   ; si mira a la izquierda: es cero?
	jr nz,salta_a_la_izquierda_1		;8e04   ; no: adelante, a 0x8E0C: si se pulsa derecha
	ld a,001h		;8e06   ; 1, para si mira a la izquierda
	ld (075cdh),a		;8e08   ; guarda si mira a la izquierda
	ret			;8e0b   ; fin de salta_a_la_izquierda
salta_a_la_izquierda_1:
	xor a			;8e0c   ; A a cero, para si se pulsa derecha
	ld (0c362h),a		;8e0d   ; guarda si se pulsa derecha
	ld (0c361h),a		;8e10   ; guarda si se pulsa izquierda
	call mira_si_le_dan		;8e13   ; de pie
	jp z,le_dan		;8e16   ; si: se echa atras y pierde energia
	ld de,(075cah)		;8e19   ; la columna de Lorna
	ld a,e			;8e1d   ; la columna de Lorna, byte bajo, a A
	and 001h		;8e1e   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,salta_a_la_izquierda_2		;8e20   ; no: adelante, a 0x8E3A: si se pulsa izquierda
	dec e			;8e22   ; la columna de Lorna, byte bajo - 1
	ld bc,(07759h)		;8e23   ; por donde va el salto
	ld a,(bc)			;8e27
	add a,d			;8e28   ; la columna de Lorna, byte bajo + la columna de Lorna, byte alto
	ld d,a			;8e29   ; la columna de Lorna, a D
	ld bc,00602h		;8e2a
	ld a,(075cch)		;8e2d   ; la pantalla de Lorna
	push hl			;8e30   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;8e31   ; lo menor de lo que haya
	pop hl			;8e34   ; HL otra vez: si se pulsa izquierda
	cp 004h		;8e35   ; 4?
	jp z,empieza_a_caer		;8e37   ; si: empieza a caer
salta_a_la_izquierda_2:
	ld a,001h		;8e3a   ; 1, para si se pulsa izquierda
	ld (0c361h),a		;8e3c   ; guarda si se pulsa izquierda
	call paso_del_salto		;8e3f   ; de una lista
	inc hl			;8e42   ; HL al byte siguiente, para la proxima
	inc hl			;8e43   ; HL al byte siguiente, para la proxima
	dec (hl)			;8e44
	dec hl			;8e45   ; HL, al byte de antes
	dec hl			;8e46   ; HL, al byte de antes
	cp 004h		;8e47   ; 4?
	jp z,pisa_el_suelo		;8e49   ; si: pisa el suelo
	and a			;8e4c   ; sale sin acarreo, y con Z si A es cero
	ret			;8e4d   ; sale con Z si A es cero, y sin acarreo de salta_a_la_izquierda
paso_del_salto:		; De una lista
	push hl			;8e4e   ; guarda HL mientras llama a siguiente_dibujo y que_hay_en_un_rectangulo
	inc hl			;8e4f   ; HL al byte siguiente, para la proxima
	inc hl			;8e50   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8e51
	inc e			;8e52
	inc e			;8e53
	inc hl			;8e54   ; HL al byte siguiente, para la proxima
	ld bc,(07759h)		;8e55   ; por donde va el salto
	ld a,(bc)			;8e59
	inc bc			;8e5a   ; BC, uno mas de por donde va el salto
	ld (07759h),bc		;8e5b   ; guarda por donde va el salto
	add a,(hl)			;8e5f
	ld (hl),a			;8e60   ; lo guarda donde apunta HL: por donde va el salto
	add a,030h		;8e61   ; A + 0x30
	ld d,a			;8e63
	ld a,(bc)			;8e64
	or a			;8e65   ; A es cero?
	jr nz,paso_del_salto_1		;8e66   ; no: adelante, a 0x8E78
	inc bc			;8e68   ; BC, uno mas de por donde va el salto
	ld (07759h),bc		;8e69   ; guarda por donde va el salto
	push de			;8e6d   ; guarda DE mientras llama a siguiente_dibujo
	ld bc,00005h		;8e6e   ; 5: para sumarlo
	add hl,bc			;8e71   ; HL + 5: para sumarlo
	call siguiente_dibujo		;8e72   ; de la lista de su animacion
	dec hl			;8e75   ; HL, al byte de antes
	ld (hl),a			;8e76   ; lo guarda donde apunta HL: de la lista de su animacion
	pop de			;8e77   ; DE otra vez, como en 0x8E6D
paso_del_salto_1:
	ld a,e			;8e78
	and 001h		;8e79   ; A: solo los bits de 1
	ld a,000h		;8e7b
	jr nz,paso_del_salto_2		;8e7d   ; no: adelante, a 0x8E94
	ld a,d			;8e7f
	and 0f8h		;8e80   ; A: solo los bits de 0xF8
	ld d,a			;8e82
	ld a,(07718h)		;8e83   ; la altura del suelo
	cp d			;8e86   ; la altura del suelo, contra D
	ld a,000h		;8e87
	jr nz,paso_del_salto_2		;8e89   ; no: adelante, a 0x8E94
	ld bc,00102h		;8e8b
	ld a,(075cch)		;8e8e   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8e91   ; lo menor de lo que haya
paso_del_salto_2:
	pop hl			;8e94   ; HL otra vez, como en 0x8E4E
	ret			;8e95   ; fin de paso_del_salto
empieza_a_caer:		; Empieza a caer
	ld de,cae		;8e96   ; la rutina: cae
	ld (hl),e			;8e99   ; guarda cae, byte bajo
	inc hl			;8e9a   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8e9b   ; guarda cae, byte alto
	ld bc,00006h		;8e9c   ; 6: para sumarlo
	add hl,bc			;8e9f   ; HL + 6: para sumarlo
	ld (hl),000h		;8ea0   ; 0, en 6: para sumarlo
	ld c,007h		;8ea2
	sbc hl,bc		;8ea4   ; 6: para sumarlo - BC
cae:		; Cae
	call mira_si_le_dan		;8ea6   ; de pie
	jp z,le_dan		;8ea9   ; si: se echa atras y pierde energia
	ld de,(075cah)		;8eac   ; la columna de Lorna
	ld a,e			;8eb0   ; la columna de Lorna, byte bajo, a A
	and 001h		;8eb1   ; la columna de Lorna, byte bajo: solo los bits de 1
	jr nz,cae_1		;8eb3   ; no: adelante, a 0x8ED2
	ld a,d			;8eb5   ; la columna de Lorna, byte alto, a A
	and 0f8h		;8eb6   ; la columna de Lorna, byte alto: solo los bits de 0xF8
	add a,030h		;8eb8   ; la columna de Lorna, byte alto + 0x30
	ld d,a			;8eba   ; la columna de Lorna, byte alto, a D
	ld a,(07718h)		;8ebb   ; la altura del suelo
	cp d			;8ebe   ; la altura del suelo, contra la columna de Lorna, byte alto
	jr nz,cae_1		;8ebf   ; no: adelante, a 0x8ED2
	ld bc,00102h		;8ec1
	inc e			;8ec4
	inc e			;8ec5
	ld a,(075cch)		;8ec6   ; la pantalla de Lorna
	push hl			;8ec9   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;8eca   ; lo menor de lo que haya
	pop hl			;8ecd   ; HL otra vez, como en 0x8EC9
	cp 004h		;8ece   ; 4?
	jr z,pisa_el_suelo		;8ed0   ; si: pisa el suelo
cae_1:
	inc hl			;8ed2   ; HL al byte siguiente, para la proxima
	inc hl			;8ed3   ; HL al byte siguiente, para la proxima
	inc hl			;8ed4   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8ed5   ; lee el byte que toca
	and 0f8h		;8ed6   ; A: solo los bits de 0xF8
	add a,008h		;8ed8   ; A + 8
	ld (hl),a			;8eda   ; lo guarda donde apunta HL
	ret			;8edb   ; fin de cae
pisa_el_suelo:		; Pisa el suelo
	inc hl			;8edc   ; HL al byte siguiente, para la proxima
	inc hl			;8edd   ; HL al byte siguiente, que es el que toca
	ld a,(075cdh)		;8ede   ; si mira a la izquierda
	add a,(hl)			;8ee1   ; si mira a la izquierda + .
	and 0feh		;8ee2   ; A: solo los bits de 0xFE
	ld (hl),a			;8ee4   ; lo guarda donde apunta HL: si mira a la izquierda
	inc hl			;8ee5   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8ee6   ; lee el byte que toca
	and 0f8h		;8ee7   ; A: solo los bits de 0xF8
	ld (hl),a			;8ee9   ; lo guarda donde apunta HL
	ld bc,00006h		;8eea   ; 6: para sumarlo
	add hl,bc			;8eed   ; HL + 6: para sumarlo
	ld a,001h		;8eee   ; 1, para guardarlo donde apunta HL
	ld (hl),a			;8ef0   ; lo guarda donde apunta HL
	dec hl			;8ef1   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),a			;8ef2   ; lo guarda donde apunta HL
	dec hl			;8ef3   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),007h		;8ef4   ; 7, en 6: para sumarlo
	ld bc,00006h		;8ef6   ; 6: para restarlo
	and a			;8ef9   ; quita el acarreo antes de restar
	sbc hl,bc		;8efa   ; 6: para sumarlo - 6: para restarlo
	ld de,0898ah		;8efc   ; la rutina: mira el suelo y las teclas
	ld (hl),d			;8eff   ; guarda mira el suelo y las teclas, byte alto en 6: para sumarlo
	dec hl			;8f00   ; HL, al byte de antes de 6: para sumarlo
	ld (hl),e			;8f01   ; guarda mira el suelo y las teclas, byte bajo en 6: para sumarlo
	ld a,006h		;8f02
	call pide_un_sonido		;8f04   ; si no suena otro de mas prisa
	scf			;8f07   ; acarreo: pisa_el_suelo dice que no
	ret			;8f08   ; sale con acarreo de pisa_el_suelo
mira_si_le_dan:		; De pie
	ld bc,00502h		;8f09
	ld de,(075cah)		;8f0c   ; la columna de Lorna
	ld a,(075cah)		;8f10   ; la columna de Lorna
	and 001h		;8f13   ; la columna de Lorna: solo los bits de 1
	ld a,000h		;8f15   ; 0, a comparar con la columna de Lorna, byte alto
	ret nz			;8f17   ; sale de mira_si_le_dan si no es cero
	ld a,(07718h)		;8f18   ; la altura del suelo
	sub 028h		;8f1b   ; la altura del suelo - 0x28
	cp d			;8f1d   ; la altura del suelo, contra la columna de Lorna, byte alto
	jr nc,mira_si_le_dan_aqui		;8f1e   ; no: mira si le dan aqui
	xor a			;8f20   ; A a cero, y sin acarreo
	ld a,000h		;8f21
	ret			;8f23   ; fin de mira_si_le_dan
mira_si_le_dan_aqui:		; Mira si le dan aqui
	ld a,(075cah)		;8f24   ; la columna de Lorna
	and 001h		;8f27   ; la columna de Lorna: solo los bits de 1
	ld a,000h		;8f29
	ret nz			;8f2b   ; sale de mira_si_le_dan_aqui si no es cero
	push bc			;8f2c   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	push hl			;8f2d   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	inc e			;8f2e   ; la columna de Lorna, byte bajo + 1
	inc e			;8f2f   ; la columna de Lorna, byte bajo + 1
	ld a,(075cch)		;8f30   ; la pantalla de Lorna
	call que_hay_en_un_rectangulo		;8f33   ; lo menor de lo que haya
	pop hl			;8f36   ; HL otra vez, como en 0x8F2D
	pop bc			;8f37   ; BC otra vez, como en 0x8F2C
	cp 038h		;8f38   ; 0x38?
	ret z			;8f3a   ; sale de mira_si_le_dan_aqui si es igual
	cp 040h		;8f3b   ; 0x40?
	ret z			;8f3d   ; sale de mira_si_le_dan_aqui si es igual
	cp 028h		;8f3e   ; 0x28?
	ret z			;8f40   ; sale de mira_si_le_dan_aqui si es igual
	cp 030h		;8f41   ; 0x30?
	ret			;8f43   ; sale con las banderas de esa comparacion de mira_si_le_dan_aqui
le_dan:		; Se echa atras y pierde energia
	cp 000h		;8f44   ; 0?
	jr z,retrocede_a_la_derecha_2		;8f46   ; si: adelante, a 0x8FA4: la energia
	cp 038h		;8f48   ; 0x38?
	jr nz,le_dan_1		;8f4a   ; no: adelante, a 0x8F52: la energia
	xor a			;8f4c   ; A a cero, para la energia
	ld (0c302h),a		;8f4d   ; guarda la energia
	ld a,028h		;8f50   ; 0x28, para la energia
le_dan_1:
	cp 040h		;8f52   ; 0x28, para la energia: 0x40?
	jr nz,le_dan_2		;8f54   ; no: adelante, a 0x8F5C: la rutina: retrocede a la izquierda
	xor a			;8f56   ; A a cero, para la energia
	ld (0c302h),a		;8f57   ; guarda la energia
	ld a,030h		;8f5a
le_dan_2:
	cp 028h		;8f5c   ; 0x28?
	jr z,retrocede_a_la_izquierda_1		;8f5e   ; si: adelante, a 0x8F74: la rutina: retrocede a la derecha
	cp 030h		;8f60   ; 0x30?
	ret nz			;8f62   ; sale de le_dan si no es igual
	ld de,retrocede_a_la_izquierda		;8f63   ; la rutina: retrocede a la izquierda
	ld (hl),e			;8f66   ; guarda retrocede a la izquierda, byte bajo
	inc hl			;8f67   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8f68   ; guarda retrocede a la izquierda, byte alto
	inc hl			;8f69   ; HL al byte siguiente, para la proxima
	dec (hl)			;8f6a
	scf			;8f6b   ; acarreo: le_dan dice que no
	ret			;8f6c   ; sale con acarreo de le_dan
retrocede_a_la_izquierda:		; Retrocede a la izquierda
	inc hl			;8f6d   ; HL al byte siguiente, para la proxima
	inc hl			;8f6e   ; HL al byte siguiente, para la proxima
	dec (hl)			;8f6f
	dec hl			;8f70   ; HL, al byte de antes
	dec hl			;8f71   ; HL, al byte de antes
	jr retrocede_a_la_derecha_1		;8f72   ; adelante, a 0x8F83: si no suena otro de mas prisa
retrocede_a_la_izquierda_1:
	ld de,retrocede_a_la_derecha		;8f74   ; la rutina: retrocede a la derecha
	ld (hl),e			;8f77   ; guarda retrocede a la derecha, byte bajo
	inc hl			;8f78   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8f79   ; guarda retrocede a la derecha, byte alto
	inc hl			;8f7a   ; HL al byte siguiente, para la proxima
	inc (hl)			;8f7b
	scf			;8f7c   ; acarreo: retrocede_a_la_izquierda dice que no
	ret			;8f7d   ; sale con acarreo de retrocede_a_la_izquierda
retrocede_a_la_derecha:		; Retrocede a la derecha
	inc hl			;8f7e   ; HL al byte siguiente, para la proxima
	inc hl			;8f7f   ; HL al byte siguiente, para la proxima
	inc (hl)			;8f80
	dec hl			;8f81   ; HL, al byte de antes
	dec hl			;8f82   ; HL, al byte de antes
retrocede_a_la_derecha_1:
	push hl			;8f83   ; guarda HL: hace falta para otra cosa (si no suena otro de mas prisa)
	call 0c309h		;8f84
	pop hl			;8f87   ; HL otra vez: si no suena otro de mas prisa
	ld a,002h		;8f88
	call pide_un_sonido		;8f8a   ; si no suena otro de mas prisa
	ld a,(07718h)		;8f8d   ; la altura del suelo
	sub 030h		;8f90   ; la altura del suelo - 0x30
	ld (075cbh),a		;8f92   ; guarda la altura de Lorna
	ld a,(0c302h)		;8f95   ; la energia
	cp 010h		;8f98   ; la energia: 0x10?
	jr c,retrocede_a_la_derecha_2		;8f9a   ; si: adelante, a 0x8FA4: la energia
	sub 00fh		;8f9c   ; la energia - 0x0F
	ld (0c302h),a		;8f9e   ; guarda la energia
	jp vuelve_a_estar_de_pie		;8fa1   ; vuelve a estar de pie
retrocede_a_la_derecha_2:
	xor a			;8fa4   ; A a cero, para la energia
	ld (0c302h),a		;8fa5   ; guarda la energia
	jp muere		;8fa8   ; con su animacion
aparece_el_diablillo:		; Aparece el diablillo
	ex de,hl			;8fab   ; HL pasa a DE, y al reves
	ld hl,(0740dh)		;8fac   ; cuando sale el diablillo
	ld a,(07728h)		;8faf   ; la pantalla de la camara
	cp (hl)			;8fb2   ; la pantalla de la camara, contra cuando sale el diablillo
	ret c			;8fb3   ; sale de aparece_el_diablillo si es menor (la pantalla de la camara)
	inc hl			;8fb4   ; HL al byte siguiente de cuando sale el diablillo
	ld a,(hl)			;8fb5   ; lee cuando sale el diablillo
	inc hl			;8fb6   ; HL al byte siguiente de cuando sale el diablillo
	ld (0740dh),hl		;8fb7   ; guarda cuando sale el diablillo
	ld (07723h),a		;8fba   ; guarda la animacion del diablillo
	ex de,hl			;8fbd   ; HL pasa a DE: cuando sale el diablillo
	ld bc,0000ch		;8fbe   ; 12: para sumarlo
	add hl,bc			;8fc1   ; HL + 12: para sumarlo
	ld a,(0771fh)		;8fc2   ; el lado del diablillo
	and 001h		;8fc5   ; el lado del diablillo: solo los bits de 1
	xor 001h		;8fc7   ; el lado del diablillo, con los bits de 1 del reves
	ld (0771fh),a		;8fc9   ; guarda el lado del diablillo
	push af			;8fcc   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0fah		;8fcd   ; 0xFA, para guardarlo donde apunta HL
	jr nz,aparece_el_diablillo_1		;8fcf   ; no: adelante, a 0x8FD3
	ld a,006h		;8fd1   ; 6, para guardarlo donde apunta HL
aparece_el_diablillo_1:
	ld (hl),00ah		;8fd3   ; 0x0A, en 12: para sumarlo
	inc hl			;8fd5   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8fd6   ; lo guarda donde apunta HL
	inc hl			;8fd7   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8fd8   ; 0, en 12: para sumarlo
	inc hl			;8fda   ; HL al byte siguiente, que es el que toca
	ld (hl),004h		;8fdb   ; 4, en 12: para sumarlo
	inc hl			;8fdd   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;8fde   ; 0, en 12: para sumarlo
	ld bc,00007h		;8fe0   ; 7: para restarlo
	sbc hl,bc		;8fe3   ; 12: para sumarlo - 7: para restarlo
	ld a,097h		;8fe5   ; 0x97, para guardarlo donde apunta HL
	ld (hl),a			;8fe7   ; lo guarda donde apunta HL
	dec hl			;8fe8   ; HL, al byte de antes de 12: para sumarlo
	ld (hl),a			;8fe9   ; lo guarda donde apunta HL
	call siguiente_dibujo		;8fea   ; de la lista de su animacion
	dec hl			;8fed   ; HL, al byte de antes
	ld (hl),a			;8fee   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;8fef   ; HL, al byte de antes
	dec hl			;8ff0   ; HL, al byte de antes
	dec hl			;8ff1   ; HL, al byte de antes
	ld a,(07718h)		;8ff2   ; la altura del suelo
	sub 058h		;8ff5   ; la altura del suelo - 0x58
	ld d,a			;8ff7   ; la altura del suelo, a D
	pop af			;8ff8   ; A y banderas otra vez: la columna de la camara
	ld e,01bh		;8ff9
	jr nz,aparece_el_diablillo_2		;8ffb   ; no: adelante, a 0x8FFF: la columna de la camara
	ld e,0fdh		;8ffd
aparece_el_diablillo_2:
	ld a,(07727h)		;8fff   ; la columna de la camara
	add a,e			;9002   ; la columna de la camara + E
	ld e,a			;9003
	ld a,(07728h)		;9004   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;9007   ; si se pasa de columna
	ld (hl),a			;900a   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;900b   ; HL, al byte de antes
	ld (hl),d			;900c
	dec hl			;900d   ; HL, al byte de antes
	ld (hl),e			;900e
	dec hl			;900f   ; HL, al byte de antes
	ld de,vuela_el_diablillo		;9010   ; la rutina: vuela el diablillo
	ld (hl),d			;9013   ; guarda vuela el diablillo, byte alto
	dec hl			;9014   ; HL, al byte de antes
	ld (hl),e			;9015   ; guarda vuela el diablillo, byte bajo
vuela_el_diablillo:		; Vuela el diablillo
	ld bc,0000ch		;9016   ; 12: para sumarlo
	add hl,bc			;9019   ; HL + 12: para sumarlo
	ld a,(hl)			;901a   ; lee el byte que toca
	sub 001h		;901b   ; 12: para sumarlo - 1
	adc a,000h		;901d   ; 12: para sumarlo + 0, con el acarreo
	ld (hl),a			;901f   ; lo guarda donde apunta HL
	jr nz,vuela_el_diablillo_3		;9020   ; no: adelante, a 0x9053
	ld (hl),005h		;9022   ; 5, en 12: para sumarlo
	inc hl			;9024   ; HL al byte siguiente, para la proxima
	call numero_al_azar		;9025   ; numero al azar
	ld a,c			;9028
	and 003h		;9029   ; A: solo los bits de 3
	add a,a			;902b   ; un impulso al azar, siempre par
	add a,002h		;902c   ; A + 2
	ld c,a			;902e
	ld a,(hl)			;902f   ; lee el byte que toca
	or a			;9030   ; sin acarreo
	ld a,c			;9031
	jp p,vuela_el_diablillo_1		;9032   ; un impulso hacia abajo se vuelve hacia arriba, y al reves
	neg		;9035   ; A, con el signo cambiado
vuela_el_diablillo_1:
	ld (hl),a			;9037   ; lo guarda donde apunta HL
	inc hl			;9038   ; HL al byte siguiente, que es el que toca
	xor a			;9039   ; A a cero, y sin acarreo
	ld (hl),a			;903a   ; lo guarda donde apunta HL
	inc hl			;903b   ; HL al byte siguiente, para la proxima
	ld a,c			;903c
	and 002h		;903d   ; A: solo los bits de 2
	inc a			;903f
	ld c,a			;9040
	ld a,b			;9041
	and 001h		;9042   ; A: solo los bits de 1
	ld a,c			;9044
	jr z,vuela_el_diablillo_2		;9045   ; si: adelante, a 0x9049
	neg		;9047   ; A, con el signo cambiado
vuela_el_diablillo_2:
	ld (hl),a			;9049   ; lo guarda donde apunta HL
	inc hl			;904a   ; HL al byte siguiente, que es el que toca
	xor a			;904b   ; A a cero, y sin acarreo
	ld (hl),a			;904c   ; lo guarda donde apunta HL
	ld bc,00004h		;904d   ; 4: para restarlo
	and a			;9050   ; quita el acarreo antes de restar
	sbc hl,bc		;9051   ; HL - 4: para restarlo
vuela_el_diablillo_3:
	inc hl			;9053   ; HL al byte siguiente, para la proxima
	inc hl			;9054   ; HL al byte siguiente, para la proxima
	inc hl			;9055   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9056   ; lee el byte que toca
	ld bc,0000ch		;9057   ; 12: para restarlo
	and a			;905a   ; quita el acarreo antes de restar
	sbc hl,bc		;905b   ; HL - 12: para restarlo
	add a,(hl)			;905d
	add a,00ah		;905e   ; A + 0x0A
	jp m,vuela_el_diablillo_4		;9060   ; se saldria por arriba: se queda como esta
	ld c,a			;9063
	ld a,(07718h)		;9064   ; la altura del suelo
	sub 060h		;9067   ; la altura del suelo - 0x60
	cp c			;9069   ; la altura del suelo, contra C
	jr nc,vuela_el_diablillo_4		;906a   ; no: adelante, a 0x9075: tu golpe, tu disparo o el suelo
	add a,018h		;906c   ; la altura del suelo + 0x18
	cp c			;906e   ; la altura del suelo, contra C
	jr c,vuela_el_diablillo_4		;906f   ; si: adelante, a 0x9075: tu golpe, tu disparo o el suelo
	ld a,c			;9071
	sub 00ah		;9072   ; A - 0x0A
	ld (hl),a			;9074   ; lo guarda donde apunta HL
vuela_el_diablillo_4:
	dec hl			;9075   ; HL, al byte de antes
	dec hl			;9076   ; HL, al byte de antes
	dec hl			;9077   ; HL, al byte de antes
	call que_toca_un_enemigo		;9078   ; tu golpe, tu disparo o el suelo
	jr nz,vuela_el_diablillo_5		;907b   ; no: adelante, a 0x9089: de la lista de su animacion
	cp 000h		;907d   ; 0?
	jr nz,vuela_el_diablillo_5		;907f   ; no: adelante, a 0x9089: de la lista de su animacion
	ld de,aparece_el_diablillo		;9081   ; la rutina: aparece el diablillo
	ld (hl),e			;9084   ; guarda aparece el diablillo, byte bajo
	inc hl			;9085   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9086   ; guarda aparece el diablillo, byte alto
	scf			;9087   ; acarreo: vuela_el_diablillo dice que no
	ret			;9088   ; sale con acarreo de vuela_el_diablillo
vuela_el_diablillo_5:
	ld bc,00008h		;9089   ; 8: para sumarlo
	add hl,bc			;908c   ; HL + 8: para sumarlo
	call siguiente_dibujo		;908d   ; de la lista de su animacion
	push af			;9090   ; guarda A y banderas mientras llama a anda_un_enemigo y sigue_en_otra_pantalla
	ld bc,00008h		;9091   ; 8: para restarlo
	and a			;9094   ; quita el acarreo antes de restar
	sbc hl,bc		;9095   ; HL - 8: para restarlo
	push hl			;9097   ; guarda HL mientras llama a anda_un_enemigo
	call anda_un_enemigo		;9098   ; con la camara y su velocidad
	pop hl			;909b   ; HL otra vez, como en 0x9097
	inc hl			;909c   ; HL al byte siguiente, para la proxima
	inc hl			;909d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;909e
	inc hl			;909f   ; HL al byte siguiente, que es el que toca
	dec e			;90a0
	ld a,(hl)			;90a1   ; lee el byte que toca
	inc hl			;90a2   ; HL al byte siguiente, que es el que toca
	add a,020h		;90a3   ; A + 0x20
	ld d,a			;90a5
	ld a,(hl)			;90a6   ; lee el byte que toca: si se pasa de columna
	call sigue_en_otra_pantalla		;90a7   ; si se pasa de columna
	ld (07720h),de		;90aa   ; guarda donde esta el diablillo
	ld (07722h),a		;90ae   ; guarda en que pantalla esta el diablillo
	ld bc,00003h		;90b1   ; 3: para sumarlo
	add hl,bc			;90b4   ; HL + 3: para sumarlo
	pop af			;90b5   ; A y banderas otra vez, como en 0x9090
	ld (hl),a			;90b6   ; lo guarda donde apunta HL
	and a			;90b7   ; sale sin acarreo, y con Z si A es cero
	ret			;90b8   ; sale con Z si A es cero, y sin acarreo de vuela_el_diablillo

; ----------------------------------------------------------------------
; DATOS trozo_90B9: El recorrido del diablillo, y sus dibujos
;   0x90b9..0x914d  (148 bytes)
DATA_trozo_90B9:
	defb 03ah,023h,077h,0feh,0ffh,037h,0c8h,0edh,05bh,020h,077h,07bh,0b2h,037h,0c8h,023h	; 90b9  :#w..7..[ w{.7.#
	defb 023h,073h,023h,072h,023h,03ah,022h,077h,077h,023h,036h,000h,023h,023h,008h,03ah	; 90c9  #s#r#:"ww#6.##.:
	defb 023h,077h,077h,008h,021h,000h,000h,022h,020h,077h,0cdh,065h,091h,07bh,0feh,01ch	; 90d9  #ww.!.." w.e.{..
	defb 0d0h,04bh,042h,0edh,05bh,0cah,075h,03ah,0cch,075h,0cdh,065h,091h,07bh,0c6h,002h	; 90e9  .KB.[.u:.u.e.{..
	defb 091h,03fh,0d0h,0feh,004h,0d0h,03ah,018h,077h,0d6h,038h,0bah,03fh,0d0h,03eh,001h	; 90f9  .?....:.w.8.?.>.
	defb 0cdh,07ch,088h,03ah,023h,077h,0feh,02fh,020h,00dh,03ah,006h,0c3h,0feh,004h,030h	; 9109  .|.:#w./ .:....0
	defb 013h,03ch,032h,006h,0c3h,018h,026h,0feh,030h,020h,010h,03ah,002h,0c3h,0c6h,037h	; 9119  .<2...&.0 .:...7
	defb 0feh,03fh,038h,002h,03eh,03fh,032h,002h,0c3h,018h,012h,0feh,031h,020h,00eh,03ah	; 9129  .?8.>?2.....1 .:
	defb 004h,0c3h,0c6h,004h,0feh,00ch,038h,002h,03eh,00ch,032h,004h,0c3h,03eh,0ffh,032h	; 9139  ......8.>.2..>.2
	defb 023h,077h,0a7h,0c9h	; 9149

; ======================================================================
; CODIGO 0x914d..0x917d  (48 bytes)
; ======================================================================


sigue_en_otra_pantalla:		; Si se pasa de columna
	push af			;914d   ; guarda A y banderas: hace falta para otra cosa (no se ha salido por la izquierda)
	ld a,e			;914e
	or a			;914f   ; sin acarreo
	jp p,sigue_en_otra_pantalla_1		;9150   ; no se ha salido por la izquierda
	add a,01ch		;9153   ; A + 0x1C
	ld e,a			;9155
	pop af			;9156   ; A y banderas otra vez, como en 0x914D
	dec a			;9157
	ret			;9158   ; fin de sigue_en_otra_pantalla
sigue_en_otra_pantalla_1:
	cp 01ch		;9159   ; 0x1C?
	jr c,sigue_en_otra_pantalla_2		;915b   ; si: adelante, a 0x9163
	sub 01ch		;915d   ; A - 0x1C
	ld e,a			;915f
	pop af			;9160   ; saca A y banderas, que se guardo antes de llegar aqui
	inc a			;9161
	ret			;9162   ; fin de sigue_en_otra_pantalla
sigue_en_otra_pantalla_2:
	pop af			;9163   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;9164   ; fin de sigue_en_otra_pantalla
columna_en_la_ventana:		; Columna en la ventana
	push bc			;9165   ; guarda BC: hace falta para otra cosa (la columna de la camara)
	ld b,a			;9166
	ld a,(07727h)		;9167   ; la columna de la camara
	ld c,a			;916a   ; la columna de la camara, a C
	ld a,(07728h)		;916b   ; la pantalla de la camara
	sub b			;916e   ; la pantalla de la camara - B
	neg		;916f   ; A, con el signo cambiado
	add a,a			;9171   ; veintiocho columnas por pantalla: por 32 menos por 4
	add a,a			;9172   ; veintiocho columnas por pantalla: por 32 menos por 4
	ld b,a			;9173
	add a,a			;9174   ; veintiocho columnas por pantalla: por 32 menos por 4
	add a,a			;9175   ; veintiocho columnas por pantalla: por 32 menos por 4
	add a,a			;9176   ; veintiocho columnas por pantalla: por 32 menos por 4
	sub b			;9177
	sub c			;9178   ; A - la columna de la camara
	add a,e			;9179
	ld e,a			;917a
	pop bc			;917b   ; BC otra vez, como en 0x9165
	ret			;917c   ; fin de columna_en_la_ventana

; ----------------------------------------------------------------------
; DATOS trozo_917D: Un trozo de programa que nadie ejecuta
;   0x917d..0x9190  (19 bytes)
DATA_trozo_917D:
	defb 0c5h,047h,03ah,028h,077h,090h,0edh,044h,087h,087h,047h,087h,087h,087h,090h,083h	; 917d  .G:(w..D..G.....
	defb 05fh,0c1h,0c9h	; 918d

; ======================================================================
; CODIGO 0x9190..0x94c1  (817 bytes)
; ======================================================================


mueve_la_camara:		; Y si hace falta trae la pantalla siguiente
	ld a,(075cch)		;9190   ; la pantalla de Lorna
	ld d,a			;9193   ; la pantalla de Lorna, a D
	ld a,(075cah)		;9194   ; la columna de Lorna
	ld e,a			;9197   ; la columna de Lorna, a E
	or a			;9198   ; la columna de Lorna: es cero?
	jp p,mueve_la_camara_1		;9199   ; no ha cambiado de pantalla por la izquierda
	ld a,d			;919c   ; la pantalla de Lorna, a A
	or a			;919d   ; la pantalla de Lorna: es cero?
	ld a,e			;919e   ; la columna de Lorna, a A
	ld e,000h		;919f
	jr z,mueve_la_camara_2		;91a1   ; si: adelante, a 0x91B1: la columna de Lorna
	dec d			;91a3   ; la pantalla de Lorna - 1
	add a,01ch		;91a4   ; la columna de Lorna + 0x1C
	ld e,a			;91a6   ; la columna de Lorna, a E
	jr mueve_la_camara_2		;91a7   ; adelante, a 0x91B1: la columna de Lorna
mueve_la_camara_1:
	cp 01ch		;91a9   ; la columna de Lorna: 0x1C?
	jr c,mueve_la_camara_2		;91ab   ; si: adelante, a 0x91B1: la columna de Lorna
	sub 01ch		;91ad   ; la columna de Lorna - 0x1C
	ld e,a			;91af   ; la columna de Lorna, a E
	inc d			;91b0   ; la pantalla de Lorna + 1
mueve_la_camara_2:
	ld a,e			;91b1   ; la columna de Lorna, a A
	ld (075cah),a		;91b2   ; guarda la columna de Lorna
	ld a,d			;91b5   ; la pantalla de Lorna, a A
	ld (075cch),a		;91b6   ; guarda la pantalla de Lorna
	ld a,(07719h)		;91b9   ; si se ha llegado al final
	or a			;91bc   ; si se ha llegado al final: es cero?
	jr z,mueve_la_camara_3		;91bd   ; si: adelante, a 0x91CD: la columna de la camara
	ld a,(075cah)		;91bf   ; la columna de Lorna
	cp 00fh		;91c2   ; la columna de Lorna: 0x0F?
	jr c,mueve_la_camara_3		;91c4   ; si: adelante, a 0x91CD: la columna de la camara
	xor a			;91c6   ; A a cero, para lo que se ha movido la camara
	ld (0772dh),a		;91c7   ; guarda lo que se ha movido la camara
	jp donde_empieza_la_ventana		;91ca   ; donde empieza la ventana
mueve_la_camara_3:
	ld a,(07727h)		;91cd   ; la columna de la camara
	ld c,a			;91d0   ; la columna de la camara, a C
	ld a,(07728h)		;91d1   ; la pantalla de la camara
	ld b,a			;91d4   ; la pantalla de la camara, a B
	ld a,d			;91d5   ; la pantalla de Lorna, a A
	sub b			;91d6   ; la pantalla de Lorna - la pantalla de la camara
	jr z,mueve_la_camara_4		;91d7   ; si: adelante, a 0x91DB: la columna de Lorna en la ventana
	ld a,01ch		;91d9   ; 0x1C menos la columna de la camara
mueve_la_camara_4:
	add a,e			;91db   ; 0x1C menos la columna de la camara + la columna de Lorna
	sub c			;91dc   ; 0x1C menos la columna de la + la - la columna de la camara
	ld c,a			;91dd   ; 0x1C menos la columna de la + - la columna de la, a C
	ld a,(0772eh)		;91de   ; la columna de Lorna en la ventana
	ld b,a			;91e1   ; la columna de Lorna en la ventana, a B
	cp c			;91e2   ; la columna de Lorna en la ventana, contra 0x1C menos la columna de la + - la
	ld a,00eh		;91e3   ; 0x0E, a comparar con 0x1C menos la columna de la + - la columna de la
	jr z,mueve_la_camara_5		;91e5   ; si: adelante, a 0x91E9
	ld a,00eh		;91e7   ; 0x0E, a comparar con 0x1C menos la columna de la + - la columna de la
mueve_la_camara_5:
	cp c			;91e9   ; 0x0E, contra 0x1C menos la columna de la + - la
	jr nc,mueve_la_camara_6		;91ea   ; no: adelante, a 0x91ED
	dec c			;91ec   ; 0x1C menos la columna de la + - la columna de la - 1
mueve_la_camara_6:
	ld a,b			;91ed   ; la columna de Lorna en la ventana, a A
	cp c			;91ee   ; la columna de Lorna en la ventana, contra 0x1C menos la columna de la + - la
	ld a,005h		;91ef   ; 5, a comparar con 0x1C menos la columna de la + - la columna de la
	jr z,mueve_la_camara_7		;91f1   ; si: adelante, a 0x91F5: la columna de Lorna en la ventana
	ld a,005h		;91f3   ; 5, a comparar con 0x1C menos la columna de la + - la columna de la
mueve_la_camara_7:
	cp c			;91f5   ; 5, contra 0x1C menos la columna de la + - la
	jr c,mueve_la_camara_8		;91f6   ; si: adelante, a 0x91F9: la columna de Lorna en la ventana
	inc c			;91f8   ; 0x1C menos la columna de la + - la columna de la + 1
mueve_la_camara_8:
	ld a,c			;91f9   ; 0x1C menos la columna de la + - la columna de la, a A
	ld (0772eh),a		;91fa   ; guarda la columna de Lorna en la ventana
	ld a,e			;91fd   ; la columna de Lorna, a A
	sub c			;91fe   ; la columna de Lorna - 0x1C menos la columna de la + - la
	ld e,a			;91ff   ; la columna de Lorna - 0x1C menos la columna de la, a E
	or a			;9200   ; la columna de Lorna - 0x1C menos la columna de la: es cero?
	jp p,mueve_la_camara_9		;9201   ; no ha cambiado de pantalla por la izquierda
	ld a,d			;9204   ; la pantalla de Lorna, a A
	or a			;9205   ; la pantalla de Lorna: es cero?
	ld a,e			;9206   ; la columna de Lorna - 0x1C menos la columna de la, a A
	ld e,000h		;9207
	jr z,mueve_la_camara_10		;9209   ; si: adelante, a 0x9219: la columna de la camara
	dec d			;920b   ; la pantalla de Lorna - 1
	add a,01ch		;920c   ; la columna de Lorna - 0x1C menos la columna de la + 0x1C
	ld e,a			;920e   ; la columna de Lorna - 0x1C menos la columna de la, a E
	jr mueve_la_camara_10		;920f   ; adelante, a 0x9219: la columna de la camara
mueve_la_camara_9:
	cp 01ch		;9211   ; la columna de Lorna - 0x1C menos la columna de la: 0x1C?
	jr c,mueve_la_camara_10		;9213   ; si: adelante, a 0x9219: la columna de la camara
	sub 01ch		;9215   ; la columna de Lorna - 0x1C menos la columna de la - 0x1C
	ld e,a			;9217   ; la columna de Lorna - 0x1C menos la columna de la, a E
	inc d			;9218   ; la pantalla de Lorna + 1
mueve_la_camara_10:
	ld a,(07727h)		;9219   ; la columna de la camara
	sub e			;921c   ; la columna de la camara - la columna de Lorna - 0x1C menos la
	neg		;921d   ; la columna de la camara - la columna de Lorna -, con el signo cambiado
	ld (0772dh),a		;921f   ; guarda lo que se ha movido la camara
	ld c,a			;9222   ; la columna de la camara - la columna de Lorna -, a C
	jp z,donde_empieza_la_ventana		;9223   ; si: donde empieza la ventana
	ld a,(07728h)		;9226   ; la pantalla de la camara
	cp d			;9229   ; la pantalla de la camara, contra la pantalla de Lorna
	jr z,mueve_la_camara_11		;922a   ; si: adelante, a 0x9232: la columna de la camara
	ld c,001h		;922c
	jr c,mueve_la_camara_11		;922e   ; si: adelante, a 0x9232: la columna de la camara
	ld c,0ffh		;9230
mueve_la_camara_11:
	ld a,e			;9232   ; la columna de Lorna - 0x1C menos la columna de la, a A
	ld (07727h),a		;9233   ; guarda la columna de la camara
	ld a,c			;9236
	ld (0772dh),a		;9237   ; guarda lo que se ha movido la camara
	push de			;923a   ; guarda DE mientras llama a marca_lo_que_asoma_por_la_izquierda y marca_lo_que_asoma_por_la_derecha
	exx			;923b   ; cambia al otro juego de registros: la camara va hacia la izquierda
	or a			;923c   ; sin acarreo
	jp p,mueve_la_camara_16		;923d   ; la camara va hacia la izquierda
	ld hl,(0772bh)		;9240   ; donde empieza la ventana en las letras
	ld bc,00010h		;9243   ; 16: para restarlo
	and a			;9246   ; quita el acarreo antes de restar
	sbc hl,bc		;9247   ; donde empieza la ventana en las letras - 16: para restarlo
	jr c,mueve_la_camara_13		;9249   ; si: adelante, a 0x9256: la columna de la camara
	ld bc,00300h		;924b   ; las marcas de lo que cambia
	add hl,bc			;924e   ; donde empieza la ventana en las letras + las marcas de lo que cambia
	ld b,010h		;924f   ; 16 vueltas
mueve_la_camara_12:
	set 0,(hl)		;9251   ; pone el bit 0 de donde empieza la ventana en las letras
	inc hl			;9253   ; HL al byte siguiente de donde empieza la ventana en las letras
	djnz mueve_la_camara_12		;9254   ; repite desde 0x9251, 16 vueltas: la columna de la camara
mueve_la_camara_13:
	ld a,(07727h)		;9256   ; la columna de la camara
	and 001h		;9259   ; la columna de la camara: solo los bits de 1
	jr z,mueve_la_camara_20		;925b   ; si: adelante, a 0x92BC: donde empieza la ventana en las letras
	call marca_lo_que_asoma_por_la_izquierda		;925d   ; marca lo que asoma por la izquierda
	ld bc,(0772bh)		;9260   ; donde empieza la ventana en las letras
	ld hl,00680h		;9264   ; el fondo y lo de delante, letra a letra
	add hl,bc			;9267   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ex de,hl			;9268   ; HL pasa a DE: el fondo y lo de delante, letra a letra
	ld hl,00300h		;9269   ; las marcas de lo que cambia
	add hl,bc			;926c   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;926d
	ld b,010h		;926f   ; 16 vueltas
mueve_la_camara_14:
	ld a,(de)			;9271   ; lee el byte que toca
	inc de			;9272   ; DE al byte siguiente, para la proxima
	or a			;9273   ; A es cero?
	jr z,mueve_la_camara_15		;9274   ; si: adelante, a 0x9278: 16 vueltas
	set 0,(hl)		;9276   ; pone el bit 0 de las marcas de lo que cambia
mueve_la_camara_15:
	inc hl			;9278   ; HL al byte siguiente de las marcas de lo que cambia
	djnz mueve_la_camara_14		;9279   ; repite desde 0x9271, 16 vueltas
	ld b,010h		;927b   ; 16 vueltas
	dec c			;927d
	jr nz,mueve_la_camara_14		;927e   ; no: atras, a 0x9271
	jr mueve_la_camara_23		;9280   ; adelante, a 0x92DC: la pantalla de la camara
mueve_la_camara_16:
	ld hl,(0772bh)		;9282   ; donde empieza la ventana en las letras
	ld bc,004c0h		;9285   ; 1216: para sumarlo
	add hl,bc			;9288   ; donde empieza la ventana en las letras + 1216: para sumarlo
	ld b,010h		;9289   ; 16 vueltas
mueve_la_camara_17:
	set 0,(hl)		;928b   ; pone el bit 0 de donde empieza la ventana en las letras
	inc hl			;928d   ; HL al byte siguiente de donde empieza la ventana en las letras
	djnz mueve_la_camara_17		;928e   ; repite desde 0x928B, 16 vueltas: la columna de la camara
	ld a,(07727h)		;9290   ; la columna de la camara
	and 001h		;9293   ; la columna de la camara: solo los bits de 1
	jr z,mueve_la_camara_20		;9295   ; si: adelante, a 0x92BC: donde empieza la ventana en las letras
	call marca_lo_que_asoma_por_la_derecha		;9297   ; marca lo que asoma por la derecha
	ld bc,(0772bh)		;929a   ; donde empieza la ventana en las letras
	ld hl,00680h		;929e   ; el fondo y lo de delante, letra a letra
	add hl,bc			;92a1   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ex de,hl			;92a2   ; HL pasa a DE: el fondo y lo de delante, letra a letra
	ld hl,00300h		;92a3   ; las marcas de lo que cambia
	add hl,bc			;92a6   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;92a7
	ld b,010h		;92a9   ; 16 vueltas
mueve_la_camara_18:
	ld a,(de)			;92ab   ; lee el byte que toca
	inc de			;92ac   ; DE al byte siguiente, para la proxima
	or a			;92ad   ; A es cero?
	jr z,mueve_la_camara_19		;92ae   ; si: adelante, a 0x92B2: 16 vueltas
	set 0,(hl)		;92b0   ; pone el bit 0 de las marcas de lo que cambia
mueve_la_camara_19:
	inc hl			;92b2   ; HL al byte siguiente de las marcas de lo que cambia
	djnz mueve_la_camara_18		;92b3   ; repite desde 0x92AB, 16 vueltas
	ld b,010h		;92b5   ; 16 vueltas
	dec c			;92b7
	jr nz,mueve_la_camara_18		;92b8   ; no: atras, a 0x92AB
	jr mueve_la_camara_23		;92ba   ; adelante, a 0x92DC: la pantalla de la camara
mueve_la_camara_20:
	ld bc,(0772bh)		;92bc   ; donde empieza la ventana en las letras
	ld hl,00680h		;92c0   ; el fondo y lo de delante, letra a letra
	add hl,bc			;92c3   ; el fondo y lo de delante, letra a letra + donde empieza la ventana en las letras
	ex de,hl			;92c4   ; HL pasa a DE: el fondo y lo de delante, letra a letra
	ld hl,00300h		;92c5   ; las marcas de lo que cambia
	add hl,bc			;92c8   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;92c9
	ld b,010h		;92cb   ; 16 vueltas
mueve_la_camara_21:
	ld a,(de)			;92cd   ; lee el byte que toca
	inc de			;92ce   ; DE al byte siguiente, para la proxima
	or a			;92cf   ; la columna de la camara: es cero?
	jr nz,mueve_la_camara_22		;92d0   ; no: adelante, a 0x92D4
	set 0,(hl)		;92d2   ; pone el bit 0 de las marcas de lo que cambia
mueve_la_camara_22:
	inc hl			;92d4   ; HL al byte siguiente de las marcas de lo que cambia
	djnz mueve_la_camara_21		;92d5   ; repite desde 0x92CD, 16 vueltas
	dec c			;92d7
	ld b,010h		;92d8
	jr nz,mueve_la_camara_21		;92da   ; no: atras, a 0x92CD
mueve_la_camara_23:
	exx			;92dc   ; vuelve a los de antes: la pantalla de la camara
	pop de			;92dd   ; DE otra vez: la pantalla de la camara
	ld a,(07728h)		;92de   ; la pantalla de la camara
	cp d			;92e1   ; la pantalla de la camara, contra D
	jp z,donde_empieza_la_ventana		;92e2   ; si: donde empieza la ventana
	ld e,a			;92e5   ; la pantalla de la camara, a E
	ld a,d			;92e6
	ld (07728h),a		;92e7   ; guarda la pantalla de la camara
	jr c,mueve_la_camara_24		;92ea   ; si: adelante, a 0x9343: las letras de las dos pantallas
	ld de,01dcch		;92ec
	ld hl,01c0ch		;92ef   ; las letras de las dos pantallas
	ld bc,001c0h		;92f2   ; 448 bytes
	ldir		;92f5   ; copia las letras de las dos pantallas
	ld de,00840h		;92f7
	ld hl,00680h		;92fa   ; el fondo y lo de delante, letra a letra
	ld bc,001c0h		;92fd   ; 448 bytes
	ldir		;9300   ; copia el fondo y lo de delante, letra a letra
	ld a,(07728h)		;9302   ; la pantalla de la camara
	and 003h		;9305   ; la pantalla de la camara: solo los bits de 3
	cp 003h		;9307   ; la pantalla de la camara: 3?
	call z,marca_todo		;9309   ; marca todo
	ld hl,00300h		;930c   ; las marcas de lo que cambia
	ld de,004c0h		;930f
	ld bc,001c0h		;9312   ; 448 bytes
	ldir		;9315   ; copia las marcas de lo que cambia
	ld a,(07728h)		;9317   ; la pantalla de la camara
	inc a			;931a   ; la pantalla de la camara + 1
	call quita_los_de_una_pantalla		;931b   ; quita los de una pantalla
	ld a,(07728h)		;931e   ; la pantalla de la camara
	call monta_una_pantalla		;9321   ; veinticuatro piezas, y que se puede pisar
	ld a,(07728h)		;9324   ; la pantalla de la camara
	call trae_los_de_una_pantalla		;9327   ; sus enemigos
	ld a,(07728h)		;932a   ; la pantalla de la camara
	srl a		;932d   ; entre 2: la pantalla de la camara
	jp nc,donde_empieza_la_ventana		;932f   ; no: donde empieza la ventana
	ld de,00bc0h		;9332
	ld hl,00a00h		;9335   ; el fondo
	ld bc,001c0h		;9338   ; 448 bytes
	ldir		;933b   ; copia el fondo
	call monta_el_fondo		;933d   ; A la mitad de velocidad que lo de delante
	jp donde_empieza_la_ventana		;9340   ; donde empieza la ventana
mueve_la_camara_24:
	ld hl,01dcch		;9343
	ld de,01c0ch		;9346   ; las letras de las dos pantallas
	ld bc,001c0h		;9349   ; 448 bytes
	ldir		;934c   ; copia BC bytes de HL a DE en: las letras de las dos pantallas
	ld hl,00840h		;934e
	ld de,00680h		;9351   ; el fondo y lo de delante, letra a letra
	ld bc,001c0h		;9354   ; 448 bytes
	ldir		;9357   ; copia BC bytes de HL a DE en: el fondo y lo de delante
	ld a,(07728h)		;9359   ; la pantalla de la camara
	and 003h		;935c   ; la pantalla de la camara: solo los bits de 3
	call z,marca_todo		;935e   ; marca todo
	ld hl,004c0h		;9361
	ld de,00300h		;9364   ; las marcas de lo que cambia
	ld bc,001c0h		;9367   ; 448 bytes
	ldir		;936a   ; copia BC bytes de HL a DE en: las marcas de lo que cambia
	ld a,(07728h)		;936c   ; la pantalla de la camara
	call quita_los_de_una_pantalla		;936f   ; quita los de una pantalla
	ld a,(07728h)		;9372   ; la pantalla de la camara
	inc a			;9375   ; la pantalla de la camara + 1
	call monta_una_pantalla		;9376   ; veinticuatro piezas, y que se puede pisar
	ld a,(07728h)		;9379   ; la pantalla de la camara
	inc a			;937c   ; la pantalla de la camara + 1
	call trae_los_de_una_pantalla		;937d   ; sus enemigos
	ld a,(07728h)		;9380   ; la pantalla de la camara
	srl a		;9383   ; entre 2: la pantalla de la camara
	jr c,donde_empieza_la_ventana		;9385   ; si: donde empieza la ventana
	ld hl,00bc0h		;9387
	ld de,00a00h		;938a   ; el fondo
	ld bc,001c0h		;938d   ; 448 bytes
	ldir		;9390   ; copia BC bytes de HL a DE en: el fondo
	inc a			;9392   ; la pantalla de la camara + 1
	call monta_el_fondo		;9393   ; A la mitad de velocidad que lo de delante
donde_empieza_la_ventana:		; Donde empieza la ventana
	ld a,(07728h)		;9396   ; la pantalla de la camara
	and 003h		;9399   ; la pantalla de la camara: solo los bits de 3
	push de			;939b   ; guarda DE: hace falta para otra cosa
	ld l,a			;939c   ; la pantalla de la camara, a L
	ld h,000h		;939d   ; H a cero, para multiplicar solo L
	add hl,hl			;939f   ; x 4: la pantalla de la camara
	add hl,hl			;93a0   ; x 4: la pantalla de la camara
	ld e,l			;93a1   ; la pantalla de la camara, a E
	ld d,h			;93a2   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;93a3   ; HL x 2, y quedan 2
	add hl,hl			;93a4   ; HL x 2, y quedan 1
	add hl,hl			;93a5   ; HL x 2, y ya esta
	sbc hl,de		;93a6   ; HL - DE
	pop de			;93a8   ; DE otra vez: la columna de la camara
	ld a,(07727h)		;93a9   ; la columna de la camara
	ld d,000h		;93ac   ; D a cero: solo cuenta E
	ld e,a			;93ae   ; la columna de la camara, a E
	add hl,de			;93af   ; HL + DE
	ld (07729h),hl		;93b0   ; guarda donde empieza la ventana en el bufer
	ld a,(07727h)		;93b3   ; la columna de la camara
	ld l,a			;93b6   ; la columna de la camara, a L
	ld h,000h		;93b7   ; H a cero, para multiplicar solo L
	add hl,hl			;93b9   ; x 16: la columna de la camara
	add hl,hl			;93ba   ; x 16: la columna de la camara
	add hl,hl			;93bb   ; x 16: la columna de la camara
	add hl,hl			;93bc   ; x 16: la columna de la camara
	ld (0772bh),hl		;93bd   ; guarda donde empieza la ventana en las letras
	ld a,(07728h)		;93c0   ; la pantalla de la camara
	and 001h		;93c3   ; la pantalla de la camara: solo los bits de 1
	ld a,(07727h)		;93c5   ; la columna de la camara
	jr z,donde_empieza_la_ventana_1		;93c8   ; si: adelante, a 0x93CC
	add a,01ch		;93ca   ; la columna de la camara + 0x1C
donde_empieza_la_ventana_1:
	srl a		;93cc   ; la columna de la camara: entre 2
	ld l,a			;93ce   ; la columna de la camara, a L
	ld h,000h		;93cf   ; H a cero, para multiplicar solo L
	add hl,hl			;93d1   ; HL x 2, y quedan 3
	add hl,hl			;93d2   ; HL x 2, y quedan 2
	add hl,hl			;93d3   ; HL x 2, y quedan 1
	add hl,hl			;93d4   ; HL x 2, y ya esta
	ld (0772fh),hl		;93d5   ; guarda donde empieza el fondo
	call pinta_lo_que_se_ve		;93d8   ; el fondo y lo de delante
	call borra_las_marcas		;93db   ; borra las marcas
	ld a,(075cdh)		;93de   ; si mira a la izquierda
	ld b,a			;93e1   ; si mira a la izquierda, a B
	ld a,(075cch)		;93e2   ; la pantalla de Lorna
	ld c,a			;93e5   ; la pantalla de Lorna, a C
	ld a,(075cfh)		;93e6   ; la figura de Lorna
	ld de,(075cah)		;93e9   ; la columna de Lorna
	call marca_donde_pega		;93ed   ; segun el dibujo
	scf			;93f0   ; acarreo: donde_empieza_la_ventana dice que no
	ret			;93f1   ; sale con acarreo de donde_empieza_la_ventana
marca_todo:		; Marca todo
	ld bc,(0772bh)		;93f2   ; donde empieza la ventana en las letras
	ld hl,00300h		;93f6   ; las marcas de lo que cambia
	add hl,bc			;93f9   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld c,01ch		;93fa
	ld b,010h		;93fc   ; 16 vueltas
marca_todo_1:
	set 0,(hl)		;93fe   ; pone el bit 0 de las marcas de lo que cambia
	inc hl			;9400   ; HL al byte siguiente de las marcas de lo que cambia
	djnz marca_todo_1		;9401   ; repite desde 0x93FE, 16 vueltas: 16 vueltas
	ld b,010h		;9403   ; 16 vueltas
	dec c			;9405
	jr nz,marca_todo_1		;9406   ; no: atras, a 0x93FE: 16 vueltas
	ret			;9408   ; fin de marca_todo
quita_los_de_una_pantalla:		; Quita los de una pantalla
	ld c,a			;9409
	ld a,(074feh)		;940a   ; cuantas fichas de enemigos hay
	or a			;940d   ; cuantas fichas de enemigos hay: es cero?
	ret z			;940e   ; sale de quita_los_de_una_pantalla si es cero: cuantas fichas de enemigos hay
	ld b,a			;940f   ; cuantas fichas de enemigos hay, a B
	ld hl,07505h		;9410
	ld de,00011h		;9413
quita_los_de_una_pantalla_1:
	ld a,(hl)			;9416   ; lee el byte que toca
	inc hl			;9417   ; HL al byte siguiente, que es el que toca
	cp 0ffh		;9418   ; es 0xFF?
	jr nz,quita_los_de_una_pantalla_5		;941a   ; no: adelante, a 0x945C
	ld a,(hl)			;941c   ; lee el byte que toca
	cp c			;941d
	jr z,quita_los_de_una_pantalla_5		;941e   ; si: adelante, a 0x945C
	push hl			;9420   ; guarda HL, que saldra en DE
	ld a,b			;9421   ; cuantas fichas de enemigos hay, a A
	exx			;9422   ; cambia al otro juego de registros
	ld c,a			;9423   ; cuantas fichas de enemigos hay, a C
	pop de			;9424   ; DE, con lo que habia en HL
	exx			;9425   ; vuelve a los de antes
	add hl,de			;9426   ; HL + DE
	dec b			;9427   ; cuantas fichas de enemigos hay - 1
	jr z,quita_los_de_una_pantalla_3		;9428   ; si: adelante, a 0x9433
quita_los_de_una_pantalla_2:
	ld a,(hl)			;942a   ; lee el byte que toca
	inc hl			;942b   ; HL al byte siguiente, para la proxima
	cp 0ffh		;942c   ; es 0xFF?
	jr z,quita_los_de_una_pantalla_3		;942e   ; si: adelante, a 0x9433
	add hl,de			;9430   ; HL + DE
	djnz quita_los_de_una_pantalla_2		;9431   ; repite desde 0x942A, B vueltas
quita_los_de_una_pantalla_3:
	ld a,b			;9433
	push hl			;9434   ; guarda HL: hace falta para otra cosa
	exx			;9435   ; cambia al otro juego de registros
	pop hl			;9436   ; HL otra vez, como en 0x9434
	ld b,a			;9437
	sub c			;9438   ; A - cuantas fichas de enemigos hay
	neg		;9439   ; A, con el signo cambiado
	ld c,a			;943b
	ld a,(074feh)		;943c   ; cuantas fichas de enemigos hay
	sub c			;943f   ; cuantas fichas de enemigos hay - C
	ld (074feh),a		;9440   ; guarda cuantas fichas de enemigos hay
	ld a,b			;9443
	or a			;9444   ; A es cero?
	ret z			;9445   ; sale de quita_los_de_una_pantalla si es cero
	push hl			;9446   ; guarda HL: el bucle lo gasta
	push de			;9447   ; guarda DE: el bucle lo gasta
	ld hl,00000h		;9448   ; 0: a lo que se suma
	ld de,00012h		;944b   ; 18: para sumarlo
quita_los_de_una_pantalla_4:
	add hl,de			;944e   ; 0: a lo que se suma + 18: para sumarlo
	djnz quita_los_de_una_pantalla_4		;944f   ; repite desde 0x944E, B vueltas
	ld c,l			;9451   ; 0: a lo que se suma, byte bajo, a C
	ld b,h			;9452   ; 0: a lo que se suma, byte alto, a B
	pop de			;9453   ; DE otra vez, como en 0x9447
	pop hl			;9454   ; HL otra vez, como en 0x9446
	ldir		;9455   ; copia BC bytes de HL a DE
	exx			;9457   ; vuelve a los de antes
	ld a,c			;9458
	jp quita_los_de_una_pantalla		;9459   ; quita los de una pantalla
quita_los_de_una_pantalla_5:
	add hl,de			;945c   ; HL + DE
	djnz quita_los_de_una_pantalla_1		;945d   ; repite desde 0x9416, B vueltas
	ret			;945f   ; fin de quita_los_de_una_pantalla
trae_los_de_una_pantalla:		; Sus enemigos
	ld (07731h),a		;9460   ; guarda la pantalla que se trae
	ld hl,077e0h		;9463   ; la lista de enemigos
	ld b,00eh		;9466   ; 14 vueltas
trae_los_de_una_pantalla_1:
	res 0,(hl)		;9468   ; quita el bit 0 de la lista de enemigos
	inc hl			;946a   ; HL al byte siguiente de la lista de enemigos
	inc hl			;946b   ; HL al byte siguiente de la lista de enemigos
	djnz trae_los_de_una_pantalla_1		;946c   ; repite desde 0x9468, 14 vueltas: cuantas fichas de enemigos hay
	ld hl,074feh		;946e   ; cuantas fichas de enemigos hay
	ld b,(hl)			;9471   ; B, de cuantas fichas de enemigos hay
	inc (hl)			;9472   ; cuantas fichas de enemigos hay + 1
	inc hl			;9473   ; HL al byte siguiente de cuantas fichas de enemigos hay
	ld a,b			;9474   ; cuantas fichas de enemigos hay, a A
	or a			;9475   ; cuantas fichas de enemigos hay: es cero?
	jr z,trae_los_de_una_pantalla_3		;9476   ; si: adelante, a 0x947E: lo que se copia en cada ficha
	ld de,00012h		;9478   ; 18: para sumarlo
trae_los_de_una_pantalla_2:
	add hl,de			;947b   ; cuantas fichas de enemigos hay + 18: para sumarlo
	djnz trae_los_de_una_pantalla_2		;947c   ; repite desde 0x947B, B vueltas: lo que se copia en cada ficha
trae_los_de_una_pantalla_3:
	ex de,hl			;947e   ; HL pasa a DE: cuantas fichas de enemigos hay
	ld hl,076e9h		;947f   ; lo que se copia en cada ficha
	ld bc,00007h		;9482   ; 7 bytes
	ldir		;9485   ; copia lo que se copia en cada ficha
	ld a,(07731h)		;9487   ; la pantalla que se trae
	ld (de),a			;948a   ; lo guarda donde apunta DE: la pantalla que se trae
	ld hl,0000bh		;948b   ; 0x000B: a lo que se suma
	add hl,de			;948e   ; 0x000B: a lo que se suma + DE
	ex de,hl			;948f   ; HL pasa a DE, y al reves
	xor a			;9490   ; A a cero, para si se ha llegado al final
	ld (07719h),a		;9491   ; guarda si se ha llegado al final
	ld a,(07731h)		;9494   ; la pantalla que se trae
	call busca_su_lista		;9497   ; busca su lista
	ld a,(hl)			;949a   ; lee el byte que toca
	cp 0feh		;949b   ; 0xFE?
	jr nz,monta_lo_de_la_pantalla		;949d   ; no: una lista de clases y datos
	ld a,001h		;949f   ; 1, para si se ha llegado al final
	ld (07719h),a		;94a1   ; guarda si se ha llegado al final
	ret			;94a4   ; fin de trae_los_de_una_pantalla
monta_lo_de_la_pantalla:		; Una lista de clases y datos
	ld a,(hl)			;94a5   ; lee el byte que toca
	cp 0ffh		;94a6   ; es 0xFF?
	ret z			;94a8   ; sale de monta_lo_de_la_pantalla si es igual
	push hl			;94a9   ; guarda HL: hace falta para otra cosa (dos bytes por direccion de la tabla)
	add a,a			;94aa   ; dos bytes por direccion de la tabla
	ld l,a			;94ab
	ld h,000h		;94ac
	ld bc,094c1h		;94ae
	add hl,bc			;94b1   ; HL + que monta cada clase
	ld a,(hl)			;94b2   ; lee el byte que toca
	inc hl			;94b3   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;94b4   ; H, de que monta cada clase
	ld l,a			;94b5   ; que monta cada clase, a L
	ld (094bdh),hl		;94b6   ; lo escribe dentro de la instruccion de 0x94BC
	pop hl			;94b9   ; HL otra vez, como en 0x94A9
	ld a,(hl)			;94ba   ; lee el byte que toca
	inc hl			;94bb   ; HL al byte siguiente, para la proxima
	call 0003fh		;94bc
	jr monta_lo_de_la_pantalla		;94bf   ; una lista de clases y datos

; ----------------------------------------------------------------------
; DATOS que_monta_cada_clase: Que monta cada clase
;   0x94c1..0x94e3  (34 bytes)
DATA_que_monta_cada_clase:
	defb 000h,000h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h	; 94c1  ................
	defb 0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0e3h,094h,0feh,094h	; 94d1  ................
	defb 03ch,095h	; 94e1

; ======================================================================
; CODIGO 0x94e3..0x966c  (393 bytes)
; ======================================================================


monta_un_enemigo:		; Monta un enemigo
	push de			;94e3   ; guarda DE: hace falta para otra cosa (dos bytes por direccion de la tabla)
	dec a			;94e4
	add a,a			;94e5   ; dos bytes por direccion de la tabla
	ld c,a			;94e6
	ld b,000h		;94e7   ; B a cero: solo cuenta C
	ld de,077e0h		;94e9   ; la lista de enemigos
	ex de,hl			;94ec   ; HL pasa a DE: la lista de enemigos
	add hl,bc			;94ed   ; la lista de enemigos + BC
monta_un_enemigo_1:
	bit 0,(hl)		;94ee   ; bit 0 de la lista de enemigos?
	inc hl			;94f0   ; HL al byte siguiente, para la proxima
	inc hl			;94f1   ; HL al byte siguiente, para la proxima
	jr nz,monta_un_enemigo_1		;94f2   ; no: atras, a 0x94EE
	dec hl			;94f4   ; HL, al byte de antes de la lista de enemigos
	dec hl			;94f5   ; HL, al byte de antes de la lista de enemigos
	set 0,(hl)		;94f6   ; pone el bit 0 de la lista de enemigos
	inc hl			;94f8   ; HL al byte siguiente, para la proxima
	ex de,hl			;94f9   ; HL pasa a DE, y al reves
	ldi		;94fa   ; copia un byte a la lista de enemigos
	pop de			;94fc   ; DE otra vez, como en 0x94E3
	ret			;94fd   ; fin de monta_un_enemigo
monta_una_flecha:		; En su tronco, y la rejilla de delante
	push hl			;94fe   ; guarda HL: el bucle lo gasta
	push hl			;94ff   ; guarda HL: hace falta para otra cosa
	ld hl,076f3h		;9500
	ld bc,00012h		;9503
	ldi		;9506   ; copia un byte
	ldi		;9508   ; copia un byte
	pop hl			;950a   ; HL otra vez: la pantalla que se trae
	ldi		;950b   ; copia un byte
	ldi		;950d   ; copia un byte
	ld a,(07731h)		;950f   ; la pantalla que se trae
	ld (de),a			;9512   ; lo guarda donde apunta DE: la pantalla que se trae
	inc de			;9513   ; DE al byte siguiente, para la proxima
	dec c			;9514
	ld hl,076f8h		;9515
	ldir		;9518   ; copia BC bytes de HL a DE
	ld hl,07705h		;951a
	ld bc,00012h		;951d
	ldi		;9520   ; copia un byte
	ldi		;9522   ; copia un byte
	pop hl			;9524   ; HL otra vez: la pantalla que se trae
	ldi		;9525   ; copia un byte
	ldi		;9527   ; copia un byte
	push hl			;9529   ; guarda HL: el bucle lo gasta
	ld a,(07731h)		;952a   ; la pantalla que se trae
	ld (de),a			;952d   ; lo guarda donde apunta DE: la pantalla que se trae
	inc de			;952e   ; DE al byte siguiente, para la proxima
	dec c			;952f
	ld hl,0770ah		;9530
	ldir		;9533   ; copia BC bytes de HL a DE
	ld hl,074feh		;9535   ; cuantas fichas de enemigos hay
	inc (hl)			;9538   ; cuantas fichas de enemigos hay + 1
	inc (hl)			;9539   ; cuantas fichas de enemigos hay + 1
	pop hl			;953a   ; HL otra vez, como en 0x9529
	ret			;953b   ; fin de monta_una_flecha
monta_unas_tablas_que_ceden:		; Las del puente
	ld c,(hl)			;953c   ; C, byte bajo de la direccion leida
	inc hl			;953d   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;953e   ; B, byte alto: cuantas fichas de enemigos hay
	inc hl			;953f   ; HL al byte siguiente, que es el que toca
	push hl			;9540   ; guarda HL: el bucle lo gasta
	ld hl,074feh		;9541   ; cuantas fichas de enemigos hay
	ld a,(hl)			;9544   ; lee cuantas fichas de enemigos hay
	add a,b			;9545   ; cuantas fichas de enemigos hay + B
	ld (hl),a			;9546   ; lo guarda en cuantas fichas de enemigos hay
monta_unas_tablas_que_ceden_1:
	push bc			;9547   ; guarda BC: el bucle lo gasta
	ld a,c			;9548
	ld hl,0770dh		;9549
	ld bc,0000fh		;954c
	ldi		;954f   ; copia un byte
	ldi		;9551   ; copia un byte
	ld (de),a			;9553   ; lo guarda donde apunta DE
	inc de			;9554   ; DE al byte siguiente, que es el que toca
	ld a,(07718h)		;9555   ; la altura del suelo
	ld (de),a			;9558   ; lo guarda donde apunta DE: la altura del suelo
	inc de			;9559   ; DE al byte siguiente, que es el que toca
	ld a,(07731h)		;955a   ; la pantalla que se trae
	ld (de),a			;955d   ; lo guarda donde apunta DE: la pantalla que se trae
	inc de			;955e   ; DE al byte siguiente, para la proxima
	ld hl,07712h		;955f
	ldir		;9562   ; copia BC bytes de HL a DE
	pop bc			;9564   ; BC otra vez, como en 0x9547
	inc c			;9565
	inc c			;9566
	djnz monta_unas_tablas_que_ceden_1		;9567   ; repite desde 0x9547, B vueltas
	pop hl			;9569   ; HL otra vez, como en 0x9540
	ret			;956a   ; fin de monta_unas_tablas_que_ceden
busca_su_lista:		; Busca su lista
	ld b,a			;956b
	ld hl,(07437h)		;956c   ; los enemigos por pantalla
	or a			;956f   ; A es cero?
	ret z			;9570   ; sale de busca_su_lista si es cero: los enemigos por pantalla
	ld a,0ffh		;9571   ; 0xFF, a comparar con los enemigos por pantalla
busca_su_lista_1:
	cp (hl)			;9573   ; 0xFF, contra los enemigos por pantalla
	inc hl			;9574   ; HL al byte siguiente de los enemigos por pantalla
	jr nz,busca_su_lista_1		;9575   ; no: atras, a 0x9573
	djnz busca_su_lista_1		;9577   ; repite desde 0x9573, B vueltas
	ret			;9579   ; fin de busca_su_lista
no_hace_nada:		; No hace nada
	scf			;957a   ; acarreo: no_hace_nada dice que no
	ret			;957b   ; sale con acarreo de no_hace_nada
flecha_en_su_tronco:		; Sale cuando Lorna se acerca
	inc hl			;957c   ; HL al byte siguiente, para la proxima
	inc hl			;957d   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;957e
	inc hl			;957f   ; HL al byte siguiente, para la proxima
	inc hl			;9580   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9581   ; lee el byte que toca: columna en la ventana
	call columna_en_la_ventana		;9582   ; columna en la ventana
	ld c,e			;9585
	ld de,(075cah)		;9586   ; la columna de Lorna
	ld a,(075cch)		;958a   ; la pantalla de Lorna
	call columna_en_la_ventana		;958d   ; columna en la ventana
	ld a,e			;9590
	add a,008h		;9591   ; A + 8
	cp c			;9593
	ccf			;9594   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;9595   ; sale de flecha_en_su_tronco si no hay acarreo
	dec hl			;9596   ; HL, al byte de antes
	dec hl			;9597   ; HL, al byte de antes
	dec hl			;9598   ; HL, al byte de antes
	ld de,flecha_que_vuela		;9599   ; la rutina: mata al tocar
	ld (hl),d			;959c   ; guarda mata al tocar, byte alto
	dec hl			;959d   ; HL, al byte de antes
	ld (hl),e			;959e   ; guarda mata al tocar, byte bajo
flecha_que_vuela:		; Mata al tocar
	push hl			;959f   ; guarda HL mientras llama a marca_un_rectangulo
	inc hl			;95a0   ; HL al byte siguiente, para la proxima
	inc hl			;95a1   ; HL al byte siguiente, que es el que toca
	dec (hl)			;95a2
	dec (hl)			;95a3
	ld e,(hl)			;95a4   ; E, byte bajo de la direccion leida
	inc hl			;95a5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;95a6   ; D, byte alto de la direccion leida
	inc hl			;95a7   ; HL al byte siguiente, que es el que toca
	ld a,040h		;95a8
	ex af,af'			;95aa   ; guarda A en el otro juego
	ld a,(hl)			;95ab   ; lee el byte que toca
	ld bc,00103h		;95ac
	push de			;95af   ; guarda DE mientras llama a marca_un_rectangulo
	push af			;95b0   ; guarda A y banderas mientras llama a marca_un_rectangulo
	call marca_un_rectangulo		;95b1   ; marca un rectangulo
	pop af			;95b4   ; A y banderas otra vez: columna en la ventana
	pop de			;95b5   ; DE otra vez: columna en la ventana
	pop hl			;95b6   ; HL otra vez: columna en la ventana
	call columna_en_la_ventana		;95b7   ; columna en la ventana
	add a,004h		;95ba   ; A + 4
	cp 024h		;95bc   ; 0x24?
	ccf			;95be   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;95bf   ; sale de flecha_que_vuela si no hay acarreo
	ld de,flecha_perdida		;95c0   ; la rutina: flecha perdida
	ld (hl),e			;95c3   ; guarda flecha perdida, byte bajo
	inc hl			;95c4   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;95c5   ; guarda flecha perdida, byte alto
flecha_perdida:		; Flecha perdida
	scf			;95c6   ; acarreo: flecha_perdida dice que no
	ret			;95c7   ; sale con acarreo de flecha_perdida
adorno:		; Adorno
	and a			;95c8   ; sale sin acarreo, y con Z si A es cero
	ret			;95c9   ; sale con Z si A es cero, y sin acarreo de adorno
tabla_quieta:		; Cede si Lorna esta encima
	ld a,(075cbh)		;95ca   ; la altura de Lorna
	add a,030h		;95cd   ; la altura de Lorna + 0x30
	ld c,a			;95cf   ; la altura de Lorna, a C
	ld a,(07718h)		;95d0   ; la altura del suelo
	cp c			;95d3   ; la altura del suelo, contra la altura de Lorna
	scf			;95d4   ; acarreo: tabla_quieta dice que no
	ccf			;95d5   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nz			;95d6   ; sale de tabla_quieta si no es cero
	inc hl			;95d7   ; HL al byte siguiente, para la proxima
	inc hl			;95d8   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;95d9
	inc hl			;95da   ; HL al byte siguiente, para la proxima
	inc hl			;95db   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;95dc   ; lee el byte que toca: columna en la ventana
	call columna_en_la_ventana		;95dd   ; columna en la ventana
	ld c,e			;95e0
	ld de,(075cah)		;95e1   ; la columna de Lorna
	inc e			;95e5   ; la columna de Lorna, byte bajo + 1
	inc e			;95e6   ; la columna de Lorna, byte bajo + 1
	inc e			;95e7   ; la columna de Lorna, byte bajo + 1
	ld a,(075cch)		;95e8   ; la pantalla de Lorna
	call columna_en_la_ventana		;95eb   ; columna en la ventana
	ld a,e			;95ee
	sub c			;95ef
	ccf			;95f0   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;95f1   ; sale de tabla_quieta si no hay acarreo
	cp 003h		;95f2   ; 3?
	ret nc			;95f4   ; sale de tabla_quieta si es mayor o igual
	ld bc,00003h		;95f5   ; 3: para restarlo
	and a			;95f8   ; quita el acarreo antes de restar
	sbc hl,bc		;95f9   ; HL - 3: para restarlo
	ld de,tabla_que_tiembla		;95fb   ; la rutina: tabla que tiembla
	ld (hl),d			;95fe   ; guarda tabla que tiembla, byte alto
	dec hl			;95ff   ; HL, al byte de antes
	ld (hl),e			;9600   ; guarda tabla que tiembla, byte bajo
tabla_que_tiembla:		; Tabla que tiembla
	ld bc,00003h		;9601   ; 3: para sumarlo
	add hl,bc			;9604   ; HL + 3: para sumarlo
	ld a,(hl)			;9605   ; lee el byte que toca
	xor 002h		;9606   ; 3: para sumarlo, con los bits de 2 del reves
	ld (hl),a			;9608   ; lo guarda donde apunta HL
	ld c,005h		;9609
	add hl,bc			;960b   ; 3: para sumarlo + BC
	call siguiente_dibujo		;960c   ; de la lista de su animacion
	dec hl			;960f   ; HL, al byte de antes
	ld (hl),a			;9610   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9611   ; sale de tabla_que_tiembla si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;9612   ; 7: para restarlo
	and a			;9615   ; quita el acarreo antes de restar
	sbc hl,bc		;9616   ; HL - 7: para restarlo
	ld de,tabla_que_cae		;9618   ; la rutina: tabla que cae
	ld (hl),e			;961b   ; guarda tabla que cae, byte bajo
	inc hl			;961c   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;961d   ; guarda tabla que cae, byte alto
	and a			;961e   ; sale sin acarreo, y con Z si A es cero
	ret			;961f   ; sale con Z si A es cero, y sin acarreo de tabla_que_tiembla
tabla_que_cae:		; Tabla que cae
	inc hl			;9620   ; HL al byte siguiente, para la proxima
	inc hl			;9621   ; HL al byte siguiente, para la proxima
	inc hl			;9622   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9623   ; lee el byte que toca
	add a,008h		;9624   ; A + 8
	ld (hl),a			;9626   ; lo guarda donde apunta HL
	cp 080h		;9627   ; 0x80?
	ccf			;9629   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nc			;962a   ; sale de tabla_que_cae si no hay acarreo
	ld de,tabla_caida		;962b   ; la rutina: tabla caida
	dec hl			;962e   ; HL, al byte de antes
	dec hl			;962f   ; HL, al byte de antes
	ld (hl),d			;9630   ; guarda tabla caida, byte alto
	dec hl			;9631   ; HL, al byte de antes
	ld (hl),e			;9632   ; guarda tabla caida, byte bajo
tabla_caida:		; Tabla caida
	scf			;9633   ; acarreo: tabla_caida dice que no
	ret			;9634   ; sale con acarreo de tabla_caida
enemigo_guardado:		; Busca cual toca y le pone su rutina
	ld a,(077fdh)		;9635   ; la espera entre enemigos
	or a			;9638   ; la espera entre enemigos: es cero?
	scf			;9639   ; acarreo: enemigo_guardado dice que no
	ret nz			;963a   ; sale de enemigo_guardado si no es cero
	push hl			;963b   ; guarda HL: el bucle lo gasta
	ld hl,077e0h		;963c   ; la lista de enemigos
	ld b,00eh		;963f   ; 14 vueltas
enemigo_guardado_1:
	ld a,(hl)			;9641   ; lee la lista de enemigos
	cp 001h		;9642   ; la lista de enemigos: 1?
	jr z,enemigo_guardado_2		;9644   ; si: adelante, a 0x964D
	inc hl			;9646   ; HL al byte siguiente de la lista de enemigos
	inc hl			;9647   ; HL al byte siguiente de la lista de enemigos
	djnz enemigo_guardado_1		;9648   ; repite desde 0x9641, 14 vueltas
	pop hl			;964a   ; HL otra vez, como en 0x963B
	scf			;964b   ; acarreo: enemigo_guardado dice que no
	ret			;964c   ; sale con acarreo de enemigo_guardado
enemigo_guardado_2:
	ld (hl),003h		;964d   ; 3, en la lista de enemigos
	inc hl			;964f   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9650   ; E, de la lista de enemigos
	ld a,00fh		;9651   ; 0x0F menos 14 vueltas
	sub b			;9653   ; 0x0F menos 14 vueltas - 14 vueltas
	ld c,a			;9654   ; 0x0F menos 14 vueltas - 14 vueltas, a C
	ld b,000h		;9655   ; B a cero: solo cuenta C
	ld hl,0966ch		;9657   ; quince
	add hl,bc			;965a   ; quince + BC
	add hl,bc			;965b   ; quince + BC
	ld c,(hl)			;965c   ; C, byte bajo de quince
	inc hl			;965d   ; HL al byte siguiente de quince
	ld b,(hl)			;965e   ; B, byte alto de quince
	pop hl			;965f   ; saca HL, que se guardo antes de llegar aqui
	ld (hl),c			;9660   ; guarda quince
	inc hl			;9661   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9662   ; guarda quince
	ld bc,00009h		;9663   ; 9: para sumarlo
	add hl,bc			;9666   ; HL + 9: para sumarlo
	ld (hl),a			;9667   ; lo guarda donde apunta HL
	inc hl			;9668   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;9669   ; guarda la lista de enemigos en 9: para sumarlo
	scf			;966a   ; acarreo: enemigo_guardado dice que no
	ret			;966b   ; sale con acarreo de enemigo_guardado

; ----------------------------------------------------------------------
; DATOS rutina_de_cada_enemigo: Quince
;   0x966c..0x968a  (30 bytes)
DATA_rutina_de_cada_enemigo:
	defb 000h,000h,0fdh,096h,0fdh,096h,0fdh,096h,02ch,098h,02ch,098h,00ah,09ah,00ah,09ah	; 966c  ........,.,.....
	defb 00ah,09ah,0a9h,09bh,0a9h,09bh,0a9h,09bh,0d6h,09ch,027h,099h,027h,099h	; 967c  ..........'.'.

; ======================================================================
; CODIGO 0x968a..0x96c6  (60 bytes)
; ======================================================================


enemigo_que_se_guarda:		; Enemigo que se guarda
	ld de,09635h		;968a   ; la rutina: busca cual toca y le pone su rutina
	push hl			;968d   ; guarda HL: hace falta para otra cosa
	ld (hl),e			;968e   ; guarda busca cual toca y le pone su rutina, byte bajo
	inc hl			;968f   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9690   ; guarda busca cual toca y le pone su rutina, byte alto
	ld bc,00009h		;9691   ; 9: para sumarlo
	add hl,bc			;9694   ; HL + 9: para sumarlo
	ld a,(hl)			;9695   ; lee el byte que toca
	dec a			;9696   ; 9: para sumarlo - 1
	add a,a			;9697   ; 9: para sumarlo + 9: para sumarlo
	ld hl,077e0h		;9698   ; la lista de enemigos
	ld c,a			;969b   ; 9: para sumarlo + 9: para sumarlo, a C
	add hl,bc			;969c   ; la lista de enemigos + BC
	ld a,(hl)			;969d   ; lee la lista de enemigos
	and 001h		;969e   ; la lista de enemigos: solo los bits de 1
	ld (hl),a			;96a0   ; lo guarda en la lista de enemigos
	pop hl			;96a1   ; HL otra vez, como en 0x968D
	ret			;96a2   ; fin de enemigo_que_se_guarda
enemigo_que_explota:		; Enemigo que explota
	ld bc,0000ah		;96a3   ; 10: para sumarlo
	add hl,bc			;96a6   ; HL + 10: para sumarlo
	ld a,(hl)			;96a7   ; lee el byte que toca
	push hl			;96a8   ; guarda HL: hace falta para otra cosa
	ld hl,096cbh		;96a9   ; 0x96CB: a lo que se suma
	ld c,a			;96ac   ; 10: para sumarlo, a C
	add hl,bc			;96ad   ; 0x96CB: a lo que se suma + BC
	ld a,(hl)			;96ae   ; lee el byte que toca
	pop hl			;96af   ; HL otra vez, como en 0x96A8
	dec hl			;96b0   ; HL, al byte de antes
	dec hl			;96b1   ; HL, al byte de antes
	dec hl			;96b2   ; HL, al byte de antes
	ld (hl),a			;96b3   ; lo guarda donde apunta HL
	ld c,005h		;96b4
	add hl,bc			;96b6   ; HL + BC
	ld (hl),e			;96b7
	inc hl			;96b8   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;96b9
	ld c,00ch		;96ba
	sbc hl,bc		;96bc   ; HL - BC
	ld de,096dah		;96be   ; la rutina: pinta la explosion
	ld (hl),d			;96c1   ; guarda pinta la explosion, byte alto
	dec hl			;96c2   ; HL, al byte de antes
	ld (hl),e			;96c3   ; guarda pinta la explosion, byte bajo
	jr $+22		;96c4   ; pinta la explosion

; ----------------------------------------------------------------------
; DATOS explosion_de_cada_enemigo: Que animacion le toca
;   0x96c6..0x96da  (20 bytes)
DATA_explosion_de_cada_enemigo:
	defb 0cdh,009h,0a0h,037h,0c9h,000h,011h,011h,011h,016h,016h,01bh,01bh,01bh,01fh,01fh	; 96c6  ...7............
	defb 01fh,027h,023h,023h	; 96d6

; ======================================================================
; CODIGO 0x96da..0x9b89  (1199 bytes)
; ======================================================================


pinta_la_explosion:		; Pinta la explosion
	inc hl			;96da   ; HL al byte siguiente, para la proxima
	inc hl			;96db   ; HL al byte siguiente, para la proxima
	inc hl			;96dc   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;96dd   ; lee el byte que toca
	add a,00ah		;96de   ; A + 0x0A
	ld (hl),a			;96e0   ; lo guarda donde apunta HL
	cp 080h		;96e1   ; 0x80?
	jr nc,vuelve_a_su_dibujo		;96e3   ; no: vuelve a su dibujo
	dec hl			;96e5   ; HL, al byte de antes
	dec hl			;96e6   ; HL, al byte de antes
	dec hl			;96e7   ; HL, al byte de antes
	call apunta_una_ficha_de_mas		;96e8   ; apunta una ficha de mas
	scf			;96eb   ; acarreo: pinta_la_explosion dice que no
	ret			;96ec   ; sale con acarreo de pinta_la_explosion
vuelve_a_su_dibujo:		; Vuelve a su dibujo
	ld bc,00009h		;96ed   ; 9: para sumarlo
	add hl,bc			;96f0   ; HL + 9: para sumarlo
	ld e,(hl)			;96f1   ; E, byte bajo de la direccion leida
	inc hl			;96f2   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;96f3   ; D, byte alto de la direccion leida
	ld c,00dh		;96f4
	sbc hl,bc		;96f6   ; 9: para sumarlo - BC
	ld (hl),e			;96f8   ; guarda 9: para sumarlo en 9: para sumarlo
	inc hl			;96f9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;96fa   ; guarda 9: para sumarlo en 9: para sumarlo
	scf			;96fb   ; acarreo: vuelve_a_su_dibujo dice que no
	ret			;96fc   ; sale con acarreo de vuelve_a_su_dibujo
aparece_el_que_pega:		; Aparece el que pega
	ld a,(077fdh)		;96fd   ; la espera entre enemigos
	or a			;9700   ; la espera entre enemigos: es cero?
	scf			;9701   ; acarreo: aparece_el_que_pega dice que no
	ret nz			;9702   ; sale de aparece_el_que_pega si no es cero
	ld bc,0000bh		;9703   ; 11: para sumarlo
	add hl,bc			;9706   ; HL + 11: para sumarlo
	ld a,(hl)			;9707   ; lee el byte que toca
	inc hl			;9708   ; HL al byte siguiente, para la proxima
	and 001h		;9709   ; 11: para sumarlo: solo los bits de 1
	ld a,001h		;970b   ; 1, para guardarlo donde apunta HL
	jr z,aparece_el_que_pega_1		;970d   ; si: adelante, a 0x9711: numero al azar
	ld a,003h		;970f   ; 3, para guardarlo donde apunta HL
aparece_el_que_pega_1:
	ld (hl),a			;9711   ; lo guarda donde apunta HL
	dec hl			;9712   ; HL, al byte de antes de 11: para sumarlo
	call numero_al_azar		;9713   ; numero al azar
	ld a,b			;9716
	and (hl)			;9717
	scf			;9718   ; acarreo: aparece_el_que_pega dice que no
	ret nz			;9719   ; sale de aparece_el_que_pega si no es cero
	ld a,(hl)			;971a   ; lee el byte que toca
	and 003h		;971b   ; A: solo los bits de 3
	jr nz,aparece_el_que_pega_2		;971d   ; no: adelante, a 0x9725
	call z,numero_al_azar		;971f   ; numero al azar
	ld a,c			;9722
	and 002h		;9723   ; A: solo los bits de 2
aparece_el_que_pega_2:
	push af			;9725   ; guarda A y banderas mientras llama a siguiente_dibujo
	dec hl			;9726   ; HL, al byte de antes
	dec hl			;9727   ; HL, al byte de antes
	ld a,039h		;9728   ; 0x39, para guardarlo donde apunta HL
	ld (hl),a			;972a   ; lo guarda donde apunta HL
	dec hl			;972b   ; HL, al byte de antes
	ld (hl),a			;972c   ; lo guarda donde apunta HL
	call siguiente_dibujo		;972d   ; de la lista de su animacion
	dec hl			;9730   ; HL, al byte de antes
	ld (hl),a			;9731   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;9732   ; HL, al byte de antes
	dec hl			;9733   ; HL, al byte de antes
	ld a,(07718h)		;9734   ; la altura del suelo
	sub 030h		;9737   ; la altura del suelo - 0x30
	ld d,a			;9739   ; la altura del suelo, a D
	pop af			;973a   ; A y banderas otra vez, como en 0x9725
	and 001h		;973b   ; A: solo los bits de 1
	ld (hl),a			;973d   ; lo guarda donde apunta HL
	dec hl			;973e   ; HL, al byte de antes
	jr z,aparece_el_que_pega_3		;973f   ; si: adelante, a 0x974A: busca sitio por la izquierda
	call busca_sitio_por_la_derecha		;9741   ; busca sitio por la derecha
	scf			;9744   ; acarreo: aparece_el_que_pega dice que no
	ret z			;9745   ; sale de aparece_el_que_pega si es cero: busca sitio por la derecha
	ld e,01bh		;9746
	jr aparece_el_que_pega_4		;9748   ; adelante, a 0x9751: la columna de la camara
aparece_el_que_pega_3:
	call busca_sitio_por_la_izquierda		;974a   ; busca sitio por la izquierda
	scf			;974d   ; acarreo: aparece_el_que_pega dice que no
	ret z			;974e   ; sale de aparece_el_que_pega si es cero: busca sitio por la izquierda
	ld e,0fdh		;974f
aparece_el_que_pega_4:
	ld a,(07727h)		;9751   ; la columna de la camara
	add a,e			;9754   ; la columna de la camara + E
	ld e,a			;9755
	ld a,(07728h)		;9756   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;9759   ; si se pasa de columna
	ld (hl),a			;975c   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;975d   ; HL, al byte de antes
	ld (hl),d			;975e
	dec hl			;975f   ; HL, al byte de antes
	ld (hl),e			;9760
	dec hl			;9761   ; HL, al byte de antes
	ld de,el_que_pega		;9762   ; la rutina: el que pega
	ld (hl),d			;9765   ; guarda el que pega, byte alto
	dec hl			;9766   ; HL, al byte de antes
	ld (hl),e			;9767   ; guarda el que pega, byte bajo
	ld a,00bh		;9768   ; 0x0B, para la espera entre enemigos
	ld (077fdh),a		;976a   ; guarda la espera entre enemigos
	ret			;976d   ; fin de aparece_el_que_pega
el_que_pega:		; El que pega
	call que_toca_un_enemigo		;976e   ; tu golpe, tu disparo o el suelo
	jr nz,el_que_pega_1		;9771   ; no: adelante, a 0x977E
	ld bc,00007h		;9773   ; 7: para sumarlo
	add hl,bc			;9776   ; HL + 7: para sumarlo
	ld (hl),011h		;9777   ; 0x11, en 7: para sumarlo
	sbc hl,bc		;9779   ; 7: para sumarlo - 7: para sumarlo
	jp le_das_a_un_enemigo		;977b   ; le das a un enemigo
el_que_pega_1:
	push hl			;977e   ; guarda HL mientras llama a columna_en_la_ventana
	inc hl			;977f   ; HL al byte siguiente, para la proxima
	inc hl			;9780   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9781
	inc hl			;9782   ; HL al byte siguiente, para la proxima
	inc hl			;9783   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9784   ; lee el byte que toca: columna en la ventana
	call columna_en_la_ventana		;9785   ; columna en la ventana
	ld c,e			;9788
	ld b,d			;9789
	ld a,(075cch)		;978a   ; la pantalla de Lorna
	ld de,(075cah)		;978d   ; la columna de Lorna
	call columna_en_la_ventana		;9791   ; columna en la ventana
	pop hl			;9794   ; HL otra vez: esta por detras de la ventana: se vuelve
	ld a,c			;9795
	or a			;9796   ; sin acarreo
	jp m,el_que_pega_3		;9797   ; esta por detras de la ventana: se vuelve
	ld a,c			;979a
	cp e			;979b
	jr nc,el_que_pega_4		;979c   ; no: adelante, a 0x97C3
	ld a,c			;979e
	add a,004h		;979f   ; A + 4
	cp e			;97a1
	jr nc,el_que_pega_6		;97a2   ; no: adelante, a 0x97E1: numero al azar
	add a,002h		;97a4   ; A + 2
	cp e			;97a6
	jr c,el_que_pega_3		;97a7   ; si: adelante, a 0x97B8
	call numero_al_azar		;97a9   ; numero al azar
	ld a,b			;97ac
	and 003h		;97ad   ; A: solo los bits de 3
	jr z,el_que_pega_3		;97af   ; si: adelante, a 0x97B8
el_que_pega_2:
	ld bc,00007h		;97b1   ; 7: para sumarlo
	add hl,bc			;97b4   ; HL + 7: para sumarlo
	ld (hl),011h		;97b5   ; 0x11, en 7: para sumarlo
	ret			;97b7   ; fin de el_que_pega
el_que_pega_3:
	ld bc,0000dh		;97b8   ; 13: para sumarlo
	add hl,bc			;97bb   ; HL + 13: para sumarlo
	ld (hl),006h		;97bc   ; 6, en 13: para sumarlo
	sbc hl,bc		;97be   ; 13: para sumarlo - 13: para sumarlo
	jp mira_si_le_das_y_anda		;97c0   ; mira si le das y anda
el_que_pega_4:
	ld a,e			;97c3
	add a,006h		;97c4   ; A + 6
	cp c			;97c6
	jr c,el_que_pega_5		;97c7   ; si: adelante, a 0x97D6
	add a,0feh		;97c9   ; A + 0xFE
	cp c			;97cb
	jr nc,el_que_pega_8		;97cc   ; no: adelante, a 0x97F3: numero al azar
	call numero_al_azar		;97ce   ; numero al azar
	ld a,b			;97d1
	and 003h		;97d2   ; A: solo los bits de 3
	jr nz,el_que_pega_2		;97d4   ; no: atras, a 0x97B1
el_que_pega_5:
	ld bc,0000dh		;97d6   ; 13: para sumarlo
	add hl,bc			;97d9   ; HL + 13: para sumarlo
	ld (hl),0fbh		;97da   ; 0xFB, en 13: para sumarlo
	sbc hl,bc		;97dc   ; 13: para sumarlo - 13: para sumarlo
	jp mira_si_le_das_y_anda		;97de   ; mira si le das y anda
el_que_pega_6:
	jr nz,el_que_pega_7		;97e1   ; no: adelante, a 0x97EB
	call numero_al_azar		;97e3   ; numero al azar
	ld a,b			;97e6
	and 003h		;97e7   ; A: solo los bits de 3
	jr z,el_que_pega_3		;97e9   ; si: atras, a 0x97B8
el_que_pega_7:
	ld bc,00005h		;97eb   ; 5: para sumarlo
	add hl,bc			;97ee   ; HL + 5: para sumarlo
	ld (hl),000h		;97ef   ; 0, en 5: para sumarlo
	jr el_que_pega_10		;97f1   ; adelante, a 0x9803: la cuenta de cuadros
el_que_pega_8:
	jr nz,el_que_pega_9		;97f3   ; no: adelante, a 0x97FD: la cuenta de cuadros
	call numero_al_azar		;97f5   ; numero al azar
	ld a,b			;97f8
	and 003h		;97f9   ; A: solo los bits de 3
	jr z,el_que_pega_5		;97fb   ; si: atras, a 0x97D6
el_que_pega_9:
	ld bc,00005h		;97fd   ; 5: para sumarlo
	add hl,bc			;9800   ; HL + 5: para sumarlo
	ld (hl),001h		;9801   ; 1, en 5: para sumarlo
el_que_pega_10:
	ld a,(07ec4h)		;9803   ; la cuenta de cuadros
	and 004h		;9806   ; la cuenta de cuadros: solo los bits de 4
	ret nz			;9808   ; sale de el_que_pega si no es cero: la cuenta de cuadros
	call numero_al_azar		;9809   ; numero al azar
	ld a,b			;980c
	and 003h		;980d   ; A: solo los bits de 3
	ld a,011h		;980f
	jr nz,el_que_pega_11		;9811   ; no: adelante, a 0x9828
	ld a,c			;9813
	and 001h		;9814   ; A: solo los bits de 1
	ld a,015h		;9816
	jr nz,el_que_pega_11		;9818   ; no: adelante, a 0x9828
	inc hl			;981a   ; HL al byte siguiente, para la proxima
	inc hl			;981b   ; HL al byte siguiente, que es el que toca
	ld a,014h		;981c
	cp (hl)			;981e
	ret z			;981f   ; sale de el_que_pega si es igual
	ld (hl),a			;9820   ; lo guarda donde apunta HL
	ld a,003h		;9821
	call pide_un_sonido		;9823   ; si no suena otro de mas prisa
	and a			;9826   ; sale sin acarreo, y con Z si A es cero
	ret			;9827   ; sale con Z si A es cero, y sin acarreo de el_que_pega
el_que_pega_11:
	inc hl			;9828   ; HL al byte siguiente, para la proxima
	inc hl			;9829   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;982a   ; lo guarda donde apunta HL
	ret			;982b   ; fin de el_que_pega
aparece_el_del_agujero:		; Aparece el del agujero
	ld bc,0000ah		;982c   ; 10: para sumarlo
	add hl,bc			;982f   ; HL + 10: para sumarlo
	ld a,(hl)			;9830   ; lee el byte que toca
	sbc hl,bc		;9831   ; 10: para sumarlo - 10: para sumarlo
	dec a			;9833   ; 10: para sumarlo - 1
	add a,a			;9834   ; 10: para sumarlo + 10: para sumarlo
	ex de,hl			;9835   ; HL pasa a DE, y al reves
	ld c,a			;9836   ; 10: para sumarlo + 10: para sumarlo, a C
	ld hl,077e0h		;9837   ; la lista de enemigos
	add hl,bc			;983a   ; la lista de enemigos + BC
	ld (hl),002h		;983b   ; 2, en la lista de enemigos
	ex de,hl			;983d   ; HL pasa a DE: la lista de enemigos
	ld a,(07731h)		;983e   ; la pantalla que se trae
	ld c,a			;9841   ; la pantalla que se trae, a C
	ld a,(07724h)		;9842   ; el ultimo enemigo del agujero
	cp c			;9845   ; el ultimo enemigo del agujero, contra la pantalla que se trae
	jp nc,enemigo_que_se_guarda		;9846   ; no: enemigo que se guarda
	ld bc,0000bh		;9849   ; 11: para sumarlo
	add hl,bc			;984c   ; 10: para sumarlo + 11: para sumarlo
	ld e,(hl)			;984d   ; E, de 10: para sumarlo
	inc hl			;984e   ; HL al byte siguiente, que es el que toca
	ld (hl),004h		;984f   ; 4, en 10: para sumarlo
	ld c,007h		;9851
	sbc hl,bc		;9853   ; 10: para sumarlo - BC
	ld (hl),001h		;9855   ; 1, en 10: para sumarlo
	dec hl			;9857   ; HL, al byte de antes de 10: para sumarlo
	ld a,(07731h)		;9858   ; la pantalla que se trae
	ld (hl),a			;985b   ; lo guarda donde apunta HL: la pantalla que se trae
	dec hl			;985c   ; HL, al byte de antes de 10: para sumarlo
	ld a,(07718h)		;985d   ; la altura del suelo
	sub 030h		;9860   ; la altura del suelo - 0x30
	ld (hl),a			;9862   ; lo guarda donde apunta HL: la altura del suelo
	dec hl			;9863   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),e			;9864   ; guarda 10: para sumarlo en 10: para sumarlo
	dec hl			;9865   ; HL, al byte de antes de 10: para sumarlo
	ld de,el_del_agujero		;9866   ; la rutina: el del agujero
	ld (hl),d			;9869   ; guarda el del agujero, byte alto en 10: para sumarlo
	dec hl			;986a   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),e			;986b   ; guarda el del agujero, byte bajo en 10: para sumarlo
	scf			;986c   ; acarreo: aparece_el_del_agujero dice que no
	ret			;986d   ; sale con acarreo de aparece_el_del_agujero
el_del_agujero:		; El del agujero
	call que_toca_un_enemigo		;986e   ; tu golpe, tu disparo o el suelo
	jr nz,el_del_agujero_1		;9871   ; no: adelante, a 0x9891
	cp 000h		;9873   ; 0?
	scf			;9875   ; acarreo: el_del_agujero dice que no
	ret z			;9876   ; sale de el_del_agujero si es cero
	cp 008h		;9877   ; 8?
	scf			;9879   ; acarreo: el_del_agujero dice que no
	ret z			;987a   ; sale de el_del_agujero si es cero
	ex af,af'			;987b   ; guarda A en el otro juego: la figura de Lorna
	ld a,(075cfh)		;987c   ; la figura de Lorna
	cp 00ah		;987f   ; la figura de Lorna: 0x0A?
	jr z,el_del_agujero_1		;9881   ; si: adelante, a 0x9891
	ld bc,00004h		;9883   ; 4: para sumarlo
	add hl,bc			;9886   ; HL + 4: para sumarlo
	ld a,(hl)			;9887   ; lee el byte que toca: el ultimo enemigo del agujero
	ld (07724h),a		;9888   ; guarda el ultimo enemigo del agujero
	sbc hl,bc		;988b   ; 4: para sumarlo - 4: para sumarlo
	ex af,af'			;988d   ; recupera el A guardado
	jp le_das_a_un_enemigo		;988e   ; le das a un enemigo
el_del_agujero_1:
	inc hl			;9891   ; HL al byte siguiente, para la proxima
	inc hl			;9892   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9893
	inc hl			;9894   ; HL al byte siguiente, para la proxima
	inc hl			;9895   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9896   ; lee el byte que toca
	ld bc,00003h		;9897   ; 3: para sumarlo
	add hl,bc			;989a   ; HL + 3: para sumarlo
	ld (hl),016h		;989b   ; 0x16, en 3: para sumarlo
	ld c,007h		;989d
	sbc hl,bc		;989f   ; 3: para sumarlo - BC
	call columna_en_la_ventana		;98a1   ; columna en la ventana
	ld a,e			;98a4
	cp 018h		;98a5   ; 0x18?
	ret nc			;98a7   ; sale de el_del_agujero si es mayor o igual
	ld c,e			;98a8
	ld b,d			;98a9
	ld a,(075cch)		;98aa   ; la pantalla de Lorna
	ld de,(075cah)		;98ad   ; la columna de Lorna
	call columna_en_la_ventana		;98b1   ; columna en la ventana
	ld a,c			;98b4
	sub e			;98b5
	cp 003h		;98b6   ; 3?
	jr c,el_del_agujero_2		;98b8   ; si: adelante, a 0x98C5: numero al azar
	call numero_al_azar		;98ba   ; numero al azar
	ld a,b			;98bd
	and 002h		;98be   ; A: solo los bits de 2
	ret nz			;98c0   ; sale de el_del_agujero si no es cero
	ld a,046h		;98c1
	jr el_del_agujero_3		;98c3   ; adelante, a 0x98CE: la rutina: ataca desde el agujero
el_del_agujero_2:
	call numero_al_azar		;98c5   ; numero al azar
	ld a,b			;98c8
	and 004h		;98c9   ; A: solo los bits de 4
	ret nz			;98cb   ; sale de el_del_agujero si no es cero
	ld a,03eh		;98cc   ; 0x3E, para guardarlo donde apunta HL
el_del_agujero_3:
	ld de,ataca_desde_el_agujero		;98ce   ; la rutina: ataca desde el agujero
	ld (hl),e			;98d1   ; guarda ataca desde el agujero, byte bajo
	inc hl			;98d2   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;98d3   ; guarda ataca desde el agujero, byte alto
	ld bc,00008h		;98d4   ; 8: para sumarlo
	add hl,bc			;98d7   ; HL + 8: para sumarlo
	ld (hl),a			;98d8   ; lo guarda donde apunta HL
	dec hl			;98d9   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;98da   ; lo guarda donde apunta HL
	call siguiente_dibujo		;98db   ; de la lista de su animacion
	dec hl			;98de   ; HL, al byte de antes
	ld (hl),a			;98df   ; lo guarda donde apunta HL: de la lista de su animacion
	and a			;98e0   ; sale sin acarreo, y con Z si A es cero
	ret			;98e1   ; sale con Z si A es cero, y sin acarreo de el_del_agujero
ataca_desde_el_agujero:		; Ataca desde el agujero
	ld a,(075cfh)		;98e2   ; la figura de Lorna
	cp 00ah		;98e5   ; la figura de Lorna: 0x0A?
	jr z,ataca_desde_el_agujero_1		;98e7   ; si: adelante, a 0x98FD: de la lista de su animacion
	call que_toca_un_enemigo		;98e9   ; tu golpe, tu disparo o el suelo
	jr nz,ataca_desde_el_agujero_1		;98ec   ; no: adelante, a 0x98FD: de la lista de su animacion
	ex af,af'			;98ee   ; guarda A en el otro juego
	ld bc,00004h		;98ef   ; 4: para sumarlo
	add hl,bc			;98f2   ; HL + 4: para sumarlo
	ld a,(hl)			;98f3   ; lee el byte que toca: el ultimo enemigo del agujero
	ld (07724h),a		;98f4   ; guarda el ultimo enemigo del agujero
	sbc hl,bc		;98f7   ; 4: para sumarlo - 4: para sumarlo
	ex af,af'			;98f9   ; recupera el A guardado
	jp z,le_das_a_un_enemigo		;98fa   ; si: le das a un enemigo
ataca_desde_el_agujero_1:
	ld bc,00008h		;98fd   ; 8: para sumarlo
	add hl,bc			;9900   ; 4: para sumarlo + 8: para sumarlo
	call siguiente_dibujo		;9901   ; de la lista de su animacion
	dec hl			;9904   ; HL, al byte de antes
	ld c,(hl)			;9905
	ld (hl),a			;9906   ; lo guarda donde apunta HL: de la lista de su animacion
	jr c,ataca_desde_el_agujero_2		;9907   ; si: adelante, a 0x9919: la rutina: el del agujero
	cp 018h		;9909   ; 0x18?
	scf			;990b   ; acarreo: ataca_desde_el_agujero dice que no
	ccf			;990c   ; el acarreo, del reves: ahora avisa de lo contrario
	ret nz			;990d   ; sale de ataca_desde_el_agujero si no es cero
	cp c			;990e
	scf			;990f   ; acarreo: ataca_desde_el_agujero dice que no
	ccf			;9910   ; el acarreo, del reves: ahora avisa de lo contrario
	ret z			;9911   ; sale de ataca_desde_el_agujero si es cero
	ld a,005h		;9912
	call pide_un_sonido		;9914   ; si no suena otro de mas prisa
	and a			;9917   ; sale sin acarreo, y con Z si A es cero
	ret			;9918   ; sale con Z si A es cero, y sin acarreo de ataca_desde_el_agujero
ataca_desde_el_agujero_2:
	ld bc,00007h		;9919   ; 7: para restarlo
	and a			;991c   ; quita el acarreo antes de restar
	sbc hl,bc		;991d   ; HL - 7: para restarlo
	ld de,el_del_agujero		;991f   ; la rutina: el del agujero
	ld (hl),e			;9922   ; guarda el del agujero, byte bajo
	inc hl			;9923   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9924   ; guarda el del agujero, byte alto
	and a			;9925   ; sale sin acarreo, y con Z si A es cero
	ret			;9926   ; sale con Z si A es cero, y sin acarreo de ataca_desde_el_agujero
aparece_el_que_brota:		; Aparece el que brota
	ld bc,0000ah		;9927   ; 10: para sumarlo
	add hl,bc			;992a   ; HL + 10: para sumarlo
	ld a,(hl)			;992b   ; lee el byte que toca
	sbc hl,bc		;992c   ; 10: para sumarlo - 10: para sumarlo
	dec a			;992e   ; 10: para sumarlo - 1
	add a,a			;992f   ; 10: para sumarlo + 10: para sumarlo
	ex de,hl			;9930   ; HL pasa a DE, y al reves
	ld c,a			;9931   ; 10: para sumarlo + 10: para sumarlo, a C
	ld hl,077e0h		;9932   ; la lista de enemigos
	add hl,bc			;9935   ; la lista de enemigos + BC
	ld (hl),002h		;9936   ; 2, en la lista de enemigos
	ex de,hl			;9938   ; HL pasa a DE: la lista de enemigos
	ld a,(07731h)		;9939   ; la pantalla que se trae
	ld c,a			;993c   ; la pantalla que se trae, a C
	ld a,(07724h)		;993d   ; el ultimo enemigo del agujero
	cp c			;9940   ; el ultimo enemigo del agujero, contra la pantalla que se trae
	jp nc,enemigo_que_se_guarda		;9941   ; no: enemigo que se guarda
	ld bc,0000bh		;9944   ; 11: para sumarlo
	add hl,bc			;9947   ; 10: para sumarlo + 11: para sumarlo
	ld e,(hl)			;9948   ; E, de 10: para sumarlo
	inc hl			;9949   ; HL al byte siguiente, que es el que toca
	ld (hl),004h		;994a   ; 4, en 10: para sumarlo
	ld c,007h		;994c
	sbc hl,bc		;994e   ; 10: para sumarlo - BC
	ld (hl),001h		;9950   ; 1, en 10: para sumarlo
	dec hl			;9952   ; HL, al byte de antes de 10: para sumarlo
	ld a,(07731h)		;9953   ; la pantalla que se trae
	ld (hl),a			;9956   ; lo guarda donde apunta HL: la pantalla que se trae
	dec hl			;9957   ; HL, al byte de antes de 10: para sumarlo
	ld a,(07718h)		;9958   ; la altura del suelo
	sub 030h		;995b   ; la altura del suelo - 0x30
	ld (hl),a			;995d   ; lo guarda donde apunta HL: la altura del suelo
	dec hl			;995e   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),e			;995f   ; guarda 10: para sumarlo en 10: para sumarlo
	dec hl			;9960   ; HL, al byte de antes de 10: para sumarlo
	ld de,el_que_brota		;9961   ; la rutina: el que brota
	ld (hl),d			;9964   ; guarda el que brota, byte alto en 10: para sumarlo
	dec hl			;9965   ; HL, al byte de antes de 10: para sumarlo
	ld (hl),e			;9966   ; guarda el que brota, byte bajo en 10: para sumarlo
	ret			;9967   ; fin de aparece_el_que_brota
el_que_brota:		; El que brota
	call que_toca_un_enemigo		;9968   ; tu golpe, tu disparo o el suelo
	jr nz,el_que_brota_1		;996b   ; no: adelante, a 0x998B
	cp 000h		;996d   ; 0?
	scf			;996f   ; acarreo: el_que_brota dice que no
	ret z			;9970   ; sale de el_que_brota si es cero
	cp 008h		;9971   ; 8?
	scf			;9973   ; acarreo: el_que_brota dice que no
	ret z			;9974   ; sale de el_que_brota si es cero
	ex af,af'			;9975   ; guarda A en el otro juego: la figura de Lorna
	ld a,(075cfh)		;9976   ; la figura de Lorna
	cp 00ah		;9979   ; la figura de Lorna: 0x0A?
	jr z,el_que_brota_1		;997b   ; si: adelante, a 0x998B
	ld bc,00004h		;997d   ; 4: para sumarlo
	add hl,bc			;9980   ; HL + 4: para sumarlo
	ld a,(hl)			;9981   ; lee el byte que toca: el ultimo enemigo del agujero
	ld (07724h),a		;9982   ; guarda el ultimo enemigo del agujero
	sbc hl,bc		;9985   ; 4: para sumarlo - 4: para sumarlo
	ex af,af'			;9987   ; recupera el A guardado
	jp le_das_a_un_enemigo		;9988   ; le das a un enemigo
el_que_brota_1:
	inc hl			;998b   ; HL al byte siguiente, para la proxima
	inc hl			;998c   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;998d
	inc hl			;998e   ; HL al byte siguiente, para la proxima
	inc hl			;998f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9990   ; lee el byte que toca
	ld bc,00003h		;9991   ; 3: para sumarlo
	add hl,bc			;9994   ; HL + 3: para sumarlo
	ld (hl),023h		;9995   ; 0x23, en 3: para sumarlo
	ld c,007h		;9997
	sbc hl,bc		;9999   ; 3: para sumarlo - BC
	call columna_en_la_ventana		;999b   ; columna en la ventana
	ld a,e			;999e
	cp 018h		;999f   ; 0x18?
	ret nc			;99a1   ; sale de el_que_brota si es mayor o igual
	ld c,e			;99a2
	ld b,d			;99a3
	ld a,(075cch)		;99a4   ; la pantalla de Lorna
	ld de,(075cah)		;99a7   ; la columna de Lorna
	call columna_en_la_ventana		;99ab   ; columna en la ventana
	ld a,c			;99ae
	sub e			;99af
	cp 006h		;99b0   ; 6?
	ret nc			;99b2   ; sale de el_que_brota si es mayor o igual
	call numero_al_azar		;99b3   ; numero al azar
	ld a,b			;99b6
	and 004h		;99b7   ; A: solo los bits de 4
	ld a,076h		;99b9
	jr z,el_que_brota_2		;99bb   ; si: adelante, a 0x99C3: la rutina: ataca al brotar
	ld a,c			;99bd
	and 004h		;99be   ; A: solo los bits de 4
	ret nz			;99c0   ; sale de el_que_brota si no es cero
	ld a,083h		;99c1   ; 0x83, para guardarlo donde apunta HL
el_que_brota_2:
	ld de,ataca_al_brotar		;99c3   ; la rutina: ataca al brotar
	ld (hl),e			;99c6   ; guarda ataca al brotar, byte bajo
	inc hl			;99c7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;99c8   ; guarda ataca al brotar, byte alto
	ld bc,00008h		;99c9   ; 8: para sumarlo
	add hl,bc			;99cc   ; HL + 8: para sumarlo
	ld (hl),a			;99cd   ; lo guarda donde apunta HL
	dec hl			;99ce   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),a			;99cf   ; lo guarda donde apunta HL
	call siguiente_dibujo		;99d0   ; de la lista de su animacion
	dec hl			;99d3   ; HL, al byte de antes
	ld (hl),a			;99d4   ; lo guarda donde apunta HL: de la lista de su animacion
	and a			;99d5   ; sale sin acarreo, y con Z si A es cero
	ret			;99d6   ; sale con Z si A es cero, y sin acarreo de el_que_brota
ataca_al_brotar:		; Ataca al brotar
	ld a,(075cfh)		;99d7   ; la figura de Lorna
	cp 00ah		;99da   ; la figura de Lorna: 0x0A?
	jr z,ataca_al_brotar_1		;99dc   ; si: adelante, a 0x99F2: de la lista de su animacion
	call que_toca_un_enemigo		;99de   ; tu golpe, tu disparo o el suelo
	jr nz,ataca_al_brotar_1		;99e1   ; no: adelante, a 0x99F2: de la lista de su animacion
	ex af,af'			;99e3   ; guarda A en el otro juego
	ld bc,00004h		;99e4   ; 4: para sumarlo
	add hl,bc			;99e7   ; HL + 4: para sumarlo
	ld a,(hl)			;99e8   ; lee el byte que toca: el ultimo enemigo del agujero
	ld (07724h),a		;99e9   ; guarda el ultimo enemigo del agujero
	sbc hl,bc		;99ec   ; 4: para sumarlo - 4: para sumarlo
	ex af,af'			;99ee   ; recupera el A guardado
	jp z,le_das_a_un_enemigo		;99ef   ; si: le das a un enemigo
ataca_al_brotar_1:
	ld bc,00008h		;99f2   ; 8: para sumarlo
	add hl,bc			;99f5   ; 4: para sumarlo + 8: para sumarlo
	call siguiente_dibujo		;99f6   ; de la lista de su animacion
	dec hl			;99f9   ; HL, al byte de antes
	ld (hl),a			;99fa   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;99fb   ; sale de ataca_al_brotar si no hay acarreo: de la lista de su animacion
	ld bc,00007h		;99fc   ; 7: para restarlo
	and a			;99ff   ; quita el acarreo antes de restar
	sbc hl,bc		;9a00   ; HL - 7: para restarlo
	ld de,el_que_brota		;9a02   ; la rutina: el que brota
	ld (hl),e			;9a05   ; guarda el que brota, byte bajo
	inc hl			;9a06   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9a07   ; guarda el que brota, byte alto
	and a			;9a08   ; sale sin acarreo, y con Z si A es cero
	ret			;9a09   ; sale con Z si A es cero, y sin acarreo de ataca_al_brotar
aparece_el_que_salta:		; Aparece el que salta
	ld a,(077fdh)		;9a0a   ; la espera entre enemigos
	or a			;9a0d   ; la espera entre enemigos: es cero?
	scf			;9a0e   ; acarreo: aparece_el_que_salta dice que no
	ret nz			;9a0f   ; sale de aparece_el_que_salta si no es cero
	ld bc,0000bh		;9a10   ; 11: para sumarlo
	add hl,bc			;9a13   ; HL + 11: para sumarlo
	call numero_al_azar		;9a14   ; numero al azar
	and 0fch		;9a17   ; A: solo los bits de 0xFC
	and (hl)			;9a19
	scf			;9a1a   ; acarreo: aparece_el_que_salta dice que no
	ret nz			;9a1b   ; sale de aparece_el_que_salta si no es cero
	ld a,(hl)			;9a1c   ; lee el byte que toca
	and 003h		;9a1d   ; A: solo los bits de 3
	call z,numero_al_azar		;9a1f   ; numero al azar
	and 001h		;9a22   ; A: solo los bits de 1
	push af			;9a24   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0f7h		;9a25   ; 0xF7, para guardarlo donde apunta HL
	jr nz,aparece_el_que_salta_1		;9a27   ; no: adelante, a 0x9A2B
	ld a,009h		;9a29   ; 9, para guardarlo donde apunta HL
aparece_el_que_salta_1:
	inc hl			;9a2b   ; HL al byte siguiente, que es el que toca
	ld (hl),001h		;9a2c
	inc hl			;9a2e   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9a2f   ; lo guarda donde apunta HL
	inc hl			;9a30   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;9a31
	ld bc,00005h		;9a33   ; 5: para restarlo
	sbc hl,bc		;9a36   ; HL - 5: para restarlo
	ld a,067h		;9a38   ; 0x67, para guardarlo donde apunta HL
	ld (hl),a			;9a3a   ; lo guarda donde apunta HL
	dec hl			;9a3b   ; HL, al byte de antes
	ld (hl),a			;9a3c   ; lo guarda donde apunta HL
	call siguiente_dibujo		;9a3d   ; de la lista de su animacion
	dec hl			;9a40   ; HL, al byte de antes
	ld (hl),a			;9a41   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;9a42   ; HL, al byte de antes
	dec hl			;9a43   ; HL, al byte de antes
	dec hl			;9a44   ; HL, al byte de antes
	ld a,(07718h)		;9a45   ; la altura del suelo
	sub 028h		;9a48   ; la altura del suelo - 0x28
	ld d,a			;9a4a   ; la altura del suelo, a D
	pop af			;9a4b   ; A y banderas otra vez: busca sitio por la derecha
	jr z,aparece_el_que_salta_2		;9a4c   ; si: adelante, a 0x9A57: busca sitio por la izquierda
	call busca_sitio_por_la_derecha		;9a4e   ; busca sitio por la derecha
	scf			;9a51   ; acarreo: aparece_el_que_salta dice que no
	ret z			;9a52   ; sale de aparece_el_que_salta si es cero: busca sitio por la derecha
	ld e,01bh		;9a53
	jr aparece_el_que_salta_3		;9a55   ; adelante, a 0x9A5E: la columna de la camara
aparece_el_que_salta_2:
	call busca_sitio_por_la_izquierda		;9a57   ; busca sitio por la izquierda
	scf			;9a5a   ; acarreo: aparece_el_que_salta dice que no
	ret z			;9a5b   ; sale de aparece_el_que_salta si es cero: busca sitio por la izquierda
	ld e,0fdh		;9a5c
aparece_el_que_salta_3:
	ld a,(07727h)		;9a5e   ; la columna de la camara
	add a,e			;9a61   ; la columna de la camara + E
	ld e,a			;9a62
	ld a,(07728h)		;9a63   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;9a66   ; si se pasa de columna
	ld (hl),a			;9a69   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;9a6a   ; HL, al byte de antes
	ld (hl),d			;9a6b
	dec hl			;9a6c   ; HL, al byte de antes
	ld (hl),e			;9a6d
	dec hl			;9a6e   ; HL, al byte de antes
	ld de,el_que_salta		;9a6f   ; la rutina: el que salta
	ld (hl),d			;9a72   ; guarda el que salta, byte alto
	dec hl			;9a73   ; HL, al byte de antes
	ld (hl),e			;9a74   ; guarda el que salta, byte bajo
	ld a,00bh		;9a75   ; 0x0B, para la espera entre enemigos
	ld (077fdh),a		;9a77   ; guarda la espera entre enemigos
	ret			;9a7a   ; fin de aparece_el_que_salta
el_que_salta:		; El que salta
	call que_toca_un_enemigo		;9a7b   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9a7e   ; si: le das a un enemigo
	inc hl			;9a81   ; HL al byte siguiente, para la proxima
	inc hl			;9a82   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9a83
	inc hl			;9a84   ; HL al byte siguiente, para la proxima
	inc hl			;9a85   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9a86   ; lee el byte que toca
	inc hl			;9a87   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9a88   ; guarda A en el otro juego
	ld a,(hl)			;9a89   ; lee el byte que toca
	push af			;9a8a   ; guarda A y banderas mientras llama a columna_en_la_ventana
	ex af,af'			;9a8b   ; recupera el A guardado
	ld bc,00005h		;9a8c   ; 5: para restarlo
	and a			;9a8f   ; quita el acarreo antes de restar
	sbc hl,bc		;9a90   ; HL - 5: para restarlo
	call columna_en_la_ventana		;9a92   ; columna en la ventana
	ld c,e			;9a95
	ld b,d			;9a96
	ld a,(075cch)		;9a97   ; la pantalla de Lorna
	ld de,(075cah)		;9a9a   ; la columna de Lorna
	call columna_en_la_ventana		;9a9e   ; columna en la ventana
	pop af			;9aa1   ; A y banderas otra vez: si se pulsa derecha
	or a			;9aa2   ; A es cero?
	jr nz,mira_si_salta_a_la_izquierda		;9aa3   ; no: mira si salta a la izquierda
	ld a,(0c362h)		;9aa5   ; si se pulsa derecha
	add a,c			;9aa8   ; si se pulsa derecha + C
	cp e			;9aa9
	jp nc,mira_si_le_das_y_anda		;9aaa   ; no: mira si le das y anda
	add a,007h		;9aad   ; A + 7
	cp e			;9aaf
	jp c,mira_si_le_das_y_anda		;9ab0   ; si: mira si le das y anda
	ld bc,00010h		;9ab3   ; 16: para sumarlo
	add hl,bc			;9ab6   ; HL + 16: para sumarlo
	ld de,09b89h		;9ab7   ; parejas
	ld (hl),e			;9aba   ; guarda parejas, byte bajo en 16: para sumarlo
	inc hl			;9abb   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9abc   ; guarda parejas, byte alto en 16: para sumarlo
	ld bc,00009h		;9abd   ; 9: para restarlo
	sbc hl,bc		;9ac0   ; 16: para sumarlo - 9: para restarlo
	ld (hl),050h		;9ac2   ; 0x50, en 16: para sumarlo
	ld bc,00007h		;9ac4   ; 7: para restarlo
	sbc hl,bc		;9ac7   ; 16: para sumarlo - 7: para restarlo
	ld bc,salta_a_la_derecha_hacia_ti		;9ac9
	ld (hl),b			;9acc   ; guarda salta a la derecha hacia ti, byte alto en 16: para sumarlo
	dec hl			;9acd   ; HL, al byte de antes de 16: para sumarlo
	ld (hl),c			;9ace   ; guarda salta a la derecha hacia ti, byte bajo en 16: para sumarlo
salta_a_la_derecha_hacia_ti:		; Salta a la derecha hacia ti
	call que_toca_un_enemigo		;9acf   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9ad2   ; si: le das a un enemigo
	ld bc,00010h		;9ad5   ; 16: para sumarlo
	add hl,bc			;9ad8   ; HL + 16: para sumarlo
	ld e,(hl)			;9ad9   ; E, byte bajo de la direccion leida
	inc hl			;9ada   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9adb   ; D, byte alto de la direccion leida
	ld a,(de)			;9adc   ; lee el byte que toca
	inc de			;9add   ; DE al byte siguiente, que es el que toca
	ex af,af'			;9ade   ; guarda A en el otro juego
	ld a,(de)			;9adf   ; lee el byte que toca
	inc de			;9ae0   ; DE al byte siguiente, para la proxima
	ld (hl),d			;9ae1   ; guarda 16: para sumarlo en 16: para sumarlo
	dec hl			;9ae2   ; HL, al byte de antes de 16: para sumarlo
	ld (hl),e			;9ae3   ; guarda 16: para sumarlo en 16: para sumarlo
	ld c,00eh		;9ae4
	and a			;9ae6   ; quita el acarreo antes de restar
	sbc hl,bc		;9ae7   ; 16: para sumarlo - BC
	or a			;9ae9   ; sin acarreo
	jp m,salta_a_la_derecha_hacia_ti_1		;9aea   ; avanza hacia el otro lado
	neg		;9aed   ; A, con el signo cambiado
	ld e,a			;9aef
	ld a,(075cah)		;9af0   ; la columna de Lorna
	add a,e			;9af3   ; la columna de Lorna + E
	sub 002h		;9af4   ; A - 2
	ld e,a			;9af6
	inc hl			;9af7   ; HL al byte siguiente, para la proxima
	inc hl			;9af8   ; HL al byte siguiente, que es el que toca
	ld a,(075cch)		;9af9   ; la pantalla de Lorna
	ld (hl),a			;9afc   ; lo guarda donde apunta HL: la pantalla de Lorna
	dec hl			;9afd   ; HL, al byte de antes de 16: para sumarlo
	dec hl			;9afe   ; HL, al byte de antes de 16: para sumarlo
	ld (hl),e			;9aff   ; guarda E en 16: para sumarlo
salta_a_la_derecha_hacia_ti_1:
	inc hl			;9b00   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9b01   ; recupera el A guardado
	add a,(hl)			;9b02   ; A + 16: para sumarlo
	ld (hl),a			;9b03   ; lo guarda donde apunta HL
	ld bc,00005h		;9b04   ; 5: para sumarlo
	add hl,bc			;9b07   ; 16: para sumarlo + 5: para sumarlo
	call siguiente_dibujo		;9b08   ; de la lista de su animacion
	dec hl			;9b0b   ; HL, al byte de antes
	ld (hl),a			;9b0c   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9b0d   ; sale de salta_a_la_derecha_hacia_ti si no hay acarreo: de la lista de su animacion
salta_a_la_derecha_hacia_ti_2:
	ld bc,00007h		;9b0e   ; 7: para restarlo
	and a			;9b11   ; quita el acarreo antes de restar
	sbc hl,bc		;9b12   ; HL - 7: para restarlo
	ld bc,09eb5h		;9b14
	ld (hl),c			;9b17   ; guarda mira si le das y anda, byte bajo
	inc hl			;9b18   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9b19   ; guarda mira si le das y anda, byte alto
	and a			;9b1a   ; sale sin acarreo, y con Z si A es cero
	ret			;9b1b   ; sale con Z si A es cero, y sin acarreo de salta_a_la_derecha_hacia_ti
mira_si_salta_a_la_izquierda:		; Mira si salta a la izquierda
	ld a,(0c361h)		;9b1c   ; si se pulsa izquierda
	add a,e			;9b1f   ; si se pulsa izquierda + E
	ld a,e			;9b20
	add a,004h		;9b21   ; A + 4
	cp c			;9b23
	jp nc,mira_si_le_das_y_anda		;9b24   ; no: mira si le das y anda
	add a,002h		;9b27   ; A + 2
	cp c			;9b29
	jp c,mira_si_le_das_y_anda		;9b2a   ; si: mira si le das y anda
	ld bc,00010h		;9b2d   ; 16: para sumarlo
	add hl,bc			;9b30   ; HL + 16: para sumarlo
	ld de,09b89h		;9b31   ; parejas
	ld (hl),e			;9b34   ; guarda parejas, byte bajo en 16: para sumarlo
	inc hl			;9b35   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9b36   ; guarda parejas, byte alto en 16: para sumarlo
	ld bc,00009h		;9b37   ; 9: para restarlo
	sbc hl,bc		;9b3a   ; 16: para sumarlo - 9: para restarlo
	ld (hl),050h		;9b3c   ; 0x50, en 16: para sumarlo
	ld bc,00007h		;9b3e   ; 7: para restarlo
	sbc hl,bc		;9b41   ; 16: para sumarlo - 7: para restarlo
	ld bc,salta_a_la_izquierda_hacia_ti		;9b43
	ld (hl),b			;9b46   ; guarda salta a la izquierda hacia ti, byte alto en 16: para sumarlo
	dec hl			;9b47   ; HL, al byte de antes de 16: para sumarlo
	ld (hl),c			;9b48   ; guarda salta a la izquierda hacia ti, byte bajo en 16: para sumarlo
salta_a_la_izquierda_hacia_ti:		; Salta a la izquierda hacia ti
	call que_toca_un_enemigo		;9b49   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9b4c   ; si: le das a un enemigo
	ld bc,00010h		;9b4f   ; 16: para sumarlo
	add hl,bc			;9b52   ; HL + 16: para sumarlo
	ld e,(hl)			;9b53   ; E, byte bajo de la direccion leida
	inc hl			;9b54   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9b55   ; D, byte alto de la direccion leida
	ld a,(de)			;9b56   ; lee el byte que toca
	inc de			;9b57   ; DE al byte siguiente, que es el que toca
	ex af,af'			;9b58   ; guarda A en el otro juego
	ld a,(de)			;9b59   ; lee el byte que toca
	inc de			;9b5a   ; DE al byte siguiente, para la proxima
	ld (hl),d			;9b5b   ; guarda 16: para sumarlo en 16: para sumarlo
	dec hl			;9b5c   ; HL, al byte de antes de 16: para sumarlo
	ld (hl),e			;9b5d   ; guarda 16: para sumarlo en 16: para sumarlo
	ld c,00eh		;9b5e
	and a			;9b60   ; quita el acarreo antes de restar
	sbc hl,bc		;9b61   ; 16: para sumarlo - BC
	or a			;9b63   ; sin acarreo
	jp m,salta_a_la_izquierda_hacia_ti_1		;9b64   ; avanza hacia el otro lado
	ld e,a			;9b67
	ld a,(075cah)		;9b68   ; la columna de Lorna
	add a,e			;9b6b   ; la columna de Lorna + E
	add a,001h		;9b6c   ; A + 1
	ld e,a			;9b6e
	inc hl			;9b6f   ; HL al byte siguiente, para la proxima
	inc hl			;9b70   ; HL al byte siguiente, que es el que toca
	ld a,(075cch)		;9b71   ; la pantalla de Lorna
	ld (hl),a			;9b74   ; lo guarda donde apunta HL: la pantalla de Lorna
	dec hl			;9b75   ; HL, al byte de antes de 16: para sumarlo
	dec hl			;9b76   ; HL, al byte de antes de 16: para sumarlo
	ld (hl),e			;9b77   ; guarda E en 16: para sumarlo
salta_a_la_izquierda_hacia_ti_1:
	inc hl			;9b78   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9b79   ; recupera el A guardado
	add a,(hl)			;9b7a   ; A + 16: para sumarlo
	ld (hl),a			;9b7b   ; lo guarda donde apunta HL
	ld bc,00005h		;9b7c   ; 5: para sumarlo
	add hl,bc			;9b7f   ; 16: para sumarlo + 5: para sumarlo
	call siguiente_dibujo		;9b80   ; de la lista de su animacion
	dec hl			;9b83   ; HL, al byte de antes
	ld (hl),a			;9b84   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9b85   ; sale de salta_a_la_izquierda_hacia_ti si no hay acarreo: de la lista de su animacion
	jp salta_a_la_derecha_hacia_ti_2		;9b86   ; atras, a 0x9B0E

; ----------------------------------------------------------------------
; DATOS trayectoria_del_salto: Parejas: cuanto avanza y cuanto sube
;   0x9b89..0x9ba9  (32 bytes)
DATA_trayectoria_del_salto:
	defb 0f6h,004h,0f7h,003h,0f8h,002h,0fch,001h,002h,000h,005h,000h,007h,0ffh,008h,0ffh	; 9b89  ................
	defb 009h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b99  ................

; ======================================================================
; CODIGO 0x9ba9..0x9fb5  (1036 bytes)
; ======================================================================


aparece_el_que_embiste:		; Aparece el que embiste
	ld a,(077fdh)		;9ba9   ; la espera entre enemigos
	or a			;9bac   ; la espera entre enemigos: es cero?
	scf			;9bad   ; acarreo: aparece_el_que_embiste dice que no
	ret nz			;9bae   ; sale de aparece_el_que_embiste si no es cero
	ld bc,0000bh		;9baf   ; 11: para sumarlo
	add hl,bc			;9bb2   ; HL + 11: para sumarlo
	call numero_al_azar		;9bb3   ; numero al azar
	and 0fch		;9bb6   ; A: solo los bits de 0xFC
	and (hl)			;9bb8
	scf			;9bb9   ; acarreo: aparece_el_que_embiste dice que no
	ret nz			;9bba   ; sale de aparece_el_que_embiste si no es cero
	ld a,(hl)			;9bbb   ; lee el byte que toca
	and 003h		;9bbc   ; A: solo los bits de 3
	call z,numero_al_azar		;9bbe   ; numero al azar
	and 001h		;9bc1   ; A: solo los bits de 1
	push af			;9bc3   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0f9h		;9bc4   ; 0xF9, para guardarlo donde apunta HL
	jr nz,aparece_el_que_embiste_1		;9bc6   ; no: adelante, a 0x9BCA
	ld a,007h		;9bc8   ; 7, para guardarlo donde apunta HL
aparece_el_que_embiste_1:
	inc hl			;9bca   ; HL al byte siguiente, que es el que toca
	ld (hl),001h		;9bcb
	inc hl			;9bcd   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9bce   ; lo guarda donde apunta HL
	inc hl			;9bcf   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;9bd0
	ld bc,00005h		;9bd2   ; 5: para restarlo
	sbc hl,bc		;9bd5   ; HL - 5: para restarlo
	ld a,073h		;9bd7   ; 0x73, para guardarlo donde apunta HL
	ld (hl),a			;9bd9   ; lo guarda donde apunta HL
	dec hl			;9bda   ; HL, al byte de antes
	ld (hl),a			;9bdb   ; lo guarda donde apunta HL
	call siguiente_dibujo		;9bdc   ; de la lista de su animacion
	dec hl			;9bdf   ; HL, al byte de antes
	ld (hl),a			;9be0   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;9be1   ; HL, al byte de antes
	dec hl			;9be2   ; HL, al byte de antes
	dec hl			;9be3   ; HL, al byte de antes
	ld a,(07718h)		;9be4   ; la altura del suelo
	sub 030h		;9be7   ; la altura del suelo - 0x30
	ld d,a			;9be9   ; la altura del suelo, a D
	pop af			;9bea   ; A y banderas otra vez: busca sitio por la derecha
	jr z,aparece_el_que_embiste_2		;9beb   ; si: adelante, a 0x9BF6: busca sitio por la izquierda
	call busca_sitio_por_la_derecha		;9bed   ; busca sitio por la derecha
	scf			;9bf0   ; acarreo: aparece_el_que_embiste dice que no
	ret z			;9bf1   ; sale de aparece_el_que_embiste si es cero: busca sitio por la derecha
	ld e,01bh		;9bf2
	jr aparece_el_que_embiste_3		;9bf4   ; adelante, a 0x9BFD: la columna de la camara
aparece_el_que_embiste_2:
	call busca_sitio_por_la_izquierda		;9bf6   ; busca sitio por la izquierda
	scf			;9bf9   ; acarreo: aparece_el_que_embiste dice que no
	ret z			;9bfa   ; sale de aparece_el_que_embiste si es cero: busca sitio por la izquierda
	ld e,0fch		;9bfb
aparece_el_que_embiste_3:
	ld a,(07727h)		;9bfd   ; la columna de la camara
	add a,e			;9c00   ; la columna de la camara + E
	ld e,a			;9c01
	ld a,(07728h)		;9c02   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;9c05   ; si se pasa de columna
	ld (hl),a			;9c08   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;9c09   ; HL, al byte de antes
	ld (hl),d			;9c0a
	dec hl			;9c0b   ; HL, al byte de antes
	ld (hl),e			;9c0c
	dec hl			;9c0d   ; HL, al byte de antes
	ld de,el_que_embiste		;9c0e   ; la rutina: el que embiste
	ld (hl),d			;9c11   ; guarda el que embiste, byte alto
	dec hl			;9c12   ; HL, al byte de antes
	ld (hl),e			;9c13   ; guarda el que embiste, byte bajo
	ld a,00bh		;9c14   ; 0x0B, para la espera entre enemigos
	ld (077fdh),a		;9c16   ; guarda la espera entre enemigos
	ret			;9c19   ; fin de aparece_el_que_embiste
el_que_embiste:		; El que embiste
	ld a,(075cfh)		;9c1a   ; la figura de Lorna
	cp 00ah		;9c1d   ; la figura de Lorna: 0x0A?
	jr z,el_que_embiste_1		;9c1f   ; si: adelante, a 0x9C27
	call que_toca_un_enemigo		;9c21   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9c24   ; si: le das a un enemigo
el_que_embiste_1:
	inc hl			;9c27   ; HL al byte siguiente, para la proxima
	inc hl			;9c28   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9c29
	inc hl			;9c2a   ; HL al byte siguiente, para la proxima
	inc hl			;9c2b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9c2c   ; lee el byte que toca
	inc hl			;9c2d   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9c2e   ; guarda A en el otro juego
	ld a,(hl)			;9c2f   ; lee el byte que toca
	push af			;9c30   ; guarda A y banderas mientras llama a columna_en_la_ventana
	ex af,af'			;9c31   ; recupera el A guardado
	ld bc,00005h		;9c32   ; 5: para restarlo
	and a			;9c35   ; quita el acarreo antes de restar
	sbc hl,bc		;9c36   ; HL - 5: para restarlo
	call columna_en_la_ventana		;9c38   ; columna en la ventana
	ld c,e			;9c3b
	ld b,d			;9c3c
	ld a,(075cch)		;9c3d   ; la pantalla de Lorna
	ld de,(075cah)		;9c40   ; la columna de Lorna
	call columna_en_la_ventana		;9c44   ; columna en la ventana
	pop af			;9c47   ; A y banderas otra vez: si se pulsa derecha
	or a			;9c48   ; A es cero?
	jr nz,embiste_a_la_derecha_3		;9c49   ; no: adelante, a 0x9C94: si se pulsa izquierda
	ld a,(0c362h)		;9c4b   ; si se pulsa derecha
	add a,c			;9c4e   ; si se pulsa derecha + C
	cp e			;9c4f
	jp nc,anda_un_enemigo		;9c50   ; no: con la camara y su velocidad
	add a,002h		;9c53   ; A + 2
	cp e			;9c55
	jp c,anda_un_enemigo		;9c56   ; si: con la camara y su velocidad
	ld bc,00008h		;9c59   ; 8: para sumarlo
	add hl,bc			;9c5c   ; HL + 8: para sumarlo
	ld (hl),06ch		;9c5d   ; 0x6C, en 8: para sumarlo
	dec c			;9c5f   ; 8: para sumarlo, byte bajo - 1
	sbc hl,bc		;9c60   ; 8: para sumarlo - 8: para sumarlo
	ld bc,embiste_a_la_derecha		;9c62
	ld (hl),b			;9c65   ; guarda embiste a la derecha, byte alto en 8: para sumarlo
	dec hl			;9c66   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),c			;9c67   ; guarda embiste a la derecha, byte bajo en 8: para sumarlo
embiste_a_la_derecha:		; Embiste a la derecha
	ld a,(075cfh)		;9c68   ; la figura de Lorna
	cp 00ah		;9c6b   ; la figura de Lorna: 0x0A?
	jr z,embiste_a_la_derecha_1		;9c6d   ; si: adelante, a 0x9C75: si se pulsa derecha
	call que_toca_un_enemigo		;9c6f   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9c72   ; si: le das a un enemigo
embiste_a_la_derecha_1:
	inc hl			;9c75   ; HL al byte siguiente, para la proxima
	inc hl			;9c76   ; HL al byte siguiente, que es el que toca
	ld a,(0c362h)		;9c77   ; si se pulsa derecha
	add a,(hl)			;9c7a   ; si se pulsa derecha + .
	ld (hl),a			;9c7b   ; lo guarda donde apunta HL: si se pulsa derecha
	ld bc,00006h		;9c7c   ; 6: para sumarlo
	add hl,bc			;9c7f   ; HL + 6: para sumarlo
	call siguiente_dibujo		;9c80   ; de la lista de su animacion
	dec hl			;9c83   ; HL, al byte de antes
	ld (hl),a			;9c84   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9c85   ; sale de embiste_a_la_derecha si no hay acarreo: de la lista de su animacion
embiste_a_la_derecha_2:
	ld bc,00007h		;9c86   ; 7: para restarlo
	and a			;9c89   ; quita el acarreo antes de restar
	sbc hl,bc		;9c8a   ; HL - 7: para restarlo
	ld bc,mira_si_le_das_y_anda		;9c8c
	ld (hl),c			;9c8f   ; guarda mira si le das y anda, byte bajo
	inc hl			;9c90   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9c91   ; guarda mira si le das y anda, byte alto
	and a			;9c92   ; sale sin acarreo, y con Z si A es cero
	ret			;9c93   ; sale con Z si A es cero, y sin acarreo de embiste_a_la_derecha
embiste_a_la_derecha_3:
	ld a,(0c361h)		;9c94   ; si se pulsa izquierda
	add a,e			;9c97   ; si se pulsa izquierda + E
	add a,002h		;9c98   ; A + 2
	cp c			;9c9a
	jp c,anda_un_enemigo		;9c9b   ; si: con la camara y su velocidad
	sub 002h		;9c9e   ; A - 2
	cp c			;9ca0
	jp nc,anda_un_enemigo		;9ca1   ; no: con la camara y su velocidad
	ld bc,00008h		;9ca4   ; 8: para sumarlo
	add hl,bc			;9ca7   ; HL + 8: para sumarlo
	ld (hl),06ch		;9ca8   ; 0x6C, en 8: para sumarlo
	dec c			;9caa   ; 8: para sumarlo, byte bajo - 1
	sbc hl,bc		;9cab   ; 8: para sumarlo - 8: para sumarlo
	ld bc,embiste_a_la_izquierda		;9cad
	ld (hl),b			;9cb0   ; guarda embiste a la izquierda, byte alto en 8: para sumarlo
	dec hl			;9cb1   ; HL, al byte de antes de 8: para sumarlo
	ld (hl),c			;9cb2   ; guarda embiste a la izquierda, byte bajo en 8: para sumarlo
embiste_a_la_izquierda:		; Embiste a la izquierda
	ld a,(075cfh)		;9cb3   ; la figura de Lorna
	cp 00ah		;9cb6   ; la figura de Lorna: 0x0A?
	jr z,embiste_a_la_izquierda_1		;9cb8   ; si: adelante, a 0x9CC0: si se pulsa izquierda
	call que_toca_un_enemigo		;9cba   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9cbd   ; si: le das a un enemigo
embiste_a_la_izquierda_1:
	inc hl			;9cc0   ; HL al byte siguiente, para la proxima
	inc hl			;9cc1   ; HL al byte siguiente, que es el que toca
	ld a,(0c361h)		;9cc2   ; si se pulsa izquierda
	neg		;9cc5   ; si se pulsa izquierda, con el signo cambiado
	add a,(hl)			;9cc7   ; si se pulsa izquierda + .
	ld (hl),a			;9cc8   ; lo guarda donde apunta HL: si se pulsa izquierda
	ld bc,00006h		;9cc9   ; 6: para sumarlo
	add hl,bc			;9ccc   ; HL + 6: para sumarlo
	call siguiente_dibujo		;9ccd   ; de la lista de su animacion
	dec hl			;9cd0   ; HL, al byte de antes
	ld (hl),a			;9cd1   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9cd2   ; sale de embiste_a_la_izquierda si no hay acarreo: de la lista de su animacion
	jp embiste_a_la_derecha_2		;9cd3   ; atras, a 0x9C86
aparece_el_que_te_agarra:		; Aparece el que te agarra
	ld a,(077fdh)		;9cd6   ; la espera entre enemigos
	or a			;9cd9   ; la espera entre enemigos: es cero?
	scf			;9cda   ; acarreo: aparece_el_que_te_agarra dice que no
	ret nz			;9cdb   ; sale de aparece_el_que_te_agarra si no es cero
	ld bc,0000bh		;9cdc   ; 11: para sumarlo
	add hl,bc			;9cdf   ; HL + 11: para sumarlo
	call numero_al_azar		;9ce0   ; numero al azar
	and 0fch		;9ce3   ; A: solo los bits de 0xFC
	and (hl)			;9ce5
	scf			;9ce6   ; acarreo: aparece_el_que_te_agarra dice que no
	ret nz			;9ce7   ; sale de aparece_el_que_te_agarra si no es cero
	ld a,(0771ah)		;9ce8   ; hacia donde iba el que agarra
	and 001h		;9ceb   ; hacia donde iba el que agarra: solo los bits de 1
	push af			;9ced   ; guarda A y banderas mientras llama a siguiente_dibujo
	ld a,0f9h		;9cee   ; 0xF9, para guardarlo donde apunta HL
	jr z,aparece_el_que_te_agarra_1		;9cf0   ; si: adelante, a 0x9CF4
	ld a,007h		;9cf2   ; 7, para guardarlo donde apunta HL
aparece_el_que_te_agarra_1:
	inc hl			;9cf4   ; HL al byte siguiente, que es el que toca
	ld (hl),001h		;9cf5
	inc hl			;9cf7   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9cf8   ; lo guarda donde apunta HL
	inc hl			;9cf9   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;9cfa
	ld bc,00005h		;9cfc   ; 5: para restarlo
	sbc hl,bc		;9cff   ; HL - 5: para restarlo
	ld a,092h		;9d01   ; 0x92, para guardarlo donde apunta HL
	ld (hl),a			;9d03   ; lo guarda donde apunta HL
	dec hl			;9d04   ; HL, al byte de antes
	ld (hl),a			;9d05   ; lo guarda donde apunta HL
	call siguiente_dibujo		;9d06   ; de la lista de su animacion
	dec hl			;9d09   ; HL, al byte de antes
	ld (hl),a			;9d0a   ; lo guarda donde apunta HL: de la lista de su animacion
	dec hl			;9d0b   ; HL, al byte de antes
	dec hl			;9d0c   ; HL, al byte de antes
	dec hl			;9d0d   ; HL, al byte de antes
	ld a,(07718h)		;9d0e   ; la altura del suelo
	sub 028h		;9d11   ; la altura del suelo - 0x28
	ld d,a			;9d13   ; la altura del suelo, a D
	pop af			;9d14   ; A y banderas otra vez: busca sitio por la derecha
	jr nz,aparece_el_que_te_agarra_2		;9d15   ; no: adelante, a 0x9D20: busca sitio por la izquierda
	call busca_sitio_por_la_derecha		;9d17   ; busca sitio por la derecha
	scf			;9d1a   ; acarreo: aparece_el_que_te_agarra dice que no
	ret z			;9d1b   ; sale de aparece_el_que_te_agarra si es cero: busca sitio por la derecha
	ld e,01bh		;9d1c
	jr aparece_el_que_te_agarra_3		;9d1e   ; adelante, a 0x9D27: la columna de la camara
aparece_el_que_te_agarra_2:
	call busca_sitio_por_la_izquierda		;9d20   ; busca sitio por la izquierda
	scf			;9d23   ; acarreo: aparece_el_que_te_agarra dice que no
	ret z			;9d24   ; sale de aparece_el_que_te_agarra si es cero: busca sitio por la izquierda
	ld e,0fch		;9d25
aparece_el_que_te_agarra_3:
	ld a,(07727h)		;9d27   ; la columna de la camara
	add a,e			;9d2a   ; la columna de la camara + E
	ld e,a			;9d2b
	ld a,(07728h)		;9d2c   ; la pantalla de la camara
	call sigue_en_otra_pantalla		;9d2f   ; si se pasa de columna
	ld (hl),a			;9d32   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;9d33   ; HL, al byte de antes
	ld (hl),d			;9d34
	dec hl			;9d35   ; HL, al byte de antes
	ld (hl),e			;9d36
	dec hl			;9d37   ; HL, al byte de antes
	ld de,el_que_te_agarra		;9d38   ; la rutina: el que te agarra
	ld (hl),d			;9d3b   ; guarda el que te agarra, byte alto
	dec hl			;9d3c   ; HL, al byte de antes
	ld (hl),e			;9d3d   ; guarda el que te agarra, byte bajo
	ld a,00bh		;9d3e   ; 0x0B, para la espera entre enemigos
	ld (077fdh),a		;9d40   ; guarda la espera entre enemigos
	scf			;9d43   ; acarreo: aparece_el_que_te_agarra dice que no
	ret			;9d44   ; sale con acarreo de aparece_el_que_te_agarra
el_que_te_agarra:		; El que te agarra
	inc hl			;9d45   ; HL al byte siguiente, para la proxima
	inc hl			;9d46   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9d47   ; E, byte bajo de la direccion leida
	inc hl			;9d48   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9d49   ; D, byte alto: de donde sale el disparo enemigo
	inc hl			;9d4a   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9d4b   ; lee el byte que toca
	inc hl			;9d4c   ; HL al byte siguiente, para la proxima
	ld (0771ch),de		;9d4d   ; guarda de donde sale el disparo enemigo
	ld (0771eh),a		;9d51   ; guarda en que pantalla sale
	ex af,af'			;9d54   ; guarda A en el otro juego
	ld a,(hl)			;9d55   ; lee el byte que toca
	push af			;9d56   ; guarda A y banderas mientras llama a columna_en_la_ventana
	ex af,af'			;9d57   ; recupera el A guardado
	ld bc,00005h		;9d58   ; 5: para restarlo
	and a			;9d5b   ; quita el acarreo antes de restar
	sbc hl,bc		;9d5c   ; HL - 5: para restarlo
	call columna_en_la_ventana		;9d5e   ; columna en la ventana
	ld c,e			;9d61
	ld b,d			;9d62
	ld a,(075cch)		;9d63   ; la pantalla de Lorna
	ld de,(075cah)		;9d66   ; la columna de Lorna
	call columna_en_la_ventana		;9d6a   ; columna en la ventana
	pop af			;9d6d   ; A y banderas otra vez, como en 0x9D56
	or a			;9d6e   ; A es cero?
	jr nz,agarrada_por_la_derecha_2		;9d6f   ; no: adelante, a 0x9DC2
	ld a,c			;9d71
	cp e			;9d72
	jp nz,el_que_te_agarra_suelta		;9d73   ; no: el que te agarra suelta
	ld bc,00007h		;9d76   ; 7: para sumarlo
	add hl,bc			;9d79   ; HL + 7: para sumarlo
	ld (hl),02ah		;9d7a   ; 0x2A, en 7: para sumarlo
	ld bc,00005h		;9d7c   ; 5: para sumarlo
	add hl,bc			;9d7f   ; 7: para sumarlo + 5: para sumarlo
	call numero_al_azar		;9d80   ; numero al azar
	ld a,b			;9d83
	and 00fh		;9d84   ; A: solo los bits de 0x0F
	add a,00ah		;9d86   ; A + 0x0A
	ld (hl),a			;9d88   ; lo guarda donde apunta HL
	ld bc,0000bh		;9d89   ; 11: para restarlo
	sbc hl,bc		;9d8c   ; HL - 11: para restarlo
	ld bc,agarrada_por_la_derecha		;9d8e
	ld (hl),b			;9d91   ; guarda agarrada por la derecha, byte alto
	dec hl			;9d92   ; HL, al byte de antes
	ld (hl),c			;9d93   ; guarda agarrada por la derecha, byte bajo
agarrada_por_la_derecha:		; Agarrada por la derecha
	ld a,001h		;9d94   ; 1, para si la tienen agarrada
	ld (0771bh),a		;9d96   ; guarda si la tienen agarrada
	call apunta_una_ficha_de_mas		;9d99   ; apunta una ficha de mas
	inc hl			;9d9c   ; HL al byte siguiente, para la proxima
	inc hl			;9d9d   ; HL al byte siguiente, que es el que toca
	ld a,(075cah)		;9d9e   ; la columna de Lorna
	ld (hl),a			;9da1   ; lo guarda donde apunta HL: la columna de Lorna
	inc hl			;9da2   ; HL al byte siguiente, para la proxima
	inc hl			;9da3   ; HL al byte siguiente, que es el que toca
	ld a,(075cch)		;9da4   ; la pantalla de Lorna
	ld (hl),a			;9da7   ; lo guarda donde apunta HL: la pantalla de Lorna
	ld bc,00008h		;9da8   ; 8: para sumarlo
	add hl,bc			;9dab   ; HL + 8: para sumarlo
	ld a,(hl)			;9dac   ; lee el byte que toca
	sub 001h		;9dad   ; 8: para sumarlo - 1
	adc a,000h		;9daf   ; 8: para sumarlo + 0, con el acarreo
	ld (hl),a			;9db1   ; lo guarda donde apunta HL
	scf			;9db2   ; acarreo: agarrada_por_la_derecha dice que no
	ret nz			;9db3   ; sale de agarrada_por_la_derecha si no es cero
agarrada_por_la_derecha_1:
	ld bc,0000ch		;9db4   ; 12: para restarlo
	and a			;9db7   ; quita el acarreo antes de restar
	sbc hl,bc		;9db8   ; 8: para sumarlo - 12: para restarlo
	ld bc,el_que_te_agarra_suelta		;9dba
	ld (hl),c			;9dbd   ; guarda el que te agarra suelta, byte bajo en 8: para sumarlo
	inc hl			;9dbe   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9dbf   ; guarda el que te agarra suelta, byte alto en 8: para sumarlo
	scf			;9dc0   ; acarreo: agarrada_por_la_derecha dice que no
	ret			;9dc1   ; sale con acarreo de agarrada_por_la_derecha
agarrada_por_la_derecha_2:
	ld a,e			;9dc2
	cp c			;9dc3
	jp nz,el_que_te_agarra_suelta		;9dc4   ; no: el que te agarra suelta
	ld bc,00007h		;9dc7   ; 7: para sumarlo
	add hl,bc			;9dca   ; HL + 7: para sumarlo
	ld (hl),02ah		;9dcb   ; 0x2A, en 7: para sumarlo
	ld bc,00005h		;9dcd   ; 5: para sumarlo
	add hl,bc			;9dd0   ; 7: para sumarlo + 5: para sumarlo
	call numero_al_azar		;9dd1   ; numero al azar
	ld a,b			;9dd4
	and 00fh		;9dd5   ; A: solo los bits de 0x0F
	add a,00ah		;9dd7   ; A + 0x0A
	ld (hl),a			;9dd9   ; lo guarda donde apunta HL
	ld bc,0000bh		;9dda   ; 11: para restarlo
	sbc hl,bc		;9ddd   ; HL - 11: para restarlo
	ld bc,agarrada_por_la_izquierda		;9ddf
	ld (hl),b			;9de2   ; guarda agarrada por la izquierda, byte alto
	dec hl			;9de3   ; HL, al byte de antes
	ld (hl),c			;9de4   ; guarda agarrada por la izquierda, byte bajo
agarrada_por_la_izquierda:		; Agarrada por la izquierda
	ld a,001h		;9de5   ; 1, para si la tienen agarrada
	ld (0771bh),a		;9de7   ; guarda si la tienen agarrada
	call apunta_una_ficha_de_mas		;9dea   ; apunta una ficha de mas
	inc hl			;9ded   ; HL al byte siguiente, para la proxima
	inc hl			;9dee   ; HL al byte siguiente, que es el que toca
	ld a,(075cah)		;9def   ; la columna de Lorna
	ld (hl),a			;9df2   ; lo guarda donde apunta HL: la columna de Lorna
	inc hl			;9df3   ; HL al byte siguiente, para la proxima
	inc hl			;9df4   ; HL al byte siguiente, que es el que toca
	ld a,(075cch)		;9df5   ; la pantalla de Lorna
	ld (hl),a			;9df8   ; lo guarda donde apunta HL: la pantalla de Lorna
	ld bc,00008h		;9df9   ; 8: para sumarlo
	add hl,bc			;9dfc   ; HL + 8: para sumarlo
	ld a,(hl)			;9dfd   ; lee el byte que toca
	sub 001h		;9dfe   ; 8: para sumarlo - 1
	adc a,000h		;9e00   ; 8: para sumarlo + 0, con el acarreo
	ld (hl),a			;9e02   ; lo guarda donde apunta HL
	scf			;9e03   ; acarreo: agarrada_por_la_izquierda dice que no
	ret nz			;9e04   ; sale de agarrada_por_la_izquierda si no es cero
	jr agarrada_por_la_derecha_1		;9e05   ; atras, a 0x9DB4
el_que_te_agarra_suelta:		; El que te agarra suelta
	call que_toca_un_enemigo		;9e07   ; tu golpe, tu disparo o el suelo
	jr nz,el_que_te_agarra_suelta_3		;9e0a   ; no: adelante, a 0x9E35: hacia donde iba el que agarra
	cp 018h		;9e0c   ; 0x18?
	jr nz,el_que_te_agarra_suelta_1		;9e0e   ; no: adelante, a 0x9E1F
	ld bc,0000dh		;9e10   ; 13: para sumarlo
	add hl,bc			;9e13   ; HL + 13: para sumarlo
	ld a,(hl)			;9e14   ; lee el byte que toca
	or a			;9e15   ; 13: para sumarlo: es cero?
	jp p,el_que_te_agarra_suelta_2		;9e16   ; ya va hacia ese lado
	neg		;9e19   ; 13: para sumarlo, con el signo cambiado
	ld a,007h		;9e1b
	jr el_que_te_agarra_suelta_2		;9e1d   ; adelante, a 0x9E31
el_que_te_agarra_suelta_1:
	cp 020h		;9e1f   ; 0x20?
	jp nz,le_das_a_un_enemigo		;9e21   ; no: le das a un enemigo
	ld bc,0000dh		;9e24   ; 13: para sumarlo
	add hl,bc			;9e27   ; HL + 13: para sumarlo
	ld a,(hl)			;9e28   ; lee el byte que toca
	or a			;9e29   ; 13: para sumarlo: es cero?
	jp m,el_que_te_agarra_suelta_2		;9e2a   ; ya va hacia ese lado
	neg		;9e2d   ; 13: para sumarlo, con el signo cambiado
	ld a,0f9h		;9e2f   ; 0xF9, para guardarlo donde apunta HL
el_que_te_agarra_suelta_2:
	ld (hl),a			;9e31   ; lo guarda donde apunta HL
	and a			;9e32   ; quita el acarreo antes de restar
	sbc hl,bc		;9e33   ; 13: para sumarlo - 13: para sumarlo
el_que_te_agarra_suelta_3:
	ld bc,00005h		;9e35   ; 5: para sumarlo
	add hl,bc			;9e38   ; 13: para sumarlo + 5: para sumarlo
	ld a,(hl)			;9e39   ; lee el byte que toca: hacia donde iba el que agarra
	ld (0771ah),a		;9e3a   ; guarda hacia donde iba el que agarra
	inc hl			;9e3d   ; HL al byte siguiente, para la proxima
	inc hl			;9e3e   ; HL al byte siguiente, para la proxima
	inc hl			;9e3f   ; HL al byte siguiente, que es el que toca
	call siguiente_dibujo		;9e40   ; de la lista de su animacion
	ld c,(hl)			;9e43
	ld b,a			;9e44
	push bc			;9e45   ; guarda BC mientras llama a apunta_una_ficha_de_mas y anda_un_enemigo
	push hl			;9e46   ; guarda HL mientras llama a apunta_una_ficha_de_mas y anda_un_enemigo
	ld bc,00008h		;9e47   ; 8: para restarlo
	and a			;9e4a   ; quita el acarreo antes de restar
	sbc hl,bc		;9e4b   ; HL - 8: para restarlo
	call apunta_una_ficha_de_mas		;9e4d   ; apunta una ficha de mas
	call anda_un_enemigo		;9e50   ; con la camara y su velocidad
	pop hl			;9e53   ; HL otra vez, como en 0x9E46
	pop bc			;9e54   ; BC otra vez, como en 0x9E45
	ld (hl),c			;9e55
	dec hl			;9e56   ; HL, al byte de antes
	ld (hl),b			;9e57
	scf			;9e58   ; acarreo: el_que_te_agarra_suelta dice que no
	ret			;9e59   ; sale con acarreo de el_que_te_agarra_suelta
disparo_enemigo_guardado:		; Disparo enemigo guardado
	ld de,(0771ch)		;9e5a   ; de donde sale el disparo enemigo
	ld a,e			;9e5e   ; DE es cero? (de donde sale el disparo enemigo)
	or d			;9e5f   ; cero si los dos bytes de DE lo son
	scf			;9e60   ; acarreo: disparo_enemigo_guardado dice que no
	ret z			;9e61   ; sale de disparo_enemigo_guardado si es cero
	ld bc,disparo_enemigo		;9e62
	ld (hl),c			;9e65   ; guarda disparo enemigo, byte bajo
	inc hl			;9e66   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9e67   ; guarda disparo enemigo, byte alto
	inc hl			;9e68   ; HL al byte siguiente, que es el que toca
	inc e			;9e69   ; de donde sale el disparo enemigo, byte bajo + 1
	inc e			;9e6a   ; de donde sale el disparo enemigo, byte bajo + 1
	ld (hl),e			;9e6b   ; guarda de donde sale el disparo enemigo, byte bajo
	inc hl			;9e6c   ; HL al byte siguiente, que es el que toca
	ld a,d			;9e6d   ; de donde sale el disparo enemigo, byte alto, a A
	add a,008h		;9e6e   ; de donde sale el disparo enemigo, byte alto + 8
	ld (hl),a			;9e70   ; lo guarda donde apunta HL
	inc hl			;9e71   ; HL al byte siguiente, que es el que toca
	ld a,(0771eh)		;9e72   ; en que pantalla sale
	ld (hl),a			;9e75   ; lo guarda donde apunta HL: en que pantalla sale
	inc hl			;9e76   ; HL al byte siguiente, que es el que toca
	ld a,(0771ah)		;9e77   ; hacia donde iba el que agarra
	ld (hl),a			;9e7a   ; lo guarda donde apunta HL: hacia donde iba el que agarra
	inc hl			;9e7b   ; HL al byte siguiente, para la proxima
	inc hl			;9e7c   ; HL al byte siguiente, para la proxima
	inc hl			;9e7d   ; HL al byte siguiente, que es el que toca
	ld a,0a4h		;9e7e   ; 0xA4, para guardarlo donde apunta HL
	ld (hl),a			;9e80   ; lo guarda donde apunta HL
	inc hl			;9e81   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;9e82   ; lo guarda donde apunta HL
	dec hl			;9e83   ; HL, al byte de antes
	call siguiente_dibujo		;9e84   ; de la lista de su animacion
	dec hl			;9e87   ; HL, al byte de antes
	ld (hl),a			;9e88   ; lo guarda donde apunta HL: de la lista de su animacion
	ld hl,00000h		;9e89
	ld (0771ch),hl		;9e8c   ; guarda de donde sale el disparo enemigo
	and a			;9e8f   ; sale sin acarreo, y con Z si A es cero
	ret			;9e90   ; sale con Z si A es cero, y sin acarreo de disparo_enemigo_guardado
disparo_enemigo:		; Disparo enemigo
	inc hl			;9e91   ; HL al byte siguiente, para la proxima
	inc hl			;9e92   ; HL al byte siguiente, para la proxima
	inc hl			;9e93   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9e94   ; lee el byte que toca
	sub 006h		;9e95   ; A - 6
	ld (hl),a			;9e97   ; lo guarda donde apunta HL
	jp m,disparo_enemigo_1		;9e98   ; se ha salido por arriba: se acabo
	ld bc,00005h		;9e9b   ; 5: para sumarlo
	add hl,bc			;9e9e   ; HL + 5: para sumarlo
	call siguiente_dibujo		;9e9f   ; de la lista de su animacion
	dec hl			;9ea2   ; HL, al byte de antes
	ld (hl),a			;9ea3   ; lo guarda donde apunta HL: de la lista de su animacion
	ret nc			;9ea4   ; sale de disparo_enemigo si no hay acarreo: de la lista de su animacion
	ld bc,00004h		;9ea5   ; 4: para restarlo
	and a			;9ea8   ; quita el acarreo antes de restar
	sbc hl,bc		;9ea9   ; HL - 4: para restarlo
disparo_enemigo_1:
	dec hl			;9eab   ; HL, al byte de antes
	dec hl			;9eac   ; HL, al byte de antes
	ld de,disparo_enemigo_guardado		;9ead   ; la rutina: disparo enemigo guardado
	ld (hl),d			;9eb0   ; guarda disparo enemigo guardado, byte alto
	dec hl			;9eb1   ; HL, al byte de antes
	ld (hl),e			;9eb2   ; guarda disparo enemigo guardado, byte bajo
	scf			;9eb3   ; acarreo: disparo_enemigo dice que no
	ret			;9eb4   ; sale con acarreo de disparo_enemigo
mira_si_le_das_y_anda:		; Mira si le das y anda
	call que_toca_un_enemigo		;9eb5   ; tu golpe, tu disparo o el suelo
	jp z,le_das_a_un_enemigo		;9eb8   ; si: le das a un enemigo
anda_un_enemigo:		; Con la camara y su velocidad
	ld bc,0000dh		;9ebb   ; 13: para sumarlo
	add hl,bc			;9ebe   ; HL + 13: para sumarlo
	ld a,(hl)			;9ebf   ; lee el byte que toca
	or a			;9ec0   ; 13: para sumarlo: es cero?
	ld d,000h		;9ec1
	jp p,anda_un_enemigo_1		;9ec3   ; va hacia la derecha: el resto se reparte sin cambiar el signo
	ld d,001h		;9ec6
anda_un_enemigo_1:
	ld a,(0772dh)		;9ec8   ; lo que se ha movido la camara
	add a,a			;9ecb   ; x 4: lo que se ha movido la camara
	add a,a			;9ecc   ; x 4: lo que se ha movido la camara
	add a,(hl)			;9ecd   ; lo que se ha movido la camara + lo que + 13: para sumarlo
	inc hl			;9ece   ; HL al byte siguiente, para la proxima
	or a			;9ecf   ; lo que se ha movido la camara + 13: para sumarlo: es cero?
	jp p,anda_un_enemigo_2		;9ed0   ; va hacia la derecha: el resto se reparte sin cambiar el signo
	sub (hl)			;9ed3   ; lo que se ha movido la camara + 13 - 13: para sumarlo
	neg		;9ed4   ; lo que se ha movido la camara - 13: para sumarlo, con el signo cambiado
	ld c,a			;9ed6   ; lo que se ha movido la camara - 13: para sumarlo, a C
	srl a		;9ed7   ; lo que se ha movido la camara - 13: para sumarlo: entre 2
	srl a		;9ed9   ; lo que se ha movido la camara - 13: para sumarlo: entre 2
	srl a		;9edb   ; lo que se ha movido la camara - 13: para sumarlo: entre 2
	neg		;9edd   ; lo que se ha movido la camara - 13: para sumarlo, con el signo cambiado
	ld e,a			;9edf   ; lo que se ha movido la camara - 13: para sumarlo, a E
	ld a,c			;9ee0   ; lo que se ha movido la camara - 13: para sumarlo, a A
	jr anda_un_enemigo_3		;9ee1   ; adelante, a 0x9EEB
anda_un_enemigo_2:
	add a,(hl)			;9ee3   ; lo que se ha movido la camara + 13 + 13: para sumarlo
	ld e,a			;9ee4   ; lo que se ha movido la camara + 13: para sumarlo, a E
	srl e		;9ee5   ; lo que se ha movido la camara + 13: para sumarlo: entre 2
	srl e		;9ee7   ; lo que se ha movido la camara + 13: para sumarlo: entre 2
	srl e		;9ee9   ; lo que se ha movido la camara + 13: para sumarlo: entre 2
anda_un_enemigo_3:
	and 007h		;9eeb   ; lo que se ha movido la camara + 13: para sumarlo: solo los bits de 7
	ld (hl),a			;9eed   ; lo guarda donde apunta HL
	ld bc,00006h		;9eee   ; 6: para restarlo
	sbc hl,bc		;9ef1   ; 13: para sumarlo - 6: para restarlo
	ld a,e			;9ef3   ; lo que se ha movido la camara + 13: para sumarlo, a A
	or a			;9ef4   ; lo que se ha movido la camara + 13: para sumarlo: es cero?
	jr z,anda_un_enemigo_4		;9ef5   ; si: adelante, a 0x9EFF
	push de			;9ef7   ; guarda DE mientras llama a siguiente_dibujo
	call siguiente_dibujo		;9ef8   ; de la lista de su animacion
	dec hl			;9efb   ; HL, al byte de antes
	ld (hl),a			;9efc   ; lo guarda donde apunta HL: de la lista de su animacion
	inc hl			;9efd   ; HL al byte siguiente, para la proxima
	pop de			;9efe   ; DE otra vez, como en 0x9EF7
anda_un_enemigo_4:
	ld a,d			;9eff
	ex af,af'			;9f00   ; guarda A en el otro juego
	ld c,006h		;9f01
	and a			;9f03   ; quita el acarreo antes de restar
	sbc hl,bc		;9f04   ; HL - BC
	ld a,e			;9f06
	add a,(hl)			;9f07
	ld e,a			;9f08
	inc hl			;9f09   ; HL al byte siguiente, para la proxima
	inc hl			;9f0a   ; HL al byte siguiente, para la proxima
	inc hl			;9f0b   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9f0c   ; recupera el A guardado
	ld (hl),a			;9f0d   ; lo guarda donde apunta HL
	dec hl			;9f0e   ; HL, al byte de antes
	ld a,(hl)			;9f0f   ; lee el byte que toca: si se pasa de columna
	call sigue_en_otra_pantalla		;9f10   ; si se pasa de columna
	ld (hl),a			;9f13   ; lo guarda donde apunta HL: si se pasa de columna
	dec hl			;9f14   ; HL, al byte de antes
	dec hl			;9f15   ; HL, al byte de antes
	ld (hl),e			;9f16
	and a			;9f17   ; sale sin acarreo, y con Z si A es cero
	ret			;9f18   ; sale con Z si A es cero, y sin acarreo de anda_un_enemigo
que_toca_un_enemigo:		; Tu golpe, tu disparo o el suelo
	ld a,(07ec4h)		;9f19   ; la cuenta de cuadros
	and 001h		;9f1c   ; la cuenta de cuadros: solo los bits de 1
	ret nz			;9f1e   ; sale de que_toca_un_enemigo si no es cero: la cuenta de cuadros
	push hl			;9f1f   ; guarda HL mientras llama a columna_en_la_ventana
	inc hl			;9f20   ; HL al byte siguiente, para la proxima
	inc hl			;9f21   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;9f22   ; E, byte bajo de la direccion leida
	inc hl			;9f23   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;9f24   ; D, byte alto: columna en la ventana
	inc hl			;9f25   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9f26   ; lee el byte que toca
	push de			;9f27   ; guarda DE mientras llama a columna_en_la_ventana
	call columna_en_la_ventana		;9f28   ; columna en la ventana
	ld a,e			;9f2b
	add a,007h		;9f2c   ; A + 7
	cp 02ah		;9f2e   ; 0x2A?
	pop de			;9f30   ; DE otra vez, como en 0x9F27
	jr c,que_toca_un_enemigo_1		;9f31   ; si: adelante, a 0x9F38
	pop hl			;9f33   ; HL otra vez, como en 0x9F1F
	xor a			;9f34   ; A a cero, y sin acarreo
	ld a,000h		;9f35
	ret			;9f37   ; fin de que_toca_un_enemigo
que_toca_un_enemigo_1:
	ld a,(hl)			;9f38   ; lee el byte que toca
	inc hl			;9f39   ; HL al byte siguiente, que es el que toca
	ex af,af'			;9f3a   ; guarda A en el otro juego
	ld a,(hl)			;9f3b   ; lee el byte que toca
	or a			;9f3c   ; sin acarreo
	inc e			;9f3d
	inc e			;9f3e
	ex af,af'			;9f3f   ; recupera el A guardado
	ld bc,00402h		;9f40
	push af			;9f43   ; guarda A y banderas, que saldra en BC
	push de			;9f44   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;9f45   ; lo menor de lo que haya
	pop de			;9f48   ; DE otra vez, como en 0x9F44
	pop bc			;9f49   ; BC, con lo que habia en A y banderas
	pop hl			;9f4a   ; saca HL, que se guardo antes de llegar aqui
	cp 038h		;9f4b   ; 0x38?
	ret z			;9f4d   ; sale de que_toca_un_enemigo si es igual
	cp 040h		;9f4e   ; 0x40?
	ret z			;9f50   ; sale de que_toca_un_enemigo si es igual
	cp 018h		;9f51   ; 0x18?
	ret z			;9f53   ; sale de que_toca_un_enemigo si es igual
	cp 020h		;9f54   ; 0x20?
	ret z			;9f56   ; sale de que_toca_un_enemigo si es igual
	ld a,(07718h)		;9f57   ; la altura del suelo
	ld d,a			;9f5a   ; la altura del suelo, a D
	ld a,b			;9f5b
	ld bc,00102h		;9f5c
	push hl			;9f5f   ; guarda HL mientras llama a que_hay_en_un_rectangulo
	call que_hay_en_un_rectangulo		;9f60   ; lo menor de lo que haya
	pop hl			;9f63   ; HL otra vez, como en 0x9F5F
	cp 000h		;9f64   ; 0?
	ld a,008h		;9f66
	ret			;9f68   ; fin de que_toca_un_enemigo
le_das_a_un_enemigo:		; Le das a un enemigo
	cp 000h		;9f69   ; 0?
	jp z,enemigo_que_se_guarda		;9f6b   ; si: enemigo que se guarda
	cp 018h		;9f6e   ; 0x18?
	jr nz,$+99		;9f70   ; no: enemigo echado a la izquierda
enemigo_echado_a_la_derecha:		; Enemigo echado a la derecha
	ld bc,enemigo_que_retrocede		;9f72
	ld (hl),c			;9f75   ; guarda enemigo que retrocede, byte bajo
	inc hl			;9f76   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9f77   ; guarda enemigo que retrocede, byte alto
	inc hl			;9f78   ; HL al byte siguiente, para la proxima
	inc (hl)			;9f79
	and a			;9f7a   ; sale sin acarreo, y con Z si A es cero
	ret			;9f7b   ; sale con Z si A es cero, y sin acarreo de enemigo_echado_a_la_derecha
enemigo_que_retrocede:		; Enemigo que retrocede
	inc hl			;9f7c   ; HL al byte siguiente, para la proxima
	inc hl			;9f7d   ; HL al byte siguiente, para la proxima
	inc (hl)			;9f7e
enemigo_que_cae_al_morir:		; Enemigo que cae al morir
	ld bc,00008h		;9f7f   ; 8: para sumarlo
	add hl,bc			;9f82   ; HL + 8: para sumarlo
	ld a,(hl)			;9f83   ; lee el byte que toca
	add a,a			;9f84   ; 8: para sumarlo + 8: para sumarlo
	ld c,a			;9f85   ; 8: para sumarlo + 8: para sumarlo, a C
	ex de,hl			;9f86   ; HL pasa a DE, y al reves
	ld hl,09fb5h		;9f87   ; quince rutinas
	add hl,bc			;9f8a   ; quince rutinas + BC
	ld a,(hl)			;9f8b   ; lee quince rutinas
	inc hl			;9f8c   ; HL al byte siguiente de quince rutinas
	ld h,(hl)			;9f8d   ; H, de quince rutinas
	ld l,a			;9f8e   ; quince rutinas, a L
	ex de,hl			;9f8f   ; HL pasa a DE, y al reves
	inc hl			;9f90   ; HL al byte siguiente, para la proxima
	inc hl			;9f91   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9f92   ; lee el byte que toca
	sub 001h		;9f93   ; 8: para sumarlo - 1
	adc a,000h		;9f95   ; 8: para sumarlo + 0, con el acarreo
	jr z,enemigo_que_cae_al_morir_1		;9f97   ; si: adelante, a 0x9FA4: enemigo que se guarda
	ld (hl),a			;9f99   ; lo guarda donde apunta HL
	ld bc,0000ch		;9f9a   ; 12: para restarlo
	and a			;9f9d   ; quita el acarreo antes de restar
	sbc hl,bc		;9f9e   ; 8: para sumarlo - 12: para restarlo
	ld (hl),e			;9fa0   ; guarda E en 8: para sumarlo
	inc hl			;9fa1   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;9fa2   ; guarda D en 8: para sumarlo
	ret			;9fa3   ; fin de enemigo_que_cae_al_morir
enemigo_que_cae_al_morir_1:
	ld bc,0000ch		;9fa4   ; 12: para restarlo
	and a			;9fa7   ; quita el acarreo antes de restar
	sbc hl,bc		;9fa8   ; 8: para sumarlo - 12: para restarlo
	call enemigo_que_se_guarda		;9faa   ; enemigo que se guarda
	ld de,09635h		;9fad   ; la rutina: busca cual toca y le pone su rutina
	call enemigo_que_explota		;9fb0   ; enemigo que explota
	and a			;9fb3   ; sale sin acarreo, y con Z si A es cero
	ret			;9fb4   ; sale con Z si A es cero, y sin acarreo de enemigo_que_cae_al_morir

; ----------------------------------------------------------------------
; DATOS como_sigue_cada_enemigo: Quince rutinas
;   0x9fb5..0x9fd3  (30 bytes)
DATA_como_sigue_cada_enemigo:
	defb 000h,000h,06eh,097h,06eh,097h,06eh,097h,06eh,098h,06eh,098h,07bh,09ah,07bh,09ah	; 9fb5  ..n.n.n.n.n.{.{.
	defb 07bh,09ah,01ah,09ch,01ah,09ch,01ah,09ch,045h,09dh,068h,099h,068h,099h	; 9fc5  {.......E.h.h.

; ======================================================================
; CODIGO 0x9fd3..0xa045  (114 bytes)
; ======================================================================


enemigo_echado_a_la_izquierda:		; Enemigo echado a la izquierda
	cp 020h		;9fd3   ; 0x20?
	jr nz,enemigo_que_retrocede_2_1		;9fd5   ; no: adelante, a 0x9FE6
enemigo_echado_a_la_izquierda_1:
	ld bc,enemigo_que_retrocede_2		;9fd7
	ld (hl),c			;9fda   ; guarda enemigo que retrocede 2, byte bajo en 7: para sumarlo
	inc hl			;9fdb   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;9fdc   ; guarda enemigo que retrocede 2, byte alto en 7: para sumarlo
	inc hl			;9fdd   ; HL al byte siguiente, para la proxima
	dec (hl)			;9fde   ; 7: para sumarlo - 1
	and a			;9fdf   ; sale sin acarreo, y con Z si A es cero
	ret			;9fe0   ; sale con Z si A es cero, y sin acarreo de enemigo_echado_a_la_izquierda
enemigo_que_retrocede_2:		; Enemigo que retrocede 2
	inc hl			;9fe1   ; HL al byte siguiente, para la proxima
	inc hl			;9fe2   ; HL al byte siguiente, para la proxima
	dec (hl)			;9fe3
	jr $-101		;9fe4   ; enemigo que cae al morir
enemigo_que_retrocede_2_1:
	ex af,af'			;9fe6   ; guarda A en el otro juego
	ld bc,0000ch		;9fe7   ; 12: para sumarlo
	add hl,bc			;9fea   ; 7: para sumarlo + 12: para sumarlo
	ld a,(hl)			;9feb   ; lee el byte que toca
	sub 002h		;9fec   ; 7: para sumarlo - 2
	jr nc,enemigo_que_retrocede_2_2		;9fee   ; no: adelante, a 0x9FF1
	xor a			;9ff0   ; A a cero, y sin acarreo
enemigo_que_retrocede_2_2:
	ld (hl),a			;9ff1   ; lo guarda donde apunta HL
	sbc hl,bc		;9ff2   ; 7: para sumarlo - 12: para sumarlo
	ex af,af'			;9ff4   ; recupera el A guardado
	cp 038h		;9ff5   ; 0x38?
	jp z,enemigo_echado_a_la_derecha		;9ff7   ; si: enemigo echado a la derecha
	cp 040h		;9ffa   ; 0x40?
	jr z,enemigo_echado_a_la_izquierda_1		;9ffc   ; si: atras, a 0x9FD7
	call enemigo_que_se_guarda		;9ffe   ; enemigo que se guarda
	ld de,09635h		;a001   ; la rutina: busca cual toca y le pone su rutina
	call enemigo_que_explota		;a004   ; enemigo que explota
	and a			;a007   ; sale sin acarreo, y con Z si A es cero
	ret			;a008   ; sale con Z si A es cero, y sin acarreo de enemigo_que_retrocede_2
apunta_una_ficha_de_mas:		; Apunta una ficha de mas
	ex de,hl			;a009   ; HL pasa a DE, y al reves
	ld hl,0a046h		;a00a   ; cuantas fichas de mas hay
	ld a,(hl)			;a00d   ; lee cuantas fichas de mas hay
	inc (hl)			;a00e   ; cuantas fichas de mas hay + 1
	inc hl			;a00f   ; HL al byte siguiente de cuantas fichas de mas hay
	add a,a			;a010   ; x 2: cuantas fichas de mas hay
	ld c,a			;a011   ; cuantas fichas de mas hay + cuantas fichas de mas, a C
	ld b,000h		;a012   ; B a cero: solo cuenta C
	add hl,bc			;a014   ; cuantas fichas de mas hay + BC
	ld (hl),e			;a015   ; guarda E en cuantas fichas de mas hay
	inc hl			;a016   ; HL al byte siguiente de cuantas fichas de mas hay
	ld (hl),d			;a017   ; guarda D en cuantas fichas de mas hay
	ex de,hl			;a018   ; HL pasa a DE: cuantas fichas de mas hay
	scf			;a019   ; acarreo: apunta_una_ficha_de_mas dice que no
	ret			;a01a   ; sale con acarreo de apunta_una_ficha_de_mas
saca_una_ficha_de_mas:		; Saca una ficha de mas
	ex de,hl			;a01b   ; HL pasa a DE, y al reves
	ld hl,0a045h		;a01c   ; cuantas fichas de mas se han sacado
	ld a,(hl)			;a01f   ; lee cuantas fichas de mas se han sacado
	inc (hl)			;a020   ; cuantas fichas de mas se han sacado + 1
	inc hl			;a021   ; HL al byte siguiente de cuantas fichas de mas se han sacado
	cp (hl)			;a022   ; cuantas fichas de mas se han sacado, contra cuantas fichas de mas se han sacado
	jr nz,saca_una_ficha_de_mas_1		;a023   ; no: adelante, a 0xA02B
	xor a			;a025   ; A a cero, y sin acarreo
	ld (hl),a			;a026   ; lo guarda en cuantas fichas de mas se han sacado
	dec hl			;a027   ; HL, al byte de antes de cuantas fichas de mas se han sacado
	ld (hl),a			;a028   ; lo guarda en cuantas fichas de mas se han sacado
	scf			;a029   ; acarreo: saca_una_ficha_de_mas dice que no
	ret			;a02a   ; sale con acarreo de saca_una_ficha_de_mas
saca_una_ficha_de_mas_1:
	inc hl			;a02b   ; HL al byte siguiente, para la proxima
	add a,a			;a02c   ; cuantas fichas de mas se han sacado + cuantas fichas de mas se han sacado
	ld c,a			;a02d   ; cuantas fichas de mas se han + cuantas fichas de, a C
	ld b,000h		;a02e   ; B a cero: solo cuenta C
	add hl,bc			;a030   ; cuantas fichas de mas se han sacado + BC
	ld a,(hl)			;a031   ; lee el byte que toca
	inc hl			;a032   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;a033   ; H, de cuantas fichas de mas se han sacado
	ld l,a			;a034   ; cuantas fichas de mas se han sacado, a L
	ld bc,00010h		;a035   ; 16 bytes
	inc hl			;a038   ; HL al byte siguiente, para la proxima
	inc hl			;a039   ; HL al byte siguiente, para la proxima
	inc de			;a03a   ; DE al byte siguiente, para la proxima
	inc de			;a03b   ; DE al byte siguiente, para la proxima
	ldir		;a03c   ; copia BC bytes de HL a DE
	ld a,001h		;a03e   ; 1, para si hay que saltarse la marca
	ld (07717h),a		;a040   ; guarda si hay que saltarse la marca
	and a			;a043   ; sale sin acarreo, y con Z si A es cero
	ret			;a044   ; sale con Z si A es cero, y sin acarreo de saca_una_ficha_de_mas

; ----------------------------------------------------------------------
; DATOS fichas_de_mas: Fichas de mas
;   0xa045..0xa05b  (22 bytes)
DATA_fichas_de_mas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a045  ................
	defb 000h,000h,000h,000h,000h,000h	; a055

; ======================================================================
; CODIGO 0xa05b..0xa146  (235 bytes)
; ======================================================================


busca_sitio_por_la_derecha:		; Busca sitio por la derecha
	push de			;a05b   ; guarda DE mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	push hl			;a05c   ; guarda HL mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	ld a,(075cah)		;a05d   ; la columna de Lorna
	add a,004h		;a060   ; la columna de Lorna + 4
	ld e,a			;a062   ; la columna de Lorna, a E
	ld a,(07718h)		;a063   ; la altura del suelo
	ld d,a			;a066   ; la altura del suelo, a D
	ld a,(075cch)		;a067   ; la pantalla de Lorna
	push af			;a06a   ; guarda A y banderas, que saldra en BC
	push de			;a06b   ; guarda DE mientras llama a columna_en_la_ventana
	call columna_en_la_ventana		;a06c   ; columna en la ventana
	ld a,e			;a06f
	pop de			;a070   ; DE otra vez, como en 0xA06B
	pop bc			;a071   ; BC, con lo que habia en A y banderas
	sub 01ch		;a072   ; A - 0x1C
	jr nc,busca_sitio_por_la_derecha_2		;a074   ; no: adelante, a 0xA091
	neg		;a076   ; A, con el signo cambiado
	srl a		;a078   ; A: entre 2
	jr z,busca_sitio_por_la_derecha_2		;a07a   ; si: adelante, a 0xA091
	ld c,b			;a07c
	ld b,a			;a07d
busca_sitio_por_la_derecha_1:
	push bc			;a07e   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	push de			;a07f   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	ld a,c			;a080
	ld bc,00102h		;a081
	call que_hay_en_un_rectangulo		;a084   ; lo menor de lo que haya
	pop de			;a087   ; DE otra vez, como en 0xA07F
	pop bc			;a088   ; BC otra vez, como en 0xA07E
	cp 000h		;a089   ; 0?
	jr z,busca_sitio_por_la_derecha_3		;a08b   ; si: adelante, a 0xA094
	inc e			;a08d
	inc e			;a08e
	djnz busca_sitio_por_la_derecha_1		;a08f   ; repite desde 0xA07E, B vueltas: lo menor de lo que haya
busca_sitio_por_la_derecha_2:
	ld a,001h		;a091
	or a			;a093   ; A es cero?
busca_sitio_por_la_derecha_3:
	pop hl			;a094   ; HL otra vez, como en 0xA05C
	pop de			;a095   ; DE otra vez, como en 0xA05B
	ret			;a096   ; fin de busca_sitio_por_la_derecha
busca_sitio_por_la_izquierda:		; Busca sitio por la izquierda
	push de			;a097   ; guarda DE mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	push hl			;a098   ; guarda HL mientras llama a columna_en_la_ventana y que_hay_en_un_rectangulo
	ld a,(075cah)		;a099   ; la columna de Lorna
	inc a			;a09c   ; la columna de Lorna + 1
	inc a			;a09d   ; la columna de Lorna + 1
	ld e,a			;a09e   ; la columna de Lorna, a E
	ld a,(07718h)		;a09f   ; la altura del suelo
	ld d,a			;a0a2   ; la altura del suelo, a D
	ld a,(075cch)		;a0a3   ; la pantalla de Lorna
	push af			;a0a6   ; guarda A y banderas, que saldra en BC
	push de			;a0a7   ; guarda DE mientras llama a columna_en_la_ventana
	call columna_en_la_ventana		;a0a8   ; columna en la ventana
	ld a,e			;a0ab
	pop de			;a0ac   ; DE otra vez: esta fuera de la ventana: vale
	pop bc			;a0ad   ; BC, con lo que habia en A y banderas
	or a			;a0ae   ; sin acarreo
	jp m,busca_sitio_por_la_izquierda_2		;a0af   ; esta fuera de la ventana: vale
	srl a		;a0b2   ; A: entre 2
	jr z,busca_sitio_por_la_izquierda_2		;a0b4   ; si: adelante, a 0xA0CB
	ld c,b			;a0b6
	ld b,a			;a0b7
busca_sitio_por_la_izquierda_1:
	push bc			;a0b8   ; guarda BC mientras llama a que_hay_en_un_rectangulo
	push de			;a0b9   ; guarda DE mientras llama a que_hay_en_un_rectangulo
	ld a,c			;a0ba
	ld bc,00102h		;a0bb
	call que_hay_en_un_rectangulo		;a0be   ; lo menor de lo que haya
	pop de			;a0c1   ; DE otra vez, como en 0xA0B9
	pop bc			;a0c2   ; BC otra vez, como en 0xA0B8
	cp 000h		;a0c3   ; 0?
	jr z,busca_sitio_por_la_izquierda_3		;a0c5   ; si: adelante, a 0xA0CE
	dec e			;a0c7
	dec e			;a0c8
	djnz busca_sitio_por_la_izquierda_1		;a0c9   ; repite desde 0xA0B8, B vueltas: lo menor de lo que haya
busca_sitio_por_la_izquierda_2:
	ld a,001h		;a0cb
	or a			;a0cd   ; A es cero?
busca_sitio_por_la_izquierda_3:
	pop hl			;a0ce   ; HL otra vez, como en 0xA098
	pop de			;a0cf   ; DE otra vez, como en 0xA097
	ret			;a0d0   ; fin de busca_sitio_por_la_izquierda
siguiente_dibujo:		; De la lista de su animacion
	ld de,07732h		;a0d1   ; las animaciones
	ld c,(hl)			;a0d4
	ld b,000h		;a0d5   ; B a cero: solo cuenta C
	ex de,hl			;a0d7   ; HL pasa a DE, y al reves
	add hl,bc			;a0d8   ; las animaciones + BC
	ex de,hl			;a0d9   ; HL pasa a DE, y al reves
	ld a,(de)			;a0da   ; lee el byte que toca
	cp 0ffh		;a0db   ; es 0xFF?
	ccf			;a0dd   ; el acarreo, del reves: ahora avisa de lo contrario
	jr nz,siguiente_dibujo_1		;a0de   ; no: adelante, a 0xA0EB
	inc hl			;a0e0   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;a0e1
	dec hl			;a0e2   ; HL, al byte de antes
	ld de,07732h		;a0e3   ; las animaciones
	ex de,hl			;a0e6   ; HL pasa a DE: las animaciones
	add hl,bc			;a0e7   ; las animaciones + BC
	ex de,hl			;a0e8   ; HL pasa a DE, y al reves
	ld a,(de)			;a0e9   ; lee el byte que toca
	scf			;a0ea   ; acarreo: siguiente_dibujo dice que no
siguiente_dibujo_1:
	inc c			;a0eb
	ld (hl),c			;a0ec
	ret			;a0ed   ; fin de siguiente_dibujo
marca_donde_pega:		; Segun el dibujo
	cp 02ah		;a0ee   ; 0x2A?
	jr z,marca_donde_pega_1		;a0f0   ; si: adelante, a 0xA0FE: treinta y cuatro
	ld l,a			;a0f2
	ld a,(07717h)		;a0f3   ; si hay que saltarse la marca
	or a			;a0f6   ; si hay que saltarse la marca: es cero?
	ld a,000h		;a0f7   ; 0, para si hay que saltarse la marca
	ld (07717h),a		;a0f9   ; guarda si hay que saltarse la marca
	ld a,l			;a0fc
	ret nz			;a0fd   ; sale de marca_donde_pega si no es cero: si hay que saltarse la marca
marca_donde_pega_1:
	exx			;a0fe   ; cambia al otro juego de registros: treinta y cuatro
	ld hl,0a146h		;a0ff   ; treinta y cuatro
	ld de,00006h		;a102
	ld b,022h		;a105   ; 34 vueltas
marca_donde_pega_2:
	cp (hl)			;a107   ; A, contra treinta y cuatro
	jr nz,marca_donde_pega_4		;a108   ; no: adelante, a 0xA141
	push af			;a10a   ; guarda A y banderas mientras llama a marca_un_rectangulo
	push bc			;a10b   ; guarda BC mientras llama a marca_un_rectangulo
	push hl			;a10c   ; guarda HL mientras llama a marca_un_rectangulo
	inc hl			;a10d   ; HL al byte siguiente de treinta y cuatro
	ld a,(hl)			;a10e   ; lee treinta y cuatro
	ex af,af'			;a10f   ; guarda A en el otro juego
	inc hl			;a110   ; HL al byte siguiente de treinta y cuatro
	ld c,(hl)			;a111   ; C, byte bajo de treinta y cuatro
	inc hl			;a112   ; HL al byte siguiente de treinta y cuatro
	ld b,(hl)			;a113   ; B, byte alto de treinta y cuatro
	inc hl			;a114   ; HL al byte siguiente de treinta y cuatro
	ld e,(hl)			;a115   ; E, de treinta y cuatro
	inc hl			;a116   ; HL al byte siguiente de treinta y cuatro
	ld a,(hl)			;a117   ; lee treinta y cuatro
	add a,a			;a118   ; x 8: treinta y cuatro
	add a,a			;a119   ; x 8: treinta y cuatro
	add a,a			;a11a   ; x 8: treinta y cuatro
	ld d,a			;a11b   ; treinta y cuatro + treinta y + treinta y cuatro +, a D
	exx			;a11c   ; vuelve a los de antes
	ld a,b			;a11d   ; treinta y cuatro, a A
	exx			;a11e   ; cambia al otro juego de registros
	or a			;a11f   ; treinta y cuatro: es cero?
	jr z,marca_donde_pega_3		;a120   ; si: adelante, a 0xA12B
	ld a,006h		;a122   ; 6 menos treinta y cuatro
	sub e			;a124   ; 6 menos treinta y cuatro - treinta y cuatro
	sub c			;a125   ; 6 menos treinta y cuatro - treinta y - treinta y cuatro
	ld e,a			;a126   ; 6 menos treinta y cuatro - - treinta y cuatro, a E
	ex af,af'			;a127   ; recupera el A guardado
	add a,008h		;a128   ; treinta y cuatro + 8
	ex af,af'			;a12a   ; guarda A en el otro juego
marca_donde_pega_3:
	exx			;a12b   ; vuelve a los de antes
	push de			;a12c   ; guarda DE, que saldra en HL
	exx			;a12d   ; cambia al otro juego de registros
	pop hl			;a12e   ; HL, con lo que habia en DE
	ld a,e			;a12f   ; 6 menos treinta y cuatro - - treinta y cuatro, a A
	add a,l			;a130   ; 6 menos treinta y cuatro - - treinta y + L
	ld e,a			;a131
	ld a,d			;a132   ; treinta y cuatro + treinta y + treinta y cuatro +, a A
	add a,h			;a133   ; treinta y cuatro + treinta y + treinta + H
	ld d,a			;a134
	exx			;a135   ; vuelve a los de antes: marca un rectangulo
	ld a,c			;a136   ; treinta y cuatro, a A
	exx			;a137   ; cambia al otro juego de registros: marca un rectangulo
	call marca_un_rectangulo		;a138   ; marca un rectangulo
	pop hl			;a13b   ; HL otra vez, como en 0xA10C
	pop bc			;a13c   ; BC otra vez, como en 0xA10B
	pop af			;a13d   ; A y banderas otra vez, como en 0xA10A
	ld de,00006h		;a13e   ; 6: para sumarlo
marca_donde_pega_4:
	add hl,de			;a141   ; HL + 6: para sumarlo
	djnz marca_donde_pega_2		;a142   ; repite desde 0xA107, 34 vueltas
	exx			;a144   ; vuelve a los de antes
	ret			;a145   ; fin de marca_donde_pega

; ----------------------------------------------------------------------
; DATOS donde_pega_cada_figura: Treinta y cuatro: figura, marca, medidas y
;   sitio
;   0xa146..0xa212  (204 bytes)
DATA_donde_pega_cada_figura:
	defb 00ah,018h,002h,001h,003h,001h,00ch,018h,003h,002h,003h,003h,00fh,018h,002h,002h	; a146  ................
	defb 003h,000h,009h,038h,014h,002h,004h,003h,011h,008h,002h,004h,001h,000h,012h,008h	; a156  ...8............
	defb 002h,004h,001h,000h,013h,008h,002h,004h,001h,000h,014h,008h,002h,004h,001h,000h	; a166  ................
	defb 015h,008h,002h,004h,001h,000h,014h,028h,001h,001h,005h,001h,015h,028h,001h,001h	; a176  .......(.....(..
	defb 005h,001h,021h,008h,002h,006h,001h,0feh,022h,008h,001h,006h,001h,0feh,022h,028h	; a186  ..!....."....."(
	defb 004h,004h,001h,002h,01eh,028h,001h,004h,004h,001h,01dh,008h,002h,007h,001h,000h	; a196  .....(..........
	defb 01eh,008h,001h,007h,002h,000h,018h,038h,014h,001h,005h,001h,019h,028h,003h,001h	; a1a6  .......8.....(..
	defb 002h,001h,016h,008h,002h,004h,001h,001h,017h,008h,002h,004h,001h,001h,018h,008h	; a1b6  ................
	defb 002h,004h,001h,001h,019h,008h,002h,004h,001h,001h,023h,028h,004h,004h,0feh,001h	; a1c6  ..........#(....
	defb 024h,028h,004h,004h,0feh,001h,025h,028h,004h,004h,0feh,001h,025h,038h,003h,002h	; a1d6  $(....%(....%8..
	defb 002h,003h,025h,028h,002h,001h,005h,002h,02ah,008h,001h,001h,000h,004h,02ah,008h	; a1e6  ..%(....*.....*.
	defb 001h,001h,005h,004h,034h,008h,002h,002h,000h,000h,035h,008h,002h,002h,000h,000h	; a1f6  ....4.....5.....
	defb 036h,008h,002h,002h,000h,000h,037h,008h,002h,002h,000h,000h	; a206  6.....7.....

; ======================================================================
; CODIGO 0xa212..0xa2f6  (228 bytes)
; ======================================================================


marca_un_rectangulo:		; Marca un rectangulo
	ex af,af'			;a212   ; guarda A en el otro juego
	ld (0a228h),a		;a213   ; lo escribe dentro de la instruccion de 0xA227
	ex af,af'			;a216   ; recupera el A guardado: si se pasa de columna
	push bc			;a217   ; guarda BC mientras llama a sigue_en_otra_pantalla
	call sigue_en_otra_pantalla		;a218   ; si se pasa de columna
	pop bc			;a21b   ; BC otra vez: recortado a las dos pantallas
	call rectangulo_en_casillas		;a21c   ; recortado a las dos pantallas
	ld a,010h		;a21f   ; 0x10 menos B
	sub b			;a221   ; 0x10 menos B - B
	ld e,a			;a222
marca_un_rectangulo_1:
	ld d,b			;a223
marca_un_rectangulo_2:
	ld a,(hl)			;a224   ; lee el byte que toca
	and 007h		;a225   ; A: solo los bits de 7
	or 03fh		;a227   ; el numero se escribe aqui desde 0xA213
	ld (hl),a			;a229   ; lo guarda donde apunta HL
	inc hl			;a22a   ; HL al byte siguiente, para la proxima
	djnz marca_un_rectangulo_2		;a22b   ; repite desde 0xA224, B vueltas
	ld b,d			;a22d
	ld d,000h		;a22e   ; D a cero: solo cuenta E
	add hl,de			;a230   ; HL + DE
	dec c			;a231
	jr nz,marca_un_rectangulo_1		;a232   ; no: atras, a 0xA223
	ret			;a234   ; fin de marca_un_rectangulo
borra_las_marcas:		; Borra las marcas
	ld hl,00300h		;a235   ; las marcas de lo que cambia
	ld bc,00380h		;a238
	ld e,007h		;a23b
borra_las_marcas_1:
	ld a,(hl)			;a23d   ; lee las marcas de lo que cambia
	and e			;a23e   ; las marcas de lo que cambia, solo lo comun con E
	ld (hl),a			;a23f   ; lo guarda en las marcas de lo que cambia
	inc hl			;a240   ; HL al byte siguiente de las marcas de lo que cambia
	dec bc			;a241   ; BC, una vuelta menos
	ld a,b			;a242   ; queda algo en BC?
	or c			;a243   ; cero si los dos bytes de BC lo son
	jr nz,borra_las_marcas_1		;a244   ; no: atras, a 0xA23D
	scf			;a246   ; acarreo: borra_las_marcas dice que no
	ret			;a247   ; sale con acarreo de borra_las_marcas
que_hay_en_un_rectangulo:		; Lo menor de lo que haya
	call rectangulo_en_casillas		;a248   ; recortado a las dos pantallas
	ld a,010h		;a24b   ; 0x10 menos B
	sub b			;a24d   ; 0x10 menos B - B
	ld e,a			;a24e
	ld a,0ffh		;a24f
que_hay_en_un_rectangulo_1:
	push bc			;a251   ; guarda BC: el bucle lo gasta
	ld c,a			;a252
que_hay_en_un_rectangulo_2:
	ld a,(hl)			;a253   ; lee el byte que toca
	inc hl			;a254   ; HL al byte siguiente, para la proxima
	and 0fch		;a255   ; A: solo los bits de 0xFC
	cp 000h		;a257   ; 0?
	jr z,que_hay_en_un_rectangulo_3		;a259   ; si: adelante, a 0xA25F
	cp c			;a25b
	jr nc,que_hay_en_un_rectangulo_3		;a25c   ; no: adelante, a 0xA25F
	ld c,a			;a25e
que_hay_en_un_rectangulo_3:
	djnz que_hay_en_un_rectangulo_2		;a25f   ; repite desde 0xA253, B vueltas
	ld a,c			;a261
	add hl,de			;a262   ; HL + DE
	pop bc			;a263   ; BC otra vez, como en 0xA251
	dec c			;a264
	jr nz,que_hay_en_un_rectangulo_1		;a265   ; no: atras, a 0xA251
	cp 011h		;a267   ; 0x11?
	jr nc,que_hay_en_un_rectangulo_4		;a269   ; no: adelante, a 0xA26E
	ld a,004h		;a26b
	ret			;a26d   ; fin de que_hay_en_un_rectangulo
que_hay_en_un_rectangulo_4:
	cp 0ffh		;a26e   ; es 0xFF?
	ret nz			;a270   ; sale de que_hay_en_un_rectangulo si no es igual
	ld a,000h		;a271
	ret			;a273   ; fin de que_hay_en_un_rectangulo
rectangulo_en_casillas:		; Recortado a las dos pantallas
	call sigue_en_otra_pantalla		;a274   ; si se pasa de columna
	call columna_en_la_ventana		;a277   ; columna en la ventana
	ld a,d			;a27a
	cp 0a8h		;a27b   ; 0xA8?
	jr nc,rectangulo_en_casillas_1		;a27d   ; no: adelante, a 0xA27F
rectangulo_en_casillas_1:
	ld a,d			;a27f
	cp 0a0h		;a280   ; 0xA0?
	jr nc,rectangulo_en_casillas_4		;a282   ; no: adelante, a 0xA2A2
	cp 080h		;a284   ; 0x80?
	jr nc,rectangulo_en_casillas_2		;a286   ; no: adelante, a 0xA29B
	srl a		;a288   ; A: entre 2
	srl a		;a28a   ; A: entre 2
	srl a		;a28c   ; A: entre 2
	ld d,a			;a28e
	add a,b			;a28f
	cp 010h		;a290   ; 0x10?
	jr c,rectangulo_en_casillas_6		;a292   ; si: adelante, a 0xA2B8: asoma por la izquierda: hay que recortarlo
	ld a,010h		;a294   ; 0x10 menos D
	sub d			;a296   ; 0x10 menos D - D
	jr z,rectangulo_en_casillas_2		;a297   ; si: adelante, a 0xA29B
	jr nc,rectangulo_en_casillas_3		;a299   ; no: adelante, a 0xA29F
rectangulo_en_casillas_2:
	ld d,00fh		;a29b
	ld a,001h		;a29d
rectangulo_en_casillas_3:
	ld b,a			;a29f
	jr rectangulo_en_casillas_6		;a2a0   ; adelante, a 0xA2B8: asoma por la izquierda: hay que recortarlo
rectangulo_en_casillas_4:
	neg		;a2a2   ; A, con el signo cambiado
	srl a		;a2a4   ; A: entre 2
	srl a		;a2a6   ; A: entre 2
	srl a		;a2a8   ; A: entre 2
	and a			;a2aa   ; mira si A es cero
	cp b			;a2ab
	ld d,a			;a2ac
	jr nc,rectangulo_en_casillas_5		;a2ad   ; no: adelante, a 0xA2B3
	ld d,000h		;a2af
	ld b,001h		;a2b1
rectangulo_en_casillas_5:
	ld a,b			;a2b3
	sub d			;a2b4
	ld b,a			;a2b5
	ld d,000h		;a2b6
rectangulo_en_casillas_6:
	ld a,c			;a2b8
	ld a,e			;a2b9
	or a			;a2ba   ; sin acarreo
	jp m,rectangulo_en_casillas_8		;a2bb   ; asoma por la izquierda: hay que recortarlo
	cp 01ch		;a2be   ; 0x1C?
	jr c,rectangulo_en_casillas_7		;a2c0   ; si: adelante, a 0xA2C4
	ld a,01bh		;a2c2   ; 0x1B menos E
rectangulo_en_casillas_7:
	ld e,a			;a2c4   ; 0x1B menos E, a E
	add a,c			;a2c5   ; 0x1B menos E + C
	sub 01ch		;a2c6   ; A - 0x1C
	jr c,rectangulo_en_casillas_10		;a2c8   ; si: adelante, a 0xA2DF
	ld a,01ch		;a2ca   ; 0x1C menos 0x1B menos E
	sub e			;a2cc   ; 0x1C menos 0x1B menos E - 0x1B menos E
	ld c,a			;a2cd   ; 0x1C menos 0x1B menos E - 0x1B menos E, a C
	jr rectangulo_en_casillas_10		;a2ce   ; adelante, a 0xA2DF
rectangulo_en_casillas_8:
	neg		;a2d0   ; A, con el signo cambiado
	cp c			;a2d2
	ld e,a			;a2d3
	jr c,rectangulo_en_casillas_9		;a2d4   ; si: adelante, a 0xA2DA
	ld c,001h		;a2d6
	ld e,000h		;a2d8
rectangulo_en_casillas_9:
	ld a,c			;a2da
	sub e			;a2db
	ld c,a			;a2dc
	ld e,000h		;a2dd
rectangulo_en_casillas_10:
	ld a,e			;a2df
	ld l,a			;a2e0
	ld h,000h		;a2e1   ; H a cero, para multiplicar solo L
	add hl,hl			;a2e3   ; HL x 2, y quedan 3
	add hl,hl			;a2e4   ; HL x 2, y quedan 2
	add hl,hl			;a2e5   ; HL x 2, y quedan 1
	add hl,hl			;a2e6   ; HL x 2, y ya esta
	ld a,d			;a2e7
	ld de,00300h		;a2e8   ; las marcas de lo que cambia
	add hl,de			;a2eb   ; HL + las marcas de lo que cambia
	ld de,(0772bh)		;a2ec   ; donde empieza la ventana en las letras
	add hl,de			;a2f0   ; las marcas de lo que cambia + donde empieza la ventana en las letras
	ld e,a			;a2f1
	ld d,000h		;a2f2   ; D a cero: solo cuenta E
	add hl,de			;a2f4   ; las marcas de lo que cambia + DE
	ret			;a2f5   ; fin de rectangulo_en_casillas

; ----------------------------------------------------------------------
; DATOS resto_A2F6: Nadie lo lee
;   0xa2f6..0xa320  (42 bytes)
DATA_resto_A2F6:
	defb 000h,000h,0feh,0ffh,000h,000h,000h,001h,002h,000h,000h,000h,001h,001h,000h,000h	; a2f6  ................
	defb 000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h,000h	; a306  ................
	defb 004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h	; a316  ..........
