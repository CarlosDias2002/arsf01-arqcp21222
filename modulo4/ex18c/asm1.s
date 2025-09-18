.section .text
	.global changes_vec
	
changes_vec:
	pushq %rbp
	movq %rsp ,%rbp
	
	movl $0, %ecx
	
loop_vec:
	cmpl %ecx, %esi
	je end
	
	pushq %rdi
	pushq %rsi
	pushq %rcx
	
	leaq (%rdi, %rcx, 4), %rdi
	call changes
	
	popq %rcx
	popq %rsi
	popq %rdi
	
	incl %ecx
	
	jmp loop_vec
	
	
end:
	movq %rbp ,%rsp
	popq %rbp
	ret
