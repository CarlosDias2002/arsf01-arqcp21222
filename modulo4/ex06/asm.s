.section .text
	.global test_equal
	
test_equal:
	movb (%rdi), %dl
	movb (%rsi), %cl
	cmpb %dl, %cl
	jne not_equal
	incq %rdi
	incq %rsi
	cmpb $0, %dl
	je equal
	jmp test_equal
	
equal:
	movl $1, %eax
	jmp end
	
not_equal:
	movl $0, %eax
	jmp end

end:
	ret
