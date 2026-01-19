#include 'protheus.ch'
#include 'fwMVCDef.ch'

/*/{Protheus.doc} A650PROC
Ponto de entrada responsável pelo cadastramento de Ordens de Producao
O ponto de entrada eh executado apos o processamento da inclusao da(s) Op(s) e/ou solicitacao de compra(s).
@type function
@author Jan Ravier
@since 25/07/2021
/*/
user function A650PROC

	local aArea := getArea()

	if type('__aDadosLT650I') == 'A'

		u_lTBrw650(__aDadosLT650I)	
		__aDadosLT650I := nil

	endif

	restArea(aArea)

return
