.section .text
	.global sum_n
	
sum_n:
	movl $0, %eax
	cmp $1, %edi
	jl end
	
loop:
	addl %edi, %eax
	decl %edi
	cmpl $0, %edi
	jg loop

end:
	ret
