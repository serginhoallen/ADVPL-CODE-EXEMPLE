#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBA003
Elimina Resíduo do Pedido de Compra 

@author 	Fabio S. Assarice	
@since 		17/07/2017

@obs		Atualização 2020.12.22. Eurai Rapelli - #64279 - #64250 - [20201207550647] - ELIMINAR PEDIDO DE COMPRA X RETORNA AS APROVACOES
/*/
User Function AMBA003()
	Local cCodUsr		:= RetCodUsr()
	Local cAliasSAJ 	:= GetNextAlias()
	Local nCount		:= 0

	Local cRotina		:= 'AMBA003'
	Local oAMGENC01		:= AMGENC01():New()


	// Local cFilSCR		:= xFilial('SCR')
	// Local cTipoDoc		:= 'PC'
	// Local cDocto		:= SC7->C7_NUM

	//Wanderson Torrezan
	//14/08/2019
	//permite eliminar resíduo caso o usuário esteja no grupo de compra
	if !Empty(SC7->C7_GRUPCOM)
		BeginSQL Alias cAliasSAJ
				SELECT 
					SAJ.R_E_C_N_O_ as SAJRECNO
				FROM 
					%TABLE:SAJ% SAJ
				WHERE 
					(SAJ.%NOTDEL%) AND
					(SAJ.AJ_USER = %Exp:cCodUsr%) AND
					(SAJ.AJ_GRCOM = %Exp:SC7->C7_GRUPCOM%)
		EndSQL
		(cAliasSAJ)->(DbGoTop())
		Count To nCount
		(cAliasSAJ)->(dbCloseArea())
	endif
	//********************

	oAMGENC01:ConoutLog( cRotina, 'SC7->C7_NUM: ' + SC7->C7_NUM + 'SC7->C7_GRUPCOM: ' + SC7->C7_GRUPCOM + ' || SC7->C7_USER: ' + SC7->C7_USER + ' || cCodUsr: ' + cCodUsr  + ' || FwIsAdmin(cCodUsr): ' + cValtoChar(FwIsAdmin(cCodUsr))  )
	If (SC7->C7_USER == cCodUsr) .or. (FwIsAdmin(cCodUsr)) .or. ((!Empty(SC7->C7_GRUPCOM)) .and. (nCount > 0)) //linha alterada em 14/08/2019
		oAMGENC01:ConoutLog( cRotina, 'Você deseja eliminar resíduo deste Pedido de Compra'  )
		If MsgYesNo("Você deseja eliminar resíduo deste Pedido de Compra?","AMBA003")
			pergunte("MTA235",.F.)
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


			// If !SCR->( dbSeek( cFilSCR+cTipoDoc+Padr(cDocto, TamSX3('CR_NUM')[01] ) ) )
			// 	Help(NIL, NIL, 'AMBA003', NIL, 'Aprovação não encontrada', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
			// 	Return( Nil )
			// Endif
			// Do While !SCR->( EOF() ) .AND. SCR->CR_FILIAL+SCR->CR_TIPO+AllTrim(SCR->CR_NUM) == cFilSCR + cTipoDoc + cDocto

			// 	If Reclock("SCR",.F.)
			// 		SCR->( dbDelete() )
			// 		SCR->( MsUnlock() )
			// 	Endif

			// 	SCR->( dbSkip() )
			// EndDo

			oAMGENC01:ConoutLog( cRotina, 'Operação concluída com sucesso'  )
			MsgInfo(OemToAnsi("Operação concluída com sucesso!"),OemToAnsi("Eliminar resíduo deste Pedido de Compra"),"AMBA003")
		EndIf
	Else
		MsgAlert("Você só pode eliminar resíduo de Pedidos feitos por você ou que você esteja no Grupo de Compras do Pedido!","AMBA003")
	EndIf

Return( Nil )


