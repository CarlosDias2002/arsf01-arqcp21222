.section .text
	.global activate_bit
	
activate_bit:
	pushq %rbp
	movq %rsp ,%rbp

	movl (%rdi), %ecx
	
	movl $1, %r10d
	
	movl $0, %edx
	
	cmpl %edx, %esi
	je mask
	jne loop_shift
	
loop_shift:
	shll $1, %r10d
	
	incl %edx
	
	cmpl %edx, %esi
	je mask
	jne loop_shift
	
mask:
	orl %ecx, %r10d
	movl %r10d, (%rdi)
	
	cmpl %r10d, %ecx
	je no_change
	jne change
	
no_change:
	movl $0, %eax
	jmp end
	 
change:
	movl $1, %eax
	jmp end
	
end:
	movq %rbp ,%rsp
	popq %rbp
	ret
