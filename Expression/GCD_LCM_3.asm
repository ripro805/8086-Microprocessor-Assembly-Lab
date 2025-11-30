.MODEL SMALL
.STACK 100h
.DATA
  NUM1 DW 18        ; First number
  NUM2 DW 24        ; Second number
  NUM3 DW 30        ; Third number
  GCD_RESULT DW ?   ; To store GCD
  LCM_RESULT DW ?   ; To store LCM
  TEMP DW ?         ; Temporary storage
  MSG1 DB 'GCD is: $'
  MSG2 DB 0DH, 0AH, 'LCM is: $'  ; 0DH,0AH for new line
.CODE

MAIN PROC FAR
  MOV AX, @DATA
  MOV DS, AX        ; Initialize DS

  ; Calculate GCD for three numbers
  MOV AX, NUM1      ; Load NUM1 into AX
  MOV BX, NUM2      ; Load NUM2 into BX
  CALL CALC_GCD     ; Calculate GCD of first two numbers
  MOV TEMP, AX      ; Store intermediate GCD
  
  MOV AX, TEMP      ; Load intermediate GCD
  MOV BX, NUM3      ; Load NUM3 into BX
  CALL CALC_GCD     ; Calculate GCD of (GCD of first two) and third number
  MOV GCD_RESULT, AX ; Store final GCD

  ; Calculate LCM for three numbers
  MOV AX, NUM1      ; Load NUM1
  MOV BX, NUM2      ; Load NUM2
  CALL CALC_LCM     ; Calculate LCM of first two numbers
  MOV TEMP, AX      ; Store intermediate LCM
  
  MOV AX, TEMP      ; Load intermediate LCM
  MOV BX, NUM3      ; Load NUM3
  CALL CALC_LCM     ; Calculate LCM of (LCM of first two) and third number
  MOV LCM_RESULT, AX ; Store final LCM

  ; Display GCD
  MOV AH, 09H
  LEA DX, MSG1
  INT 21H
  MOV AX, GCD_RESULT
  CALL DISPLAY_NUMBER

  ; Display LCM
  MOV AH, 09H
  LEA DX, MSG2
  INT 21H
  MOV AX, LCM_RESULT
  CALL DISPLAY_NUMBER

  MOV AH, 4CH       ; Terminate program
  INT 21H
MAIN ENDP

; Procedure to calculate GCD of numbers in AX and BX
; Returns GCD in AX
CALC_GCD PROC
GCD_LOOP:
  CMP BX, 0         ; Check if BX is zero
  JE  GCD_DONE      ; If BX is zero, AX holds the GCD

  MOV DX, 0         ; Clear DX for division
  DIV BX            ; AX = AX / BX, DX = AX % BX

  MOV AX, BX        ; Move the previous divisor (BX) to AX
  MOV BX, DX        ; Move the remainder (DX) to BX

  JMP GCD_LOOP      ; Continue the loop

GCD_DONE:
  RET
CALC_GCD ENDP

; Procedure to calculate LCM of numbers in AX and BX
; Returns LCM in AX
CALC_LCM PROC
  PUSH BX           ; Save BX
  PUSH CX           ; Save CX
  PUSH DX           ; Save DX
  PUSH SI           ; Save SI
  
  ; Save original numbers
  MOV CX, AX        ; Save first number in CX
  MOV SI, BX        ; Save second number in SI
  
  ; Calculate GCD first
  CALL CALC_GCD     ; GCD in AX
  
  ; Calculate LCM = (num1 * num2) / GCD
  MOV BX, AX        ; Move GCD to BX
  
  ; Restore original numbers
  MOV AX, CX        ; Restore first number
  MOV DX, SI        ; Restore second number to DX for multiplication
  
  ; Clear registers before multiplication
  MOV CX, 0
  MOV DX, 0
  
  ; Multiply first number by second number
  MOV DX, SI        ; Move second number to DX
  MUL DX            ; DX:AX = num1 * num2
  
  ; Check if product fits in AX (if DX = 0)
  CMP DX, 0
  JNE DIVIDE_BY_GCD
  
  ; If product fits in AX, proceed with division
  DIV BX            ; AX = (num1 * num2) / GCD
  JMP LCM_DONE

DIVIDE_BY_GCD:
  ; If product doesn't fit in AX, we need to handle 32-bit division
  DIV BX            ; This will divide DX:AX by BX

LCM_DONE:
  POP SI            ; Restore SI
  POP DX            ; Restore DX
  POP CX            ; Restore CX
  POP BX            ; Restore BX
  RET
CALC_LCM ENDP

; Procedure to display a number in AX
DISPLAY_NUMBER PROC
  PUSH AX           ; Save original number
  PUSH BX           ; Save BX
  PUSH CX           ; Save CX
  PUSH DX           ; Save DX
  
  MOV CX, 0         ; Counter for digits
  MOV BX, 10        ; Divisor

CONVERT_LOOP:
  MOV DX, 0         ; Clear DX
  DIV BX            ; AX = quotient, DX = remainder
  PUSH DX           ; Push digit onto stack
  INC CX            ; Increment digit count
  CMP AX, 0         ; Check if quotient is zero
  JNE CONVERT_LOOP  ; If not, continue

DISPLAY_LOOP:
  POP DX            ; Pop digit from stack
  ADD DL, '0'       ; Convert to ASCII
  MOV AH, 02H       ; Display character function
  INT 21H           ; Display digit
  LOOP DISPLAY_LOOP ; Repeat for all digits
  
  POP DX            ; Restore DX
  POP CX            ; Restore CX
  POP BX            ; Restore BX
  POP AX            ; Restore AX
  RET
DISPLAY_NUMBER ENDP

END MAIN