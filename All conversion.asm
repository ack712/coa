1)BCD to ASCII

.model small
.stack 100h
.data
bcd db 25h
ascii db ?
.code
main:
  mov ax,@data
  mov ds,ax
  mov dl,bcd
  and dl,0f0h
  mov cl,4
  shr dl,cl
  add dl,30h
  mov ah,0
  int 3
  mov ascii,dl
  mov ah,09h
  int 21h

end main


2) ASCII to BCD

.model small
.stack 100h
.data
ascii db '6'
bcd db ?

.code
main:
mov ax,@data
mov ds,ax
mov al,ascii
sub al,30h

mov bcd,al

add al,30h
mov dl,al
mov ah,02h

int 21h
mov ah,4Ch
int 21h
end main


3) HEX to BCD

.model small
.stack 100h
.data
hex db 2Ah
tens db ?
ones db ?
.code
main:
  mov ax,@data
  mov ds,ax
  mov al,hex
  aam
  mov tens,ah
  mov ones,al
  add tens,30h
  mov dl,tens
  mov ah,02h
  int 21h
  add ones,30h
  mov dl,ones
  mov ah,02h
  int 21h
  mov ah,4ch
  int 21h
 end main

Output : 


