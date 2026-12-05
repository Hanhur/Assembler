; Описание модели памяти
; Description of the memory model
.686
.model flat, stdcall
option casemap:none
;====================================
include \masm32\include\kernel32.inc
includelib \masm32\lib\kernel32.lib
;====================================
; Константа
; Constant
.const
	FPS equ 1000
	
; Секция Дата, для инициализированых значений
; Date section, for initialized values
.data
	buffer dq 0
		   dq 0
	;numberA db 10 ; +0
	;numberB dd 11 ; +1
	;numberC dd 12 ; +3
	;numbreD dq 13 ; +12
	;littleEndians dd 12345678h

; Секция Дата, для неинициализированых значений
; Date section, for uninitialized values
.data?
	;hInstance dd ?
	
; Секция Кода
; Code Section
.code
start:
	; mov -> перемещение числа в какой либо из регистер процесора
	; mov -> moving a number into one of the processor's registers
	mov eax, 614D5341h
	mov ecx, 72657473h
	mov edx, 00002179h
	;-----------------
	; Префикс ptr -> Поинтер [Указатель]
	; Prefix ptr -> Pointer
	mov dword ptr[buffer], eax
	mov dword ptr[buffer + 4], ecx
	mov dword ptr[buffer + 8], edx
	;-----------------
	; offset -> Вычислить адресс какой либо области памяти, и поместить в регистер EAX значение buffera 
	; offset -> Calculate the address of a certain memory region and place the value of the buffer into the EAX register
	mov esi, offset buffer
	;-----------------
	mov eax, dword ptr[buffer] ;4 bit
	mov dx, word ptr[buffer + 4] ;2 bit
	mov cl, byte ptr[buffer + 6] ;1 bit
	;-----------------
	; movzx -> перемещение с нулевым разширением
	; movzx -> move with zero-extension
	movzx eax, byte ptr[buffer]
	movzx edx, word ptr[buffer]
	;-----------------
	;mov eax, littleEndians
	;----------------
	;mov hInstance, -1
	;---------------
	;mov al, 78h
	;mov ah, 56h
	;mov ax, 5678h
	;mov eax, 12345678h
	;---------------
	;mov cl, 78h
	;mov ch, 56h
	;mov cx, 5678h
	;mov ecx, 12345678h
	;---------------
	;mov dl, 78h
	;mov dh, 56h
	;mov dx, 5678h
	;mov edx, 12345678h
	;---------------
	;mov bl, 78h
	;mov bh, 56h
	;mov bx, 5678h
	;mov ebx, 12345678h
	;---------------
	push FPS
	;---------------
	; Функция Sleep, завержка в 3000 милисекунд
	; Sleep function, 3000 millisecond delay
	call Sleep
	;---------------
	; push, передача параметра и помещение в стек
	; push, passing a parameter and placing it onto the stack
	push 0 
	;---------------
	; call вызов функции
	; call function call
	call ExitProcess
	;---------------
end start