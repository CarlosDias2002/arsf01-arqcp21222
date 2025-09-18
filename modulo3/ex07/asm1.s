.section .data
	.global ptr

.section .text
	.global decrypt #int


decrypt:
	movq ptr1(%rip), %rdx
	movl $0, %ecx
	movl $0, %eax

add_two:
		movb (%rdx), %cl 
		cmpb $0, %cl
		je end
		cmpb $32, %cl
		je increment
		cmpb $97, %cl
		je increment
		subq $2, (%rdx)
		incl %eax

increment:
		incq %rdx
		jmp add_two


end:
	ret
