.MODEL SMALL
.STACK 100H
.DATA
STRING DB "i am an honest$"
MSG1   DB 10,13,"Number of vowels: $"
MSG2   DB 10,13,"Number of consonants: $"
.CODE

MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    MOV SI, OFFSET STRING
    MOV BL,0 ; vowels
    MOV BH,0 ; consonants

NEXT_CHAR:
    MOV AL,[SI]
    CMP AL,'$'
    JE SHOW_RESULT

    ; Check if letter
    CMP AL,'A'
    JB NOT_LETTER
    CMP AL,'Z'
    JA CHECK_LOWER
    ; uppercase letter ? convert to lowercase
    ADD AL, 20H
    JMP CHECK_VOWEL

CHECK_LOWER:
    CMP AL,'a'
    JB NOT_LETTER
    CMP AL,'z'
    JA NOT_LETTER

CHECK_VOWEL:
    ; now AL is lowercase letter
    CMP AL,'a'
    JE COUNT_V
    CMP AL,'e'
    JE COUNT_V
    CMP AL,'i'
    JE COUNT_V
    CMP AL,'o'
    JE COUNT_V
    CMP AL,'u'
    JE COUNT_V

    ; consonant
    INC BH
    JMP NEXT2

COUNT_V:
    INC BL

NEXT2:
    INC SI
    JMP NEXT_CHAR

NOT_LETTER:
    INC SI
    JMP NEXT_CHAR

SHOW_RESULT:
    MOV DX, OFFSET MSG1
    MOV AH,09H
    INT 21H

    ; Print vowel count (single digit)
    MOV AL, BL
    ADD AL, 30H   ; convert to ASCII
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV DX, OFFSET MSG2
    MOV AH,09H
    INT 21H

    ; Print consonant count (single digit)
    MOV AL, BH
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV AH,4CH
    INT 21H
MAIN ENDP

END MAIN
