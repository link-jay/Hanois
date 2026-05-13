.data
msg:	.string "move s to t.\n"
len	= . - msg - 1

.text
.global _start
_start:	
	call main

	mov $60, %rax
	mov $0, %rdi
	syscall

.macro print arg1 arg2
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	mov \arg1, %al
	mov %al, (msg + 5)
	mov \arg2, %al
	mov %al, (msg + 10)

	mov $1, %rax
	mov $1, %rdi
	lea msg, %rsi
	mov $len, %rdx
	syscall
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
.endm
.macro prepare_stack
	push %rbp
	mov %rsp, %rbp
	sub $32, %rsp
	mov %rdi, source(%rbp)
	mov %rsi, target(%rbp)
	mov %rdx,  mid(%rbp)
	mov %rcx,  layers(%rbp)
.endm
.macro return
	mov %rbp, %rsp
	pop %rbp
	ret
.endm

.equ	source, -8
.equ	target, -16
.equ	mid,    -24
.equ	layers, -32

hanoi:
	prepare_stack
	mov layers(%rbp), %rax
	cmp $1, %rax
	jne else
	print source(%rbp), target(%rbp)
	return
else:	
	mov source(%rbp), %rdi
	mov mid(%rbp),    %rsi
	mov target(%rbp), %rdx
	mov layers(%rbp), %rcx
	sub $1, %rcx
	call hanoi
	print source(%rbp), target(%rbp)
	mov mid(%rbp),    %rdi
	mov target(%rbp), %rsi
	mov source(%rbp), %rdx
	mov layers(%rbp), %rcx
	sub $1, %rcx
	call hanoi
	return
main:
	push %rbp
	mov %rsp, %rbp
	mov $'A', %rdi
	mov $'C', %rsi
	mov $'B', %rdx
	mov $5  , %rcx
	call hanoi
	mov %rbp, %rsp
	pop %rbp
	ret
