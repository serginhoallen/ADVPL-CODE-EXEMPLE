#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ANALISE   ºAutor  ³Paulo Soares       º Data ³  05/03/2021 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ |Altera todos os parametros do sistema para operar em modo
homologaçãoº±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB004TI()
    Local aArea    := GetArea()

    iF Pergunte("FB004TI",.T.)
        DbSelectArea('SC6')
        SC6->(DbSetOrder(1)) //C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
        SC6->(DbGoTop())
        //Se conseguir posicionar no produto
        If SC6->(DbSeek(FWxFilial('SC6') + MV_PAR01+MV_PAR02+MV_PAR03))
            If Empty(SC6->C6_NOTA)
                DbSelectArea('SC9')
                SC9->(DbSetOrder(2)) //C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO
                SC9->(DbGoTop())
                //Se conseguir posicionar no produto
                //C9_FILIAL + C9_CLIENTE + C9_LOJA + C9_PEDIDO + C9_ITEM
                If SC9->(DbSeek( SC6->(C6_FILIAL + C6_CLI + C6_LOJA + C6_PRODUTO +C6_ITEM)))
                    FWAlertInfo("Produto com nota não pode ser excluido, ja tem liberação " , "ATENÇÃO")
                else
                    //Exclui o registro
                    RecLock('SC6', .F.)
                    DbDelete()
                    SC6->(MsUnlock())
                EndIf
                FWAlertSuccess("Registroa alterado com sucesso" , "ATENÇÃO")
            else
                FWAlertInfo("Produto com nota não pode ser excluido" , "ATENÇÃO")
            EndIf

        EndIf
    EndIf
    RestArea(aArea)

Return nil
