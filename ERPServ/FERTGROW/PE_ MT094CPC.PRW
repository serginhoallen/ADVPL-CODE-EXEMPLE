#Include 'Protheus.ch'

/*/{Protheus.doc} MT094CPC
Ponto de entrada para adicionar campos na tela de aprovação de pedidos de compra
@type function
@author Fabio Favaretto
@since 21/07/2025
@version 1.0
@return character, String com os campos que serão exibidos na tela de aprovação
/*/
User Function MT094CPC()
Local cCampos := "C7_CONTA | C7_XCCDESC" //  A separação dos campos devem ser feitos com uma barra vertical ( | ).
Return (cCampos)
