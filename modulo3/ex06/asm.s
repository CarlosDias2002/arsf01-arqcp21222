.section .data
	.global ptr1

.section .text
	.global encrypt
	
encrypt:  
	
	movl $0, %eax
	movl $0, %edx
	movq ptr1(%rip), %rdx

loop:
	
	movb (%rdx), %cl
	cmp $0, %cl
	je end
	
	cmp $32, %cl
	je inc
	
	cmp $97, %cl
	je inc
	
	addb $2, (%rdx)
	incl %eax
	
inc:
	incq %rdx
	jmp loop
	
end:
	ret
