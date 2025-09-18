.section .data
	.global op1
	.global op2
	.equ CONST, 15
	
.section .text
	.global sum_v2				#int sum_v2(void)
	
sum_v2:
	movl $CONST, %edx			#moves to edx value of CONST
	movl $CONST, %eax			#moves to eax value of CONST
	subl op1(%rip), %eax		#subtracts value of CONST with value of op1, keeps result on eax
	subl op2(%rip), %edx		#subtracts value of CONST with value of op2, keeps result on edx
	subl %edx, %eax				#subtracts value of eax with value of edx, keeps result on eax
	ret
