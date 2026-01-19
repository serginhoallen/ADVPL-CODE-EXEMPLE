#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} M110STTS
PE executado após inclusão, alteração e exclusão de SC.
@type  Function
@author Jorge Alberto - Solutio
@since 22/11/2021
@version 12.1.25
/*/
User Function M110STTS()

    Local aArea    := GetArea()
    Local aAreaSC1 := SC1->(GetArea())
    Local cFilSC1  := xFilial("SC1")
    Local cAliAtu  := Alias()
    Local cGrupo   := SuperGetMV("ES_GRPAPRV",,"") // Grupo Aprovador( contendo os usuários Julio e Mauricio )
    Local cNumSC   := PARAMIXB[1]
    Local nOpc     := PARAMIXB[2]
    //Local lCopia   := PARAMIXB[3]
    //Local lBlqSC   := PARAMIXB[4]

    If( Empty( SC1->C1_UNIDREQ ) .Or. .NOT. Empty( SC1->C1_SEQMRP) )
        Return
    EndIf

    If Empty( cGrupo )
        MsgAlert( 'Para a geração de controle de Alçadas de liberação por Unidade Requisitante, é obrigatório que seja informado o parâmetro "ES_GRPAPRV" no Configurador.' )
        Return
    EndIf

    SC1->( dbSetOrder(1) )

    If SC1->(dbSeek( cFilSC1 + cNumSC ))

        If nOpc <= 2 // Inclusão ou Alteração

            MaAlcDoc({ cNumSC, "SC", 1/*Valor*/,,, cGrupo,, 1/*Moeda*/,0, SC1->C1_EMISSAO, SC1->C1_OBS}, SC1->C1_EMISSAO, 1 /*nOper*/ )
        
        ElseIf nOpc == 3 // Exclusão

            MaAlcDoc({ cNumSC, "SC", 1/*Valor*/,,, cGrupo,, 1/*Moeda*/0,, SC1->C1_EMISSAO, SC1->C1_OBS}, SC1->C1_EMISSAO, 3 /*nOper*/ )

        EndIf

    EndIf

    If .NOT. Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )
    RestArea( aAreaSC1 )

Return
