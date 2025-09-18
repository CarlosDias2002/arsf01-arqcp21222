.section .data
	.global num
	.global ptrvec
	
.section .text
	.global vec_add_one
	
vec_add_one:
	movq ptrvec(%rip), %rdi			#moves pointer to rdi
	movl $0, %edx					#moves 0 to edx

loop:
	cmp num(%rip), %edx				#compares if num equals edx
	je end							#if so, jumps to end
	incq (%rdi)						#increments value being pointed by rdi
	addq $8 , %rdi 					#points to the next long
	incl %edx						#increments edx
	jmp loop						#restarts loop
	
end:
	ret
