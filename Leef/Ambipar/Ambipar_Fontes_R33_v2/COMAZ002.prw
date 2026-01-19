#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} COMAZ002
Enviar e-mail do Pedido de Compra com uma mensagem
@author Fabio S. Assarice	
@since 15/08/2017
@version P11.8
@return N/A
@description - Na tela de Liberação de Dctos. permite enviar o PC para um e-mail com uma mensagem.
/*/

user function COMAZ002()
	Local 	oCancelar
	Local 	oEmail
	Local 	cEmail 		:= 	Space(250)
	Local 	oEnviar
	Local 	oMensagem
	Local 	cMensagem 	:= 	Space(250)
	Local 	oSay1
	Local 	oSay2
	Local	cFilPC		:=	SCR->CR_FILIAL
	Local	cNumPC		:=	SCR->CR_NUM
	Local	lEnvia		:=	.F.
	
	Static oDlgMail
	
	If AllTrim(SCR->CR_TIPO) != "PC"
		Alert("Esta rotina envia e-mail somente de Pedidos de Compra!")
		Return()
	EndIf

	DEFINE MSDIALOG oDlgMail TITLE "Enviar E-mail do Pedido" FROM 000, 000  TO 155, 500 COLORS 0, 16777215 PIXEL

	@ 003, 040 MSGET oEmail VAR cEmail SIZE 204, 010 OF oDlgMail COLORS 0, 16777215 PIXEL
	@ 004, 003 SAY oSay1 PROMPT "Email:" SIZE 025, 007 OF oDlgMail COLORS 0, 16777215 PIXEL
	@ 018, 003 SAY oSay2 PROMPT "Mensagem:" SIZE 034, 007 OF oDlgMail COLORS 0, 16777215 PIXEL
  	oTMultiget2 := tMultiget():create( oDlgMail, {| u | if( pCount() > 0, cMensagem := u, cMensagem ) },019, 040,  204, 038, , , , , , .T. )
	@ 062, 164 BUTTON oEnviar PROMPT "Enviar" SIZE 037, 012 ACTION (lEnvia := .T., oDlgMail:End()) WHEN "!Empty(cEmail)" OF oDlgMail PIXEL
	@ 062, 207 BUTTON oCancelar PROMPT "Cancelar" SIZE 037, 012 ACTION (lEnvia := .F., oDlgMail:End()) OF oDlgMail PIXEL

	ACTIVATE MSDIALOG oDlgMail CENTERED
	
	If lEnvia
		U_COMAZ001(.F.,cFilPC, cNumPC, cEmail, cMensagem, "Pedido de Compra : " + cNumPC + " (" + AllTrim(FWFilialName("00",cFilPC)) + ")")
	EndIf

return