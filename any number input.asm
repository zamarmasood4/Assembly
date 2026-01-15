.model small   
.stack 100h
.data
array db 5 dup (?)
ten db 10 
enter db 13
lp dw ?
mull dw 0
msg db 0ah,0dh,"The Input Number In ASCII is :$"  
msg1 db 0ah,0dh,"The Input Number is :$"
.code
mov ax, @data
mov ds, ax 
mov si, 0 
start:
mov ah, 1
int 21h 
cmp al, enter
je done
sub al, 48 
mov ah,0
mov [array+si],al
inc si
jmp start
 
done:  
mov mull, si 
mov di, 0
mov si, 0 
mov cx, 0
mov cx,mull     
;adding string input
addup: 
mov al,[array+di]
mov lp,cx
again:
inc si
;mov bx,ax
cmp cx,1
jG multiply 
there:
loop again
add bx,ax
inc di
mov cx,lp
loop addup


;display number that is entered 
mov dx,offset msg
mov ah,09h
int 21h 

mov dx,bx     
mov ah,2
int 21h

;OutPut message
mov dx,offset msg1
mov ah,09h
int 21h
mov cx,0
mov cx,mull
mov si,0
;What User enterd is:  
lop:
mov dl,[array+si] 
add dl,48
mov ah,2
int 21h
inc si
loop lop

mov ah, 4ch
int 21h

multiply:
mul ten
jmp there


end