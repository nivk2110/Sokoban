proc level5P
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
while07:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish04  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while07

finish04:
	
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev5
while14:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish14  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while14
	
finish14:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame5
	mov ax,50
	mov bx,82
	call targetP
	mov ax,50
	mov bx,82
	call playerP
	mov ax,82
	mov bx,82
	call cubeP
	mov ax,82
	mov bx,130
	call cubeP
	mov ax,82
	mov bx,146
	call cubeP
	mov ax,66
	mov bx,98
	call targetP
	mov ax, 66
	mov bx, 114
	call targetP
	;update the player start place
	mov [y],50
	mov [x],82
main04:
	mov bh,0h
	mov cx,90
	mov dx,58
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget07
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget07
	mov [white], 1
onTarget07:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,106
	mov dx,74
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget08
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget08
	mov [white], 1
onTarget08:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,122
	mov dx,74
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player is standing on the target
	cmp al, 44
	je onTarget09
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget09
	mov [white], 1
onTarget09:
	mov bh,0h
	mov cx,82
	mov dx,50
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue04
	mov bh,0h
	mov cx,98
	mov dx,66
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue04
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,114
	mov dx,66
	mov ah,0Dh
	int 10h	; return al the pixel value read
	;check if the player won
	cmp al, 0bah
	je midJmp13
continue04:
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
	jmp overJmp13
	midJmp13:
	jmp won04
	overJmp13:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right04
	cmp al, 04Bh
	je left04
	cmp al, 048h
	je up04
	cmp al, 050h
	je down04
	cmp al, 'q'
	je exit04
	cmp al, 'r'
	je reset04
	cmp al, 27
	je menuF04
	jmp main04
right04:
	call rightP
	jmp main04
left04:
	call leftP
	jmp main04
up04:
	call upP
	jmp main04
down04:
	call downP
	jmp main04
won04:
	mov [win], 1	
	mov [win5], 1
	jmp end04
reset04:
	call resetP5
	jmp main04
exit04:
	mov [win], 0
	jmp end04
menuF04:
	mov [menuV], 1
end04:
	call RestoreRegisters
	push [address18]
	ret
endp level5P