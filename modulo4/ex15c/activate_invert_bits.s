.section .text
.global activate_invert_bits

activate_invert_bits:

	pushq %rbp 
	movq %rsp,%rbp 

	call activate_bits
	
	not %eax				
	
	movq %rbp,%rsp
	popq %rbp
	
	ret
