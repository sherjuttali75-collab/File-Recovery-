  dosseg
.model small
.stack 100h
.data
filename db "Alisher.TXT",0
recoveryMsg db "Recovered file using Assembly language.$"

handle dw ?

.code
main proc
    mov ax,@data
    mov ds,ax

    mov ah,3Ch
    mov cx,0
    lea dx,filename
    int 21h
    mov handle,ax

    mov ah,40h
    mov bx,handle
    lea dx,recoveryMsg
    mov cx,37
    int 21h

    mov ah,3Eh
    mov bx,handle
    int 21h

    mov ah,4Ch
    int 21h

main endp
end main