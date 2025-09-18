.section .text
	.global greatest
	
greatest:
	cmpl %edi, %esi
	jg greater_b
	cmpl %edi, %edx
	jg greater_c
	movl %edi, %eax
	jmp end
	
greater_b:
	cmpl %esi, %edx
	jg greater_c
	movl %esi, %eax
	jmp end
	
greater_c:
	movl %edx, %eax
	jmp end
	
end:
	ret
