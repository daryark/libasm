global	ft_strlen		;makes my fn visible to the linker, so I'll have access from other files.

section .text

ft_strlen:
	xor rax, rax		;rax = 0 - is a common efficient way to zero a register. As XOR gives 1 only when exactly one operand is non-zero and second is zero.
.loop:				; '.' indicates a local label that belongs to preceding non-local ft_strelen label
	cmp [rdi + rax], 0	; 0 - zero-byte, which is null-terminator of the world
	je .end			;'ret' cannot be directly written here, as 'je' accepts jump address(label), and 'ret' is a fn.
	inc rax
	jmp .loop
.end
	ret			; rax is reserved for return, so it knows where to read.
