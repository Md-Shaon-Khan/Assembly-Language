.MODEL SMALL
.STACK 100H

.DATA
  NUM DB 3

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AL, NUM
    SHL AL, 2 
    
    MOV AH, 00H
    MOV BL, 10
    DIV BL
    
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