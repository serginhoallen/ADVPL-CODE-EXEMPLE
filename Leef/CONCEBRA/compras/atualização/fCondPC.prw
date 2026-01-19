#INCLUDE "TOPCONN.CH"
#include "protheus.ch"


#DEFINE INCLUI 1
#DEFINE ALTERA 2
#DEFINE EXCLUI 3

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fGrvCond  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/25	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fote com funcoes para tratativa da tabela ZZ5, tabela de 	  ¦¦¦
¦¦¦lançamentos dos pedidos de compra para compor fluxo de caixa			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ nOp-> 1 - Inclusao; 2 - Alteracao; 3 - Exclusao						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fGrvCond(Filial, cNum,cFornece,cLoja,nOp)
	local aArea := GetArea()
	local aParce := {}
	local aRet := {}
	local lEscZZ5 := GetMv("MV_XESCZZ5",,.F.)
	
	default Filial := ""
	default cNum := ""
	default cFornece := "" 
	default cLoja := ""
	
	private lValZerado := .F.
	//local cMsg := ""
	
	if Empty(Filial) .OR. Empty(cNum) .OR. Empty(cFornece) .OR. Empty(cLoja)
		restArea(aArea)
		return 
	endif

	if !lEscZZ5
		restArea(aArea)
		return
	endif

	DbSelectArea("ZZ5")
	ZZ5->(DbSetOrder(1)) //ZZ5_FILIAL, ZZ5_NUM, ZZ5_PARCELA, ZZ5_FORNECE, ZZ5_LOJA, R_E_C_N_O_, D_E_L_E_T_

	if(nOp == EXCLUI)
		restArea(aArea)
		return fExcCond(Filial, cNum,cFornece,cLoja)
	endif

	if(nOp == INCLUI)
		lRet := fIncCond(Filial, cNum,cFornece,cLoja)
	endif

	if(nOp == ALTERA)

		lRet := fExcCond(Filial, cNum,cFornece,cLoja)

		if(lRet)
			lRet :=  fIncCond(Filial, cNum,cFornece,cLoja)
		endif

		/*	BEGIN Transaction

		for nParcela := 1 to Len(aParce)

		if ZZ5->(DbSeek(Filial + cNum  + Transform(nParcela,"@R 99") + cFornece + cLoja ))

		RecLock("ZZ5",.F.)
		ZZ5->ZZ5_FILIAL := Filial
		ZZ5->ZZ5_NUM := cNum
		ZZ5->ZZ5_PARCELA := Transform(nParcela,"@R 99")
		ZZ5->ZZ5_FORNECE := cFornece
		ZZ5->ZZ5_LOJA := cLoja
		ZZ5->ZZ5_VALOR := aParce[nParcela][1]
		ZZ5->ZZ5_VENCTO := aParce[nParcela][2]
		ZZ5->ZZ5_VENCRE := DataValida(aParce[nParcela][2],.T.)
		MsUnlock()

		else
		cMsg := "Nao foi encontrado o registro"
		cMsg += "Filial: " + alltrim(Filial)+ " Numero: "+alltrim(cNum)+ " Parcela: " +Transform(nParcela,"@R 99")+ " Forncedor: " +alltrim(cFornece)+ " Loja: " +alltrim(cLoja)
		MsgStop(cMsg,"Registro nao encontrado(fIncCond)")
		lRet := .F.
		DisarmTransaction()
		EXIT
		endif
		next nParcela

		END Transaction*/
	endif
	restArea(aArea)
return lRet



static Function fIncCond(Filial, cNum,cFornece,cLoja)
	local lRet := .T.
	local nParcela := 1
	local aArea := GetArea()
	local cForNom := ""
	local cNat := ""
	local dDtEmi



	aRet := fCarSC7(Filial, cNum,cFornece,cLoja)

	if lValZerado
		restArea(aArea)
		return 
	endif

	if Empty(aRet)
		MsgStop("Erro ao calcular as parecelas. Filial: "+alltrim(Filial)+" Pedido: "+alltrim(cNum)+" Fornecedor: "+alltrim(cFornece)+" Loja: "+alltrim(cLoja),"Erro ao Calcular as Parcelas(fIncCond)")
		restArea(aArea)
		return .F.
	endif

	aParce := aRet[1]
	dDtEmi := aRet[2]


	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))//A2_FILIAL, A2_COD, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
	if SA2->(DbSeek(xFilial("SA2")+cFornece+cLoja))
		cForNom := SA2->A2_NOME
		cNat := SA2->A2_NATUREZ
	endif

	if Empty(aParce)
		MsgStop("Erro ao processar condicao de pagamento.","Parametro vazio aParce(fIncCond)")
		return .F.
	endif


	BEGIN Transaction

		for nParcela := 1 to Len(aParce)

			if !ZZ5->(DbSeek(Filial + cNum  + strzero(nParcela,3,0) + cFornece + cLoja ))

				RecLock("ZZ5",.T.)
				ZZ5->ZZ5_FILIAL := Filial
				ZZ5->ZZ5_NUM := cNum
				ZZ5->ZZ5_PARCELA := strzero(nParcela,3,0)
				ZZ5->ZZ5_FORNECE := cFornece
				ZZ5->ZZ5_LOJA := cLoja
				ZZ5->ZZ5_NOMFOR := cForNom
				ZZ5->ZZ5_NATURE := cNat
				ZZ5->ZZ5_VALOR := aParce[nParcela][2]
				ZZ5->ZZ5_EMISSAO := dDtEmi
				ZZ5->ZZ5_VENCTO := aParce[nParcela][1]
				ZZ5->ZZ5_VENCRE := DataValida(aParce[nParcela][1],.T.)
				MsUnlock()

			else
				MsgStop("Nao e possivel incluir as parcelas, parcelas do pedido ja existem no sistema.","Pedido ja Existe(fIncCond)")
				lRet := .F.
				DisarmTransaction()
				EXIT
			endif
		next nParcela

	END Transaction

	restArea(aArea)
return lRet

static Function fExcCond(Filial, cNum,cFornece,cLoja)
	local lRet := .T.
	local aArea := GetArea()


	if ZZ5->(DbSeek(Filial + cNum))
		BEGIN Transaction
			while ZZ5->(!EoF());
			.AND. ZZ5->(ZZ5_FILIAL + ZZ5_NUM) == (Filial + cNum)
				RecLock("ZZ5",.F.)
				ZZ5->(DBDelete())
				MsUnlock()
				ZZ5->(DbSkip())
			enddo
		END Transaction
	endif

	restArea(aArea)
return lRet


Static Function fCarSC7(Filial, cNum,cFornece,cLoja)
	local TotPed := 0
	local ValIPI := 0
	local ValSOL := 0
	local dEmiss := sToD("")
	local cCond := ""
	local aParce := {}

	local cQuery := ""
	local cEoL :=  chr(13)+chr(10)

	default Filial := ""
	default cNum := ""
	default cFornece := ""
	default cLoja := ""

	if Empty(Filial) .OR. Empty(cNum) .OR. Empty(cFornece) .OR. Empty(cLoja) 
		MsgStop("Erro parametro vazio, verifique os parametros da funcao.","Parametro Vazio (fIncCond)")
		return {}
	endif

	cQuery := "SELECT SC7.C7_DATPRF,SC7.C7_COND,SC7.C7_QUANT, SC7.C7_QUJE,SC7.C7_PRECO, SC7.C7_EMISSAO,SC7.C7_VALIPI,SC7.C7_VALSOL" + cEoL
	cQuery += "FROM "+ RetSqlName("SC7")+ " SC7 " + cEoL
	cQuery += "WHERE SC7.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND SC7.C7_FILIAL = '"+Filial+"'" + cEoL
	cQuery +=  "AND SC7.C7_FORNECE = '"+cFornece+"' AND SC7.C7_LOJA = '"+cLoja+"'" + cEoL
	cQuery += "AND SC7.C7_NUM = '"+cNum+"'" + cEoL


	MemoWrite("C:\temp\fCondPC.sql",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("CARSC7") > 0
		CARSC7->(DbCloseArea())
	endif



	TcQuery cQuery New Alias "CARSC7"

	while CARSC7->(!EoF())
		dEmiss 	:= sToD(CARSC7->C7_DATPRF)
		cCond 	:= CARSC7->C7_COND
		TotPed	+= (CARSC7->C7_QUANT - CARSC7->C7_QUJE)*CARSC7->C7_PRECO //Montar saldo do pedido
		ValIPI 	+= CARSC7->C7_VALIPI
		ValSOL 	+= CARSC7->C7_VALSOL
		CARSC7->(DbSkip())
	enddo

	if TotPed == 0
		lValZerado := .T.
		return 
	endif

	/*
	TotPed – Valor total a ser parcelado
	cCond – Código da condição de pagamento
	ValIPI – Valor do IPI, destacado para condição que obrigue o pagamento do IPI na 1ª parcela
	dEmiss – Data inicial para considerar
	ValSOL - Valor ICMS Solidario
	Retorna
	aRet – Array de retorno ( { {VENCTO,VALOR} , … } )
	*/
	aParce := Condicao(TotPed,cCond,ValIPI,dEmiss,ValSOL)

return {aParce,dEmiss}
