#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} VldBlqWMS
Valida se há bloqueios WMS para avançar na manutenção do Pedido de venda (MATA410).
@type function
@version 1
@author tevez
@since 09/09/2020
@param cPedido, character, param_description
@param cItem, character, param_description
@return return_type, Valor lógico, true pode avançar ou false bloqueia a alteração.
@calls validação de campos e ponto de entrada M410LDEL
/*/
User Function VldBlqWMS(cPedido,cItem)

//Return .t. 

	// Variável Lógica
	Local   lRet        := .t.
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados

		
	if  ALTERA .And. !INCLUI .and. FwIsInCallStack("MATA410")
		//conout("CHAMADA DE ROTINA VLDBLQWMS: " +procname(11))
		cQry := ""
		cQry += "SELECT C9_PEDIDO, C9_ITEM, C9_PRODUTO, C9_BLWMS "
		cQry += "  FROM " + RetSqlName("SC9") + " C9, " + RetSqlName("SB1") + " B1, " + RetSqlName("SC5") + " C5"
		cQry += " WHERE B1.D_E_L_E_T_ <> '*' "
		cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
		cQry += "   AND B1_COD = C9_PRODUTO "
		cQry += "   AND C5_FILIAL = '" + xFilial("SC5")+ "'"
		cQry += "   AND C5.D_E_L_E_T_ = ' ' "
		cQry += "   AND C5_NUM = C9_PEDIDO "
		cQry += "   AND B1_FILIAL = '" + xFilial("SB1") + "' "
		cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")
		cQry += "   AND C9.D_E_L_E_T_ <> '*' "
		cQry += "   AND C9_BLCRED = '  ' "
		cQry += "   AND C9_BLEST <> '10' "
		//cQry += "   AND C9_ORDSEP <> ' ' "
		cQry += "   AND C9_BLWMS = '03' "
		cQry += "   AND C9_NFISCAL = '"+Space(Len(SC5->C5_NOTA))+"' "
		cQry += "   AND C9_PEDIDO = '" + cPedido + "'"
		cQry += "   AND C9_ITEM = '" + cItem + "'"
		cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
		cQry += " GROUP BY C9_ORDSEP,C9_PEDIDO,C9_ITEM, C9_PRODUTO, C9_BLWMS "
		cQry += " ORDER BY C9_ORDSEP "

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRP",.T.,.T.)

		If !eof()
			lRet := .f.
			cMsgWar := "O item " + QRP->C9_ITEM + " do pedido "+ QRP->C9_PEDIDO + " estão em execução pelo WMS,"+;
				" Portanto será necessário cancelar a execução para viabilizar a alteração do item."
			MsgAlert(cMsgWar,"Bloqueio WMS")
		Endif

		QRP->(DBCloseArea())
	endif

Return lRet

