;ml64 second.asm /link /entry:main
;second
;echo %ERRORLEVEL%

;2 пример
;(b + 4*d - 123)/(1 - a/2)

.data 
b dw 10
a dd 8 
d dd 5

.data?
	t dd ?

.code
main proc
xor eax, eax

;числитель
mov eax, 4
imul d
add ax, b  
sub eax, 123
mov t, eax

;знаменатель
mov eax, a
cdq
mov ebx, 2
idiv ebx
mov ebx, 1
sub ebx, eax

mov eax, t
cdq
idiv ebx

ret
main endp
end