.section .data
	.global i
	.global j
	
.section .text
	.global f

f:
	movl i(%rip), %eax
	movl j(%rip), %ecx
	cmp %ecx, %eax
	je equals #checks wether the i is equal to j and then follow the propper function
	jne different

equals:
	subl %ecx, %eax
	inc %eax
	jmp end

different:
	addl %ecx, %eax
	dec %eax
	jmp end

end:
	ret
