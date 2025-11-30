READ MACRO MSG
    MOV AH,0AH
    LEA DX,MSG
    INT 21H
ENDM
    
PRINT MACRO MSG
    MOV AH,09H
    LEA DX,MSG
    INT 21H
ENDM

.MODEL SMALL
.STACK 100H

.DATA
    CR EQU 0DH
    LF EQU 0AH

    MSG1 DB "ENTER STRING:$"
    MSG2 DB CR,LF,"CONTENTS ARE TRANSFERRED: $"

    BUFF DB 255
         DB 0
         DB 255 DUP('$')

    DEST DB 255 DUP('$')

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; ask input
    PRINT MSG1
    READ BUFF

    ; SI = source (skip control bytes)
    MOV SI, OFFSET BUFF + 2
    
    ; DI = destination
    MOV DI, OFFSET DEST

    ; CX = number of characters typed
    MOV CL, BUFF+1
    MOV CH, 0

    CLD

COPY_LOOP:
    JCXZ ADD_DOLLAR
    MOVSB
    LOOP COPY_LOOP

ADD_DOLLAR:
    ; remove CR if present
    DEC DI
    CMP BYTE PTR [DI], 0Dh
    JNE SKIP
    MOV BYTE PTR [DI], '$'
    JMP DONE

SKIP:
    INC DI
    MOV BYTE PTR [DI], '$'

DONE:
    PRINT MSG2       ; message
    PRINT DEST       ; transferred string

    MOV AH,4Ch
    INT 21h

MAIN ENDP
END MAIN
