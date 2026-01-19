#INCLUDE 'Protheus.ch'
#INCLUDE "TOPCONN.CH"

/*/-----------------------------------------------------------
{Protheus.doc} AMBA030()
Ponto de entrada confirmação de pedido de venda

@author Anderson Fernandes - Logithink         
@since 06/05/2021
@version 1.0
-----------------------------------------------------------/*/

User Function MT410TOK()
Local aArea     := GetArea() 
Local nPosItem  := aScan( aHeader, {|x| Alltrim(x[2]) == "C6_ITEM"  } )
Local nPosCc    := aScan( aHeader, {|x| Alltrim(x[2]) == "C6_XCC"  } )
Local nPosCta   := aScan( aHeader, {|x| Alltrim(x[2]) == "C6_XITCTA"  } )
Local nPosCla   := aScan( aHeader, {|x| Alltrim(x[2]) == "C6_XCLVL"  } )
Local nI        := 0
Local lRet      := .T.

For nI := 1 To Len(aCols)
    If !GDDeleted(nI,,acols)
        // Valida Se c.custo pode ser utilizado
        lRet := U_AMA30Usr("1",aCols[nI][nPosCc],nI)
        If !lRet
            Return(lRet) 
        EndIf
        // Valida Se c.custo e item contábil podem ser utilizados
        lRet := U_AMA30Usr("2",aCols[nI][nPosCta],nI)
        If !lRet
            Return(lRet) 
        EndIf
        // Valida Se c.custo, item contábil e classe de valor podem ser utilizados
        lRet := U_AMA30Usr("3",aCols[nI][nPosCla],nI)
        If !lRet
            Return(lRet) 
        EndIf	

        DbSelectArea("CTT")
        CTT->(dbSetOrder(1))
        If CTT->(dbSeek(xFilial("CTT")+aCols[nI][nPosCc]))
            If CTT->CTT_BLOQ == "1"
                MsgStop("Centro de custo bloqueado."+aCols[nI][nPosCc],"ATENCAO")
                lRet := .F.
            EndIf 
        EndIf       
    EndIf    
Next

RestArea(aArea)
Return lRet
