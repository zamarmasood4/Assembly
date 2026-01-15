.model small
.stack 100h
.data

ary1 db 5 dup(?)   ; Reserve space for 5 elements
count db 5         ; Number of elements in the array
sum db 0
q db ?
r db ?
c db ?
d db ?

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Input array elements from the user
    mov si, offset ary1
    mov cx, 5

input_loop:
    mov ah, 01h     ; DOS input function
    int 21h         ; Call DOS

    ; Convert ASCII input to binary
    sub al, 30h     ; Convert ASCII character to integer
    mov [si], al    ; Store the integer in the array
    inc si
    loop input_loop

    ; Calculate the sum of array elements
    mov si, offset ary1
    mov cx, 5
    xor al, al      ; Clear AL register to store the sum

sum_loop:
    add al, [si]
    inc si
    loop sum_loop

    ; Calculate the average
    mov ah,0
    mov bl,5 ;[count] ; Load the number of elements
    div bl          ; Divide AL (sum) by BL (count) 
    add ah,48
    add al,48
    mov d,al
    mov c,ah   
    
              
    mov dl,0ah
    mov ah,02h
    int 21h          
              
    ; Display the average
    mov ah, 02h     ; DOS display function
    ;add al,48
    mov dl, d       ; Load the quotient (average)
    int 21h         ; Call DOS  
    
    
    mov dl,0ah
    mov ah,02h
    int 21h  
    
    mov ah, 02h      ; DOS display function
    mov dl, c       ; Load the quotient (average)
    int 21h  

    ; Terminate the program
    mov ah, 4ch     ; DOS program termination function
    int 21h         ; Call DOS

main endp
end main
