.model small
.stack 100h
.data
iMsg1 db 10,13,"Enter First Number:$"
iMsg2 db 10,13,"Enter Second Number:$"
outputMsg db 10,13,"Their Difference is = :$"
n1 db ?
n2 db ?
.code

mov ax, @data
mov ds, ax
lea dx, iMsg1
mov ah, 09h
int 21h 

mov ah, 01h    ;first input input
int 21h
sub al,48
mov n1,al
lea dx, iMsg2
mov AH, 09h
int 21H     

mov ah, 01H     ;second Number input
int 21H
sub al,48

sub n1,al 
;mov n1,al
lea dx, outputMsg
mov ah, 09h
int 21h
add ah,48

mov dl,n1
add dl,48
mov ah, 02h
int 21h 


mov ah, 4Ch
int 21h
  
end