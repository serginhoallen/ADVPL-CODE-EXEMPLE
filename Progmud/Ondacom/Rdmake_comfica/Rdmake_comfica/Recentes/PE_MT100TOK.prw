#include "Protheus.ch"
#Include "TopConn.ch"

/*/MT100TOK
Ponto de Entrada para validação das informações da Nota de Entrada
Autor : Cleiton Costa - HDThink, a Solução que você precisa.
Since : 17/02/2025
Link  : https://tdn.totvs.com/pages/releaseview.action?pageId=6085400
/*/
User Function MT100TOK()

	///Variaveis da customização
	Local lRet     := .T.
	Local cQrySCH  := ""
	Local cCC      := SuperGetMV("ZZ_CCIMPOS",.F.,"9")
	Local nI       := 0
	Local nX       := 0
	Local nPosPed  := Ascan(aHeader,{|x| x[2] == "D1_PEDIDO "})
	Local nPosTes  := Ascan(aHeader,{|x| x[2] == "D1_TES    "})
	Local nTotal   := 0
	Local nTPisCof := 0
	Local nBasPis  := 0
	Local nValPis  := 0
	Local nBasCof  := 0
	Local nValCof  := 0
	Local lPIS     := .T.
	Local lCOFINS  := .T.

	//////////////////////////////////////
	/// Verifica se Nota Possui Rateio ///
	//////////////////////////////////////

	SCH->(DbSetOrder(1))
	if SCH->(DbSeek( xFilial("SCH") + PadR(aCols[1][nPosPed ],TamSx3("D1_PEDIDO" )[1])+;
			PadR(cA100FOR          ,TamSx3("D1_FORNECE")[1])+;
			PadR(cLOJA             ,TamSx3("D1_LOJA"   )[1])))

		/////////////////////////////////////////////////
		/// Calcula total dos Centros de Custo Rateio ///
		/////////////////////////////////////////////////

		///Se tabela aberta, Fecha tabela
		if Select("QRYSCH") > 0
			QRYSCH->(DbCloseArea())
		Endif

		cQrySCH := " SELECT CH_PEDIDO, CH_FORNECE, CH_LOJA, CH_CC, CH_XRATEIO "
		cQrySCH += " FROM "+RetSQLName("SCH")+" AS SCH "
		cQrySCH += " WHERE CH_FILIAL = '"+xFilial("SCH")+"' "
		cQrySCH += " AND CH_PEDIDO = '"+aCols[1][nPosPed]+"' "
		cQrySCH += " AND CH_FORNECE = '"+cA100FOR+"' "
		cQrySCH += " AND CH_LOJA = '"+cLOJA+"' "
		cQrySCH += " AND SCH.D_E_L_E_T_ = '' "
		cQrySCH := ChangeQuery(cQrySCH)

		TcQuery cQrySCH New Alias "QRYSCH"

		///Se Encontrar Centros de Custo
		While QRYSCH->(!EOF())
			nTPisCof += QRYSCH->CH_XRATEIO //<== Soma o valor do Rateio
			QRYSCH->(DbSkip())
		EndDo
		QRYSCH->(DbCloseArea())



		///////////////////////////////////////////////////////////////
		/// Calcula total somente dos Centros de Custo do Parametro ///
		///////////////////////////////////////////////////////////////

		///Se tabela aberta, Fecha tabela
		if Select("QRYSCH") > 0
			QRYSCH->(DbCloseArea())
		Endif

		cQrySCH := " SELECT CH_PEDIDO, CH_FORNECE, CH_LOJA, CH_CC, CH_XRATEIO "
		cQrySCH += " FROM "+RetSQLName("SCH")+" AS SCH "
		cQrySCH += " WHERE CH_FILIAL = '"+xFilial("SCH")+"' "
		cQrySCH += " AND CH_PEDIDO = '"+aCols[1][nPosPed]+"' "
		cQrySCH += " AND CH_FORNECE = '"+cA100FOR+"' "
		cQrySCH += " AND CH_LOJA = '"+cLOJA+"' "
		cQrySCH += " AND CH_CC LIKE '"+cCC+"%' "  //<== Onde o Centro de Custo começa com o valor do parâmetro
		cQrySCH += " AND SCH.D_E_L_E_T_ = '' "
		cQrySCH := ChangeQuery(cQrySCH)

		TcQuery cQrySCH New Alias "QRYSCH"

		///Se Encontrar Centros de Custo
		While QRYSCH->(!EOF())
			nTotal += QRYSCH->CH_XRATEIO //<== Soma o valor do Rateio
			QRYSCH->(DbSkip())
		EndDo
		QRYSCH->(DbCloseArea())



		//////////////////////////////////////////////////////////
		/// Calcula e Compara os Novos Valores de Pis e Cofins ///
		//////////////////////////////////////////////////////////

		For nI := 1 To Len(oFisRod:aArray)

			///Calcula os valores do PIS
			if ("PS2" $ oFisRod:aArray[nI][6])
				nBasPis := nTPisCof - nTotal
				nValPis := Round(((nBasPis/100)*oFisRod:aArray[nI][4]),2)

				///Compara com os valores Digitados
				if oFisRod:aArray[nI][3] <> nBasPis //<== Compara o Valor Base
					lPIS := .F.

				Elseif oFisRod:aArray[nI][5] <> nValPis //<== Compara o Valor do Imposto
					lPIS := .F.

				Endif
			Endif

			///Calcula os valores do COFINS
			if ("CF2" $ oFisRod:aArray[nI][6])
				nBasCof := nTPisCof - nTotal
				nValCof := Round(((nBasCof/100)*oFisRod:aArray[nI][4]),2)

				///Compara com os valores Digitados
				if oFisRod:aArray[nI][3] <> nBasCof //<== Compara o Valor Base
					lCOFINS := .F.

				Elseif oFisRod:aArray[nI][5] <> nValCof //<== Compara o Valor do Imposto
					lCOFINS := .F.

				Endif
			Endif
		Next nI

		///Se PIS e COFINS não conferem
		if !lPIS .And. !lCOFINS
			MsgAlert("Os valores de PIS e COFINS não conferem com o Rateio do Pedido de Compra."+;
				Chr(13)+Chr(10)+;
				Chr(13)+Chr(10)+;
				"Favor Preencher com os seguintes Valores:"                                    +Chr(13)+Chr(10)+;
				"Valor Base Pis:............." +AllTrim(Transform(nBasPis,"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor Imposto Pis:........."  +AllTrim(Transform(nValPis,"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor Base Cofins:........"   +AllTrim(Transform(nBasCof,"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor Imposto Cofins:...."    +AllTrim(Transform(nValCof,"@E 999,999,999.99"))+Chr(13)+Chr(10),;
				"Atenção")
			lRet := .F.

			///Se PIS não conferem
		Elseif !lPIS
			MsgAlert("Os valores de PIS não conferem com o Rateio do Pedido de Compra."+;
				Chr(13)+Chr(10)+;
				Chr(13)+Chr(10)+;
				"Favor Preencher com os seguintes Valores:"                             +Chr(13)+Chr(10)+;
				"Valor Base Pis:......."+AllTrim(Transform(nBasPis,"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor Imposto Pis:..." +AllTrim(Transform(nValPis,"@E 999,999,999.99"))+Chr(13)+Chr(10),;
				"Atenção")
			lRet := .F.

			///Se COFINS não conferem
		Elseif !lCOFINS
			MsgAlert("Os valores de COFINS não conferem com o Rateio do Pedido de Compra."+;
				Chr(13)+Chr(10)+;
				Chr(13)+Chr(10)+;
				"Favor Preencher com os seguintes Valores:"                                 +Chr(13)+Chr(10)+;
				"Valor Base Cofins:......." +AllTrim(Transform(nBasCof,"@E 999,999,999.99"))+Chr(13)+Chr(10)+;
				"Valor Imposto Cofins:..."  +AllTrim(Transform(nValCof,"@E 999,999,999.99"))+Chr(13)+Chr(10),;
				"Atenção")
			lRet := .F.
		Endif
	Endif

	If lRet

		// Valida Especie digitada e a TES pode ser utilizada //

		For nX := 1 to len(aCols)

			SF4->(DbSetOrder(1))
			if SF4->(DbSeek( xFilial("SF4") + PadR(aCols[nX][nPosTes],TamSx3("D1_TES" )[1])))

				If !Empty(Alltrim(SF4->F4_XESPEC))

					if Alltrim(SF4->F4_XESPEC) == Alltrim(CESPECIE)
						lRet := .T.
					Else
						lRet := .F.
						MsgAlert("A Espécie: "+Alltrim(CESPECIE)+" não pode ser utilizada para a TES selecionada: "+aCols[nX][nPosTes]+" "+;
							Chr(13)+Chr(10)+;
							Chr(13)+Chr(10)+;
							"Favor alterar a Espécie para: "+Alltrim(SF4->F4_XESPEC)+Chr(13)+Chr(10),;
							"Atenção")
					EndIf

				EndIf

			EndIf

		Next nX++

	EndIf

Return lRet
