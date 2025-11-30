.MODEL SMALL
.STACK 100h
.DATA
  NUM1 DW 24    ; First number
  NUM2 DW 96    ; Second number
  GCD_RESULT DW ? ; To store the result
  MSG DB 'GCD is: $'
.CODE

MAIN PROC FAR
  MOV AX, @DATA
  MOV DS, AX    ; Initialize DS

  MOV AX, NUM1  ; Load NUM1 into AX
  MOV BX, NUM2  ; Load NUM2 into BX

GCD_LOOP:
  CMP BX, 0     ; Check if BX is zero
  JE  GCD_DONE  ; If BX is zero, AX holds the GCD

  MOV DX, 0     ; Clear DX for division
  DIV BX        ; AX = AX / BX, DX = AX % BX

  MOV AX, BX    ; Move the previous divisor (BX) to AX
  MOV BX, DX    ; Move the remainder (DX) to BX

  JMP GCD_LOOP  ; Continue the loop

GCD_DONE:
  MOV GCD_RESULT, AX ; Store the GCD in GCD_RESULT
  
  ; Display message
  MOV AH, 09H
  LEA DX, MSG
  INT 21H
  
  ; Convert and display the GCD result
  MOV AX, GCD_RESULT  ; Load the GCD result back into AX
  CALL DISPLAY_NUMBER

  MOV AH, 4CH   ; Terminate program
  INT 21H
MAIN ENDP

; Procedure to display a number in AX
DISPLAY_NUMBER PROC
  PUSH AX       ; Save original number
  PUSH BX       ; Save BX
  PUSH CX       ; Save CX
  PUSH DX       ; Save DX
  
  MOV CX, 0     ; Counter for digits
  MOV BX, 10    ; Divisor

CONVERT_LOOP:
  MOV DX, 0     ; Clear DX
  DIV BX        ; AX = quotient, DX = remainder
  PUSH DX       ; Push digit onto stack
  INC CX        ; Increment digit count
  CMP AX, 0     ; Check if quotient is zero
  JNE CONVERT_LOOP ; If not, continue

DISPLAY_LOOP:
  POP DX        ; Pop digit from stack
  ADD DL, '0'   ; Convert to ASCII
  MOV AH, 02H   ; Display character function
  INT 21H       ; Display digit
  LOOP DISPLAY_LOOP ; Repeat for all digits
  
  POP DX        ; Restore DX
  POP CX        ; Restore CX
  POP BX        ; Restore BX
  POP AX        ; Restore AX
  RET
DISPLAY_NUMBER ENDP

END MAIN