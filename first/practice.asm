;30 пример

.data
	b dw 2
	d dd 10 ;вместо c
	a dd 4
.data? 
	t dd ?
.code
main proc
	xor eax, eax

	mov eax, d
	imul b
	add ax, b 
	mov t, eax

	mov eax, a
	cdq
	mov ebx, 4
	idiv ebx
	sub t, eax

	mov eax, a
	imul b
	sub eax, 1
	mov ebx, eax

	mov eax, t
	cdq
	idiv ebx

	ret
main endp
end

