#INCLUDE "PROTHEUS.CH"
#include 'topconn.ch'

/*
* Funcao			: MT140TOK
* Autor				: DANIEL TORNISIELO - B2FINANCE
* Data				: 01/11/2016
* Descrição			: Localização: Function MA140Tudok() - Responsável por validar todos os itens do pré-documento
					  Finalidade..: Este ponto é executado após verificar se existem itens a serem gravados e tem como objetivo validar todos os itens do pré-documento Eventos
* Observacoes		:
* Atualização 2024.08.15. Anderson Fernandes #117780 - Transferencia entre filiais 
*/
User Function MT140TOK
	Local 	lRetorno 	:= 	PARAMIXB[1]
	Local 	lRet		:=	.T.
	Local	cRet		:=	""
	Local 	nI			:= 	0
	Local 	aArea1 		:= 	SD1->(GetArea())
	Local 	nMaxDayEM	:=	SuperGetMV("ZZ_MAXDEM",,25) // Dia limite para Emissao de NF
	Local 	nMaxDayPN	:=	SuperGetMV("ZZ_MAXDPN",,27) // Dia limite para Pre Nota
	Local 	lChkDtEntr	:=	SuperGetMV("ZZ_DTENTPC",,.F.) // Dia limite para Pre Nota
	Local 	dDataReal	:=	Date()

	If ALLTRIM(FUNNAME()) != 'MLXMLEAL'
		DbSelectArea("SD1")
		If FieldPos("D1_ZZGRUPO") > 0

			If lRetorno
				For nI := 1 To Len(aCols)
					If !GdDeleted(nI)
						//Rotina de transf entre filiais - faturamento
						If funname() == "MATA310"  .and. Empty(AllTrim(GdFieldGet("D1_ZZGRUPO",nI)))
							nPosZZGRP := GdFieldPos("D1_ZZGRUPO" , aHeader)
							If nPosZZGRP > 0
								Acols[nPosZZGRP][nI] := SB1->B1_GRUPO
							EndIf
						EndIf
						lRet := U_fValGru(GdFieldGet("D1_ZZGRUPO",nI),GdFieldGet("D1_COD",nI))
						If !lRet
							Alert("Produto " + AllTrim(GdFieldGet("D1_COD",nI)) + " não pertence ao Grupo " + AllTrim(GdFieldGet("D1_ZZGRUPO",nI)) + ".")
							Return(lRet)
						EndIf
					EndIf
				Next nI
			EndIf

		EndIf

		For nI := 1 to len(aCols)
			If !GdDeleted(nI)
				lRet := U_fValUnit(GdFieldGet("D1_PEDIDO",nI),GdFieldGet("D1_ITEMPC",nI),GdFieldGet("D1_VUNIT",nI))
				if !lRet
					Alert("Linha " + AllTrim(STR(nI)) + " com valor unitário maior que o pedido de compra. [MT140TOK]")
					Return(lRet)
				endif
			endif
		next nI

		If ! U_AMBVLDGP("000087") // Quem não for do Grupo que permite lançar fora dos prazos...
			//Validar Emissão NF
		/*	If Day(dDEmissao) > nMaxDayEM
				lRet := .F.
				Alert("Não é permitido incluir Pre-Nota Fiscal com emissão superior ao dia " + Str(nMaxDayEM) + " ! [MT140TOK]")
			EndIf*/

			//Valida datas para lançamento da Pré-Nota
		/*	If ( AnoMes(dDatabase) == AnoMes(dDataReal) ) .and. Day(dDataReal) > nMaxDayPN
				lRet := .F.
				Alert("Não é permitido incluir Pre-Nota Fiscal nesta database! [MT140TOK]")
			ElseIf  ( AnoMes(dDEmissao) < AnoMes(dDataReal) )
				lRet := .F.
				Alert("Não é permitido incluir Pre-Nota Fiscal, período encerrado! [MT140TOK]")
			EndIf*/

			// Valida data de entrega contra data de emissão da nota fiscal.
			/*if lChkDtEntr
				For nI := 1 to len(aCols)
					cRet := U_fDtEntrega(GdFieldGet("D1_PEDIDO",nI),GdFieldGet("D1_ITEMPC",nI))
					if AllTrim(cRet) != ""
						lRet := .F.
						Alert("Linha " + AllTrim(STR(nI)) + " com data de entrega (" + cRet + ") maior que a emissão da nota fiscal. [MT140TOK]")
						Return(lRet)
					endif
				next nI
			endif*/
		EndIf
	EndIf
	/*
	If lRet
		If AllTrim(CESPECIE) == "SPED"
			lRet := FieldsAd()
		EndIf
	EndIf
	 */
			RestArea(aArea1)
			Return lRet

			***************************************************************
//+-------------------------------------------
//|Função: fValGru - Valida se o produto pertence ao grupo selecionado
//+-------------------------------------------
User Function fValGru(cGrupo,cProduto)
	Local cAliasSB1 := GetNextAlias()
	Local lRet := .F.
	

	If funname() == "MATA310" //ADICIONADO ACT TOTVS SÉRGIO
		cGrupo   := Alltrim(SB1->B1_ZZGRUCT)
		cProduto := Alltrim(SB1->B1_COD)
	EndIf

	BeginSQL Alias cAliasSB1
		SELECT
			B1_COD
		FROM
			%TABLE:SB1% SB1
		WHERE
	  		SB1.%notdel% AND
	  		SB1.B1_FILIAL = %xFilial:SB1% AND
	  		SB1.B1_ZZGRUCT = %Exp:cGrupo% AND
	  		SB1.B1_COD = %Exp:cProduto%
	EndSQL

	(cAliasSB1)->(DbGoTop())
	While (cAliasSB1)->(!Eof())

		lRet := .T.

		(cAliasSB1)->(dbSkip())
	EndDo
	(cAliasSB1)->(dbCloseArea())
RETURN(lRet)

	***************************************************************
//+-------------------------------------------
//|Função: FieldsAd - Campos Adicionais
//+-------------------------------------------
STATIC FUNCTION FieldsAd()
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oSay2     := NIL
	Local oTGet2    := NIL
	Local oDlgAdi   := NIL
	Local oTButton1 := NIL
	Local oFont		 := NIL
	Local cChamado  := Space(TamSX3("F1_ZZCHAMA")[1])
	Local cChave 	 := Space(TamSX3("F1_CHVNFE")[1])
	Local nOp		 := 0
	Local lRet		 := .F.

	Define Dialog oDlgAdi Title "Informações Adicionais" From 000,000 To 120,405 Pixel
	oSay1		:= 	TSay():Create(oDlgAdi,{ || "Número do Chamado :" },08,05,,oFont,,,,.t.,Nil,)
	oTGet1 	:= 	TGet():New(05,60,bSetGet(cChamado),oDlgAdi,115,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)

	oSay2		:= 	TSay():Create(oDlgAdi,{ || "Chave da NF-e :" },28,05,,oFont,,,,.t.,Nil,)
	oTGet2 	:= 	TGet():New(25,60,bSetGet(cChave),oDlgAdi,140,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)

	oTButton1	:= 	TButton():New(45,158,"Ok",oDlgAdi,{ || nOp := 1 , iif(Empty(cChamado) .Or. (Empty(cChave) .Or. Len(AllTrim(cChave)) < TamSX3("F1_CHVNFE")[1]),nOp:=0,oDlgAdi:End()) },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgAdi Centered

	If nOp == 1
		Reclock("SF1",.F.)
		SF1->F1_ZZCHAMA := cChamado
		SF1->F1_CHVNFE  := cChave
		MsUnLock("SF1")

		lRet := .T.
	EndIf

RETURN(lRet)
	***************************************************************
//+-------------------------------------------
//|Função: fValUnit - Valida se o valor unit da nf é menor que o do PC
//+-------------------------------------------
User Function fValUnit(cPedido, cItemPC, nValorUnit)
	Local cAliasSC7 := GetNextAlias()
	Local lRet := .F.

	BeginSQL Alias cAliasSC7
		SELECT
			C7_PRECO , C7_MOEDA
		FROM
			%TABLE:SC7% SC7
		WHERE
	  		SC7.%notdel% AND
	  		SC7.C7_FILIAL = %xFilial:SC7% AND
	  		SC7.C7_NUM = %Exp:cPedido% AND
	  		SC7.C7_ITEM = %Exp:cItemPC%
	EndSQL

	lRet := .T.

	(cAliasSC7)->(DbGoTop())
	While (cAliasSC7)->(!Eof())
		if nValorUnit > (cAliasSC7)->C7_PRECO .and. (cAliasSC7)->C7_MOEDA == 1
			lRet := .F.
		endif
		(cAliasSC7)->(dbSkip())
	EndDo
	(cAliasSC7)->(dbCloseArea())
RETURN(lRet)

	***************************************************************
//+-------------------------------------------
//|Função: fDtEntrega - Valida se a data de entrega do pedido é maior que a data de emissao da nf
//+-------------------------------------------
User Function fDtEntrega(cPedido, cItemPC)
	Local cAliasSC7 := GetNextAlias()
	Local lRet := ""

	BeginSQL Alias cAliasSC7
		SELECT
			C7_DATPRF
		FROM
			%TABLE:SC7% SC7
		WHERE
	  		SC7.%notdel% AND
	  		SC7.C7_FILIAL = %xFilial:SC7% AND
	  		SC7.C7_NUM = %Exp:cPedido% AND
	  		SC7.C7_ITEM = %Exp:cItemPC%
	EndSQL

	lRet := .T.

	(cAliasSC7)->(DbGoTop())
	While (cAliasSC7)->(!Eof())
		if dDEmissao < stod((cAliasSC7)->C7_DATPRF)
			lRet := dtoc(stod((cAliasSC7)->C7_DATPRF))
		endif
		(cAliasSC7)->(dbSkip())
	EndDo
	(cAliasSC7)->(dbCloseArea())
RETURN(lRet)
	***************************************************************
