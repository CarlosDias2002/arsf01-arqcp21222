.section .data
	.global op1
	.global op2
	.global calculate
	.global opera
	
.section .text
	.global calculator
	
calculator:
	movl op1(%rip), %eax			#moves op1 to eax
	movl op2(%rip), %ecx			#moves op2 to ecx
	movl calculate(%rip), %esi		#moves calculate to esi
	cmpl $1, %esi					#checks if value on esi equals 1
	je addiction					#if it equals 1 jumps to addiction
	cmpl $2, %esi					#checks if value on esi equals 2
	je subtraction					#if it equals 2 jumps to subtraction
	cmpl $3, %esi					#checks if value on esi equals 3
	je multiplication				#if it equals 3 jumps to multiplication
	cmpl $4, %esi					#checks if value on esi equals 4
	je division 					#if it equals 4 jumps to division
	cmpl $5, %esi					#checks if value on esi equals 5
	je modulus						#if it equals 5 jumps to modulus
	cmpl $6, %esi					#checks if value on esi equals 6
	je power_two					#if it equals 6 jumps to power_two
	cmpl $7, %esi					#checks if value on esi equals 7
	je power_three					#if it equals 7 jumps to power_three
	
addiction:
	addl %ecx, %eax					#adds ecx with eax, keeps result on eax
	jmp end							#jumps to end
	
subtraction:
	subl %ecx, %eax					#subtracts ecx with eax, keeps result on eax
	jmp end							#jumps to end

multiplication:
	imull %ecx						#multiplies ecx with eax, keeps result on eax
	jmp end							#jumps to end

division:
	cdq								#changes size of eax to 64 bits
	idivl %ecx						#divides ecx by eax, keeps result on eax
	jmp end							#jumps to end
	
modulus:
	cdq								#changes size of eax to 64 bits
	idivl %ecx						#divides ecx by eax, keeps result on eax
	movl %edx, %eax					#moves remainder of the division, stored on edx, to eax
	jmp end							#jumps to end
	
power_two:
	movl opera(%rip), %r8d			#moves opera to r8d
	movl opera(%rip), %eax			#moves opera to eax
	imull %r8d						#multiplies r8d with eax, keeps result on eax
	jmp end							#jumps to end

power_three:
	movl opera(%rip), %r8d			#moves opera to r8d
	movl opera(%rip), %eax			#moves opera to eax
	imull %r8d						#multiplies r8d with eax, keeps result on eax
	imull %r8d						#multiplies r8d with eax, keeps result on eax
	jmp end							#jumps to end
	
end:
	ret
