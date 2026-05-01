.model small
.stack 100h
.data  
;n DW 6 ;define word(2 bytes, 2^n=)
output db "output factorial:  $"  
input db "input number:     $    "

buffer db 6 dup(?) ; buffer=multidigit store (var+size+counter+uninntialized )


.code
main proc
    mov ax,@data
    mov ds,ax 
    
    
           
           
     inputsegment: 
    lea dx,input
    mov ah,9
    int 21h   
            
     mov ah,1
     int 21h 
     sub ax,48
     
          
     lea dx,output
    mov ah,9
    int 21h
           
           
           
      ;gobal condition 
      
      mov ax,n
      mov cx,n
      dec cx
      
      factrial_loop:
      dec n
      mul n
      dec cx
      cmp cx,0
      jne  factrial_loop
      
      ;gobal condition
      
      mov cx,0
      lea si, buffer+5
      
      convert_loop:
      xor dx,dx
      mov bx,10
      div bx
      add dl,48
      dec   si
       mov [si],dl
      inc cx
      cmp ax,0
      jne convert_loop
      
     ;   gobal condition
     mov ah,2 
     
     
     
     
     
    print_loop: 
       mov dl,[si]
       int 21h
       inc si
       loop print_loop
    
    
      
      
      
      
      
      
         
   
 

  
    
    
       exit:
    mov ah,4ch
    int 21h
    main endp
end main

   