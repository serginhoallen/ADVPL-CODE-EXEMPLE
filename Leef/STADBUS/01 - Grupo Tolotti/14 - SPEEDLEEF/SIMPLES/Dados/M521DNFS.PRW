#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'

/* 
	PE executado no final da exclusão de uma NF
*/

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: M521DNFS.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 13/01/2020                                                          ##
// Objetivo..: Deletar/Cancelar uma NF enviada para o Speed Leef                   ##
//           :                                                                     ##
// ##################################################################################

User function M521DNFS()
	Local aAlias    := GetArea()
	Local cFunCham  := AllTrim(Upper(ProcName(2)))
	Local cSeek		:= ""
	Local cNumDoc   := ""
	Local cIdSpeed  := ""
	
	If Alias() != "SF2"
	   Return
	EndIf

	If cFunCham != "MADELNFS"
	   Return
	EndIf
	dbSelectArea("YA1")
	dbSetOrder(1)
	cSeek := xFilial("YA1")
	cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
	cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
	cSeek += PadR( " "            , TamSX3("E1_PARCELA")[01])
	cSeek += "NF"
	If DbSeek(cSeek) 
		cNumDoc  := YA1->YA1_NRDOC
		cIdSpeed := YA1->YA1_SPEED

		If U_SPEEDBAI(cNumDoc, cIdSpeed)
			// ## Título Excluído
		EndIf
	EndIf
	RestArea(aAlias)

Return
