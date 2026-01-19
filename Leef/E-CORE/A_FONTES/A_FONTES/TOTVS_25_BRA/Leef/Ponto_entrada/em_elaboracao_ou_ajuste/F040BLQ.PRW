//{IX} ================================================================================
//{IX} 000021 = User Function F040BLQ()
//{IX} ================================================================================
#include "Protheus.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE "TOTVS.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: F040BLQ.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 19/06/2020                                                          ##
// Objetivo..: Bloquear a exclusão de titulos enviados para a SpeedLeef            ##
//           :                                                                     ##
// ##################################################################################
User Function F040BLQ()
	Local aAlias   := GetArea()
	Local cTxtUser := ""
	Local lRet     := .T.
	if SE1->(FieldPos("E1_IDSPEED")) > 0  //testa se foi aplicado o Upstr e Criada as tabelas e campos
		If !INCLUI .And. !Empty(SE1->E1_IDSPEED)
			lRet     := .F.
			cTxtUser := "Título enviado para a Speed Leef. Não é possível realizar Exclusão/Alteração." + CRLF
			cTxtUser += "Situação: " + U_SPEEDSIT(Posicione("YA1", 2, SE1->E1_IDSPEED, "YA1_ITSSIT"))
			If !iSBlind(); MsgBox(cTxtUser, "Speed Leef", "ALERT")
			Else; Conout(FwNoAccent(cTxtUser))
			EndIf
		EndIf
	endif
	RestArea(aAlias)
Return lRet
