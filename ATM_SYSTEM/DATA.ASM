;====================================================
; ATM MESSAGE DATA
; EMU8086 COMPATIBLE
;====================================================


;====================================================
; HEADER
;====================================================

ATM_TITLE DB 13,10,'========================================$'

ATM_NAME DB 13,10,'       ATM MANAGEMENT SYSTEM$'

ATM_VERSION DB 13,10,'          Version 3.0 Modular$'

ATM_LINE DB 13,10,'========================================$'



;====================================================
; GENERAL
;====================================================

GOODBYE DB 13,10,'Thank you for using ATM.$'

PRESS_KEY DB 13,10,'Press any key to continue...$'

INVALID_CHOICE DB 13,10,'Invalid Choice!$'



;====================================================
; LOGIN
;====================================================

ENTER_PIN DB 13,10,'Enter PIN: $'

LOGIN_SUCCESS DB 13,10,'Login Successful!$'

WRONG_PIN DB 13,10,'Wrong PIN!$'

CARD_BLOCK DB 13,10,'Card Blocked!$'



;====================================================
; MAIN MENU
;====================================================

MENU_TEXT DB 13,10,'============================',13,10
          DB '          ATM MENU',13,10
          DB '============================',13,10
          DB '1. Balance Inquiry',13,10
          DB '2. Withdraw Cash',13,10
          DB '3. Deposit Cash',13,10
          DB '4. Change PIN',13,10
          DB '5. Mini Statement',13,10
          DB '6. Fund Transfer',13,10
          DB '7. Bill Payment',13,10
          DB '8. Mobile Recharge',13,10
          DB '9. Admin Panel',13,10
          DB '0. Exit',13,10
          DB 'Enter Choice: $'



;====================================================
; BALANCE
;====================================================

BALANCE_MSG DB 13,10,'Current Balance: $'

BALANCE_TK DB ' TK$'

AVAILABLE_MSG DB 13,10,'Available Balance: $'



;====================================================
; WITHDRAW
;====================================================

WITHDRAW_MSG DB 13,10,'Enter withdrawal amount: $'

WITHDRAW_SUCCESS DB 13,10,'Withdrawal Successful!$'



;====================================================
; DEPOSIT
;====================================================

DEPOSIT_MSG DB 13,10,'Enter deposit amount: $'

DEPOSIT_SUCCESS DB 13,10,'Deposit Successful!$'



;====================================================
; COMMON ERRORS
;====================================================

INVALID_AMOUNT DB 13,10,'Invalid Amount!$'

INSUFFICIENT_MSG DB 13,10,'Insufficient Balance!$'



;====================================================
; CHANGE PIN
;====================================================

OLD_PIN_MSG DB 13,10,'Enter Old PIN: $'

NEW_PIN_MSG DB 13,10,'Enter New PIN: $'

PIN_CHANGED DB 13,10,'PIN Changed Successfully!$'



;====================================================
; STATEMENT
;====================================================

STATEMENT_TITLE DB 13,10,'---- MINI STATEMENT ----$'

CURRENT_BAL_MSG DB 13,10,'Balance: $'

LAST_WITHDRAW DB 13,10,'Last Transaction: Withdrawal$'

LAST_DEPOSIT DB 13,10,'Last Transaction: Deposit$'

NO_TRANS DB 13,10,'No Transaction Found$'



;====================================================
; FUND TRANSFER
;====================================================

TRANSFER_TITLE DB 13,10,'--- FUND TRANSFER ---$'

TRANSFER_AMOUNT_MSG DB 13,10,'Enter Amount: $'

TRANSFER_SUCCESS DB 13,10,'Transfer Successful!$'



;====================================================
; BILL PAYMENT
;====================================================

BILL_TITLE DB 13,10,'--- BILL PAYMENT ---$'

BILL_AMOUNT_MSG DB 13,10,'Enter Bill Amount: $'

BILL_SUCCESS DB 13,10,'Bill Paid Successfully!$'



;====================================================
; MOBILE RECHARGE
;====================================================

RECHARGE_TITLE DB 13,10,'--- MOBILE RECHARGE ---$'

RECHARGE_AMOUNT_MSG DB 13,10,'Enter Recharge Amount: $'

RECHARGE_SUCCESS DB 13,10,'Recharge Successful!$'



;====================================================
; ADMIN PANEL
;====================================================

ADMIN_TEXT DB 13,10,'====== ADMIN PANEL ======',13,10
            DB '1. View Account',13,10
            DB '2. View Balance',13,10
            DB '3. Reset PIN',13,10
            DB '4. Add Bonus',13,10
            DB '5. View Transaction Count',13,10
            DB '0. Exit',13,10
            DB 'Choice: $'


ACCOUNT_NUMBER_MSG DB 13,10,'Account: 123456$'

PIN_RESET_MSG DB 13,10,'PIN Reset to 1234$'

BONUS_MSG DB 13,10,'1000 TK Added$'