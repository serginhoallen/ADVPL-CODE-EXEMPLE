#INCLUDE "TOPCONN.CH"
#include "protheus.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fRatSC7  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/23 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para calcular o rateio na SC7 dos itens para fluxo de ¦¦¦
¦¦¦caixa																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fRatSC7(Filial,cNum,cFornece,cLoja)


	local aArea := GetArea()
	local PerTot := 0
	local ValFin := 0
	local PerItem := ROUND(0,8)
	local lRet := .T.
	local xCount := 1

	local aIRateio := {}

	default Filial := ""
	default cNum := ""
	default cFornece := ""
	default cLoja := ""

	DbSelectArea("SC7")
	SC7->(DbSetOrder(3))//C7_FILIAL, C7_FORNECE, C7_LOJA, C7_NUM, R_E_C_N_O_, D_E_L_E_T_

	SC7->(DbGoTop())

	if(SC7->(DbSeek(Filial + cFornece + cLoja+ cNum )))
		while SC7->(!EoF());
		.AND. (SC7->(C7_FILIAL + C7_FORNECE + C7_LOJA + C7_NUM) == Filial + cFornece + cLoja+ cNum  )
			aAdd(aIRateio,{SC7->C7_ITEM,SC7->C7_SEQUEN,SC7->C7_TOTAL})	
			ValFin += SC7->C7_TOTAL
			SC7->(DbSkip())
		enddo

		if Empty(aIRateio)
			restArea(aArea)
			return
		endif

		for xCount := 1  to Len(aIRateio)
			PerItem :=   (ROUND(aIRateio[xCount][3]/ValFin,8)) 
			aAdd(aIRateio[xCount],PerItem) 
			PerTot += PerItem 	
		next xCount

		if(TRANSFORM( PerTot,"@R 9.99999999" ) <> TRANSFORM( 1,"@R 9.99999999" ))//Percentual total tem que ser igual a 1 (100%)
			aIRateio := U_fAjuPer(aIRateio,PerTot,1)
		endif
	else
		MsgStop("Erro Filial: "+Filial+" Serie: "+cSerie+" Documento: "+cDocumento+" Fornecedor: "+cFornece+" Loja: "+cLoja,"Documento nao encontrado (fRatNatureza)")
		lRet := .F.
	endif

	PerTot := 0
	for xCount := 1 to Len(aIRateio)
		PerTot += aIRateio[xCount][4]
	next xCount

	if(TRANSFORM( PerTot,"@R 9.99999999" ) <> TRANSFORM( 1,"@R 9.99999999" ))
		MsgStop("Erro calculo dos percentuais do rateio por natureza. Total diferente de 100%. Total : "+TRANSFORM( PerTot,"@R 9.999999" ),"Erro Calculo Percentual (fAjuRat)")
		restArea(aArea)
		return
	endif

	SC7->(DbSetOrder(1))//C7_FILIAL, C7_NUM, C7_ITEM, C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_
	SC7->(DbGotop())

	BEGIN Transaction
		for xCount := 1 to Len(aIRateio)
			if SC7->(DbSeek(Filial + cNum + aIRateio[xCount][1] + aIRateio[xCount][2]))
				RecLock("SC7",.F.)
				SC7->C7_XRATNAT :=  aIRateio[xCount][4]
				MsUnlock()
			else
				lRet := .F. 
				DisarmTransaction()
				EXIT
			endif
		next xCount
	END Transaction

	for xCount := 1 to Len(aIRateio)
		fRatSCH(Filial,cNum,cFornece,cLoja,aIRateio[xCount][1],aIRateio[xCount][4])
	next xCount 

	restArea(aArea)
return

static function fRatSCH(Filial,cNum,cFornece,cLoja,C7Item,C7Rateio)
	local aArea := GetArea()
	local aRateio := {}
	local CHRateio := ROUND(0,8)
	local xCount := 1
	local percTot := 0

	DbSelectArea("SCH")
	SCH->(DbSetOrder(1))//CH_FILIAL, CH_PEDIDO, CH_FORNECE, CH_LOJA, CH_ITEMPD, CH_ITEM, R_E_C_N_O_, D_E_L_E_T_


	if SCH->(DbSeek(Filial+cNum+cFornece+cLoja+C7Item))
		while SCH->(!EoF());
		.AND. SCH->(CH_FILIAL+CH_PEDIDO+CH_FORNECE+CH_LOJA+CH_ITEMPD) == Filial+cNum+cFornece+cLoja+C7Item
			CHRateio := round(C7Rateio*(SCH->CH_PERC/100),8)
			aAdd(aRateio,{C7Item,CH_ITEM,"",CHRateio})
			percTot += CHRateio
			SCH->(DbSkip())
		enddo
	else
		restArea(aArea)
		return
	endif

	if(TRANSFORM( percTot,"@R 9.99999999" ) <> TRANSFORM(C7Rateio,"@R 9.99999999" ))
		aRateio := u_fAjuPer(aRateio,percTot,C7Rateio)
	endif

	percTot := 0
	for xCount := 1 to Len(aRateio)
		percTot += aRateio[xCount][4]
	next xCount

	if(TRANSFORM( percTot,"@R 9.99999999" ) <> TRANSFORM( C7Rateio,"@R 9.99999999" ))
		cMsg := "Erro calculo dos percentuais do rateio por natureza (SCH Classe Valor). Total diferente de 100%. Total : "+TRANSFORM( PerTot,"@R 9.999999" ) + cEoL
		cMsg += "Filial: "+Filial+" Pedido: "+cNum+ " Fornecedor: " +cFornece+ " Loja: " +cLoja+cEoL
		MsgStop(cMsg,"Erro Calculo Percentual (fAjuRat)")
		restArea(aArea)
		return
	endif

	SCH->(DbGoTop())

	BEGIN Transaction
		for xCount := 1 to len(aRateio) 
			if SCH->(DbSeek(Filial+cNum+cFornece+cLoja+C7Item+aRateio[xCount][2]))
				RecLock("SCH",.F.)
				SCH->CH_XRATNAT := aRateio[xCount][4]
				MsUnlock()
			else
				DisarmTransaction()
				EXIT
			endif
		next xCount
	END Transaction

	restArea(aArea)
return
