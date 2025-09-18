.section .text
	.global count_bits_zero
	
count_bits_zero:
	movq $32, %rcx
	movl $0, %eax
	 
count_bits:
	shrl $1, %edi
	jc no_increment
	
	addl $1, %eax
	
no_increment:
	loop count_bits
	 
end:
	ret
