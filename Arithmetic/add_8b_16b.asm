.model small
.stack 100h

.data
    num1 db 05h
    num2 db 06h
    num3 dw 1234h
    num4 dw 0002h
    sum db ?
    sum2 dw ?

.code
main proc
    mov ax, @data
    mov ds, ax           ; initialize data segment
    
    ; Byte addition (8-bit)
    mov al, num1
    add al, num2         ; add the 2 bytes: 05h + 06h
    mov sum, al          ; stores result in memory
    
    ; Word addition (16-bit)  
    mov ax, num3         ; load num3 into AX
    add ax, num4         ; add the 2 words: 1234h + 0002h
    mov sum2, ax         ; stores the result in memory
    
    ; Exit to DOS
    mov ah, 4ch
    int 21h
main endp
end main