.model small
.stack 100h
.data
 number db "input 3 number :  $"
 res db  13,10, " maxnumber     :  $"
 

.code
main proc
    mov ax,@data
    mov ds,ax        
           
    lea dx,number;input text load 
    mov ah,9
    int 21h 
            
      mov ah,1
      int 21h
     mov bl,al
     int 21h
      mov bh,al
      int 21h
    
    mov cl,al 
    
    cmp bl,bh ; if bl>=bh
    jge lerge1   ;jump if grater or equl to seg
    
    lerge2:
    cmp bh,cl  ;if bh>=cl
    jge lerge3  
    
    lea dx,res
    mov ah,9
    int 21h  
    mov dl,cl 
    mov ah,2
    int 21h
    jmp exit 
    
      
    
     lerge3:
           
    lea dx,res
    mov ah,9
    int 21h
   mov dl,bh
   mov ah,2
   int 21h
     jmp exit 
   
   lerge1:
   cmp bl,cl
   jge lerge4
   lea dx,res
   mov ah,9
   int 21h
    mov dl,cl
    mov ah,2 
    int 21h
      jmp exit  
    
    lerge4:
    lea dx,res
    mov ah,9
    int 21h
    
    mov dl,bl
    mov ah,2
    int 21h
    
    
    
    
  
      exit  :
    mov ah,4Ch
    int 21h
main endp
end main
