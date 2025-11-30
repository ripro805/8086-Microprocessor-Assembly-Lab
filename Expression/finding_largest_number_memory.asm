DATA SEGMENT
    MSG1 DB 'Enter 5 numbers: $'
    MSG2 DB 0DH, 0AH, 'Largest number is: $'
    ARR DB 5 DUP(?)
    LARGEST DB ?
DATA ENDS

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA
    
START:
    MOV AX, DATA
    MOV DS, AX
    
    ; Display message
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    
    ; Input 5 numbers
    MOV CX, 5
    LEA SI, ARR
    
INPUT_LOOP:
    MOV AH, 01H        ; Read character
    INT 21H
    SUB AL, 30H        ; Convert ASCII to number
    MOV [SI], AL
    INC SI
    MOV AH, 02H        ; Display space
    MOV DL, ' '
    INT 21H
    LOOP INPUT_LOOP
    
    ; Find largest number
    LEA SI, ARR
    MOV AL, [SI]       ; Initialize with first element
    MOV CX, 4          ; Compare remaining 4 elements
    
FIND_MAX:
    INC SI
    CMP AL, [SI]
    JGE NO_UPDATE
    MOV AL, [SI]
    
NO_UPDATE:
    LOOP FIND_MAX
    
    MOV LARGEST, AL
    
    ; Display result
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
    
    MOV DL, LARGEST
    ADD DL, 30H        ; Convert back to ASCII
    MOV AH, 02H
    INT 21H
    
    MOV AH, 4CH        ; Exit
    INT 21H
    
CODE ENDS
END START