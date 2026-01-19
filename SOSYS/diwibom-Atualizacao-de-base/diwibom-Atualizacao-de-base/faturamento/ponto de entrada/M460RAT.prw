#include "RWMAKE.CH"
#include "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ M460RAT  ³ Autor ³ GUSTAVO CORNELLI      ³ Data ³ Fev/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada nos rateios da nf saida.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Ajustes na nota fiscal apos a sua gravacao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function M460RAT()
Local _aRet := aClone(ParamIxb)
Local _aArea := SC6->(GetArea())

//20170608
Local _nTotDesc := 0 
Local _nTotNovo := 0 
Local _nTotal   := 0 //novo total 


//20170608
if Len(_aRet)  > 0
	for _i := 1 to len(_aRet)
		SC6->(DbSetOrder(1))
		If SC6->(DbSeek(xFilial("SC6")+_aRet[_i,1]+_aRet[_i,2]))
		
			_nTotDesc += _aRet[_i,8]
			
			If !ALLTRIM(SC6->C6_CF) $ '5910'
			  	_nTotNovo += _aRet[_i,8] 
			Endif
			
		Endif
	Next
	
	//ajustar nova proporão desconsiderando itens de bonificação
	for _i := 1 to len(_aRet)
		SC6->(DbSetOrder(1))
		If SC6->(DbSeek(xFilial("SC6")+_aRet[_i,1]+_aRet[_i,2]))
		
			If !ALLTRIM(SC6->C6_CF) $ '5910'
				//_aRet[_i,8] := Round((_aRet[_i,8] / _nTotNovo) * _nTotDesc,2) // proporção
				_aRet[_i,8] := Round((_aRet[_i,8] / _nTotNovo) * _nTotDesc,4) // proporção - 20180517
				_nTotal += _aRet[_i,8]
			Else
				_aRet[_i,8] := 0
			Endif
			
		Endif
	Next
	
	
	If _nTotal <> _nTotDesc
	
		If Round(_nTotal, 2) <> Round(_nTotDesc, 2) //20180808
		
			_nDif := _nTotal - _nTotDesc
			If _nDif > 0
				//novo valor fiou maior, tem que diminuir nos itens
				msgAlert("Erro no rateio de desconto. Diferenca: "+Alltrim(str(_nDif)) , "Pedido "+ _aRet[1,1])
			Else
				//novo valor ficou menor, tem que diminuir nos itens
				msgAlert("Erro no rateio de desconto. Diferenca: "+Alltrim(str(_nDif)) , "Pedido "+ _aRet[1,1])
			Endif
		
		Endif
			
	Endif	

Endif



RestArea(_aArea)
Return _aRet
