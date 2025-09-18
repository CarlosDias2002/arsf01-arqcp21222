.section .text
	.global calc
	
calc:
	movl (%rsi), %eax
	subl %edi, %eax
	imull %edx
	subl $2, %eax
end:
	ret
