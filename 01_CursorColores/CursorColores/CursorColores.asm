; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 1. Posicionamiento del cursor y cambio de colores en consola
; Descripción: Dibuja un marco y un menú en posiciones fijas de la consola con Gotoxy y cambia el color del texto y del fondo con SetTextColor; el usuario elige un color y el mensaje se redibuja con él.
; ------------------------------------------------------
INCLUDE Irvine32.inc

.data
    titulo   BYTE "PRACTICA U4: CURSOR Y COLORES", 0
    linea    BYTE "+--------------------------------------+", 0
    lado     BYTE "|                                      |", 0
    op1      BYTE "1) Rojo     2) Verde     3) Azul", 0
    op2      BYTE "4) Amarillo 5) Blanco    0) Salir", 0
    pedir    BYTE "Elige un color: ", 0
    muestra  BYTE "  Texto de ejemplo con el color elegido  ", 0
    adios    BYTE "Fin del programa.", 0

    ; tabla de colores: (fondo * 16) + texto, indexada por la opcion 1-5
    colores  DWORD (black*16)+lightRed, (black*16)+lightGreen, (black*16)+lightBlue
             DWORD (blue*16)+yellow, (red*16)+white

.code
main PROC
inicio:
    ; --- limpiar pantalla con colores por defecto ---
    mov eax, lightGray + (black*16)
    call SetTextColor
    call Clrscr

    ; --- marco superior en la fila 2, columna 10 ---
    mov eax, cyan + (black*16)          ; marco en color cian
    call SetTextColor
    mov dh, 2                           ; DH = fila
    mov dl, 10                          ; DL = columna
    call Gotoxy                         ; mover el cursor
    mov edx, OFFSET linea
    call WriteString

    ; --- lados del marco: filas 3 a 7 con un ciclo ---
    mov ecx, 5                          ; cantidad de filas laterales
    mov bh, 3                           ; fila inicial
lados:
    mov dh, bh
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET lado
    call WriteString
    inc bh                              ; siguiente fila
    loop lados

    ; --- marco inferior en la fila 8 ---
    mov dh, 8
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET linea
    call WriteString

    ; --- titulo centrado dentro del marco ---
    mov eax, yellow + (black*16)
    call SetTextColor
    mov dh, 3
    mov dl, 15
    call Gotoxy
    mov edx, OFFSET titulo
    call WriteString

    ; --- opciones del menu ---
    mov eax, white + (black*16)
    call SetTextColor
    mov dh, 5
    mov dl, 13
    call Gotoxy
    mov edx, OFFSET op1
    call WriteString
    mov dh, 6
    mov dl, 13
    call Gotoxy
    mov edx, OFFSET op2
    call WriteString

    ; --- pedir opcion debajo del marco ---
    mov eax, lightGray + (black*16)
    call SetTextColor
    mov dh, 10
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET pedir
    call WriteString
    call ReadDec                        ; opcion en EAX

    cmp eax, 0
    je salir
    cmp eax, 5
    ja inicio                           ; opcion invalida: redibujar

    ; --- aplicar el color elegido: colores[(opcion-1)*4] ---
    dec eax
    mov eax, colores[eax*4]
    call SetTextColor
    mov dh, 12
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET muestra
    call WriteString

    ; --- regresar a colores normales y esperar tecla ---
    mov eax, lightGray + (black*16)
    call SetTextColor
    mov dh, 14
    mov dl, 10
    call Gotoxy
    call WaitMsg
    jmp inicio

salir:
    mov eax, lightGray + (black*16)
    call SetTextColor
    mov dh, 16
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET adios
    call WriteString
    call Crlf
    exit
main ENDP
END main
