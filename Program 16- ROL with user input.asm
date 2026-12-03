.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter a number (0-255): $'
    MSG2 DB 0DH, 0AH, 'After ROL by 1: $'

    NUM DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Display input message
    MOV AH, 09H
    LEA DX, MSG1
    INT 21H

    ; Take single digit input (0-9)
    MOV AH, 01H
    INT 21H

    SUB AL, 30H
    MOV NUM, AL

    ; Rotate left
    ROL NUM, 1

    ; Display result message
    MOV AH, 09H
    LEA DX, MSG2
    INT 21H

    ; Convert result to decimal digits
    MOV AL, NUM
    MOV AH, 00H
    MOV BL, 10
    DIV BL

    ; Save remainder
    MOV BH, AH

    ; Display quotient
    MOV DL, AL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    ; Display remainder
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    ; Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
