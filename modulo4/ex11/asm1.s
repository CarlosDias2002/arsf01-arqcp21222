.section .text
	.global proc
	
proc:
	pushq %rbp
	movq %rsp ,%rbp
	
	movl %edi, (%rsi)
	addl %edx, (%rsi)
	
	movl %edx, (%rcx)
	subl %edi, (%rcx)
	
	movw %r8w, (%r9)
	addw %dx, (%r9)
	
	pushq %rbx
	
	movb 16(%rbp), %bl
	movq 24(%rbp), %rax
	
	movb %bl, (%rax)
	addb %bl, (%rax)
	
end:
	popq %rbx
	movq %rbp ,%rsp
	popq %rbp
	ret
