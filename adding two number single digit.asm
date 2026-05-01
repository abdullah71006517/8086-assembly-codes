.model small
.stack 100h
.data
    h db "ab",10,"ac$"  ; CR+LF + next string

.code
main proc
    mov ax,@data
    mov ds,ax

    lea dx,h
    mov ah,09h
    int 21h            ; print string

    mov ah,4Ch         ; terminate program
    int 21h
main endp
end main
