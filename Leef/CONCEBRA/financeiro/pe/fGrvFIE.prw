#INCLUDE "TOPCONN.CH"
#include "totvs.ch"
#include "protheus.ch"

#DEFINE INCLUIR 1
#DEFINE EXCLUIR 2

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fGrvFIE  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/31	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para escrever a tabela de vinculo pedido de compras PA¦¦¦
¦¦¦(FIE)										  						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fGrvFIE(nRecno,nOp)

	local  aArea := getArea()
	local cBkpFil := cFilAnt //BACK UP DA FILIAL CORRENTE
	local aPedidos := {}
	local cPedido := ""
	local lRet := .T.
	local lGrvFie := getmv("MV_XGRVFIE")

	default nRecno := ""
	default nOp := ""
	
	if !lGrvFie
		return .T.
	endif
	
	DbSelectArea("SE2")
	SE2->(DbGoTo(nRecno))

	if(alltrim(SE2->E2_TIPO) == "PA") .AND. (!Empty(SE2->E2_XPCFIL)) .AND. (!Empty(SE2->E2_XPEDIDO))
		cFilAnt := SE2->E2_XPCFIL //!!!! TROCO A FILIAL CORRENTE !!!!

		cPedido := alltrim(SE2->E2_XPEDIDO)
		aPedidos := {{SE2->E2_XPEDIDO,SE2->(RECNO()),SE2->E2_SALDO}}
		/*
		cCarteira = identificador da certeira, P=Pagar, R=Receber     
		nOpc = operacao (1=inclusao;2=cancelamento;3=ajuste valor;4=Ajuste Saldo) 
		cPedido = Codigo do pedido para gravacao do relacionamento   
		aPedidos = Array com os pedidos, recno e valor do adiantamento

		FPedAdtGrv( cCarteira, nOpc, cPedido, aPedidos, lCmp, cDoc, cSerie,aAdtPC,nAutoAdt)
		*/
		if(nOp == INCLUIR)
			lRet := FPedAdtGrv( "P", 1, cPedido, aPedidos,,,,,1) //nAutoAdt = 1 para não deletar os demais itens da FIE
		elseif(nOp == EXCLUIR)
			lRet := FPedAdtGrv( "P", 2, cPedido, aPedidos) 
		endif

		cFilAnt := cBkpFil //Devolver a filial corrente
	endif

	restArea(aArea)
return lRet