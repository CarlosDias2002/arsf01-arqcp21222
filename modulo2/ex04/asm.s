
.section .data
	.global op1
	.global op2
op3 :
	.quad 0
	.global op3  #initiates the op3 variable and makes it accessible to the interface
op4 :
	.quad 0
	.global op4  #initiates the op4 variable and makes it accessible to the interface
	
.section .text
	.global sum_v3 # long sum_v3(void)

sum_v3:
	movq op4(%rip), %rax 
	addq op3(%rip), %rax
	movslq op2(%rip), %rcx  #transforms the int variable op1 and op2 and registers them in a 64 bit memory address
	movslq op1(%rip), %rdx
	subq %rcx, %rax
	addq %rdx, %rax #returns a 64 bit memory address by adding op3 + op4 and op1 + op2
	ret
