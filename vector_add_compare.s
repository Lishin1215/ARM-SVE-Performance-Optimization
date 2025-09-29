	.arch armv8-a+sve
	.file	"vector_add_compare.c"
	.text
	.align	2
	.global	vector_add
	.type	vector_add, %function
vector_add:
.LFB8:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	x0, [sp, 24]
	str	x1, [sp, 16]
	str	x2, [sp, 8]
	str	wzr, [sp, 44]
	b	.L2
.L3:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	ldr	s0, [x0]
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	fadd	s0, s1, s0
	str	s0, [x0]
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L2:
	ldr	w1, [sp, 44]
	mov	w0, 61567
	movk	w0, 0x2fa, lsl 16
	cmp	w1, w0
	ble	.L3
	nop
	nop
	add	sp, sp, 48
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE8:
	.size	vector_add, .-vector_add
	.align	2
	.global	vector_add_sve
	.type	vector_add_sve, %function
vector_add_sve:
.LFB9:
	.cfi_startproc
	cntb	x12, all, mul #4
	add	x12, x12, 32
	.cfi_def_cfa_register 11
	mov	x11, sp
.SVLPSPL0:
	cmp	x12, 61440
	b.lt	.SVLPEND0
	sub	sp, sp, 61440
	str	xzr, [sp, 0]
	sub	x12, x12, 61440
	b	.SVLPSPL0
.SVLPEND0:
	sub	sp, sp, x12
	.cfi_escape 0xf,0xb,0x8f,0,0x92,0x2e,0,0x8,0x20,0x1e,0x23,0x20,0x22
	str	x0, [sp, 24]
	str	x1, [sp, 16]
	str	x2, [sp, 8]
	addpl	x0, sp, #6
	str	wzr, [x0, 28]
	b	.L5
.L6:
	addpl	x0, sp, #6
	ldr	w0, [x0, 28]
	mov	w1, 61568
	movk	w1, 0x2fa, lsl 16
	whilelt	p0.s, w0, w1
	add	x0, sp, 32
	str	p0, [x0, #7, mul vl]
	addpl	x0, sp, #6
	ldrsw	x0, [x0, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 24]
	add	x0, x1, x0
	add	x1, sp, 32
	ldr	p0, [x1, #7, mul vl]
	ld1w	z0.s, p0/z, [x0]
	ptrue	p0.b, all
	add	x0, sp, 32
	st1w	z0.s, p0, [x0, #1, mul vl]
	addpl	x0, sp, #6
	ldrsw	x0, [x0, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 16]
	add	x0, x1, x0
	add	x1, sp, 32
	ldr	p0, [x1, #7, mul vl]
	ld1w	z0.s, p0/z, [x0]
	ptrue	p0.b, all
	add	x0, sp, 32
	st1w	z0.s, p0, [x0, #2, mul vl]
	add	x0, sp, 32
	ldr	p0, [x0, #7, mul vl]
	ptrue	p1.b, all
	add	x0, sp, 32
	ld1w	z0.s, p1/z, [x0, #1, mul vl]
	ptrue	p1.b, all
	add	x0, sp, 32
	ld1w	z1.s, p1/z, [x0, #2, mul vl]
	fadd	z0.s, p0/m, z0.s, z1.s
	ptrue	p0.b, all
	add	x0, sp, 32
	st1w	z0.s, p0, [x0, #3, mul vl]
	addpl	x0, sp, #6
	ldrsw	x0, [x0, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 8]
	add	x0, x1, x0
	add	x1, sp, 32
	ldr	p0, [x1, #7, mul vl]
	ptrue	p1.b, all
	add	x1, sp, 32
	ld1w	z0.s, p1/z, [x1, #3, mul vl]
	st1w	z0.s, p0, [x0]
	cntw	x0
	mov	w1, w0
	addpl	x0, sp, #6
	ldr	w0, [x0, 28]
	add	w0, w1, w0
	addpl	x1, sp, #6
	str	w0, [x1, 28]
.L5:
	addpl	x0, sp, #6
	ldr	w1, [x0, 28]
	mov	w0, 61567
	movk	w0, 0x2fa, lsl 16
	cmp	w1, w0
	ble	.L6
	nop
	nop
	addvl	sp, sp, #4
	.cfi_def_cfa_offset 32
	add	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE9:
	.size	vector_add_sve, .-vector_add_sve
	.align	2
	.global	get_time_in_seconds
	.type	get_time_in_seconds, %function
get_time_in_seconds:
.LFB10:
	.cfi_startproc
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, 32]
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	add	x29, sp, 32
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 24]
	mov	x1, 0
	add	x0, sp, 8
	mov	x1, x0
	mov	w0, 1
	bl	clock_gettime
	ldr	d0, [sp, 8]
	scvtf	d1, d0
	ldr	d0, [sp, 16]
	scvtf	d0, d0
	mov	x0, 225833675390976
	movk	x0, 0x41cd, lsl 48
	fmov	d2, x0
	fdiv	d0, d0, d2
	fadd	d0, d1, d0
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 24]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	beq	.L9
	bl	__stack_chk_fail
.L9:
	ldp	x29, x30, [sp, 32]
	add	sp, sp, 48
	.cfi_restore 29
	.cfi_restore 30
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE10:
	.size	get_time_in_seconds, .-get_time_in_seconds
	.section	.rodata
	.align	3
.LC0:
	.string	"Time taken by regular vector_add: %f seconds\n"
	.align	3
.LC1:
	.string	"Time taken by vector_add_sve: %f seconds\n"
	.align	3
.LC2:
	.string	"Mismatch at index %d: %f != %f\n"
	.align	3
.LC3:
	.string	"Results match!"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB11:
	.cfi_startproc
	stp	x29, x30, [sp, -96]!
	.cfi_def_cfa_offset 96
	.cfi_offset 29, -96
	.cfi_offset 30, -88
	mov	x29, sp
	mov	x0, 49664
	movk	x0, 0xbeb, lsl 16
	bl	malloc
	str	x0, [sp, 48]
	mov	x0, 49664
	movk	x0, 0xbeb, lsl 16
	bl	malloc
	str	x0, [sp, 56]
	mov	x0, 49664
	movk	x0, 0xbeb, lsl 16
	bl	malloc
	str	x0, [sp, 64]
	mov	x0, 49664
	movk	x0, 0xbeb, lsl 16
	bl	malloc
	str	x0, [sp, 72]
	str	wzr, [sp, 28]
	b	.L11
.L12:
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 48]
	add	x0, x1, x0
	ldr	s0, [sp, 28]
	scvtf	s0, s0
	str	s0, [x0]
	ldr	w0, [sp, 28]
	fmov	s0, w0
	shl	v0.2s, v0.2s, 1
	ldrsw	x0, [sp, 28]
	lsl	x0, x0, 2
	ldr	x1, [sp, 56]
	add	x0, x1, x0
	scvtf	s0, s0
	str	s0, [x0]
	ldr	w0, [sp, 28]
	add	w0, w0, 1
	str	w0, [sp, 28]
.L11:
	ldr	w1, [sp, 28]
	mov	w0, 61567
	movk	w0, 0x2fa, lsl 16
	cmp	w1, w0
	ble	.L12
	bl	get_time_in_seconds
	str	d0, [sp, 80]
	str	wzr, [sp, 32]
	b	.L13
.L14:
	ldr	x2, [sp, 64]
	ldr	x1, [sp, 56]
	ldr	x0, [sp, 48]
	bl	vector_add
	ldr	w0, [sp, 32]
	add	w0, w0, 1
	str	w0, [sp, 32]
.L13:
	ldr	w0, [sp, 32]
	cmp	w0, 99
	ble	.L14
	bl	get_time_in_seconds
	str	d0, [sp, 88]
	ldr	d1, [sp, 88]
	ldr	d0, [sp, 80]
	fsub	d0, d1, d0
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	printf
	bl	get_time_in_seconds
	str	d0, [sp, 80]
	str	wzr, [sp, 36]
	b	.L15
.L16:
	ldr	x2, [sp, 72]
	ldr	x1, [sp, 56]
	ldr	x0, [sp, 48]
	bl	vector_add_sve
	ldr	w0, [sp, 36]
	add	w0, w0, 1
	str	w0, [sp, 36]
.L15:
	ldr	w0, [sp, 36]
	cmp	w0, 99
	ble	.L16
	bl	get_time_in_seconds
	str	d0, [sp, 88]
	ldr	d1, [sp, 88]
	ldr	d0, [sp, 80]
	fsub	d0, d1, d0
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	printf
	mov	w0, 1
	str	w0, [sp, 40]
	str	wzr, [sp, 44]
	b	.L17
.L20:
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 64]
	add	x0, x1, x0
	ldr	s1, [x0]
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 72]
	add	x0, x1, x0
	ldr	s0, [x0]
	fcmp	s1, s0
	beq	.L18
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 64]
	add	x0, x1, x0
	ldr	s0, [x0]
	fcvt	d2, s0
	ldrsw	x0, [sp, 44]
	lsl	x0, x0, 2
	ldr	x1, [sp, 72]
	add	x0, x1, x0
	ldr	s0, [x0]
	fcvt	d0, s0
	fmov	d1, d0
	fmov	d0, d2
	ldr	w1, [sp, 44]
	adrp	x0, .LC2
	add	x0, x0, :lo12:.LC2
	bl	printf
	str	wzr, [sp, 40]
	b	.L19
.L18:
	ldr	w0, [sp, 44]
	add	w0, w0, 1
	str	w0, [sp, 44]
.L17:
	ldr	w1, [sp, 44]
	mov	w0, 61567
	movk	w0, 0x2fa, lsl 16
	cmp	w1, w0
	ble	.L20
.L19:
	ldr	w0, [sp, 40]
	cmp	w0, 0
	beq	.L21
	adrp	x0, .LC3
	add	x0, x0, :lo12:.LC3
	bl	puts
.L21:
	ldr	x0, [sp, 48]
	bl	free
	ldr	x0, [sp, 56]
	bl	free
	ldr	x0, [sp, 64]
	bl	free
	ldr	x0, [sp, 72]
	bl	free
	mov	w0, 0
	ldp	x29, x30, [sp], 96
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
