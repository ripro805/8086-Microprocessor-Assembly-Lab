include emu8086.inc

ORG 100h

; Initialize data
MOV SI, 0          ; Outer loop index
MOV CX, 14         ; Array length (13 elements)
MOV unique_count, 0 ; Initialize unique count

outer_loop:
    CMP SI, CX     ; Check if we've processed all elements
    JGE display_result
    
    ; Check if current element is first occurrence in entire array
    MOV AL, array[SI]
    CALL is_first_occurrence
    
    ; If first occurrence (DL = 1), increment count
    CMP DL, 1
    JNE skip_increment
    INC unique_count
    
skip_increment:
    INC SI
    JMP outer_loop

; Function to check if element at AL is first occurrence
is_first_occurrence PROC
    MOV DL, 1      ; Assume first occurrence initially
    MOV DI, 0      ; Inner loop index
    
    check_previous:
        CMP DI, SI ; Check all elements before current position
        JGE end_check
        
        MOV BL, array[DI]
        CMP AL, BL ; Compare with previous elements
        JNE continue_check
        
        ; If found in previous positions, not first occurrence
        MOV DL, 0
        JMP end_check
        
    continue_check:
        INC DI
        JMP check_previous
        
end_check:
    RET
is_first_occurrence ENDP

display_result:
    ; Convert unique_count to string and display
    PRINT 'Distinct values count: '
    MOV AX, unique_count
    CALL PRINT_NUM
    JMP end_program

end_program:
    ret

; Data section - Updated array with 13 elements
array DB 23, 90, 55, 12, 90, 55, 66, 12, 71, 5, 1, 10, 11, 8
unique_count DW 0

DEFINE_PRINT_NUM
DEFINE_PRINT_NUM_UNS
END