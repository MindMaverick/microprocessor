;====================================================
; INPUT MODULE
; NUMBER INPUT
;====================================================


;----------------------------------------------------
; READ NUMBER
; Return AX
;----------------------------------------------------


READ_NUMBER PROC


PUSH BX
PUSH CX
PUSH DX


XOR BX,BX



READ_LOOP:


MOV AH,01H

INT 21H



CMP AL,13

JE INPUT_DONE



SUB AL,'0'


MOV AH,0



PUSH AX



MOV AX,BX

MOV CX,10

MUL CX


MOV BX,AX


POP AX



ADD BX,AX


JMP READ_LOOP



INPUT_DONE:


MOV AX,BX



POP DX
POP CX
POP BX


RET


READ_NUMBER ENDP