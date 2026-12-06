.MODEL SMALL
.STACK 100H

.DATA
  NUM DB 0
  
  MSG1 DB 'Number is zero$'
  MSG2 DB 'Number is Non-Zero$'
  
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AL, NUM
    CMP AL, 0
    
    JZ ZERO
    
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
    JMP EXIT
ZERO:
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN