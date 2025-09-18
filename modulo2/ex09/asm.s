.section .data
	.global A
	.global B
	.global C
	.global D

.section .text
	.global sum_and_subtract	#long sum_and_subtract(void)
	
sum_and_subtract:
	movsbq A(%rip), %rdx		#moves A to rdx, convert A to long
	movswq B(%rip), %rcx		#moves B to rcx, convert B to long
	movslq C(%rip), %rax		#moves C to rax, convert C to long
	movslq D(%rip), %rsi		#moves D to rsi, convert D to long
	addq %rdx, %rax				#adds rdx to rax, keeps result on rax
	subq %rsi, %rax				#subtracts rax with rsi, keeps result on rax
	addq %rcx, %rax				#adds rcx to rax, keeps result on rax
	ret
	
