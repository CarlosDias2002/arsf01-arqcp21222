.section .data
s1:
	.short 0
	.global s1

s2:
	.short 0
	.global s2
	
.section .text
	.global crossSumBytes #short crossSumBytes(void)

crossSumBytes:
	movw s2(%rip), %ax
	rol $8, %ax
	addw s1(%rip), %ax #crosses the second short's bytes so that after that they can be added
	ret
