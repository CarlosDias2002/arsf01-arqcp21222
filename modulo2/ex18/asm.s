.section .data
.equ A, 6 
.equ B, 3 
	.global i
	
.section .text
	.global function 

function:
	movl $0, %edi
	movl i(%rip), %esi
	cmp %edi, %esi
	jne recursive   #after getting the need data stored in the adresses runs a recursive funcion that calculates the sumatorium of i
	movl $0, %eax
	jmp end

recursive:
	movl %esi, %eax
	mull %esi
	addl %eax, %edi
	dec %esi
	cmp $0, %esi
	je multiply  #If the summatium is at it's end then it moves on otherwise it calls itelf to keep the sumatorium
	jne recursive

multiply:
	movl %edi, %eax  
	movl $A, %ecx
	mull %ecx
	mull %ecx
	movl $B, %ecx
	divl %ecx
	jmp end
	
nonMultipleFound:
	movb $0, %al
	jmp end
	
end:
	ret
	
