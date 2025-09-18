.section .data
	.global op1
	.global op2
	
.section .text
	.global test_flags
	
test_flags:
	movl op1(%rip), %eax		#moves value of op1 to eax
	movl op2(%rip), %ecx		#moves value of op2 to ecx
	addl %ecx, %eax				#adds ecx with eax, keeps value on eax
	jc carry_detected			
	jo overflow_detected		
	movl $0, %eax				#if failure on both jumps, moves value of 0 to eax
	jmp end
	
carry_detected:
	movl $1, %eax				#moves value of 1 to eax
	jmp end

overflow_detected:
	movl $1, %eax				#moves value of 1 to eax
	jmp end
end:
	ret
