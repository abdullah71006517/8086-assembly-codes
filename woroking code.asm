 .model small
 .stack 100h
 .data   
  
 
 
 input1 db "Input Dividend: $"
 input2 db 13,10, "Input Divisor: $"
 output db 13,10, "Your Quotient: $"  
 reminder db 13,10, "Your Reminder: $"
 error db 13,10, "Undefine!!! $"  
 
 .code
 
 
 main proc
    mov ax, @data
    mov ds, ax   
    
    
    lea dx, input1 
    mov ah, 9 
    int 21h 
    mov ah, 1
    int 21h  
    sub al, 48 
    mov bl, al    ;bl= al=dividend
    
    
    lea dx, input2
    mov ah, 9
    int 21h
    
     
     
    mov ah, 1
    int 21h 
     sub al, 48 
    mov bh, al    
          
    
    
    
    
    cmp bh, 0 
    je divison_zero
    
    lea dx, output
    mov ah, 9
    int 21h 
    
    
    mov al, bl 
    xor ah, ah     
    div bh                 
     
     
     
    mov cl,ah   
    
    
    ;print quotient 
    mov dl, al ;
    add dl, 48
    mov ah, 2
    int 21h 
    
    
    ;print reminder
    lea dx, reminder
    mov ah, 9
    int 21h
    
    mov dl,cl
    add dl, 48
    mov ah, 2
    int 21h 
    jmp exite
    
    
    
    divison_zero:
    lea dx, error
    mov ah, 9
    int 21h
    
    
    exite:
    mov ah, 4ch
    int 21h
    
    
    main endp
    end main
 