#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} KLLA020
Rotina para alteração de Tipo de Entrada ou Saída de
notas fiscais para reprocessamento do poder de terceiros

@type User Function
@author Jean Rehermann
@since 31/08/2020

@return Nil
/*/

User Function KLLA020()

	Local cPerg  := "KLLA020"
	Local cQuery := ""
	Local cAlias := ""
	Local nOK    := 0
	Local i      := 0
	Local oDlgNF, oGrp1

	Private oBrwNF, oGet1
	Private cTesAlt := Space(3)
	Private aBrwNF  := {}
	Private aBrwRet := {}
	Private oFont11 := TFont():New('Verdana',,11,.T.,.T.)
	Private oFont17 := TFont():New('Consolas',,17,.T.,.T.)
	Private oOk     := LoadBitMap(GetResources(), "LBOK")
	Private oNo     := LoadBitMap(GetResources(), "LBNO")

	// Chama as perguntas para o filtro dos registros
	If !Pergunte(cPerg)
		Return( Nil )
	EndIf

	cQuery := "SELECT "
	If mv_par01 == 1 // Documentos de entrada
		cQuery += "F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_EMISSAO, D1_COD, D1_QUANT, D1_VUNIT, D1_LOCAL, D1_TES, D1_ITEM "
		cQuery += " FROM "+ RetSqlName("SF1") +" SF1, "+ RetSqlName("SD1") +"  SD1 "
		cQuery += " WHERE F1_DOC     = D1_DOC "
		cQuery += "   AND F1_SERIE   = D1_SERIE "
		cQuery += "   AND F1_FORNECE = D1_FORNECE "
		cQuery += "   AND F1_LOJA    = D1_LOJA "
		cQuery += "   AND SF1.D_E_L_E_T_ = ' '"
		cQuery += "   AND SD1.D_E_L_E_T_ = ' '"
		cQuery += "   AND F1_DOC     BETWEEN '"+ MV_PAR02 +"' AND '"+ MV_PAR03 +"' "
		cQuery += "   AND F1_EMISSAO BETWEEN '"+ DtoS( MV_PAR04 ) +"' AND '"+ DtoS( MV_PAR05 ) +"' "
		cQuery += "   AND F1_FORNECE BETWEEN '"+ MV_PAR06 +"' AND '"+ MV_PAR07 +"' "
		cQuery += "   AND D1_TES     BETWEEN '"+ MV_PAR08 +"' AND '"+ MV_PAR09 +"' "
		cQuery += "   AND F1_FILIAL = '"+ xFilial("SF1") +"' "
		cQuery += "   AND D1_FILIAL = '"+ xFilial("SD1") +"' "
	Else // Documentos de saída
		cQuery += "F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_EMISSAO, D2_COD, D2_QUANT, D2_PRCVEN, D2_LOCAL, D2_TES, D2_ITEM "
		cQuery += " FROM "+ RetSqlName("SF2") +" SF2, "+ RetSqlName("SD2") +"  SD2 "
		cQuery += " WHERE F2_DOC     = D2_DOC "
		cQuery += "   AND F2_SERIE   = D2_SERIE "
		cQuery += "   AND F2_CLIENTE  = D2_CLIENTE "
		cQuery += "   AND F2_LOJA    = D2_LOJA "
		cQuery += "   AND SF2.D_E_L_E_T_ = ' '"
		cQuery += "   AND SD2.D_E_L_E_T_ = ' '"
		cQuery += "   AND F2_DOC     BETWEEN '"+ MV_PAR02 +"' AND '"+ MV_PAR03 +"' "
		cQuery += "   AND F2_EMISSAO BETWEEN '"+ DtoS( MV_PAR04 ) +"' AND '"+ DtoS( MV_PAR05 ) +"' "
		cQuery += "   AND F2_CLIENTE BETWEEN '"+ MV_PAR06 +"' AND '"+ MV_PAR07 +"' "
		cQuery += "   AND D2_TES     BETWEEN '"+ MV_PAR08 +"' AND '"+ MV_PAR09 +"' "
		cQuery += "   AND F2_FILIAL = '"+ xFilial("SF2") +"' "
		cQuery += "   AND D2_FILIAL = '"+ xFilial("SD2") +"' "
	EndIf
	cQuery += " ORDER BY 1,2,3,4,11"

	dbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), ( cAlias := GetNextAlias() ), .F., .F. )

	While !(cAlias)->( Eof() )

		If mv_par01 == 1
			aAdd( aBrwNF, { .F.,;
							(cAlias)->F1_DOC,;
							(cAlias)->F1_SERIE,;
							(cAlias)->F1_FORNECE,;
							(cAlias)->F1_LOJA,;
							(cAlias)->F1_EMISSAO,;
							(cAlias)->D1_ITEM,;
							(cAlias)->D1_TES,;
							(cAlias)->D1_COD,;
							Posicione("SB1",1, xFilial("SB1")+(cAlias)->D1_COD,"SB1->B1_COD"),;
							(cAlias)->D1_QUANT,;
							(cAlias)->D1_VUNIT,;
							(cAlias)->D1_LOCAL } )
		Else
			aAdd( aBrwNF, { .F.,;
							(cAlias)->F2_DOC,;
							(cAlias)->F2_SERIE,;
							(cAlias)->F2_CLIENTE,;
							(cAlias)->F2_LOJA,;
							(cAlias)->F2_EMISSAO,;
							(cAlias)->D2_ITEM,;
							(cAlias)->D2_TES,;
							(cAlias)->D2_COD,;
							Posicione("SB1",1, xFilial("SB1")+(cAlias)->D2_COD,"SB1->B1_COD"),;
							(cAlias)->D2_QUANT,;
							(cAlias)->D2_PRCVEN,;
							(cAlias)->D2_LOCAL } )
		EndIf

		(cAlias)->( dbSkip() )
	End

	(cAlias)->( dbCloseArea() )

	// Apenas mostra a tela quando a consulta trouxer registros
	If Len( aBrwNF ) > 0

		DEFINE MSDIALOG oDlgNF TITLE "Selecione os itens a alterar o tipo de entrada/saída" FROM 20, 0 TO 550, 1150 Pixel STYLE 128

			oBrwNF := TCBrowse():New(005,050,527,230,,,,oDlgNF,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
			oBrwNF:AddColumn(TCColumn():New(" "         , {|| If(aBrwNF[oBrwNF:nAt,01],oOk,oNo) },,,,,,.T.,.T.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Documento" , {|| aBrwNF[oBrwNF:nAt,02]},,,,, 40 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Série"     , {|| aBrwNF[oBrwNF:nAt,03]},,,,, 10 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Cli/For"   , {|| aBrwNF[oBrwNF:nAt,04]},,,,, 20 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Loja"      , {|| aBrwNF[oBrwNF:nAt,05]},,,,, 10 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Emissão"   , {|| StoD( aBrwNF[oBrwNF:nAt,06] )},,,,, 20 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Item"      , {|| aBrwNF[oBrwNF:nAt,07]},,,,, 10 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("TES"       , {|| aBrwNF[oBrwNF:nAt,08]},,,,, 10 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Produto"   , {|| aBrwNF[oBrwNF:nAt,09]},,,,, 50 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Descrição" , {|| aBrwNF[oBrwNF:nAt,10]},,,,, 90 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Quantidade", {|| aBrwNF[oBrwNF:nAt,11]},"@E 999,999,999.99",,,"Right", 50 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Vlr.Unit." , {|| aBrwNF[oBrwNF:nAt,12]},"@E 999,999,999.99",,,"Right", 50 ,.F.,.F.,,,,.F., ) )
			oBrwNF:AddColumn(TCColumn():New("Armazém"   , {|| aBrwNF[oBrwNF:nAt,13]},,,,, 10 ,.F.,.F.,,,,.F., ) )

			oBrwNF:SetArray( aBrwNF )

			oBrwNF:bWhen        := { || Len( aBrwNF ) > 0 }
			oBrwNF:bLDblClick   := { || aBrwNF[oBrwNF:nAt,01] := !aBrwNF[oBrwNF:nAt,01]}
			oBrwNF:bHeaderClick := { || fSelectAll() }

			oGrp1      := TGroup():New(240,050,260,550,"",oDlgNF,CLR_WHITE,CLR_BROWN,.T.,.F. )
			oGet1      := TGet():New(243,070,{|u| If(Pcount()>0,cTesAlt:=u,cTesAlt)},oGrp1,030,012,'@!',{|| Vazio().Or.( ExistCpo("SF4",cTesAlt).And.ChkMarkNf(.F.)) },CLR_BLUE,CLR_WHITE,oFont17,,,.T.,"",,,.F.,.F.,,.F.,.F.,Iif( mv_par01==1,"F4PD3E", "F4PD3S" ),"cTesAlt" ,,,,.F.,.F.,,"Selecione o TES para o qual será alterado   ",2,oFont11,CLR_BLUE,,,.T.)
			oBtnOk     := tButton():New(005,005,"Confirmar",oDlgNF,{|| If( ChkMarkNf(.T.), ( nOK := 1, oDlgNF:End() ), nOK := 0 )  },40,12,,,,.T.,,,, { || },,)
			oBtnCancel := tButton():New(025,005,"Sair"     ,oDlgNF,{|| oDlgNF:End() },40,12,,,,.T.,,,, { || },,)

		ACTIVATE MSDIALOG oDlgNF CENTERED

		If nOK == 1
			For i := 1 To Len( aBrwNF )
				If aBrwNF[ i, 1 ]
					aAdd( aBrwRet, aBrwNF[ i ] )
				EndIf
			Next
		EndIf

		For i := 1 To Len( aBrwRet )

			If mv_par01 == 1
				SD1->( dbSetOrder(1) )
				If SD1->( dbSeek(xFilial("SD1")+aBrwRet[i,2]+aBrwRet[i,3]+aBrwRet[i,4]+aBrwRet[i,5]+aBrwRet[i,9]+aBrwRet[i,7]) )
					SD1->( RecLock("SD1",.F.) )
						SD1->D1_TES := cTesAlt
					SD1->( MsUnLock() )
				EndIf
			Else
				SD2->( dbSetOrder(3) )
				If SD2->( dbSeek(xFilial("SD2")+aBrwRet[i,2]+aBrwRet[i,3]+aBrwRet[i,4]+aBrwRet[i,5]+aBrwRet[i,9]+aBrwRet[i,7]) )
					SD2->( RecLock("SD2",.F.) )
						SD2->D2_TES := cTesAlt
					SD2->( MsUnLock() )
				EndIf
			EndIf

		Next

	Else
		MsgAlert("Sem resultados para os critérios informados!")
	EndIf

Return( Nil )

// Seleciona todos os registros
Static Function fSelectAll()

	Local i := 0

	For i := 1 To Len( aBrwNF )
		aBrwNF[ i, 1 ] := !aBrwNF[ i, 1 ]
	Next i

	oBrwNF:Refresh()

Return

// Valida se todos os itens marcados podem ter o tipo de entrada ou saída alterados
// lItens = Se deve validar os itens (.T.) ou apenas o TES a ser alterado (.F.)
Static Function ChkMarkNf( lItens )

	Local lRet     := .T.
	Local i        := 0
	Local nMark    := 0
	Local aTesItem := {}

	If lItens
		// Validar se ao menos um item foi selecionado
		For i := 1 To Len( aBrwNF )
			If aBrwNF[ i, 1 ]
				nMark++
			EndIf
		Next

		If nMark == 0
			MsgAlert("Deve ser selecionado pelo menos 1 item")
			lRet := .F.
		EndIf

	EndIf

	// Validar se foi informado o TES para alteração
	If lRet .And. Empty( cTesAlt )
		MsgAlert("Informar o Tipo de Entrada ou Saída para substituição")
		lRet := .F.
		oGet1:SetFocus()
	EndIf

	// Validar se o tipo é de entrada ou saída de acordo com o que foi selecionado no parâmetro
	If lRet
		// Tem que usar tipo de entrada
		If mv_par01 == 1 .And. cTesAlt > "499"
			MsgAlert("Informar o Tipo de Entrada < ou = 499")
			lRet := .F.
			oGet1:SetFocus()
		EndIf

		// Tem que usar tipo de saída
		If mv_par01 == 2 .And. cTesAlt < "500"
			MsgAlert("Informar o Tipo de Saída > ou = 500")
			lRet := .F.
			oGet1:SetFocus()
		EndIf
	Endif

	// Validar se foi o TES informado para alteração tem poder de terceiros
	If lRet
		SF4->( dbSetOrder(1) )
		SF4->( dbSeek( xFilial("SF4") + cTesAlt ) )
		If !( SF4->F4_PODER3 $ "DR" )
			MsgAlert("Informar um Tipo de Entrada ou Saída com controle de poder de terceiros")
			lRet := .F.
			oGet1:SetFocus()
		EndIf
	EndIf

	// Validar se a TES escolhida segue as mesmas regras fiscais da TES original do item
	If lRet .And. lItens
		// Seleciona as TES do grid (únicas) em um array
		For i := 1 To Len( aBrwNF )
			If aBrwNF[ i, 1 ]
				If aScan( aTesItem, { |o| o == aBrwNF[ i, 8 ] } ) == 0
					aAdd( aTesItem, aBrwNF[ i, 8 ] )
				EndIf
			EndIf
		Next
		// Jean Rehermann - Solutio IT - 14/10/2020 - Desabilitado temporariamente por solicitação da Michelle
		//lRet := ChkTES( aTesItem )
	EndIf

Return( lRet )

// Validar unicamente cada TES dos grid com a TES informada para substituição
Static Function ChkTES( aTES )

	Local i        := 0
	Local k        := 0
	Local lRet     := .T.
	Local cMsgErro := "Os campos abaixo não coincidem"+CHR(13)+CHR(10)+CHR(13)+CHR(10)
	Local aStrSF4  := {}
	Local aTesOld  := {}
	Local aTesAlt  := {}
	Local cNoField := "F4_FILIAL,F4_CODIGO,F4_TEXTO,F4_PODER3,F4_FINALID"
	Local cNFldPar := SuperGetMv("ES_CMPNTES",,"")

	Private cAliasX3 := GetNextAlias()

	// Se usuário quer excluir outros campos da validação
	If !Empty( cNFldPar )
		cNoField += "," + AllTrim( cNFldPar )
	EndIf

	// Montar o array com os campos do SF4 que irei comparar
	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(1))
	DBSeek("SF4")

    While !(cAliasX3)->( Eof() ) .And. (cAliasX3)->X3_ARQUIVO == "SF4"
        If X3USO((cAliasX3)->X3_USADO) .And. cNivel >= (cAliasX3)->X3_NIVEL .And. !( AllTrim((cAliasX3)->X3_CAMPO) $ cNoField )
			aAdd ( aStrSF4, AllTrim((cAliasX3)->X3_CAMPO) )
        EndIf
		(cAliasX3)->( dbSkip() )
    EndDo

	// Montar o array com os dados do TES que irá ser o substituto
	SF4->( dbSetOrder(1) )
	SF4->( dbSeek( xFilial("SF4") + cTesAlt ) )
	For i := 1 To Len( aStrSF4 )
		aAdd( aTesAlt, &("SF4->"+ aStrSF4[ i ] ) )
	Next

	// Faz o mesmo para cada um dos TES identificados no browse (itens selecionados)
	For k := 1 To Len( aTES )
		aTesOld := {}
		SF4->( dbSetOrder(1) )
		SF4->( dbSeek( xFilial("SF4") + aTES[ k ] ) )
		For i := 1 To Len( aStrSF4 )
			aAdd( aTesOld, { FWX3Titulo( aStrSF4[ i ] ), &("SF4->"+ aStrSF4[ i ] ) } )
		Next
		// Percorre os arrays com os valores para fazer as comparações
		For i := 1 To Len( aTesAlt )
			If aTesAlt[ i ] != aTesOld[ i, 2]
				lRet := .F.
				cMsgErro += "TES: "+ cTesAlt +"/"+ aTES[ k ] +" Campo: "+ aTesOld[ i, 1 ]+" ("+ aStrSF4[ i ] +")"+CHR(13)+CHR(10)
			EndIf
		Next
	Next

	If !lRet
		MsgAlert( cMsgErro )
	EndIf

Return( lRet )
