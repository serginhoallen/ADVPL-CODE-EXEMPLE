#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} MT097APR
PE executado em cada Liberação de Documento ( MATA097 ) do Compras. Usado para Liberar a SC quando a mesma tiver Unidade Requisitante ( CAPEX ).
@type function
@version 12.1.27
@author Jorge Alberto - Solutio
@since 31/01/2022
/*/
User Function MT097APR()
    
    Local lLiberSC	:= .T.
    Local cWhere	:= ""
    Local cAliSCR   := ""
    Local cUsuLib   := ""
    Local cNumSC1   := ""
    Local cAliAtu   := Alias()
    Local cFilSC1   := xFilial("SC1")
    Local aAreaSC1  := SC1->( GetArea() )

    If SCR->CR_TIPO <> "SC"
        Return
    EndIf

    cAliSCR   := GetNextAlias()
    cUsuLib   := UsrRetName(RetCodUsr())

    cWhere += " AND CR_NUM = '" + SCR->CR_NUM + "' "
    cWhere += " AND CR_TIPO = '" + SCR->CR_TIPO + "' "
    cWhere += " AND CR_STATUS IN ('01','02','06') "

    cWhere := '%'+cWhere+'%'

    BeginSql Alias cAliSCR

        SELECT COUNT(*) AS NREG
        FROM
            %table:SCR% SCR
        WHERE
            SCR.%notDel% AND
            SCR.CR_FILIAL = %xFilial:SCR%
            %Exp:cWhere%
    EndSql

    lLiberSC := (cAliSCR)->NREG == 0
    (cAliSCR)->(dbCloseArea())

    If lLiberSC

        cNumSC1 := AllTrim( SCR->CR_NUM )
        
        DbSelectArea("SC1")
        DbSetOrder(1)
        If SC1->( DbSeek( cFilSC1 + cNumSC1 ) ) .And. .NOT. Empty( SC1->C1_UNIDREQ )

            While SC1->(( .NOT. EOF() )) .And. SC1->C1_FILIAL + SC1->C1_NUM == cFilSC1 + cNumSC1
                
                Reclock("SC1",.F.)
                    SC1->C1_APROV   := "L"
                    SC1->C1_NOMAPRO := cUsuLib
                MsUnlock()

                SC1->( DbSkip() )
            EndDo
        
        EndIf
    EndIf

    RestArea( aAreaSC1 )
    If .NOT. Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf

Return
