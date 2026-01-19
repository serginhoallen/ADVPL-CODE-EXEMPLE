#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLX001

Programa para fazer a alteração de data de entrega por dados coletados do BI

@type function
@author Rafael Scheibler
@since 26/01/2020
@version 1.0

/*/
User Function KLLX001()

Local cUserPerm	:= ALLTRIM(GETMV("ES_ALTDTEN"))
Local cUserAtu  := RetCodUsr()

Private cPerg := PadR("KLLX001",10)

if cUserAtu $ cUserPerm
    If Pergunte(cPerg,.T.)
        MsAguarde( { || AtuPedKLL() }, 'Alterando pedidos de venda...', 'Aguarde...' )
    EndIf
else
    MsgAlert("Usuário não permitido para a rotina","F I M")
endif
	
Return()


//Executa a alteração nos Pedido
Static Function AtuPedKLL

Local cPedido   := MV_PAR01
Local cNota     := MV_PAR02
Local cProduto  := MV_PAR03
Local dFatura   := MV_PAR04
Local dEntrega  := MV_PAR05

Local lAlterou := .f.

    DBSelectArea("SC6")
    DBSetOrder(2) //C6_FILIAL+C6_PRODUTO+C6_NUM+C6_ITEM
    IF DBSeek(xFilial("SC6")+cProduto+cPedido)

        While SC6->(!EOF()) .AND. SC6->C6_NUM == cPedido .AND. SC6->C6_PRODUTO == cProduto

            IF SC6->C6_NOTA == cNota .and. SC6->C6_ENTREG == dEntrega .and. SC6->C6_DATFAT == dFatura

                //Altera a data de entrega para a mesma do faturamento
                Reclock("SC6",.f.)
                    SC6->C6_ENTREG := SC6->C6_DATFAT
                MsUnlock()

                //ALTERA NA LIBERAÇÃO TAMBÉM
                DbSelectArea("SC9")
                DBSetOrder(1) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED
                IF DBSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)
                    IF SC9->C9_PRODUTO == SC6->C6_PRODUTO .AND. SC9->C9_NFISCAL == SC6->C6_NOTA
                        Reclock("SC9",.f.)
                            SC9->C9_DATENT := SC6->C6_DATFAT 
                        MsUnlock()
                    ENDIF
                ENDIF

                lAlterou := .t.

            ENDIF

            SC6->(DBSkip())
            
        EndDo

    ENDIF

if lAlterou
    MsgAlert("Data de Entrega alterada! Pedido: " + cPedido + " Produto: " + cProduto,"F I M")
else
    MsgAlert("Data de Entrega não alterada! Pedido: " + cPedido + " Produto: " + cProduto,"F I M")
endif


Return
