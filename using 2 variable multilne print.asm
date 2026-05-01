                                                                                 .model small
.stack 100h
.data
MSG DB "hi",13,10, "$" 
MSG1 db "hlw$"
                            
                            
.code
main proc
    mov ax, @data      ; Initialize data segment
    mov ds, ax

    lea dx, MSG        ; Load address of message
    mov ah, 09h        ; DOS print string function
    int 21h 
    
     lea dx, MSG1        ; Load address of message
    mov ah, 09h        ; DOS print string function
    int 21h 
    
               ; Call DOS interrupt

    mov ah, 4Ch        ; Exit program
    int 21h
main endp
end main
