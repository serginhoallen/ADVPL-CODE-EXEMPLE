#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
/*/{Protheus.doc} MTA455P
P.E. para validar a ação de liberação de estoque
@type function
@version  
@author Carlos Galimberti
@since 05/11/2021
@return variant, return_description
/*/
User Function MTA455P()

	Local lRet      := .t.
	Local aArea     := GetArea()
	Local aSC9area  := SC9->( GetArea() )
	Local cQry      := ""
	Local cC9Alias  := GetNextAlias()

	Local CRETSTATUS:= ""
	Local cB8_DTVALID
	local nB1QE     :=0

    //----------------------------------------
	// Leef - Machado - CH 62939 - 17/04/2023
	// nQtdNew é variavel PRIVATE declarada em MATA455 quando executada NOVA LIBERACAO
	if ISINCALLSTACK( "A455LIBALT" )
   	   nB1QE:=POSICIONE("SB1", 1, xFilial("SB1")+ sc9->c9_produto, "B1_QE")
	   if nB1QE>0
	      if nQtdNew % nB1QE>0
             msgalert("Use Multiplos de "+str(nB1QE,4,0), 'Multiplo incorreto')
	   	     return .f.
          endif
       endif   
	ENDIF   
	//----------------------------------------

	If (posicione("SA1",1,xFilial("SA1")+SC9->C9_CLIENTE+SC9->C9_LOJA , "A1_SATIV1" )=='000001')
		if SELECT("cB8Alias")>0
			dbselectarea("cB8Alias")
			cB8Alias->(DbCloseArea())
		endif
		cQry := "SELECT COALESCE(MIN(B8_DTVALID),' ') AS  B8_DTVALID FROM " + RetSQLName("SB8")
		cQry += " WHERE "
		cQry += "   B8_FILIAL = '" + xFilial("SB8")+ "'"
		cQry += "   AND B8_PRODUTO = '" + SC9->C9_PRODUTO + "'"
		cQry += "   AND B8_SALDO>0 "
		cQry += "   AND D_E_L_E_T_ <> '*' "
		cQry += "   AND B8_SALDO > B8_EMPENHO "
		cQry += "   AND B8_LOCAL='01' "
		TCQUERY cQry NEW ALIAS "cB8Alias"

		While cB8Alias->(!Eof())
			If !Empty(cB8Alias->B8_DTVALID)
				cB8_DTVALID:=Stod(cB8Alias->B8_DTVALID)
				If DateDiffDay( cB8_DTVALID , dDATABASE )<365
					FWAlertInfo("Aviso, cliente não aceita validade do item menor de 12 meses ", "Atenção MTA455P")
				EndIf
			EndIf
			cB8Alias->(DbSkip())
		Enddo
	EndIf
	// 23/11/2021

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

		lRet := .f.
	endif

	//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
	if SuperGetMV("MV_SPARK",.F.)

		U_PE_mta440c9() // integração SPARK
	endif

	(cC9Alias)->( DBCloseArea() )
	RestArea( aSC9area )
	RestArea( aArea )
Return lRet
