#INCLUDE "PROTHEUS.CH"
#INCLUDE 'APVT100.CH'


/*/{Protheus.doc} DV030SCR
//Exibe o Codigo do Produto e a Descricao na execucao da
//convocacao coletor - ajuste tela
@author Celso Rene
@since 26/09/2019
@version 1.0
@type function
/*/
User Function DV030SCR()
    Local _aArea    := GetArea()
    Local _aAreaSB1 := SB1->(GetArea())

    //--            1
    //--  01234567890123456789
    //--0 ____Conferencia____
    //--1 P000000/L0000000000
    //--2 Pedido : 000000

    DBSelectArea("SB1")
    DBSetorder(1)

    If SB1->(DbSeek(xFilial("SB1") + SDB->DB_PRODUTO))

        VtClear()

        //@ 01,00 VTSay PadR("Pegue o Produto", VTMaxCol())
        @ 01,00 VTSay PadR("Produto:"  + Alltrim(SDB->DB_PRODUTO) , VTMaxCol())
        //@ 02,00 VTSay SDB->DB_PRODUTO
        @ 02,00 VTSay SubStr(SB1->B1_DESC, 01, 20)
        @ 03,00 VTSay SubStr(SB1->B1_DESC, 21, 20)
        //@ 04,00 VTSay SubStr(SB1->B1_DESC, 41, 20)

        @ 04,00 VTSay "Doc:"
        @ 04,06 VTSay SDB->DB_DOC
        @ 05,00 VTSay "Lote:"
        @ 05,06 VTSay SDB->DB_LOTECTL

    EndIf

    VTPause()
    VTRead

    RestArea(_aAreaSB1)
    RestArea(_aArea)

Return Nil
