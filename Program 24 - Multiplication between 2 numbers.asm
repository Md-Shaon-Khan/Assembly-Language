
.MODEL SMALL
.STACK 100H

.DATA
   MSG1 DB 'Enter first number (0-9): $'
   MSG2 DB 0DH, 0AH, 'Enter second number (0-9): $'
   MSG3 DB 0DH, 0AH, 'Multiplication result is: $'

   NUM1 DB ?
   NUM2 DB ?
   REM DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, MSG1
    INT 21H

    MOV AH, 01H
    INT 21H

    SUB AL, 30H
    MOV NUM1, AL

    MOV AH, 09H
    LEA DX, MSG2
    INT 21H

    MOV AH, 01H
    INT 21H

    SUB AL, 30H
    MOV NUM2, AL

    MOV AH, 09H
    LEA DX, MSG3
    INT 21H

    MOV AL, NUM1
    MOV BL, NUM2
    MUL BL

    MOV BL, 10
    DIV BL

    MOV REM, AH

    CMP AL, 0
    JE UNIT

    MOV DL, AL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

UNIT:
    MOV DL, REM
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN