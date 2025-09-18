.section .data
	.global ptrvec
	.global num
	
.section .text
	.global vec_avg
	
vec_avg:
	call vec_sum					#calls vec sum
	movswl num(%rip),%ecx			#moves num value to ecx, extend from word to double word
	cmpl $0, %ecx					#compares if 0 equals ecx
	je zero							#if so, jumps to zero
	cdq								#sign extend double word to quad word
	idivl %ecx						#divides ecx by eax, keeps value on eax
	jmp end							#jumps to end
	
zero:
	movl $0, %eax					#moves 0 to eax
	jmp end							#jumps to end
	
end:
	ret
