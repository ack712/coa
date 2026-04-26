BLOCK TRANSFER :

.model small
.stack 100h
.data
.code
main:
mov ax,2000h
mov ds,ax
mov es,ax
mov si,8000h
mov di,9000h
mov cx,5
cld
rep movSB
int 3
end main

BLOCK EXCHANGE :
.model small
.stack 100h
.data
.code
main:
mov ax,4000h
mov ds,ax
mov ax,5000h
mov es,ax
mov si,8000h
mov di,8000h
mov cx,5
cld
rep movSB
mov ax,3000h
mov ds,ax
mov ax,4000h

mov es,ax
mov si,8000h
mov di,8000h
mov cx,5
cld
rep movSB
mov ax,5000h
mov ds,ax
mov ax,3000h
mov es,ax
mov si,8000h
mov di,8000h
mov cx,5
cld
rep movSB
int 3
end main
