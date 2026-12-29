; ==========================================================================
; LORNA - MSX (Topo Soft) - el lector de cinta
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x021e  (286 bytes)
; ======================================================================


lee_los_cuatro_bloques:		; Tres se sueltan solos, y el menu
	ld ix,083f9h		;0100
	ld de,00e46h		;0104
	ld a,0ffh		;0107
	scf			;0109   ; acarreo: lee_los_cuatro_bloques dice que no
	call lee_un_bloque		;010a   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,borra_la_memoria		;010d   ; no: si la cinta falla
	call 083f9h		;0110
	ld ix,0848ch		;0113
	ld de,014a8h		;0117
	ld a,0ffh		;011a
	scf			;011c   ; acarreo: lee_los_cuatro_bloques dice que no
	call lee_un_bloque		;011d   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,borra_la_memoria		;0120   ; no: si la cinta falla
	call 0848ch		;0123
	ld ix,08551h		;0126
	ld de,011f6h		;012a
	ld a,0ffh		;012d
	scf			;012f   ; acarreo: lee_los_cuatro_bloques dice que no
	call lee_un_bloque		;0130   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,borra_la_memoria		;0133   ; no: si la cinta falla
	call 08551h		;0136
	ld ix,0b000h		;0139
	ld de,016e6h		;013d
	ld a,0ffh		;0140
	scf			;0142   ; acarreo: lee_los_cuatro_bloques dice que no
	call lee_un_bloque		;0143   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp nc,borra_la_memoria		;0146   ; no: si la cinta falla
	jp 0b000h		;0149
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,acaba_de_leer		;014c   ; la rutina: para el motor y deja el borde como estaba
	push hl			;014f   ; guarda HL: se saca mas adelante, en otra parte
	push af			;0150   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;0151
	out (0abh),a		;0153   ; el motor del casete
	ld a,007h		;0155
	out (0a0h),a		;0157   ; elige el registro del PSG
	in a,(0a2h)		;0159   ; lee del PSG
	ld (0021eh),a		;015b   ; relleno entre rutinas
	ld a,007h		;015e
	out (0a0h),a		;0160   ; elige el registro del PSG
	ld a,0bfh		;0162
	out (0a1h),a		;0164   ; su valor
	ld a,00eh		;0166
	out (0a0h),a		;0168   ; elige el registro del PSG
	pop af			;016a   ; A y banderas otra vez, como en 0x0150
	inc d			;016b
	ex af,af'			;016c   ; guarda A en el otro juego
	dec d			;016d
	di			;016e   ; sin interrupciones mientras: espera un cambio
	ld a,005h		;016f
	ld c,a			;0171
	cp a			;0172
lee_un_bloque_1:
	call espera_un_cambio		;0173   ; espera un cambio
	jr nc,lee_un_bloque_1		;0176   ; no: atras, a 0x0173: espera un cambio
	ld hl,00415h		;0178
lee_un_bloque_2:
	djnz lee_un_bloque_2		;017b   ; repite desde 0x017B, B vueltas
	dec hl			;017d
	ld a,h			;017e   ; queda algo en HL?
	or l			;017f   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;0180   ; no: atras, a 0x017B
	call espera_dos_cambios		;0182   ; espera dos cambios
	jr nc,lee_un_bloque_1		;0185   ; no: atras, a 0x0173: espera un cambio
lee_un_bloque_3:
	ld b,09ch		;0187
	call espera_dos_cambios		;0189   ; espera dos cambios
	jr nc,lee_un_bloque_1		;018c   ; no: atras, a 0x0173: espera un cambio
	ld a,0c6h		;018e
	cp b			;0190
	jr nc,lee_un_bloque_1		;0191   ; no: atras, a 0x0173: espera un cambio
	inc h			;0193
	jr nz,lee_un_bloque_3		;0194   ; no: atras, a 0x0187: espera dos cambios
lee_un_bloque_4:
	ld b,0c9h		;0196
	call espera_un_cambio		;0198   ; espera un cambio
	jr nc,lee_un_bloque_1		;019b   ; no: atras, a 0x0173: espera un cambio
	ld a,b			;019d
	cp 0d4h		;019e
	jr nc,lee_un_bloque_4		;01a0   ; no: atras, a 0x0196: espera un cambio
	call espera_un_cambio		;01a2   ; espera un cambio
	ret nc			;01a5   ; sale de lee_un_bloque si espera_un_cambio vuelve con NC
	ld h,000h		;01a6
	ld b,0b0h		;01a8
	jr lee_un_bloque_9		;01aa   ; adelante, a 0x01C4: espera dos cambios
lee_un_bloque_5:
	ex af,af'			;01ac   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;01ad   ; no: adelante, a 0x01B4
	ld (ix+000h),l		;01af
	jr lee_un_bloque_7		;01b2   ; adelante, a 0x01BE
lee_un_bloque_6:
	rr c		;01b4
	xor l			;01b6
	ret nz			;01b7   ; sale de lee_un_bloque si no es cero
	ld a,c			;01b8
	rla			;01b9
	ld c,a			;01ba
	inc de			;01bb   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;01bc   ; adelante, a 0x01C0: espera dos cambios
lee_un_bloque_7:
	inc ix		;01be   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;01c0
	ex af,af'			;01c1   ; guarda A en el otro juego: espera dos cambios
	ld b,0b2h		;01c2
lee_un_bloque_9:
	ld l,001h		;01c4
lee_un_bloque_10:
	call espera_dos_cambios		;01c6   ; espera dos cambios
	ret nc			;01c9   ; sale de lee_un_bloque si espera_dos_cambios vuelve con NC
	ld a,0cbh		;01ca
	cp b			;01cc
	rl l		;01cd
	ld b,0b0h		;01cf
	jp nc,lee_un_bloque_10		;01d1   ; no: atras, a 0x01C6: espera dos cambios
	ld a,h			;01d4
	xor l			;01d5
	ld h,a			;01d6
	ld a,d			;01d7   ; DE es cero?
	or e			;01d8   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;01d9   ; no: atras, a 0x01AC
	ld a,h			;01db
	cp 001h		;01dc
	ret			;01de   ; sale con las banderas de esa comparacion de lee_un_bloque
espera_dos_cambios:		; Espera dos cambios
	call espera_un_cambio		;01df   ; espera un cambio
	ret nc			;01e2   ; sale de espera_dos_cambios si espera_un_cambio vuelve con NC
espera_un_cambio:		; Espera un cambio
	ld a,016h		;01e3
espera_un_cambio_1:
	dec a			;01e5
	jr nz,espera_un_cambio_1		;01e6   ; no: atras, a 0x01E5
	and a			;01e8   ; mira si A es cero
espera_un_cambio_2:
	inc b			;01e9
	nop			;01ea
	ret z			;01eb   ; sale de espera_un_cambio si es cero
	ld a,000h		;01ec
	in a,(0a2h)		;01ee   ; lee del PSG
	cpl			;01f0
	xor c			;01f1
	and 080h		;01f2
	jp z,espera_un_cambio_2		;01f4   ; si: atras, a 0x01E9
	ld a,c			;01f7
	cpl			;01f8
	ld c,a			;01f9
	ld a,r		;01fa
	and 00fh		;01fc
	out (099h),a		;01fe   ; al VDP
	ld a,087h		;0200
	out (099h),a		;0202   ; al VDP
	scf			;0204   ; acarreo: espera_un_cambio dice que no
	ret			;0205   ; sale con acarreo de espera_un_cambio
acaba_de_leer:		; Para el motor y deja el borde como estaba
	ld e,013h		;0206
	ld a,009h		;0208
	out (0abh),a		;020a   ; el motor del casete
	ld a,007h		;020c
	out (0a0h),a		;020e   ; elige el registro del PSG
	ld a,(0021eh)		;0210   ; relleno entre rutinas
	out (0a1h),a		;0213   ; su valor
	ld a,001h		;0215
	out (099h),a		;0217   ; al VDP
	ld a,087h		;0219
	out (099h),a		;021b   ; al VDP
	ret			;021d   ; fin de acaba_de_leer

; ----------------------------------------------------------------------
; DATOS relleno_021E: Relleno entre rutinas
;   0x021e..0x021f  (1 bytes)
DATA_relleno_021E:
	defb 000h	; 021e

; ======================================================================
; CODIGO 0x021f..0x0238  (25 bytes)
; ======================================================================


borra_la_memoria:		; Si la cinta falla: lo pone todo a cero y arranca de nuevo
	ld hl,00100h		;021f   ; la rutina: tres se sueltan solos, y el menu
	ld de,00101h		;0222
	ld bc,0011fh		;0225
	ldir		;0228   ; copia tres se sueltan solos, y el menu
	ld hl,00238h		;022a   ; un byte que nadie usa
	ld de,00239h		;022d
	ld bc,0fdc7h		;0230
	ldir		;0233   ; copia un byte que nadie usa
borra_la_memoria_1:
	jp borra_la_memoria_1		;0235   ; adelante, a 0x0235

; ----------------------------------------------------------------------
; DATOS suelto_0238: Un byte que nadie usa
;   0x0238..0x0239  (1 bytes)
DATA_suelto_0238:
	defb 06fh	; 0238
