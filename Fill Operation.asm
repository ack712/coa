Fill Operation:
.model small            
.stack 100h             
 .data                        
filename db "exp7.txt",0  
msg db "Hello"            
.code                   
main: 
mov ax, @data           
mov ds, ax           
 
mov ah, 3Ch            
mov cx, 0              
mov dx, offset filename
int 21h                 
mov bx, ax            

mov ah, 40h             
mov cx, 5               
mov dx, offset msg     
int 21h                
 
mov ah, 3Eh             
int 21h                 
mov ah, 4Ch            
int 21h                 
end main
