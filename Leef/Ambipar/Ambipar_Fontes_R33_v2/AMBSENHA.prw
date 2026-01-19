#include 'protheus.ch'
#include 'parmtype.ch'

user function AMBSENHA(lIncl,cRot,cChv,cUsr)
	Local	lRet		:=	.F.

	If lIncl
		lRet := fCriaSenha(cRot,cChv,cUsr)
	Else
		lRet := fValSenha(cRot,cChv)
	EndIf
	
return(lRet)


static function fCriaSenha(cRot,cChv,cUsr)
	Local	lRet		:=	.T.
	Local	cSenha		:=	""
	Local	cUsuario	:=	AllTrim(cUsr)
	Local	cRotina		:=	AllTrim(cRot)
	Local	cChave		:=	AllTrim(cChv)
	
	ZZ0->(dbSetOrder(2))
	While .T.	
		cSenha := AllTrim(Str(Randomize(023456789,999999999)))
		If ! ZZ0->(dbSeek(xFilial("ZZ0") + cSenha))
			Exit
		EndIf
	EndDo
	
	RecLock("ZZ0",.T.)
		ZZ0_FILIAL := xFilial("ZZ0")
		ZZ0_USUARI := cUsuario
		ZZ0_ROTINA := cRotina
		ZZ0_CHAVE := cChave
		ZZ0_SENHA := cSenha
		ZZ0_USGERA := cUserName
	MsUnLock()	
	
	Aviso("Senha gerada com sucesso!","A senha gerada é: " + cSenha,{"OK"}, 3)
	
return(lRet)


static function fValSenha(cRot,cChv)
	Local	cUsuario	:=	AllTrim(cUserName)
	Local	cRotina		:=	AllTrim(cRot)
	Local	cChave		:=	AllTrim(cChv)
	Local	lRet		:=	.F.
	Local 	oBtnValid
	Local 	oBtnCance
	Local 	oSenha
	Local 	cSenha 		:= 	Space(TamSX3("ZZ0_SENHA")[1])
	Local 	oSay1
	Local	lValida		:=	.F.
	
	Private	oDlgSenha
	
	DEFINE MSDIALOG oDlgSenha TITLE "Senha Especial de Liberação" FROM 000, 000  TO 100, 300 COLORS 0, 16777215 PIXEL

    @ 013, 059 MSGET oSenha VAR cSenha SIZE 063, 010 OF oDlgSenha PIXEL
    @ 014, 017 SAY oSay1 PROMPT "Senha:" SIZE 025, 007 OF oDlgSenha PIXEL
    
    @ 034, 067 BUTTON oButton1 PROMPT "Validar" SIZE 037, 012 OF oDlgSenha ACTION {||lValida := .T., if(lValida,oDlgSenha:End(),Alert('Não foi possível validar a senha!'))} PIXEL
    @ 034, 109 BUTTON oButton2 PROMPT "Cancelar" SIZE 037, 012 OF oDlgSenha ACTION {||oDlgSenha:End()} PIXEL

    ACTIVATE MSDIALOG oDlgSenha CENTERED

	If lValida	
		ZZ0->(dbSetOrder(2))
		If ZZ0->(dbSeek(xFilial("ZZ0") + cSenha))
			If AllTrim(ZZ0->ZZ0_USUARI) == cUsuario .and. AllTrim(ZZ0->ZZ0_ROTINA) == cRotina .and. AllTrim(ZZ0->ZZ0_CHAVE) == cChave
				If Empty(ZZ0->ZZ0_DTUTIL) .or. ZZ0->ZZ0_DTUTIL == Date() 
					lRet := .T.
					RecLock("ZZ0",.F.)
						ZZ0_DTUTIL := Date()
					MsUnLock()
				Else
					lRet := .F.
					Alert("Senha já utilizada!")
				EndIf
			
			Else
				lRet := .F.
				Alert("Senha Inválida para este lançamento!")
			EndIf
		Else
			lRet := .F.
			Alert("Esta Senha não existe!")		
		EndIf
	EndIf
	
return(lRet)