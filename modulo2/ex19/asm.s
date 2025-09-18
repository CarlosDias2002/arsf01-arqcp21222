.section .data
	.global current
	.global desired
	
.section .text
	.global needed_time
	
needed_time:
	movw current(%rip), %dx			#moves current to dx
	movw desired(%rip), %cx			#moves desired to cx
	cmpw %dx, %cx					#subtracts ecx by eax, and uses result to compare 
	jg increase						#if result is greater than 0 than jumps to increase
	jl decrease						#if result is lower than 0 than jumps to decrease
	je convert						#if result equals 0 than jumps to convert

increase:
	subw %dx, %cx					#subtracts dx with cx, keeps result on cx
	movw %cx, %ax					#moves value of cx to ax
	imulw $2, %ax					#multiplies 2 by ax, keeps result on ax
	jmp end							#jumps to end
	
decrease:
	subw %cx, %dx					#subtracts cx with dx, keeps result on dx
	movw %dx, %ax					#moves value of dx to ax
	imulw $3, %ax					#multiplies 3 by ax, keeps result on ax
	jmp end							#jumps to end

convert:
	movl $0, %eax					#moves 0 to eax
	ret
	
end:
	movswl %ax, %eax				#tranforms value on ax to a 32 bit variable
	movl $60, %r8d					#moves 60 to r8d
	imull %r8d						#multiplies r8d by eax, keeps result on eax
	ret
