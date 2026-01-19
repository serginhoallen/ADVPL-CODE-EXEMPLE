//Bibliotecas
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE 'TOPCONN.CH'
#include 'totvs.ch'
#include "TBICONN.CH"
//Ajusta Ind. Rural



User Function GPE_002()
	Local bRet  := .F.

	Processa({|| bRet:= fCMU()}, "Aguarde...")

	If bRet
		Alert("AJUSTE CONCLUIDO COM SUCESSO", "Ind. Rural")
	Else
		Alert("ERRO NA EXECUÇÃO DA ROTINA ENTRE EM CONTATO COM O SETOR DE TI", "Ind. Rural")
	EndIf




Return nil

Static  Function fCMU()
	Local aArea  := GetArea()
	Local nAtual := 0
	Local nTotal := 0
	Local bRet  := .F.
	Local aCMU:={}
	Local nX:=0
	Local cQuery:=""


	cQuery +=  "SELECT R_E_C_N_O_ FROM CMU010 WHERE CMU_INDCP<>'1'
	cQuery := ChangeQuery(cQuery)
	TcQuery cQuery New Alias "QRY"

	Count To nTotal
	ProcRegua(nTotal)
	QRY->(DbGoTop())
	While !QRY->( EOF() )
		AADD( aCMU, {"UPDATE CMU010 SET CMU_INDCP='1' WHERE R_E_C_N_O_=" + cValToChar(QRY->R_E_C_N_O_)})
		//Incrementa a mensagem na régua

		QRY->( dbSkip() )
	EndDo
	QRY->(DbCloseArea())

	For nX=1 to len(aCMU)

		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		bRet:= U_fUTC_UPD(aCMU[nX,1])

		If bRet

			bRet  := .T.
		Else
			bRet  := .F.
			Alert("ERRO NA EXECUÇÃO DA ROTINA ENTRE EM CONTATO COM O SETOR DE TI" + "R_E_C_N_O_ " + aCMU[nX,1] , "Ind. Rural")
		EndIf


	Next nX
	If Count==0
			bRet  := .T.
	EndIf
	RestArea(aArea)
Return bRet
