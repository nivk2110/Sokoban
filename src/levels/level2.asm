proc level2P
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
while01:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish01  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while01

finish01:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev3
while11:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish11  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while11
	
finish11:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame2
	mov ax,98
	mov bx,164
	call playerP
	mov ax,114
	mov bx,164
	call cubeP
	mov ax,146
	mov bx,148
	call cubeP
	mov ax,98
	mov bx,148
	call targetP
	mov ax, 114
	mov bx, 148
	call targetP
	;update the player start place
	mov [y],98
	mov [x],164
main01:
	mov bh,0h
	mov cx,156
	mov dx,106
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget01
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget01
	mov [white], 1
onTarget01:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,156
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget02
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget02
	mov [white], 1
onTarget02:
	mov bh,0h
	mov cx,148
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue01
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,148
	mov dx,98
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	je midJmp16
continue01:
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
	jmp overJmp16
	midJmp16:
	jmp won01
	overJmp16:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right01
	cmp al, 04Bh
	je left01
	cmp al, 048h
	je up01
	cmp al, 050h
	je down01
	cmp al, 'q'
	je exit01
	cmp al, 'r'
	je reset01
	cmp al, 27
	je menuF01
	jmp main01
right01:
	call rightP
	jmp main01
left01:
	call leftP
	jmp main01
up01:
	call upP
	jmp main01
down01:
	call downP
	jmp main01
won01:
	mov [win], 1
	mov [win3], 1
	jmp end01
reset01:
	call resetP2
	jmp main01
exit01:
	mov [win], 0
	jmp end01
menuF01:
	mov [menuV], 1
end01:
	call RestoreRegisters
	push [address18]
	ret
endp level2P