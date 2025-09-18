.section .text
.global activate_bits

activate_bits:
	pushq %rbp 
	movq %rsp,%rbp 
	pushq %rbx
	
	movl $0,%eax 				
								
								
	movl %edx,%ebx				
	movl $0,%ecx				
	
		
rightSide:
	cmpl %ecx,%ebx				
	je continuation

	shll %eax					
	incl %eax					

	incl %ecx					
	jmp rightSide
	
continuation:
	orl %eax,%edi			 	
	movl $0,%eax 			 	
	
	movl $31,%ebx			 	
	subl %esi,%ebx			 	
	movl $0,%ecx			 	
	
leftSide:
	cmpl %ecx,%ebx				
	je end
	
	incl %eax					
	rorl %eax					
		
	incl %ecx					
	jmp leftSide
		
end:
	orl %edi,%eax
	
	popq %rbx
	movq %rbp,%rsp
	popq %rbp
	
	ret
