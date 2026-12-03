
.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter an 8-bit number (0-255): $'
    MSG2 DB 0DH, 0AH, 'After SHL by 1: $'

    NUM DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Display input message
    MOV AH, 09H
    LEA DX, MSG1
    INT 21H

    ; Take single character input
    MOV AH, 01H
    INT 21H

    ; Convert ASCII to number
    SUB AL, 30H
    MOV NUM, AL

    ; Perform SHL
    SHL NUM, 1

    ; Display result message
    MOV AH, 09H
    LEA DX, MSG2
    INT 21H

    ; Convert result to ASCII
    MOV DL, NUM
    ADD DL, 30H

    ; Display result
    MOV AH, 02H
    INT 21H

    ; Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
