#include "protheus.ch"
/*/{Protheus.doc} MTA455E
P.E. para validar a ação de liberação de estoque (AUTOMATICA)
@type function
@version  
@author Carlos Galimberti
@since 05/11/2021
@return variant, return_description
/*/
User Function MTA455E()

	Local nOpca     := 1 //confirmar
	Local aArea     := GetArea()
	Local aSC9area  := SC9->( GetArea() )
	Local cQry      := ""
	Local cC9Alias  := GetNextAlias()
	Local CRETSTATUS:= ""

    /*
        Valida se a liberação atual está em coleta no WMS SPARK. CRG - 05/11/21
    */
	cQry := "SELECT C9_FILIAL,C9_PEDIDO,C9_ORDSEP, R_E_C_N_O_ SC9REC FROM " + RetSQLName("SC9")
	cQry += " WHERE "
	cQry += "       C9_FILIAL = '" + xFilial("SC9")+ "'"
	cQry += "   AND C9_PEDIDO = '" + SC9->C9_PEDIDO + "'"
	cQry += "   AND C9_ITEM = '" + SC9->C9_ITEM + "'"
	cQry += "   AND D_E_L_E_T_ <> '*' "
	cQry += "   AND C9_BLCRED = '  ' "
	cQry += "   AND C9_ORDSEP <> ' ' "
	cQry += "   AND C9_NFISCAL = '"+Space(Len(SC9->C9_NFISCAL))+"' "

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cC9Alias,.T.,.T.)

	if !eof() .and. !empty((cC9Alias)->C9_ORDSEP)
    
		If !U_AGWMSA09((cFilAnt+ "."+(cC9Alias)->C9_PEDIDO+"."+(cC9Alias)->C9_ORDSEP),@cRetStatus,.T.)
			lRet	:= .F.
			MsgAlert("Pedidos com status '"+cRetStatus+"' ou com falha na comunicação com WMS-Spark!'" + cFilAnt+ "."+(cC9Alias)->C9_PEDIDO+"."+(cC9Alias)->C9_ORDSEP + "' no WMS-Spark para então alterar o Pedido!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Endif

		/*0 bruto (ainda nao pode ser separado, o wms nao selecionou os estoques)
		300 modificável (pode ser separado)
		500 iniciado (começou a separação)
		550 pendente
		600 coletado (totalmente separado)
		700 finalizado (foi feito o expedir)
		800 cancelado
		*/

		If  Substr(cRetStatus,1,3) $ "000#300"
			MsgAlert("Pedidos com status '"+cRetStatus+"' Separação no WMS-Spark! Primeiro deve ser solicitado o Cancelamento da Ordem Separação '" + cFilAnt+ (cC9Alias)->C9_ORDSEP+"-"+(cC9Alias)->C9_PEDIDO + "' no WMS-Spark para então alterar o Pedido!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))

		ElseIf  Substr(cRetStatus,1,3) $ "500"

			MsgAlert("Pedidos com status '500 Iniciado' Separação no WMS-Spark! Primeiro deve ser solicitado o Cancelamento da Ordem Separação '" + cFilAnt+ (cC9Alias)->C9_ORDSEP+"-"+(cC9Alias)->C9_PEDIDO + "' no WMS-Spark para então alterar o Pedido!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		ElseIf  Substr(cRetStatus,1,3) $ "550"

			MsgAlert("Pedidos com status '550 Pendente' no WMS-Spark! Primeiro deve ser solicitado o Cancelamento da Ordem Separação '" + cFilAnt+ (cC9Alias)->C9_ORDSEP+"-"+(cC9Alias)->C9_PEDIDO + "' no WMS-Spark para então alterar o Pedido!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		ElseIf  Substr(cRetStatus,1,3) $ "600"

			MsgAlert("Pedidos com status '600-Coletado' ( Totalmente Separado) no WMS-Spark! Primeiro deve ser solicitado o Cancelamento da Ordem Separação '" + cFilAnt+ (cC9Alias)->C9_ORDSEP+"-"+(cC9Alias)->C9_PEDIDO + "' no WMS-Spark para então alterar o Pedido!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		ElseIf  Substr(cRetStatus,1,3) $ "800"
			MsgAlert("Pedidos com Status '800 Cancelado' no WMS-Spark!" ,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		Endif

	    nOpca := 2 //cancelar
	endif

	(cC9Alias)->( DBCloseArea() )

	//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
	if SuperGetMV("MV_SPARK",.F.)

		U_PE_mta440c9() // integração SPARK
	endif

	RestArea( aSC9area )
	RestArea( aArea )
Return nOpca
