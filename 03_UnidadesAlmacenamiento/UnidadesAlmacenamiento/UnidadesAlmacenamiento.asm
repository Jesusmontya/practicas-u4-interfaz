; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 3. Consulta de unidades de almacenamiento y detección de una nueva unidad
; Descripción: Lista las unidades lógicas (A: a Z:) con su tipo usando GetLogicalDrives y GetDriveTypeA de la API de Windows; después revisa cada segundo si aparece o se retira una unidad (por ejemplo una memoria USB) hasta que se presiona una tecla.
; ------------------------------------------------------
INCLUDE Irvine32.inc

; Funciones de la API de Windows (kernel32) que no declara Irvine32
GetLogicalDrives PROTO
GetDriveTypeA    PROTO, lpRootPathName:PTR BYTE

.data
    titulo     BYTE "=== Unidades de almacenamiento ===", 0
    msgEspera  BYTE "Conecte o retire una memoria USB (presione una tecla para salir)...", 0
    msgNueva   BYTE ">> Nueva unidad detectada: ", 0
    msgRetiro  BYTE ">> Unidad retirada: ", 0
    msgFin     BYTE "Monitoreo terminado.", 0
    separador  BYTE "  ->  ", 0
    raiz       BYTE "A:\", 0                ; se cambia la letra en cada consulta

    ; nombres de tipo, indexados por el valor que regresa GetDriveTypeA (0-6)
    t0 BYTE "Desconocido", 0
    t1 BYTE "Ruta invalida", 0
    t2 BYTE "Removible (USB)", 0
    t3 BYTE "Disco fijo", 0
    t4 BYTE "Unidad de red", 0
    t5 BYTE "CD/DVD", 0
    t6 BYTE "Disco RAM", 0
    tipos DWORD t0, t1, t2, t3, t4, t5, t6

    mascaraAnterior DWORD 0                ; bits de las unidades en la ultima revision

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf

    ; --- 1. listado inicial ---
    INVOKE GetLogicalDrives                ; EAX = mascara: bit 0 = A:, bit 1 = B:, ...
    mov mascaraAnterior, eax
    mov ebx, eax
    mov ecx, 0                             ; indice de letra (0 = A)
listar:
    bt ebx, ecx                            ; esta encendido el bit de esta letra?
    jnc sig_listar
    push ecx
    push ebx
    call MostrarUnidad                     ; imprime "X:\  ->  tipo"
    pop ebx
    pop ecx
sig_listar:
    inc ecx
    cmp ecx, 26
    jb listar

    call Crlf
    mov edx, OFFSET msgEspera
    call WriteString
    call Crlf

    ; --- 2. monitoreo: comparar la mascara cada segundo ---
monitor:
    mov eax, 1000
    call Delay                             ; esperar 1 segundo
    call ReadKey                           ; no bloquea: ZF=0 si hubo tecla
    jnz terminar

    INVOKE GetLogicalDrives
    mov ebx, eax                           ; EBX = mascara actual
    mov edx, mascaraAnterior
    cmp ebx, edx
    je monitor                             ; sin cambios

    ; nuevas = actual AND NOT anterior
    mov esi, edx
    not esi
    and esi, ebx
    ; retiradas = anterior AND NOT actual
    mov edi, ebx
    not edi
    and edi, edx
    mov mascaraAnterior, ebx

    mov ecx, 0
revisar:
    bt esi, ecx
    jnc no_nueva
    mov edx, OFFSET msgNueva
    call WriteString
    push ecx
    call MostrarUnidad
    pop ecx
no_nueva:
    bt edi, ecx
    jnc no_retirada
    mov edx, OFFSET msgRetiro
    call WriteString
    mov al, cl
    add al, 'A'                            ; indice -> letra
    call WriteChar
    mov al, ':'
    call WriteChar
    call Crlf
no_retirada:
    inc ecx
    cmp ecx, 26
    jb revisar
    jmp monitor

terminar:
    call Crlf
    mov edx, OFFSET msgFin
    call WriteString
    call Crlf
    exit
main ENDP

; ------------------------------------------------------
; MostrarUnidad: recibe en ECX el indice de la letra (0 = A)
; e imprime la ruta raiz y su tipo. Modifica EAX y EDX.
; ------------------------------------------------------
MostrarUnidad PROC
    mov al, cl
    add al, 'A'
    mov raiz, al                           ; "X:\"
    mov edx, OFFSET raiz
    call WriteString
    mov edx, OFFSET separador
    call WriteString

    push ecx                               ; la API puede modificar ECX
    INVOKE GetDriveTypeA, ADDR raiz        ; EAX = tipo (0-6)
    pop ecx
    cmp eax, 6
    jbe tipo_ok
    mov eax, 0
tipo_ok:
    mov edx, tipos[eax*4]                  ; nombre del tipo
    call WriteString
    call Crlf
    ret
MostrarUnidad ENDP

END main
