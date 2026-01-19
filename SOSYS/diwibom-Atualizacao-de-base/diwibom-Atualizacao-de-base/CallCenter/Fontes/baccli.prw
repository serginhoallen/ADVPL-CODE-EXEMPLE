#include "rwmake.ch"

User Function baccli()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BacCLI   ³ Autor ³  Ricardinho           ³ Data ³ Out/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Justa Cadastro de Clientes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

If !File("\baca\sa1010.dbf")
	MsgInfo("Diretorio / Arquivo nao localizado"+CHR(13)+"Abandonando ...")
	Return(.f.)
Else
	
	HIni := TIME()
	
	use \baca\sa1010 new exclusive alias ARQ
	Index on ARQ->A1_COD to codarq.ntx
	
	DbSelectArea("ARQ")
	
EndIf

If MsgBox ("Atualiza cadastro de Clientes ?","A T E N C A O","YESNO")
	Processa( { ||CLIENT() } )
	HFim := TIME()
	PROCTIME := ElapTime(HIni,HFim)
	MsgStop(PROCTIME)
Else
DbSelectArea("ARQ")
DbCloseArea()
fErase("codarq.ntx") 
EndIf

*--------------------------------------------------------------------------------*
Static Function CLIENT()
*--------------------------------------------------------------------------------*
DbSelectArea("ARQ")
DbSetOrder(1)
DbGoTop()
Do While !Eof()
	//IncProc()
	_cCOD     := ARQ->A1_COD
	_cLOJA    := ARQ->A1_LOJA
	_cNOME    := ARQ->A1_NOME
	_cNREDUZ  := ARQ->A1_NREDUZ
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+_cCOD+_cLOJA)
	If Found()
		RecLock("SA1",.F.)
		Replace  A1_NREDUZ  WITH _cNREDUZ
	Else
		msgalert("Não achei")		
	EndIf
	MsUnlock()
	DbSelectArea("ARQ")
	DbSkip()
EndDo

DbSelectArea("ARQ")
DbCloseArea()
fErase("codarq.ntx")                  

Return(.T.)

