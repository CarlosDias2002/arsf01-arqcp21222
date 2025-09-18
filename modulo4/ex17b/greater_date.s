.section .text
.global greater_date

greater_date:

	pushq %rbp 
	movq %rsp,%rbp 
	
	movl %edi,%ecx				
	movl %esi,%edx				
	
	shrl $8,%ecx				
	shrl $8,%edx				
	
	cmpw %dx,%cx				
	jg date1Bigger	
	jl date2Bigger			
	
	movl %edi,%ecx				
	movl %esi,%edx				
	
	shrl $24,%ecx				
	shrl $24,%edx				
	
	cmpb %dl,%cl				
	jg date1Bigger
	jl date2Bigger	
	
	movl %edi,%ecx				
	movl %esi,%edx				
	
	cmpb %dl,%cl				
	jg date1Bigger
	jl date2Bigger	
	
		
date1Bigger:
	movl %edi,%eax
	jmp end
	
date2Bigger:
	movl %esi,%eax
	jmp end
	
end:
	movq %rbp,%rsp
	popq %rbp
	
	ret
