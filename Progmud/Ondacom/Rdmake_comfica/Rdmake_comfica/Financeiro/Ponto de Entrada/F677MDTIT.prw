#include 'protheus.ch'

User Function F677MDTIT()
Local nMoedaOrig := ParamIxb[1] //Moeda original antes do parâmetro
Local cRecPag := ParamIxb[2] //Tipo de operação, "R" a receber e "P" a pagar
Local nTxConv := ParamIxb[3] //Taxa de conversão da moeda original do título

If cRecPag == 'P'
    MsgAlert('Título a pagar')
Else
    MsgAlert('Título a receber')
EndIf

Return Nil
