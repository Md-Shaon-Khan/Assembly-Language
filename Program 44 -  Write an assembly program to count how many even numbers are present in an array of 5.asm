.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter 5 numbers (0-9): $'
    MSG2 DB 0DH,0AH,'Total even numbers: $'
    ARR DB 5 DUP(?)

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input 5 numbers
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV SI, 0
    MOV CX, 5

INPUT:
    MOV AH, 01H
    INT 21H

    SUB AL, 30H
    MOV ARR[SI], AL

    INC SI
    LOOP INPUT

    ; Count even numbers
    MOV SI, 0
    MOV CX, 5
    MOV BL, 0

CHECK:
    MOV AL, ARR[SI]

    AND AL, 01H
    JNZ ODD

    INC BL

ODD:
    INC SI
    LOOP CHECK

    ; Display count
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV DL, BL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    ; Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN