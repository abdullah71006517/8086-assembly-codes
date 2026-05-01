.model small
.stack 100
.data
msg1 db "Enter string (max 20 chars): $"
msg2 db 10,13,"Reversed lowercase: $"
buffer db 20 dup('$')
len    dw 0

.code
main proc
    mov ax, @data
    mov ds, ax

    ; -------- Input string --------
    lea dx, msg1
    mov ah, 9
    int 21h

    mov si, 0
input_loop:
    mov ah, 1
    int 21h
    cmp al, 13          ; Enter key?
    je input_done
    mov buffer[si], al
    inc si
    cmp si, 20
    jl input_loop
input_done:
    mov len, si

    ; -------- Push all chars to stack (lowercase) --------
    mov cx, len
    mov si, 0
push_loop:
    mov al, buffer[si]
    add al, 32          ; Convert to lowercase
    push ax              ; push to stack
    inc si
    loop push_loop

    ; -------- Print from stack (reverse order) --------
    lea dx, msg2
    mov ah, 9
    int 21h

    mov cx, len
print_loop:
    pop ax
    mov dl, al
    mov ah, 2
    int 21h
    loop print_loop

    ; Exit
    mov ah, 4Ch
    int 21h
main endp
end main
