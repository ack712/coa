AND operator:
.model small
.stack 100h
.data
c dw ?
.code
main:
mov ax,@data
mov ds,ax
mov ax,101010b
mov bx,110110b
and ax,bx
mov c,ax
int 3
mov ah,4ch
int 21h
end main

OR Operator:
.model small
.stack 100h
.data
c dw ?
.code
main:
mov ax,@data
mov ds,ax
mov ax,111010b
mov bx,110110b
or ax,bx
mov c,ax
int 3
mov ah,4ch
int 21h
end main

XOR Operator:
.model small
.stack 100h
.data
c dw ?
.code
main:
mov ax,@data
mov ds,ax
mov ax,100010b
mov bx,111100b
xor ax,bx
mov c,ax
int 3
mov ah,4ch
int 21h
end main

NOT Operator:
.model small
.stack 100h
.data
c dw ?
.code
main:
mov ax,@data
mov ds,ax
mov ax,101111b
not ax
mov c,ax
int 3
mov ah,4ch
int 21h
end main
