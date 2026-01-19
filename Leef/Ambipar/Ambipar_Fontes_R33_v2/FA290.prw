#include 'protheus.ch'
#include 'parmtype.ch'

user function FA290()
	Local	_nX 		:= 0
	Local 	_aAreaSe2 	:= SE2->(GetArea())
	Local 	nCol		:= Len(_Clone_aCols[1])
		
		
	//todo - o que tem que fazer é correr _clone buscando registros no SE2 e se achar gravar [8] no acrescimo e no saldo	
	For _nx:=1 To Len(_Clone_aCols)
		If ! _Clone_aCols[_nx,nCol]
			//nValTot += aCols[nx][6]
			// Verifica se o titulo esta cadastrado
			SE2->(DbSetOrder(1))
			If SE2->(DBseek(xFilial("SE2") + _Clone_aCols[_nX][1] + _Clone_aCols[_nX][2] + _Clone_aCols[_nX][3] + _Clone_aCols[_nX][4] + If(mv_par01 == 1,cForn,cFornP) + If(mv_par01 == 1,cLoja,cLojaP)))
				if SE2->E2_ACRESC == 0
					//insere valores do acols de
					RecLock("SE2",.F.)
						E2_ACRESC  := _Clone_aCols[_nX][8]
						E2_SDACRES := _Clone_aCols[_nX][8]
					MsUnLock()
				endif
			Endif
		Endif
	Next _nx	
	RestArea(_aAreaSE2)	
return