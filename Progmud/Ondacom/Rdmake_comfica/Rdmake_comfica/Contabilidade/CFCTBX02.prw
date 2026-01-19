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
 
User Function CFCTBX02()
    Local aArea    := GetArea()
    Local aAreaZA5  := ZA5->(GetArea())
    Local cDelOk   := ".F."
    Local cFunTOk  := ".T." //Pode ser colocado como "u_zVldTst()"
 
    //Chamando a tela de cadastros
    AxCadastro('ZA5', 'CADASTRO DE OPERAÇÕES - ONDACOM', cDelOk, cFunTOk)
 
    RestArea(aAreaZA5)
    RestArea(aArea)
Return
