.MODEL SMALL
.STACK 100H
.DATA
    n DB ?          ; input number
    nl DB 13,10,'$' ; newline

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; ===== Input =====
    MOV AH, 01H
    INT 21H
    SUB AL, '0'
    MOV n, AL

    ; ===== Upper Half =====
    MOV CL, 1

UPPER:
    MOV AL, n
    SUB AL, CL
    CALL PRINT_SPACES

    MOV BL, 1
INC_LOOP:
    CMP BL, CL
    JA DEC_START
    MOV AL, BL
    CALL PRINT_NUM
    INC BL
    JMP INC_LOOP

DEC_START:
    DEC BL
    DEC BL
DEC_LOOP:
    CMP BL, 0
    JE LINE_END
    MOV AL, BL
    CALL PRINT_NUM
    DEC BL
    JMP DEC_LOOP

LINE_END:
    CALL NEWLINE
    INC CL
    MOV AL, CL
    CMP AL, n
    JBE UPPER

    ; ===== Lower Half =====
    DEC CL

LOWER:
    DEC CL
    CMP CL, 0
    JE EXIT

    MOV AL, n
    SUB AL, CL
    CALL PRINT_SPACES

    MOV BL, 1
L_INC:
    CMP BL, CL
    JA L_DEC
    MOV AL, BL
    CALL PRINT_NUM
    INC BL
    JMP L_INC

L_DEC:
    DEC BL
    DEC BL
L_DEC_LOOP:
    CMP BL, 0
    JE L_END
    MOV AL, BL
    CALL PRINT_NUM
    DEC BL
    JMP L_DEC_LOOP

L_END:
    CALL NEWLINE
    JMP LOWER

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP

; ===== Procedures =====

PRINT_SPACES PROC
    MOV BL, AL
S_LOOP:
    CMP BL, 0
    JE S_END
    MOV DL, ' '
    MOV AH, 02H
    INT 21H
    DEC BL
    JMP S_LOOP
S_END:
    RET
PRINT_SPACES ENDP

PRINT_NUM PROC
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV DL, ' '
    INT 21H
    RET
PRINT_NUM ENDP

NEWLINE PROC
    MOV DX, OFFSET nl
    MOV AH, 09H
    INT 21H
    RET
NEWLINE ENDP

END MAIN
