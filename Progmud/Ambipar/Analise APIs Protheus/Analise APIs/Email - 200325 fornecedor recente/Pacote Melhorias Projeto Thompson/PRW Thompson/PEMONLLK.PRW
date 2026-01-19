#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PEMONLLK

Ponto de Entrada do Monitor Logi - Valida linha do gride da NF.

@author    Joaquim Novaes Jr
@version   12
@since     22/08/2024
/*/
//------------------------------------------------------------------------------------------

User Function PEMONLLK(aCols,oXML)

    Local lRet := .T.
    Local cNCM_SB1 := aCols[n,GdfieldPos("NCMPROD")]
    Local cNCM_XML := aCols[n,GdfieldPos("NCMXML")]
    Local cProduto := aCols[n,GdfieldPos("A5_PRODUTO")]
    Local cPedido := aCols[n,GdfieldPos("D1_PEDIDO")]
    Local cItemPC := aCols[n,GdfieldPos("D1_ITEMPC")]
    Local cB1_CONTA := ""

    Local aAreaSC7 := SC7->(GetArea())
    Local aAreaSB1 := SB1->(GetArea())
    
    If !Empty(cProduto) .AND. SubStr(cNCM_SB1,1,4) <> SubStr(cNCM_XML,1,4)
        Aviso("Atenção!!!","Divergência entre NCM do produto e do XML importado. Obrigatório que os 4 primeiros dígitos do NCM sejam iguais:"+Chr(13)+Chr(10)+"NCM Produto XML: "+AllTrim(cNCM_XML)+Chr(13)+Chr(10)+"NCM Produto Protheus: "+AllTrim(cNCM_SB1),{"Ok"},3)
        lRet := .F.
    EndIf

    If lRet
        SB1->(dbSetOrder(1))
        If !Empty(cProduto) .AND. SB1->(dbSeek(xFilial("SB1")+cProduto))
            cB1_CONTA := SB1->B1_CONTA
        EndIf

        SC7->(dbSetOrder(1)) //Pedido+Item+Sequencia
		If  !Empty(cPedido) .AND. !Empty(cItemPC) .AND. SC7->(dbSeek(xFilial("SC7")+ Padr(AllTrim(cPedido),TamSX3("C7_NUM")[1]) + Padr(AllTrim(cItemPC),TamSX3("D1_ITEMPC")[1]) ))
            aCols[n,GdFieldPos("D1_CONTA")] := IIF(Empty(aCols[n,GdFieldPos("D1_CONTA")]),IIF(Empty(SC7->C7_CONTA),cB1_CONTA,SC7->C7_CONTA),aCols[n,GdFieldPos("D1_CONTA")])
            aCols[n,GdFieldPos("D1_CC")] := IIF(Empty(aCols[n,GdFieldPos("D1_CC")]),SC7->C7_CC,aCols[n,GdFieldPos("D1_CC")])
            aCols[n,GdFieldPos("D1_ITEMCTA")] := IIF(Empty(aCols[n,GdFieldPos("D1_ITEMCTA")]),SC7->C7_ITEMCTA,aCols[n,GdFieldPos("D1_ITEMCTA")])
            aCols[n,GdFieldPos("D1_CLVL")] := IIF(Empty(aCols[n,GdFieldPos("D1_CLVL")]),SC7->C7_CLVL,aCols[n,GdFieldPos("D1_CLVL")])
            oGetDados:Refresh()
        EndIf
    EndIf

    RestArea(aAreaSC7)
    RestArea(aAreaSB1)

Return(lRet)
