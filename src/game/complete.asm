proc levelCompeted1
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
	again0012:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0012
	 
	cmp [moves], 35
	jg midjump
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
	again0011:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0011
	jmp over1
	midjump:
	jmp finish30
	
	over1:
	cmp [moves], 29
	jg finish30
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
	again0010:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0010
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish30:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end1
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end1
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish30
	end1:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted1


proc levelCompeted2
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
	again0013:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0013
	 
	cmp [moves], 30
	jg midjump1
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
	again0014:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0014
	jmp over2
	midjump1:
	jmp finish31
	
	over2:
	cmp [moves], 22
	jg finish31
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
	again0015:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0015
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish31:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end2
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end2
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish31
	end2:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted2



proc levelCompeted3
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
	again0016:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0016
	 
	cmp [moves], 74
	jg midjump2
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
	again0017:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0017
	jmp over3
	midjump2:
	jmp finish32
	
	over3:
	cmp [moves], 68
	jg finish32
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
	again0018:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0018
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish32:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end3
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end3
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end3
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end3
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end3
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish32
	end3:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted3



proc levelCompeted4
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
	again0019:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0019
	 
	cmp [moves], 66
	jg midjump3
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
	again0020:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0020
	jmp over4
	midjump3:
	jmp finish33
	
	over4:
	cmp [moves], 55
	jg finish33
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
	again0021:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0021
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish33:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end4
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end4
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end4
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end4
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end4
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish33
	end4:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted4

proc levelCompeted5
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
	again0025:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0025
	 
	cmp [moves], 80
	jg midjump5
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
	again0026:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0026
	jmp over5
	midjump5:
	jmp finish34
	
	over5:
	cmp [moves], 70
	jg finish34
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
	again0027:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0027
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish34:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end5
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end5
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end5
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end5
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end5
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish34
	end5:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted5

proc levelCompeted6
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
again0625:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0625
	 
	cmp [moves], 80
	jg midjump6
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
again0626:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0626
	jmp over66
	midjump6:
	jmp finish64
	
over66:
	cmp [moves], 64
	jg finish64
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
again0627:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0627
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish64:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end65
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end65
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end65
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end65
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end65
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish64
end65:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted6

proc levelCompeted7
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
again0725:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0725
	 
	cmp [moves], 110
	jg midjump7
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
again0726:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0726
	jmp over77
	midjump7:
	jmp finish74
	
over77:
	cmp [moves], 95
	jg finish74
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
again0727:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0727
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish74:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end75
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end75
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end75
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end75
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end75
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish74
end75:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted7



proc levelCompeted8
	pop [address15]
	call SaveRegisters
	MOV AH, 06h    ; Scroll up function
	XOR AL, AL     ; Clear entire screen
	XOR CX, CX     ; Upper left corner CH=row, CL=column
	MOV DX, 184FH  ; lower right corner DH=row, DL=column 
	MOV BH, 008    ; background color
	INT 10H
	call DrawKeyPress
	mov ax, 10
	mov bx, 140
	call DrawLevelIndicator
	mov ax, 18
	mov bx, 125
	call DrawCompletedMark
	call delay
	mov ax, 50
	mov bx, 100
	call starPrint
	mov cx, 1
again0825:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0825
	 
	cmp [moves], 130
	jg midjump8
	mov ax, 50
	mov bx, 160
	call starPrint
	mov cx, 1
again0826:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0826
	jmp over88
	midjump8:
	jmp finish84
	
over88:
	cmp [moves], 118
	jg finish84
	mov ax, 80
	mov bx, 130
	call starPrint
	call DrawTrophy
	mov cx, 1
again0827:
	push cx
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ax, 220
	mov bx, 50
	call DrawClap2
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ax, 220
	mov bx, 50
	call DrawClap1
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	pop cx
	loop again0827
	mov ah,0ch 
	mov al,0
	int 21h ; clears the keyboard buffer
finish84:
	mov ax, 30
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end85
	mov ax, 220
	mov bx, 50
	call DrawClap2
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end85
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end85
	mov ax, 30
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end85
	mov ax, 220
	mov bx, 50
	call DrawClap1
	mov ah, 0bh
	int 21h
	cmp al, 0
	jne end85
	call delay
	mov ax, 50
	mov bx, 30
	call clapClean
	mov ax, 50
	mov bx, 220
	call clapClean
	mov ah, 0bh
	int 21h
	cmp al, 0
	je finish84
end85:
	call RestoreRegisters
	push [address15]
	ret
endp levelCompeted8