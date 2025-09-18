.section .data
	.global op1
	.global op2
	
.section .text
	.global sum # void sum(void)

sum:
	movl op1(%rip), %ecx #place op1 in ecx  #moves the op1 value to the memory address
	movl op2(%rip), %eax #place op2 in eax	#moves the op2 value to the return address
	addl %ecx, %eax  #add ecx to eax. Result is in eax which is the return value 
	ret
