.section .data
.global ptrvec
.global num

.section .text
.global vec_greater20

vec_greater20:
	movq ptrvec(%rip),%rsi					
	movslq  num(%rip),%rcx					
	movl $0,%eax							
	cmpq $0,%rcx							
	jz end									
	
arr_loop:
	cmpq $20,(%rsi)							
	jg greater
	jmp continuation						
	
greater:
	incl %eax								
	jmp continuation						
	
continuation:
	addq $8,%rsi							
	loop arr_loop							

end:	
	ret
