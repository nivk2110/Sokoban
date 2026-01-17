proc level1P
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
while1:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while1

finish:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev4
while10:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish10  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while10
	
finish10:
	inc [x1]
	xor cx,cx
	xor dx,dx
	call frame1
	mov ax,82
	mov bx,180
	call playerP
	mov ax,82
	mov bx,164
	call cubeP
	mov ax,82
	mov bx,116
	call cubeP
	mov ax, 98
	mov bx, 132
	call targetP
	mov ax, 66
	mov bx, 132
	call targetP
	;update the player start place
	mov [y],82
	mov [x],180
main:
	mov bh,0h
	mov cx,140
	mov dx,106
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 44
	je onTarget
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget
	mov [white], 1
onTarget:
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,140
	mov dx,74
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 44
	je onTarget1
	;check if there is a cube on the target
	cmp al, 0bah
	je onTarget1
	mov [white], 1
onTarget1:
	mov bh,0h
	mov cx,132
	mov dx,98
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	jne continue
	mov bh,0h
	xor cx,cx
	xor dx,dx
	mov cx,132
	mov dx,66
	mov ah,0Dh
	int 10h	; return al the pixel value read
	cmp al, 0bah
	je midJmp17
continue:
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
	jmp overJmp17
	midJmp17:
	jmp won10
	overJmp17:
	
	mov ah, 8
	int 21h
	cmp al, 04Dh
	je right
	cmp al, 04Bh
	je left
	cmp al, 048h
	je up
	cmp al, 050h
	je down
	cmp al, 'q'
	je exit
	cmp al, 'r'
	je reset
	cmp al, 27
	je menuF
	jmp main
right:
	call rightP
	jmp main
left:
	call leftP
	jmp main
up:
	call upP
	jmp main
down:
	call downP
	jmp main
won10:
	mov [win], 1
	mov [win4], 1
	jmp end10	
reset:
	call resetP1
	jmp main
exit:
	mov [win], 0
	jmp end10
menuF:
	mov [menuV], 1
end10:
	call RestoreRegisters
	push [address18]
	ret
endp level1P