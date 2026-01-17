proc resetP1 ; restet the level
	pop [address12]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 1bh    ; background color
	INT 10H
	call frame1
	mov [x1], 2
	mov [y1], 1
	mov  di, offset moved
while3:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish5  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while3

finish5:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev4
while20:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish20  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while20
	
finish20:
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
	mov [y],82
	mov [x],180
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP1

proc resetP2
	pop [address12]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 1bh    ; background color
	INT 10H
	mov [x1], 2
	mov [y1], 1
	mov  di, offset moved
while04:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish06  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while04

finish06:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev3
while21:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish21  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while21
	
finish21:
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
	mov [y],98
	mov [x],164
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP2

proc resetP3
	pop [address12]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 1bh    ; background color
	INT 10H
	mov [x1], 2
	mov [y1], 1
	mov  di, offset moved
while05:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish07  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while05

finish07:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev1
while22:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish22  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while22
	
finish22:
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
	mov [y],82
	mov [x],164
	mov [y],82
	mov [x],164
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP3

proc resetP4
	pop [address12]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 1bh    ; background color
	INT 10H
	mov [x1], 2
	mov [y1], 1
	mov  di, offset moved
while06:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish08  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while06

finish08:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev2
while23:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish23  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while23
	
finish23:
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
	mov [y],66
	mov [x],116
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP4

proc resetP5
	pop [address12]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 1bh    ; background color
	INT 10H
	mov [x1], 2
	mov [y1], 1
	mov  di, offset moved
while08:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish09  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while08

finish09:

	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev5
while24:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish24  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while24
	
finish24:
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
	mov [y],50
	mov [x],82
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP5

proc resetP6
	pop [address12]
	call SaveRegisters
	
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
while681:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish65  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while681

finish65:
	
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev6
while151:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish151  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while151
	
finish151:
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
	mov [y],110
	mov [x],147	
	
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP6


proc resetP7
	pop [address12]
	call SaveRegisters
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
while781:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish751  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while781

finish751:
	
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev7
while751:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish761  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while751
	
finish761:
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
	mov [y],130
	mov [x],116
	
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP7


proc resetP8
	pop [address12]
	call SaveRegisters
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
while881:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish851  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while881

finish851:
	mov [x1], 16
	mov [y1], 1
	mov  di, offset lev8
while851:      
	call gotoxy  ;SET CURSOR POSITION FOR CURRENT CHAR.
	mov  al, [ di ]  ;CHAR TO DISPLAY.
	cmp  al, 0   ;IF CHAR == 0
	je   finish861  ;THEN JUMP TO FINISH.
	call char_display  ;DISPLAY CHAR IN AL WITH "COLOR".
	inc  [x1]  ;NEXT CHARACTER GOES TO THE RIGHT.
	inc  di  
	jmp  while851
	
finish861:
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
	mov [y],82
	mov [x],162
	
	mov [white], 0
	mov [moves], 0
	mov [upCheck], 0
	mov [downCheck], 0
	mov [upPushCheck], 0
	mov [downPushCheck], 0
	mov [movCube], 0
	call RestoreRegisters
	push [address12]
	ret
endp resetP8