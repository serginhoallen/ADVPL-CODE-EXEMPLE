#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TM850CPO  ºAutor  ³ Experfite          º Data ³  24/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para complementar gravação da fatura do   º±±
±±º          ³ TMS                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//Serve para atualizar a TX Moeda do Titulo da Fatura e Informar o Centro de Custo

User Function TM850CPO()  

	Local nTxMoeda := 0
	Local cFilSE1  := SE1->E1_FILIAL
	Local cPrefixo := SE1->E1_PREFIXO
	Local cNum     := SE1->E1_NUM
	Local cCliente := SE1->E1_CLIENTE
	Local cLoja    := SE1->E1_LOJA
	Local aAreaSE1 := SE1->(GetArea())
	Local lTemSA7  := .F.
	Local cCliGen  := ''
	Local cCusto   := ''
	Local cCodPro  := ''

	DT6->(dbSetOrder(10))
	SD2->(dbSetOrder(03))
	SE1->(dbSetOrder(02))     
	SE1->(dbSeek(cSeekSE1 := cFilSE1+cCliente+cLoja+cPrefixo+cNum))
	While SE1->(!Eof()) .And. SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) == cSeekSE1

		//Verifica o Centro de Custo a ser gravado na SE1 por causa do Rel. Ctrl. Cobrança
		If Empty(cCusto)
			//Busca o Documento de Transporte
			If DT6->(dbSeek(xFilial('DT6')+cCliente+cLoja+cPrefixo+cNum))
				//Verifica o Produto usado para Faturar
				cCodPro := Posicione('SD2',3,cFilSE1+DT6->(DT6_DOC+DT6_SERIE)+cCliente+cLoja,'D2_COD')
				//Verifica se tem relação Cliente vs Produto
				SA7->(dbSetOrder(1))
				If SA7->(dbSeek(xFilial('SA7')+cCliente+cLoja+cCodPro))
					lTemSA7 := .T.
				Else
					//Verifica a relação Cliente vs Produto do Cliente Genérico
					cCliGen  := AllTrim(SuperGetMv('MV_CLIGEN',,''))
					If !Empty(cCliGen) 
						lTemSA7 := SA7->(dbSeek(xFilial('SA7')+cCliGen+cCodPro))
					EndIf
				EndIf
				If lTemSA7					
					cCusto := SA7->A7_XCC
				EndIf
			EndIf
		EndIf

		//verifica a taxa da moeda	
		nTxMoeda := RecMoeda(dDataBase,SE1->E1_MOEDA)

		If SE1->E1_MOEDA <> 1 .And. U_TxMoed850(SE1->E1_NUM)	> 0
			nTxMoeda := U_TxMoed850(SE1->E1_NUM)
		EndIf

		//Grava valores no Título
		RecLock('SE1',.F.)
		SE1->E1_TXMOEDA := nTxMoeda
		SE1->E1_CCD     := cCusto
		MsUnLock()

		SE1->(dbSkip())
	EndDo

	RestArea(aAreaSE1)	

Return NIL