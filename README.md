# Prácticas de la Unidad 4: Programación de dispositivos

## Datos generales

| | |
|---|---|
| **Materia** | Lenguajes de Interfaz |
| **Unidad** | 4. Programación de dispositivos |
| **Alumno** | Jesús Pavel Montoya Cerpa |
| **Horario** | 9:00 - 10:00 hrs |
| **Docente** | Dr. José Luis Medina Jiménez |
| **Institución** | Tecnológico Nacional de México, Campus Culiacán |

## Índice de prácticas

| # | Práctica | Código |
|---|---|---|
| 1 | Posicionamiento del cursor y cambio de colores en consola | [CursorColores.asm](01_CursorColores/CursorColores/CursorColores.asm) |
| 2 | Programación híbrida entre C y ensamblador | [HibridaC.asm](02_HibridaCEnsamblador/HibridaC/HibridaC.asm) · [main.c](02_HibridaCEnsamblador/HibridaC/main.c) |
| 3 | Consulta de unidades de almacenamiento y detección de una nueva unidad | [UnidadesAlmacenamiento.asm](03_UnidadesAlmacenamiento/UnidadesAlmacenamiento/UnidadesAlmacenamiento.asm) |

### 1. Cursor y colores
Dibuja un marco y un menú en coordenadas fijas con `Gotoxy` (DH = fila, DL = columna) y cambia los colores con `SetTextColor` (fondo × 16 + texto). El usuario elige un color del 1 al 5 y se muestra un texto de ejemplo con él; 0 sale.

### 2. Programación híbrida
`main.c` pide los datos y llama a cuatro funciones escritas en `HibridaC.asm` con la convención `cdecl` (`.model flat, c`): `sumar`, `factorial`, `mayor` (recibe un arreglo de C) y `a_mayusculas` (modifica una cadena de C). Los valores de retorno viajan en `EAX`.

### 3. Unidades de almacenamiento
Usa la API de Windows: `GetLogicalDrives` regresa una máscara de bits (bit 0 = A:, bit 1 = B:, …) y `GetDriveTypeA` el tipo de cada unidad. Primero lista las unidades existentes; luego revisa la máscara cada segundo y, al conectar o retirar una memoria USB, muestra la unidad nueva o la retirada. Una tecla termina el monitoreo.

## Cómo compilar y ejecutar

1. Windows con Visual Studio (desarrollo de escritorio con C++ y MASM).
2. Irvine32 instalada en `C:\Irvine` (las prácticas 1 y 3 la usan; si está en otra carpeta, ajuste las rutas en las propiedades del proyecto).
3. Abra el `.slnx` de la práctica (o el `.vcxproj`). Si Visual Studio pide reasignar el conjunto de herramientas v145, acepte.
4. Seleccione **Debug | x86 (Win32)**, compile con **Ctrl + Shift + B** y ejecute con **Ctrl + F5**.
