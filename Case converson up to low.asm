.model small
.stack 100h

.data
msg     db "Enter name : $"        
buffer  db 20 dup('$')   ;if i use   ?

.code
main proc
    mov ax, @data
    mov ds, ax

    ; show message
    lea dx, msg
    mov ah, 9
    int 21h

    ; ---------- read string ----------
    lea si, buffer

read_char:
    mov ah, 1
    int 21h
    cmp al, 13            ; Enter key
    je end_input
    mov [si], al
    inc si
    jmp read_char

end_input:
    ;mov byte ptr [si], '$'

    ; new line
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    ; ---------- process & print ----------
    lea si, buffer

next_char:
    mov al, [si]
    cmp al, '$'
    je exit

   
    add al, 20h           

print_char:
    mov dl, al
    mov ah, 2
    int 21h

    inc si
    jmp next_char

exit:
    mov ah, 4Ch
    int 21h
main endp
end main
