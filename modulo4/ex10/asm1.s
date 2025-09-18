.section .text
	.global incr
	
incr:
	pushq %rbp
	movq %rsp ,%rbp
	
	movw (%rdi), %dx
	movswl %dx, %eax
	
	movsbl %sil, %ecx
	
	addl %eax ,%ecx
	movw %cx, (%rdi)
	
end:
	movq %rbp ,%rsp
	popq %rbp
	ret
