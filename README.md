# \# Laboratorio: Entrada y Salida Avanzada (Unidad 9)

# 

# \## Datos del Estudiante

# \- \*\*Nombre:\*\* William Camilo Igor Cely Urbina

# \- \*\*Materia:\*\* Arquitectura de Computadores

# \- \*\*Institución:\*\* Universidad Francisco de Paula Santander (UFPS)

# 

# \## Objetivo

# Implementar programas en ensamblador x86 para acceder directamente a los puertos de E/S del teclado (8042) y puerto paralelo (LPT1) usando instrucciones IN/OUT y técnicas de polling.

# 

# \## Prerrequisitos

# \- DOSBox 0.74+

# \- NASM 2.x

# \- Entorno de Windows 11

# 

# \## Guía de Uso

# 1\. Montar el directorio en DOSBox.

# 2\. Compilar usando: `nasm -f bin \[ARCHIVO].ASM -o \[ARCHIVO].COM`

# 3\. Ejecutar el archivo `.COM` generado.

# 

# \## Evidencias por Checkpoint

# 

# \### Checkpoint 1: Lectura de Teclado (TECL.ASM)

# Se verificó el bit OBF del puerto 64h antes de leer el scancode en el puerto 60h.

# !\[Captura 1 y 2 - Entorno y Teclado](ruta\_a\_captura\_1\_y\_2.png)

# 

# \### Checkpoint 2: Polling con Timeout (POLL\_T.ASM)

# Se implementó un contador de reintentos para evitar bloqueos. Se forzó un error de timeout reduciendo el contador MAX\_RETRY.

# !\[Captura 3 - Timeout](ruta\_a\_captura\_3.png)

# 

# \### Checkpoint 3: Puerto Paralelo (LPT1.ASM)

# Se simuló el protocolo Centronics (Data -> Strobe -> Delay) para enviar el carácter 'A' (0x41).

# !\[Captura 4 - LPT1](ruta\_a\_captura\_4.png)

