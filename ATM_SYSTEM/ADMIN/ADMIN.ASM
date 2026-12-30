;====================================================
; ADMIN MODULE
;====================================================


ADMIN_PANEL PROC


ADMIN_MENU:


LEA DX,ADMIN_TEXT
MOV AH,09H
INT 21H


MOV AH,01H
INT 21H

; Break the line after the echoed choice digit,
; so it doesn't run into whatever prints next
PUSH AX
MOV DL,0DH
MOV AH,02H
INT 21H
MOV DL,0AH
MOV AH,02H
INT 21H
POP AX


CMP AL,'1'
JE VIEW_ACCOUNT

CMP AL,'2'
JE VIEW_BALANCE

CMP AL,'3'
JE RESET_PIN

CMP AL,'4'
JE ADD_BONUS

CMP AL,'5'
JE VIEW_TRANSACTION

CMP AL,'0'
JE EXIT_ADMIN

JMP ADMIN_MENU


;-------------------------------

VIEW_ACCOUNT:

LEA DX,ACCOUNT_NUMBER_MSG
MOV AH,09H
INT 21H

CALL PAUSE_SCREEN
JMP ADMIN_MENU


;-------------------------------

VIEW_BALANCE:

MOV AX,BALANCE
CALL PRINT_NUMBER

CALL PAUSE_SCREEN
JMP ADMIN_MENU


;-------------------------------

RESET_PIN:

MOV PIN_VALUE[0],'1'
MOV PIN_VALUE[1],'2'
MOV PIN_VALUE[2],'3'
MOV PIN_VALUE[3],'4'

; Reset lockout attempts along with the PIN,
; so an admin reset also clears any near-lockout state
MOV ATTEMPTS,3

LEA DX,PIN_RESET_MSG
MOV AH,09H
INT 21H

CALL PAUSE_SCREEN
JMP ADMIN_MENU


;-------------------------------

ADD_BONUS:

ADD BALANCE,1000
ADD AVAILABLE,1000

; Log the bonus like every other transaction,
; so it appears in Mini Statement / transaction history
MOV LAST_AMOUNT,1000
MOV LAST_TRANSACTION,6

CALL ADD_TRANSACTION

LEA DX,BONUS_MSG
MOV AH,09H
INT 21H

CALL PAUSE_SCREEN
JMP ADMIN_MENU


;-------------------------------

VIEW_TRANSACTION:

MOV AL,TRANSACTION_COUNT
MOV AH,0
CALL PRINT_NUMBER

CALL PAUSE_SCREEN
JMP ADMIN_MENU


;-------------------------------

EXIT_ADMIN:

JMP MAIN_MENU


ADMIN_PANEL ENDP