#include 'totvs.ch'

/*/{Protheus.doc} FA100OKP
O ponto de entrada FA100OKP sera utilizado para bloquear a inclusao de movimentos a pagar na rotina Movimentos Bancarios. 
Se o retorno for verdadeiro, o movimento sera realizado normalmente, caso contrario nao haverá inclusao do movimento. Retorno lógico.
@type function
@author bruno.silva
@since 23/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FA100OKP()
	Local lRet := .T.					
	Local aArea    := GetArea()			
		
	//SE SED CONTA SE A CONTA CONTABIL ESTIVER COMO OBRIGA SIM, EXIGE CENTRO DE CUSTO
	
	dbSelectArea("CT1")
	CT1->(dbSetOrder(1))
	
	dbSelectArea("SED")
	SED->(dbSetOrder(1))
	
	If SED->(dbSeek(xFilial("SED") + M->E5_NATUREZ ))
		If CT1->(dbSeek(xFilial("CT1") + SED->ED_CONTA ))
			If CT1->CT1_CCOBRG = "1" .and. Empty(M->E5_CCUSTO) .and. M->E5_RATEIO == "N"
				MsgAlert("O campo Centro de Custo deve ser preenchido.","ATENÇÃO")
				lRet := .F.						
			EndIf
		EndIf	
	EndIf			
		
 	//E2_NATUREZ (ED_CONTA == "4") Exige E2_CONTAD
	RestArea(aArea)
Return lRet
