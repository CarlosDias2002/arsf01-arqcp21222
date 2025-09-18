.section .text
	.global changes
	
changes:
	pushq %rbp
	movq %rsp ,%rbp

	movl $0xf00000, %esi
	movl (%rdi), %edx
	andl %esi, %edx
	
	movl $7, %ecx
	shll $20, %ecx
	
	cmpl %ecx, %edx
	jg change_bits
	
	jmp end
	
change_bits:
	movl (%rdi), %edx
	xorl %esi, %edx
	movl %edx, (%rdi)
	
end:
	movq %rbp ,%rsp
	popq %rbp
	ret
