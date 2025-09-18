.section .data
	.global ptrvec
	.global num
	
.section .text
	.global vec_sum
	
vec_sum:
	movq ptrvec(%rip), %rdi			#moves pointer to rdi
	movw $0, %dx					#moves 0 to dx
	movl $0, %eax					#moves 0 to eax
	
sum_loop:
	cmpw num(%rip), %dx				#compares if num equals edx
	je end							#if so, jumps to end
	addl (%rdi), %eax				#adds value being pointed by rdi to eax
	addq $4, %rdi					#points to the next int
	incw %dx						#increments dx
	jmp sum_loop					#restarts loop

end:
	ret
