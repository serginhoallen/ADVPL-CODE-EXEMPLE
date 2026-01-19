#include 'protheus.ch'
#INCLUDE "rwmake.ch"

/*/{Protheus.doc} KLLLibE
Específico para liberação do PV - BLEST + Disparo do Serviço WMS

@author Rafael Scheibler
@since 22/09/2020
@version 1.0
@type function
/*/
User Function KLLLibE(cPedido)

Local aAreaSC6  := SC6->( GetArea() )
Local aAreaSC5  := SC5->( GetArea() )
Local cQuery    := ""
Local cAliasSC9 := ""
Local lExec		:= .f.

IF MsgYesNo( "Deseja realmente liberar Estoque e disparar serviços WMS para todos os itens do pedido " + cPedido + " ?", "C O N F I R M A Ç Ã O")

    IF SC5->C5_GERAWMS == '1'

        cAliasSC9 := GetNextAlias()
        
        cQuery := "SELECT R_E_C_N_O_ "
        cQuery += "FROM "+RetSqlName("SC9")+" WHERE C9_PEDIDO = '"+cPedido+"' AND C9_FILIAL = '"+xFilial("SC9")+"' "
		cQuery += "AND D_E_L_E_T_ <> '*' AND C9_BLEST <> ' ' "
		cQuery += "AND C9_STSERV = ' ' AND C9_IDDCF = ' ' "

        DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAliasSC9, .F., .F. )

        (cAliasSC9)->(DBGotop())

        if (cAliasSC9)->(!eof())

            While (cAliasSC9)->(!EOF())

                DBSelectArea("SC9")
                SC9->(DBGoto((cAliasSC9)->R_E_C_N_O_))

                // Retira o bloqueio de estoque
                RecLock("SC9",.F.)
					lExec := .t.
                    SC9->C9_BLEST := ""
                    // Posiciona do SC6 para utilização do dados pela MaAvalSC9.
                    DBSelectArea("SC6")
                    SC6->(DBGotop())
                    IF DBSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM+C9_PRODUTO))
                        RecLock("SC6",.F.)
                        // Regra de desbloqueio de estoque
                        u_MaAvalSC9("SC9",5,{{ "","","","",SC9->C9_QTDLIB,0,Ctod(""),"","","",SC9->C9_LOCAL}})
                        SC6->(MsUnlock())
                    EndIf
                SC9->(MsUnlock())

                (cAliasSC9)->(DBSkip())
            EndDo

			if lExec
				MsgInfo("Liberação Estoque efetuada e Serviços WMS disparados","I N F O")
			endif

        else
            MsgInfo("Não há registros para execução da rotina!","A T E N Ç Ã O")
        endif
        
    else
        MsgInfo("Este pedido não possui geração de Serv. WMS!","A T E N Ç Ã O")
    ENDIF

ENDIF


RestArea( aAreaSC6 )
RestArea( aAreaSC5 )

Return



//User Function copiada da MaAvalSC9 original (fatxfun.prw)
User Function MaAvalSC9(cAliasSC9,nEvento,aLocaliz,aSaldos,lAcumulado,lDeleta,lAtuEmp,aRotas,nVlrCred,lRemito,lDeletaDCF,cIdDCF,lGeraDCF,cFilCar)

Local aArea     := GetArea(cAliasSC9)
Local aAreaSF4  := SF4->(GetArea())
Local aAreaDAI  := {}
Local nSldPed   := 0
Local nSldPed2  := 0
Local nX        := 0
Local lContinua := .T.
Local lBlqCred  := !Empty((cAliasSC9)->C9_BLCRED)
Local lBlqEst   := !(Empty((cAliasSC9)->C9_BLCRED) .And. Empty((cAliasSC9)->C9_BLEST))
Local lFaturado := ((cAliasSC9)->C9_BLCRED=="10" .And. (cAliasSC9)->C9_BLEST=="10") .Or. ((cAliasSC9)->C9_BLCRED=="ZZ" .And. (cAliasSC9)->C9_BLEST=="ZZ")
Local lDelRes   := .F.
Local lFreteEmb := .F.
Local nMCusto   := 0
Local lMTValAvC := ExistBlock("MTVALAVC")
Local nValAv    := 0
//-- Variaveis utilizadas pela funcao wmsexedcf
Local lRetEmpPE := lAtuEmp
Local lWmsNew   := SuperGetMV("MV_WMSNEW",.F.,.F.)

lAtuEmp:=If(lAtuEmp==NIL,.T.,lAtuEmp)

DEFAULT lAcumulado := .F.
DEFAULT lDeleta    := .T.
DEFAULT aRotas     := Array(15)
DEFAULT nVlrCred   := 0
DEFAULT lRemito    := .F.
DEFAULT lDeletaDCF := .T.
DEFAULT cIdDCF     := ''
DEFAULT lGeraDCF   := .T.
DEFAULT cFilCar    := xFilial("DAI")

//Este ponto de entrada é utilizado pelo Nestlé para não gerar empenho para os pedidos, mesmo liberando
//o estoque. Antes era utilizado o serviço WMS para não gerar empenho, sem usar o WMS para fazer a separação,
//porém devido a evolução do WMS este conceito foi alterado, pois quantdo é integrado ao WMS o empenho é gerado na separação WMS
If ExistBlock("MTVALEMP")
   lRetEmpPE := ExecBlock("MTVALEMP",.F.,.F.,{nEvento,cAliasSC9,lAtuEmp})
   lAtuEmp   := Iif(ValType(lRetEmpPE)=="L",lRetEmpPE,lAtuEmp)
EndIf

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implantacao de um item liberado do pedido de venda                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(xFilial("SC5")==SC5->C5_FILIAL .And. SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
	EndIf
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
			SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
			SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO)
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
	EndIf
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+SC6->C6_TES)
	If lContinua .And. SF4->F4_DUPLIC=="S" .And. !SC5->C5_TIPO$'DB'
		dbSelectArea("SA1")
		dbSetOrder(1)
		MsSeek(xFilial("SA1")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA)
		lContinua := RecLock("SA1")
	EndIf
	If lContinua .And. SF4->F4_ESTOQUE=="S"
		dbSelectArea("SB2")
		dbSetOrder(1)
		If MsSeek(xFilial("SB2")+SC6->C6_PRODUTO+(cAliasSC9)->C9_LOCAL)
	   		lContinua := RecLock("SB2")
		Else
	   		HELP(" ",1,"NOFOUNDSB2")
	   		lContinua := .F.
	 	EndIf
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock("SC5")
	EndIf
	If lAcumulado
		lContinua := RecLock("SC6")
	EndIf
	If lContinua .And. (SF4->F4_PODER3=='D' .Or. !Empty((cAliasSC9)->C9_IDENTB6)) .And. !lAcumulado
		dbSelectArea("SB6")
		dbSetOrder(3)
		If MsSeek(xFilial("SB6")+(cAliasSC9)->C9_IDENTB6+SC6->C6_PRODUTO+"R",.F.)
			lContinua := RecLock("SB6")
		Else
			lContinua := .F.
		EndIf
	EndIf
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os dados do item do pedido de venda                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SC6")
		SC6->C6_QTDEMP  += (cAliasSC9)->C9_QTDLIB
		SC6->C6_QTDEMP2 += (cAliasSC9)->C9_QTDLIB2
		If !lAcumulado
			SC6->C6_QTDLIB  -= (cAliasSC9)->C9_QTDLIB
			SC6->C6_QTDLIB2 := Max( SC6->C6_QTDLIB2 - (cAliasSC9)->C9_QTDLIB2, 0 )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Libera o arquivo Poder de Terceiros                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( SF4->F4_PODER3=="D" .Or. !Empty((cAliasSC9)->C9_IDENTB6) )
				SB6->B6_QULIB += (cAliasSC9)->C9_QTDLIB
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a Liberacao de Credito                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaAvalSC9(cAliasSC9,3,,,lAcumulado,Nil,Nil,Nil,@nVlrCred,,,,lGeraDCF)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a Liberacao de Estoque                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaAvalSC9(cAliasSC9,5,aLocaliz,,lAcumulado,Nil,Nil,Nil,@nVlrCred,,,,lGeraDCF)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno de um item liberado do pedido de venda                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(xFilial("SC5")==SC5->C5_FILIAL .And. SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
	EndIf
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
			SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
			SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO)
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
	EndIf
	dbSelectArea("SF4")
	dbSetOrder(1) 
	MsSeek(xFilial("SF4")+SC6->C6_TES) 
	If lContinua .And. SF4->F4_DUPLIC=="S" .And. !SC5->C5_TIPO$'DB'
		dbSelectArea("SA1")
		dbSetOrder(1)
		MsSeek(xFilial("SA1")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA)
		lContinua := RecLock("SA1")
	EndIf
	If lContinua .And. SF4->F4_ESTOQUE=="S"
		dbSelectArea("SB2")
		dbSetOrder(1)
		MsSeek(xFilial("SB2")+SC6->C6_PRODUTO+(cAliasSC9)->C9_LOCAL)
		lContinua := RecLock("SB2")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock("SC5")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock("SC6")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock(cAliasSC9)
	EndIf
	If lContinua .And. ( SF4->F4_PODER3=='D' .Or. !Empty((cAliasSC9)->C9_IDENTB6)) .And. !lAcumulado
		dbSelectArea("SB6")
		dbSetOrder(3)
		If MsSeek(xFilial("SB6")+(cAliasSC9)->C9_IDENTB6+SC6->C6_PRODUTO+"R",.F.)
			lContinua := RecLock("SB6")
		Else
			lContinua := .F.
		EndIf
	EndIf
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se eh um item de liberacao ou um item faturado      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lFaturado
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga marca de Pedido totalmente liberado (SC5->C5_LIBEROK) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lDeleta .And. !lAcumulado
				MaAvalSC5("SC5",4)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o Estorno de Estoque                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaAvalSC9(cAliasSC9,6,,,lAcumulado,,lAtuEmp,Nil,@nVlrCred,,,,lGeraDCF)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua o estorno de credito                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaAvalSC9(cAliasSC9,4,,,lAcumulado,,lAtuEmp,Nil,@nVlrCred,,,,lGeraDCF)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna valor no arquivo Poder de Terceiros             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAcumulado
				If ( SF4->F4_PODER3=="D" .Or. !Empty((cAliasSC9)->C9_IDENTB6) )
					SB6->B6_QULIB -= (cAliasSC9)->C9_QTDLIB
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna qtde empenhada e nao faturada                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SC6->C6_QTDEMP  -= (cAliasSC9)->C9_QTDLIB
			SC6->C6_QTDEMP2 := Max( SC6->C6_QTDEMP2 - (cAliasSC9)->C9_QTDLIB2, 0 )
			If lDeletaDCF .And. IntWms((cAliasSC9)->C9_PRODUTO) .And. !Empty((cAliasSC9)->C9_SERVIC)
				lContinua := WmsUndoPed((cAliasSC9)->(Recno()))
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Liberacao de Credito de um item liberado do pedido de venda             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(xFilial("SC5")==SC5->C5_FILIAL .And. SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
	EndIf
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
			SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
			SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO )
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
	EndIf
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+SC6->C6_TES)
	If lContinua .And. SF4->F4_DUPLIC=="S" .And. !SC5->C5_TIPO$'DB'
		dbSelectArea("SA1")
		dbSetOrder(1)
		MsSeek(xFilial("SA1")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA)
		lContinua := RecLock("SA1")
	EndIf
	If lAcumulado
		lContinua := RecLock("SC6")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock(cAliasSC9)
	EndIf
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Marca os pedidos liberados por credito para filtro na geracao da OP    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lBlqCred .And. !lAcumulado
			If ( Empty( SC6->C6_OP ) .Or. SC6->C6_OP == "02" .Or. SC6->C6_OP == "04") .And. SF4->F4_ESTOQUE=="S"
				SC6->C6_OP := "07"
			EndIf
			If SC6->C6_OP == "04"
				SC6->C6_OP := ""
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a Liberacao de Credito                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SA1")
		If SF4->F4_DUPLIC=="S" .And. !SC5->C5_TIPO$"DB" .And. !AllTrim(SC6->C6_BLQ)$"RS"
			nMCusto  :=  If(SA1->A1_MOEDALC > 0,SA1->A1_MOEDALC, Val(SuperGetMv("MV_MCUSTO")))
			If lMTValAvC
				nValAv	:=	ExecBLock("MTValAvC",.F.,.F.,{'MAAVALSC9',(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN,nEvento})
			Else
				nValAv	:=	(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN
			Endif

			nSldLib  := xMoeda(nValAV,SC5->C5_MOEDA,nMCusto,(cAliasSC9)->C9_DATALIB)

			If !lBlqCred
				SA1->A1_SALPEDL += nSldLib
				nVlrCred -= nValAV
			Else
				SA1->A1_SALPEDB += nSldLib
			EndIf
			nSldPed := (cAliasSC9)->C9_QTDLIB
			nSldPed := If(nSldPed>(SC6->C6_QTDVEN-SC6->C6_QTDEMP+nSldPed-SC6->C6_QTDENT),SC6->C6_QTDVEN-SC6->C6_QTDEMP+nSldPed-SC6->C6_QTDENT,nSldPed)
			SA1->A1_SALPED -= xMoeda(nSldPed*(cAliasSC9)->C9_PRCVEN,SC5->C5_MOEDA,nMCusto,SC5->C5_EMISSAO)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno da Liberacao de Credito de um item liberado do pedido de venda  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 4
	If !lFaturado
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona registros                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(xFilial("SC5")==SC5->C5_FILIAL .And. SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
			dbSelectArea("SC5")
			dbSetOrder(1)
			MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
		EndIf
		If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
				SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
				SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
				SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO)
			dbSelectArea("SC6")
			dbSetOrder(1)
			MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
		EndIf
		dbSelectArea("SF4")
		dbSetOrder(1)
		MsSeek(xFilial("SF4")+SC6->C6_TES)
		If lContinua .And. SF4->F4_DUPLIC=="S" .And. !SC5->C5_TIPO$'DB' .And. (lBlqEst.Or.SF4->F4_ESTOQUE=='N')
			dbSelectArea("SA1")
			dbSetOrder(1)
			MsSeek(xFilial("SA1")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA)
			lContinua := RecLock("SA1")
		EndIf
		If lContinua .And. !lAcumulado
			lContinua := RecLock("SC5")
		EndIf
		If lContinua .And. !lAcumulado
			lContinua := RecLock("SC6")
		EndIf
		If lContinua .And. !lAcumulado
			lContinua := RecLock(cAliasSC9)
		EndIf
		If lContinua

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desmarca os pedidos liberados por credito para filtro na geracao da OP ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAcumulado
				If SC6->C6_OP == "07"
					SC6->C6_OP := ""
				EndIf
			EndIf
			If !SC5->C5_TIPO$"DB" .And. SF4->F4_DUPLIC == "S"  .And. !AllTrim(SC6->C6_BLQ)$"RS"
				nMCusto  :=  If(SA1->A1_MOEDALC > 0,SA1->A1_MOEDALC, Val(SuperGetMv("MV_MCUSTO")))
				If lMTValAvC
					nValAv	:=	ExecBLock("MTValAvC",.F.,.F.,{'MAAVALSC9',(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN,nEvento})
				Else
					nValAv	:=	(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN
				Endif

				nSldLib  := xMoeda(nValAV,SC5->C5_MOEDA,nMCusto,(cAliasSC9)->C9_DATALIB)

				If !lBlqCred
					SA1->A1_SALPEDL -= nSldLib
					nVlrCred += nValAV
				Else
					SA1->A1_SALPEDB -= nSldLib
				EndIf
				nSldPed := (cAliasSC9)->C9_QTDLIB
				nSldPed := If(nSldPed>(SC6->C6_QTDVEN-SC6->C6_QTDEMP+nSldPed-SC6->C6_QTDENT),SC6->C6_QTDVEN-SC6->C6_QTDEMP+nSldPed-SC6->C6_QTDENT,nSldPed)
				SA1->A1_SALPED += xMoeda(nSldPed*(cAliasSC9)->C9_PRCVEN,SC5->C5_MOEDA,nMCusto,SC5->C5_EMISSAO)
				(cAliasSC9)->C9_BLCRED := "05" //Bloqueado Manualmente de Credito"
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Liberacao de estoque de um item liberado do pedido de venda             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(xFilial("SC5")==SC5->C5_FILIAL .And. SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
	EndIf
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
			SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
			SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO)
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
	EndIf
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+SC6->C6_TES)
	If lContinua .And. SF4->F4_ESTOQUE=="S"
		dbSelectArea("SB2")
		dbSetOrder(1)
		MsSeek(xFilial("SB2")+(cAliasSC9)->C9_PRODUTO+SC6->C6_LOCAL)
		lContinua := RecLock("SB2")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock("SC5")
	EndIf
	If lAcumulado
		lContinua := RecLock("SC6")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock(cAliasSC9)
	EndIf
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a Liberacao de Estoque                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( SF4->F4_ESTOQUE == "S" )
			If ( !lBlqCred .And. !lBlqEst )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera o registro do WMS no DCF com base no pedido de Vendas              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If IntWms((cAliasSC9)->C9_PRODUTO) .And. !Empty((cAliasSC9)->C9_SERVIC)
					If !lAcumulado
						// Atualiza empenho sempre que for novo WMS ou quando não gerar DCF, que é o caso em que
						// se está estornando o faturamento para manter o pedido com status "Apto a faturar".
						// Nessa situação, o saldo deverá retornar para doca empenhado. Assim, ao realizar um
						// novo faturamento, a baixa de estoque acontecerá a partir do endereço correto.
						lAtuEmp := lWmsNew .Or. (cAliasSC9)->C9_BLWMS != "01" //!lGeraDCF
						If lGeraDCF
							//-- 1=no Pedido;2=na Montagem da Carga;3=na Unitizacao da Carga
							If SC5->C5_GERAWMS == '1' .And. !((cAliasSC9)->C9_BLWMS == '05')
							   WmsIntPed((cAliasSC9)->(Recno()))
							EndIf
						EndIf
					Else
						lAtuEmp := lWmsNew .Or. (cAliasSC9)->C9_BLWMS == '05'
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza as reservas para faturamento                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty((cAliasSC9)->C9_RESERVA)
					If !lAcumulado
						dbSelectArea("SC0")
						dbSetOrder(1)
						If MsSeek(xFilial("SC0")+(cAliasSC9)->C9_RESERVA+(cAliasSC9)->C9_PRODUTO+SC6->C6_LOCAL)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento dos Lotes da Reserva                                         ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							GravaEmp(SC0->C0_PRODUTO,;    //1
								SC6->C6_LOCAL,;      //2
								(cAliasSC9)->C9_QTDLIB,;   //3
								Nil,  ;        //4
								SC0->C0_LOTECTL,; //5
								SC0->C0_NUMLOTE,; //6
								SC0->C0_LOCALIZ,; //7
								SC0->C0_NUMSERI,; //8
								Nil,;          //9
								Nil,;          //10
								SC6->C6_RESERVA,; //11
								Nil,;          //12
								"SC0",;           //13
								Nil,;          //14
								Nil,;          //15
								Nil,;          //16
								.T.,;          //17
								.F.,;          //18
								.T.,;          //19
								.F.,;          //20
								Nil,;           //21
								IIf(!IntWms(SC0->C0_PRODUTO),!Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE).Or.Localiza( SC0->C0_PRODUTO ,.T.),!Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE+SC0->C0_LOCALIZ+SC0->C0_NUMSERI))) //22
							RecLock("SB2")
						EndIf
					Else
						RecLock("SB2")
						SB2->B2_QPEDVEN -= (cAliasSC9)->C9_QTDRESE
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Reserva o saldo em Estoque                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To Len(aLocaliz)
					GravaEmp((cAliasSC9)->C9_PRODUTO,;     //01
						(cAliasSC9)->C9_LOCAL,;       	//02
						aLocaliz[nX,5],;     			//03
						aLocaliz[nX,6],;     			//04
						(cAliasSC9)->C9_LOTECTL,;     	//05
						(cAliasSC9)->C9_NUMLOTE,;     	//06
						aLocaliz[nX,3],;     			//07
						aLocaliz[nX,4],;     			//08
						Nil,;             				//09
						(cAliasSC9)->C9_SEQUEN,;    	//10
						(cAliasSC9)->C9_PEDIDO,;       //11
						(cAliasSC9)->C9_ITEM,;         //12
						"SC6",;              			//13
						Nil,;             				//14
						Nil,;             				//15
						Nil,;             				//16
						.F.,;             				//17
						.F.,;             				//18
						.T.,;             				//19
						.F.,;             				//20
						!Empty((cAliasSC9)->C9_LOTECTL+(cAliasSC9)->C9_NUMLOTE),;//21
						lAtuEmp,; //22
						(lAtuEmp .And. !lAcumulado)) //23
					RecLock("SB2")
				Next nX
				nSldPed  := Max(Min(SC6->C6_QTDVEN-SC6->C6_QTDENT-SC6->C6_QTDEMP+(cAliasSC9)->C9_QTDLIB,(cAliasSC9)->C9_QTDLIB),0)
				nSldPed2 := SB1->(ConvUm(SB2->B2_COD,nSldPed,nSldPed2,2))

				If (Empty((cAliasSC9)->C9_RESERVA)) .And. !("S" $ SC6->C6_BLQ .Or. "R" $ SC6->C6_BLQ) //Se nao Bloqueado
						RecLock("SB2",.F.)
						SB2->B2_QPEDVEN -= nSldPed
						SB2->B2_QPEDVE2 -= nSldPed2
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o saldo da reserva                                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lAcumulado
						dbSelectArea("SC0")
						dbSetOrder(1)
						If ( MsSeek(xFilial("SC0")+(cAliasSC9)->C9_RESERVA+(cAliasSC9)->C9_PRODUTO+SC6->C6_LOCAL) )
							RecLock("SC0")
							SC6->C6_QTDRESE -= (cAliasSC9)->C9_QTDRESE
							If ( SC6->C6_QTDRESE == 0 )
								// SC6->C6_RESERVA := ""
							EndIf
							SC0->C0_QTDPED -= (cAliasSC9)->C9_QTDRESE
							SC0->C0_TIPO   := If(SC0->C0_QTDPED==0,"LB","PD")
						EndIf
					EndIf
				EndIf
			Else
				If !lAcumulado
					If (cAliasSC9)->C9_RESERVA==SC6->C6_RESERVA .And. !Empty((cAliasSC9)->C9_RESERVA)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza os dados do SC6                                                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SC6->C6_QTDRESE -= (cAliasSC9)->C9_QTDRESE
						If ( SC6->C6_QTDRESE == 0 )
							//SC6->C6_RESERVA := ""
						EndIf
					EndIf
				Else
					RecLock("SB2")
					SB2->B2_QPEDVEN -= (cAliasSC9)->C9_QTDRESE
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza as reservas para faturamento                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty((cAliasSC9)->C9_RESERVA)
						dbSelectArea("SC0")
						dbSetOrder(1)
						If MsSeek(xFilial("SC0")+(cAliasSC9)->C9_RESERVA+(cAliasSC9)->C9_PRODUTO+SC6->C6_LOCAL)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Tratamento dos Lotes da Reserva                                         ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							GravaEmp(SC0->C0_PRODUTO,;    //1
								SC6->C6_LOCAL,;            //2
								(cAliasSC9)->C9_QTDRESE+SC6->C6_QTDRESE,;   //3
								NIL,;                //4
								SC0->C0_LOTECTL,;       //5
								SC0->C0_NUMLOTE,;       //6
								SC0->C0_LOCALIZ,;       //7
								SC0->C0_NUMSERI,;       //8
								Nil,;                //9
								Nil,;                //10
								(cAliasSC9)->C9_RESERVA,;        //11
								Nil,;                //12
								"SC0",;                 //13
								Nil,;                //14
								Nil,;                //15
								Nil,;                //16
								.F.,;                //17
								.F.,;                //18
								.T.,;                //19
								.F.,;                //20
								Nil,;                 //21
								IIf(!IntWms(SC0->C0_PRODUTO),!Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE).Or.Localiza( SC0->C0_PRODUTO ,.T. ),!Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE+SC0->C0_LOCALIZ+SC0->C0_NUMSERI))) //22
							RecLock("SB2")
						EndIf
					EndIf
				EndIf
			EndIf

			PmsBxEmp(SC9->C9_PROJPMS, SC9->C9_TASKPMS, SC9->C9_PRODUTO, SC9->C9_LOCAL, SC9->C9_QTDLIB, "-", SC9->C9_QTDLIB2,SC9->C9_TRT)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                Notas sobre o campo C6_OP                               ³
			//³ 01 - OP Gerada pelo MATA650                                            ³
			//³ 02 - Liberacao de PV bloqueada ( Sem OP )                              ³
			//³ 03 - Liberacao de PV bloqueada ( Item 01 )                             ³
			//³ 04 - Bloqueio de credito pelo MATA650                                  ³
			//³ 05 - OP nao gerada pois ha qtde em Estoque                             ³
			//³ 06 - Liberacao de PV liberada  ( Item 05 )                             ³
			//³ 07 - Liberacao de credito efetuada / Estoque pendente/bloqueada        ³
			//³ 08 - Liberacao de estoque efetuada ( item 01 )                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAcumulado
                
                RecLock("SC6")

				Do Case
				Case Empty(SC6->C6_OP)
					If !lBlqEst .Or. SF4->F4_ESTOQUE=="N"
						SC6->C6_OP     := ""
					Else
						SC6->C6_OP     := "02"
					EndIf
				Case SC6->C6_OP == "07"
					If !lBlqEst .Or. SF4->F4_ESTOQUE=="N"
						SC6->C6_OP     := ""
					EndIf
				Case SC6->C6_OP == "01"
					If !lBlqEst .Or. SF4->F4_ESTOQUE=="N"
						SC6->C6_OP     := "08"
					Else
						SC6->C6_OP     := "03"
					EndIf
				Case SC6->C6_OP == "05"
					If !lBlqEst .Or. SF4->F4_ESTOQUE=="N"
						SC6->C6_OP     := "06"
					EndIf
				EndCase

			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno da Liberacao de estoque de um item liberado do pedido de venda  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 6
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
			SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
			SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO )
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
	EndIf
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+SC6->C6_TES)
	If lContinua .And. SF4->F4_ESTOQUE=="S"
		dbSelectArea("SB2")
		dbSetOrder(1)
		MsSeek(xFilial("SB2")+(cAliasSC9)->C9_PRODUTO+(cAliasSC9)->C9_LOCAL)
		lContinua := RecLock("SB2")
		nRecnoB2 := SB2->(Recno())
	EndIf

	If lContinua .And. !(xFilial("SC5")==SC5->C5_FILIAL .And. SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
	EndIf

	If lContinua .And. !lAcumulado
		lContinua := RecLock("SC5")
	EndIf
	If lContinua
		lContinua := RecLock("SC6")
	EndIf
	If lContinua .And. !lAcumulado
		lContinua := RecLock(cAliasSC9)
	EndIf
	If lContinua
		If SF4->F4_ESTOQUE == "S" .And. !lFaturado
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³                Notas sobre o campo C6_OP                               ³
			//³ 01 - OP Gerada pelo MATA650                                            ³
			//³ 02 - Liberacao de PV bloqueada ( Sem OP )                              ³
			//³ 03 - Liberacao de PV bloqueada ( Item 01 )                             ³
			//³ 04 - Bloqueio de credito pelo MATA650                                  ³
			//³ 05 - OP nao gerada pois ha qtde em Estoque                             ³
			//³ 06 - Liberacao de PV liberada  ( Item 05 )                             ³
			//³ 07 - Liberacao de credito efetuada / Estoque pendente/bloqueada        ³
			//³ 08 - Liberacao de estoque efetuada ( item 01 )                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lAcumulado
				Do Case
				Case SC6->C6_OP == "02"
					SC6->C6_OP := "07"
				Case SC6->C6_OP=="08"
					SC6->C6_OP  := "03"
				Case SC6->C6_OP == "06"
					SC6->C6_OP  := "05"
				Case SC6->C6_OP == "03"
					SC6->C6_OP  := "01"
				EndCase

			EndIf
			If !lBlqEst .And. !lBlqCred
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os dados da Reserva                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nSldPed  := Max(Min(SC6->C6_QTDVEN-SC6->C6_QTDENT-SC6->C6_QTDEMP+(cAliasSC9)->C9_QTDLIB,(cAliasSC9)->C9_QTDLIB),0)
				nSldPed2 := SB1->(ConvUm(SB2->B2_COD,nSldPed,nSldPed2,2))

				If ( !Empty((cAliasSC9)->C9_RESERVA) )
					dbSelectArea("SC0")
					dbSetOrder(1)
					If MsSeek(xFilial("SC0")+(cAliasSC9)->C9_RESERVA+SC6->C6_PRODUTO+SC6->C6_LOCAL)
						RecLock("SC0")
						If SC6->C6_QTDRESE==0
							SC6->C6_QTDRESE += (cAliasSC9)->C9_QTDRESE
							SC6->C6_RESERVA := (cAliasSC9)->C9_RESERVA
							SC0->C0_QTDPED  += (cAliasSC9)->C9_QTDRESE
							SC0->C0_TIPO    := "PD"
						Else
							lDelRes       := SuperGetMv("MV_DELRES")
							SC0->C0_QUANT += (cAliasSC9)->C9_QTDRESE
							SC0->C0_TIPO  := If(SC0->C0_QTDPED==0.And.SC0->C0_TIPO=="PD","VD",SC0->C0_TIPO)
							If !("S" $ SC6->C6_BLQ .Or. "R" $ SC6->C6_BLQ) //Se nao Bloqueado
								SB2->B2_QPEDVEN += (cAliasSC9)->C9_QTDRESE
							EndIf
						EndIf
					EndIf
				ElseIf !("S" $ SC6->C6_BLQ .Or. "R" $ SC6->C6_BLQ) //Se nao Bloqueado
						RecLock("SB2",.F.)
						SB2->B2_QPEDVEN += nSldPed
						SB2->B2_QPEDVE2 += nSldPed2
					EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estorna o saldo Reservado                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				GravaEmp((cAliasSC9)->C9_PRODUTO,;  //1
					(cAliasSC9)->C9_LOCAL,;       //2
					(cAliasSC9)->C9_QTDLIB,;      //3
					If( Empty( (cAliasSC9)->C9_QTDLIB2 ), NIL, (cAliasSC9)->C9_QTDLIB2 ),;  //4
					(cAliasSC9)->C9_LOTECTL,;     //5
					(cAliasSC9)->C9_NUMLOTE,;     //6
					Nil,;             //7
					Nil,;             //8
					Nil,;             //9
					(cAliasSC9)->C9_SEQUEN,;      //10
					(cAliasSC9)->C9_PEDIDO,;      //11
					(cAliasSC9)->C9_ITEM,;        //12
					"SC6",;              //13
					Nil,;             //14
					Nil,;             //15
					Nil,;             //16
					.T.,;             //17
					.F.,;             //18
					.T.,;             //19
					.F.,;             //20
					Nil,;             //21
					lAtuEmp) //22
				RecLock("SB2")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza a Reserva de Material                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( !Empty((cAliasSC9)->C9_RESERVA) )
					dbSelectArea("SC0")
					dbSetOrder(1)
					If MsSeek(xFilial("SC0")+(cAliasSC9)->C9_RESERVA+(cAliasSC9)->C9_PRODUTO+SC6->C6_LOCAL)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Tratamento dos Lotes da Reserva                                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						GravaEmp(SC0->C0_PRODUTO,;    //1
							SC6->C6_LOCAL,;            //2
							(cAliasSC9)->C9_QTDLIB,;   //3
							NIL,;                //4
							SC0->C0_LOTECTL,;       //5
							SC0->C0_NUMLOTE,;       //6
							SC0->C0_LOCALIZ,;       //7
							SC0->C0_NUMSERI,;       //8
							Nil,;                //9
							Nil,;                //10
							(cAliasSC9)->C9_RESERVA,;        //11
							Nil,;                //12
							"SC0",;                 //13
							Nil,;                //14
							Nil,;                //15
							Nil,;                //16
							.F.,;                //17
							.F.,;                //18
							.T.,;                //19
							.F.,;                //20
							Nil,;                 //21
							IIf(!IntWms(SC0->C0_PRODUTO),!Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE).Or.Localiza( SC0->C0_PRODUTO ,.T.),!Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE+SC0->C0_LOCALIZ+SC0->C0_NUMSERI))) //22

						If lDelRes
							a430Reserva({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
								SC0->C0_NUM,;
								SC0->C0_PRODUTO,;
								SC0->C0_LOCAL,;
								SC0->C0_QUANT,;
								{SC0->C0_NUMLOTE,;
								SC0->C0_LOTECTL,;
								SC0->C0_LOCALIZ,;
								SC0->C0_NUMSERI})
						EndIf

						RecLock("SB2")
					Else
						If !("S" $ SC6->C6_BLQ .Or. "R" $ SC6->C6_BLQ) //Se nao Bloqueado
							SB2->B2_QPEDVEN += nSldPed
							SB2->B2_QPEDVE2 += nSldPed2
						EndIf
					EndIf
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o Bloqueio de Estoque                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				(cAliasSC9)->C9_BLEST := "03" //"Bloqueio Manual de Estoque"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria o Log de movimento do estoque                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				PmsBxEmp(SC9->C9_PROJPMS, SC9->C9_TASKPMS, SC9->C9_PRODUTO, SC9->C9_LOCAL,SC9->C9_QTDLIB, "+", SC9->C9_QTDLIB2,SC9->C9_TRT)

			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza dados do SC6                                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nSldPed  := Max(Min(SC6->C6_QTDVEN-SC6->C6_QTDENT-SC6->C6_QTDEMP+(cAliasSC9)->C9_QTDLIB,(cAliasSC9)->C9_QTDLIB),0)
				nSldPed2 := SB1->(ConvUm(SB2->B2_COD,nSldPed,nSldPed2,2))
				If ( !Empty((cAliasSC9)->C9_RESERVA) )
					If ( SC6->C6_RESERVA==(cAliasSC9)->C9_RESERVA .Or. SC6->C6_QTDRESE==0 )
						SC6->C6_QTDRESE += (cAliasSC9)->C9_QTDRESE
						SC6->C6_RESERVA := (cAliasSC9)->C9_RESERVA
					Else
						dbSelectArea("SC0")
						dbSetOrder(1)
						If MsSeek(xFilial("SC0")+(cAliasSC9)->C9_RESERVA+(cAliasSC9)->C9_PRODUTO+SC6->C6_LOCAL)
							RecLock("SC0")
							SC0->C0_QUANT += (cAliasSC9)->C9_QTDRESE
							SC0->C0_TIPO  := If (SC0->C0_QTDPED==0,"VD",SC0->C0_TIPO)
							If !("S" $ SC6->C6_BLQ .Or. "R" $ SC6->C6_BLQ) //Se nao Bloqueado
								SB2->B2_QPEDVEN += (cAliasSC9)->C9_QTDRESE
							EndIf
							If SuperGetMv("MV_DELRES")
								a430Reserva({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
									SC0->C0_NUM,;
									SC0->C0_PRODUTO,;
									SC0->C0_LOCAL,;
									SC0->C0_QUANT,;
									{SC0->C0_NUMLOTE,;
									SC0->C0_LOTECTL,;
									SC0->C0_LOCALIZ,;
									SC0->C0_NUMSERI})
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem de Carga                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 7
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica-se a existencia do item da carga                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("DAI")
		dbSetOrder(1) //DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO
		If !MsSeek(OsFilial("DAI",cFilCar)+(cAliasSC9)->C9_CARGA+(cAliasSC9)->C9_SEQCAR+(cAliasSC9)->C9_SEQENT+(cAliasSC9)->C9_PEDIDO)
			RecLock("DAI",.T.)
			DAI->DAI_FILIAL  := OsFilial("DAI",cFilCar)
			DAI->DAI_COD     := (cAliasSC9)->C9_CARGA
			DAI->DAI_SEQCAR  := (cAliasSC9)->C9_SEQCAR
			DAI->DAI_SEQUEN  := (cAliasSC9)->C9_SEQENT
			DAI->DAI_PEDIDO  := (cAliasSC9)->C9_PEDIDO
			If DAI->(FieldPos("DAI_FILPV")) > 0
				DAI->DAI_FILPV := (cAliasSC9)->C9_FILIAL
			EndIf
			DAI->DAI_CLIENT  := (cAliasSC9)->C9_CLIENTE
			DAI->DAI_LOJA    := (cAliasSC9)->C9_LOJA
			DAI->DAI_ROTEIR  := aRotas[1]
			DAI->DAI_PERCUR  := aRotas[2]
			DAI->DAI_ROTA    := aRotas[3]
			DAI->DAI_SEQROT  := Space(6)
			DAI->DAI_DATA    := dDataBase
			DAI->DAI_HORA    := Time()
			DAI->DAI_CARORI  := "CARGA"
			DAI->DAI_PESO   := 0
			DAI->DAI_CAPVOL := 0
			DAI->DAI_CHEGAD := aRotas[9]
			DAI->DAI_TMSERV := aRotas[10]
			DAI->DAI_DTCHEG := aRotas[11]
			DAI->DAI_DTSAID := aRotas[12]
			If lFreteEmb
				DAI->DAI_VALFRE := aRotas[14]
				DAI->DAI_FREAUT := aRotas[15]
			EndIf
		Else
			RecLock("DAI",.F.)
		EndIf
		Msunlock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os acumulados do DAI                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OsAvalDAI("DAI",1,aRotas,,,cFilCar)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno da Montagem de Carga                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 8
	aAreaDAI := DAI->(GetArea())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica-se a filial da liberacao do pedido de venda                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("OsFilOpe")
		cFilCar := (cAliasSC9)->(OsFilOpe(C9_CARGA,C9_SEQCAR,C9_SEQENT,C9_CLIENTE,C9_LOJA,C9_PEDIDO))
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os acumulados do DAI                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DAI")
	dbSetOrder(1)
	If	MsSeek(OsFilial("DAI",cFilCar)+(cAliasSC9)->C9_CARGA+(cAliasSC9)->C9_SEQCAR+(cAliasSC9)->C9_SEQENT+(cAliasSC9)->C9_PEDIDO)
		OsAvalDAI("DAI",2,aRotas,,,cFilCar)
	EndIf
	RestArea(aAreaDAI)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Liberacao do WMS                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 9
	//-- Rotina não mais utilizada pelo WMS
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno do WMS de um item liberado do pedido de venda                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 10
	//-- Rotina não mais utilizada pelo WMS
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preparacao do Documento de Saida                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 11
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(xFilial("SC5")==SC5->C5_FILIAL .And.;
			SC5->C5_NUM==(cAliasSC9)->C9_PEDIDO)
		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+(cAliasSC9)->C9_PEDIDO)
	EndIf
	If !SC5->C5_TIPO$'DB'
		If !xFilial("SA1")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA ==;
				SA1->A1_FILIAL+SA1->A1_COD+SA1->A1_LOJA
			dbSelectArea("SA1")
			dbSetOrder(1)
			MsSeek(xFilial("SA1")+(cAliasSC9)->C9_CLIENTE+(cAliasSC9)->C9_LOJA)
		EndIf
		lContinua := RecLock("SA1")
	EndIf
	If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
			SC6->C6_NUM==(cAliasSC9)->C9_PEDIDO .And.;
			SC6->C6_ITEM==(cAliasSC9)->C9_ITEM .And.;
			SC6->C6_PRODUTO==(cAliasSC9)->C9_PRODUTO)
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+(cAliasSC9)->C9_PEDIDO+(cAliasSC9)->C9_ITEM+(cAliasSC9)->C9_PRODUTO)
	EndIf
	If !xFilial("SF4")+SC6->C6_TES == SF4->F4_FILIAL+SF4->F4_CODIGO
		dbSelectArea("SF4")
		dbSetOrder(1)
		MsSeek(xFilial("SF4")+SC6->C6_TES)
	EndIf
	If lContinua
		If !lRemito
			(cAliasSC9)->C9_BLCRED  := "10"
			(cAliasSC9)->C9_BLEST   := "10"
			(cAliasSC9)->C9_NFISCAL := SD2->D2_DOC
			(cAliasSC9)->C9_SERIENF := SD2->D2_SERIE
			(cAliasSC9)->C9_NUMSEQ := SD2->D2_NUMSEQ
			If GetNewPar("MV_NFS_JOB",.F.)
				(cAliasSC9)->C9_BLCRED  := "ZZ"
				(cAliasSC9)->C9_BLEST   := "ZZ"
			EndIf
			If ( SF4->F4_DUPLIC == "S" .And. !SC5->C5_TIPO$"DB" .And. !AllTrim(SC6->C6_BLQ)$"RS" )
				nMCusto :=  Iif(SA1->A1_MOEDALC > 0,SA1->A1_MOEDALC,Val(SuperGetMv("MV_MCUSTO")))
				If lMTValAvC
					nValAv	:=	ExecBLock("MTValAvC",.F.,.F.,{'MAAVALSC9',(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN,nEvento})
				Else
					nValAv	:=	(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN
				EndIf
				nSldLib := xMoeda(nValAV,SC5->C5_MOEDA,nMCusto,(cAliasSC9)->C9_DATALIB)
				Reclock("SA1",.F.)
				SA1->A1_SALPEDL -= nSldLib
				MsUnLock()
			EndIf
		Else
			(cAliasSC9)->C9_REMITO  := SD2->D2_DOC
			(cAliasSC9)->C9_SERIREM := SD2->D2_SERIE
			(cAliasSC9)->C9_ITEMREM := SD2->D2_ITEM
			(cAliasSC9)->C9_DTREMIT := SD2->D2_EMISSAO
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno do Documento de Saida                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Case nEvento == 12
	If lRemito
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a Liberacao de Credito                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !SC5->C5_TIPO$"DB" .And. SF4->F4_DUPLIC == "S"  .And. !AllTrim(SC6->C6_BLQ)$"RS"
			nMCusto  :=  If(SA1->A1_MOEDALC > 0,SA1->A1_MOEDALC, Val(SuperGetMv("MV_MCUSTO")))
			If lMTValAvC
				nValAv	:=	ExecBLock("MTValAvC",.F.,.F.,{'MAAVALSC9',(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN,nEvento})
			Else
				nValAv	:=	(cAliasSC9)->C9_QTDLIB*(cAliasSC9)->C9_PRCVEN
			Endif

			nSldLib  := xMoeda(nValAv,SC5->C5_MOEDA,nMCusto,(cAliasSC9)->C9_DATALIB)

			If !lBlqCred
				SA1->A1_SALPEDL -= nSldLib
				nVlrCred 		 += nValAV
			Else
				SA1->A1_SALPEDB -= nSldLib
			EndIf
		EndIf
	Endif

	If SF4->F4_MOVPRJ $ "25" .and. SF4->F4_ESTOQUE == "S"
		PmsBxEmp(SC9->C9_PROJPMS, SC9->C9_TASKPMS, SC9->C9_PRODUTO, SC9->C9_LOCAL,SC9->C9_QTDLIB, "+", SC9->C9_QTDLIB2,SC9->C9_TRT)
	EndIf
EndCase
RestArea(aAreaSF4)
RestArea(aArea)
Return(.T.)
