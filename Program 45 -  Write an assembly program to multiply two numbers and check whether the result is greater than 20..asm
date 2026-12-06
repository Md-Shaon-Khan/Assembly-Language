.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter first number (0-9): $'
    MSG2 DB 0DH,0AH,'Enter second number (0-9): $'
    MSG3 DB 0DH,0AH,'Result is greater than 20$'
    MSG4 DB 0DH,0AH,'Result is not greater than 20$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input first number
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV BL, AL

    ; Input second number
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H

    ; Multiply two numbers
    MUL BL

    ; Check result
    CMP AX, 20
    JG GREATER

    LEA DX, MSG4
    MOV AH, 09H
    INT 21H
    JMP EXIT

GREATER:
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN