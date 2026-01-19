#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA500FTR ºAutor  ³Fabricio Cargnin    º Data ³  29/05/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function MTA500FTR()
*************************
Local cFilADV:=""
Local cPerg:="ZVEDQ500"

Private l500QRYFil:=.F.

AjusteSX1(cPerg)

If Pergunte(cPerg)
	l500QRYFil:=.T.
	If mv_par01==1
		If mv_par02==1
			cFilADV+="  U_VD5001(C6_NUM,'"+mv_par03+"') "
		Endif

		If mv_par04==1
			If !Empty(cFilADV)
				cFilADV+=" .and. "
			Endif
			cFilADV+="  U_VD5002(C6_PRODUTO) "
		Endif

		If mv_par05==1
			If !Empty(cFilADV)
				cFilADV+=" .and. "
			Endif
			cFilADV+="   U_VD5003(C6_NUM) "
		Endif

	Else
		cFilADV:=" .T. "
		
	Endif
Else
	cFilADV:=" .T. "
Endif

Pergunte("MTA500",.F.) /// Restaura pergunta original do programa

Return cFilADV


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA500FTR ºAutor  ³Microsiga           º Data ³  05/29/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjusteSX1(cPerg)
********************************

aHelpPor := {}
aAdd( aHelpPor, "Considera complemento dos filtros abaixo. " )
aAdd( aHelpPor, "Caso selecionado NÃO os filtros abaixo  " )
aAdd( aHelpPor, "serão todos DESCONSIDERADOS			")
PutSx1(cPerg,"01",OemToAnsi("Cons.Parametros Abaixo?"),"","","mv_ch1","N",01,0,0,"C","","","","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
aAdd( aHelpPor, "Define se filtra por conta de receita de  " )
aAdd( aHelpPor, "Venda. Caso sel. NÃO o parametro abaixo  " )
aAdd( aHelpPor, "será DESCONSIDERADOS			          ")
PutSx1(cPerg,"02",OemToAnsi("Filtra Conta de Receita?"),"","","mv_ch2","N",01,0,0,"C","","","","","mv_par02","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
aAdd( aHelpPor, "Conta de Receita para filtro           " )
aAdd( aHelpPor, "                                        " )
aAdd( aHelpPor, "                                        " )
PutSx1(cPerg,"03",OemToAnsi("Cta.de Receita"),"","","mv_ch3","C",TamSX3("A1_CTAREC")[1],0,0,"G","","CT1","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
aAdd( aHelpPor, "Define se filtra apenas itens de pedido   " )
aAdd( aHelpPor, "pertencentes aos grupos de vendas.       " )
aAdd( aHelpPor, "                                 ")
PutSx1(cPerg,"04",OemToAnsi("Filtra Grupos de Vendas?"),"","","mv_ch4","N",01,0,0,"C","","","","","mv_par04","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,{},{})


aHelpPor := {}
aAdd( aHelpPor, "Define se desconsidera clientes com campo " )
aAdd( aHelpPor, "residuo = NAO para eliminação de residuo " )
aAdd( aHelpPor, "Caso selecionado SIM o sistema não elimina")
aAdd( aHelpPor, "pedidos de cliente com campo RESIDUO=NAO ")
PutSx1(cPerg,"05",OemToAnsi("Descons.Clientes c/ Residuo=NAO?"),"","","mv_ch5","N",01,0,0,"C","","","","","mv_par05","Sim","","","","Nao","","","","","","","","","","","",aHelpPor,{},{})

Return

User Function VD5001(cPedido,cConta)
************************************
Local aArea:=SaveArea1({"SC5","SA1"})
Local lRet:=.F.

SC5->(DBSetOrder(1))
SA1->(DBSetOrder(1))

If SC5->(DBSeek(xFilial("SC5")+cPedido))
	If SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
		If SA1->A1_CTAREC==cConta
			lRet:=.T.
		Endif
	Endif
	
Endif

RestArea1(aArea)

Return lRet


User Function VD5002(cProduto)
******************************
Local aArea		:=SaveArea1({"SB1"})
Local lRet		:=.F.
Local cGrupoFil	:=SuperGetMV("VD_GRPRES",.F.,"//09-PED//03-KRM//03-RGE//04-DNA//04-FAO//04-FOA//06-CXD//10-CIL//10-CNA//10-DIS//10-DIO1//10-GET//10-PIN//10-PIS//10-VAL//10-VIR//")

SB1->(DBSetOrder(1))

If SB1->(DBSeek(xFilial("SB1")+cProduto))
	If !(SB1->B1_GRVENDA $ cGrupoFil)
		lRet:=.T.
	Endif
Endif

RestArea1(aArea)

Return lRet


User Function VD5003(cPedido)
*****************************
Local aArea:=SaveArea1({"SC5","SA1"})
Local lRet:=.F.

SC5->(DBSetOrder(1))
SA1->(DBSetOrder(1))

If SC5->(DBSeek(xFilial("SC5")+cPedido))
	If SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
		If SA1->A1_RESIDUO<>"2"
			lRet:=.T.
		Endif
	Endif
	
Endif

RestArea1(aArea)

Return lRet
