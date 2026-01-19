#INCLUDE "TOPCONN.CH"
#include "protheus.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fRatSD1  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/23 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para calcular o rateio na SD1 dos itens para fluxo de ¦¦¦
¦¦¦caixa																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fRatSD1(Filial,cSerie,cDocumento,cFornece,cLoja)

	local aArea := GetArea()
	local PerTot := 0
	local ValFin := 0
	local PerItem := ROUND(0,8)
	local lRet := .T.
	local xCount := 1

	local aIRateio := {}

	default Filial := ""
	default cSerie := ""
	default cDocumento := ""
	default cFornece := ""
	default cLoja := ""

	DbSelectArea("SD1")
	SD1->(DbSetOrder(1))//D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_COD, D1_ITEM, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("SF4")
	SF4->(DbSetOrder(1))//F4_FILIAL, F4_CODIGO, R_E_C_N_O_, D_E_L_E_T_


	SD1->(DbGoTop())

	if(SD1->(DbSeek(Filial + cDocumento + cSerie + cFornece + cLoja)))

		while SD1->(!EoF());
		.AND. (SD1->(D1_FILIAL + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA) == Filial + cDocumento + cSerie + cFornece + cLoja);
		.AND. !Empty(SD1->D1_TES)

			if(SF4->(DbSeek(xFilial("SF4")+ SD1->D1_TES)))
				if(SF4->F4_DUPLIC = 'S')
					aAdd(aIRateio,{SD1->D1_COD,SD1->D1_ITEM,SD1->D1_TOTAL})	//Valor Percentual do Item
					ValFin += SD1->D1_TOTAL
				endif
			else
				MsgStop("Erro TES Codigo: "+alltrim(SD1->D1_TES)+" nao encontrado.","TES nao encontrado (fRatNatureza)")
				lRet := .F.
			endif

			SD1->(DbSkip())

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
			aIRateio := u_fAjuPer(aIRateio,PerTot,1)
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


	BEGIN Transaction
		for xCount := 1 to Len(aIRateio)
			if SD1->(DbSeek(Filial + cDocumento + cSerie + cFornece + cLoja + aIRateio[xCount][1] + aIRateio[xCount][2]))
				RecLock("SD1",.F.)
				SD1->D1_XRATNAT :=  aIRateio[xCount][4]
				MsUnlock()
			else
				lRet := .F. 
				DisarmTransaction()
				EXIT
			endif
		next xCount
	END Transaction

	for xCount := 1 to Len(aIRateio)
		fRatSDE(Filial,cSerie,cDocumento,cFornece,cLoja,aIRateio[xCount][2],aIRateio[xCount][4])
	next xCount 

	restArea(aArea)
return

static function fRatSDE(Filial,cSerie,cDocumento,cFornece,cLoja,D1Item,D1Rateio)
	local aArea := GetArea()
	local aRateio := {}
	local DERateio := ROUND(0,8)
	local xCount := 1
	local percTot := 0
	Local   cEoL          := chr(13)+chr(10)


	DbSelectArea("SDE")
	SDE->(DbSetOrder(1))//DE_FILIAL, DE_DOC, DE_SERIE, DE_FORNECE, DE_LOJA, DE_ITEMNF, DE_ITEM, R_E_C_N_O_, D_E_L_E_T_


	if SDE->(DbSeek(Filial+cDocumento+cSerie+cFornece+cLoja+D1Item))
		while SDE->(!EoF());
		.AND. SDE->(DE_FILIAL+DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA+DE_ITEMNF) == Filial+cDocumento+cSerie+cFornece+cLoja+D1Item
			DERateio := round(D1Rateio*(SDE->DE_PERC/100),8)
			aAdd(aRateio,{D1Item,DE_ITEM,"",DERateio})
			percTot += DERateio
			SDE->(DbSkip())
		enddo
	else
		restArea(aArea)
		return
	endif

	if(TRANSFORM( percTot,"@R 9.99999999" ) <> TRANSFORM(D1Rateio,"@R 9.99999999" ))
		aRateio := u_fAjuPer(aRateio,percTot,D1Rateio)
	endif

	percTot := 0
	for xCount := 1 to Len(aRateio)
		percTot += aRateio[xCount][4]
	next xCount

	if(TRANSFORM( percTot,"@R 9.99999999" ) <> TRANSFORM(D1Rateio,"@R 9.99999999" ))
		cMsg := "Erro calculo dos percentuais do rateio por natureza (SDE Classe Valor). Total diferente de 100%. Total : "+TRANSFORM( PerTot,"@R 9.999999" ) + cEoL
		cMsg += "Filial: "+Filial+" Documento: "+cDocumento+ " Serie: "+cSerie+ " Fornecedor: " +cFornece+ " Loja: " +cLoja+cEoL
		MsgStop(cMsg,"Erro Calculo Percentual (fAjuRat)")
		restArea(aArea)
		return		
	endif

	SDE->(DbGoTop())

	BEGIN Transaction
		for xCount := 1 to len(aRateio) 
			if SDE->(DbSeek(Filial+cDocumento+cSerie+cFornece+cLoja+D1Item+aRateio[xCount][2]))
				RecLock("SDE",.F.)
				SDE->DE_XRATNAT := aRateio[xCount][4]
				MsUnlock()
			else
				DisarmTransaction()
				EXIT
			endif
		next xCount
	END Transaction

	restArea(aArea)
return
