.section .text
.global calculate

calculate:

	pushq %rbp 
	movq %rsp,%rbp 

	movl %esi,%ecx								
	addl %edi,%ecx
	
	movl %esi,%edx								
	movl %edi,%esi								
	movb $'+',%dil								

	movl %ecx,%eax								
	
	pushq %rdx
	pushq %rsi
	pushq %rax
						
	call print_result							
	
	popq %rax
	popq %rdx
	popq %rsi


	movl %edx,%ecx								
	imul %esi,%ecx								

	movb $'*',%dil								
	
	
	subl %ecx,%eax								
	
	pushq %rax
	call print_result
	popq %rax

	movq %rbp,%rsp
	popq %rbp
	
	ret
