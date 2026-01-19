#include "rwmake.ch"     
#include "topconn.ch"

User Function GP180TRA()

Local oGet0
Local oGet1
Local oGet2
Local oGet3    
__aAlias  		:= GetArea()
_NewData_ 	:= CTOD("  /  /    ")
oDlg 	  			:= NIL
cMsgNoYes 	:= "Deseja incluir Data Real da Transferencia ?"

If MsgNoYes( OemToAnsi( cMsgNoYes )  , "" )
  	@ 132,040 To 300,415 Dialog odlg Title OemToAnsi("Data Real da Transferencia")
	@ 020,025 Say OemToAnsi("Data Real.:")   Size 60,110 Object oGet0 
	@ 020,100 Get _NewData_ Picture "99/99/9999" Valid(!Empty(_NewData_))  Size 70,20  Object oGet1 
	@ 070,074 BmpButton Type 01 Action fGrvNew_(_NewData_)
	@ 070,113 BmpButton Type 02 Action Close(odlg)
ACTIVATE DIALOG oDlg CENTERED
Else  
	Return
EndIf

RestArea(__aAlias)
Return          

Static Function fGrvNew_()
         
	SRE->RE_XDTREAL := _NewData_
	Close(oDlg)
	
Return


