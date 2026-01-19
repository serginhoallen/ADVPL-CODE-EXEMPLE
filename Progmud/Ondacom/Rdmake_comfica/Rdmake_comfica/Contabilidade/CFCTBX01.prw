//Bibliotecas
#Include "Protheus.ch"
 
/*/{Protheus.doc} zTeste
Função de Teste
@type function
@author Terminal de Informação
@since 13/11/2016
@version 1.0
    @example
    u_zTeste()
/*/
 
User Function CFCTBX01()
    Local aArea    := GetArea()
    Local aAreaZA4  := ZA4->(GetArea())
    Local cDelOk   := ".T."
    Local cFunTOk  := ".T." //Pode ser colocado como "u_zVldTst()"
 
    //Chamando a tela de cadastros
    AxCadastro('ZA4', 'Amarração CC+Itemctb x Operações', cDelOk, cFunTOk)

    RestArea(aAreaZA4)
    RestArea(aArea)
Return
