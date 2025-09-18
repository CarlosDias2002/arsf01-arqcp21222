.section .text
	.global activate_2bits
	
activate_2bits:
	pushq %rbp
	movq %rsp ,%rbp
	
	pushq %rsi
	
	call activate_bit
	
	popq %rsi
	
	movl $31, %ecx
	subl %esi, %ecx
	movl %ecx, %esi
	
	pushq %rsi
	
	call activate_bit
	
	popq %rsi
	
end:
	movq %rbp ,%rsp
	popq %rbp
	ret
