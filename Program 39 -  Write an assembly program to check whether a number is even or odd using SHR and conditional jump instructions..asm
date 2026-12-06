
.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter a number (0-9): $'
    MSG2 DB 0DH, 0AH, 'Number is Odd$'
    MSG3 DB 0DH, 0AH, 'Number is Even$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Take input
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H

    SUB AL, 30H

    ; Check even or odd
    SHR AL, 1
    JC ODD

    ; Even
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H
    JMP EXIT

ODD:
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
