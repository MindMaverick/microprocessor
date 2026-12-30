;====================================================
; ATM MANAGEMENT SYSTEM
; MODULAR VERSION
; EMU8086 COMPATIBLE
;====================================================


ORG 100H

JMP START



;====================================================
; INCLUDE FILES
;====================================================


INCLUDE 'DATA.ASM'
INCLUDE 'VARIABLES.ASM'



;====================================================
; SYSTEM MODULES
;====================================================

INCLUDE 'SYSTEM/OUTPUT.ASM'
INCLUDE 'SYSTEM/INPUT.ASM'
INCLUDE 'SYSTEM/SCREEN.ASM'
INCLUDE 'SYSTEM/TRANSACTION.ASM'



;====================================================
; CUSTOMER MODULES
;====================================================

INCLUDE 'CUSTOMER/BALANCE.ASM'
INCLUDE 'CUSTOMER/WITHDRAW.ASM'
INCLUDE 'CUSTOMER/DEPOSIT.ASM'
INCLUDE 'CUSTOMER/CHANGE_PIN.ASM'
INCLUDE 'CUSTOMER/STATEMENT.ASM'



;====================================================
; SERVICE MODULES
;====================================================

INCLUDE 'SERVICES/TRANSFER.ASM'
INCLUDE 'SERVICES/BILL_PAYMENT.ASM'
INCLUDE 'SERVICES/RECHARGE.ASM'



;====================================================
; ADMIN MODULE
;====================================================

INCLUDE 'ADMIN/ADMIN.ASM'



;====================================================
; LOGIN MODULE
;====================================================

INCLUDE 'LOGIN/LOGIN.ASM'



;====================================================
; MENU MODULE (ALWAYS LAST)
;====================================================

INCLUDE 'MAIN_MENU/MAIN_MENU.ASM'



;====================================================
; START PROGRAM
;====================================================


START:


MOV AX,CS
MOV DS,AX
MOV ES,AX



CALL INIT_SYSTEM



LEA DX,ATM_TITLE
MOV AH,09H
INT 21H



LEA DX,ATM_NAME
MOV AH,09H
INT 21H



LEA DX,ATM_VERSION
MOV AH,09H
INT 21H



LEA DX,ATM_LINE
MOV AH,09H
INT 21H



CALL PAUSE_SCREEN



JMP LOGIN



;====================================================
; INITIALIZE SYSTEM
;====================================================


INIT_SYSTEM PROC



MOV BALANCE,10000

MOV AVAILABLE,10000


MOV HOLD_BAL,0


MOV DAILY_WITHDRAW,0


MOV LAST_TRANSACTION,0


MOV LAST_AMOUNT,0


MOV TRANSACTION_COUNT,0


MOV ATTEMPTS,3


MOV SESSION_ACTIVE,0



RET

INIT_SYSTEM ENDP



;====================================================
; EXIT PROGRAM
;====================================================


EXIT_PROGRAM:


LEA DX,GOODBYE

MOV AH,09H

INT 21H



MOV AH,4CH

INT 21H



END