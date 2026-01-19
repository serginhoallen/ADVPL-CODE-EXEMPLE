#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
#Include "tbiconn.ch"

USER FUNCTION DW_DESC(_NumPed)

LOCAL _nItens  := 0

//TRATAMENTO PARA BONIFICACAO E INDENIZACAO DE PRODUTOS
_aAreaT99 := GetArea()
DbSelectArea("SC5")
DbSetOrder(1)
dbGOTOP()

If DbSeek(xFilial("SC5")+_NumPed)
	
	_aAreaT98 := GetArea()

	DbSelectArea("SC6")
	DbSetOrder(1)
	DbGOTOP()
	DbSeek(xFilial("SC6")+_NumPed)
	Do While !EOF() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_NumPed
		_nItens := _nItens + 1
		DbSelectArea("SC6")
		DbSkip()
	ENDDO


	DbSelectArea("SC6")
	DbSetOrder(1)
	DbGOTOP()
	DbSeek(xFilial("SC6")+_NumPed)
	Do While !EOF() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_NumPed
		
		//NAO APLICA OS DESCONTOS AOS ITENS BONIFICADOS
		If ALLTRIM(SC6->C6_CF) != "5910"
		
			//DESCONTO - CLIENTE
			If SC5->C5_DESC1 > 0  
				
				_nVDesCli := (SC6->C6_PRUNIT - SC6->C6_PRCVEN)
				
				DbSelectArea("SC6")
				Reclock("SC6",.F.)
				SC6->C6_DESCLI := _nVDesCli
				MsUnlock("SC6")

			EndIf
			

			//DESCONTO - CLIENTE - REGRA DE CLIENTE
			If SC5->C5_DESC4 > 0  
															
				DbSelectArea("SC6")
				Reclock("SC6",.F.)
				SC6->C6_DESCLI := ROUND((C6_QTDVEN*C6_PRUNIT)*(SC5->C5_DESC4/100),2)
				MsUnlock("SC6")

			EndIf
			

			//DESCONTO - PROMOCIONAL
			If SC6->C6_DESCONT > 0
				DbSelectArea("SC6")
				Reclock("SC6",.F.)
				SC6->C6_DESPRM := SC6->C6_VALDESC
				Msunlock("SC6")
			EndIf
			
			//DESCONTO - INDENIZACAO
			If SC5->C5_DESCONT > 0 
				DbSelectArea("SC6")
				Reclock("SC6",.F.)
				SC6->C6_DESIND := Round(SC5->C5_DESCONT/_nItens,2)
				Msunlock("SC6")
			EndIf
			
		EndIf
		
		DbSelectArea("SC6")
		DbSkip()
		
	End Do
	RestArea(_aAreaT98)
	
EndIf		
RestArea(_aAreaT99)		

return 
