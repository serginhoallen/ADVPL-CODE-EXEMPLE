#include "rwmake.ch"

// Programa: ML_DESC
// Autor...: Alexandre Dalpiaz
// Data....: 03/06/03
// Funçao..: Gatilhos para calculo do desconto promocional
//  paramixb[1] - tipo da funcao : 1=DESCONTO MATA410/ 2=VAL DESC MATA410 / 3=DESCONTO PALM / 4= VAL DESC PALM / 5 - COD PROMO
//          [2] - codigo do produto
//		   	[3] - quantidade vendida
//			[4] - preco de venda
//          [5] - TES

//20130829 - Função modificada para retornar também o código da promoção utilizada

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
User Function ML_DESC()
	///////////////////////
	
	
	//20130829
	Local _cCodPromo := ""
	Local nPosTes := 0
	Local _aAlias := GetArea()
	Local _nRet := 0
	
	Local _cGrupo := RetField('SB1',1,xFilial('SB1')+paramixb[2],'B1_GRUPO')
	Local _cSubGp := RetField('SB1',1,xFilial('SB1')+paramixb[2],'B1_SUBGPO')
	
	//20150430 -- se não gerar duplicada, não aplica o desconto promocional
	If Len(paramixb) == 5
		_cDuplic := RetField('SF4',1,xFilial('SF4')+paramixb[5],'F4_DUPLIC')
	Else
		nPosTes := aScan(aHeader, {|x| AllTrim(x[2])=="C6_TES"}) 
		_cDuplic := RetField('SF4',1,xFilial('SF4')+aCols[n][nPosTes],'F4_DUPLIC')
	Endif
	
		
	If _cDuplic <> "S"
		
		_nRet      := 0
		_cValPer   := 0
		_cCodPromo := ""
		
	Else
		
		
		DbSelectArea('SZ3')
		DbSetOrder(2)
		
		If DbSeek(xFilial('SZ3') + SA1->A1_COD + SA1->A1_LOJA,.f.)
			
			Do While !eof() .and. SA1->A1_COD + SA1->A1_LOJA == SZ3->Z3_CLIENTE + SZ3->Z3_LOJA .and. _nRet == 0
				
				If SZ3->Z3_INICIO <= dDataBase .and. SZ3->Z3_FIM >= dDataBase
					
					If empty(SZ3->Z3_PRODUTO) .and. (SZ3->Z3_GRUPO == _cGrupo .or. SZ3->Z3_SUBGPO == _cSubGp)
						_nRet    := SZ3->Z3_VALOR
						_cValPer := SZ3->Z3_VALPER
						_cCodPromo := SZ3->Z3_CODIGO
						Exit
					ElseIf alltrim(paramixb[2]) == alltrim(SZ3->Z3_PRODUTO) .and. empty(SZ3->Z3_GRUPO + SZ3->Z3_SUBGPO)
						_nRet    := SZ3->Z3_VALOR
						_cValPer := SZ3->Z3_VALPER
						_cCodPromo := SZ3->Z3_CODIGO
						Exit
					EndIf
					
				EndIf
				
				DbSkip()
				
			EndDo
			
		EndIf
		
		
		DbSelectArea('SZ3')
		DbSetOrder(3)
		
		If _nRet == 0 .and. DbSeek(xFilial('SZ3') + SA1->A1_GRPVEN, .f.) .and. !empty(SA1->A1_GRPVEN)
			
			Do While !eof() .and. SA1->A1_GRPVEN == SZ3->Z3_GRPCLI .and. _nRet == 0
				
				If SZ3->Z3_INICIO <= dDataBase .and. SZ3->Z3_FIM >= dDataBase
					
					If alltrim(paramixb[2]) == alltrim(SZ3->Z3_PRODUTO) .and. empty(SZ3->Z3_GRUPO + SZ3->Z3_SUBGPO)
						_nRet    := SZ3->Z3_VALOR
						_cValPer := SZ3->Z3_VALPER
						_cCodPromo := SZ3->Z3_CODIGO
						Exit
					ElseIf empty(SZ3->Z3_PRODUTO) .and. (SZ3->Z3_GRUPO == _cGrupo .or. SZ3->Z3_SUBGPO == _cSubGp)
						_nRet    := SZ3->Z3_VALOR
						_cValPer := SZ3->Z3_VALPER
						_cCodPromo := SZ3->Z3_CODIGO
						Exit
					EndIf
					
				EndIf
				
				DbSkip()
				
			EndDo
			
		EndIf
		
	Endif
	
	If (paramixb[1] == 1) .and. _nRet > 0
		If _cValPer == 'V'
			_nRet     := Round((100 *  _nRet )/ (paramixb[3] * paramixb[4]),2)
			_nDescont := _nRet
		EndIf
		
		RestArea(_aAlias)
		Return(_nRet)
		
	Elseif (paramixb[1] == 1) .and. _nRet == 0
		
		RestArea(_aAlias)
		Return(_nRet)
		
	endif
	
	
	if (paramixb[1] == 5)
		if _nRet == 0
			_cCodPromo := space(6)
		Endif
		//msgalert(_cCodPromo)
		RestArea(_aAlias)
		Return(_cCodPromo)
		
	Endif
	
	RestArea(_aAlias)
	
Return(_nRet)



//função igual a ML_DESC que retorna o código da promoção utilizado
//  paramixb[1] - tipo da funcao : 1=DESCONTO MATA410/ 2=VAL DESC MATA410 / 3=DESCONTO PALM / 4= VAL DESC PALM / 5 - COD PROMO
//          [2] - codigo do produto
//		   	[3] - quantidade vendida
//			   [4] - preco de venda

User Function ML_DESC2()
	
	
	Local _cCodPromo := ""
	Local _nCod := 0
	
	_nCod := ExecBlock('ML_DESC',.F.,.F.,{5,paramixb[2], paramixb[3], paramixb[4]})
	
Return _cCodPromo

