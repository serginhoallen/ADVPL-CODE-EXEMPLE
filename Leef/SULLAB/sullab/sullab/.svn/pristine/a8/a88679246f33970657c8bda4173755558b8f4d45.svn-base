#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"  
#include "FWMVCDEF.CH"          

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | PE_FATA300  | Autor | Samuel Schneider | Data 19/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Ponto de Entrada Rotina CRMA110(Cad.Oportunidade MVC).     ||
||-------------------------------------------------------------------------||
|| Sintaxe   | PE_FATA300()                                                ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function FATA300()   

	Local aParam := PARAMIXB
	Local xRet   := .T.
	Local nOper  := 0  
	Local aADY   := ADY->(GetArea())
	Local lValid := .F.

	If aParam <> NIL    
	
	  oObj     := aParam[1]
	  cIdPonto := aParam[2]
	  cIdModel := aParam[3]  
	  nOper    := oObj:GetOperation()
	  lIsGrid := (Len(aParam) > 3) 

		If cIdPonto == "FORMLINEPOS" 
			dbSelectArea('ADY')
				dbSetOrder(2)
				If dbSeek(xFilial('ADY')+AD1->AD1_NROPOR+AD1->AD1_REVISA)
					do While ADY->(!Eof()) .and. AD1->AD1_FILIAL+AD1->AD1_NROPOR+AD1->AD1_REVISA ==;
												xFilial('ADY')+ADY->ADY_OPORTU+ADY->ADY_REVISA	
				  	If ADY->ADY_BLOPRI == 'B' 
						   xRet := .F.
											
							 cMsg := 'Proposta bloqueada.' + CRLF
               cMsg += 'Oportunidade não pode ser alterada ou excluida existem propostas não liberadas' + CRLF
            	 Help(NIL ,NIL, 'B L O Q U E I O',NIL , cMsg, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Contate o setor Responsavel ou aguarde a liberação da Proposta"})
          
							 Exit
						EndIf
									
						ADY->(dbSkip())
					EndDo
				EndIf
			RestArea(aADY)
		EndIf
    /*
		If cIdPonto == "FORMPRE"
    	    cTipo  := aParam[4]
    	    cCampo := aParam[5]  
			If valtype(cTipo) == 'C' 
    	    If cTipo == 'CANSETVALUE' .AND. ALLTRIM(cCampo) $ ("AD1_PROVEN.AD1_FCS.AD1_FCI") .and. nOper == MODEL_OPERATION_UPDATE   
    	    	lValid := .T.
    	    ElseIf cTipo == 'SETVALUE' .AND. ALLTRIM(cCampo) $ ("AD1_PROVEN") .and. nOper == MODEL_OPERATION_UPDATE
						lValid := .T.
					EndIf
					
					If lValid
						dbSelectArea('ADY')
							dbSetOrder(2)
							If dbSeek(xFilial('ADY')+AD1->AD1_NROPOR+AD1->AD1_REVISA)
								do While ADY->(!Eof()) .and. AD1->AD1_FILIAL+AD1->AD1_NROPOR+AD1->AD1_REVISA ==;
																						xFilial('ADY')+ADY->ADY_OPORTU+ADY->ADY_REVISA	
									If ADY->ADY_BLOPRI == 'B' 
											xRet := .F.
											
											cMsg := 'Proposta bloqueada.' + CRLF
                		  cMsg += 'Oportunidade não pode ser alterada ou excluida existem propostas não liberadas' + CRLF
            				  Help(NIL ,NIL, 'B L O Q U E I O',NIL , cMsg, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Contate o setor Responsavel ou aguarde a liberação da Proposta"})
          
											Exit
									EndIf
									
									ADY->(dbSkip())
									EndDo
							EndIf
							RestArea(aADY)
					EndIf
    	 EndIf
		EndIf*/
  EndIf 
  
Return xRet   
