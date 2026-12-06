.MODEL SMALL
.STACK 100H

.DATA
    MSG DB 'Enter 5 numbers (0-9): $'
    ARR DB 5 DUP(?)

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Take input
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

    ; Rotate and display
    MOV SI, 0
    MOV CX, 5

NEXT:
    MOV AL, ARR[SI]
    ROL AL, 1

    ; Convert to decimal
    MOV AH, 00H
    MOV BL, 10
    DIV BL

    MOV BH, AH

    ; Print tens digit if non-zero
    CMP AL, 0
    JE UNIT

    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H

UNIT:
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    ; Print space
    MOV DL, ' '
    MOV AH, 02H
    INT 21H

    INC SI
    LOOP NEXT

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN