format elf64 executable 3
segment readable writable
	msg db "move s to t.", 0xa
	len = $ - msg

segment readable executable
entry _start
_start:
	call main
	
	mov rax, 60
	xor rdi, rdi
	syscall

macro print arg1, arg2
{
	push rdi
	push rsi
	push rdx
	push rcx
	mov  al, arg1
	mov [msg + 5], al
	mov  al, arg2
	mov [msg + 10], al
	mov rax, 1
	mov rdi, 1
	mov rsi, msg
	mov rdx, len
	syscall
	push rcx
	push rdx
	push rsi
	push rdi
}



macro prepare_stack
{
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov [rbp - source], rdi
	mov [rbp - target], rsi
	mov [rbp - mid],    rdx
	mov [rbp - layers], rcx
}

macro return
{
	mov rsp, rbp
	pop rbp
	ret
}

	source equ 8
	target equ 16
	mid    equ 24
	layers equ 32

hanoi:
	prepare_stack
	mov rax, [rbp - layers]
	cmp rax, 1
	jne elsel
	print [rbp - source], [rbp - target]
	return
elsel:
	mov rdi, [rbp - source]
	mov rsi ,[rbp - mid]
	mov rdx, [rbp - target]
	mov rcx, [rbp - layers]
	sub rcx, 1
	call hanoi
	print [rbp - source], [rbp - target]
	mov rdi, [rbp - mid]
	mov rsi ,[rbp - target]
	mov rdx, [rbp - source]
	mov rcx, [rbp - layers]
	sub rcx, 1
	call hanoi
	return

main:
	push rbp
	mov rbp, rsp
	mov rdi, 'A'
	mov rsi, 'C'
	mov rdx, 'B'
	mov rcx, 5
	call hanoi
	mov rsp, rbp
	pop rbp
	ret
