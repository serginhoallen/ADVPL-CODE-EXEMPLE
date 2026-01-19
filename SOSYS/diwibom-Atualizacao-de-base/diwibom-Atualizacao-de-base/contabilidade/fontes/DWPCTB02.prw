#include 'protheus.ch'
#include 'rwmake.ch'
#include 'totvs.ch'
#include "tbiconn.ch"

user function DWPCTB02()

	Local cAliasTMP	:= GetNextAlias()
	Local cQuery 	:= ""
	
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" tables "CT2"
	
	cQuery := " SELECT CT2_FILIAL, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_DATA, CT2_DEBITO, CT2_CREDIT, SUM(CT2_VALOR) CT2_VALOR "  
	cQuery += " FROM " + RetSQLTab("CT2") 
	cQuery += " WHERE D_E_L_E_T_ = '' "
	cQuery += "   AND CT2_FILIAL = '00' "
	cQuery += "   AND CT2_DATA BETWEEN '20180101' AND '20181231' "
	cQuery += "   AND CT2_TPSALD = 'C' "
	cQuery += "   AND CT2_VALOR > 0 "
	cQuery += " GROUP BY CT2_FILIAL, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_DATA, CT2_DEBITO, CT2_CREDIT "
	cQuery += " ORDER BY CT2_FILIAL, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_DATA "

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )
	While ! (cAliasTMP)->(Eof())
		DbSelectArea("CTC")
		If Reclock("CTC", .T.)
			CTC->CTC_FILIAL := (cAliasTMP)->CT2_FILIAL
			CTC->CTC_LOTE	:= (cAliasTMP)->CT2_LOTE
			CTC->CTC_SBLOTE	:= (cAliasTMP)->CT2_SBLOTE
			CTC->CTC_DOC	:= (cAliasTMP)->CT2_DOC
			CTC->CTC_DATA	:= SToD((cAliasTMP)->CT2_DATA)
			If !Empty((cAliasTMP)->CT2_DEBITO) .and. !Empty((cAliasTMP)->CT2_CREDIT)
				CTC->CTC_CREDIT	:= (cAliasTMP)->CT2_VALOR
				CTC->CTC_DEBITO	:= (cAliasTMP)->CT2_VALOR
				CTC->CTC_DIG	:= (cAliasTMP)->CT2_VALOR
			ElseIf !Empty((cAliasTMP)->CT2_DEBITO) .and. Empty((cAliasTMP)->CT2_CREDIT)
				CTC->CTC_CREDIT := 0
				CTC->CTC_DEBITO	:= (cAliasTMP)->CT2_VALOR
				CTC->CTC_DIG	:= (cAliasTMP)->CT2_VALOR
			ElseIf Empty((cAliasTMP)->CT2_DEBITO) .and. !Empty((cAliasTMP)->CT2_CREDIT)
				CTC->CTC_CREDIT	:= (cAliasTMP)->CT2_VALOR
				CTC->CTC_DEBITO	:= 0
				CTC->CTC_DIG	:= (cAliasTMP)->CT2_VALOR
			EndIf
			CTC->CTC_MOEDA	:= "01"
			CTC->CTC_TPSALD	:= "C"
			CTC->CTC_STATUS	:= "1"
			MsUnlock()
		EndIf
		(cAliasTMP)->(DbSkip())
	End	
	
	RESET ENVIRONMENT
return