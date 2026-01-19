#INCLUDE "OLECONT.CH"
#include "tbiconn.ch"
#Include "Fileio.ch"
#INCLUDE "COLORS.CH"
#Include "RwMake.ch"
#Include "Topconn.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} ATUAL_EXP

Ponto de entrada executado na confirmação da inclusão/classificação
da NFE

@author	Joaquim Novaes Junior
@since	05/04/2024
@version P12

/*/
//-------------------------------------------------------------------

User Function GQREENTR()

	//Se nota fiscal for proveniente do sistema Thompson, elimina resíduo dos pedidos
	//cujo os saldos não foram 100% utilizados na NF.
	If !Empty(SF1->F1_ZZIDTHO)
		Processa({|| ELIMINA_RESIDUO()},"Eliminando resíduos de pedidos de compra THOMPSON...")
	EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ELIMINA_RESIDUO

Função especifica para eliminar resíduo de pedidos de compra.

@author	Joaquim Novaes Junior
@since	21/03/2022
@version P12

/*/
//-------------------------------------------------------------------

Static Function ELIMINA_RESIDUO()

	Local cQuery := ""
	Local cAlias := GetNextAlias()
    Local nTotal := 0

	cQuery := "SELECT SC7.R_E_C_N_O_ SC7RECNO"+Chr(13)+Chr(10)
	cQuery += " FROM "+RetSqlName("SD1")+" SD1 (NOLOCK)"+Chr(13)+Chr(10)
	cQuery += " INNER JOIN "+RetSqlName("SC7")+" SC7 (NOLOCK) ON"+Chr(13)+Chr(10)
	cQuery += " C7_FILIAL = '"+xFilial("SC7")+"' AND"+Chr(13)+Chr(10)
	cQuery += " C7_NUM = D1_PEDIDO AND"+Chr(13)+Chr(10)
	cQuery += " C7_ITEM = D1_ITEMPC AND"+Chr(13)+Chr(10)
	cQuery += " C7_QUANT-C7_QUJE > 0 AND"+Chr(13)+Chr(10)
	cQuery += " SC7.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
	cQuery += " WHERE"+Chr(13)+Chr(10)
	cQuery += " SD1.D_E_L_E_T_ = ' ' AND"+Chr(13)+Chr(10)
	cQuery += " D1_FILIAL = '"+xFilial("SD1")+"' AND"+Chr(13)+Chr(10)
	cQuery += " D1_DOC  = '"+SF1->F1_DOC+"' AND"+Chr(13)+Chr(10)
	cQuery += " D1_SERIE   = '"+SF1->F1_SERIE+"' AND"+Chr(13)+Chr(10)
	cQuery += " D1_FORNECE = '"+SF1->F1_FORNECE+"' AND"+Chr(13)+Chr(10)
	cQuery += " D1_LOJA    = '"+SF1->F1_LOJA+"'"

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)

	Count To nTotal

	ProcRegua(nTotal)

    (cAlias)->(dbGoTop())

	//lMsErroAuto := .F.
	While !(cAlias)->(Eof())

		IncProc()

		SC7->(dbGoTo((cAlias)->SC7RECNO))

		MA235PC( 	100 ,; //nPerc
		1,; //cTipo
		StoD('20000101'),; //dEmisDe
		StoD('20501231'),; //dEmisAte
		SC7->C7_NUM,; //cCodigoDe
		SC7->C7_NUM,; //cCodigoAte
		"",; //cProdDe
		REPLICATE("Z",TamSX3('C7_PRODUTO')[1]),; //cProdAte
		SC7->C7_FORNECE,; //cFornDe
		SC7->C7_FORNECE,; //cFornAte
		StoD('20000101'),; //dDatprfde
		StoD('20501231'),; //dDatPrfAte
		"",; //cItemDe
		REPLICATE("Z",TamSX3('C7_ITEM')[1]),; //cItemAte
		.F.) //lConsEIC

		(cAlias)->(DbSkip())
	End

	(cAlias)->(dbCloseArea())

Return
