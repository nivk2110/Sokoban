
; this file contains all of the player's paints


proc rightStandP
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [rightStand]  
again9:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again9               
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again9
	call RestoreRegisters
	push [address6]
	ret
endp rightStandP

proc leftStandP
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [leftStand]  
again10:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again10                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again10
	call RestoreRegisters
	push [address6]
	ret
endp leftStandP


proc rightPushP
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [rightPush]  
again11:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again11                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again11
	call RestoreRegisters
	push [address6]
	ret
endp rightPushP

proc leftPushP
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [leftPush]  
again12:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again12                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again12
	call RestoreRegisters
	push [address6]
	ret
endp leftPushP

proc down1P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [down1]  
again13:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again13                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again13
	call RestoreRegisters
	push [address6]
	ret
endp down1P

proc down2P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [down2]  
again14:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again14                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again14
	call RestoreRegisters
	push [address6]
	ret
endp down2P

proc up1P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [up1]  
again15:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again15                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again15
	call RestoreRegisters
	push [address6]
	ret
endp up1P

proc up2P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [up2]  
again16:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again16                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again16
	call RestoreRegisters
	push [address6]
	ret
endp up2P

proc downPush1P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [downPush1]  
again17:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again17                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again17
	call RestoreRegisters
	push [address6]
	ret
endp downPush1P

proc downPush2P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [downPush2]  
again18:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again18                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again18
	call RestoreRegisters
	push [address6]
	ret
endp downPush2P

proc upPush1P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [upPush1]  
again19:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again19                
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again19
	call RestoreRegisters
	push [address6]
	ret
endp upPush1P

proc upPush2P
	pop [address6]
	call SaveRegisters
	mov dh, height
	mov dl, width1
	lea si, [upPush2]  
again20:
	mov cl, [byte ptr si]
	call Pixel
	inc si
	inc ax
	dec dl
	jnz again20               
	mov dl, width1
	sub ax, width1
	inc bx

	dec dh
	jnz again20
	call RestoreRegisters
	push [address6]
	ret
endp upPush2P