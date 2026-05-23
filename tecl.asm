[BITS 16]
[ORG 0x100]         ; programa .COM

start:
    ; --- Bloquear a la BIOS ---
    ; Deshabilitamos las interrupciones de hardware temporalmente.
    ; Esto evita que la INT 9 de la BIOS se robe el scancode del puerto 60h
    ; antes de que nuestro polling pueda leerlo.
    CLI 

    ; --- Polling: Esperar hasta que OBF=1 (bit 0 del puerto 64h) ---
.poll:
    IN  AL, 64h     ; Leer registro de estado del controlador 8042
    TEST AL, 01h    ; Comprobar bit 0 (Output Buffer Full)
    JZ  .poll       ; Si es 0, no hay dato listo, repetir

    ; --- Lectura de datos ---
    IN  AL, 60h     ; Leer el scancode del Data Port
    MOV BL, AL      ; Guardar scancode en BL para procesar

    ; --- Restaurar el sistema ---
    ; Volvemos a habilitar las interrupciones. Esto es estrictamente
    ; necesario porque las rutinas de DOS (INT 21h) dependen de ellas.
    STI 

    ; --- Mostrar scancode en pantalla (Conversión Hexadecimal) ---
    MOV AH, 02h     ; Función DOS: imprimir carácter
    MOV DL, BL
    SHR DL, 4       ; Obtener nibble alto
    ADD DL, 30h
    CMP DL, 3Ah
    JL  .printH
    ADD DL, 07h     ; Ajuste para letras A-F
.printH:
    INT 21h

    MOV DL, BL
    AND DL, 0Fh     ; Obtener nibble bajo
    ADD DL, 30h
    CMP DL, 3Ah
    JL  .printL
    ADD DL, 07h
.printL:
    INT 21h

    ; Salto de línea
    MOV AH, 02h
    MOV DL, 0Dh
    INT 21h
    MOV DL, 0Ah
    INT 21h

    ; Terminar programa
    MOV AH, 4Ch
    INT 21h