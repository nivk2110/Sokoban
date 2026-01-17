proc level7P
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
while78:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish75  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while78

finish75:
	
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev7
while75:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish76  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while75
	
finish76:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame7
	mov ax, 98
	mov bx, 180
	call targetP
	mov ax, 114
	mov bx, 180
	call targetP
	mov ax, 98
	mov bx, 116
	call targetP
	mov ax, 114
	mov bx, 116
	call targetP
	mov ax, 98
	mov bx, 164
	call cubeP
	mov ax, 114
	mov bx, 164
	call cubeP
	mov ax, 98
	mov bx, 132
	call cubeP
	mov ax, 114
	mov bx, 132
	call cubeP
	mov ax, 130
	mov bx, 116
	call playerP
	;update the player start place
	mov [y],130
	mov [x],116
main07:
	mov bh,0h
	mov cx,188
	mov dx,106
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget77
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget77
	mov [white], 1
onTarget77:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,188
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget78
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget78
	mov [white], 1
onTarget78:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,124
	mov dx,106
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget79
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget79
	mov [white], 1
onTarget79:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,124
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget80
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget80
	mov [white], 1
onTarget80:
	mov bh,0h
	mov cx,116
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue74
	mov bh,0h
	mov cx,116
	mov dx,98
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue74
	mov bh,0h
	mov cx,180
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue74
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,180
	mov dx,98
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player won
	cmp al, 0bah
	je midJmp11
continue74:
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
	jmp overJmp11
	midJmp11:
	jmp won75
	overJmp11:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right74
	cmp al, 04Bh
	je left74
	cmp al, 048h
	je up74
	cmp al, 050h
	je down74
	cmp al, 'q'
	je exit74
	cmp al, 'r'
	je reset74
	cmp al, 27
	je menuF07
	jmp main07
right74:
	call rightP
	jmp main07
left74:
	call leftP
	jmp main07
up74:
	call upP
	jmp main07
down74:
	call downP
	jmp main07
won75:
	mov [win], 1	
	mov [win7], 1
	jmp end07
reset74:
	call resetP7
	jmp main07
exit74:
	mov [win], 0
	jmp end07
menuF07:
	mov [menuV], 1
end07:
	call RestoreRegisters
	push [address18]
	ret
endp level7P