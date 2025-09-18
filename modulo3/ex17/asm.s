.section .data
.global ptrvec
.global num

.section .text
.global array_sort


array_sort:
	pushq %rbx
	pushq %r12 
	movq ptrvec(%rip),%rsi						
	movslq num(%rip),%rcx						
	movq $0,%r8									
	cmpq $0,%rcx								
	jz end
	
	
first_loop:
	movq $0,%r9									
	addq %r8,%r9								
	incq %r9									
	cmpq %r8,%rcx								
	jg second_loop								
	jmp end										


second_loop:
	cmpq %r9,%rcx								
	jle continuation_loop
	movl (%rsi,%r8,4),%ebx					 	
	movl (%rsi,%r9,4),%r12d	 				 	
	cmpl %ebx,%r12d								
	jg swap_elements
	incq %r9									
	jmp second_loop
	
	
	
swap_elements:			
	movl %r12d,(%rsi,%r8,4) 					
	movl %ebx,(%rsi,%r9,4)
	incq %r9									
	jmp second_loop								

continuation_loop:
	incq %r8									
	jmp first_loop

end:
	popq %r12									
	popq %rbx
	ret
