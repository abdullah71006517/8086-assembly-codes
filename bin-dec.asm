.model small
.stack 100h
.data

binary  db "binary access code : $"
decimal db 10,13,"Decimal value: $"
status  db 10,13,"Decimal digit count: $"  
buffer dw 6  dup(?) ; buffer to store digit count

.code
main proc

    mov ax, @data
    mov ds, ax

    ; Print binary input message
    lea dx, binary
    mov ah, 9
    int 21h

    ; Initialize registers
    mov si, 0        ; decimal result

read_digit:
    mov ah, 1
    int 21h

    cmp al, 13       ; Enter key?
    je show_result

    sub al, '0'      ; convert ASCII '0'/'1' to number
    mov bl, al

    ; --- REPLACEMENT: use MUL instead of shift ---
    mov ax, si
    mov cx, 2       ; multiply by 2 for binary input
    mul cx            ; AX = AX * 2
    add ax, bx        ; add current bit
    mov si, ax
    ; --- END REPLACEMENT ---

    jmp read_digit

show_result:
    ; Print decimal message
    lea dx, decimal
    mov ah, 9
    int 21h

    ; Convert decimal number to characters for printing
    mov ax, si
    mov bx, 10
    xor cx, cx

convert_dec:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne convert_dec 
    mov buffer,cx    ; save decimal digit count

print_dec:
    pop dx
    add dl, '0'
    mov ah, 2
    int 21h
    loop print_dec

    ; Print decimal digit count message
    lea dx, status
    mov ah, 9
    int 21h

    ; Calculate decimal digit count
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

    ; Exit program
    mov ah, 4Ch
    int 21h

main endp
end main
