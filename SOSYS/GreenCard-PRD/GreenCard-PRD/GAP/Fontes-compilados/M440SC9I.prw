#INCLUDE "TOTVS.CH"

/*/
{Protheus.doc} M440SC9I
Gravação de campos de usuário na liberação da SC9.

@description
Ponto de entrada, função para gravação de campos de usuário na liberação da SC9 (MaGravaSC9).

@author Marcos Vieira
@since 20/02/2023

@country Brasil
@language Português

@type Function 
@table 
	SC9 - Pedidos Liberados
    SC5 - Pedidos de Venda
/*/
User Function M440SC9I()
    Local _aArea     := GetArea()
    Local _aAreaC9   := SC9->(GetArea())
    Local _aAreaC6   := SC6->(GetArea())
    Local _aAreaC5   := SC5->(GetArea())
    
    SC5->(DbSetOrder(1))    //C5_FILIAL+C5_NUM
    If SC5->(DbSeek(FWxFilial("SC5")+SC9->C9_PEDIDO))
        RecLock("SC9", .F.)
            C9_XMODALI  := SC5->C5_XMODALI
            C9_XPO      := SC5->C5_XPO
            C9_XBCPRE   := SC5->C5_XBCPRE
        SC9->(MsUnlock())
    EndIf
     
    RestArea(_aAreaC5)
    RestArea(_aAreaC6)
    RestArea(_aAreaC9)
    RestArea(_aArea)

Return
