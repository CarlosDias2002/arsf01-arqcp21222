.section .data
	.global ptr1
	
.section .text
	.global zero_count
	
zero_count:
	movq ptr1(%rip), %rdi
	movl $0, %eax

count_zero_loop:
	movb (%rdi), %cl
	cmpb $0, %cl
	je end
	cmpb $48, %cl
	je increment
	incq %rdi
	jmp count_zero_loop
	
increment:
	incl %eax
	incq %rdi
	jmp count_zero_loop
	
end:
	ret
