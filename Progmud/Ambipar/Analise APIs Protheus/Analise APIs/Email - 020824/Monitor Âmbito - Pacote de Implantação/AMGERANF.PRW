#include 'totvs.ch'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMGERANF

Função para incluir NF a partir de Pedido de Venda.

@author    Joaquim Novaes Jr
@version   12
@since     13/05/2022
/*/
//------------------------------------------------------------------------------------------

User Function AMGERANF(cPedido,cPessoa,cCGC,aRetorno)

	Local aPvlNfs := {}
	Local aAreaSC5 := SC5->(GetArea())
	Local aAreaSC9 := SC9->(GetArea())
	Local aAreaSC6 := SC6->(GetArea())
	Local aAreaSE4 := SE4->(GetArea())
	Local aAreaSF4 := SF4->(GetArea())
	Local aAreaSB1 := SB1->(GetArea())
	Local aAreaSB2 := SB2->(GetArea())
	Local aAreaSX5 := SX5->(GetArea())
	Local aAreaSD2 := SD2->(GetArea())
	Local aAreaSF2 := SF2->(GetArea())
	Local cNota := ""
	Local cSerie := PadR(SuperGetMv("AM_SENFAUT",.F.,"1"),TamSx3("F2_SERIE")[1])
	Local cQuery := ""
	Local cAlias := GetNextAlias()

	cQuery := "SELECT *"
	cQuery += " FROM "+RetSqlName("SX5")+" SX5"
	cQuery += " WHERE"
	cQuery += " (X5_FILIAL = '"+xFilial("SX5")+"' OR X5_FILIAL = '"+cFilAnt+"') AND"
	cQuery += " X5_TABELA = '01' AND"
	cQuery += " X5_CHAVE = '"+cSerie+"' AND"
	cQuery += " SX5.D_E_L_E_T_ = ''"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If (cAlias)->(Eof())
		aRetorno[1] := .F.
		aRetorno[5] := "Série "+AllTrim(cSerie)+", parametrizada para criação de notas nesse CNPJ, não possui numeração definida no protheus...."
	EndIf

	(cAlias)->(dbCloseArea())

	If aRetorno[1]
		SC5->(dbSetOrder(1))
		SC6->(dbSetOrder(1))
		SC9->(dbSetOrder(1))
		SB1->(dbSetOrder(1))
		SB2->(dbSetOrder(1))
		SE4->(dbSetOrder(1))
		SF4->(dbSetOrder(1))
		SZE->(dbSetOrder(2))
		SD2->(dbSetOrder(3))

		SC5->(dbSeek(xFilial("SC5")+cPedido))
		SC9->(dbSeek(xFilial("SC9")+SC5->C5_NUM))
		While !SC9->(Eof()) .AND. SC9->(C9_FILIAL+C9_PEDIDO) == xFilial("SC9")+SC5->C5_NUM
			SC6->(dbSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM)))

			SE4->(MsSeek(xFilial("SE4")+SC5->C5_CONDPAG) )  //FILIAL+CONDICAO PAGTO

			SB1->(MsSeek(xFilial("SB1")+SC6->C6_PRODUTO))    //FILIAL+PRODUTO

			SB2->(MsSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL))) //FILIAL+PRODUTO+LOCAL

			SF4->(MsSeek(xFilial("SF4")+SC6->C6_TES))   //FILIAL+TES

			Aadd(aPvlNfs,{ SC9->C9_PEDIDO,;
				SC9->C9_ITEM,;
				SC9->C9_SEQUEN,;
				SC9->C9_QTDLIB,;
				SC9->C9_PRCVEN,;
				SC9->C9_PRODUTO,;
				.f.,;
				SC9->(RecNo()),;
				SC5->(RecNo()),;
				SC6->(RecNo()),;
				SE4->(RecNo()),;
				SB1->(RecNo()),;
				SB2->(RecNo()),;
				SF4->(RecNo())})

			SC9->(dbSkip())
		End

		If Len(aPvlNfs) > 0

			Pergunte("MT460A",.F.)

			cNota := MaPvlNfs(aPvlNfs,cSerie , MV_PAR01==1, MV_PAR02==1, MV_PAR03==1, MV_PAR04==1, MV_PAR05==1, MV_PAR07, MV_PAR08, MV_PAR15==1,MV_PAR16==2,,,,,,MV_PAR21)

			If Empty(cNota)
				aRetorno[1] := .F.
				aRetorno[5] := "Falha ao tentar incluir a nota fiscal para o pedido de venda "+cPedido+" criado para o "+IIF(cPessoa == 'F','CPF ','CNPJ ')+AllTrim(cCGC)+"..."
			Else
				//aRetorno[5] := AllTrim(cNota)+"/"+AllTrim(cSerie)
				If RecLock("SZD",.F.)
					SZD->ZD_DTATUNF := dDataBase
					SZD->ZD_STINTEG := "I"
					SZD->ZD_MSGINTE := "Data Integra: "+Dtoc(Date())+Chr(13)+Chr(10)+"Nota fiscal "+AllTrim(cNota)+"/"+Alltrim(cSerie)+" inserida de forma automática."+IIF(!Empty(SZD->ZD_MSGINTE),Chr(13)+Chr(10)+Chr(13)+Chr(10)+Replicate("=",20)+Chr(13)+Chr(10),"")+AllTrim(SZD->ZD_MSGINTE)
					SZD->( MsUnlock() )
				Endif

				SZE->(dbSetOrder(2))

				If SF2->(dbSeek(xFilial("SF2")+cNota+cSerie))
					If RecLock("SF2",.F.)
						SF2->F2_HORA := SubStr(Time(),1,5)
						MsUnlock()
					EndIf
				EndIf

				SD2->(dbSeek(xFilial("SD2")+cNota+cSerie))
				While !SD2->(Eof()) .AND. SD2->(D2_FILIAL+D2_DOC+D2_SERIE) == xFilial("SD2")+cNota+cSerie

					If SZE->( dbSeek( xFilial("SZE")+SD2->(D2_PEDIDO+D2_ITEMPV)+SZD->ZD_CODINTE ) ) .AND. RecLock("SZE",.F.)
						SZE->ZE_DOC    := SD2->D2_DOC
						SZE->ZE_SERIE  := SD2->D2_SERIE
						SZE->ZE_ITEMNF := SD2->D2_ITEM
						SZE->( MsUnlock() )
					Endif

					SD2->(dbSkip())
				End
			EndIf
		Else
			aRetorno[1] := .F.
			aRetorno[5] := "Pedido de venda "+cPedido+" criado para o "+IIF(cPessoa == 'F','CPF ','CNPJ ')+AllTrim(cCGC)+", não está liberado para faturamento..."
		EndIf
	EndIf

	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
	RestArea(aAreaSC9)
	RestArea(aAreaSE4)
	RestArea(aAreaSF4)
	RestArea(aAreaSB1)
	RestArea(aAreaSB2)
	RestArea(aAreaSX5)
	RestArea(aAreaSD2)
	RestArea(aAreaSF2)

Return


User Function AMVL_LIBPV(cPedido,cPessoa,cCGC,aRetorno)

	Local lBloq_Est := .F.
	Local lBloq_Cred := .F.
	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local cErro := ""

	cQuery := "SELECT *"
	cQuery += " FROM "+RetSqlName("SC9")+" SC9"
	cQuery += " WHERE"
	cQuery += " C9_FILIAL = '"+xFilial("SC9")+"' AND"
	cQuery += " C9_PEDIDO = '"+cPedido+"' AND"
	cQuery += " SC9.D_E_L_E_T_ = ''"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
	If (cAlias)->(Eof())
		aRetorno[1] := .F.
		aRetorno[5] := "Pedido de venda "+cPedido+" criado para o "+IIF(cPessoa == 'F','CPF ','CNPJ ')+AllTrim(cCGC)+", não está liberado para faturamento..."
	Else
		While !(cAlias)->(Eof())
			If !Empty((cAlias)->C9_BLEST) .AND. !lBloq_Est
				lBloq_Est := .T.
			EndIf
			If !Empty((cAlias)->C9_BLCRED) .AND. !lBloq_Cred
				lBloq_Cred := .T.
			EndIf
			(cAlias)->(dbSkip())
		End

		If lBloq_Est .AND. lBloq_Cred
			cErro := "bloqueio de CRÉDITO e ESTOQUE"
		ElseIf lBloq_Est
			cErro := "bloqueio de ESTOQUE"
		ElseIf lBloq_Cred
			cErro := "bloqueio de CRÉDITO"
		EndIf

		If !Empty(cErro)
			aRetorno[1] := .F.
			aRetorno[5] := "Pedido de venda "+cPedido+" criado para o "+IIF(cPessoa == 'F','CPF ','CNPJ ')+AllTrim(cCGC)+", está com "+cErro
		EndIf
	EndIf

	(cAlias)->(dbCloseArea())

Return
