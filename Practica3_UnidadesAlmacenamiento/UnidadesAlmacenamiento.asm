;Materia: Lenguajes de Interfaz
;Alumno: Jesús Pavel Montoya Cerpa
;Horario: 9:00 - 10:00 hrs
;Docente: Dr. José Luis Medina Jiménez
;Unidad: 4
;Práctica #3: Consulta de unidades de almacenamiento y detección de una nueva unidad
;Descripción: Lista las unidades lógicas del equipo con GetLogicalDrives. Al
;             conectar o retirar una USB y presionar una tecla, la lista se
;             actualiza mostrando la unidad nueva. ESC termina el programa.

INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL      ; API de Windows (kernel32)

.data
titulo   BYTE "UNIDADES DE ALMACENAMIENTO DISPONIBLES", 0
instr    BYTE "Conecte o retire una USB y presione una tecla para actualizar", 0
salir    BYTE "Presione ESC para terminar", 0
errorMsg BYTE "No se pudieron leer las unidades", 0
unidad   BYTE "A:\", 0              ; la letra se va cambiando
bits     DWORD ?                    ; copia de la mascara de unidades

.code
main PROC
Inicio:
    call Clrscr
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    call Crlf

    INVOKE GetLogicalDrives         ; EAX = mascara (bit 0 = A:, bit 1 = B:, ...)
    cmp eax, 0
    je Fallo

    mov bits, eax
    mov unidad, 'A'

Ciclo:
    test bits, 1                    ; bit en 1 = la unidad existe
    jz Siguiente
    mov edx, OFFSET unidad
    call WriteString
    call Crlf
Siguiente:
    shr bits, 1                     ; siguiente bit
    inc unidad                      ; siguiente letra
    cmp unidad, 'Z'
    jbe Ciclo

Esperar:
    call Crlf
    mov edx, OFFSET instr
    call WriteString
    call Crlf
    mov edx, OFFSET salir
    call WriteString
    call Crlf

    call ReadChar                   ; tecla en AL
    cmp al, 27                      ; ESC
    je Fin
    jmp Inicio                      ; cualquier otra tecla: volver a consultar

Fallo:
    mov edx, OFFSET errorMsg
    call WriteString
    call Crlf
    jmp Esperar

Fin:
    exit
main ENDP
END main
