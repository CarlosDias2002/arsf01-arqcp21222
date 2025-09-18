.section .data
	.global ptrvec
	.global num
	.global x

.section .text
	.global vec_search

vec_search:
	
	movq ptrvec(%rip),%rsi					
	movq $0,%rax							
	movslq  num(%rip),%rcx					
	movw x(%rip),%dx						
	cmpq $0,%rcx
	jz size_null
	
str_loop:
	cmpw %dx,(%rsi)						
	je found					
	addq $2,%rsi						
	loop str_loop						
	jmp end
	
size_null:
	movq $0,%rax
	jmp end

found:
	leaq (%rsi),%rax						
	
end:
	ret
