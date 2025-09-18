.section .data
	.global num
	
.section .text
	.global steps 

steps:
	movq num(%rip), %rax #does every step of the intruction
	movq $3, %rcx
	imulq %rcx
	addq $6, %rax
	cqo
	idivq %rcx
	addq $12, %rax
	subq num(%rip), %rax
	subq $1, %rax
	ret
	
