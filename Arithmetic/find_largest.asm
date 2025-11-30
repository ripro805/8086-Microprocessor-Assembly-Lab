.MODEL SMALL
.STACK 100H

.DATA
    numbers db 10 DUP(?)
    count db 10
    largest db ?
    msg1 db "Enter 10 single-digit numbers (0-9): $"
    msg2 db 0DH, 0AH, "Largest number: $"
    newline db 0DH, 0AH, "$"
    prompt db "Number $"
    colon db ": $"

.CODE
START:
    MOV AX, @DATA
    MOV DS, AX
    
    ; Display input message
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 09H
    LEA DX, newline
    INT 21H
    
    ; Input numbers with numbered prompts
    MOV CX, 10
    LEA SI, numbers
    MOV BL, 1          ; Counter for display
    
INPUT_LOOP:
    ; Display prompt with number
    PUSH CX
    PUSH BX
    
    MOV AH, 09H
    LEA DX, prompt
    INT 21H
    
    MOV DL, BL
    ADD DL, 30H        ; Convert counter to ASCII
    MOV AH, 02H
    INT 21H
    
    MOV AH, 09H
    LEA DX, colon
    INT 21H
    
    POP BX
    POP CX
    
    ; Read number
    MOV AH, 01H
    INT 21H
    SUB AL, 30H        ; Convert ASCII to number
    MOV [SI], AL
    
    ; Newline after each input
    MOV AH, 09H
    LEA DX, newline
    INT 21H
    
    INC SI
    INC BL
    LOOP INPUT_LOOP
    
    ; Find largest number
    MOV CX, 10
    MOV BL, 00H        ; Initialize with 0
    LEA SI, numbers

FIND_LARGEST:
    MOV AL, [SI]
    CMP AL, BL
    JBE NEXT
    MOV BL, AL
NEXT:
    INC SI
    LOOP FIND_LARGEST
    
    MOV largest, BL
    
    ; Display result
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV DL, BL
    ADD DL, 30H        ; Convert back to ASCII
    MOV AH, 02H
    INT 21H
    
    ; Newline before exit
    MOV AH, 09H
    LEA DX, newline
    INT 21H
    
    ; Exit program
    MOV AH, 4CH
    INT 21H

END START