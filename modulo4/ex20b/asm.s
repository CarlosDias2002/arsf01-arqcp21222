.section .text
	.global sum_multiples_x
	
sum_multiples_x:
	pushq %rbp
	movq %rsp ,%rbp

	
	shrl $8, %esi
	movl $0, %ecx
	
	cmpb $0, %sil
	je end
	
loop_vec:
	
	cmpl $0, (%rdi)
	je end
	
	movw (%rdi), %ax
	cbw
	
	idiv %sil
	
	cmpb $0, %ah
	je inc
	
	incq %rdi
	
	jmp loop_vec
	
inc:
	 
	addb (%rdi), %cl
	incq %rdi
	jmp loop_vec
	
end:
	movsbl %cl, %eax
	movq %rbp ,%rsp
	popq %rbp
	ret
