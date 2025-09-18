.section .data
	.global ptr1
	
.section .text
	.global zero_count
	
zero_count:
	movq ptr1(%rip), %rdi
	movl $0, %eax
	jmp verify
	
verify:
	movb (%rdi), %dl
	cmpb $0, %dl
	je end
	cmpb $48, %dl
	je increment
	incq %rdi
	jmp verify

increment:
	incl %eax
	incq %rdi
	jmp verify
	
end:
	ret
