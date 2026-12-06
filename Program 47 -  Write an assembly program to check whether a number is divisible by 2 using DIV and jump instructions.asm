.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter a number (0-9): $'
    MSG2 DB 0DH,0AH,'Number is divisible by 2$'
    MSG3 DB 0DH,0AH,'Number is not divisible by 2$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input number
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H

    ; Divide by 2
    MOV AH, 00H
    MOV BL, 2
    DIV BL

    ; Check remainder
    CMP AH, 0
    JZ EVEN

    LEA DX, MSG3
    MOV AH, 09H
    INT 21H
    JMP EXIT

EVEN:
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN