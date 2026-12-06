.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Enter 5 numbers (0-9): $'
    MSG2 DB 0DH,0AH,'Largest number: $'
    ARR DB 5 DUP(?)
    MAX DB ?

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

    ; Assume first element is largest
    MOV AL, ARR[0]
    MOV MAX, AL

    MOV SI, 1
    MOV CX, 4

CHECK:
    MOV AL, ARR[SI]

    CMP AL, MAX
    JG UPDATE

    JMP NEXT

UPDATE:
    MOV MAX, AL

NEXT:
    INC SI
    LOOP CHECK

    ; Display largest number
    LEA DX, MSG2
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