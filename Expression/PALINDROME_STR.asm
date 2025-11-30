                                      include emu8086.inc

ORG 100h

LEA BX, str  
MOV SI, BX

L1:
CMP BYTE PTR[BX], 0
JZ NEXT 
INC BX
JMP L1

NEXT:
DEC BX 

L2: 
MOV CH,BYTE PTR[SI] 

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

str DB 'ababa', 0  

