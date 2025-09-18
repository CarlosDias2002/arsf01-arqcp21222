.section .data
	.global ptr1
	.global ptr2
	
.section .text
	.global str_copy_porto
	
str_copy_porto:
	movq ptr1(%rip), %rdi
	movq ptr2(%rip), %rsi

str_loop:
	movb (%rdi), %cl
	movb %cl, (%rsi)
	cmpb $0, %cl
	je end
	cmpb $118, %cl
	je change_to_b
	incq %rdi
	incq %rsi
	jmp str_loop
	
change_to_b:
	movb $98, (%rsi)
	incq %rdi
	incq %rsi
	jmp str_loop

end:
	ret
