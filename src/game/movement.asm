proc MovePlayerRight
	pop [address12]
	call SaveRegisters
	cmp [white], 1 ; check if the player was standing on a star
	jne white4
	mov ax, [y]
	mov bx, [x]
	call targetP
	jmp cont3
	white4:
	mov ax, [y]
	mov bx, [x]
	call backP
	cont3:
	add [x], 16
	mov ax, [y]
	mov bx, [x]
	call rightStandP
	mov [white], 0
	call RestoreRegisters
	push [address12]
	ret
endp MovePlayerRight

proc MovePlayerLeft
	pop [address12]
	call SaveRegisters
	cmp [white], 1  ; check if the player was standing on a star
	jne white3
	mov ax, [y]
	mov bx, [x]
	call targetP
	jmp cont2
	white3:
	mov ax, [y]
	mov bx, [x]
	call backP
	cont2:
	sub [x], 16
	mov ax, [y]
	mov bx, [x]
	call leftStandP
	mov [white], 0
	call RestoreRegisters
	push [address12]
	ret
endp MovePlayerLeft

proc MovePlayerUp
	pop [address12]
	call SaveRegisters
	cmp [white], 1  ; check if the player was standing on a star
	jne white2
	mov ax, [y]
	mov bx, [x]
	call targetP
	jmp cont1
	white2:
	mov ax, [y]
	mov bx, [x]
	call backP
	cont1:
	sub [y], 16
	mov ax, [y]
	mov bx, [x]
	cmp [upCheck], 1  ; check witch leg was forward and prints the other one
	jne up3
	call up1P
	mov [upCheck], 0
	jmp up4
	up3:
	call up2P
	inc [upCheck]
	up4:
	mov [white], 0
	cmp [movCube], 1
	jne up8
	mov ax, [y]
	mov bx, [x]
	cmp [upPushCheck], 1
	jne up7
	call upPush1P
	mov [upPushCheck], 0
	jmp up8
	up7:
	call upPush2P
	inc [upPushCheck]
	up8:
	call RestoreRegisters
	push [address12]
	ret
endp MovePlayerUp

proc MovePlayerDown
	pop [address12]
	call SaveRegisters
	cmp [white], 1  ; check if the player was standing on a star
	jne white1
	mov ax, [y]
	mov bx, [x]
	call targetP
	jmp cont
	white1:
	mov ax, [y]
	mov bx, [x]
	call backP
	cont:
	add [y], 16
	mov ax, [y]
	mov bx, [x]
	call down1P
	cmp [downCheck], 1  ; check witch leg was forward and prints the other one
	jne down3
	call down1P
	mov [downCheck], 0
	jmp down4
	down3:
	call down2P
	inc [downCheck]
	down4:
	mov [white], 0
	cmp [movCube], 1
	jne down8
	mov ax, [y]
	mov bx, [x]
	cmp [downPushCheck], 1
	jne down7
	call downPush1P
	mov [downPushCheck], 0
	jmp down8
	down7:
	call downPush2P
	inc [downPushCheck]
	down8:
	call RestoreRegisters
	push [address12]
	ret
endp MovePlayerDown