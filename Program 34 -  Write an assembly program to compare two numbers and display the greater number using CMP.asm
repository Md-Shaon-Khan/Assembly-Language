.MODEL SMALL
.STACK 100H

.DATA
    NUM1 DB 8
    NUM2 DB 5

    MSG DB 'Greater number is: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM1
    MOV BL, NUM2

    CMP AL, BL
    JG FIRST

    MOV DL, BL
    JMP DISPLAY

FIRST:
    MOV DL, AL

DISPLAY:
    ; Save greater number
    MOV BH, DL

    ; Display message
    LEA DX, MSG
    MOV AH, 09H
    INT 21H

    ; Display greater number
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN