; ==========================================================================
; LORNA - MSX (Topo Soft) - el que suelta la presentacion
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0848c


; ======================================================================
; CODIGO 0x848c..0x84cb  (63 bytes)
; ======================================================================


suelta_y_ensenia_la_presentacion:		; La de Topo Soft
	call descomprime		;848c   ; de atras adelante
	jp 088b8h		;848f
descomprime:		; De atras adelante: seguidos, repetidos o parejas
	ld hl,09933h		;8492
	ld de,0a442h		;8495
descomprime_1:
	ld a,(hl)			;8498   ; lee el byte que toca
	cp 080h		;8499
	jr z,descomprime_4		;849b   ; si: adelante, a 0x84B6
	dec hl			;849d
	bit 7,a		;849e
	jr z,descomprime_3		;84a0   ; si: adelante, a 0x84AE: 0 vueltas
	and 07fh		;84a2
	inc a			;84a4
	ld b,a			;84a5
	ld a,(hl)			;84a6   ; lee el byte que toca
descomprime_2:
	ld (de),a			;84a7   ; lo guarda donde apunta DE
	dec de			;84a8
	djnz descomprime_2		;84a9   ; repite desde 0x84A7, B vueltas
	dec hl			;84ab
	jr descomprime_1		;84ac   ; atras, a 0x8498
descomprime_3:
	inc a			;84ae
	ld c,a			;84af
	ld b,000h		;84b0   ; 0 vueltas
	lddr		;84b2
	jr descomprime_1		;84b4   ; atras, a 0x8498
descomprime_4:
	dec hl			;84b6
	ld a,(hl)			;84b7   ; lee el byte que toca
	and a			;84b8   ; mira si A es cero
	ret z			;84b9   ; sale de descomprime si es cero
	inc a			;84ba
	ld b,a			;84bb
	dec hl			;84bc
descomprime_5:
	ld a,(hl)			;84bd   ; lee el byte que toca
	ld (de),a			;84be   ; lo guarda donde apunta DE
	dec hl			;84bf
	dec de			;84c0
	ld a,(hl)			;84c1   ; lee el byte que toca
	ld (de),a			;84c2   ; lo guarda donde apunta DE
	dec de			;84c3
	inc hl			;84c4   ; HL al byte siguiente, para la proxima
	djnz descomprime_5		;84c5   ; repite desde 0x84BD, B vueltas
	dec hl			;84c7
	dec hl			;84c8
	jr descomprime_1		;84c9   ; atras, a 0x8498
