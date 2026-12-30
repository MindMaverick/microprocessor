;====================================================
; OUTPUT MODULE
; PRINT FUNCTIONS
;====================================================


;----------------------------------------------------
; PRINT NUMBER
; AX = number
;----------------------------------------------------

PRINT_NUMBER PROC


PUSH AX
PUSH BX
PUSH CX
PUSH DX


CMP AX,0
JNE CONVERT


MOV DL,'0'
MOV AH,02H
INT 21H

JMP PRINT_END



CONVERT:


MOV BX,10
MOV CX,0



DIVIDE_LOOP:


MOV DX,0

DIV BX

PUSH DX

INC CX


CMP AX,0
JNE DIVIDE_LOOP



DISPLAY_LOOP:


POP DX

ADD DL,'0'

MOV AH,02H
INT 21H


LOOP DISPLAY_LOOP



PRINT_END:


POP DX
POP CX
POP BX
POP AX


RET

PRINT_NUMBER ENDP