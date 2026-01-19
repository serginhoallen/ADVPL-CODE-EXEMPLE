#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} D0GKLL
Função para ajustar problema causado pelo parâmetro MV_WMSBLQE
- cria registro na tabela D0G e duplica quantidade a endereçar

@type function
@author Rafael Scheibler
@since 25/03/2021
@version P12.1.25

@return null
/*/
User Function D0GKLL

    DbSelectArea("D0G")
    DBSetOrder(1)
    D0G->(DbGotop())

    While D0G->(!EOF())

        DBSelectArea("SDA")
        DBSetOrder(1) //DA_FILIAL+DA_PRODUTO+DA_LOCAL+DA_NUMSEQ+DA_DOC+DA_SERIE+DA_CLIFOR+DA_LOJA
        IF DBSeek(xFilial("SDA")+D0G->D0G_PRODUT+D0G->D0G_LOCAL+D0G->D0G_NUMSEQ+D0G->D0G_DOC)
            
            IF SDA->DA_SALDO == 0

                //Posiciona SB2
                DBSelectArea("SB2")
                DBSetOrder(1)//B2_FILIAL+B2_COD+B2_LOCAL
                DBSeek(xFilial("SB2")+D0G->D0G_PRODUT+D0G->D0G_LOCAL)

                IF SB2->B2_QACLASS > 0 .AND. SB2->B2_QACLASS >= D0G->D0G_SALDO
                    Reclock("SB2",.f.)
                        SB2->B2_QACLASS := SB2->B2_QACLASS - D0G->D0G_SALDO
                    MsUnlock()
                ENDIF

                //Posiciona na SB8
                DBSelectArea("SB8")
                DBSetOrder(3) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
                DBSeek(xFilial("SB8")+D0G->D0G_PRODUT+D0G->D0G_LOCAL+D0G->D0G_LOTECT+D0G->D0G_NUMLOTE)

                IF B8_QACLASS > 0 .AND. SB8->B8_QACLASS >= D0G->D0G_SALDO
                    Reclock("SB8",.f.)
                        SB8->B8_QACLASS := SB8->B8_QACLASS - D0G->D0G_SALDO
                    MsUnlock()
                ENDIF

                //Apaga o registro da D0G
                RecLock("D0G",.f.)
                    D0G->(DBDelete())
                MsUnlock()

                //Zera o registro da SDA
                Reclock("SDA",.f.)
                    SDA->DA_SALDO := 0
                MsUnlock()

            ENDIF

        ENDIF


        D0G->(DBSkip())
    Enddo   


Return 
