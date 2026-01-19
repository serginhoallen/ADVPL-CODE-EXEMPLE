#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} D00KLL
Ajusta os campos da tabela D00 de 2021 para alimentar o campo NOTA FISCAL e SERIE

@type function
@author Rafael Scheibler
@since 23/04/2021
@version P12.1.25

@return null
/*/
User Function D00KLL

Local cDataIni := '20210101'

    DbSelectArea("D00")
    DBSetOrder(1) //C6_FILIAL+C6_NUM+C6_PRODUTO+C6_SOLCOM
    D00->(DbGotop())

    While D00->(!EOF())

        IF DTOS(D00->D00_DATEND) < cDataIni .OR. !EMPTY(D00->D00_NUMNF)
            D00->(DBSKIP())
            Loop
        ENDIF

        DBSelectArea("SC6")
        DBSetOrder(1)
        SC6->(DBGotop())
        IF DBSeek(D00->D00_FILIAL+D00->D00_PEDIDO)

            While SC6->(!eof()) .and. D00->D00_FILIAL+D00->D00_PEDIDO == SC6->C6_FILIAL+SC6->C6_NUM

                IF !EMPTY(SC6->C6_NOTA )
                    RecLock("D00",.F.)
                        D00->D00_NUMNF := SC6->C6_NOTA
                        D00->D00_SERNF := SC6->C6_SERIE
                    MsUnlock()
                    Exit //sai pq ja atualizou com o nro da nota
                ENDIF

                SC6->(DbSkip())
            Enddo

        ENDIF
        
        D00->(DBSkip())
    Enddo

Return 
