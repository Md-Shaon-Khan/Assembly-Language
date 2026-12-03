.MODEL SMALL
.STACK 100H
.DATA
   MSG1 DB 'Enter a number (0-9): $'
   MSG2 DB 0DH, 0AH, 'After SHR by 1: $'
   
   NUM DB ?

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
    
    SHR NUM, 1
    
    MOV AH, 09H
    LEA DX, MSG2
    INT 21H
    
    MOV AL, NUM
    MOV AH, 00H
    MOV BL, 10
    DIV BL
    
    MOV BH, AH
    
    MOV DL, AL
    ADD AL, 30H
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