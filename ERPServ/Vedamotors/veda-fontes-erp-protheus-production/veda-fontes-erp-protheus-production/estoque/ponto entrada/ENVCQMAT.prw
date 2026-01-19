#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ENVCQMAT  ºAutor  ³Fabricio Cargnin    º Data ³  25/01/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE para não enviar para o CQ NFs de complemento quando a NF º±±
±±º          ³original já estiver liberada pela qualidade.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ENVCQMAT
**********************
Local lRet
Local lSaldo98:=.T.
Local cQuery
Local aSave:=SB1->(GetArea())
Local aSaveB2:=SB2->(GetArea())

If SD1->D1_TES $ ("/150/480/")  /// Transferencias entre filiais não envia para CQ
	lRet := .F.
ElseIf lRet .and. SD1->D1_QUANT==0 /// NF de Frete, complementos ou despesa de importação
	
	If SD1->D1_LOCAL==Padr(GetMV("MV_CQ"),TamSX3("D1_LOCAL")[1])
		
		cQuery:=" SELECT SUM(CONTADOR) CONTADOR FROM (SELECT COUNT(*) CONTADOR FROM "
		cQuery+=RetSqlTab("SF8")+","+RetSqlTab("SD7")+","+RetSqlTab("SD1")
		cQuery+=" WHERE "
		cQuery+=" F8_FILIAL='"+xFilial("SF8")+"' AND F8_NFDIFRE='"+SD1->D1_DOC+"' AND F8_SEDIFRE='"+SD1->D1_SERIE+"'  AND F8_TRANSP='"+SD1->D1_FORNECE+"' AND F8_LOJTRAN='"+SD1->D1_LOJA+"' AND "
		cQuery+=" D1_FILIAL='"+xFilial("SD1")+"' AND D1_DOC=F8_NFORIG AND D1_SERIE=F8_SERORIG AND D1_FORNECE=F8_FORNECE AND D1_LOJA=F8_LOJA AND   "
		cQuery+=" D7_FILIAL='"+xFilial("SD7")+"' AND D7_NUMERO=D1_NUMCQ AND D7_LIBERA<>'S'  AND D7_PRODUTO=D1_COD AND  "
		cQuery+=RetSqlDel("SF8")+" AND "
		cQuery+=RetSqlDel("SD7")+" AND "
		cQuery+=RetSqlDel("SD1")
		
		cQuery+=" UNION ALL "
		
		cQuery+=" SELECT COUNT(*) CONTADOR FROM "       /// NF de importação lançada pelo EIC não gera registro na SF8 antes de classificar.
		cQuery+=RetSqlTab("SD1")+","+RetSqlTab("SD7")
		cQuery+=" WHERE "
		cQuery+=" D1_FILIAL='"+xFilial("SD1")+"' AND D1_DOC='"+SD1->D1_NFORI+"' AND D1_SERIE='"+SD1->D1_SERIORI+"' AND D1_ITEM='"+SD1->D1_ITEMORI+"'  AND   "    ///
		cQuery+=" D7_FILIAL='"+xFilial("SD7")+"' AND D7_NUMERO=D1_NUMCQ AND D7_LIBERA<>'S' AND D7_PRODUTO=D1_COD AND  "
		cQuery+=RetSqlDel("SD7")+" AND "
		cQuery+=RetSqlDel("SD1")
		cQuery+=" ) AS TAB "
		
		
		If Select("QSD1") <> 0
			QSD1->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QSD1",.T.,.F.)
		
		SB2->(DBSetOrder(1))
		If SB2->(DBSeek(xFilial("SB2")+SD1->D1_COD+Padr(GetMV("MV_CQ"),TamSX3("B2_LOCAL")[1])))
			If SB2->B2_QATU==0
				lSaldo98:=.F.
			Endif
		Endif
		
		If QSD1->CONTADOR==0 .or. !lSaldo98   /// Produto da NF orifinal não está mais bloqueado na qualidade  ou saldo do armazém 98 está zerado
			lRet:=.f.
			SB1->(DBSetOrder(1))
			SB1->(DBSeek(xFilial("SB1")+SD1->D1_COD))
			Reclock("SD1",.F.)
			SD1->D1_LOCAL:=SB1->B1_LOCPAD
			SD1->(MSUnlock())
			RestArea(aSave)
		Endif
		
		RestArea(aSaveB2)
	Endif
Endif

Return lRet  /// Retorno NIL define que segue a regra do sistema
