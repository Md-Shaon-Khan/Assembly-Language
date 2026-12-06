.MODEL SMALL
.STACK 100H

.DATA
    ARR DB 1, 2, 3, 4, 5

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV SI, 0
    MOV CX, 5
    MOV AX, 0

NEXT:
    MOV BL, ARR[SI]
    MOV BH, 0
    ADD AX, BX

    INC SI
    LOOP NEXT

    ; Display sum
    MOV BL, 10
    DIV BL

    ; Display tens digit
    MOV BH, AH
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    ; Display units digit
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN