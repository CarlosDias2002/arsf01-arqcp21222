
.section .data
	.global op1
	.global op2
	
.section .text
	.global sum2ints # long long sum2ints(void)

sum2ints:
	movslq op1(%rip), %rax #Stores the integers in a 64 bit register and then adds them
	movslq op2(%rip), %rsi
	addq %rsi, %rax
	ret
