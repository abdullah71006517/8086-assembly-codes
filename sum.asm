.model small
.stack 100h
.data

.code
main proc
    mov ax, @data
    mov ds, ax  
    mov dx,4
    mov ax,5
    add dx,ax
    add dx, 48 
    mov ah,2
    int 21h
    mov ah,4ch  
    
    

 
main endp
end main
