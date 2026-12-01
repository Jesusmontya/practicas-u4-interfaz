//Materia: Lenguajes de Interfaz
//Alumno: Jesús Pavel Montoya Cerpa
//Horario: 9:00 - 10:00 hrs
//Docente: Dr. José Luis Medina Jiménez
//Unidad: 4
//Práctica #2: Programación híbrida entre C y ensamblador
//Descripción: Programa en C que llama al procedimiento Sumar (Sumar.asm)
//             con 20 y 13 y muestra el resultado.

#include <stdio.h>

// Procedimiento definido en Sumar.asm (convencion STDCALL)
int __stdcall Sumar(int a, int b);

int main(void)
{
    int a = 20;
    int b = 13;

    int resultado = Sumar(a, b);    // llamada a la funcion en ensamblador

    printf("%d + %d = %d\n", a, b, resultado);

    printf("Presione Enter para salir...");
    getchar();
    return 0;
}
