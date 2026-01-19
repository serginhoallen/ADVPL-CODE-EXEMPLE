#include 'totvs.ch'

/*/{Protheus.doc} FA050INC
O ponto de entrada FA040INC sera utilizado na validacao da TudoOk na inclusao do contas a receber.
@type function
@author Bruno Silva
@since 23/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FA050INC()
	Local lRet := .T.	
	Local aArea    := GetArea()
	
	//SE SED CONTA SE A CONTA CONTABIL ESTIVER COMO OBRIGA SIM, EXIGE CENTRO DE CUSTO
	
	dbSelectArea("CT1")
	CT1->(dbSetOrder(1))
	
	dbSelectArea("SED")
	SED->(dbSetOrder(1))
	
	If SED->(dbSeek(xFilial("SED") + M->E2_NATUREZ ))
		If CT1->(dbSeek(xFilial("CT1") + SED->ED_CONTA ))
			If CT1->CT1_CCOBRG = "1" .and. Empty(M->E2_CCUSTO) .and. M->E2_RATEIO == "N"
				MsgAlert("O campo Centro de Custo deve ser preenchido.","ATENÇÃO")
				lRet := .F.						
			EndIf
		EndIf	
	EndIf					
		
 //E2_NATUREZ (ED_CONTA == "4") Exige E2_CONTAD
	RestArea(aArea)
Return lRet