.section .data
	.global ptr1
	.global ptr2
	.global num
	
.section .text
	.global swap
	
swap:
	movslq num(%rip),%rcx
	movq ptr1(%rip), %rax
	movq ptr2(%rip), %rdx
	cmpq $0, %rcx
	jle end 

arrloop:
	movb (%rax), %dil
	movb (%rdx), %sil
	movb %sil, (%rax)
	movb %dil, (%rdx)
	
	incq %rdx
	incq %rax
	loop arrloop
	
end:
	ret
