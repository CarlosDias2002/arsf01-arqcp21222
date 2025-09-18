.section .data
	.global x
	.global ptrvec
	.global num
	
.section .text
	.global exists
	
exists:
	movw x(%rip), %bx 
	movl num(%rip), %ecx
	movq ptrvec(%rip), %rdx
	movl $0, %eax

loop:
	cmp $0, %ecx
	je vec_end
	cmpw (%rdx), %bx
	je yes
	jmp inc
	
yes:
	incl %eax
	
inc:
	addq $2, %rdx
	decl %ecx
	jmp loop

vec_end:
	cmpl $1, %eax
	jg dup 
	movl $0, %eax
	jmp end

dup:
	movl $1, %eax

end:
	ret
