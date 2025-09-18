.section .data
	.global ptrvec
	.global num

.section .text
	.global sum_first_byte

sum_first_byte:
	pushq %rbx	
	movq ptrvec(%rip),%rsi						
	movl $0,%eax								
	movslq num(%rip),%rcx						
	cmpq $0,%rcx								
	jz end

arr_loop:
	movl (%rsi),%ebx							
	movsbl %bl,%edx								
	addl %edx,%eax								
	addq $4,%rsi	
	loop arr_loop
	
end: 
	popq %rbx
	ret
