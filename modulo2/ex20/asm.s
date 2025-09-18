.section .data
	.global num
	
.section .text
	.global check_num 

check_num:
	movl num(%rip), %eax
	movl $0, %ecx
	cmp %ecx, %eax #checks wether the value is positive or negative
	jge positive 
	jl negative
	
positive:
	movl $2, %esi   #if the value is positive then it's default value is 3 and then sees if the number is odd or even adding even more points if it is odd
	cdq
	idivl %esi
	movb $3, %al
	cmp %ecx, %edx
	je even
	jne odd
	jmp end
	
negative:
	movl $2, %esi #if the value is negative then it's default value is 1 and then sees if the number is odd or even adding even more points if it is odd
	cdq
	idivl %esi
	movb $1, %al
	cmp %ecx, %edx
	je even
	jne odd
	
	
odd:
	addb $1, %al  #adds 1 to the final value if it is odd
	jmp end
	
even:
	addb $0, %al #adds 0 to the final value is it is even
	jmp end
	
end:
	ret
