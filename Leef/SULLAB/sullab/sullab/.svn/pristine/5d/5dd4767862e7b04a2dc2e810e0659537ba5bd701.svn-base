#include "totvs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} TC450ROT
Ponto de entrada na rotina de Ordem de servicos(SIGATEC)
cria chamada no aRotina da Agenda dos Atendentes
@author  Samuel Schneider
@since   12/06/19
@version 1.0
/*/
//-------------------------------------------------------------------


User Function TC450ROT()

    Local aArea := GetArea()
    Local aRotAdic := {}

    aAdd(aRotAdic, { 'Agenda dos Atendentes','TECA500()', 0 , 2} )
    //aAdd(aRotAdic, { 'Conhecimento',"MsDocument('AB6',AB6->(RecNo()),4)", 0 , 2} )

    RestArea(aArea)

Return(aRotAdic)