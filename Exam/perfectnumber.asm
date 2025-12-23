; SINGLE PERFECT NUMBER CHECKER
.MODEL SMALL
.STACK 100H

.DATA
    yes    DB 'Yes', 0DH, 0AH, '$'
    no     DB 'No', 0DH, 0AH, '$'
    num    DW 0
    sum    DW 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; Read number
    CALL READ_NUMBER
    MOV num, AX
    
    ; Check if perfect number
    CALL IS_PERFECT
    
    ; Display result
    CMP AX, 1
    JE PRINT_YES
    
    MOV AH, 09H
    LEA DX, no
    INT 21H
    JMP EXIT_PROGRAM
    
PRINT_YES:
    MOV AH, 09H
    LEA DX, yes
    INT 21H

EXIT_PROGRAM:
    MOV AH, 4CH
    INT 21H
MAIN ENDP

; Read decimal number from keyboard
READ_NUMBER PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    XOR BX, BX        ; Clear BX
    
READ_CHAR:
    MOV AH, 01H
    INT 21H
    
    CMP AL, 0DH       ; Enter key?
    JE END_READ
    
    CMP AL, '0'
    JB READ_CHAR
    CMP AL, '9'
    JA READ_CHAR
    
    SUB AL, '0'
    MOV AH, 0
    
    PUSH AX
    MOV AX, BX
    MOV CX, 10
    MUL CX
    MOV BX, AX
    POP AX
    ADD BX, AX
    
    JMP READ_CHAR
    
END_READ:
    MOV AX, BX        ; Return number in AX
    
    POP DX
    POP CX
    POP BX
    RET
READ_NUMBER ENDP

; Check if number is perfect
IS_PERFECT PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    CMP num, 1
    JLE NOT_PERFECT_NUM
    
    MOV sum, 1
    MOV CX, 2
    
CHECK_DIVISORS:
    MOV AX, num
    CMP CX, AX
    JGE FINISH_CHECK
    
    MOV AX, num
    MOV DX, 0
    DIV CX
    
    CMP DX, 0
    JNZ NEXT_DIVISOR
    
    ADD sum, CX
    
NEXT_DIVISOR:
    INC CX
    MOV AX, num
    SHR AX, 1
    CMP CX, AX
    JLE CHECK_DIVISORS
    
FINISH_CHECK:
    MOV AX, sum
    CMP AX, num
    JNE NOT_PERFECT_NUM
    
    MOV AX, 1
    JMP END_IS_PERFECT
    
NOT_PERFECT_NUM:
    MOV AX, 0
    
END_IS_PERFECT:
    POP DX
    POP CX
    POP BX
    RET
IS_PERFECT ENDP

END MAIN
