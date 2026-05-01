                 .model small
.stack 100h

.data
MSG1  DB "Enter your name: $"
NEWL  DB 13,10,"$"
INPUT DB 20 DUP('$')          ; buffer for user input
MSG2  DB 13,10,"Welcome $"

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Print
    lea dx, MSG1
    mov ah, 09h
    int 21h

    ; --- Take input from user ---
    mov ah, 0Ah               ; DOS buffered input
    lea dx, INPUT
    int 21h

    ; --- Print newline 
    lea dx, NEWL
    mov ah, 09h
    int 21h

    ; --- Print "Welcome " ---
    lea dx, MSG2
    mov ah, 09h
    int 21h

    ; --- Print user name ---
    mov si, OFFSET INPUT + 2   ; user input starts 2 bytes after buffer info
PrintLoop:
    mov dl, [si]
    cmp dl, 13                 ; Enter key = carriage return
    je Done
    mov ah, 02h
    int 21h
    inc si
    jmp PrintLoop

Done:
    mov ah, 4Ch
    int 21h

main endp
end main
