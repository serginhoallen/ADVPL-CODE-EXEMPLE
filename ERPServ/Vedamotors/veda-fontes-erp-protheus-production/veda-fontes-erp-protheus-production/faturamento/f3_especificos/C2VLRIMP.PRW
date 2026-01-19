#include "rwmake.ch"

User function C2VLRIMP()

	Local nRet := 0
	Local lRot := FunName() == "MATA410"

	nPosPrd := aScan(aHeader,{|x| alltrim(x[2]) == IIF(lRot, 'C6_PRODUTO'	, 'CK_PRODUTO')})
	nPostes := aScan(aHeader,{|x| alltrim(x[2]) == IIF(lRot, 'C6_TES'		, 'CK_TES')})
	nPosQtd := aScan(aHeader,{|x| alltrim(x[2]) == IIF(lRot, 'C6_QTDVEN'	, 'CK_QTDVEN')})
	nPosPrc := aScan(aHeader,{|x| alltrim(x[2]) == IIF(lRot, 'C6_PRCVEN'	, 'CK_PRCVEN')})
	nPosDes := aScan(aHeader,{|x| alltrim(x[2]) == IIF(lRot, 'C6_VALDESC'	, 'CK_VALDESC')})
	nPosTot := aScan(aHeader,{|x| alltrim(x[2]) == IIF(lRot, 'C6_VALOR'		, 'CK_VALOR')})

	// Posiciona-se no Pedido de Venda  
	_tipo := 'C'
	if lRot .And. M->C5_TIPO $ "DB"
		_tipo := 'F'
	endif

	MaFisIni(	IIF(lRot, M->C5_CLIENTE,M->CJ_CLIENTE),;
				IIF(lRot, M->C5_LOJACLI,M->CJ_LOJA),;
				_tipo,;
				IIF(lRot,M->C5_TIPO,"N"),;
				IIF(lRot, M->C5_TIPOCLI,Posicione("SA1",1,xFilial("SA1")+M->CJ_CLIENTE+M->CJ_LOJA,"A1_TIPO")),;
				MaFisRelImp("MTR700",{"SC5","SC6"}),,,"SB1","MTR700")


//				IIF(lRot, aCols[n][nPosDes],TMP1->CK_VALDESC),;
	MaFisAdd( 	IIF(lRot, aCols[n][nPosPrd],TMP1->CK_PRODUTO),;
				IIF(lRot, aCols[n][nPosTes],TMP1->CK_TES),;
				IIF(lRot, aCols[n][nPosQtd],TMP1->CK_QTDVEN),;
				IIF(lRot, aCols[n][nPosPrc],TMP1->CK_PRCVEN),;
				0,;
				"",;
				"",;
				0,;
				0,;
				0,;
				0,;
				0,;
				IIF(lRot, aCols[n][nPosTot],TMP1->CK_VALOR),;
				0,;
				0,;
				0)

	_nValIpi := MaFisRet(1,"IT_VALIPI" )
	_nValSol := MaFisRet(1,"IT_VALSOL" )
	
	MaFisEnd()          
	
	nRet := IIF(lRot,aCols[n][nPosTot], TMP1->CK_VALOR) + _nValIpi + _nValSol

return( nRet )
