#INCLUDE "Protheus.ch"
#include "RwMake.Ch"

User Function CPEIMP02()

Private oLeArq

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de processamento.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 200,1 TO 380,380 DIALOG oLeArq TITLE OemToAnsi("importação de Arquivos")

	@ 02,10 TO 080,190
	@ 10,018 Say " Este programa ira ler o conteudo de um arquivo, conforme"
	@ 18,018 Say " os parametros definidos pelo usuario, com os registros do arquivo"
	@ 26,018 Say "                                                            "

	@ 70,128 BMPBUTTON TYPE 01 ACTION (OkLeArq(),oLeArq:End())
	@ 70,158 BMPBUTTON TYPE 02 ACTION oLeArq:End()

Activate Dialog oLeArq Centered

Return

/*/
/*/

Static Function OkLeArq

Processa({|| RunCont() },"Importando Dados...")

Return

/*/
/*/

Static Function RunCont

DbSelectArea("ZZ2")
DbSetOrder(1)

Count To nTotReg
DbGoTop()

ProcRegua((nTotReg))

ErrorLog := ""

Do While !Eof()
	IncProc()
	DbSelectArea("CV1")
	DbSetOrder(3)
	For x := 1 To 42
		If DbSeek(StrZero(x,2)+ZZ2->ZZ2_CONTA+Left(ZZ2->ZZ2_DATA,2))
			RecLock("CV1",.F.)
			CV1->CV1_VALOR := &("ZZ2->ZZ2_VLR"+StrZero(x+1,2))
			MsUnLock()
		Else
			ErrorLog += ZZ2->ZZ2_CONTA + " " + Left(ZZ2->ZZ2_DATA,2) + Chr(13) + Chr(10)
		EndIf
	Next
	DbSelectArea("ZZ2")
	DbSetOrder(1)
	DbSkip()
EndDo

If !Empty(ErrorLog)
	MemoWrit("Erro_Import.TXT",ErrorLog)
	Alert("Ocorreram Erros naImportação, "  + Chr(13) + Chr(10) + "Consulte 'Erro_Import.TXT' no \System")
EndIf

Return .T.
