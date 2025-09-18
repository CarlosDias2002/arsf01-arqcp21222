.section .data
	.global ptrvec
	.global num
	
.section .text
	.global vec_zero
	
vec_zero:
	movl $0, %eax
	movq ptrvec(%rip), %rdx
	movl num(%rip), %ecx
	
loop:
	cmp $0, %ecx
	je end
	cmpw $100, (%rdx)
	jl inc
	movw $0, (%rdx)
	incl %eax
	
inc:
	addq $2, %rdx
	decl %ecx
	jmp loop
	
end:
	ret
