
.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter a number (0-9): $'
    MSG2 DB 0DH, 0AH, 'Number of set bits: $'
    NUM DB ?
    COUNT DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, MSG1
    INT 21H

    MOV AH, 01H
    INT 21H

    SUB AL, 30H
    MOV NUM, AL

    MOV CX, 8
    MOV COUNT, 0

    MOV BL, NUM

L1:
    SHR BL, 1
    JNC NEXT
    INC COUNT

NEXT:
    LOOP L1

    MOV AH, 09H
    LEA DX, MSG2
    INT 21H

    MOV DL, COUNT
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
