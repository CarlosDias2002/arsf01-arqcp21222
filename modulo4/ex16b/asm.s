.section .text
	.global join_bits
	
join_bits:
	pushq %rbp
	movq %rsp ,%rbp

	movl $0, %r9d
	movl $0, %eax
	movl $0, %r10d
	
loop_a:
	cmpl %edx, %r10d
	jg before_b
	
	shll %r9d
	incl %r9d
	
	incl %r10d
	jmp loop_a
	
before_b:
	andl %edi, %r9d
	orl  %r9d, %eax
	
	movl $0, %r9d
	
loop_b:
	cmpl $32, %r10d
	je end
	
	incl %r9d
	rorl %r9d
	
	
	incl %r10d
	jmp loop_b
	
end:
	andl %esi, %r9d
	orl  %r9d, %eax
	
	movq %rbp ,%rsp
	popq %rbp
	ret
