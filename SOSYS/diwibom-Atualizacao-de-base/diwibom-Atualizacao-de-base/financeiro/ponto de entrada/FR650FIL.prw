#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#include "TOTVS.CH"

User Function FR650FIL()
	Local aValores := PARAMIXB
	Local lRet := .T.

	/*Alert( 'Número do Título: ' + aValores[1,1];
	+ ' Data da Baixa: ' + DTOC(aValores[1,2]);
	+ ' Tipo do Título: ' + aValores[1,3];
	+ ' Nosso Número: ' + aValores[1,4];
	+ ' Despesa: ' + Str(aValores[1,5]);
	+ ' Desconto: ' + Str(aValores[1,6]);
	+ ' Abatimento: ' + Str(aValores[1,7]);
	+ ' Valor Recebido: ' + Str(aValores[1,8]);
	+ ' Juros: ' + Str(aValores[1,9]);
	+ ' Multa: ' + Str(aValores[1,10]);
	+ ' Valor CC: ' + Str(aValores[1,11]);
	+ ' Credito: ' + DTOC(aValores[1,12]);
	+ ' Ocorrência: ' + aValores[1,13];
	+ ' Buffer: ' + aValores[1,14])*/

	If  aValores[1,13] = '85'
		lRet := .F.
		cNumTit := ''
		cTipo := ''
		cNossoNum  := ''
		nDespes	:= 0
		nDescont	:= 0
		nAbatim	:= 0
		nValrec	:= 0
		nJuros	:= 0
		nMulta	:= 0
		nValCc	:= 0
		dCred  	:= ''
		cOcorr  := ''
		xBuffer  := ''

	EndIf

Return lRet


/*User Function F650DESCR()

If cocorr = '85'
cText:= ""
EndIf

cText:= ""


return cText*/

