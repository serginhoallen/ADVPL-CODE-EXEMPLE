#Include "TOTVS.ch"
 
/*/{Protheus.doc} WMS391BM
Ponto de entrada para criação de botão na rotina WMSA391.
@author Guilherme Augusto - ERPSERV
@version Protheus 12
@since 04/07/2024
/*/
User Function WMS391BM()
    Local aRotina:= {}

    If ExistBlock("VEDETQT1",.F.,.T.) //Cria botão para etiqueta de caixas.
        Aadd(aRotina, {"Montar Volume"  , "StaticCall(WMSA391B,Volume)", 0, 3, 0, Nil})
        Aadd(aRotina, {"Etiqueta Caixa" , "U_VEDETQT1"  , 0, 9, 0, Nil})
        Aadd(aRotina, {"Imprimir todos" , "StaticCall(WMSA391B,ImpTodos)", 0, 9, 0, Nil})
        Aadd(aRotina, {"Estornar Volume", "StaticCall(WMSA391B,EstVolume)", 0, 4, 0, Nil})
    EndIf

Return aRotina
