; ==========================================================================
; LORNA - MSX (Topo Soft) - el que suelta el titulo
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08551


; ======================================================================
; CODIGO 0x8551..0x8590  (63 bytes)
; ======================================================================


suelta_y_ensenia_el_titulo:		; Suelta y ensenia el titulo
	call descomprime		;8551   ; de atras adelante
	jp 0a581h		;8554
descomprime:		; De atras adelante: seguidos, repetidos o parejas
	ld hl,09746h		;8557
	ld de,0a5b0h		;855a
descomprime_1:
	ld a,(hl)			;855d   ; lee el byte que toca
	cp 080h		;855e
	jr z,descomprime_4		;8560   ; si: adelante, a 0x857B
	dec hl			;8562
	bit 7,a		;8563
	jr z,descomprime_3		;8565   ; si: adelante, a 0x8573: 0 vueltas
	and 07fh		;8567
	inc a			;8569
	ld b,a			;856a
	ld a,(hl)			;856b   ; lee el byte que toca
descomprime_2:
	ld (de),a			;856c   ; lo guarda donde apunta DE
	dec de			;856d
	djnz descomprime_2		;856e   ; repite desde 0x856C, B vueltas
	dec hl			;8570
	jr descomprime_1		;8571   ; atras, a 0x855D
descomprime_3:
	inc a			;8573
	ld c,a			;8574
	ld b,000h		;8575   ; 0 vueltas
	lddr		;8577
	jr descomprime_1		;8579   ; atras, a 0x855D
descomprime_4:
	dec hl			;857b
	ld a,(hl)			;857c   ; lee el byte que toca
	and a			;857d   ; mira si A es cero
	ret z			;857e   ; sale de descomprime si es cero
	inc a			;857f
	ld b,a			;8580
	dec hl			;8581
descomprime_5:
	ld a,(hl)			;8582   ; lee el byte que toca
	ld (de),a			;8583   ; lo guarda donde apunta DE
	dec hl			;8584
	dec de			;8585
	ld a,(hl)			;8586   ; lee el byte que toca
	ld (de),a			;8587   ; lo guarda donde apunta DE
	dec de			;8588
	inc hl			;8589   ; HL al byte siguiente, para la proxima
	djnz descomprime_5		;858a   ; repite desde 0x8582, B vueltas
	dec hl			;858c
	dec hl			;858d
	jr descomprime_1		;858e   ; atras, a 0x855D
