; ==========================================================================
; LORNA - MSX (Topo Soft) - el que suelta el anuncio
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x083f9


; ======================================================================
; CODIGO 0x83f9..0x8438  (63 bytes)
; ======================================================================


suelta_y_ensenia_el_anuncio:		; El de la FAD
	call descomprime		;83f9   ; de atras adelante
	jp 0a581h		;83fc
descomprime:		; De atras adelante: seguidos, repetidos o parejas
	ld hl,0923eh		;83ff
	ld de,0a5b0h		;8402
descomprime_1:
	ld a,(hl)			;8405   ; lee el byte que toca
	cp 080h		;8406
	jr z,descomprime_4		;8408   ; si: adelante, a 0x8423
	dec hl			;840a
	bit 7,a		;840b
	jr z,descomprime_3		;840d   ; si: adelante, a 0x841B: 0 vueltas
	and 07fh		;840f
	inc a			;8411
	ld b,a			;8412
	ld a,(hl)			;8413   ; lee el byte que toca
descomprime_2:
	ld (de),a			;8414   ; lo guarda donde apunta DE
	dec de			;8415
	djnz descomprime_2		;8416   ; repite desde 0x8414, B vueltas
	dec hl			;8418
	jr descomprime_1		;8419   ; atras, a 0x8405
descomprime_3:
	inc a			;841b
	ld c,a			;841c
	ld b,000h		;841d   ; 0 vueltas
	lddr		;841f
	jr descomprime_1		;8421   ; atras, a 0x8405
descomprime_4:
	dec hl			;8423
	ld a,(hl)			;8424   ; lee el byte que toca
	and a			;8425   ; mira si A es cero
	ret z			;8426   ; sale de descomprime si es cero
	inc a			;8427
	ld b,a			;8428
	dec hl			;8429
descomprime_5:
	ld a,(hl)			;842a   ; lee el byte que toca
	ld (de),a			;842b   ; lo guarda donde apunta DE
	dec hl			;842c
	dec de			;842d
	ld a,(hl)			;842e   ; lee el byte que toca
	ld (de),a			;842f   ; lo guarda donde apunta DE
	dec de			;8430
	inc hl			;8431   ; HL al byte siguiente, para la proxima
	djnz descomprime_5		;8432   ; repite desde 0x842A, B vueltas
	dec hl			;8434
	dec hl			;8435
	jr descomprime_1		;8436   ; atras, a 0x8405
