;Materia: Lenguajes de Interfaz
;Alumno: Jesús Pavel Montoya Cerpa
;Horario: 9:00 - 10:00 hrs
;Docente: Dr. José Luis Medina Jiménez
;Unidad: 4
;Práctica #2: Programación híbrida entre C y ensamblador
;Descripción: Módulo en ensamblador con el procedimiento Sumar, que recibe dos
;             enteros y regresa su suma en EAX para ser llamado desde C.

INCLUDE Irvine32.inc

option casemap:none                 ; distingue mayusculas para que C encuentre "Sumar"

.code
; Sumar(a, b) -> EAX = a + b   (convencion STDCALL)
Sumar PROC STDCALL PUBLIC a:SDWORD, b:SDWORD
    mov eax, a                      ; primer numero
    add eax, b                      ; mas el segundo; el resultado queda en EAX
    ret
Sumar ENDP

END                                 ; sin main: el punto de entrada esta en main.c
