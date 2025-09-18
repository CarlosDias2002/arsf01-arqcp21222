.section .data
	.global i
	.global j
	
.section .text
	.global f3

f3:
	movl i(%rip), %eax
	movl j(%rip), %ecx
	cmp %ecx, %eax  #checks wether the i is greater or equal to j and the follow the propper function
	jge greater
	jl smaller

greater:
	imull %ecx
	movl %eax, %esi
	movl i(%rip), %eax
	inc %eax
	jmp end

smaller:
	addl %ecx, %eax
	movl %eax, %esi
	addl $2, %eax 
	jmp end

end:
	cdq
	idivl %esi
	ret
