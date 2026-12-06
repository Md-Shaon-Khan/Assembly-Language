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

NEXT:
    MOV DL, ARR[SI]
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