#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLA014
Gatilho para preenchimento do Pedido do Cliente + Item
- Via Cadastro Produto x Cliente

@type function
@author Rafael Scheibler
@since 05/11/2021
@version P12.1.25

@return null
/*/

User Function KLLA014

Local cRet      := ""
Local aAreaSA7  := SA7->( GetArea() )

Local nPosProd  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO" })
Local nPosICli  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_ITEMCLI" })
Local cCliente  := M->C5_CLIENTE
Local cLojaC    := M->C5_LOJACLI

DbSelectArea("SA7")
DbSetOrder(1) //A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO
IF DBSeek(xFilial("SA7")+cCliente+cLojaC+aCols[n,nPosProd])

    cRet := SA7->A7_PEDCLI
    aCols[n,nPosICli] := SA7->A7_ITEMCLI

ENDIF

RestArea( aAreaSA7 )

Return(cRet)
