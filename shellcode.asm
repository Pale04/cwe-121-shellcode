section .text                   ; segmento TEXT
global _start                   ; punto de entrada del ELF

_start: 

    jmp short dummy             ; 1. salto a un dummy con el call

imprimir_str:                   ; 3. syscall write()
    pop ecx                     ; ecx => "you win!A"
    mov al,4                    ; syscall write: #4
    xor ebx,ebx                 ; ebx = 0
    inc ebx                     ; stdout filedescriptor: #1
    xor edx,edx                 ; edx = 0
    mov dl,15                   ; longitud "Ganaste Palee!\v": 15
    int 0x80                    ; write(1, string, 15)
    
    mov al,1                    ; syscall exit: #1
    dec ebx                     ; ebx = 0
    int 0x80                    ; exit(0)
 
dummy: ; 
    call imprimir_str           ; 2. llamo al código encargado de imprimir el mensaje
    db 'Ganaste Palee!', 0x0b   ; antes de saltar apila dirección de "Ganaste Palee!\v" para retornar luego del call

; Ensamblar: nasm -f elf shellcode.asm
; Crear binario a partir del archivo objeto: ld -N shellcode.o -o shellcode.out
; Extrat la section .text a binario: objcopy -j .text -O binary shellcode.o shellcode.bin
; Extraer bytecode del binario: hexdump -v -e '"\\" 1/1 "x%02x"' shellcode.bin; echo
