#INCLUDE "TOTVS.ch"
#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} MA650BUT
//Ponto de entrada para adicionar botao na enchoice da rotina de ordem de producao
@author Celso Rene
@since 11/07/2019
@version 1.0
@type function
/*/
User Function MA650BUT()

	Local _aMenu := ParamIxb

	aAdd(_aMenu,{"Informar P.V. para O.P.","u_xInfPV",0,7,NIL})
	aAdd(_aMenu,{"Remover Pedido de O.P.","u_xRemPV",0,7,NIL})

Return(_aMenu)


/*/{Protheus.doc} xInfPV
//Identificar pedido de venda na ordem de producao
@author Celso Rene
@since 11/07/2019
@version 1.0
@type function
/*/
User Function xInfPV()

	Local _aArea  := GetArea()
	Local _cPed   := SC2->C2_PEDIDO + SC2->C2_ITEMPV //traz a informacao anterior referente ao pedido + item
	Local _cOP	  := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD )
	Local _cLocal := SC2->C2_LOCAL
	Private lRet0 := .F.

	//Validação para Local 40
	if _cLocal <> "40"
		MsgAlert("Não é permitido associar Pedido de Vendas para esta OP. Armazém Inválido!","A T E N Ç Ã O")
		Return
	endif

	//---------------------------
	//Monta a tela
	//---------------------------
	DEFINE MSDIALOG oDlg  FROM 000, 000  TO 180, 360 TITLE OemToAnsi("Identificar pedido de venda para O.P.") PIXEL STYLE DS_MODALFRAME

		@ 010, 015 SAY "Ordem de Produção: "+ _cOP SIZE 160, 025 OF oDlg COLORS 0, 16777215 PIXEL
		@ 020, 015 SAY OemToAnsi("Pedido de venda + item: ") SIZE 055, 015 OF oDlg COLORS 0, 16777215 PIXEL
		@ 020, 070 MSGET oQtdOP VAR _cPed VALID Iif( !Empty(_cPed), ExistCpo("SC6",_cPed) .And. oDlgTdOP(_cPed), .T. );
		F3 "SC6" SIZE 070, 010 OF oDlg PIXEL
		DEFINE SBUTTON FROM 075, 150 TYPE 01 OF oDlg ENABLE ACTION ( oDlg:End() )
		DEFINE SBUTTON FROM 075, 120 TYPE 02 OF oDlg ENABLE ACTION ( oDlg:End() )
		oDlg:lEscClose := .F.

	ACTIVATE MSDIALOG oDlg CENTERED

    If ( lRet0 )
	    dbSelectArea("SC2")
	    RecLock("SC2",.F.)
			SC2->C2_PEDIDO := Left(_cPed,6)
			SC2->C2_ITEMPV := Substr(_cPed,7,2)
	    SC2->( MsUnLock() )
    EndIf

	RestArea(_aArea)

Return()


/*/{Protheus.doc} xRemPV
//Remove o PV da OP
@author Rafael Scheibler
@since 24/03/2020
@version 12.1.25
@type function
/*/
User Function xRemPV()

	Local _aArea  := GetArea()

	Local _cOP	  := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD )	

	if MsgYesNo("Deseja remover o Pedido " + alltrim(SC2->C2_PEDIDO) + " - Item " + SC2->C2_ITEMPV + " da OP " + ALLTRIM(_cOP) + "?")
		Reclock("SC2",.f.)
			SC2->C2_PEDIDO := " "
			SC2->C2_ITEMPV := " "
		MsUnlock()

		MsgInfo("Pedido desvinculado!","I N F O")

	endif

	RestArea(_aArea)

Return

/*/{Protheus.doc} oDlgTdOP
////validando informacao
@author Celso Rene
@since 11/07/2019
@version 1.0
@type function
/*/
Static Function oDlgTdOP( _cPed, lTela )

	Local lRet    := .F.
	Local cC2Prod := ""
	Local cC2Op   := ""
	Local cC2Pv   := ""
	Local cC2ItPv := ""
	Default lTela := .F.

	cC2Prod := Iif( lTela, M->C2_PRODUTO, SC2->C2_PRODUTO )
	cC2Op   := Iif( lTela, M->C2_NUM + M->C2_ITEM + M->C2_SEQUEN, SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN )
	cC2Pv   := Iif( lTela, M->C2_PEDIDO, SC2->C2_PEDIDO )
	cC2ItPv := Iif( lTela, M->C2_ITEMPV, SC2->C2_ITEMPV )

    If ( !Empty(_cPed) )

		dbSelectARea("SC6")
        dbSetOrder(1) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO

		If !( dbSeek( xFilial("SC6") + _cPed + cC2Prod ) )
           MsgAlert("Pedido de venda: " + _cPed + " informado, divergente da Ordem de Produção: " + cC2Op + ".", "Pedido de venda + Item - Inválido!")
		Else
			If !Empty( cC2Pv + cC2ItPv ) .And. cC2Pv + cC2ItPv != _cPed
				lRet := MsgYesNo("Já existe o pedido + item "+ cC2Pv + cC2ItPv +" informado, deseja mesmo substituir?")
				If lRet
					lRet := GetQtdOp(_cPed,SC6->C6_QTDVEN,lTela)
				EndIf
			Else
				lRet := GetQtdOp(_cPed,SC6->C6_QTDVEN,lTela)
			EndIf
        EndIf

	EndIf

	lRet0 := lRet

Return( lRet )

/*/-----------------------------------------------------------------/
{Protheus.doc} GetQtdOp
Verifica a quantidade das OP's já amarradas neste Pedido + Item

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 02/04/2020
@Param cPedItem - Caractere - PV + Item
       nQuant - Numérico - Quantidade do Item do PV
       lTela - Indica se usa os campos da OP posicionada ou da tela

@return lRet - Lógico - .T. ou .F. Após validação
/-----------------------------------------------------------------/*/
Static Function GetQtdOp( cPedItem, nQuant, lTela )

	Local nTot    := Iif( lTela, M->C2_QUANT, SC2->C2_QUANT ) // Começo com a quantidade da OP que estou posicionado
	Local nQtOp   := nTot
	Local lRet    := .T.
	Local cC2Prod := ""
	Local cC2Op   := ""
	Local cC2Pv   := ""
	Local cC2ItPv := ""
	Local cQuery  := ""
	Local cAlias1 := ""
	Local cMens   := "Quantidade em OP's supera a quantidade do item: "+ cValToChar( nQuant ) + Chr(13)

	cC2Prod := Iif( lTela, M->C2_PRODUTO, SC2->C2_PRODUTO )
	cC2Op   := Iif( lTela, M->C2_NUM + M->C2_ITEM + M->C2_SEQUEN, SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN )
	cC2Pv   := Iif( lTela, M->C2_PEDIDO, SC2->C2_PEDIDO )
	cC2ItPv := Iif( lTela, M->C2_ITEMPV, SC2->C2_ITEMPV )

	cQuery := "SELECT C2_NUM || C2_ITEM || C2_SEQUEN C2_OP, C2_QUANT "
	cQuery += " FROM "+ RetSqlName("SC2") +" "
	cQuery += " WHERE C2_PEDIDO || C2_ITEMPV = '"+ cPedItem +"' "
	cQuery += "   AND C2_NUM || C2_ITEM || C2_SEQUEN <> '"+ cC2Op +"' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += "   AND C2_FILIAL  = '"+ xFilial("SC2") +"' "

	TcQuery cQuery New Alias ( cAlias1 := GetNextAlias() )

	While !(cAlias1)->( Eof() )
		cMens += "OP: "+ (cAlias1)->C2_OP +" - Quantidade: "+ cValToChar( (cAlias1)->C2_QUANT ) + Chr(13)
		nTot += (cAlias1)->C2_QUANT
		(cAlias1)->( DbSkip() )
	End

	If nTot > nQuant
		cMens += "OP: "+ cC2Op +" - Quantidade: "+ cValToChar( nQtOp ) + Chr(13)
		cMens += "Soma das OP's: "+ cValToChar( nTot )
		MsgAlert( cMens )
		lRet := .F.
	EndIf

	(cAlias1)->( dbCloseArea() )

Return( lRet )


/*/-----------------------------------------------------------------/
{Protheus.doc} A410OPV
Identificar pedido de venda na ordem de producao diretamente pelo
campo do pedido de vendas na inclusão da OP

@type  User Function
@author Jean Rehermann - Solutio IT
@since 16/07/2020

@return lRet - Lógico - .T. ou .F. Após validação
/-----------------------------------------------------------------/*/
User Function A410OPV()

	Local aArea    := GetArea()
	Local aAreaSC5 := SC6->( GetArea() )
	Local lRet     := .F.
	Local aCampos  := {}
	Local aRotina  := {}

	Private nOpcSel := 0

	aAdd( aCampos, "C6_NUM"    )
	aAdd( aCampos, "C6_ITEM"   )
	aAdd( aCampos, "C6_PRODUTO")
	aAdd( aCampos, "C6_CLI"    )
	aAdd( aCampos, "C5_LOJA"   )

	aAdd( aRotina, { 'Confirmar','U_ValPVOP',0,2,,,.T.} )

	MaWndBrowse(0,0,300,600,"Vincular Pedido na OP","SC6",aCampos,aRotina,,,,.T./*,aResource,nModelo,aPesqui,cSeek,lDic,lSavOrd, lOk*/)

	If nOpcSel == 1
		VAR_IXB := SC6->C6_NUM + SC6->C6_ITEM
		lRet    := .T.
	EndIf

	RestArea( aAreaSC5 )
	RestArea( aArea    )

Return( lRet )

/*/-----------------------------------------------------------------/
{Protheus.doc} ValPVOP
Encaminha a validação da amarração quando a origem da informação for
o campo do pedido na inclusão da OP

@type  User Function
@author Jean Rehermann - Solutio IT
@since 16/07/2020

@return Nil
/-----------------------------------------------------------------/*/
User Function ValPVOP()

	Local lRetOk := oDlgTdOP( SC6->C6_NUM + SC6->C6_ITEM, .T. )

	If lRetOk
		nOpcSel := 1
	EndIf

Return( Nil )
