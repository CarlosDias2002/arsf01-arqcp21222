.section .text
	.global call_incr
	
call_incr:

	pushq %rbp
	movq %rsp ,%rbp
	
	subq $8, %rsp
	
	movw $0xA1B2 , -8(%rbp)
	movb $0xC3 ,%sil
	
	leaq -8(%rbp), %rdi
	
	
	pushq %rsi
	pushq %rdi
	
	call incr 
	
	popq %rdi
	popq %rsi
	
	movswl -8(%rbp), %ecx
	
	addl %ecx, %eax
	
end:
	movq %rbp ,%rsp
	popq %rbp

	ret
