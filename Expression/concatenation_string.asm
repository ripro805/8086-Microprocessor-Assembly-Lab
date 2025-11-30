print macro m
    mov ah,09h
    mov dx,offset m
    int 21h
endm

.model small
.stack 100h

.data
str1 db "Hello",0
str2 db "World",0
result db 100 dup('$')

msg db "Concatenated string: $"

.code
start:
    mov ax, @data
    mov ds, ax

    ; SI ? str1
    ; DI ? result
    lea si, str1
    lea di, result

copy1:
    mov al, [si]
    cmp al, 0
    je copy2_start
    mov [di], al
    inc si
    inc di
    jmp copy1

copy2_start:
    lea si, str2

copy2:
    mov al, [si]
    cmp al, 0
    je done
    mov [di], al
    inc si
    inc di
    jmp copy2

done:
    mov byte ptr [di], '$'

    print msg
    print result

    mov ah,4Ch
    int 21h
end start
