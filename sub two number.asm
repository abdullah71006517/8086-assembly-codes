.model small
.stack 100h
.data
msg db 'Result is 9$'   ; $ ????? string end ???

.code
main proc
    mov ax, @data
    mov ds, ax

    lea dx, msg          ; dx = address of msg
    mov ah, 9            ; function 9 = display string
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
