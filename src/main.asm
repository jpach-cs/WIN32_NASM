
; 32-bit MS COFF
global _main
extern  _printf
extern  _exit

section .data
    msg     db  "Hello from NASM! eax=%u, ah=%u, al=%u", 13,10,0



section .text
_main:

    xor     eax, eax
    mov     ah, 5
    mov     al, 1

    ; printf(fmt, ah, al, eax)  (cdecl → caller sprząta)
    push    eax                    ; %u = eax
    mov     ecx, eax
    and     ecx, 0xFF
    push    ecx                    ; %u = al
    mov     ecx, eax
    shr     ecx, 8
    and     ecx, 0xFF
    push    ecx                    ; %u = ah
    push    msg
    call    _printf
    add     esp, 16


    push    0
    call    _exit

