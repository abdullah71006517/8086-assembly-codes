.model small
.stack 100
.data

decimal db "decimal access code : $"
hex     db 10,13, "Your hex key: $"
status  db 10,13, "hex status count: $"
buffer  dw 6  dup(?)

.code
main proc

    mov ax, @data
    mov ds, ax

    lea dx, decimal
    mov ah, 9
    int 21h

    mov si, 0

read_digit:
    mov ah, 1
    int 21h

    cmp al, 13
    je convert_hex

    sub al, '0'
    mov bl, al
    mov ax, si
    mov cx, 10
    mul cx
    add ax, bx
    mov si, ax
    jmp read_digit

convert_hex:
    mov ax, si
    mov bx, 16
    mov cx, 0

divide_hex:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne divide_hex

    mov buffer, cx

    lea dx, hex
    mov ah, 9
    int 21h

    mov cx, buffer

print_hex:
    pop dx
    cmp dl, 9
    jle digit
    add dl, 7

digit:
    add dl, '0'
    mov ah, 2
    int 21h
    loop print_hex

    lea dx, status
    mov ah, 9
    int 21h

    mov ax, buffer
    mov bx, 10
    xor cx, cx

count_loop:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne count_loop

print_count:
    pop dx
    add dl, '0'
    mov ah, 2
    int 21h
    loop print_count

    mov ah, 4Ch
    int 21h

main endp
end main
