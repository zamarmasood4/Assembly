.model small
.stack 100h
.data

ary1 db 5 dup(?)   ; Reserve space for 5 elements

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Input array elements from the user
    mov si, offset ary1
    mov cx, 5

input_loop:
    mov ah, 01h     
    int 21h         ; Call DOS

    ; Convert ASCII input to binary
    mov [si], al    ; Store the integer in the array
    inc si
    loop input_loop
    
    
    mov dl,0ah
    mov ah,2
    int 21h
    
    
    ; Calculate the sum of array elements
    mov si, offset ary1
    mov cx, 5
    xor al, al      ; Clear AL register to store the sum 
    
    

sum_loop:
    mov dl, [si]
    mov ah,02h
    int 21h
    inc si
    loop sum_loop

    ; Terminate the program
    mov ah, 4ch     ; DOS program termination function
    int 21h         ; Call DOS

main endp
end main
