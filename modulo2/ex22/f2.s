.section .data
	.global i
	.global j
	
.section .text
	.global f2

f2:
	movl i(%rip), %eax
	movl j(%rip), %ecx
	cmp %ecx, %eax  #checks wether the i is greater than j and the follow the propper function
	jg greater
	jle smaller

greater:
	dec %eax
	jmp end

smaller:
	inc %ecx
	jmp end

end:
	imull %ecx
	ret
