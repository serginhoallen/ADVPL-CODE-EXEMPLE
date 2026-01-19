#INCLUDE "protheus.ch"

User Function WMSREGST()
************************
Local lRet:=.T.
Local aSaveD12:=D12->(GetArea())
Local aSaveSBE:=SBE->(GetArea())
Local cD12DOCTO:=D12->D12_DOC // Pedido 
Local cD12SERIE:=D12->D12_SERIE /// Item do Pedido
Local cRecHum:=If(Empty(D12->D12_RECHUM), fVerUser(cD12DOCTO, D12->D12_ORIGEM), D12->D12_RECHUM)   /// Verifica se o documento que está sendo executado já foi iniciado por algum usuário.

D12->(DBOrderNickName('VDD12A'))
If D12->(DBSeek(xFilial("D12")+"SC9"+cD12DOCTO+cD12SERIE))
    While D12->D12_ORIGEM=="SC9".AND. D12->D12_DOC==cD12DOCTO .and.  D12->D12_SERIE==cD12SERIE
        If SBE->(DBSeek(xFilial("SBE")+D12->D12_LOCORI+D12->D12_ENDORI))
            If Empty(D12->D12_VDORDE)
                Reclock("D12",.F.)
                If SBE->BE_ESTFIS=="000004" /// Picking Kanban (Avulso) é prioridade na coleta
                    D12->D12_VDORDE:="01"
                Else
                    D12->D12_VDORDE:="99"
                Endif 
                If Empty(D12->D12_RECHUM)
                    D12->D12_RECHUM:=cRecHum
                Endif 
                D12->(MSUnlock())
            Endif 
        Endif 
        D12->(DBSkip())
    End 
Endif 

RestArea(aSaveSBE)
RestArea(aSaveD12)

Return lRet

Static Function fVerUser(cDocto, cOrigem)
*****************************************
Local cRecHum:=""
Local cQuery:=""

cQuery:=" SELECT D12_RECHUM  FROM "+RetSqlTab("D12")
cQuery+=" WHERE "+RetSqlCond("D12") 
cQuery+="  AND D12_DOC='"+cDocto+"' AND D12_ORIGEM='"+cOrigem+"' AND D12_RECHUM<>' ' " 

If Select("QD12") != 0
    QD12->(dbCloseArea())
End

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QD12",.T.,.T.)

cRecHum:=QD12->D12_RECHUM

QD12->(dbCloseArea())

Return cRecHum
