.section .data
	.global ptr1
	.global ptr2
	
.section .text
	.global str_copy_porto2
	
str_copy_porto2:
	movq ptr1(%rip), %rdi
	movq ptr2(%rip), %rsi
	
copy:
	movb (%rdi), %dl
	cmpb $118, %dl
	je vByb
	cmpb $86, %dl
	je VByB
	movb %dl, (%rsi)
	cmpb $0, %dl
	je end
	incq %rsi
	incq %rdi
	jmp copy

vByb:
	movb $98, (%rsi)
	incq %rsi
	incq %rdi
	jmp copy
	
VByB:
	movb $66, (%rsi)
	incq %rsi
	incq %rdi
	jmp copy
	
end:
	ret
