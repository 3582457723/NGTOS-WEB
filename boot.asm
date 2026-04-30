[org 0x7c00]
[bits 16]

start:
    mov ah, 0x0e
    mov si, msg

print:
    lodsb
    cmp al, 0
    je load_kernel
    int 0x10
    jmp print

load_kernel:
    mov bx, 0x1000
    mov dh, 2

load_loop:
    mov ah, 0x02
    mov al, 1
    mov ch, 0
    mov cl, dh
    mov dl, 0x00
    int 0x13
    add bx, 512
    inc dh
    cmp dh, 10
    jl load_loop

    jmp 0x0000:0x1000

msg db "Booting MyOS...", 0

times 510-($-$$) db 0
dw 0xaa55
