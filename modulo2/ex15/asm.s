.section .data
	.global A
	.global B
	.global C
	.global D
	
.section .text
	.global compute
	
compute:
	movl A(%rip), %eax		#moves value of A to eax
	movl B(%rip), %ecx		#moves value of B to ecx
	imull %ecx				#multiplies ecx with eax, keeps result on eax
	movl C(%rip), %esi		#moves value of C to esi
	addl %esi, %eax			#adds esi with eax, keeps result on eax
	movl D(%rip), %ecx		#moves value of D to ecx
	cdq
	cmp $0, %ecx			#compares value of 0 with value on ecx
	je confirm				#if above comparation is true, jumps to confirm
	idivl %ecx				#divides eax by ecx, keeps result on eax
	jmp end					
	
confirm:
	jmp end
	
end:
	ret
