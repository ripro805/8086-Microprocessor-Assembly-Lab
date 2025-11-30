; Code for Program to Calculate power(a,b) i.e a^b in Assembly Language
.MODEL SMALL
.DATA
        BASE DB ?
        POW DB ?
        NL1 DB 0AH,0DH,'ENTER BASE:','$'
        NL2 DB 0AH,0DH,'ENTER POWER:','$'

.CODE
MAIN PROC
        MOV AX,@DATA
        MOV DS,AX

ENTER_BASE:
        LEA DX,NL1
        MOV AH,09H
        INT 21H

        MOV AH,01H
        INT 21H
        SUB AL,30H
        MOV BL,AL
        MOV BASE,AL

ENTER_POWER:
        LEA DX,NL2
        MOV AH,09H
        INT 21H

        MOV AH,01H
        INT 21H
        SUB AL,30H
        MOV CL,AL

        ; ADD NEWLINE BETWEEN INPUT AND OUTPUT
        MOV AH,2
        MOV DL,0AH
        INT 21H
        MOV DL,0DH
        INT 21H

        ; Initialize - start with result = 1
        MOV AX, 0001H

        ; If power is 0, result is 1
        CMP CL, 0
        JE DISPLAY_RESULT

CALCULATE_POWER:
        MOV DL, BL    ; Move base to DL
        MOV DH, 0     ; Clear upper byte
        MUL DX        ; AX = AX * DX
        LOOP CALCULATE_POWER

DISPLAY_RESULT:
        ; Display result properly
        MOV BX, 10
        MOV CX, 0      ; Counter for digits
        
CONVERT_LOOP:
        MOV DX, 0
        DIV BX         ; AX / 10, AX=quotient, DX=remainder
        PUSH DX        ; Push digit
        INC CX         ; Increase digit count
        CMP AX, 0      ; Check if quotient is zero
        JNE CONVERT_LOOP

DISPLAY_LOOP:
        POP DX         ; Pop digit
        ADD DL, '0'    ; Convert to ASCII
        MOV AH, 02H
        INT 21H
        LOOP DISPLAY_LOOP

        MOV AH,4CH
        INT 21H

MAIN ENDP
END MAIN