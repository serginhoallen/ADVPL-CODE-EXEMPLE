#include 'protheus.ch'
#include 'fwMVCDef.ch'

/*/{Protheus.doc} MTA650I
Ponto de entrada eh chamado nas funcoes:
A650Inclui (Inclusao de Ops) - Apos inclusao das Ops
A650GeraC2 (Gera Op para Produto/Quantidade Informados nos parametros) - Apos gravar o registro no SC2
@type function
@author Jan Ravier
@since 25/07/2021
/*/
user function MTA650I

    local aArea := getArea()

	u_LT650I()

    restArea(aArea)

return
