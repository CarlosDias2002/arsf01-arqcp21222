.section .data
	.global byte1
	.global byte2
	
.section .text
	.global concatBytes #short concatBytes(void)

concatBytes	:
    movb byte1(%rip), %cl
	movb byte2(%rip), %dl
	movw %dx, %ax   
	shl $8, %ax   #after adding the most importat byte of the short into the return value it moves it to the front
	addb %cl, %al  #adds the latter byte
	ret
