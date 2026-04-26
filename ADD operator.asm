ADD operator:
.model small
.stack 100h
.data
n1 dw 03h
n2 dw 05h
n3 dw ?
.code
main:
mov ax, @data
mov ds,ax
mov ax,n1
mov bx,n2
add ax,bx
mov n3,ax
mov ah,00h
int 3
mov ah, 4ch
int 21h
end main

SUB Operator :
.model small
.stack 100h
.data
n1 dw 07h
n2 dw 02h
n3 dw ?
.code
main:
mov ax, @data
mov ds,ax
mov ax,n1
mov bx,n2
sub ax,bx
mov n3,ax
mov ah,00h
int 3
mov ah, 4ch
int 21h
end main

MUL Operator:
.model small
.stack 100h
.data
n1 dw 05h
n2 dw 03h
n3 dw ?
.code
main:
mov ax, @data
mov ds,ax
mov ax,n1
mov bx,n2
mul bx
mov n3,ax
mov ah,00h
int 3
mov ah, 4ch
int 21h
end main

Div Operator:
.model small
.stack 100h
.data
n1 dw 06h
n2 dw 03h
n3 dw ?
.code
main:
mov ax, @data
mov ds,ax
mov ax,n1
mov bx,n2
mov dx,0000h
div bx
mov n3,ax
mov ah,00h
int 3
mov ah, 4ch
int 21h
end main