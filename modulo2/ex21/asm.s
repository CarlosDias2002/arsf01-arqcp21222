.section .data
	.global code
	.global currentSalary
	
.section .text
	.global new_salary
	
new_salary:
	movl code(%rip), %ecx				#moves code to ecx
	movl currentSalary(%rip), %eax		#moves currentSalary to eax
	cmpl $10, %ecx						#compares if 10 equals to the value on ecx
	je manager							#if true jumps to manager
	cmpl $11, %ecx						#compares if 11 equals to the value on ecx
	je engineer							#if true jumps to engineer
	cmpl $12, %ecx						#compares if 12 equals to the value on ecx
	je technician						#if true jumps to technician
	addl $100, %eax						#adds 100 to eax if every comparation is false, keeps result in eax
	jmp end								#jumps to end
	
manager:
	addl $300, %eax						#adds 300 to eax, keeps result in eax
	jmp end								#jumps to end
	
engineer:
	addl $250, %eax						#adds 250 to eax, keeps result in eax
	jmp end								#jumps to end
	
technician:
	addl $150, %eax						#adds 150 to eax, keeps result in eax
	jmp end								#jumps to end
	
end:
	ret
