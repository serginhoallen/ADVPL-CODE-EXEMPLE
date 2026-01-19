#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} F290CHK
Ponto de Entrada de Filtro para seleção dos títulos na geração de uma fatura a pagar
@author Fabio S. Assarice	
@since 06/07/2017
@version P11.8
@return Caracter, cFiltro (novo filtro a ser tratado pelo Sistema)
@description - Permitir filtrar por periodo de vencimento real - Solicitado por Marcela e Lucilia (Financeiro) para filtrar titulos da Nextel
/*/

user function F290CHK()
	Local 	cFiltro 	:= 	PARAMIXB //filtro original
	Local	cRet		:=	""

	cRet := cFiltro + fFiltro()

return cRet

static function fFiltro()
	Local 	oButton1
	Local 	oButton2
	Local 	oGet1
	Local 	dVencDe 	:= 	StoD(" ")
	Local 	oGet2
	Local 	dVencAte 	:= 	StoD(" ")
	Local 	oSay1
	Local 	oSay2
	Local	cRet		:=	""
	Local	nOpca		:=	0
	Static 	oDlgFil

	DEFINE MSDIALOG oDlgFil TITLE "Fatura a Pagar - FILTRO" FROM 000, 000  TO 115, 280 COLORS 0, 16777215 PIXEL

	@ 008, 005 SAY oSay1 PROMPT "Vencimento Real de:" SIZE 063, 007 OF oDlgFil COLORS 0, 16777215 PIXEL
	@ 022, 005 SAY oSay2 PROMPT "Vencimento Real ate:" SIZE 063, 007 OF oDlgFil COLORS 0, 16777215 PIXEL
	@ 005, 072 MSGET oGet1 VAR dVencDe SIZE 060, 010 OF oDlgFil COLORS 0, 16777215 PIXEL
	@ 020, 072 MSGET oGet2 VAR dVencAte SIZE 060, 010 OF oDlgFil COLORS 0, 16777215 PIXEL
	@ 037, 005 BUTTON oButton1 PROMPT "Filtrar" SIZE 058, 012 OF oDlgFil ACTION {||nOpca := 1, oDlgFil:End()} PIXEL
	@ 037, 074 BUTTON oButton2 PROMPT "Cancelar" SIZE 058, 012 OF oDlgFil ACTION {||nOpca := 0, oDlgFil:End()} PIXEL

	ACTIVATE MSDIALOG oDlgFil CENTERED
	
	If nOpca == 1
		If !Empty(dVencDe) .and. !Empty(dVencAte)
			cRet := " AND ( E2_VENCREA BETWEEN '"+DtoS(dVencDe)+"' AND '"+DtoS(dVencAte)+"' ) "
		EndIf
	EndIf
	
return(cRet)

