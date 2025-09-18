.section .data
	.global s
		
.section .text
	.global swapBytes		#short swapBytes(void)
		
swapBytes:
    movw s(%rip), %ax		#moves value of s to ax
    movb %ah, %cl			#moves most significante byte to least significante byte location on cx
    movb %al, %ch			#moves least significante byte to most significante byte location on cx
    movw %cx, %ax			#moves value stored on cx to ax
	ret

