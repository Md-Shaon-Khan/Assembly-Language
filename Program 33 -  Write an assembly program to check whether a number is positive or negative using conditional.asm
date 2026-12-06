.MODEL SMALL
.STACK 100H

.DATA
    NUM DB -5

    MSG1 DB 'Number is Negative$'
    MSG2 DB 'Number is Positive$'
    MSG3 DB 'Number is Zero$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM
    CMP AL, 0

    JL NEGATIVE
    JG POSITIVE

    ; Zero
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H
    JMP EXIT

NEGATIVE:
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    JMP EXIT

POSITIVE:
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN