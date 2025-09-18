.section .data
	.global ptrvec
	.global num
	
.section .text
	.global vec_sum
	
vec_sum:

	movq ptrvec(%rip), %rdi
	movzwq num(%rip), %rcx
	movl $0, %eax
	cmpq $0, %rcx
	jle end
	
iter:
	addl (%rdi), %eax
	addq $4, %rdi
	

	loop iter
	jmp end
	
end:
	ret
