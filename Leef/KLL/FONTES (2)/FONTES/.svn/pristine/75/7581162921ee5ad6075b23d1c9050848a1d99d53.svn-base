#include "Protheus.ch"


/*/{Protheus.doc} MT116VTP
//Ponto de entrada Valida a tela de Digitação de Conhecimento de Frete
@author Celso Rene
@since 17/03/2020
@version 1.0
@type function
/*/ 
User Function MT116VTP()

    Public _lSelItF := .F. //seleciona itens do frete - habilita PE_MT116SD1

    if !(MsgYesNo("Rateio de frete será para todos os itens?","# Rateio frete"))
        _lSelItF := .T.
    else
        _lSelItF := .F.
    endif


Return(.T.)
