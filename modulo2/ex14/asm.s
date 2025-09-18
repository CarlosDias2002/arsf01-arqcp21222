.section .data

base:
	.int 6
	.global base
	
height:
	.int 3
	.global height
	
.section .text
	.global getArea # int getArea(void)

getArea:
	movl base(%rip), %eax
	movl height(%rip), %ecx   
	mull %ecx  #multiplies the base by the height of the triangle
	movl $2, %ecx 
	divl %ecx #devides the result by 2 to get the areea
	ret
	
