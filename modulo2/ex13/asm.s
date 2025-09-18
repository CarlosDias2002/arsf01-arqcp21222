.section .data
	.global base
	.global height
	
.section .text
	.global getArea
	
getArea:
	movl base(%rip), %eax		#moves value of base to eax
	movl height(%rip), %ecx		#moves value of height to ecx
	mull %ecx					#multiplies ecx with eax, keeps result on eax
	movl $2, %ecx				#moves value of 2 to ecx
	divl %ecx					#divides value of eax by ecx, keeps result on eax
	ret
