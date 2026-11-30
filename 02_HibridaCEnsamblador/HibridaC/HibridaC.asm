; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 2. Programación híbrida entre C y ensamblador
; Descripción: Funciones escritas en ensamblador (suma, factorial, mayor de un arreglo y conversión a mayúsculas) que se llaman desde un programa en C (main.c) usando la convención de llamada cdecl.
; ------------------------------------------------------
.386
.model flat, c                          ; convencion C: nombres con "_" y la pila la limpia quien llama
.code

; ------------------------------------------------------
; int sumar(int a, int b)
; Regresa a + b. El resultado de una funcion se regresa en EAX.
; ------------------------------------------------------
sumar PROC a:DWORD, b:DWORD
    mov eax, a
    add eax, b
    ret
sumar ENDP

; ------------------------------------------------------
; unsigned int factorial(unsigned int n)
; Calcula n! con un ciclo de multiplicaciones (n <= 12 para caber en 32 bits).
; ------------------------------------------------------
factorial PROC n:DWORD
    mov eax, 1                          ; acumulador = 1
    mov ecx, n                          ; contador = n
    cmp ecx, 1
    jbe fin_fact                        ; 0! = 1! = 1
ciclo_fact:
    mul ecx                             ; EDX:EAX = EAX * ECX
    loop ciclo_fact                     ; ECX-- y repite mientras ECX != 0
fin_fact:
    ret
factorial ENDP

; ------------------------------------------------------
; int mayor(int *arr, int n)
; Recorre el arreglo recibido desde C y regresa el valor mayor.
; ------------------------------------------------------
mayor PROC USES esi arr:PTR DWORD, n:DWORD
    mov esi, arr                        ; ESI apunta al arreglo
    mov ecx, n
    mov eax, [esi]                      ; mayor = arr[0]
ciclo_mayor:
    cmp [esi], eax
    jle siguiente
    mov eax, [esi]                      ; nuevo mayor
siguiente:
    add esi, 4                          ; siguiente entero (4 bytes)
    loop ciclo_mayor
    ret
mayor ENDP

; ------------------------------------------------------
; void a_mayusculas(char *cad)
; Convierte la cadena a mayusculas en el mismo lugar (modifica memoria de C).
; ------------------------------------------------------
a_mayusculas PROC USES esi cad:PTR BYTE
    mov esi, cad
ciclo_may:
    mov al, [esi]
    cmp al, 0                           ; fin de cadena
    je fin_may
    cmp al, 'a'
    jb no_letra
    cmp al, 'z'
    ja no_letra
    sub al, 32                          ; 'a'-'A' = 32
    mov [esi], al
no_letra:
    inc esi
    jmp ciclo_may
fin_may:
    ret
a_mayusculas ENDP

END
