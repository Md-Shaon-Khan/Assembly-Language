.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter 5 numbers (0-9): $'
    MSG2 DB 0DH,0AH,'After ROL: $'
    ARR DB 5 DUP(?)

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input 5 numbers
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    LEA SI, ARR
    MOV CX, 5

INPUT:
    MOV AH, 01H
    INT 21H

    SUB AL, 30H
    MOV [SI], AL

    INC SI
    LOOP INPUT

    ; Rotate each element
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    LEA SI, ARR
    MOV CX, 5

ROTATE:
    MOV AL, [SI]
    ROL AL, 1

    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV DL, ' '
    MOV AH, 02H
    INT 21H

    INC SI
    LOOP ROTATE

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN