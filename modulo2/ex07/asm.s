.section .data
	.global s1
	.global s2
	
.section .text
	.global crossSumBytes	#short crossSumBytes(void)
	
crossSumBytes:
	movw s1(%rip), %ax		#moves to ax the value of s1
    movw s2(%rip), %dx		#moves value of s2 to dx
    movb %dh, %cl			#moves most significante byte to least significante byte location on cx
    movb %dl, %ch			#moves least significante byte to most significante byte location on cx
    movw %cx, %dx			#moves value stored on cx to dx
    addw %dx, %ax			#adds the value kept in ax with the value kept in dx, stores the result in ax
    ret
