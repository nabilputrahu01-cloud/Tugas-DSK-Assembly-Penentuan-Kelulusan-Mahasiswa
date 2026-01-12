.model small
.stack 100h

.data
msg1 db 'Nilai MDI (0-9): $'
msg2 db 13,10,'Nilai DSK (0-9): $'
msg3 db 13,10,'Nilai Kalkulus (0-9): $'
msg4 db 13,10,'Nilai DDP (0-9): $'
msg5 db 13,10,'Nilai Logika (0-9): $'
msg6 db 13,10,'Nilai Pancasila (0-9): $'
msg7 db 13,10,'Nilai QH (0-9): $'

msgAvg  db 13,10,'Rata - Rata : $'
msgLulus db 13,10,'Keterangan : LULUS$'
msgTidak db 13,10,'Keterangan : TIDAK LULUS$'

tmpbuf db 4 dup(0)
count  db 0

n1 db ?
n2 db ?
n3 db ?
n4 db ?
n5 db ?
n6 db ?
n7 db ?
avg db ?

.code
main proc
    mov ax,@data
    mov ds,ax


    mov ah, 09h
    mov dx, offset msg1
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n1,al

    mov ah, 09h
    mov dx, offset msg2
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n2,al

    mov ah, 09h
    mov dx, offset msg3
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n3,al

    mov ah, 09h
    mov dx, offset msg4
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n4,al

    mov ah, 09h
    mov dx, offset msg5
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n5,al

    mov ah, 09h
    mov dx, offset msg6
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n6,al

    mov ah, 09h
    mov dx, offset msg7
    int 21h
    
    mov ah, 01h
    int 21h 
    sub al, '0'
    mov n7,al


    xor ax,ax
    mov al,n1
    add al,n2
    add al,n3
    add al,n4
    add al,n5
    add al,n6
    add al,n7
    mov bl,7
    div bl
    mov avg,al

    cmp avg,6
    jle tidak

lulus:
    mov dx,offset msgLulus
    mov ah,09
    int 21h
    jmp selesai

tidak:
    mov dx,offset msgTidak
    mov ah,09
    int 21h

selesai:
    mov ah,4Ch
    int 21h
main endp


