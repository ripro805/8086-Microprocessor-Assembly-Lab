

.model small
.stack 100h

.data
msg db 'Enter number: $'
newline db 0Dh,0Ah,'$'
star db '*'
n db ?          

.code
main proc
    mov ax, @data
    mov ds, ax

    
    mov dx, offset msg
    mov ah, 09h
    int 21h

    mov ah, 01h       
    int 21h
    sub al, '0'       
    mov n, al         

  
    mov dx, offset newline
    mov ah, 09h
    int 21h

  
    mov cl, 1
inc_loop:
    mov bl, cl
    call print_stars
    inc cl
    cmp cl, n
    jle inc_loop       
    dec cl             
    
dec_start:
    dec cl              
dec_loop:
    cmp cl, 0
    je done
    mov bl, cl
    call print_stars
    dec cl
    jmp dec_loop

done:
    mov ah, 4Ch
    int 21h
main endp


print_stars proc
    mov bh, 0
star_loop:
    mov dl, star
    mov ah, 02h
    int 21h
    dec bl
    jnz star_loop

    
    mov dx, offset newline
    mov ah, 09h
    int 21h
    ret
print_stars endp

end main
