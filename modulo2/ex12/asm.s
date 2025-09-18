.section .data
	.global A
	.global B
	
.section .text
	.global isMultiple # char isMultiple(void)

isMultiple:
	movl A(%rip), %eax
	cdq
	movl B(%rip), %ecx
	cmpl $0, %ecx
	je nonMultipleFound
	idivl %ecx   #Divides A by B and records result
	cmpl $0, %edx #If the address that stores the modulus is zero then the return value is 1 otherwise the return value is 0
	je multipleFound
	jne nonMultipleFound

multipleFound:
	movb $1, %al  #turns the return value to 1
	jmp end
	
nonMultipleFound:
	movb $0, %al  #turns the return value to 1
	jmp end
	
end:
	ret
	
