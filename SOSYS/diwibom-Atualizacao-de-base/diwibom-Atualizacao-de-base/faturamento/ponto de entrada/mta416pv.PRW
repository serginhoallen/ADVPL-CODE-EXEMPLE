#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MTA416PV ³ Autor ³ Gustavo Cornelli      ³ Data ³ 24.01.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada na geração da linha do PV a partir do orç.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function MTA416PV
Local _nItem := ParamIxb       
Local _nPosQtd  := aScan(_aHeader, {|x| AllTrim(x[2])=="C6_QTDVEN"})                                                                       
Local _nPosVal  := aScan(_aHeader, {|x| AllTrim(x[2])=="C6_VALOR"}) 

//msgalert("MTA416PV")
If _nItem == 1 // só faz para o primeiro item
	SA1->(DbSetOrder(1))
	If SA1->(dbSeek(xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA))
		M->C5_NOMCLI := SA1->A1_NOME
	Endif
	
	//20170323 - Preencher a transportadora
	M->C5_TRANSP := "000031"
	
Endif


//20130919 - Alteração para validar os itens de pedidos dos funcionários, apenas itens aptos a faturar, serão levados para o pedido.
dbSelectArea( "SB2" )
dbSeek( xFilial("SB2") + SCK->CK_PRODUTO + SCK->CK_LOCAL)
_nQtdDisp := sb2 -> b2_qatu
_nQtdLib  := 0 
_nQuant   := SCK->CK_QTDVEN
_nPrcVen  := SCK->CK_PRCVEN 

If _nQtdDisp > 0
	if _nQuant > _nQtdDisp
		_nQtdLib := _nQtdDisp
	else
		_nQtdLib := _nQuant
	endif
Else
   _nQtdLib := 0
EndIf

if _nQtdLib == 0                        

	_acols[_nItem][len(_aCols[1])] :=  .T. //deleta a linha no pedido
	
	Reclock("SCK",.f.)
	SCK->CK_OBS    := "Sld Dis.: "+alltrim(str(_nQtdLib))  
	SCK->CK_ELIPED := "S" 
	MsUnlock()
 
Else
	Reclock("SCK",.f.)
	if _nQtdLib <> _nQuant
		
		SCK->CK_OBS := "Sld Dis.: "+alltrim(str(_nQtdLib))     
		SCK->CK_QTDSOL := SCK->CK_QTDVEN 
		SCK->CK_QTDVEN :=  _nQtdLib
		SCK->CK_VALOR  := _nQtdLib * _nPrcVen        
		
		_acols[_nItem][_nPosQtd] :=  _nQtdLib
		_acols[_nItem][_nPosVal] :=  _nQtdLib * _nPrcVen   
	Else
	
		SCK->CK_QTDSOL := SCK->CK_QTDVEN 
					
	Endif
	MsUnlock()
		
Endif       

Return