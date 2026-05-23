[BITS 16]
[ORG 0x100]

MAX_RETRY EQU 0005h   ; Número máximo de reintentos para el polling

start:
    MOV CX, MAX_RETRY

    ; --- Bloquear a la BIOS ---
    ; Apagamos las interrupciones para que la INT 9 de la BIOS no limpie
    ; el puerto 60h antes de que termine nuestro contador de reintentos.
    CLI 

.poll:
    IN  AL, 64h        ; Leer puerto de estado
    TEST AL, 01h       ; ¿Dato listo (OBF)?
    JNZ .dato_listo    ; Si sí, saltar a procesar
    LOOP .poll         ; Si no, decrementar CX y repetir mientras CX != 0

    ; --- Caso de Timeout: CX llegó a 0 ---
    ; Habilitamos interrupciones antes de llamar a DOS, de lo contrario el sistema se congela.
    STI                
    MOV AH, 09h
    MOV DX, msg_timeout
    INT 21h
    JMP .fin

.dato_listo:
    IN  AL, 60h        ; Leer el dato del teclado
    
    ; --- Restaurar el sistema ---
    ; Ya capturamos el dato en AL de forma segura, encendemos las interrupciones.
    STI                

    MOV AH, 02h
    MOV DL, AL         ; Imprimir el byte leído directamente (carácter)
    INT 21h

.fin:
    MOV AH, 4Ch
    INT 21h

section .data
    msg_timeout db 'Timeout: No se detecto ninguna tecla.', 0Dh, 0Ah, '$'