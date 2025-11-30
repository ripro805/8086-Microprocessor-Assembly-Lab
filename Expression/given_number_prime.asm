; 8086 Program to check the given no for Prime   #

; NUM is assigned to the Number to be checked
; AL is used as the default no
; BL is used as Dividing Variable. It is Incremented in each loop
; BH is used to know the number of variables which can divide the Number. BH>0, The number is not prime

.MODEL SMALL
.DATA
    MSG DB "The Given No is a Prime No$"
    NMSG DB "The Given No is not a Prime No$"
    NUM DB 5      ; Enter the required no here (37 decimal)
.CODE

START: 
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM
    MOV BH, 00H     ; Counter for divisors (should be 0 for prime)
    MOV BL, 02H     ; Start dividing from 2
    
    ; Special cases: numbers less than 2 are not prime
    CMP AL, 02H
    JL NOT_PRIME
    JE IS_PRIME     ; 2 is prime

    ; Loop to check for Prime No
L1: 
    MOV AH, 00H     ; Clear AH for division
    DIV BL          ; AX / BL = AL quotient, AH remainder
    
    CMP AH, 00H     ; Check if remainder is zero
    JNE NEXT
    INC BH          ; Increment divisor count if divisible
    
NEXT:
    INC BL          ; Move to next divisor
    MOV AL, NUM     ; Restore original number
    MOV AH, 00H     ; Clear AH
    
    ; Optimization: Only check up to sqrt(NUM), but for simplicity check up to NUM/2
    MOV CL, AL
    SHR CL, 1       ; CL = NUM / 2
    INC CL          ; Include the half value
    
    CMP BL, CL      ; Check if we've tested up to NUM/2
    JAE CHECK_RESULT ; If BL >= NUM/2, stop checking
    JMP L1          ; Continue checking

CHECK_RESULT:
    CMP BH, 00H     ; If no divisors found (other than 1 and itself), it's prime
    JE IS_PRIME

NOT_PRIME:
    LEA DX, NMSG
    MOV AH, 09H
    INT 21H
    JMP EXIT

IS_PRIME:
    LEA DX, MSG
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
END START