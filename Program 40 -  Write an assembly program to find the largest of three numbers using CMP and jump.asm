.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter first number (0-9): $'
    MSG2 DB 0DH,0AH,'Enter second number (0-9): $'
    MSG3 DB 0DH,0AH,'Enter third number (0-9): $'
    MSG4 DB 0DH,0AH,'Largest number: $'

    MAX DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Input first number
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV BL, AL

    ; Input second number
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV BH, AL

    ; Input third number
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    MOV CL, AL

    ; Find largest
    MOV AL, BL

    CMP AL, BH
    JGE CHECK_THIRD
    MOV AL, BH

CHECK_THIRD:
    CMP AL, CL
    JGE STORE
    MOV AL, CL

STORE:
    MOV MAX, AL

    ; Display result
    LEA DX, MSG4
    MOV AH, 09H
    INT 21H

    MOV DL, MAX
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN