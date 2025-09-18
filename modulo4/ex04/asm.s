.section .text
	.global sum_smaller
	
sum_smaller:
	movl %edi, %eax
	addl %esi, %eax
	
	cmpl %edi, %esi
	jg smaller
	
	movl %esi, (%rdx)
	jmp end
	
smaller:
	movl %edi, (%rdx)
	
end:
	ret
