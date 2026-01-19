#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
* Funcao			: PEMONSD1 
* Autor				: Marcos Bortoluci
* Data				: 04/11/2021
* Descrição			: Ajustes em campos personalizados na Ambipar para lançamento da nota fiscal pela NFLegal
* Observacoes		: Implantação NFLegal na Ambipar
*/
User Function PEMONSD1(aParam,aItens, oB2NFe)
	//Local cFornec 	:= aParam[01]
	//Local cLojaFo 	:= aParam[02]
	//Local cTipoNF 	:= aParam[03]
	Local nI 	  	:= 0

	//local nPosFldIt	:= 0

	local nPosPC	:= 0
	local nPosItPc	:= 0
	local nPosProd	:= 0

	local cPedido	:= ""
	local cItemPC	:= ""
	local cCodProd	:= ""

	//local nPosVlIt	:= 2
	//local nPosItXML	:= 0

	local cObsPC	:= "..."
	Local cB1_CONTA := ""
	//local cGrupoProd:= ""

	private oDetXML := oB2NFe:_NFePROC:_Nfe:_InfNfe:_Det

	if len(aItens) > 0
		//oDetXML		:= IIF( TYPE("oDetXML") == "A",oDetXML ,{oDetXML})

		For nI := 1 To Len(aItens)
			nPosProd	:= aScan(aItens[1], {|aCampo| aCampo[01] == "D1_COD" })
			nPosPC		:= aScan(aItens[1], {|aCampo| aCampo[01] == "D1_PEDIDO"	})
			nPosItPc	:= aScan(aItens[1], {|aCampo| aCampo[01] == "D1_ITEMPC" })

			cB1_CONTA := CriaVar("B1_CONTA",.F.)

			if nPosProd <> 0
				cCodProd := aItens[nI][nPosProd][02]

				SB1-> (dbSetOrder(1))
				if SB1-> (dbSeek(xFilial("SB1") + cCodProd))
					aAdd(aItens[nI], { "D1_ZZGRUPO"	, SB1->B1_ZZGRUCT	, Nil }) // Gatilho 015
					aAdd(aItens[nI], { "D1_ZZDESCP"	, SB1->B1_DESC		, Nil }) // Gatilho 017
					aAdd(aItens[nI], { "D1_CODISS"	, SB1->B1_CODISS	, Nil }) // Gatilho 020
					aAdd(aItens[nI], { "D1_ZNCM"	, SB1->B1_POSIPI	, Nil }) // Gatilho 021
					cB1_CONTA := SB1->B1_CONTA
				endIf
			endIf

			if nPosPC <> 0 .AND. nPosItPc <> 0
				cPedido := aItens[nI][nPosPC][02]
				cItemPC := aItens[nI][nPosItPc][02]

				SC7->(dbSetOrder(1)) //Pedido+Item+Sequencia
				If SC7->(dbSeek(xFilial("SC7")+ Padr(AllTrim(cPedido),TamSX3("C7_NUM")[1]) + Padr(AllTrim(cItemPC),TamSX3("D1_ITEMPC")[1]) ))
					cObsPC		:= SC7->C7_OBS

					AADD(aItens[nI],{"D1_CC"		, SC7->C7_CC  		, Nil})
					AADD(aItens[nI],{"D1_CONTA"		, IIF(!Empty(SC7->C7_CONTA),SC7->C7_CONTA,cB1_CONTA)  	, Nil})
					AADD(aItens[nI],{"D1_ITEMCTA"	, SC7->C7_ITEMCTA	, Nil})
					AADD(aItens[nI],{"D1_CLVL"		, SC7->C7_CLVL  	, Nil})
				endIf
			endIf

			aAdd(aItens[nI], { "D1_ZZOBS"	, cObsPC		, Nil }) // Gatilho 011
		Next nI
	endIf

	freeObj(oDetXML)
	oDetXML := Nil
Return(aItens)
