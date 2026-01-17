proc level6P
	pop [address18]
	call SaveRegisters
	mov ax, 013h               
	int 10h
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 1bh    ; background color
	INT 10H
	mov [white], 0
	mov [x1], 2
	mov [y1], 1
	mov  di, offset moved
while68:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish05  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while68

finish05:
	
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev6
while15:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish15  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while15
	
finish15:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame6
	mov ax, 110
	mov bx, 147
	call targetP
	mov ax, 110
	mov bx, 147	
	call playerP
	mov ax, 110
	mov bx, 131	
	call cubeP
	mov ax, 94
	mov bx, 131
	call cubeP
	mov ax, 78
	mov bx, 131
	call cubeP
	mov ax, 94
	mov bx, 147
	call targetP
	mov ax, 78
	mov bx, 147	
	call targetP
	;update the player start place
	mov [y],110
	mov [x],147
main06:
	mov bh,0h
	mov cx,155
	mov dx,86
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget57
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget57
	mov [white], 1
onTarget57:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,155
	mov dx,102
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget58
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget58
	mov [white], 1
onTarget58:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,155
	mov dx,118
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget59
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget59
	mov [white], 1
onTarget59:
	mov bh,0h
	mov cx,147
	mov dx,78
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue64
	mov bh,0h
	mov cx,147
	mov dx,94
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue64
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,147
	mov dx,110
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player won
	cmp al, 0bah
	je midJmp10
continue64:
	mov ax, [moves]
	mov bl, 100
	div bl
	mov [huns], al
	add [huns], 48
	push ax
	mov [x1], 8
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [huns]  ;CHAR TO DISPLAY.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	pop ax
	mov al, ah
	xor ah, ah
	mov bl, 10
	div bl
	mov [tens], al
	add [tens], 48
	mov [digit], ah
	add [digit], 48
	inc [x1]
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [tens]  ;CHAR TO DISPLAY.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc [x1]
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [digit]  ;CHAR TO DISPLAY.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	jmp overJmp10
	midJmp10:
	jmp won65
	overJmp10:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right64
	cmp al, 04Bh
	je left64
	cmp al, 048h
	je up64
	cmp al, 050h
	je down64
	cmp al, 'q'
	je exit64
	cmp al, 'r'
	je reset64
	cmp al, 27
	je menuF06
	jmp main06
right64:
	call rightP
	jmp main06
left64:
	call leftP
	jmp main06
up64:
	call upP
	jmp main06
down64:
	call downP
	jmp main06
won65:
	mov [win], 1	
	jmp end06
reset64:
	call resetP6
	jmp main06
exit64:
	mov [win], 0
	mov [win6], 1
	jmp end06
menuF06:
	mov [menuV], 1
end06:
	call RestoreRegisters
	push [address18]
	ret
endp level6P