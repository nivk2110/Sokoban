proc level8P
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
while88:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish85  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while88

finish85:
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev8
while85:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish86  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while85
	
finish86:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame8
	mov ax, 114
	mov bx, 66
	call targetP
	mov ax, 114
	mov bx, 82
	call targetP
	mov ax, 114
	mov bx, 98
	call targetP
	mov ax, 98
	mov bx, 98
	call cubeP
	mov ax, 98
	mov bx, 130
	call cubeP
	mov ax, 82
	mov bx, 146
	call cubeP
	mov ax, 82
	mov bx, 162
	call playerP
	;update the player start place
	mov [y],82
	mov [x],162
main87:
	mov bh,0h
	mov cx,74
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget87
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget87
	mov [white], 1
onTarget87:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,90
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget88
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget88
	mov [white], 1
onTarget88:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,106
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget89
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget89
	mov [white], 1
onTarget89:
	mov bh,0h
	mov cx,66
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue84
	mov bh,0h
	mov cx,82
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue84
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,98
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player won
	cmp al, 0bah
	je midJmp12
continue84:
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
	jmp overJmp12
	midJmp12:
	jmp won85
	overJmp12:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right84
	cmp al, 04Bh
	je left84
	cmp al, 048h
	je up84
	cmp al, 050h
	je down84
	cmp al, 'q'
	je exit84
	cmp al, 'r'
	je reset84
	cmp al, 27
	je menuF87
	jmp main87
right84:
	call rightP
	jmp main87
left84:
	call leftP
	jmp main87
up84:
	call upP
	jmp main87
down84:
	call downP
	jmp main87
won85:
	mov [win], 1	
	mov [win8], 1
	jmp end08
reset84:
	call resetP8
	jmp main87
exit84:
	mov [win], 0
	jmp end08
menuF87:
	mov [menuV], 1
end08:
	call RestoreRegisters
	push [address18]
	ret
endp level8P