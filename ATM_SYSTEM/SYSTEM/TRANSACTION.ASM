;====================================================
; TRANSACTION MODULE
;====================================================


ADD_TRANSACTION PROC


PUSH AX
PUSH BX
PUSH SI



; Shift old transaction types

LEA SI,TRANS_TYPE


MOV AL,[SI+3]
MOV [SI+4],AL


MOV AL,[SI+2]
MOV [SI+3],AL


MOV AL,[SI+1]
MOV [SI+2],AL


MOV AL,[SI]
MOV [SI+1],AL



; Add new transaction

MOV AL,LAST_TRANSACTION

MOV [SI],AL




; Shift amount history

LEA SI,TRANS_AMOUNT


MOV AX,[SI+6]

MOV [SI+8],AX


MOV AX,[SI+4]

MOV [SI+6],AX


MOV AX,[SI+2]

MOV [SI+4],AX


MOV AX,[SI]

MOV [SI+2],AX



; Add new amount

MOV AX,LAST_AMOUNT

MOV [SI],AX



; Keep the running transaction count in sync,
; since this procedure is the single point every
; module (WITHDRAW, DEPOSIT, TRANSFER, BILL_PAYMENT,
; RECHARGE, and now ADD_BONUS) logs a transaction through

INC TRANSACTION_COUNT



POP SI
POP BX
POP AX


RET


ADD_TRANSACTION ENDP