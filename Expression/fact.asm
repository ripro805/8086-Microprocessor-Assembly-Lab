.MODEL SMALL
.STACK 100H

.DATA
NUM DB 6           ; Number to find factorial of
RESULT DW 1        ; Store factorial result
MSG DB 'Factorial is: $'

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    MOV AL, NUM       ; Load number
    CBW               ; Convert AL to AX (sign-extend)
    MOV CX, AX        ; Initialize counter CX = NUM
    MOV AX, 1         ; AX will hold factorial

FACTORIAL_LOOP:
    MUL CX            ; AX = AX * CX
    LOOP FACTORIAL_LOOP

    MOV RESULT, AX    ; Store result

    ; Display message
    MOV DX, OFFSET MSG
    MOV AH, 09H
    INT 21H

    ; Convert result to string and print
    MOV AX, RESULT
    CALL PRINT_NUM

    ; Exit
    MOV AH, 4CH
    INT 21H
MAIN ENDP

;--------------------------------
PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0        ; Digit counter

DIV_LOOP:
    XOR DX, DX
    MOV BX, 10
    DIV BX           ; AX / 10, remainder in DX
    PUSH DX          ; Save remainder
    INC CX
    CMP AX, 0
    JNE DIV_LOOP

PRINT_LOOP:
    POP DX
    ADD DL, 30H      ; Convert to ASCII
    MOV AH, 02H
    INT 21H
    LOOP PRINT_LOOP

    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

END MAIN
