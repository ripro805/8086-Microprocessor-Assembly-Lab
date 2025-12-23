.MODEL SMALL
.STACK 100H

.DATA
    msg_true  DB 'True$'
    msg_false DB 'False$'
    newline   DB 0DH,0AH,'$'
    
    str1 DB 50 DUP('$')
    str2 DB 50 DUP('$')
    
    freq1 DB 26 DUP(0)
    freq2 DB 26 DUP(0)

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Read first string
    CALL READ_STRING1
    
    ; Print newline
    MOV AH, 09H
    LEA DX, newline
    INT 21H

    ; Read second string
    CALL READ_STRING2

    ; Print newline
    MOV AH, 09H
    LEA DX, newline
    INT 21H

    ; Check if anagrams
    CALL CHECK_ANAGRAMS

    ; Print result
    CALL PRINT_RESULT

    ; Print newline
    MOV AH, 09H
    LEA DX, newline
    INT 21H

    ; Terminate program
    MOV AH, 4CH
    INT 21H
MAIN ENDP


; Read first string
READ_STRING1 PROC
    LEA SI, str1
READ1:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE END_READ1
    MOV [SI], AL
    INC SI
    JMP READ1
END_READ1:
    MOV BYTE PTR [SI], '$'
    RET
READ_STRING1 ENDP

; Read second string
READ_STRING2 PROC
    LEA SI, str2
READ2:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH
    JE END_READ2
    MOV [SI], AL
    INC SI
    JMP READ2
END_READ2:
    MOV BYTE PTR [SI], '$'
    RET
READ_STRING2 ENDP


; Check anagrams
CHECK_ANAGRAMS PROC
    PUSH SI
    PUSH DI
    PUSH BX
    PUSH CX

    CALL CLEAR_FREQ_ARRAYS

    LEA SI, str1
    CALL COUNT_CHARACTERS1

    LEA SI, str2
    CALL COUNT_CHARACTERS2

    CALL COMPARE_FREQUENCIES

    POP CX
    POP BX
    POP DI
    POP SI
    RET
CHECK_ANAGRAMS ENDP

; Clear frequency arrays
CLEAR_FREQ_ARRAYS PROC
    LEA DI, freq1
    MOV CX, 26
CLEAR1:
    MOV BYTE PTR [DI], 0
    INC DI
    LOOP CLEAR1

    LEA DI, freq2
    MOV CX, 26
CLEAR2:
    MOV BYTE PTR [DI], 0
    INC DI
    LOOP CLEAR2

    RET
CLEAR_FREQ_ARRAYS ENDP

; Count characters for str1
COUNT_CHARACTERS1 PROC
COUNT1:
    MOV AL, [SI]
    CMP AL, '$'
    JE END_COUNT1

    ; Lowercase to uppercase
    CMP AL, 'a'
    JB CHECK1
    CMP AL, 'z'
    JA CHECK1
    SUB AL, 32

CHECK1:
    CMP AL, 'A'
    JB NEXT1
    CMP AL, 'Z'
    JA NEXT1

    SUB AL, 'A'
    MOV BL, AL
    LEA DI, freq1
    ADD DI, BX
    INC BYTE PTR [DI]

NEXT1:
    INC SI
    JMP COUNT1

END_COUNT1:
    RET
COUNT_CHARACTERS1 ENDP

; Count characters for str2
COUNT_CHARACTERS2 PROC
COUNT2:
    MOV AL, [SI]
    CMP AL, '$'
    JE END_COUNT2

    CMP AL, 'a'
    JB CHECK2
    CMP AL, 'z'
    JA CHECK2
    SUB AL, 32

CHECK2:
    CMP AL, 'A'
    JB NEXT2
    CMP AL, 'Z'
    JA NEXT2

    SUB AL, 'A'
    MOV BL, AL
    LEA DI, freq2
    ADD DI, BX
    INC BYTE PTR [DI]

NEXT2:
    INC SI
    JMP COUNT2

END_COUNT2:
    RET
COUNT_CHARACTERS2 ENDP

; Compare frequency arrays
COMPARE_FREQUENCIES PROC
    LEA SI, freq1
    LEA DI, freq2
    MOV CX, 26

COMPARE:
    MOV AL, [SI]
    CMP AL, [DI]
    JNE NOT_MATCH
    INC SI
    INC DI
    LOOP COMPARE

    MOV AX, 1
    JMP END_COMPARE

NOT_MATCH:
    MOV AX, 0

END_COMPARE:
    RET
COMPARE_FREQUENCIES ENDP

; Print result
PRINT_RESULT PROC
    CMP AX, 1
    JE PRINT_TRUE

    MOV AH, 09H
    LEA DX, msg_false
    INT 21H
    RET

PRINT_TRUE:
    MOV AH, 09H
    LEA DX, msg_true
    INT 21H
    RET
PRINT_RESULT ENDP

END MAIN
