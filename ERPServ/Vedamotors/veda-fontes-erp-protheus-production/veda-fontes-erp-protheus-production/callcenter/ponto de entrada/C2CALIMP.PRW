#include "rwmake.ch"

User Function C2CALIMP()

	Local nRet := 0                     
	Local aArea := GetArea()


	nPosPrd := aScan(aHeader,{|x| alltrim(x[2]) == 'UB_PRODUTO'	})
	nPostes := aScan(aHeader,{|x| alltrim(x[2]) == 'UB_TES'		})
	nPosQtd := aScan(aHeader,{|x| alltrim(x[2]) == 'UB_QUANT'	})
	nPosPrc := aScan(aHeader,{|x| alltrim(x[2]) == 'UB_VRUNIT'	})
	nPosDes := aScan(aHeader,{|x| alltrim(x[2]) == 'UB_VALDESC'	})
	nPosTot := aScan(aHeader,{|x| alltrim(x[2]) == 'UB_VLRITEM'	})

	// Posiciona-se no Pedido de Venda  
	_tipo := 'C'

//	MaFisIni(	M->UA_CLIENTE,;
//				M->UA_LOJA,;
//				_tipo,;
//				"N",;
//				Posicione("SA1",1,xFilial("SA1")+M->UA_CLIENTE+M->UA_LOJA,"A1_TIPO"),;
//				MaFisRelImp("MTR700",{"SC5","SC6"}),,,"SB1","MTR700")

//	MaFisAdd( 	aCols[n][nPosPrd],;
//				aCols[n][nPosTes],;
//				aCols[n][nPosQtd],;
//				aCols[n][nPosPrc],;
//				aCols[n][nPosDes],;
//				"",;
//				"",;
//				0,;
//				0,;
//				0,;
// 				0,;
//				0,;
//				aCols[n][nPosTot],;
//				0,;
//				0,;
//				0)

	_nValIpi := MaFisRet(n,"IT_VALIPI" )
	_nValSol := MaFisRet(n,"IT_VALSOL" )

//	MaFisEnd()          
	
	nRet := aCols[n][nPosTot] + _nValIpi + _nValSol

	RestArea(aArea)

Return( nRet )
