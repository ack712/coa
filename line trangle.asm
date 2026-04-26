line:
.model small
.stack 100h
.data
.code
main:
mov ah , 00h
mov al, 13h
int 10h
mov cx , 50
mov dx , 50
line:
mov ah , 0ch
mov al, 4
int 10h
inc cx
cmp cx , 250
jle line

mov ah , 4ch
int 21h
end main

triangle:
.model small
.stack 100h
.data
.code
main:
mov ah , 00h
mov al, 13h
int 10h
mov cx , 50
mov dx , 150
base:
mov ah , 0ch
mov al, 4
int 10h
inc cx
cmp cx , 250
jle base
mov cx , 50
mov dx , 150
left:
mov ah , 0ch
mov al, 15
int 10h
inc cx
dec dx
cmp cx , 150
jle left
mov cx , 250
mov dx , 150
right:
mov ah , 0ch
mov al, 6
int 10h
dec cx
dec dx
cmp cx , 150
jae right

mov ah , 4ch
int 21h
end main