#Include "Protheus.ch"

#Define CRLF Chr(13)+Chr(10)

*------------------------------*
// VALIDANDO DATA DE ADMISSAO //
*------------------------------*

User Function fVldDtAdm()

Local lRet			:= .T.    

//If Inclui - Condição apenas para as inclusões

	If M->RA_ADMISSA > (date() + 5)
		lRet := .F.
	EndIf
	 
	If M->RA_ADMISSA < (date() - 5)
		lRet := .F.
	EndIf 

//EndIf                            

If !lRet
	MsgStop("Data de Admissao nao permitida !")
EndIf                                                                    

Return(lRet)