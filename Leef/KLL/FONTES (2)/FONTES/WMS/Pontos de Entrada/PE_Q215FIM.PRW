#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"

User Function Q215FIM()

	Local cProd  := PARAMIXB[1]
	LOCAL cRevpr := PARAMIXB[2]
	LOCAL cForn  := PARAMIXB[3]
	LOCAL cLjFor := PARAMIXB[4]
	LOCAL dDtEnt := PARAMIXB[5]
	LOCAL cLote  := PARAMIXB[6]
	LOCAL cNtfis := PARAMIXB[7]
	LOCAL cSerNF := PARAMIXB[8]
	LOCAL cItNF  := PARAMIXB[9]
	LOCAL cTpNF  := PARAMIXB[10]
	LOCAL cOpc   := PARAMIXB[11]
	Local cQuery := ""
	Local cAlias := ""
	Local nPosDCF := 0

	If !Empty(aResultados[nFldLabGer,1,nPosLauGer]) .And. cOpc == 3 //Somente quando o Laudo Final for informado

		cAlias := GetNextAlias()

		// Procura o DCF gerado para o endereçamento
		cQuery := "SELECT R_E_C_N_O_ FROM "+ RetSqlName("DCF")
		cQuery += " WHERE D_E_L_E_T_ = ' ' AND DCF_FILIAL = '"+ xFilial("DCF") +"'"
		cQuery += " AND DCF_STSERV = '1' AND DCF_DOCTO = '"+ SD7->D7_NUMERO +"'"
		cQuery += " AND DCF_LOTECT = '"+ cLote +"' AND ROWNUM = 1"

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAlias, .F., .T. )
		nPosDCF :=  (cAlias)->R_E_C_N_O_
		(cAlias)->( dbCloseArea() )

		If nPosDCF > 0
			// Disparo automático da tarefa
			dbSelectArea("DCF")
			dbGoto( nPosDCF )
			RecLock("DCF",.F.)
				DCF->DCF_ENDER := "ENTRADAALMOX"
			DCF->( MsUnLock() )
			U_DISPSRV( .f., nPosDCF )
		EndIf

	EndIf

Return( .T. )