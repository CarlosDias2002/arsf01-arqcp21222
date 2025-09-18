.section .data
	.global ptr1
	
.section .text
	.global encrypt
	
encrypt:
	movq ptr1(%rip), %rdi			#moves pointer to rdi
	movl $0, %eax					#moves 0 to eax

checking_loop:
	movb (%rdi), %cl				#moves value being pointed to cl
	cmpb $0, %cl					#compare if 0 equals cl
	je end							#if so jumps to end
	cmpb $97, %cl					#compare if 97 equals cl
	je found_safe					#if so jumps to found_safe
	cmpb $32, %cl					#compare if 32 equals cl
	je found_safe					#if so jumps to found_safe
	addq $2, (%rdi)					#adds 2 to value being pointed
	incq %rdi						#points to next value
	incl %eax						#increments eax
	jmp checking_loop				#restarts loop
	
found_safe:
	incq %rdi						#points to next value
	jmp checking_loop				#restarts loop
	
end:
	ret
