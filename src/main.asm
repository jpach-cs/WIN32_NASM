
; 32-bit MS COFF
global _main
extern  _printf
extern _getchar
extern  _exit

section .data
    msg     db  "Hello  from NASM! eax=%u, ah=%u, al=%u", 13,10,0
    val     db  65



section .text
_main:

    mov ebp, esp
    sub ebp, 16
    ;mov ah, 65
    ;mov al, 66
    ;push ax
    ;push ax
    ;push ax

    ;call _getchar

    ;mov ebx, val
    ;mov al, 66
    ;mov [ebx], al
    xor     eax, eax
    mov     ah, 5
    mov     al, 1

    ; printf(fmt, ah, al, eax)  (cdecl → caller sprząta)
    mov     ecx, eax
    and     ecx, 0xFF
    push    ecx                    ; %u = al


    mov     ecx, eax
    shr     ecx, 8
    and     ecx, 0xFF
    push    ecx                    ; %u = ah
    
    push    eax                    ; %u = eax
    
    mov     ebx, msg
    push    ebx

    call    _printf
    add     esp, 16


    push    0
    call    _exit

