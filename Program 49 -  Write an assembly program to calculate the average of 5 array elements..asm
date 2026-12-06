.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter 5 numbers (0-9): $'
    MSG2 DB 0DH,0AH,'Average: $'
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

    ; Calculate sum
    MOV SI, 0
    MOV CX, 5
    MOV BL, 0

SUM:
    MOV AL, ARR[SI]
    ADD BL, AL

    INC SI
    LOOP SUM

    ; Calculate average
    MOV AL, BL
    MOV AH, 0
    MOV BL, 5
    DIV BL

    ; Display average
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV DL, AL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN