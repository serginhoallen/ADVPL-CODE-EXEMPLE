#Include 'Protheus.ch'
 
/*
* Funcao				: AMBAPACF 
* Autor				: DANIEL TORNISIELO
* Data				: 16/11/2016
* Observacoes		: Permite ou não o usuário alterar o campo DTR_VALFRE
*/   
User function AMBAPACF()
	Local lRet 		:= .F.
	
	If __cUserID $ SuperGetMv("ZZ_USERHIF",.f.,'000000')
		lRet := .T.
	EndIf
	
Return(lRet)	