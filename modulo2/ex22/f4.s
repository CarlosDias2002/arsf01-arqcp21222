.section .data
	.global i
	.global j
	
.section .text
	.global f4

f4:
	movl i(%rip), %eax
	addl j(%rip), %eax
	cmp $10, %eax  #checks wether the sum is msaller or greater than 10 and the follow the propper function
	jl smaller
	jge greater
	

greater:
	movl j(%rip), %eax
	imull %eax
	movl $3, %ecx
	cdq
	idivl %ecx
	jmp end

smaller:
	movl i(%rip), %eax
	imull %eax
	movl $4, %ecx
	imull %ecx
	jmp end

end:
	ret

