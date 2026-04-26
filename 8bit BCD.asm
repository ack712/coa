.model small
.stack 100h
.data
msg1 DB 0DH,0AH,'Enter First Number:$'
msg2 DB 0DH,0AH,'Enter Second Number:$'
msg3 DB 0DH,0AH,'BCD Sum=$'
.code
main:
mov ax,@data
mov ds,ax
LEA DX,msg1
mov ah,09h
INT 21h
mov AH,01H
INT 21h
SUB AL,30H
mov cl,4
SHL AL,cl
mov BL,AL
mov AH,01H
INT 21H
SUB AL,30H
OR AL,BL
mov BL,AL
LEA DX,msg2
mov AH,09H
INT 21H
mov AH,01H
INT 21H
SUB AL,30H
mov cl,4
SHL AL,cl
mov BH,AL
mov AH,01H
INT 21H

SUB AL,30H
OR AL,BH
LEA DX,msg3
mov ah,09h
INT 21h
ADD AL,BL
DAA
mov BL,AL
AND AL,0F0H
mov cl,4
SHR AL,cl
ADD AL,30H
mov DL,AL
mov AH,02H
INT 21H
mov AL,BL
AND AL,0FH
ADD AL,30H
mov DL,AL
mov Ah,02H
INT 21h
mov AH,0H
INT 3
mov AH,4CH
INT 21H
end main