.MODEL SMALL
.STACK 100H
.DATA
    str DB 50 DUP('$')
    len DB 0

    maxLen DB 1
    startPos DB 0

    nl DB 13,10,'$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; ===== Input string =====
    LEA DX, str
    MOV AH, 0AH
    INT 21H

    MOV AL, str[1]
    MOV len, AL
    LEA SI, str+2

    ; i loop
    XOR BX, BX          ; i = 0

OUTER:
    CMP BL, len
    JAE PRINT

    MOV CX, BX          ; j = i

INNER:
    CMP CL, len
    JAE NEXT_I

    ; check palindrome from BX to CX
    PUSH BX
    PUSH CX
    CALL IS_PAL

    CMP AL, 1
    JNE NOT_PAL

    ; length = CX - BX + 1
    MOV AL, CL
    SUB AL, BL
    INC AL

    CMP AL, maxLen
    JBE NOT_PAL

    MOV maxLen, AL
    MOV startPos, BL

NOT_PAL:
    POP CX
    POP BX
    INC CX
    JMP INNER

NEXT_I:
    INC BX
    JMP OUTER

; ===== Print Result =====
PRINT:
    LEA DX, nl
    MOV AH, 09H
    INT 21H

    MOV CL, maxLen
    MOV BL, startPos
    LEA SI, str+2
    ADD SI, BX

PRINT_LOOP:
    MOV DL, [SI]
    MOV AH, 02H
    INT 21H
    INC SI
    LOOP PRINT_LOOP

    MOV AH, 4CH
    INT 21H
MAIN ENDP

; ===== Palindrome Check =====
IS_PAL PROC
    ; BX = start, CX = end
    PUSH SI
    PUSH DI

    LEA SI, str+2
    ADD SI, BX
    LEA DI, str+2
    ADD DI, CX

CHECK:
    CMP SI, DI
    JAE YES

    MOV AL, [SI]
    CMP AL, [DI]
    JNE NO

    INC SI
    DEC DI
    JMP CHECK

YES:
    MOV AL, 1
    JMP DONE
NO:
    MOV AL, 0
DONE:
    POP DI
    POP SI
    RET
IS_PAL ENDP

END MAIN
