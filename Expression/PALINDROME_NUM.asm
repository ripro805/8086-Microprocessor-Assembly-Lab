                                             include emu8086.inc

ORG 100h

LEA BX, num_str  
MOV SI, BX

; Find the end of the string
L1:
CMP BYTE PTR[BX], 0
JZ NEXT 
INC BX
JMP L1

NEXT:
DEC BX 

; Compare characters from both ends
L2: 
MOV CH, BYTE PTR[SI] 

CMP CH, BYTE PTR[BX]
JNE NP 
INC SI
DEC BX
CMP BX, SI
JLE P
JMP L2

NP: 
PRINT 'Not Palindrome' 
JMP END

P:
PRINT 'Palindrome'

END:
ret

num_str DB '1321', 0