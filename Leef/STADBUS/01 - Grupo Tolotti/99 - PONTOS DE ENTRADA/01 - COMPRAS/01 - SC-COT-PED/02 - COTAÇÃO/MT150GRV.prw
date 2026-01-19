#include 'totvs.ch'

/*/{Protheus.doc} MT150GRV
Function A150Grava() - Responsável por efetuar a atualização das cotações de compra. 
APOS GRAVACAO DO SC8
@type function
@author totvs
@since 30/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MT150GRV()

	Local _nOpc := PARAMIXB[1] //2-INclusao Novo Participante
	Local aArea	:= GetArea()
	Local _cNumCot := SC8->C8_NUM
	/*
	
	If _nOpc == 2
		SC8->(dbSetOrder(1))
		SA2->(dbSetOrder(1))
		
		SC8->(dbSeek(xFilial("SC8") + _cNumCot))
		While SC8->(C8_FILIAL + C8_NUM) == xFilial("SC8") + _cNumCot
			If SA2->(dbSeek(xFilial("SA2") + SC8->(C8_FORNECE + C8_LOJA)))			
				RecLock("SC8",.F.)
				Cort 
				SC8->C8_MAILCOT := ""
				MsUnlock()
			EndIf	
			SC8->(dbSkip())
		EndDo
	
	EndIf
	
	Alert(_nOpc)
	
	Alert(SC8->C8_NUM)
	
	*/

	RestArea(aArea)
Return