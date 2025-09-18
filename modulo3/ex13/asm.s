.section .data
	.global ptrvec
	.global num

.section .text
	.global keep_positives


keep_positives:
	movq ptrvec(%rip),%rsi			
	movzwq num(%rip),%rcx			
	movl $0,%eax					
	cmpq $0,%rcx					
	jz end
	
arr_loop:
	cmpl $0,(%rsi)					
	jl negative
	jmp continuation


negative:
	movl %eax,(%rsi)				
	jmp continuation

continuation:
	addq $4,%rsi					
	incl %eax						
	loop arr_loop
	
end:
	ret
