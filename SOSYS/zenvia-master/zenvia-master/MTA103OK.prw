#INCLUDE "PROTHEUS.CH"       
#include "FWMVCDEF.CH"


User Function MTA103OK

Local nI := 0
//Local lRet := .T.
Local nPosCC := GDFieldPos('D1_CC')
Local nPosItem := GDFieldPos('D1_ITEMCTA')
Local nPosItemNF :=GDFieldPos('D1_ITEM')
Local lRet := ParamIxb[1]


    For nI := 1 to len(aCols)
        if empty(aCols[nI][13]) .or. aCols[nI][13] == '2' 
            If empty(aCols[nI][nPosCC]) .or. empty(aCols[nI][nPosItem])
                lRet := .F.
                FWAlertError(" Item "+ aCols[nI][nPosItemNF] + " não está com Centro de custo ou item da"+; 
                " conta contabil preenchido","Campo Vazio")
            Endif
        Endif
    Next nI

Return lRet
