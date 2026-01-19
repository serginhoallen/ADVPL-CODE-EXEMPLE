#include "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} PE_FT300VLD.PRW

Ponto de Entrada para usuario validar suas regras de negocios ao confirmar
operacao de CRUD da Oportunidade de Venda.

@author  Samuel Schneider
@since   24/05/19
@version 1.0

/*/
//-------------------------------------------------------------------
User Function FT300VLD()

    Local oModel as Object
    Local aAtuArea as array
    Local lRet  as Logical

    oModel   := Paramixb[1]
    aAtuArea := GetArea()
    lRet     := .T.

    //lRet := u_ValidOport(oModel)//FUNÇÃO UTILIZADA NAS ROTINAS DO PRICING PARA VALIDAR SE OPORTUNIDADE PODE OU NAO SOFRER ALTERAÇÃO

    RestArea(aAtuArea)

    Return lRet

