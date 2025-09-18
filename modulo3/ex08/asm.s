.section .data
	.global num
	.global ptrvec

.section .text
	.global vec_sum_even	
	
vec_sum_even:
	movq ptrvec(%rip), %rcx
	movl num(%rip), %edx
	movl $0, %edi

loop:
	cmp $0, %edx
	je end
	
	movl (%rcx), %eax 
	movl %eax, even(%rip)
	
	call test_even
	
	cmp $0, %eax
	je next
	
	addl (%rcx), %edi
	
next:
	addq $4, %rcx
	decl %edx
	jmp loop
	
end:
	movl %edi, %eax
	ret
