#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "Topconn.ch"

//20181009 - Função chamada na validação de usuário dos campos C7_DOC e C7_SERIE
User Function DWPCOM06(cNF, cSerie)´

	Local cAliasSD1 := GetNextAlias()
	Local cAliasSC7 := GetNextAlias()
	lRet	:= .T.
	nPosDOC	:= aScan(aHeader, {|x| AllTrim(x[2])=="C7_DOC"})
	nPosSeri:= aScan(aHeader, {|x| AllTrim(x[2])=="C7_SERIE"})
	nPosDT	:= aScan(aHeader, {|x| AllTrim(x[2])=="C7_DTDOC"})
	
	If !Empty(cNF) .AND. Empty(cSerie)
		MsgAlert("É necessário preencher a série da NF","Aviso") //necessário True nessa validação para sair do campo C7_DOC e ir para o campo C7_SERIE
	EndIf	
	If !Empty(aCols[n,nPosDOC]) .AND. !Empty(M->C7_SERIE)
		cQry := " SELECT D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_PEDIDO "
		cQry += " FROM " + RetSQLTab("SD1") + " "
		cQry += " WHERE D_E_L_E_T_ = '' "
		cQry += "   AND D1_DOC = '" + aCols[n,nPosDOC] + "' "
		cQry += "   AND D1_FORNECE = '" + CA120FORN + "' "
		cQry += "   AND D1_LOJA = '" + CA120LOJ + "' "
	
		TCQuery cQry New Alias (cAliasSD1)
		If !(cAliasSD1)->(Eof())  .AND. SD1->D1_PEDIDO <> CA120NUM
			MsgAlert("Essa NF já está vinculada ao pedido: " + SD1->D1_PEDIDO,"Aviso")
			aCols[n,nPosDOC] := "              "
			M->C7_SERIE := "   "
			M->C7_DTDOC	:= CTOD("  /  /  ")
			lRet := .F. 
			GetDRefresh()			
		EndIf
		(cAliasSD1)->(DbCloseArea())
	
		cQry := " SELECT C7_NUM, C7_DOC, C7_SERIE, C7_DOC, C7_SERIE, C7_FORNECE"
		cQry += " FROM " + RetSQLTab("SC7") + " "
		cQry += " WHERE D_E_L_E_T_ = '' "
		cQry += "   AND C7_DOC = '" + aCols[n,nPosDOC] + "' "
		cQry += "   AND C7_FORNECE = '" + CA120FORN + "' "
	
		TCQuery cQry New Alias (cAliasSC7)
	
		If !(cAliasSC7)->(Eof()) 
			While !Eof() .AND. (cAliasSC7)->C7_DOC == aCols[n,nPosDOC]
				If (cAliasSC7)->C7_NUM <> CA120NUM .AND. (cAliasSC7)->C7_FORNECE == CA120FORN
					MsgAlert("Essa NF já está vinculada ao pedido: " + (cAliasSC7)->C7_NUM,"Aviso")
					aCols[n,nPosDOC] := "              "
					M->C7_SERIE := "   "
					M->C7_DTDOC	:= CTOD("  /  /  ")
					lRet := .F. 	
					GetDRefresh()			
				EndIf
				(cAliasSC7)->(DbSkip())
			End		
		EndIf
		(cAliasSC7)->(DbCloseArea())
	EndIf

Return lRet