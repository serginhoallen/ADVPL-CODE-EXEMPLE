#include 'totvs.ch'

/*/{Protheus.doc} FB105COM
Atualiza o campo C1_SDAPROV (Data Aprovação) de todos os itens da Solicitaçao de Compra.
@author Bruno Silva
@since 07/12/2016
@version 1.0
@param cNumSC, character, Numero da SC.
@param dDtAprov, data, Data da Aprovação.
@param _nRecNo, Numerico, Recno do registro da SC1.
@table SC1
/*/
User Function FB105COM(cNumSC,dDtAprov,_nRecNo)	
	Local aAreaSC1 := SC1->(GetArea())		
	
	dbSelectArea("SC1")
	SC1->(dbGoTo(_nRecNo))
	If SC1->(RecNo()) == _nRecNo .and.  SC1->C1_NUM == cNumSC
		RecLock("SC1",.F.)		
		SC1->C1_SDAPROV := dDtAprov
		//	Alterado por Dario Jr, em 28/12/2017 - Faltava o Unlock na tabela SC1
		MsUnlock()
		//	Término de: Alterado por Dario Jr, em 28/12/2017 - Faltava o Unlock na tabela SC1
	EndIf					
		
	RestArea(aAreaSC1)
Return