.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter dividend (0-9): $'
    MSG2 DB 0DH,0AH,'Enter divisor (1-9): $'
    MSG3 DB 0DH,0AH,'Quotient: $'
    MSG4 DB 0DH,0AH,'Remainder: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input dividend
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV BL, AL

    ; Input divisor
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV CL, AL

    ; Division
    MOV AL, BL
    MOV AH, 00H
    DIV CL

    MOV BH, AL       ; Save quotient
    MOV BL, AH       ; Save remainder

    ; Display quotient
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H

    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    ; Display remainder
    LEA DX, MSG4
    MOV AH, 09H
    INT 21H

    MOV DL, BL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN