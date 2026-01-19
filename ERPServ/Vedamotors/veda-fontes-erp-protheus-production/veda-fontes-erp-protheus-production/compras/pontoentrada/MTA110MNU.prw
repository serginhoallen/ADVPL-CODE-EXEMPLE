/*/{Protheus.doc} MTA110MNU
(O Ponto de Entrada MTA110MNU permite adicionar botões ao menu principal)
@type user function
@author Willian Wamser
@since 24/09/2024
@version 1.0.0
@return aRotina, Array, Array contendo botões do menu principal
@see (https://tdn.totvs.com.br/pages/releaseview.action?pageId=6085755)
/*/

User Function MTA110MNU()

    aadd(aRotina,{'Import. Excel','U_VED495()',0,2,0,NIL})

Return aRotina
