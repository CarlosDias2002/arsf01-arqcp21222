.section .text
	.global call_proc
	
call_proc:

	pushq %rbp
	movq %rsp ,%rbp
	
	subq $26, %rsp
	
	pushq %r10
	pushq %r11
	
	movl $1, -8(%rbp)
	movl $2, -16(%rbp)
	movw $3, -18(%rbp)
	movb $4, -26(%rbp)
		
	movl -8(%rbp), %edi
	movl -16(%rbp), %edx
	movw -18(%rbp), %r8w
	movb -26(%rbp), %r10b
	
	leaq -8(%rbp), %rsi
	leaq -16(%rbp), %rcx
	leaq -18(%rbp), %r9
	leaq -26(%rbp), %r11
	
	
	pushq %r11
	pushq %r10
	
	call proc
	
	addq $16, %rsp
	
	movswl -18(%rbp), %eax
	movsbl -26(%rbp), %ecx
	subl %ecx, %eax
	
	movl -8(%rbp), %ecx
	addl -16(%rbp), %ecx
	
	imul %ecx, %eax
	
	popq %r11
	popq %r10
	
end:
	movq %rbp ,%rsp
	popq %rbp

	ret
