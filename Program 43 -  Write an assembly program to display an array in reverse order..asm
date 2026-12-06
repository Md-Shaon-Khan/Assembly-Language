.MODEL SMALL
.STACK 100H

.DATA
    MSG DB 'Enter 5 numbers (0-9): $'
    MSG2 DB 0DH,0AH,'Reverse array: $'
    ARR DB 5 DUP(?)

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input 5 numbers
    LEA DX, MSG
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

    ; Display in reverse
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV SI, 4
    MOV CX, 5

NEXT:
    MOV DL, ARR[SI]
    ADD DL, 30H

    MOV AH, 02H
    INT 21H

    ; Print space
    MOV DL, ' '
    MOV AH, 02H
    INT 21H

    DEC SI
    LOOP NEXT

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN