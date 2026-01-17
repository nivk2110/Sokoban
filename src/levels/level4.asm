proc level4P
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
while03:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish03  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while03

finish03:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev2
while13:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish13  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while13
	
finish13:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame4
	mov ax,66
	mov bx,116
	call playerP
	mov ax,82
	mov bx,116
	call cubeP
	mov ax,82
	mov bx,132
	call cubeP
	mov ax,66
	mov bx,132
	call targetP
	mov ax, 66
	mov bx, 148
	call targetP
	;update the player start place
	mov [y],66
	mov [x],116
main03:
	mov bh,0h
	mov cx,156
	mov dx,74
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget05
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget05
	mov [white], 1
onTarget05:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,140
	mov dx,74
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget06
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget06
	mov [white], 1
onTarget06:
	mov bh,0h
	mov cx,132
	mov dx,66
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue03
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,148
	mov dx,66
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player won
	cmp al, 0bah
	je midJmp14
continue03:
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
	jmp overJmp14
	midJmp14:
	jmp won03
	overJmp14:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right03
	cmp al, 04Bh
	je left03
	cmp al, 048h
	je up03
	cmp al, 050h
	je down03
	cmp al, 'q'
	je exit03
	cmp al, 'r'
	je reset03
	cmp al, 27
	je menuF03
	jmp main03
right03:
	call rightP
	jmp main03
left03:
	call leftP
	jmp main03
up03:
	call upP
	jmp main03
down03:
	call downP
	jmp main03
won03:
	mov [win], 1	
	mov [win2], 1
	jmp end03
reset03:
	call resetP4
	jmp main03
exit03:
	mov [win], 0
	jmp end03
menuF03:
	mov [menuV], 1
end03:
	call RestoreRegisters
	push [address18]
	ret
endp level4P