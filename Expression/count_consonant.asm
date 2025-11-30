                                   .MODEL SMALL
.STACK 100H
.DATA
STRING DB "i am honest$"
MSG    DB 10,13,"Number of consonants: $"
.CODE

MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    MOV SI, OFFSET STRING
    MOV BH,0          ; consonant counter

NEXT_CHAR:
    MOV AL,[SI]
    CMP AL,'$'
    JE SHOW_RESULT

    ; check if letter
    CMP AL,'A'
    JB NOT_LETTER
    CMP AL,'Z'
    JA CHECK_LOWER
    ; uppercase letter ? convert to lowercase
    ADD AL, 20H
    JMP CHECK_CONSONANT

CHECK_LOWER:
    CMP AL,'a'
    JB NOT_LETTER
    CMP AL,'z'
    JA NOT_LETTER

CHECK_CONSONANT:
    ; now AL is lowercase letter
    CMP AL,'a'
    JE NEXT2
    CMP AL,'e'
    JE NEXT2
    CMP AL,'i'
    JE NEXT2
    CMP AL,'o'
    JE NEXT2
    CMP AL,'u'
    JE NEXT2

    ; consonant
    INC BH

NEXT2:
    INC SI
    JMP NEXT_CHAR

NOT_LETTER:
    INC SI
    JMP NEXT_CHAR

SHOW_RESULT:
    MOV DX, OFFSET MSG
    MOV AH,09H
    INT 21H

    ; print consonant count (single digit)
    MOV AL, BH
    ADD AL, 30H   ; convert to ASCII
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV AH,4CH
    INT 21H
MAIN ENDP

END MAIN
