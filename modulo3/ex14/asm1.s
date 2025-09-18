.section .data
	.global ptrvec
	
.section .text
	.global vec_diff
	
vec_diff:
	pushq %rbx
	movl $0, %eax 
	movq ptrvec(%rip), %rcx
	movslq num(%rip), %rdx

loop:
	cmp $0, %rdx
	je end
	
	pushq %rdx
	pushq %rcx
	pushq %rax
	
	movw (%rcx), %di
	movw %di, x(%rip)
	call exists
	cmp $0, %eax
	je not_dup
	
	popq %rax
	popq %rcx
	popq %rdx
	
	addq $2, %rcx
	decq %rdx
	jmp loop

not_dup:
	popq %rax
	popq %rcx
	popq %rdx

    addq $2, %rcx
	incl %eax
	decq %rdx
	jmp loop

end:
	popq %rbx
	ret
