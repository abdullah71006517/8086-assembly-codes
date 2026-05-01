.model small
.stack 100
.data
msg1 db "Enter a string (max 50 chars): $"
msg2 db 10,13,"Reversed lowercase: $"
msg3 db 10,13,"Character count: $"
buffer db 50 dup('$')
len    dw 0
char_count db 0

.code
main proc
    mov ax, @data
    mov ds, ax

    ; -------- Input string --------
    lea dx, msg1
    mov ah, 9
    int 21h

    mov si, 0
    mov bl, 0        ; character counter
input_loop:
    mov ah, 1
    int 21h
    cmp al, 13        ; Enter key?
    je input_done

    mov buffer[si], al
    inc si
    inc bl             ; count character
    cmp si, 50
    jl input_loop
input_done:
    mov len, si
    mov char_count, bl

    ; -------- Push all chars to stack (lowercase) --------
    mov cx, len
    mov si, 0
push_loop:
    mov al, buffer[si]
    add al, 32          ; Convert uppercase ? lowercase
    push ax
    inc si
    loop push_loop

    ; -------- Print reversed lowercase --------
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

    ; -------- Print character count --------
    lea dx, msg3
    mov ah, 9
    int 21h
    mov al, char_count
    add al, '0'
    mov dl, al
    mov ah, 2
    int 21h

    ; Exit
    mov ah, 4Ch
    int 21h
main endp
end main
