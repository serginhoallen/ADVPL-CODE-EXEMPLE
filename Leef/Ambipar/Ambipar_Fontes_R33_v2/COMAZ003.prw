#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} COMAZ003
Gerar Senha para NF de Entrada
@author Fabio S. Assarice	
@since 04/01/2018
@version P11.8
@return N/A
@description - Permite gerar uma senha para Nota Fiscal de Entrada com mesmo número para o mesmo fornecedor. 
/*/

user function COMAZ003()
	Local 	oBtnGera
	Local 	oBtnCance
	Local 	oNumNF
	Local 	oCodFor
	Local 	oLojFor
	Local 	oUsr
	
	Local 	oSay1
	Local 	oSay2
	Local 	oSay3
	Local 	oSay4
	Local	lGrava		:=	.F.
	Local	cChave		:=	""

	Private oDlgSenha
	Private	cNumNF 		:= Space(TamSX3("F1_DOC")[1])
	Private cCodFor 	:= Space(TamSX3("F1_FORNECE")[1])
	Private cLojFor 	:= Space(TamSX3("F1_LOJA")[1])
	Private cUsr 		:= Space(25)
			
	DEFINE MSDIALOG oDlgSenha TITLE "Gerar Senha p/ Pre Nota" FROM 000, 000  TO 175, 240 COLORS 0, 16777215 PIXEL

	@ 007, 046 MSGET oNumNF VAR cNumNF SIZE 060, 010 OF oDlgSenha ON CHANGE {|| cNumNF := StrZero(Val(cNumNF),9), oNumNF:Refresh()} PIXEL
	@ 023, 046 MSGET oCodFor VAR cCodFor SIZE 051, 010 OF oDlgSenha  F3 "FOR" PIXEL
	@ 039, 046 MSGET oLojFor VAR cLojFor SIZE 029, 010 OF oDlgSenha READONLY PIXEL
	@ 056, 046 MSGET oUsr VAR cUsr SIZE 060, 010 OF oDlgSenha  F3 "US3"  PIXEL
	@ 009, 003 SAY oSay1 PROMPT "Numero NF" SIZE 032, 007 OF oDlgSenha PIXEL
	@ 026, 003 SAY oSay2 PROMPT "Fornecedor" SIZE 033, 007 OF oDlgSenha PIXEL
	@ 042, 003 SAY oSay3 PROMPT "Loja" SIZE 025, 007 OF oDlgSenha PIXEL
	@ 057, 003 SAY oSay4 PROMPT "Usuario" SIZE 025, 007 OF oDlgSenha PIXEL

	@ 071, 033 BUTTON oBtnGera PROMPT "Gerar" SIZE 037, 012 OF oDlgSenha ACTION {||lGrava := fValida(), if(lGrava,oDlgSenha:End(),Alert('Não foi possível gerar uma senha!'))} PIXEL 
	@ 071, 078 BUTTON oBtnCance PROMPT "Cancelar" SIZE 037, 012 OF oDlgSenha ACTION {||oDlgSenha:End()} PIXEL 

	ACTIVATE MSDIALOG oDlgSenha CENTERED


	If lGrava
		cChave := xFilial("SF1") + cNumNF + cCodFor + cLojFor
		U_AMBSENHA(.T.,"MATA103",cChave,cUsr)
	Endif
return

static function fValida()
	Local	lRet		:=	.T.
	
	If Empty(cNumNF)
		Alert("O número de nota fiscal é obrigatório!")
		lRet :=	.F.
	EndIf 
	If Empty(cCodFor)
		Alert("O código do Fornecedor é obrigatório!")
		lRet :=	.F.
	EndIf 
	If Empty(cLojFor)
		Alert("A loja do Fornecedor é obrigatório!")
		lRet :=	.F.
	EndIf 
	If Empty(cUsr)
		Alert("O usuário que irá utilizar a senha é obrigatório!")
		lRet :=	.F.
	EndIf 

return(lRet)