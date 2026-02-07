.model stack
.stack 100h
.data
System_name db "_____ Event Booking _____$"
                                                                                             
menu db 0ah,0dh,"----------------------------",0ah,0dh,"1- Display Available Events",0ah,0dh,"2- Book a Ticket",0ah,0dh,"3- Display the price",0ah,0dh,"4- Exit",0ah,0dh,"----------------------------",0ah,0dh,"Please enter your choice: $"



                                                                                                        
Table1 db 0ah,0dh,'Menu :'
db 0dh,0ah,"---------------------------------------------------------------------- "
db 0ah,0dh,'Event Event        Date and         location   Ticket    Availability'
db 0ah,0dh,'ID    Name         Time                        price                  '
db 0dh,0ah,"---------------------------------------------------------------------- "
db 0dh,0ah,'001    Ed          29 October 2024  Riyadh     200 SAR   In stock        '
db 0dh,0ah,'       sheeran     10:00 AM         Boulevard                            '
db 0dh,0ah,'       concert                      Arena                                ' 
db 0dh,0ah,"---------------------------------------------------------------------- "
db 0dh,0ah,'002    Phantom     29 October 2024  King Fahad  290 SAR  In stock        '
db 0dh,0ah,'       Of the      12:00 PM         Cultural                             '
db 0dh,0ah,'       Opera                        center                               '
db 0dh,0ah,"---------------------------------------------------------------------- "    
db 0dh,0ah,'003    Riyadh All  30 October 2024  King Saud   150 SAR  In stock        '
db 0dh,0ah,'       -Stars vs   02:00 PM         University                           '
db 0dh,0ah,'       PSG                          Stadium                              '   
db 0dh,0ah,"---------------------------------------------------------------------- $" 

Table2 db 0ah,0dh,'Menu :'
db 0dh,0ah,"-------------------------------------------------------- "
db 0ah,0dh,'Event Event        Date and         location   Ticket  '
db 0ah,0dh,'ID    Name         Time                        price                  '
db 0dh,0ah,"-------------------------------------------------------- "
db 0dh,0ah,'001    Ed          29 October 2024  Riyadh     200 SAR          '
db 0dh,0ah,'       sheeran     10:00 AM         Boulevard                            '
db 0dh,0ah,'       concert                      Arena                                ' 
db 0dh,0ah,"-------------------------------------------------------- "
db 0dh,0ah,'002    Phantom     29 October 2024  King Fahad  290 SAR         '
db 0dh,0ah,'       Of the      12:00 PM         Cultural                             '
db 0dh,0ah,'       Opera                        center                               '
db 0dh,0ah,"--------------------------------------------------------- "    
db 0dh,0ah,'003    Riyadh All  30 October 2024  King Saud   150 SAR         '
db 0dh,0ah,'       -Stars vs   02:00 PM         University                           '
db 0dh,0ah,'       PSG                          Stadium                              '   
db 0dh,0ah,"--------------------------------------------------------- $" 


selection db 0ah,0dh,"Your selection is :$ "
invalid db 0ah,0dh,"invalid chioce $"
 

msg1 db 0ah,0dh,"Enter number of ticket ?$"

msg3 db 0ah,0dh,"If you are a student press 1 if not ANY KEY   $"
msg4 db 0ah,0dh,"total price is : $" 
 

total dw 0
D dw 70 
afterDisc dw 0

.code
main proc
mov ax,@data
mov ds,ax  


mov ah,9 
lea dx,System_name
int 21h
 

Start:

mov ah,9
lea dx, menu
int 21h    
                                            
mov ah,1
int 21h

cmp al,"1" 
je info 

cmp al,"2"
je book 
    
cmp al,"3"
je price    
 
cmp al,"4"
je exit: 

jmp Wrong 

Wrong:

; if the user enterd wrong letter
mov ah,9
lea dx,invalid
int 21h     

jmp Start    
    
info:

mov ah,9 
lea dx,Table1
int 21h     
    
    
jmp Start  
    
    
    
    
book:   
mov ah,9 
lea dx,Table2
int 21h    

mov ah,9 
lea dx,selection
int 21h 

mov ah,1
int 21h
  
cmp al,"1" 
je choice1 

cmp al,"2"
je choice2 
    
cmp al,"3"
je choice3    
 
mov ah,9
lea dx,invalid
int 21h 
    
    
jmp book

choice1:
add total,200

jmp start

choice2:
add total,290
jmp start

choice3:
add total,150
jmp start     
    

price:


mov ah,9 
lea dx,msg4
int 21h 

mov ax, total
call OUTDEC

mov ah,9
lea dx,msg3
int 21h

mov ah,1
int 21h

cmp al,"1"
jne Start

mov ax,total

mul D
mov bx,100
div bx
mov afterDisc,ax

mov ah,9 
lea dx,msg4
int 21h 

mov ax, afterDisc
call OUTDEC
jmp Start 

exit:
mov ah, 4ch
int 21h   
    
    
main endp

OUTDEC  PROC
PUSH  AX
PUSH  BX
PUSH  CX
PUSH  DX
OR  AX,AX
JGE  @END_IF1
PUSH  AX
MOV  DL,'-'
MOV  AH,2
INT  21H
POP  AX
NEG  AX
@END_IF1:
XOR  CX,CX
MOV  BX,10D
@REPEAT1:
XOR  DX,DX
DIV  BX
PUSH  DX
INC  CX
OR  AX,AX
JNE  @REPEAT1
MOV  AH,2
@PRINT_LOOP:
POP  DX
OR  DL,30H
INT  21H
LOOP  @PRINT_LOOP
POP  DX
POP  CX
POP  BX
POP  AX

RET
OUTDEC  ENDP
end main
