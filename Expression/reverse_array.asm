DATA SEGMENT
    STR1 DB 1,2,3,4,5
    STR2 DB 5 DUP(?)
    MSG1 DB 'Original array: $'
    MSG2 DB 0DH,0AH,'Reversed array: $'
    SPACE DB ' $'
DATA ENDS

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA
START:
    MOV AX, DATA
    MOV DS, AX
    
    ; Reverse the array
    MOV SI, OFFSET STR1      ; Start of source
    MOV DI, OFFSET STR2+4    ; End of destination
    MOV CX, 05H

BACK: 
    MOV AL, [SI]     ; Load from STR1
    MOV [DI], AL     ; Store to STR2 in reverse
    INC SI           ; Move to next in source
    DEC DI           ; Move to previous in destination
    LOOP BACK        ; DEC CX and JNZ BACK

    ; Display original array
    MOV AH, 09H
    LEA DX, MSG1
    INT 21H
    
    MOV SI, OFFSET STR1
    MOV CX, 5
DISPLAY_ORIGINAL:
    MOV DL, [SI]
    ADD DL, '0'      ; Convert to ASCII
    MOV AH, 02H
    INT 21H
    
    ; Display space
    MOV AH, 09H
    LEA DX, SPACE
    INT 21H
    
    INC SI
    LOOP DISPLAY_ORIGINAL

    ; Display reversed array
    MOV AH, 09H
    LEA DX, MSG2
    INT 21H
    
    MOV SI, OFFSET STR2
    MOV CX, 5
DISPLAY_REVERSED:
    MOV DL, [SI]
    ADD DL, '0'      ; Convert to ASCII
    MOV AH, 02H
    INT 21H
    
    ; Display space
    MOV AH, 09H
    LEA DX, SPACE
    INT 21H
    
    INC SI
    LOOP DISPLAY_REVERSED

    MOV AH, 4CH
    INT 21H
CODE ENDS
END START