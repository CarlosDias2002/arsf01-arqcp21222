.section .text
.global count_even

count_even:
	
	movl $0,%r8d		
	movslq %esi,%rcx	
	movl $2,%r9d		
	
	movl $0,%eax		
	cmpl $0,%esi		
	jz end
	
my_loop:
	
	movswl (%rdi),%eax	
	cdq				
	idiv %r9d			
	
	cmpl $0,%edx		
	jz increment
	
	jmp continuation
	
increment:
	
	incl %r8d			
	
continuation:
	
	addq $2,%rdi			
	loop my_loop
	
end:
	movl %r8d,%eax
	
	ret
