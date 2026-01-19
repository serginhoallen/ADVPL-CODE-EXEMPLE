/*/{Protheus.doc} ProcMnu
Função para acionar qualquer função diretamente
@type function
@version 
@author Rodrigo dos Santos
@since 06/12/2020
@obs github.com/rodrigomicrosiga
@obs roana devops
@obs javb code
@obs www.blacktdn.com.br
@return return_type, return_description
/*/
User Function ProcMnu()
	MsApp():New('SIGACOM')
	oApp:cInternet := NIL
	oApp:CreateEnv()
	PtSetTheme("OCEAN")
	oApp:cStartProg    	:= FwInputBox("Digite o Nome da função que deva ser iniciada. Exemplo: MATA030 , U_XXX ","")
	oApp:lMessageBar	:= .T.
	oApp:cModDesc		:= 'SIGACOM'
	__lInternet 		:= .T.
	lMsFinalAuto 		:= .F.
	oApp:lMessageBar	:= .T.
	oApp:Activate()    
Return
