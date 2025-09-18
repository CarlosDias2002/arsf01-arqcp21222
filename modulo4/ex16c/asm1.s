.section .text
	.global mixed_sum
	
mixed_sum:
	pushq %rbp
	movq %rsp ,%rbp
	
	pushq %rdi
	pushq %rsi
	pushq %rdx
	
	call join_bits
	
	popq %rdx
	popq %rsi
	popq %rdi
	
	movl %eax, %ecx
	
	movl %edi, %r9d
	movl %esi, %edi
	movl %r9d, %esi
	
	pushq %rdi
	pushq %rsi
	pushq %rdx
	pushq %rcx
	
	call join_bits
	
	popq %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	
	addl %ecx, %eax
	
end:
	movq %rbp ,%rsp
	popq %rbp
	ret
