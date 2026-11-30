/* ------------------------------------------------------
 * Materia: Lenguajes de Interfaz
 * Alumno: Jesús Pavel Montoya Cerpa
 * Horario: 9:00 - 10:00 hrs
 * Docente: Dr. José Luis Medina Jiménez
 * Práctica: 2. Programación híbrida entre C y ensamblador
 * Descripción: Programa en C que pide datos al usuario y llama a las
 *              funciones escritas en ensamblador (HibridaC.asm).
 * ------------------------------------------------------ */
#include <stdio.h>
#include <string.h>

/* Prototipos de las funciones implementadas en ensamblador (cdecl) */
int sumar(int a, int b);
unsigned int factorial(unsigned int n);
int mayor(int *arr, int n);
void a_mayusculas(char *cad);

int main(void)
{
    int a, b, n;
    int datos[5];
    char texto[100];

    printf("=== Programacion hibrida C + ensamblador ===\n\n");

    /* 1. Suma */
    printf("Ingresa dos enteros: ");
    scanf_s("%d %d", &a, &b);
    printf("sumar(%d, %d) = %d\n\n", a, b, sumar(a, b));

    /* 2. Factorial */
    printf("Ingresa un numero entre 0 y 12 para el factorial: ");
    scanf_s("%d", &n);
    if (n < 0 || n > 12) {
        printf("Fuera de rango.\n\n");
    } else {
        printf("factorial(%d) = %u\n\n", n, factorial((unsigned int)n));
    }

    /* 3. Mayor de un arreglo */
    printf("Ingresa 5 enteros: ");
    for (int i = 0; i < 5; i++) scanf_s("%d", &datos[i]);
    printf("mayor(arreglo) = %d\n\n", mayor(datos, 5));

    /* 4. Cadena a mayusculas */
    getchar(); /* descartar el salto de linea pendiente */
    printf("Escribe una frase: ");
    fgets(texto, sizeof texto, stdin);
    texto[strcspn(texto, "\n")] = '\0';
    a_mayusculas(texto);
    printf("a_mayusculas -> %s\n\n", texto);

    printf("Presiona Enter para salir...");
    getchar();
    return 0;
}
