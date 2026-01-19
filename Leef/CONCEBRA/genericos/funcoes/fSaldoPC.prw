#INCLUDE "TOPCONN.CH"
#include "totvs.ch"
#include "protheus.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fSaldoPC  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/20 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para saldo restante do Pedido de Compras, considerando¦¦¦
¦¦¦as PA's lancadas.'													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fSaldoPC(Filial,cFornece,cLoja,cPedido)
	local saldo := 0
	local aArea := GetArea()
	local PedTot := 0
	local TitTot := 0
	local cQSE2 := ""
	local aPAs := {}
	local cEoL := chr(13)+chr(10)
	local SaldoPed := 0
	local SaldoE2 := 0
	local nData := GetMv("MV_XDTCON",,1) // Pametro para decidir qual data utilizar na conversão da moeda, 1- Data do servdior atual, 2- Data de emissao do pedido				
	local lVerMoeda := .F.
	
	default Filial := ""
	default cPedido := ""

	if Empty(Filial)
		MsgStop("Erro filial vazio!","fSaldoPC")
		restArea(aArea)
		return {}
	endif

	if Empty(cFornece) .or. Empty(cFornece)
		MsgStop("Erro Fornecedor/Loja vazio!","fSaldoPC")
		restArea(aArea)
		return {}
	endif

	if Empty(cPedido)
		MsgStop("Erro pedido vazio!","fSaldoPC")
		restArea(aArea)
		return {}
	endif

	DbSelectArea("SC7")
	SC7->(DbSetOrder(3))//C7_FILIAL+C7_FORNECE+C7_LOJA+C7_NUM, R_E_C_N_O_, D_E_L_E_T_

	if SC7->(DbSeek(Filial +cFornece+cLoja+ cPedido))

		while(SC7->(!EoF()) .AND. SC7->(C7_FILIAL+C7_FORNECE+C7_LOJA+C7_NUM) == Filial +cFornece+cLoja+ cPedido)
			if (SC7->C7_MOEDA <> 1)
				/*
				xMoeda(nValor,nMoedp,nMoedd,dData,nDecimal,nTaxap,nTaxad)
				nValor-Valor a converter.
				nMoedp-Moeda de origem.
				nMoedd-Moeda de destino.
				dData-Data da taxa da moeda de destino.
				nDecimal-Quantidade de casas decimais.
				nTaxap-Taxa da moeda de origem.
				nTaxad-Taxa da moeda de destino.
				*/
				lVerMoeda := U_fVerMoeda(iif(nData == 1,Date(),SC7->C7_EMISSAO),SC7->C7_MOEDA)
				SaldoPed += (SC7->C7_QUANT - SC7->C7_QUJE)*xMoeda(SC7->C7_PRECO,SC7->C7_MOEDA,1,iif(nData == 1,Date(),SC7->C7_EMISSAO),TamSx3("C7_PRECO")[2])  + SC7->C7_VALFRE + SC7->C7_VALIPI + SC7->C7_VALICM //PEGAR O SALDO DO (PEDIDO QUANTIDADE - QUANTIDADE ENT.)*PRC UNITARIO + FRETE + ValIPI + ValICMS
				PedTot += xMoeda(SC7->C7_TOTAL,SC7->C7_MOEDA,1,iif(nData == 1,Date(),SC7->C7_EMISSAO),TamSx3("C7_TOTAL")[2]) + SC7->C7_VALFRE + SC7->C7_VALIPI + SC7->C7_VALICM
			else
				SaldoPed += ((SC7->C7_QUANT - SC7->C7_QUJE)*SC7->C7_PRECO) + SC7->C7_VALFRE + SC7->C7_VALIPI + SC7->C7_VALICM  //PEGAR O SALDO DO (PEDIDO QUANTIDADE - QUANTIDADE ENT.)*PRC UNITARIO
				PedTot += SC7->C7_TOTAL + SC7->C7_VALFRE + SC7->C7_VALIPI + SC7->C7_VALICM
			endif
			SC7->(DbSkip())
		enddo

	else
		MsgStop("Erro filial: "+Filial+" pedido: "+cPedido+" nao encontrado!","fSaldoPC")
		restArea(aArea)
		return {}
	endif

	cQSE2 := "SELECT SE2.E2_PREFIXO, SE2.E2_NUM,SE2.E2_PARCELA,SE2.E2_SALDO,SE2.E2_XPEDIDO,SE2.E2_MOEDA,SE2.E2_EMISSAO" + cEoL
	cQSE2 += "FROM "+RetSqlName("SE2")+" SE2" + cEoL
	cQSE2 += "WHERE SE2.D_E_L_E_T_ <> '*'" + cEoL
	cQSE2 += " AND E2_XPCFIL = '"+alltrim(Filial)+"'" + cEoL
	cQSE2 += " AND E2_XPEDIDO = '"+alltrim(cPedido)+"'" + cEoL

	MemoWrite("C:\temp\fSaldoPC.sql",cQSE2)

	cQSE2 := ChangeQuery(cQSE2)

	if Select("XSE2") > 0                       
		XSE2->(DbCloseArea())
	endif

	TcQuery cQSE2 New Alias "XSE2" 

	TcSetField("XSE2","E2_SALDO","N",TamSx3("E2_SALDO")[1],TamSx3("E2_SALDO")[2]) 
	While !XSE2->(EoF())

		if XSE2->E2_MOEDA <> 1
			lVerMoeda := U_fVerMoeda(StoD(XSE2->E2_EMISSAO),XSE2->E2_MOEDA)
			SaldoE2 := xMoeda(XSE2->E2_SALDO,XSE2->E2_MOEDA,1,XSE2->E2_EMISSAO,TamSx3("E2_SALDO")[2])
		else
			SaldoE2 := XSE2->E2_SALDO
		endif

		aAdd(aPAs,{XSE2->E2_PREFIXO,XSE2->E2_NUM,XSE2->E2_PARCELA,SaldoE2})
		TitTot +=  SaldoE2
		XSE2->(DbSkip())
	enddo

	saldo := SaldoPed - TitTot
	
	restArea(aArea)
return {saldo,aPAs,PedTot}