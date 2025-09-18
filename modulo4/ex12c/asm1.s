.section .text
	.global vec_count_bits_zero
	
vec_count_bits_zero:
	pushq %rbp
	movq %rsp ,%rbp
	
	movl $0, %ecx
	movl $0, %edx
	
	cmp %ecx, %esi
	je end

loop_values:
	pushq %rdi
	pushq %rcx
	pushq %rdx
	
	movl (%rdi,%rcx,4), %edi
	
	call count_bits_zero
	
	popq %rdx
	popq %rcx
	popq %rdi
	
	addl %eax, %edx
	
	incl %ecx
	
	cmp %ecx, %esi
	jne loop_values
	
end:
	movl %edx, %eax
	movq %rbp ,%rsp
	popq %rbp
	ret
