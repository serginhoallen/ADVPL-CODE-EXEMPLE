#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} KLLQTDLIG
Função que irá contar a quantidade de ligações para o Atendimentos atual.
Essa rotina é chamada via gatilho do UA_CLIENTE.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 27/11/2020
@return numeric, Quantidade de atendimentos
/*/
User Function KLLQTDLIG()

    Local nQtd := 0
    Local cQuery := ""
    Local cQtdReg := ""
    Local cAliAtu := ""
    Local aArea := {}

    If Empty( M->UA_CLIENTE )
        Return( nQtd )
    EndIf

    aArea := GetArea()
    cAliAtu := Alias()
    cQtdReg := GetNextAlias()

    cQuery := "SELECT COUNT( Z5_NUMSUA ) AS QTDATEND "
	cQuery += "FROM " + RetSqlName("SZ5") + " "
    cQuery += "WHERE D_E_L_E_T_ = ' ' AND "
    cQuery += "Z5_FILIAL = '" + FWxFilial("SUA") + "' AND "
    cQuery += "Z5_NUMSUA = '" + M->UA_NUM + "' "

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cQtdReg, .F., .F. )
    If (cQtdReg)->( !EOF() )
        nQtd := (cQtdReg)->QTDATEND
    EndIf
    (cQtdReg)->( DbCloseArea() )

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )

Return( nQtd )



/*/{Protheus.doc} GravaHistLig
Função que irá gravar os dados do Histórico da Ligação
Chamada dessa função nos fonte PE_TK271ABR.prw e PE_TMKVFIM.prw e pelo Gatilho UA_CLIENTE.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/12/2020
@param nOper, numeric, 3 - Inclusão, 4 - Alteração e 5 - Exclusão
@param cNumSUA, character, Número do Atendimento, relacionado a tabela SUA
@param dData, date, Data do atendimento
@param cHrInicio, character, Hora do início da ligação
@param cHrFim, character, Hora do fim da ligação
@param cOperador, character, Operador que realizou a ligação
@param cMotivo, character, Motivo da ligação
/*/
User Function GravaHistLig( nOper, cNumSUA, dData, cHrInicio, cHrFim, cOperador, cMotivo )

    Local aArea := GetArea()
    Local cAliAtu := Alias()
    Local nRecSZ5 := 0

    Default dData := CtoD("")
    Default cHrInicio := ""
    Default cHrFim := ""
    Default cOperador := ""
    Default cMotivo := ""

    If nOper == 3 // Inclusão

        DbSelectArea("SZ5")
        RecLock( "SZ5", .T. )
            SZ5->Z5_FILIAL  := FWxFilial("SZ5")
            SZ5->Z5_NUMSUA  := cNumSUA
            SZ5->Z5_DATA    := dData
            SZ5->Z5_HRINICI := cHrInicio
            SZ5->Z5_HRFIM   := cHrFim
            SZ5->Z5_OPERADO := cOperador
            SZ5->Z5_MOTIVO  := cMotivo
        MsUnLock()

    ElseIf nOper == 4 // Alteração

        DbSelectArea("SZ5")
        DbSetOrder(1)
        If DbSeek( FWxFilial("SZ5") + cNumSUA )
            While SZ5->( !EOF() ) .And. FWxFilial("SZ5") + SZ5->Z5_NUMSUA == FWxFilial("SZ5") + cNumSUA

                // Pega o último registro que não foi finalizado
                If( cHrFim >= SZ5->Z5_HRINICI .And. Empty( SZ5->Z5_HRFIM ) )
                    nRecSZ5 := SZ5->( Recno() )
                EndIf
            
                SZ5->( DbSkip() )
            EndDo

            If nRecSZ5 > 0
                // Atualiza o último registro
                SZ5->( DbGoTo( nRecSZ5 ) )
                RecLock( "SZ5", .F. )
                    SZ5->Z5_FILIAL  := FWxFilial("SZ5")
                    If !Empty( dData )
                        SZ5->Z5_DATA    := dData
                    EndIf
                    If !Empty( cHrInicio )
                        SZ5->Z5_HRINICI  := cHrInicio
                    EndIf
                    If !Empty( cHrFim )
                        SZ5->Z5_HRFIM   := cHrFim
                    EndIf
                    If !Empty( cOperador )
                        SZ5->Z5_OPERADO := cOperador
                    EndIf
                    If !Empty( cMotivo )
                        SZ5->Z5_MOTIVO  := cMotivo
                    EndIf
                MsUnLock()
            EndIf
        EndIf

    ElseIf nOper == 5 // Exclusão

        DbSelectArea("SZ5")
        DbSetOrder(1)
        If DbSeek( FWxFilial("SZ5") + cNumSUA )
            RecLock( "SZ5", .F. )
                DbDelete()
            MsUnLock()
        EndIf

    EndIf

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )

Return


/*/{Protheus.doc} TelaHistLig
Função que monta a tela de Consulta das ligações para o Atendimento
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/12/2020
/*/
User Function TelaHistLig()

    Local aLigacoes := {}
    Local aArea     := GetArea()
    Local cMotivo   := ""
    Local cAliAtu   := Alias()
    Local oObsMemo, oDlgHist, oLbx

    DbSelectArea("SU7")
    DbSetOrder(1)

    DbSelectArea("SZ5")
    DbSetOrder(1)
    If DbSeek( FWxFilial("SZ5") + M->UA_NUM  )
        While SZ5->( !EOF() ) .And. SZ5->Z5_FILIAL == FWxFilial("SZ5") .AND. SZ5->Z5_NUMSUA == M->UA_NUM

            SU7->( DbSeek( FWxFilial("SU7") + SZ5->Z5_OPERADO ) )

            AAdd(aLigacoes, {	DtoC( SZ5->Z5_DATA ),;
                                SZ5->Z5_HRINICI,;
                                SZ5->Z5_HRFIM,;
                                SZ5->Z5_OPERADO,;
                                AllTrim( SU7->U7_NOME ),;
                                SZ5->Z5_MOTIVO } )

            SZ5->( DbSkip() )    
        EndDo
    EndIf

    If Len( aLigacoes ) <= 0
        MsgInfo("Não existem registros de Ligações para o Atendimento atual.", "Sem ligações")
        If !Empty( cAliAtu )
            DbSelectArea( cAliAtu )
        EndIf
        RestArea( aArea )
        Return
    EndIf

    DEFINE MSDIALOG oDlgHist FROM  50,001 TO 600,750 TITLE "Histórico" PIXEL
	
        @01,02 TO 210,374 LABEL "Ligações do Atendimento atual" OF oDlgHist  PIXEL
        @08,05 LISTBOX oLbx FIELDS;
            HEADER ;
                "Data",;
                "Hora Inicio",;
                "Hora Fim",;
                "Operador",;
                "Nome",;
            SIZE 365,195 OF oDlgHist PIXEL
        
        oLbx:SetArray(aLigacoes)
        oLbx:bLine:={||{aLigacoes[oLbx:nAt,1],;
                        aLigacoes[oLbx:nAt,2],;
                        aLigacoes[oLbx:nAt,3],;
                        aLigacoes[oLbx:nAt,4],;
                        aLigacoes[oLbx:nAt,5] }}

        oLbx:bChange:= {|| cMotivo:= aLigacoes[oLbx:nAt,6], oObsMemo:Refresh() }
          
        oLbx:Refresh()
        oLbx:SetFocus(.T.)

        @ 212,02 TO 260,240 LABEL "Motivo" OF oDlgHist PIXEL // 258
        @ 220,05 GET oObsMemo VAR cMotivo OF oDlgHist MEMO SIZE 230,35 PIXEL READONLY
        
        DEFINE SBUTTON FROM 240,300 TYPE 2 	ENABLE OF oDlgHist ACTION oDlgHist:End()

    ACTIVATE MSDIALOG oDlgHist CENTER ON INIT CursorArrow()

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )

Return
