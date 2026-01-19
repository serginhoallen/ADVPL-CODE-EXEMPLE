#Include 'Protheus.ch'

User Function FB902CNT(aParcela,aHeader,aColsParc,aHeadParc)
Local aRetorno	:= {}
Local nPosVl1	:= aScan(aHeader,{|x| x[02] == "CNF_VLPREV" }) 
Local nPosVl2	:= aScan(aHeader,{|x| x[02] == "CNF_VLREAL" })
Local nPosVl3	:= aScan(aHeader,{|x| x[02] == "CNF_SALDO" })
Local aPergs	:= {}
Local aRet		:= {}
Local nPercent	:= CN9->CN9_MPERCR

//aAdd( aPergs ,{1,"% Real"       , nPercent, "@e 999.9999",'.T.',"" ,'.T.', 30, .T.})

//IF ParamBox(aPergs ,"% Real Cronograma Financeiro",@aRet,,,,,,,,.F.,)
	//nPercent := aRet[01]/100
	nPercent := nPercent / 100
	
	For _xii := 1 to Len(aParcela)
		aParcela[_xii,nPosVl1] *= nPercent
		aParcela[_xii,nPosVl2] *= nPercent
		aParcela[_xii,nPosVl3] *= nPercent
	Next

//Endif

aRetorno := {aParcela,aHeader,aColsParc,aHeadParc}

Return aRetorno

