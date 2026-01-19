#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"
User Function MTA261DOC( )
Local lRet := .T.
// 'Validações do Usuario
Return(lRet)

User Function S261DOC()
local oNewDialog
CDOCUMENTO:=GetSxENum("SD3","D3_DOC",1)  

 DEFINE MSDIALOG oNewDialog TITLE ' Documento e Data ' FROM 000, 000  TO 350, 600 COLORS 0, 16777215 PIXEL  
 @ 010,010 SAY "Documento : " OF oNewDialog PIXEL SIZE 070,009
 @ 010,070 MSGET CDOCUMENTO PICTURE PesqPict('SD3','D3_DOC')  OF oNewDialog PIXEL SIZE 80,009
 @ 020,010 SAY "Data : " OF oNewDialog PIXEL SIZE 070,009
 @ 020,070 MSGET DA261DATA PICTURE "@E 99/99/99"  OF oNewDialog PIXEL SIZE 80,009
 @ 160,010 BUTTON ' &Ok ' SIZE 35 ,15 ACTION  (oNewDialog:End()) Of oNewDialog PIXEL
 ACTIVATE MSDIALOG oNewDialog CENTERED
 
Return Nil


