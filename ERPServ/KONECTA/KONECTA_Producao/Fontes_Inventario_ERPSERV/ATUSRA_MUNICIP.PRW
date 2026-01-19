#include "rwmake.ch"     
User Function AtuSra_Municip()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSra    ºAutor  ³Microsiga           º Data ³  10-01-08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o campo complemento da funcao na tabela SRA        º±±
±±º          ³O uso deste programa sera temporario                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


@ 0,0   TO 160,330 DIALOG oDlg1 TITLE "Update Sra"
@ 05,5  TO 050,160  
@ 15,15 SAY "Este programa ira atualizar o campo Municipio" // Size 105,13
@ 30,15 SAY "do funcionario na tabela Sra.   "  Size 105,13
* 070,020 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.t.)
@ 065,060 BMPBUTTON TYPE 1 ACTION ztabprod()
@ 065,095 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED                                
Return


STATIC FUNCTION ztabprod()           

Processa({|| ztab()})
Close(oDlg1)
Return
                                                        
Static Function ztab()

DbSelectArea("SRA")
n := reccount()
Procregua(n)   
DbGotop()      
while !eof()  
 	IncProc("Atualizando matricula: " + SRA->RA_mat)
   	_cfuncao := SRA->RA_XMUNICI
   	DbSelectArea("SX5")
   	DbSetOrder(1)
	DbSeek(xfilial()+ "75" +_cfuncao)
   	DbSelectArea("SRA")
   	RecLock("SRA",.F.)
   	If !Empty(SRA->RA_XMUNICI)
   	SRA->RA_MUNICIP := SX5->X5_DESCRI
   	Else
   	SRA->RA_MUNICIP := SRA->RA_MUNICIP
	EndIf
	MsUnlock()          
   	DbSkip()
	Enddo
Return   
