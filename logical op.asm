.model small
.stack 100h
.data
  logic  db "AND Output : $"
  logic2 db 13,10,"OR Output: $"
  logic3 db 13,10,"x_or Output:  $"   
   logic4 db  13,10, "NOT OUT   $"
.code
main proc
    mov ax,@data
    mov ds,ax

    lea dx,logic
    mov ah,9
    int 21h  
    
    mov bl,1000b
    and bl,1000b ;direact and no extra opr,,,
    add bl,48
    
    mov dl,bl ;dx hobe na 
    mov ah,2
    int 21h  
    
       ORGATE:    ;or er jonne segment crekate korlam 
       lea dx,logic2
       mov ah,9 
       int 21h
       
       mov bl,111b
       or bl,110b 
       add bl,48
       
       mov dl,bl
       mov ah,2   
       int 21h 
       
     XORGATE :
     lea dx,logic3
     mov ah,9
     int 21h
     
     mov bl,111b
     xor bl,110b
     add bl,48
     mov dl,bl
     mov ah,2
     int 21h  
 
 NOTGATE:
    lea dx, logic4  ;not sms print 
    mov ah, 9
    int 21h

    mov bh, 101b  ;orjnal input
    not bh
    and bh, 00000111b
    add bh, 30h
    
    mov dl, bh
    mov ah, 2
    int 21h
     
     
     
     
     
  
       
        
    mov ah,4ch
    int 21h       
main endp
end main
