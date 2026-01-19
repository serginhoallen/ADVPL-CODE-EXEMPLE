#include "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} PE_FT300DOK.PRW

Ponto de entrada de validacao da exclusão da Oportunidade de Venda

@author  Samuel Schneider
@since   24/05/19
@version 1.0

/*/
//-------------------------------------------------------------------
User Function FT300DOK()

    Local aAtuArea as array
    Local lRet  as Logical

    aAtuArea := GetArea()
    lRet     := .T.

    //lRet := u_ValidOport(,.T.)//FUNÇÃO UTILIZADA NAS ROTINAS DO PRICING PARA VALIDAR SE OPORTUNIDADE PODE OU NAO SOFRER ALTERAÇÃO

    RestArea(aAtuArea)

    Return lRet
