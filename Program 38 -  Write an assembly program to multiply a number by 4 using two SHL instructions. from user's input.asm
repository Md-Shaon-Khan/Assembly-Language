.MODEL SMALL
.STACK 100H

.DATA
   MSG1 DB 'Enter a number (0-9): $'
   MSG2 DB 0DH, 0AH, 'Result: $'
   
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    
    MOV AH, 01H
    INT 21H
    
    SUB AL, 30H
    
    SHL AL, 2
    
    MOV BL, AL
    
    
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
             
    MOV AL, BL
    
    MOV AH, 00H
    MOV CL, 10
    DIV CL
    
    MOV BH, AH
    
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN