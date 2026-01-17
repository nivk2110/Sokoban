proc level3P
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
while02:
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish02  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while02

finish02:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev1
while12:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish12  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while12
	
finish12:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame3
	mov ax,82
	mov bx,164
	call playerP
	mov ax,98
	mov bx,132
	call cubeP
	mov ax,82
	mov bx,132
	call cubeP
	mov ax,114
	mov bx,164
	call targetP
	mov ax, 98
	mov bx, 164
	call targetP
	;update the player start place
	mov [y],82
	mov [x],164
main02:
	mov bh,0h
	mov cx,172
	mov dx,122
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget03
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget03
	mov [white], 1
onTarget03:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,172
	mov dx,106
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget04
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget04
	mov [white], 1
onTarget04:
	mov bh,0h
	mov cx,164
	mov dx,98
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue02
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,164
	mov dx,114
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	je midJmp15
continue02:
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
	jmp overJmp15
	midJmp15:
	jmp won02
	overJmp15:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right02
	cmp al, 04Bh
	je left02
	cmp al, 048h
	je up02
	cmp al, 050h
	je down02
	cmp al, 'q'
	je exit02
	cmp al, 'r'
	je reset02
	cmp al, 27
	je menuF02
	jmp main02
right02:
	call rightP
	jmp main02
left02:
	call leftP
	jmp main02
up02:
	call upP
	jmp main02
down02:
	call downP
	jmp main02
won02:
	mov [win], 1
	mov [win1], 1
	jmp end02	
reset02:
	call resetP3
	jmp main02
exit02:
	mov [win], 0
	jmp end02
menuF02:
	mov [menuV], 1
end02:
	call RestoreRegisters
	push [address18]
	ret
endp level3P