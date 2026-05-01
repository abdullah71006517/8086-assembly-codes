                                                                                 .model small
.stack 100h
.data
msg1 DB "INPUT LOWER CASE $"  
msg2 DB 13,10 ,"UPERCASE = $"           
.code
main proc
    mov ax, @data      ; 
    mov ds, ax

    lea dx, msg1       
    mov ah, 9       
    int 21h 
    
    mov ah,1
    int 21
    
   mov bl,al
   mov ah,2 
   
   
    
    
 
    lea dx, msg2       
    mov ah, 9        
    int 21h  
    
   
    sub bl,32
    mov ah,2
    int 21h
    
    
    
    
             
    mov ah, 4Ch        ; Exit program
    int 21h
main endp
end main
