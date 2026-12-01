;Materia: Lenguajes de Interfaz
;Alumno: Jesús Pavel Montoya Cerpa
;Horario: 9:00 - 10:00 hrs
;Docente: Dr. José Luis Medina Jiménez
;Unidad: 4
;Práctica #1: Posicionamiento del cursor y cambio de colores
;Descripción: Cambia el color de texto y fondo de la consola con SetTextColor y
;             mueve el cursor con Gotoxy para escribir encima de un texto previo.

INCLUDE Irvine32.inc

.data
mensaje  BYTE "Presione una tecla para continuar... ", 0   ; instruccion al usuario
original BYTE "ABCD", 0                                    ; texto que se escribe primero
encima   BYTE "XY", 0                                      ; texto que se escribe sobre el anterior

.code
main PROC
    ; Color: texto azul sobre fondo rojo (fondo * 16 + texto)
    mov eax, blue + (red * 16)
    call SetTextColor
    call Clrscr                     ; pinta toda la consola con el fondo nuevo

    mov edx, OFFSET mensaje
    call WriteString
    call ReadChar                   ; espera una tecla

    ; Cursor en columna 64 (DL), fila 2 (DH)
    mov dl, 64
    mov dh, 2
    call Gotoxy

    mov edx, OFFSET original        ; escribe "ABCD"
    call WriteString
    call ReadChar

    ; Regresa el cursor a la misma posicion
    mov dl, 64
    mov dh, 2
    call Gotoxy

    mov edx, OFFSET encima          ; "XY" reemplaza "AB": queda "XYCD"
    call WriteString
    call ReadChar

    exit
main ENDP
END main
