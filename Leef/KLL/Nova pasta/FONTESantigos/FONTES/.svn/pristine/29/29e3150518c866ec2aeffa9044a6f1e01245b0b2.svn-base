#Include "Protheus.ch"
#Include "FWMVCDef.ch"
#INCLUDE "FWMVCDEF.CH"

#DEFINE ENTER Chr(13)+Chr(10)

// Posições das colunas no Array principal ( aVetor )
#DEFINE P_DAT_NES		1
#DEFINE P_DAT_PRV		2
#DEFINE P_DOC_ZZA		3
#DEFINE P_PRODUTO		4
#DEFINE P_DESC_PRO		5
#DEFINE P_USUARIO		6
#DEFINE P_ACAO			7
#DEFINE P_LOC_ORIG		8
#DEFINE P_END_ORIG		80
#DEFINE P_LOC_DEST		9
#DEFINE P_END_DEST		10
#DEFINE P_SLD_DEST		11
#DEFINE P_TIPO_ORI		12
#DEFINE P_QUANT			13
#DEFINE P_SLD_ORIG		14
#DEFINE P_LOTE			30
#DEFINE P_SUB_LOTE		31
#DEFINE P_NUM_SERIE		32
#DEFINE P_OPREFE		15
#DEFINE P_REC_ZZA		16
#DEFINE P_QUANT_ORIG	17
#DEFINE P_RESERVAR		18
#DEFINE P_USA_LOTE      19
#DEFINE P_USA_SUBLOTE   20
#DEFINE	P_DOCZZA		21

/*/{Protheus.doc} KLLA106
Tela com diversas ações para ressuprimento de almox

@type function
@author Jorge Alberto-Solutio
@since 10/05/18
@version P12.1.17

@return null
/*/

User Function KLLA106()

    Local aArea   := GetArea()
    //Local oBrowse
    Private lExecF := .F.
    Private cRetAltF4 := ""// Utilizado para carregar os dados na tela de Alteração de uma pré transferência.
    Private oBrowse := FWMBrowse():New()

    oBrowse:SetAlias("ZZC")
    oBrowse:SetDescription("Gestão de Ressuprimento")

    oBrowse:AddLegend( "ZZC->ZZC_STATUS == 'N'", "BR_VERMELHO"	, "Não Transferido" )
    oBrowse:AddLegend( "ZZC->ZZC_STATUS == 'T'", "BR_VERDE"		, "Transferido" )
    oBrowse:AddLegend( "ZZC->ZZC_STATUS == 'W'", "BR_AZUL"		, "Disparado Servico WMS" )

    oBrowse:Activate()
    RestArea(aArea)

    Return


//Rotinas MenuDEF
Static Function MenuDef()

    Local aRot := {}

    ADD OPTION aRot TITLE "Calcular"   			    ACTION "U_A10Filtros(1)"	OPERATION 3  						ACCESS 0
    ADD OPTION aRot TITLE "Confirmar"  			    ACTION "U_A1072Filtros(3)"	OPERATION 3  						ACCESS 0
    ADD OPTION aRot TITLE "Alterar"    			    ACTION "VIEWDEF.KLLA106"	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0
    ADD OPTION aRot TITLE "Visualizar" 			    ACTION "VIEWDEF.KLLA106"	OPERATION MODEL_OPERATION_VIEW		ACCESS 0
    ADD OPTION aRot TITLE "Excluir"    			    ACTION "VIEWDEF.KLLA106"	OPERATION MODEL_OPERATION_DELETE	ACCESS 0
    ADD OPTION aRot TITLE "Limpeza Serv x Ressup."	ACTION "U_CLKLLA106()"		OPERATION MODEL_OPERATION_DELETE	ACCESS 0

Return( aRot )


//Model MVC
Static Function ModelDef()

    Local oModel := Nil
    Local oStZZC := FWFormStruct(1, "ZZC")

    //oModel := MPFormModel():New("KLLA106MD", {|oMdl| LFMVlPre( oMdl ) }/*bPre*/, {|oMdl| LFMVlPos( oMdl ) }/*bPos*/,{|| ComplZZC( Self ) }/*bCommit*/,/*bCancel*/)
    oModel := MPFormModel():New("KLLA106MD", {|oMdl| LFMVlPre( oMdl ) }/*bPre*/, {|oMdl| LFMVlPos( oMdl ) }/*bPos*/,{|| ComplZZC() }/*bCommit*/,/*bCancel*/)
    oModel:AddFields("ZZCMASTER", ,oStZZC)
    oModel:SetPrimaryKey({"ZZC_FILIAL","ZZC_PRODUT","ZZC_LOCORI"})
    oModel:SetDescription("Gestão de Ressuprimento")
    oModel:GetModel("ZZCMASTER"):SetDescription("Gestão de Ressuprimento")

Return( oModel )


//View MVC
Static Function VIEWDEF()

    Local oModel := ModelDef()
    Local oStZZC := FWFormStruct(2, "ZZC")
    Local oView := Nil

    oView := FWFormView():New()
    oView:SetModel(oModel)
    oView:AddField("VIEW_ZZC", oStZZC, "ZZCMASTER")
    oView:CreateHorizontalBox("TELA",100)
    oView:SetOwnerView("VIEW_ZZC","TELA")

Return( oView )


//Validações de Registros Alterados
Static Function LFMVlPre( oModel )

    Local nOperation := oModel:GetOperation()
    Local lRet := .T.
    Local cCampo := ReadVar()
    Local cNumSer := ""
    Local cLocal := ""
    Local cEnd := ""
    Local cProd := ""

    If nOperation == MODEL_OPERATION_UPDATE

        If FwFldGet("ZZC_STATUS") == "T"
            Help( ,, "HELP","LFMVlPre", "Não é permitida alteração de uma Pré Transferência já executada.", 1, 0)
            lRet := .F.
        EndIf

        // Validar o Endereço ( Origem ou Destino ) informado na tela
        If lRet .And. cCampo $ "M->ZZC_ENDORI_M->ZZC_LOCALI"

            If cCampo == "M->ZZC_ENDORI"
                cLocal := FwFldGet("ZZC_LOCORI")
            ElseIf cCampo == "M->ZZC_LOCALI"
                cLocal := FwFldGet("ZZC_LOCDES")
            EndIf
            cProd := FwFldGet("ZZC_PRODUT")
            cEnd  := &cCampo

            DbSelectArea("SBE") // Cadastro do Endereço
            DbSetOrder(1) // BE_FILIAL + BE_LOCAL + BE_LOCALIZ + BE_ESTFIS
            If !SBE->( DbSeek( xFilial("SBE") + cLocal + cEnd ) )
                Help( ,, "HELP","LFMVlPre", "Não foi possível encontrar o Local " + AllTrim( cLocal ) + " e Endereço " + AllTrim( cEnd ), 1, 0)
                lRet := .F.
            EndIf

        EndIf

    EndIf

Return( lRet )


//Validações de Gravação
Static Function LFMVlPos( oModel )

    Local nOperation := oModel:GetOperation()
    Local lRet := .T.
    Local lUsaLote := .F.
    Local lUsaSubLote := .F.
    Local cReserva := ""
    Local cProd := ""
    Local cLocal := ""
    Local cLoteCtrl := ""
    Local cNumLote := ""
    Local cEndOri := ""
    Local nSaldo := 0
    Local nQuant := 0
    Local lTemSaldo := .F.

    If nOperation == MODEL_OPERATION_DELETE

        If FwFldGet("ZZC_STATUS") == "T"
            Help( ,, "HELP","LFMVlPos", "Não é permitida exclusão de uma Pré Transferência já executada.", 1, 0)
            lRet := .F.
        EndIf

        If FwFldGet("ZZC_STATUS") == "W"
            Help( ,, "HELP","LFMVlPos", "Não é permitida exclusão de um Serviço WMS.", 1, 0)
            lRet := .F.
        EndIf

    ElseIf nOperation == MODEL_OPERATION_UPDATE

        cProd       := FwFldGet( "ZZC_PRODUT" )
        cLocal      := FwFldGet( "ZZC_LOCORI" )
        cLoteCtrl   := FwFldGet( "ZZC_LOTECT" )
        cNumLote    := FwFldGet( "ZZC_NUMLOT" )
        cEndOri     := FwFldGet( "ZZC_ENDORI" )
        nQuant      := FwFldGet( "ZZC_QTRANS" )

        lUsaLote    := Rastro( cProd, "L" )
        lUsaSubLote := Rastro( cProd, "S" )

        If lUsaLote

            If Empty( cLoteCtrl )

                Help( ,, "HELP","LFMVlPos", "Esse produto utiliza Rastreabilidade e o campo do Lote está vazio.", 1, 0)
                lRet := .F.
            Else

                DbSelectArea("SB8")
                DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
                If !SB8->( DbSeek( xFilial("SB8") + cProd + cLocal + cLoteCtrl ) )
                    Help( ,, "HELP","LFMVlPos", "Não foi possível localizar o Lote " + AllTrim( cLoteCtrl ) +;
                        " para o Produto " + AllTrim( cProd ) +;
                        " e Local " + AllTrim( cLocal ), 1, 0)

                    lRet := .F.
                EndIf
            EndIf
        EndIf

        If lRet .And. lUsaSubLote

            If Empty( cLoteCtrl ) .Or. Empty( cNumLote )

                Help( ,, "HELP","LFMVlPos", "Esse produto utiliza Rastreabilidade e o campo Lote ou Sub-Lote está vazio.", 1, 0)
                lRet := .F.
            Else

                DbSelectArea("SB8")
                DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
                If !SB8->( DbSeek( xFilial("SB8") + cProd + cLocal + cLoteCtrl + cNumLote) )
                    Help( ,, "HELP","LFMVlPos", "Não foi possível localizar o Lote " + AllTrim( cLoteCtrl ) +;
                        " e Sub Lote " + AllTrim( cNumLote ) +;
                        " para o Produto " + AllTrim( cProd ) +;
                        " e Local " + AllTrim( cLocal ), 1, 0)

                    lRet := .F.
                EndIf
            EndIf
        EndIf

        // Jorge Alberto - Solutio - 14/02/2019 - Validar o saldo do endereço de Origem !
        If lRet

            dbSelectArea("SBF") // Saldos por Endereço
            dbSetOrder(1) // BF_FILIAL + BF_LOCAL + BF_LOCALIZ + BF_PRODUTO
            If !SBF->( DbSeek( xFilial( "SBF" ) + cLocal + cEndOri + cProd ) )
                Help( ,, "HELP","LFMVlPos", "Não foi possível encontrar o Local " + AllTrim( cLocal ) + " e Endereço " + AllTrim( cEndOri ) + " no cadastro de Saldos por Endereço.", 1, 0)
                lRet := .F.
            Else
                lTemSaldo := .F.

                While SBF->( !EOF() ) .And. SBF->BF_FILIAL + SBF->BF_LOCAL + SBF->BF_LOCALIZ + SBF->BF_PRODUTO == ;
                        xFilial( "SBF" ) + cLocal + cEndOri + cProd

                    nSaldo := SBF->BF_QUANT - ( SBF->BF_EMPENHO + AvalQtdPre("SBF",1) )
                    // Verifica o saldo conforme o Lote ou o Sub Lote
                        If ( nQuant <= nSaldo .And. IIf( lUsaLote, cLoteCtrl == SBF->BF_LOTECTL, IIF( lUsaSubLote, cNumLote == SBF->BF_NUMLOTE, .T. ) ) )
                        lTemSaldo := .T.
                        Exit
                    EndIf

                    SBF->( DbSkip() )
                EndDo

                If !lTemSaldo
                    Help( ,, "HELP","LFMVlPos", "Não foi encontrado Saldo para o Produto, Local Origem e Endereço Origem.", 1, 0)
                    lRet := .F.
                EndIf
            EndIf
        EndIf

        // Se teve alteração do Lote e tem reserva, deverá fazer a atualização
        If lRet .And. cLoteCtrl <> ZZC->ZZC_LOTECT .And. !Empty( cLoteCtrl )

            Begin Transaction

                cReserva := FwFldGet( "ZZC_RESERV" )

                If !Empty( cReserva )

                    DbSelectArea("SC0")
                    DbSetOrder(1) // C0_FILIAL + C0_DOCRES
                    SC0->( DbSeek( xFilial("SC0") + cReserva ) )

                    If !a430Reserv( {3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES, SC0->C0_OBS},;
                            SC0->C0_NUM,;
                            SC0->C0_PRODUTO,;
                            SC0->C0_LOCAL,;
                            SC0->C0_QUANT,;
                            {SC0->C0_NUMLOTE, SC0->C0_LOTECTL, SC0->C0_LOCALIZ, SC0->C0_NUMSERI};
                            )

                        lRet := .F.
                        DisarmTransaction()
                        Break // Vai para o próximo Comando após o "End Transaction"

                        Else

                        // Pega o sequencial da Reserva
                        cReserva := CriaVar("C0_NUM")

                        dbSelectArea("SC0")
                        dbSetOrder(1)
                        MsSeek(xFilial("SC0")+cReserva)
                        While Found()
                            If ( __lSx8 )
                                ConfirmSx8()
                            EndIf
                            // Se já existe essa numeração, deverá pegar um novo
                            cReserva := GetSx8Num("SC0","C0_NUM")
                            MsSeek(xFilial("SC0")+cReserva)
                        EndDo

                        // Chama a rotina padrão para incluir a Reserva(SC0) e gerar o Empenho(SD4).
                        If !a430Reserv( { 1, "LB", "", cUserName, xfilial("ZZC"), "Gerado por Ressuprimento"},;
                                cReserva, FwFldGet("ZZC_PRODUT"), FwFldGet("ZZC_LOCORI"), FwFldGet("ZZC_QTRANS"),;
                                {FwFldGet("ZZC_NUMLOT"), FwFldGet("ZZC_LOTECT"), FwFldGet("ZZC_ENDORI"), FwFldGet("ZZC_NUMSER") }, {}, {} )

                            RollBackSX8()
                            lRet := .F.
                            DisarmTransaction()
                            Break // Vai para o próximo Comando após o "End Transaction"

                            Else

                            // Confirma a numeração da Reserva
                            If ( __lSx8 )
                                ConfirmSx8()
                            EndIf
                            // Atualiza o registro posicionado com o número da Reserva
                            RecLock( "ZZC", .F.)
                            ZZC->ZZC_RESERV := cReserva
                            MsUnLock()
                        EndIf
                    EndIf
                EndIf

            End Transaction

            If !lRet
                Help( ,, "HELP","LFMVlPos", "Não foi possível alterar a Reserva, por favor verifique os dados informados e tente novamente", 1, 0)
            EndIf

        EndIf

    EndIf

Return( lRet )



Static Function ComplZZC( oModel )

    Local lRet
    lRet := FWFormCommit( oModel /*<oModel >*/,/*[ bBefore ]*/,/*[ bAfter ]*/,/*[ bAfterSTTS ]*/,/*<bInTTS >*/,{|oModel| GeraCmpl( oModel )}/*[ bABeforeTTS ]*/,/* <bIntegEAI > */ )

Return( lRet )


Static Function GeraCmpl( oModel )

    Local nOperation, aArea, cFilZZA, dDtPrVe, cReserva, cLoteCtrl

    aArea := GetArea()
    nOperation := oModel:GetOperation()

    dDtPrVe := FwFldGet("ZZC_DTPRVE") // Pega o valor digitado na tela
    cLoteCtrl := FwFldGet("ZZC_LOTECT")
    cFilZZA := xFilial("ZZA")

    If nOperation == MODEL_OPERATION_UPDATE

        // #########################################################################################################################
        // Se durante a alteração, a Data de Previsão de entrega foi alterada, então deverá alterar tambem na Solicitação Manual. ##
        // #########################################################################################################################
        If dDtPrVe <> ZZC->ZZC_DTPRVE .And. !Empty( ZZC->ZZC_DOCZZA )

            // #####################################
            // Posicionar no ZZA e alterar a data ##
            // #####################################
            DbSelectArea("ZZA")
            DbSetOrder( 1 )
            If ZZA->( DbSeek( cFilZZA + ZZC->ZZC_DOCZZA + ZZC->ZZC_PRODUT ) )

                While ZZA->( !EOF() ) .And. ZZA->ZZA_FILIAL + ZZA->ZZA_DOC + ZZA_PRODUT == cFilZZA + ZZC->ZZC_DOCZZA + ZZC->ZZC_PRODUT

                    // Jorge Alberto - Solutio - 06/02/2019 - Incluido o relacionamento: ZZA->ZZA_OPREFE == ZZC->ZZC_OPREFE
                    If ZZA->ZZA_OPREFE == ZZC->ZZC_OPREFE
                        RecLock( "ZZA", .F.)
                        ZZA->ZZA_DATPRV := dDtPrVe
                        MsUnLock()
                    EndIf

                    ZZA->( DbSkip() )
                EndDo
            EndIf
        EndIf

    ElseIf nOperation == MODEL_OPERATION_DELETE

        If !Empty( ZZC->ZZC_DOCZZA )
            DbSelectArea("ZZA")
            DbSetOrder( 1 ) // ZZA_FILIAL + ZZA_DOC + ZZA_PRODUT
            If ZZA->( DbSeek( cFilZZA + ZZC->ZZC_DOCZZA ) )
                While ZZA->( !EOF() ) .And. ZZA->ZZA_FILIAL + ZZA->ZZA_DOC == cFilZZA + ZZC->ZZC_DOCZZA

                    // Jorge Alberto - Solutio - 06/02/2019 - Incluido o relacionamento: ZZA->ZZA_OPREFE == ZZC->ZZC_OPREFE
                    If ( ZZA->ZZA_PRODUT == ZZC->ZZC_PRODUT .And. ZZA->ZZA_OPREFE == ZZC->ZZC_OPREFE )

                        // Função que retorna a Quantidade Original ( normalmente a quantidade solicitada pelo usuário )
                        nQtOrig := ZZC->ZZC_QTRANS

                        RecLock( "ZZA", .F.)
                        ZZA->ZZA_QUANT := ZZA->ZZA_QUANT + nQtOrig
                        ZZA->ZZA_STATUS := "A"
                        MsUnLock()
                    EndIf
                    ZZA->( DbSkip() )
                EndDo
            EndIf
        EndIf

        // Caso tenha Reserva ( SC0 ) deverá excluir
        If !Empty( ZZC->ZZC_RESERV )

            DbSelectArea("SC0")
            DbSetOrder(1) // C0_FILIAL + C0_DOCRES
            SC0->( DbSeek( xFilial("SC0") + ZZC->ZZC_RESERV ) )

            If !a430Reserv( {3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES,SC0->C0_OBS},;
                    SC0->C0_NUM,;
                    SC0->C0_PRODUTO,;
                    SC0->C0_LOCAL,;
                    SC0->C0_QUANT,;
                    {SC0->C0_NUMLOTE,SC0->C0_LOTECTL,SC0->C0_LOCALIZ,SC0->C0_NUMSERI};
                    )
                Help( ,, "HELP", "GeraCmpl", "Não foi possível excluir a Reserva número " + ZZC->ZZC_RESERV, 1, 0)
                EndIf
        EndIf

    EndIf

    RestArea( aArea )

Return


//Abertura de Tela de Perguntas
User Function A10Filtros(nTpAcao)

    Local cPerg 	:= "KLLA106CAL" // Nome da pergunta no SX1

    If !pergunte(cPerg,.T.)
        Return(.T.)
    EndIf

    // Verifica a acao a ser executada ##
    If nTpAcao == 1
        U_A106Calc() // Executa o calculo de ressuprimento
    ElseIf nTpAcao == 2
        U_KLLA107T(.F.) // Executa a opcao de separacao
    EndIf

Return .T.


//Filtros ZZA
Static Function SFFilQuery()

    Local iTmp := 0
    Private _cQuery := ""
    Private aAlmox	:= StrTokArr( MV_PAR01, ";" ) //contem a lista de almoxarifados

    If Len(aAlmox) > 1
        _cQuery += " AND ZZA_LOCAL IN ( "
        For iTmp := 1 To Len(aAlmox)
            If iTmp == Len(aAlmox)
                _cQuery += "'"+AllTrim(aAlmox[iTmp])+"'"
            Else
                _cQuery += "'"+AllTrim(aAlmox[iTmp])+"',"
            EndIf
        Next iTmp
        _cQuery += ")"
    Else
        If !Empty(MV_PAR01)
            _cQuery += " AND ZZA_LOCAL = '"+AllTrim(MV_PAR01)+"'"
        EndIf
    EndIf

    If !Empty(MV_PAR02) .Or. !Empty(MV_PAR03)
        If !Empty(MV_PAR02) .And. !Empty(MV_PAR03)
            _cQuery += " AND ZZA_DATA >= '"+DTOS(MV_PAR02)+"' AND ZZA_DATA <= '"+DTOS(MV_PAR03)+"'"
        ElseIf !Empty(MV_PAR02) .And. Empty(MV_PAR03)
            _cQuery += " AND ZZA_DATA >= '"+DTOS(MV_PAR02)+"'"
        ElseIf Empty(MV_PAR02) .And. !Empty(MV_PAR03)
            _cQuery += " AND ZZA_DATA <= '"+DTOS(MV_PAR03)+"'"
        EndIf
    EndIf

    If !Empty(MV_PAR04) .Or. !Empty(MV_PAR05)
        If !Empty(MV_PAR04) .And. !Empty(MV_PAR05)
            _cQuery += " AND ZZA_DOC >= '"+AllTrim(MV_PAR04)+"' AND ZZA_DOC <= '"+AllTrim(MV_PAR05)+"'"
        ElseIf !Empty(MV_PAR04) .And. Empty(MV_PAR05)
            _cQuery += " AND ZZA_DOC >= '"+AllTrim(MV_PAR04)+"'"
        ElseIf Empty(MV_PAR04) .And. !Empty(MV_PAR05)
            _cQuery += " AND ZZA_DOC <= '"+AllTrim(MV_PAR05)+"'"
        EndIf
    EndIf

    If !Empty(MV_PAR06) .Or. !Empty(MV_PAR07)
        If !Empty(MV_PAR06) .And. !Empty(MV_PAR07)
            _cQuery += " AND ZZA_OPREFE >= '"+AllTrim(MV_PAR06)+"' AND ZZA_OPREFE <= '"+AllTrim(MV_PAR07)+"'"
        ElseIf !Empty(MV_PAR06) .And. Empty(MV_PAR07)
            _cQuery += " AND ZZA_OPREFE >= '"+AllTrim(MV_PAR06)+"'"
        ElseIf Empty(MV_PAR06) .And. !Empty(MV_PAR07)
            _cQuery += " AND ZZA_OPREFE <= '"+AllTrim(MV_PAR07)+"'"
        EndIf
    EndIf
    
    If !Empty(MV_PAR08) .Or. !Empty(MV_PAR09)
        If !Empty(MV_PAR08) .And. !Empty(MV_PAR09)
            _cQuery += " AND ZZA_PRODUT >= '"+AllTrim(MV_PAR08)+"' AND ZZA_PRODUT <= '"+AllTrim(MV_PAR09)+"'"
        ElseIf !Empty(MV_PAR08) .And. Empty(MV_PAR09)
            _cQuery += " AND ZZA_PRODUT >= '"+AllTrim(MV_PAR08)+"'"
        ElseIf Empty(MV_PAR08) .And. !Empty(MV_PAR09)
            _cQuery += " AND ZZA_PRODUT <= '"+AllTrim(MV_PAR09)+"'"
        EndIf
    EndIf
    
    _cQuery += " AND ZZA_DOCDCF = '' AND ZZA_STATUS = 'A' " //nao gerou DCF e Status A = aguardando

Return _cQuery


//Filtros ZZB
Static Function SFFilQuZZB()

    Local _cQuery := ""
    Local iTmp := 0

    Private aAlmox	:= StrTokArr( MV_PAR01, ";" ) //contem a lista de almoxarifados
    Private cProdINI := MV_PAR08
    Private cProdFIM := MV_PAR09

    If Len(aAlmox) > 1
        _cQuery += " AND ZZB_LOCAL IN ( "
        For iTmp := 1 To Len(aAlmox)
            If iTmp == Len(aAlmox)
                _cQuery += "'"+AllTrim(aAlmox[iTmp])+"'"
            Else
                _cQuery += "'"+AllTrim(aAlmox[iTmp])+"',"
            EndIf
        Next iTmp
        _cQuery += ")"
    Else
        If !Empty(MV_PAR01)
            _cQuery += " AND ZZB_LOCAL = '"+AllTrim(MV_PAR01)+"'"
        EndIf
    EndIf
    
    IF !empty(cProdINI) .or. !empty(cProdFIM)
    	_cQuery += " AND ZZB_PRODUT >= '"+cProdINI+"' AND ZZB_PRODUT <= '"+cProdFIM+"' "
    ENDIF 

Return _cQuery


//Calculos do Ressuprimento
User Function A106Calc()

    Local oDlg
    Local oDlg1
    Local nSaldoLoc   := 0
    Local nOpcao      := 0
    Local nAtAcao     := 0
    Local nVetor      := 0
    Local nQtsol      := 0
    Local nSaldoOr    := 0
    Local nQDispLoc   := 0
    Local cProdOP     := ""
    Local cLocProc    := ""
    Local cLocOPProc  := ""
    Local cOpRefer    := ""
    Local cTpAcao     := ""
    Local cLocdest    := ""
    Local cLocOrig    := ""
    Local cLote       := ""
    Local cSubLote    := ""
    Local cNumSer     := ""
    Local cEnder      := ""
    Local cEndOrig    := ""
    Local cCodComp    := ""
    Local cNumRes     := ""
    Local _cQuery     := ""
    Local cOpRefe     := ""
    Local cPctQTrans  := PesqPict( "ZZC", "ZZC_QTRANS" )
    Local cNmUsuLoca  := Upper( AllTrim( UsrRetName( RetCodUsr() ) ) )
    Local lUsaLote    := .F.
    Local lUsaSubLote := .F.
    Local lReservar   := .T.
    Local lGravarZZC  := .T.
    Local lVldDtLote  := SuperGetMV("MV_VLDLOTE",.F.,.T.)
    Local aItem       := {}
    Local aCab	      := {}
    Local ddtneces    := CtoD("")
    Local i

    Private oLbx
    Private oMsgTelAca
    Private aVetor      := {}
    Private aItemDesc   := {}
    Private aItemAcao   := Sx3Box2Arr("ZZA_ACAO", @aItemDesc)
    Private bLineAcao   := { ||IF( ( ( nAtAcao := aScan( aItemDesc , {|e| ( e[2] == aVetor[ oLbx:nAT ][ P_ACAO ] ) } ) ) > 0 ), aItemDesc[nAtAcao,3], "" ) }
    Private lMsErroAuto := .F.

    //Especial para WMS
    Private aParam150 := {}

    _cQuery := "SELECT * "
    _cQuery += "  FROM " + RetSqlName("ZZA") +" "
    _cQuery += " WHERE ZZA_STATUS IN ( 'A', 'T' ) "
    _cQuery += "   AND ZZA_QUANT > 0 "
    _cQuery += "   AND D_E_L_E_T_ <> '*' "

    // Busca os filtros da ZZA
    _cQuery += SFFilQuery()

    DbUseArea(.t.,"TOPCONECT",TcGenQry(,,_cQuery),"ZZAQ",.f.,.f.)

    Dbselectarea("ZZAQ")
    While !Eof()

        cLocDest := ZZAQ->ZZA_LOCAL
        cDoc 	 := ZZAQ->ZZA_DOC
        nrecno   := ZZAQ->R_E_C_N_O_
        nQuant   := ZZAQ->ZZA_QUANT
        cOpRefer := ZZAQ->ZZA_OPREFE

        dbselectarea("SB1")
        dbsetorder(1)
        dbseek(xFilial("SB1") + ZZAQ->ZZA_PRODUT )

        cLocOrig := SB1->B1_LOCPAD
        cDesProd :=	AllTrim( SB1->B1_DESC )
        cLocProc := SB1->B1_LOCPAD //SB1->B1_LOCPROC
        lUsaLote    := Rastro( ZZAQ->ZZA_PRODUT, "L" )
        lUsaSubLote := Rastro( ZZAQ->ZZA_PRODUT, "S" )

        DbSelectArea("SB2")
        DbSetOrder(1)
        If DbSeek( xFilial("SB2") + ZZAQ->ZZA_PRODUT + cLocOrig )
            nSaldoOr := SB2->B2_QATU
        Else
            nSaldoOr := 0
        EndIf

        cTpAcao  := "1" // Nenhuma
        cLote    := ""
        cSubLote := ""
        cNumSer  := ""
        cEnder   := ZZAQ->ZZA_LOCALI //cLocDest
        cEndOrig := ""

        If !Empty( cOpRefer )

            cProdOP := Posicione( "SC2", 1, xFilial("SC2") + cOpRefer, "C2_PRODUTO" )
            cLocOPProc := Posicione( "SB1", 1, xFilial("SB1") + cProdOP, "B1_LOCPAD" )

            // Se "Local do Processo" do Produto da OP for igual do "Local do Processo" do Componente, setar a opção "Nenhuma"
            If cLocOPProc == cLocProc

                // Verifica se tem a opção 1 - Nenhuma
                If aScan( aItemDesc, {|x| x[2] == "1" } ) > 0
                    cTpAcao := "1" // Nenhuma
                EndIf
            Else

                dbSelectArea("SBF")
                dbSetOrder(2) // BF_FILIAL + BF_PRODUTO + BF_LOCAL
                dbSeek( xFilial( "SBF" ) + ZZAQ->ZZA_PRODUT + cLocOrig )
                While ( SBF->( !Eof() ) .And. SBF->BF_FILIAL + SBF->BF_PRODUTO + SBF->BF_LOCAL ==;
                        xFilial( "SBF" ) + ZZAQ->ZZA_PRODUT + cLocOrig ;
                        .And. Empty( cLote );
                        .And. Empty( cSubLote ) )

                    // Função SldEmpOP() é padrão, e pega o saldo do Empenho da OP (SD4).
                    aSldEmp := SldEmpOP(SBF->BF_PRODUTO,SBF->BF_LOCAL,SBF->BF_LOTECTL,SBF->BF_NUMLOTE,cOpRefer,SBF->BF_LOCALIZ,SBF->BF_NUMSERI,"L")

                    // Função AvalQtdPre() é padrão, e pega o saldo da SBF.
                    nSaldoLoc := SBF->BF_QUANT - ( SBF->BF_EMPENHO - aSldEmp[1] + AvalQtdPre( "SBF", 1 ) )

                        If nSaldoLoc > 0

                        dbSelectArea("SB8")
                        dbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
                        dbSeek(xFilial("SB8")+ZZAQ->ZZA_PRODUT+SBF->BF_LOCAL+SBF->BF_LOTECTL+If( lUsaSubLote, SBF->BF_NUMLOTE, "" ) )
                        While SB8->( !EOF() ) .And. SB8->B8_FILIAL + SB8->B8_PRODUTO + SB8->B8_LOCAL + SB8->B8_LOTECTL + If( lUsaSubLote, SB8->B8_NUMLOTE, "" ) ==;
                                xFilial("SB8") + ZZAQ->ZZA_PRODUT + SBF->BF_LOCAL + SBF->BF_LOTECTL + If( lUsaSubLote, SBF->BF_NUMLOTE, "" )

                                If lVldDtLote .And. SB8->B8_DATA > dDataBase
                                SB8->( DbSkip() )
                                Loop
                            EndIf

                            If ( dDataBase <= SB8->B8_DTVALID .And. ZZAQ->ZZA_QUANT <= nSaldoLoc )

                                If lUsaLote
                                    cLote    := SBF->BF_LOTECTL
                                    cNumSer  := SBF->BF_NUMSERI
                                    cEndOrig := SBF->BF_LOCALIZ
                                    cTpAcao  := "4" // Pre Transferencia

                                    //MsgInfo( "Lote: " + cLote + " com validade ate:" + DtoC( SB8->B8_DTVALID ) + " e quantidade solicitado é: " + cValToChar( ZZAQ->ZZA_QUANT ) + " e saldo do lote é: " + cValToChar( nSaldoLoc ) )
                                    Exit
                                ElseIf lUsaSubLote
                                    cSubLote := SBF->BF_NUMLOTE
                                    cNumSer  := SBF->BF_NUMSERI
                                    cEndOrig := SBF->BF_LOCALIZ
                                    cTpAcao  := "4" // Pre Transferencia

                                    //MsgInfo( "Sub Lote: " + cSubLote + " com validade ate:" + DtoC( SB8->B8_DTVALID ) + " e quantidade solicitado é: " + cValToChar( ZZAQ->ZZA_QUANT ) + " e saldo do lote é: " + cValToChar( nSaldoLoc ) )
                                    Exit
                                EndIf

                            EndIf

                            SB8->( DbSkip() )
                        EndDo
                    EndIf
                    dbSelectArea("SBF")
                    SBF->( dbSkip() )
                EndDo

            EndIf

        EndIf // If !Empty( cOpRefer )

        // Jorge Alberto - Solutio - 24/01/2019 - Conforme orientação do Elisandro via skype, se o Local de origem
        // e destino forem iguais, seta como Ação a opção 1 - Nenhuma.
        If cLocOrig == cLocDest
            // Verifica se tem a opção 1 - Nenhuma
            If aScan( aItemDesc, {|x| x[2] == "1" } ) > 0
                cTpAcao := "1" // Nenhuma
                cLote    := ""
                cSubLote := ""
                cNumSer  := ""
                cEnder   := ZZAQ->ZZA_LOCALI //cLocDest
                cEndOrig := ""
            EndIf
        EndIf

        // ##################################################################
        // Carrega o array com os dados que serão mostrados para o usuário ##
        // ##################################################################
        aAdd( aVetor, {	ZZAQ->ZZA_DATNES,;
            			ZZAQ->ZZA_DATPRV,;
            			ZZAQ->ZZA_DOC   ,;
            			ZZAQ->ZZA_PRODUT,;
            			cDesprod        ,;
            			ZZAQ->ZZA_USUARI,;
            			cTpAcao         ,;
            			cLocOrig        ,;
            			cLocDest        ,;
            			cEnder          ,;
            			"SM"            ,;
            			ZZAQ->ZZA_QUANT ,;
            			nSaldoOr        ,;
            			ZZAQ->ZZA_OPREFE,;
            			nrecno          ,;
            			ZZAQ->ZZA_QUANT ,;
            			.T.             ,;
            			lUsaLote		,;
            			lUsaSubLote     ,;
            			ZZAQ->ZZA_DOC} )

        dbselectarea("ZZAQ")
        dbskip()

    Enddo

    dbselectarea("ZZAQ")
    dbclosearea()

    _cQuery := "Select * From "+RetSqlName("ZZB")+" where D_E_L_E_T_ <> '*' "
    _cQuery += SFFilQuZZB()

    DbUseArea(.t.,"TOPCONECT",TcGenQry(,,_cQuery),"ZZBQ",.f.,.f.)
    Dbselectarea("ZZBQ")
    ZZBQ->(DbGotop())
    
    While ZZBQ->(!Eof())

        cLocDest := ZZBQ->ZZB_LOCAL
        lUsaLote    := Rastro( ZZBQ->ZZB_PRODUT, "L" )
        lUsaSubLote := Rastro( ZZBQ->ZZB_PRODUT, "S" )

        If ZZBQ->ZZB_LE > 0
            nQtle := ZZBQ->ZZB_LE
        Else
            nQtle := 1
        EndIf

        dbselectarea("SB1")
        dbsetorder(1)
        dbseek(xFilial("SB1") + ZZBQ->ZZB_PRODUT)

        cDesProd :=	Alltrim( SB1->B1_DESC )
        cLocaliz := SB1->B1_LOCALIZ

        Do Case
        Case SB1->B1_TIPE == "D"
            ddtneces := ddatabase + SB1->B1_PE
        Case SB1->B1_TIPE == "S"
            ddtneces := ddatabase + (SB1->B1_PE * 7)
        Case SB1->B1_TIPE == "M"
            ddtneces := ddatabase + (SB1->B1_PE * 30)
        Case SB1->B1_TIPE == "A"
            ddtneces := ddatabase + (SB1->B1_PE * 365)
        OtherWise
            ddtneces := ddatabase
        EndCase

        cLocOrig := SB1->B1_LOCPAD
        cDoc := ""

        //SALDOS NA ORIGEM - UTILIZAR A SBF PARA VERIFICAÇÃO, CASO CONTROLE ENDEREÇO
        IF cLocaliz <> "S"

            DbSelectArea("SB2")
            dbsetorder(1)
            If DbSeek(xFilial("SB2") + ZZBQ->ZZB_PRODUT + cLocOrig )
                nSaldoOr := SaldoSB2()
            Else
                nSaldoOr := 0
            EndIf

        ELSE

            //Saldo disponível na SBF - na origem - qualquer lote
            _cLoteCTL := Padr( " " , TamSx3("DC_LOTECTL")[1] )
			_cLocaliz := Padr( " " , TamSx3("DC_LOCALIZ")[1] )
			_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
			_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

			//Consulta o saldo do produto no endereço - independente do lote
			nSaldoSBF := U_KLLSldSBF(cLocOrig,_cLocaliz,ZZBQ->ZZB_PRODUT,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
			nSaldoRF  := U_KLLSldSBF(cLocOrig,_cLocaliz,ZZBQ->ZZB_PRODUT,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
			nSaldoOr  := nSaldoSBF + nSaldoRF

        ENDIF

        //SALDOS NO DESTINO - UTILIZAR A SBF PARA VERIFICAÇÃO, CASO CONTROLE ENDEREÇO
        IF cLocaliz <> "S"

            DbSelectArea("SB2")
            dbsetorder(1)
            If DbSeek(xFilial("SB2") + ZZBQ->ZZB_PRODUT + cLocDest )
                nQDispLoc := SaldoSB2()
            Else
                nQDispLoc := 0
            EndIf

        ELSE

            //Saldo disponível na SBF - no destino
            _cLoteCTL := Padr( " " , TamSx3("DC_LOTECTL")[1] )
			_cLocaliz := ZZBQ->ZZB_LOCALI
			_cNumSeri := Padr( " " , TamSx3("DC_NUMSERI")[1] )
			_cNumLote := Padr( " " , TamSx3("DC_NUMLOTE")[1] )

			//Consulta o saldo do produto no endereço - independente do lote
			nSaldoSBF := U_KLLSldSBF(cLocDest,_cLocaliz,ZZBQ->ZZB_PRODUT,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.F.,.F.,.F.,'1',.F.)
			nSaldoRF  := U_KLLSldSBF(cLocDest,_cLocaliz,ZZBQ->ZZB_PRODUT,_cNumSeri,_cLoteCTL,_cNumLote,.F.,.T.,.F.,.T.,'3')
			nQDispLoc    := nSaldoSBF + nSaldoRF

        ENDIF

        cTpAcao := "1"

        // #############################################################################################################################
        // Se o estoque disponível no Local de Destino é menor que o que foi configurado no Ressuprimento, então irá carregar na tela ##
        // #############################################################################################################################
        If nQDispLoc <= ZZBQ->ZZB_EMIN

            If ZZBQ->ZZB_LE > 0
                nQuant := ZZBQ->ZZB_LE
            Else
                nQuant := 1
            EndIf

            cLote    := ""
            cSubLote := ""
            cNumSer  := ""
            cEnder   := ZZBQ->ZZB_LOCALI //ALTERAÇÃO RAFAEL SCHEIBLER - 26/02/2019

            aAdd( aVetor, { dtos(ddatabase) ,;
                			dtos(ddtneces)  ,;
                			cDoc            ,;
                			ZZBQ->ZZB_PRODUT,;
                			cDesprod        ,;
                			cNmUsuLoca      ,;
                			cTpAcao         ,;
                			cLocOrig        ,;
                			cLocdest        ,;
                			cEnder          ,;
                			nQDispLoc		,;
                			"PR"            ,;
                			nQuant          ,;
                			nSaldoOr        ,;
                			""				,;
                			0               ,;
                			nQuant          ,;
                			.T.             ,;
                			lUsaLote		,;
                			lUsaSubLote		,;
                			""			} )

        EndIf

        dbselectarea("ZZBQ")
        dbskip()

    Enddo

    dbselectarea("ZZBQ")
    dbclosearea()

    If Len( aVetor ) == 0
        Help( ,, "HELP","A106Calc", "Não existem registros a consultar", 1, 0)
        Return
    EndIf

    dbSelectArea("ZZC")
    dbSetOrder(1)

    DEFINE MSDIALOG oDlg1 TITLE "Ação para Ressuprimento Almox" FROM 0,0 TO 500,1200 PIXEL

    // Jorge Alberto - Solutio - 30/11/2018 - Retirado campos conforme solicitação do Elisandro.
    @ 030,010 LISTBOX oLbx FIELDS HEADER "Data Necess.","Prev. Entr.", "Documento", "Produto", "Descrição do Produto","Solicitante","Ação  ",;
                                         "Local Origem","Local Destin.", "Ender. Destino","Sld Destino", "Tipo Res.", "Qtd. Sol",;
                                         "Saldo Local Padrao", "OP Refer","Doc. Man.";
    SIZE 580,190 OF oDlg PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],oLbx:Refresh())
    oLbx:SetArray( aVetor )
    oLbx:bLine := {|| { stod(aVetor[oLbx:nAt,P_DAT_NES]),;
        				stod(aVetor[oLbx:nAt,P_DAT_PRV]),;
        				aVetor[oLbx:nAt,P_DOC_ZZA],;
        				aVetor[oLbx:nAt,P_PRODUTO],;
        				aVetor[oLbx:nAt,P_DESC_PRO],;
        				aVetor[oLbx:nAt,P_USUARIO],;
        				Eval( bLineAcao ) ,;
        				aVetor[oLbx:nAt,P_LOC_ORIG],; //aVetor[oLbx:nAt,P_END_ORIG],;
        				aVetor[oLbx:nAt,P_LOC_DEST],;
        				aVetor[oLbx:nAt,P_END_DEST],;
        				aVetor[oLbx:nAt,P_SLD_DEST],; //Saldo do Destino - RAFAEL
        				aVetor[oLbx:nAt,P_TIPO_ORI],;
        				aVetor[oLbx:nAt,P_QUANT],;
        				aVetor[oLbx:nAt,P_SLD_ORIG],;
        				aVetor[oLbx:nAt,P_OPREFE],;
        				aVetor[oLbx:nAt,P_DOCZZA] } }

    oLbx:bLDblClick := { |nRow,nCol,nFlags| EditCpo( oLbx , aItemAcao , oLbx:ColPos ), KLLA106V( oLbx, oLbx:ColPos, aVetor[oLbx:nAt,P_PRODUTO] ) }
    oLbx:Refresh()

    @ 230,015 Button "Confirmar"	Size 37,12 PIXEL OF oDlg1 ACTION {|| IIF( KLLA106VF( oLbx, aVetor ), nOpcao := 1, ), IIF( nOpcao == 1, oDlg1:End(), ) }
    @ 230,055 Button "Cancelar"		Size 37,12 PIXEL OF oDlg1 ACTION(oDlg1:End(), nOpcao := 2)

    // Area de mensagens que fica ao lado dos botões
    oMsgTelAca := TSay():Create(oDlg1,{||""},233,130,,,,,,.T.,CLR_RED,CLR_WHITE,200,20)

    ACTIVATE MSDIALOG oDlg1 CENTERED

    If nOpcao == 1 // Clique no botão Confirmar

        cCodComp := SuperGetMV("ES_RESCOMP",,"001") // Código do Comprador quando a SC vem do Ressuprimento.
        aProdArr := {}

        For nVetor := 1 To Len(aVetor)

            cOpcao    := aVetor[nVetor,P_ACAO]  	// 1=Nenhuma, 2=Req WMS, 3=OP, 4=PT (Pré-Transferência), 5=Nao Atender
            cProduto  := PADR( aVetor[nVetor,P_PRODUTO]  , TAMSX3("B1_COD")[1] )
            nQuant    := aVetor[nVetor,P_QUANT]
            cSolicit  := aVetor[nVetor,P_USUARIO]
            nsaldoOr  := aVetor[nVetor,P_SLD_ORIG]
            cDoc      := aVetor[nVetor,P_DOC_ZZA]
            nRecno	  := aVetor[nVetor,P_REC_ZZA]
            cUM		  := Alltrim(Posicione("SB1", 1, xFilial("SB1") + cProduto, "B1_UM"))
            nQtdpc    := Posicione("SB2", 1, xFilial("SB2") + cProduto + aVetor[nVetor,P_LOC_DEST], "B2_SALPEDI")
            cLocOrig  := PADR( aVetor[nVetor,P_LOC_ORIG]  , 2 )
            cLocdest  := PADR( aVetor[nVetor,P_LOC_DEST]  , 2 )
            cLote     := "" //PADR( aVetor[nVetor,P_LOTE]  	 , TAMSX3("C0_LOTECTL")[1] )
            cSubLote  := "" //PADR( aVetor[nVetor,P_SUB_LOTE] , TAMSX3("C0_NUMLOTE")[1] )
            cNumSerie := "" //PADR( aVetor[nVetor,P_NUM_SERIE], TAMSX3("C0_NUMSERI")[1] )
            cEndereco := PADR( aVetor[nVetor,P_END_DEST] , TAMSX3("C0_LOCALIZ")[1] )
            cEndOrig  := "" //PADR( aVetor[nVetor,P_END_ORIG] , TAMSX3("C0_LOCALIZ")[1] )
            lReservar := aVetor[nVetor,P_RESERVAR]
            cOpRefe   := aVetor[nVetor,P_OPREFE]

            nQtreal := nQuant

            If cOpcao == "2" //Gera solicitação ao WMS

                Begin Transaction

                    cEndReq 	:= ""
                    cEstFis 	:= ""
                    cServReq	:= ""
                    nPosDCF    	:= 0

                    cDoctoDCF 	:=  GetSX8Num('DCF','DCF_DOCTO')

                    DBSelectArea("DCF")
                    dbOrderNickName("DCFDOC")
                    MsSeek(xFilial("DCF")+cDoctoDCF)

                    While Found()
                        If ( __lSx8 )
                            ConfirmSx8()
                        EndIf
                        // Se já existe essa numeração, deverá pegar um novo
                        cDoctoDCF := GetSX8Num('DCF','DCF_DOCTO')
                        MsSeek(xFilial("DCF")+cDoctoDCF)
                    EndDo

                    //Rafael Scheibler - 27/02/2019 - Opção especial para KLL
                    dbSelectArea("SB5")
                    SB5->(dbSetOrder(1))
                    If SB5->(dbSeek(xFilial("SB5")+cProduto))
                        cEndReq  := SB5->B5_ENDREQ
                        cEstFisP := SB5->B5_CODZON

                        // Se o endereco nao estiver vazio, busca a estrutura fisica
                        If !Empty(cEndReq)
                            dbSelectArea("SBE")
                            SBE->(dbSetOrder(1))
                            If SBE->(dbSeek(xFilial("SBE")+cLocOrig+cEndReq))
                                cEstFis := SBE->BE_ESTFIS
                            EndIf
                        EndIf

                        cServReq := SB5->B5_SERVREQ
                    EndIf

                    lApanhe := .f.

                    //Procuro o Apanhe na SX5
                    aSX5 := FWGetSX5( "L6" )

                    For i:=1 to len(aSX5)

                        if "DLAPANHE()" $ aSX5[i,4]
                            lapanhe := .t.
                            exit
                        endif

                    Next i

                    if lApanhe

                        //Serv x Tarefa
                        DBSelectArea("DC5")
                        DBSetOrder(1)

                        IF DBSeek(xFilial("DC5")+cServReq) //DC5_FILIAL+DC5_SERVIC+DC5_ORDEM >> SÓ TEM UM ITEM

                            //Tarefa x Ativid
                            DBSelectArea("DC6")
                            DBSetOrder(1)
                            IF DBSeek(xFilial("DC6")+DC5->DC5_TAREFA) // SÓ TEM UM ITEM

                                cAtivid := DC6->DC6_ATIVID
                                cTarefa := DC6->DC6_TAREFA
                                nOrdST	:= DC6->DC6_ORDEM //Ordem do Serviço e Tarefa sempre são 01

                            ENDIF //DC6

                        ENDIF

                        //Extraido do WMSA500
                        // Matriz para criacao da DCF -- idem ao processo manual de requisição x wms
                        aParam150     := Array(32)
                        aParam150[01] := cProduto
                        aParam150[02] := cLocOrig
                        aParam150[03] := cDoctoDCF
                        aParam150[05] := ""
                        aParam150[06] := nQtreal
                        aParam150[07] := dDatabase
                        aParam150[09] := cServReq
                        aParam150[17] := "SD4"
                        aParam150[18] := ""//cLote
                        aParam150[19] := ""//cSubLote
                        aParam150[26] := cEndReq
                        aParam150[27] := cEstFis
                        CriaDCF('SD4',,,,aParam150,@nPosDCF)

                    ENDIF //lapanhe

                End Transaction

                ConfirmSx8()

                //Disparo automático da tarefa
                U_DISPSRV(.f.,nPosDCF)

                //Gravação do Registro conforme os apanhes gerados na rotina CRIADCF
                DBSelectArea("DCF")
                DBGoTo(nPosDCF)

                DBSelectArea("SDB")

                SET FILTER TO DB_IDDCF == DCF->DCF_ID .AND. DB_ORIGEM == DCF->DCF_ORIGEM .AND. DB_DOC = DCF->DCF_DOCTO
                SDB->(DBGotop())

                While SDB->(!eof())

                    //Efetuo a gravação do registro
                    RecLock("ZZC",.T.)
                    ZZC->ZZC_FILIAL := xfilial("ZZC")
                    ZZC->ZZC_LOCORI := cLocOrig
                    ZZC->ZZC_ENDORI := SDB->DB_LOCALIZ //cEndOrig
                    ZZC->ZZC_LOCDES := cLocdest
                    ZZC->ZZC_PRODUT := cProduto
                    ZZC->ZZC_QTDPC  := 0 //nQtdpc
                    ZZC->ZZC_DTPRVE := Date()
                    ZZC->ZZC_QTRANS := SDB->DB_QUANT
                    ZZC->ZZC_NUMSER :=  cNumSerie
                    ZZC->ZZC_LOTECT := SDB->DB_LOTECTL //O cria DCF é quem faz a escolha dos lotes ...
                    ZZC->ZZC_NUMLOT := cSubLote
                    ZZC->ZZC_LOCALI := cEndereco
                    ZZC->ZZC_STATUS := "W"		 //Disparado Serviço WMS (ajustada legenda)
                    ZZC->ZZC_RESERV := cNumRes
                    ZZC->ZZC_DOCDCF := cDoctoDCF//RECEBE O NRO DO DOCUMENTO GERADO PELA DCF
                    If !Empty( cOpRefe )
                        ZZC->ZZC_OPREFE := cOpRefe
                    EndIf
                    MsUnlock()

                   //atualizando ressuprimento manual ZZA - origem item
                    If !Empty(aVetor[nVetor,P_DOCZZA])
                    	dbSelectARea("ZZA")
                    	dbSetOrder(1) //ZZA_FILIAL+ZZA_DOC+ZZA_PRODUT
                        If (dbSeek(xFilial("ZZA") + aVetor[nVetor,P_DOCZZA] + ZZC->ZZC_PRODUT ) )
                   			RecLock("ZZA",.F.)
                   			ZZA->ZZA_DOCDCF := cDoctoDCF
                   			ZZA->ZZA_STATUS := "T" //Pre transf. gerada
                    		ZZA->(MsUnlock())

                    		//amarrando ZZC gerada com a ZZA
                    		dbSelectArea("ZZC")
                    		RecLock("ZZC",.F.)
                    		ZZC->ZZC_DOCZZA := ZZA->ZZA_DOC
                    		ZZC->(MsUnlock())
                        EndIf
                    EndIf

                    SDB->(DBSkip())

                EndDo

                //Removo o Filtro da SDB
                DBSelectArea("SDB")
                SET FILTER TO

            ElseIf cOpcao == "3" //Gera Ordem de produção

                Alert("Opção Desativada")

            ElseIf cOpcao == "4" // Pre-Transferência

                Alert("Opção Desativada")

            ElseIf cOpcao == "5" // Não Atender

                If !Empty( nrecno ) // Quando o recno vem da ZZB ele estará com 0 (zero)
                    DbSelectArea("ZZA")
                    DbGoTo( nrecno )
                    RecLock("ZZA",.F.)
                    	ZZA->ZZA_STATUS := "N" // Não Atender
                    	ZZA->ZZA_ACAO   := "5"
                    msunlock()
                EndIf

            EndIf

        Next

        MsgInfo( "Operação finalizada!!!", "Gestão de Ressuprimento" )

    EndIf

Return


    //Edicao de campos no Grid
Static Function EditCpo( oListBox , aOpt , nColPos )

    Local cFilSB2 := xFilial("SB2")
    Local cProd
    Local aDim
    Local aLocais := {}
    Local bSetGet
    Local bValid
    Local bChange
    Local oDlg
    Local oComboBox
    Local oGet
    Local cPctQTrans := PesqPict( "ZZC", "ZZC_QTRANS" )

    If (nColPos) == P_QUANT //quantidade

        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[oListBox:nAT][oListBox:ColPos], oListBox:aArray[oListBox:nAT][oListBox:ColPos] := u ) }
        bValid := {|| ValidQuant( oListBox ) }

        GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

        DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
        oGet := TGet():New( 0/*[nRow]*/, 0/*[nCol]*/, bSetGet, oDlg, 80/*[nWidth]*/, 50/*[nHeight]*/, cPctQTrans/*[cPict]*/, bValid, CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/, .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, /*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/, /*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, NIL/*[uParam23]*/, cValToChar( oListBox:aArray[oListBox:nAT][oListBox:ColPos] )/*[cReadVar]*/, NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/, .F./*[lHasButton]*/, .F./*[lNoButton]*/, NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/, NIL/*[nLabelColor]*/, ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, .F./*[lFocSel]*/ )
        oGet:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
        oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
        @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
        oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN , oDlg:End(0) }
        ACTIVATE MSDIALOG oDlg

    ElseIf nColPos == P_ACAO

        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[oListBox:nAT][nColPos], oListBox:aArray[oListBox:nAT][nColPos] := SubStr( u , 1 , 1 ) ) }
        bChange := {|| ValidQuant( oListBox ) }

        GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

        // Crio um popup para o combo
        DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
        oComboBox := TComboBox():New(0,0,bSetGet,aOpt,80,50,oDlg,NIL,bChange,/*bValid*/,NIL,NIL,.T.,NIL,NIL,.T.,NIL,.F.,NIL,NIL,NIL,oListBox:aArray[oListBox:nAT][nColPos])
        oComboBox:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
        oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
        @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
        oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN , oDlg:End(0) }
        ACTIVATE MSDIALOG oDlg

    ElseIf nColPos == P_NUM_SERIE

        bValid := NIL
        oMsgTelAca:SetText( "Tecle F4 para consultar o Número de Série" )
        oMsgTelAca:CtrlRefresh()
        Set Key VK_F4 To
        Set Key VK_F4 To ShowF4End()

        // Preenche com espaços até o limite de caracteres conforme o campo Numero de Série
        oListBox:aArray[oListBox:nAT][nColPos] := PadR( AllTrim( oListBox:aArray[oListBox:nAT][nColPos] ), 20, "" )
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[oListBox:nAT][nColPos], oListBox:aArray[oListBox:nAT][nColPos] := u ) }

        GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

        DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
        oGet := TGet():New( 0/*[nRow]*/, 0/*[nCol]*/, bSetGet, oDlg, 80/*[nWidth]*/, 50/*[nHeight]*/, ""/*[cPict]*/, bValid,;
            CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/,;
            .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, /*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/,;
            /*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, NIL/*[uParam23]*/, oListBox:aArray[oListBox:nAT][nColPos]/*[cReadVar]*/,;
            NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/, .F./*[lHasButton]*/, .F./*[lNoButton]*/,;
            NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/, NIL/*[nLabelColor]*/,;
            ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, .F./*[lFocSel]*/ )

        oGet:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
        oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
        @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
        oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN , oDlg:End(0) }
        ACTIVATE MSDIALOG oDlg

        Set Key VK_F4 To
        oMsgTelAca:SetText( "" )
        oMsgTelAca:CtrlRefresh()

        // Campos:  |----Local Origem----|     |--Endereço Origem--|      |--Endereço Destino-|      |-----Lote------|      |-----Sub Lote------|
        ElseIf (    nColPos == P_LOC_ORIG .Or. nColPos == P_END_ORIG .Or. /*nColPos == P_END_DEST .Or.*/ nColPos == P_LOTE /*.Or. nColPos == P_SUB_LOTE*/ ) .and. .T. == .F.

        _cOpcao := oListBox:aArray[oListBox:nAT][P_ACAO]

        //Adicionada opção 2 - Req. WMS
        If (_cOpcao == "1" .or. _cOpcao <> "3") .and. oListBox:aArray[oListBox:nAT][P_ACAO] <> "2"
            Help( ,, "HELP","EditCpo", "Ação informada não é de Pré Transferência, então não deverá ser informado esse campo.", 1, 0)
        Else

            If nColPos == P_LOC_ORIG  .and. .T. <> .F. //////// Local de Origem

                cProd := oListBox:aArray[oListBox:nAT, P_PRODUTO]

                DbSelectArea("SB2")
                DbSetOrder(1)
                If SB2->( DbSeek( cFilSB2 + cProd ) )

                    While SB2->( !EOF() ) .And. SB2->B2_FILIAL == cFilSB2 .And. SB2->B2_COD == cProd

                        AADD( aLocais, SB2->B2_LOCAL )

                        SB2->( DbSkip() )
                    EndDo

                Else
                    // Como não tem outros locais então deixa o que já foi carregado
                    AADD( aLocais, oListBox:aArray[oListBox:nAT, nColPos] )
                EndIf

                // Quando o usuário selecionar uma opção do array, também irá limpar os campos: "Ender. Orig", "Lote", "Sub Lote" e "Número Série".
                bSetGet := { |u| IF( PCount() == 0,;
                    oListBox:aArray[oListBox:nAT][nColPos],;
                    ( oListBox:aArray[oListBox:nAT][nColPos] := u,;
                    oListBox:aArray[oListBox:nAT][P_END_ORIG] := "",;
                    oListBox:aArray[oListBox:nAT][P_LOTE] := "",;
                    oListBox:aArray[oListBox:nAT][P_SUB_LOTE] := "",;
                    oListBox:aArray[oListBox:nAT][P_NUM_SERIE] := "" ) ) }
                GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

                // Crio um popup para o combo
                DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
                oComboBox := TComboBox():New(0,0,bSetGet,aLocais,80,50,oDlg,NIL,NIL,{ || .T. },NIL,NIL,.T.,NIL,NIL,.T.,NIL,.F.,NIL,NIL,NIL,oListBox:aArray[oListBox:nAT][nColPos])
                oComboBox:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
                oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
                @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
                oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN, oDlg:End(0) }
                ACTIVATE MSDIALOG oDlg

            ElseIf nColPos == P_LOTE

                bValid := {|| ValidLote( oListBox, "L" ) }
                oMsgTelAca:SetText( "Tecle F4 para consultar Lotes ou F5 para consultar os Saldos dos Lotes" )
                oMsgTelAca:CtrlRefresh()
                Set Key VK_F4 To
                Set Key VK_F4 To ShowF4Lote() // Mostra os Lotes
                Set Key VK_F5 To
                Set Key VK_F5 To ShowF5() // Mostra o Saldo dos Lotes

                // Preenche com espaços até o limite de caracteres conforme o campo de Lote
                oListBox:aArray[oListBox:nAT][nColPos] := PadR( AllTrim( oListBox:aArray[oListBox:nAT][nColPos] ), 20, "" )
                bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[oListBox:nAT][nColPos], oListBox:aArray[oListBox:nAT][nColPos] := u ) }

                GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

                DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
                oGet := TGet():New( 0/*[nRow]*/, 0/*[nCol]*/, bSetGet, oDlg, 80/*[nWidth]*/, 50/*[nHeight]*/, ""/*[cPict]*/, bValid,;
                    CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/,;
                    .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, /*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/,;
                    /*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, NIL/*[uParam23]*/, oListBox:aArray[oListBox:nAT][nColPos]/*[cReadVar]*/,;
                    NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/, .F./*[lHasButton]*/, .F./*[lNoButton]*/,;
                    NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/, NIL/*[nLabelColor]*/,;
                    ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, .F./*[lFocSel]*/ )

                oGet:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
                oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
                @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
                oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN , oDlg:End(0) }
                ACTIVATE MSDIALOG oDlg

                Set Key VK_F4 To
                Set Key VK_F5 To

                oMsgTelAca:SetText( "" )
                oMsgTelAca:CtrlRefresh()

            ElseIf nColPos == P_END_ORIG .Or. nColPos == P_END_DEST .and. .T. == .F.    // Endereço de Origem ou Destino

                Set Key VK_F4 To
                Set Key VK_F4 To ShowF4End()

                // Preenche com espaços até o limite de caracteres conforme cada campo
                oListBox:aArray[oListBox:nAT][oListBox:ColPos] := PadR( AllTrim( oListBox:aArray[oListBox:nAT][oListBox:ColPos] ), 15, "" )

                oMsgTelAca:SetText( "Tecla F3 ou F4 disponível para consultar os Endereços." )
                oMsgTelAca:CtrlRefresh()

                bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[oListBox:nAT][oListBox:ColPos], oListBox:aArray[oListBox:nAT][oListBox:ColPos] := u ) }
                bValid := {|| ValidEnder( oListBox ) }

                GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

                DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
                oGet := TGet():New( 0/*[nRow]*/, 0/*[nCol]*/, bSetGet, oDlg, 80/*[nWidth]*/, 50/*[nHeight]*/, ""/*[cPict]*/, bValid,;
                    CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/,;
                    .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, /*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/,;
                    /*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, NIL/*[uParam23]*/,;
                    oListBox:aArray[oListBox:nAT][oListBox:ColPos]/*[cReadVar]*/, NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/,;
                    .F./*[lHasButton]*/, .F./*[lNoButton]*/, NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/,;
                    NIL/*[nLabelColor]*/, ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, .F./*[lFocSel]*/ )
                oGet:cF3 := "SBE"
                oGet:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
                oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
                @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
                oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN , oDlg:End(0) }
                ACTIVATE MSDIALOG oDlg

                Set Key VK_F4 To

                oMsgTelAca:SetText( "" )
                oMsgTelAca:CtrlRefresh()

            ElseIf nColPos == P_SUB_LOTE

                oMsgTelAca:SetText( "Tecle F4 para consultar Sub Lotes ou F5 para consultar os Saldos dos Lotes" )
                oMsgTelAca:CtrlRefresh()
                Set Key VK_F4 To
                Set Key VK_F4 To ShowF4Lote() // Mostra os Lotes e Sub Lotes
                Set Key VK_F5 To ShowF5() // Mostra o Saldo dos Lotes e Sub Lotes

                // Preenche com espaços até o limite de caracteres conforme o campo
                oListBox:aArray[oListBox:nAT][oListBox:ColPos] := PadR( AllTrim( oListBox:aArray[oListBox:nAT][oListBox:ColPos] ), 6, "" )

                bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[oListBox:nAT][oListBox:ColPos], oListBox:aArray[oListBox:nAT][oListBox:ColPos] := u ) }
                bValid := {|| ValidLote( oListBox, "S" ) }

                GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula

                DEFINE MSDIALOG oDlg FROM 0,0 TO 0,0 STYLE nOR( WS_VISIBLE , WS_POPUP ) PIXEL WINDOW oListBox:oWnd
                oGet := TGet():New( 0/*[nRow]*/, 0/*[nCol]*/, bSetGet, oDlg, 80/*[nWidth]*/, 50/*[nHeight]*/, ""/*[cPict]*/, bValid,;
                    CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/,;
                    .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, /*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/,;
                    /*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, NIL/*[uParam23]*/,;
                    oListBox:aArray[oListBox:nAT][oListBox:ColPos]/*[cReadVar]*/, NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/,;
                    .F./*[lHasButton]*/, .F./*[lNoButton]*/, NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/,;
                    NIL/*[nLabelColor]*/, ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, .F./*[lFocSel]*/ )
                oGet:cF3 := ""
                oGet:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
                oDlg:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
                @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
                oBtn:bGotFocus	:= { || oDlg:nLastKey := VK_RETURN , oDlg:End(0) }
                ACTIVATE MSDIALOG oDlg

                Set Key VK_F4 To
                Set Key VK_F5 To

                oMsgTelAca:SetText( "" )
                oMsgTelAca:CtrlRefresh()

            EndIf

        EndIf

    EndIf

    oListBox:Refresh()

    Return( NIL )


//Validação de Quantidades
Static Function ValidQuant( oListBox )

    Local cPctQTrans := PesqPict( "ZZC", "ZZC_QTRANS" )
    Local cProd    := ""
    Local cLocal   := ""
    Local cLote    := ""
    Local cSubLote := ""
    Local nQuantLt := 0
    Local nQuant   := 0
    Local lRet     := .T.
    Local lUsaLote    := .F.
    Local lUsaSubLote := .F.
    Local lEmpPrev  := If(SuperGetMV("MV_QTDPREV")== "S",.T.,.F.)
    Local lBaixaEmp := .F.

    If oListBox:aArray[ oListBox:nAt, P_QUANT ] > oListBox:aArray[ oListBox:nAt, P_QUANT_ORIG ]
        Help( ,, "HELP","ValidQuant", "Quantidade informada é maior do que a quantidade " + AllTrim( Transform( oListBox:aArray[ oListBox:nAt, P_QUANT_ORIG ], cPctQTrans ) ) + " solicitada.", 1, 0)
        lRet := .F.
    ElseIf oListBox:aArray[ oListBox:nAt, P_QUANT ] < 0
        Help( ,, "HELP","ValidQuant", "Quantidade informada deve ser Maior ou igual do que zero.", 1, 0)
        lRet := .F.

        // Pré Transferência
    ElseIf oListBox:aArray[ oListBox:nAt, P_ACAO ] == "4"

        cProd    := oListBox:aArray[oListBox:nAT, P_PRODUTO ]
        cLocal   := oListBox:aArray[oListBox:nAT, P_LOC_ORIG ]
        cLote    := oListBox:aArray[oListBox:nAT, P_LOTE ]
        nQuant   := oListBox:aArray[oListBox:nAT, P_QUANT ]
        cSubLote := oListBox:aArray[ oListBox:nAt, P_SUB_LOTE ]

        lUsaLote    := Rastro( cProd, "L" )
        lUsaSubLote := Rastro( cProd, "S" )

        nQtreal := nQuant

        DbSelectArea("SB2")
        DbSetOrder(1)
        DbSeek( xFilial("SB2") + cProd + cLocal )

        dbSelectArea("SB8")

        // Jorge Alberto - Solutio - 28/01/209 - Ressuprimento VI - Validar o saldo do Lote/Sub Lote.
        If ( lUsaLote .And. !Empty( cLote ) )

            SB8->(dbSetOrder(3))// B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
            If !SB8->( dbSeek( xFilial('SB8') + cProd + cLocal + cLote ) )
                Help(' ', 1, 'A240LOTERR')
                lRet := .F.
            Else
                nQuantLt := SaldoLote( cProd, cLocal, cLote, "", lBaixaEmp )
            EndIf

        ElseIf ( lUsaSubLote .And. !Empty( cSubLote ) .And. !Empty( cLote ) )

            SB8->(dbSetOrder(2))// B8_FILIAL + B8_NUMLOTE + B8_LOTECTL + B8_PRODUTO + B8_LOCAL + DTOS(B8_DTVALID)
            If !SB8->( dbSeek( xFilial('SB8') + cSubLote + cLote + cProd + cLocal ) )
                Help(' ', 1, 'A240LOTERR')
                lRet := .F.
            Else
                nQuantLt := SB8Saldo(lBaixaEmp,.T.,nil,nil,nil,lEmpPrev,nil)
            EndIf

        EndIf

        If ( ( lUsaLote .And. !Empty( cLote ) ) .Or. ( lUsaSubLote .And. !Empty( cSubLote ) .And. !Empty( cLote ) ) )

            If nQuantLt <= 0
                Help( ,, "HELP","ValidQuant", "Quantidade do almox " + AllTrim( cLocal ) + " é menor ou igual a zero.", 1, 0)
            Else

                If nQtreal > nQuantLt
                    If MsgYesNo( "Não há saldo suficiente disponível no almox " + AllTrim( cLocal ) + ENTER + ENTER +;
                            "Clique em Sim para incluir a Pré Transferência com Reserva da quantidade existente atualmente " + ENTER + " OU " + ENTER +;
                            "Clique em Não para incluir a Pré Transferência sem realizar a Reserva.", "ValidQuant" )

                        nQuant := nQuantLt

                        oListBox:aArray[oListBox:nAT][ P_QUANT ]    := NoRound( nQuant, 0 )
                        oListBox:aArray[oListBox:nAT][ P_RESERVAR ] := .T.
                        Else
                        oListBox:aArray[oListBox:nAT][ P_RESERVAR ] := .F.
                    EndIf

                Else
                    oListBox:aArray[oListBox:nAT][ P_RESERVAR ] := .T.
                EndIf
            EndIf
        EndIf

    EndIf

    Return( lRet )


//Validação de Lote
Static Function ValidLote( oListBox, cTipo )

    Local lRet := .T.
    Local aArea := GetArea()
    Local aAreaSB8 := SB8->( GetArea() )
    Local cAlias := Alias()
    Local cLote := PadR( AllTrim( oListBox:aArray[ oListBox:nAt, P_LOTE ] ), 20, "" ) // Preenche com espaços a direita
    Local cSubLote := oListBox:aArray[ oListBox:nAt, P_SUB_LOTE ]
    Local cProd := oListBox:aArray[ oListBox:nAt, P_PRODUTO ]
    Local cLocal := oListBox:aArray[ oListBox:nAt, P_LOC_ORIG ]
    Local nQuant := oListBox:aArray[ oListBox:nAt, P_QUANT ]
    Local nQuantLt := 0
    Local lEmpPrev  := If(SuperGetMV("MV_QTDPREV")== "S",.T.,.F.)
    Local lBaixaEmp := .F.

    DbSelectArea("SB2")
    DbSetOrder(1)
    DbSeek( xFilial("SB2") + cProd + cLocal )

    If cTipo == "L" .And. oListBox:aArray[oListBox:nAT, P_USA_LOTE ] .And. !Empty( cLote )

        DbSelectArea("SB8")
        DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
        If !SB8->( DbSeek( xFilial("SB8") + cProd + cLocal + cLote ) )
            Help( ,, "HELP","ValidLote", "Não foi possível localizar o Lote " + AllTrim( cLote ) +;
                " para o Produto " + AllTrim( cProd ) +;
                " e Local " + AllTrim( cLocal ), 1, 0)
            lRet := .F.
        Else
            // Jorge Alberto - Solutio - 28/01/209 - Ressuprimento VI - Validar o saldo do Lote/Sub Lote.
            nQuantLt := SaldoLote( cProd, cLocal, cLote, "", lBaixaEmp )
        EndIf

        If !Empty( cAlias )
            DbSelectArea( cAlias )
        EndIf
        RestArea( aArea )
        RestArea( aAreaSB8 )

    ElseIf cTipo == "S" .And. oListBox:aArray[oListBox:nAT, P_USA_SUBLOTE ] .And. !Empty( cLote ) .And. !Empty( cSubLote )

        DbSelectArea("SB8")
        DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
        If !SB8->( DbSeek( xFilial("SB8") + cProd + cLocal + cLote + cSubLote ) )
            Help( ,, "HELP","ValidLote", "Não foi possível localizar o Lote " + AllTrim( cLote ) + " e Sub Lote " + AllTrim( cSubLote ) +;
                " para o Produto " + AllTrim( cProd ) +;
                " e Local " + AllTrim( cLocal ), 1, 0)
            lRet := .F.
        Else
            // Jorge Alberto - Solutio - 28/01/209 - Ressuprimento VI - Validar o saldo do Lote/Sub Lote.
            nQuantLt := SB8Saldo(lBaixaEmp,.T.,nil,nil,nil,lEmpPrev,nil)
        EndIf

        If !Empty( cAlias )
            DbSelectArea( cAlias )
        EndIf
        RestArea( aArea )
        RestArea( aAreaSB8 )

    EndIf

    // Jorge Alberto - Solutio - 28/01/209 - Ressuprimento VI - Validar o saldo do Lote/Sub Lote.
    If nQuant < nQuantLt
        Help( ,, "HELP","ValidLote", "Não existe saldo disponível para o Lote " + AllTrim( cLote ) + IIF(cTipo=="L", "", " e Sub Lote " + AllTrim( cSubLote )), 1, 0)
        lRet := .F.
    EndIf

    Return( lRet )


//Validação de Endereço
Static Function ValidEnder( oListBox )

    Local lRet := .T.
    Local aArea := GetArea()
    Local aAreaSBE := SBE->( GetArea() )
    Local cAlias := Alias()
    Local cEnd := ""
    Local cLocal := ""

    If oListBox:ColPos == P_END_ORIG
        cLocal := oListBox:aArray[ oListBox:nAt, P_LOC_ORIG ]
        cEnd := oListBox:aArray[ oListBox:nAt, P_END_ORIG ]
    ElseIf oListBox:ColPos == P_END_DEST
        cLocal := oListBox:aArray[ oListBox:nAt, P_LOC_DEST ]
        cEnd := oListBox:aArray[ oListBox:nAt, P_END_DEST ]
    EndIf

    If ! Empty( cEnd )

        DbSelectArea("SBE")
        DbSetOrder(1) // BE_FILIAL + BE_LOCAL + BE_LOCALIZ + BE_ESTFIS
        If !SBE->( DbSeek( xFilial("SBE") + cLocal + cEnd ) )
            Help( ,, "HELP","ValidEnder", "Não foi possível encontrar o Cadastro conforme Local " + AllTrim( cLocal ) + " e Endereço " + AllTrim( cEnd ), 1, 0)
            lRet := .F.
        EndIf

        //Rafael Scheibler - Não pode ser usado mesmo endereço de requisição do produto.
        DBSelectArea("SB5")
        DBSetOrder(1)
        DBSeek(xFilial("SB5")+SB1->B1_COD)

        IF cEnd == SB5->B5_ENDREQ
            MSGINFO("Endereço de Requisição não pode ser usado.","ERRO")
            lRet := .f.
        ENDIF

        If !Empty( cAlias )
            DbSelectArea( cAlias )
        EndIf
        RestArea( aArea )
        RestArea( aAreaSBE )

    EndIf

Return( lRet )


//Validação na Tela de cálculos
Static Function KLLA106V( oListBox, nColpos, cProd )

    Local nQtsol   := 0
    Local nSaldoOr := 0
    Local nQDispon := 0
    Local cValid   := ""

    If ( nColPos <> P_ACAO .And. nColPos <> P_LOC_ORIG ) // Coluna Ação e Local Origem
        Return
    EndIf

    cValid   := oListBox:aArray[oListBox:nAT][P_ACAO] // 1=Nenhuma, 2=SC, 3=OP, 4=PT (Pré-Transferência), 5=Não Atender
    nQtreal  := oListBox:aArray[oListBox:nAT][P_QUANT]
    nSaldoOr := oListBox:aArray[oListBox:nAT][P_SLD_ORIG] //Posicione("SB2", 1, xFilial("SB2") + cProd + oListBox:aArray[oListBox:nAT][ P_LOC_ORIG ], "B2_QATU")
    nQDispon := SaldoSB2()

    If cValid == "2" // Gera WMS

        If nQtreal < nQDispon

            //Tem saldo ... Pode Executar a ação
            /*
            If MessageBox("Há saldo em estoque desse produto no almox " + AllTrim( oListBox:aArray[oListBox:nAT][ P_LOC_ORIG ] ) + ", você pode fazer uma pré transferência, confirma a geração da Solicitação de Compras?","Ressuprimento",4) == 6
                oListBox:aArray[oListBox:nAT][ P_ACAO ] := "2"
            Else
                oListBox:aArray[oListBox:nAT][ P_ACAO ] := "4"
            EndIf
        EndIf

        dbselectarea("SG1")
        dbsetorder(1)
        If dbseek(xfilial("SG1")+cprod)
            If Alltrim(Posicione("SB1", 1, xFilial("SB1") + cprod, "B1_PRODSBP")) == "P"
                If MessageBox("há estrutura cadastrada para esse produto, você pode abrir uma Ordem de produção. Confirma a Geração da Solicitação de compras?","Ressuprimento",4) == 6
                    oListBox:aArray[oListBox:nAT][ P_ACAO ] := "2"
                Else
                    oListBox:aArray[oListBox:nAT][ P_ACAO ] := "3"
                EndIf
            EndIf

            */
        EndIf

    ElseIf cValid == "3" // OP

        dbselectarea("SG1")
        dbsetorder(1)
        dbseek(xfilial("SG1")+cprod)
        If !found()
            Help( ,, "HELP","KLLA106V", "Não há estrutura cadastrada para esse produto, não é possivel abrir uma Ordem de produção", 1, 0)
            oListBox:aArray[oListBox:nAT][ P_ACAO ] := "1"
        EndIf

    ElseIf cValid == "4" // Pre Transferencia

        If nQtreal > nQDispon .And. nQtsol > nSaldoOr

            If nSaldoOr > 0
                If MsgYesNo( "Não há saldo suficiente disponível deste produto no almox " + AllTrim( oListBox:aArray[oListBox:nAT][ P_LOC_ORIG ] ) + ", fazer à transferência parcial?", "KLLA106V" )
                    oListBox:aArray[oListBox:nAT][ P_ACAO ] := "4"
                EndIf
            Else
                Help( ,, "HELP","KLLA106V", "Não há saldo disponível deste produto no almox " + AllTrim( oListBox:aArray[oListBox:nAT][ P_LOC_ORIG ] ), 1, 0)
                oListBox:aArray[oListBox:nAT][ P_ACAO ] := "1" // Nenhuma
            EndIf

        EndIf

    EndIf

Return


//Validação do Array - Geral
Static Function KLLA106VF( oListBox )

    Local lRet := .T.
    Local nLin := 1
    Local aDados := oListBox:aArray

    For nLin := 1 To Len( aDados )

        If aDados[ nLin, P_ACAO ] == "4" // Transferencia

            If Empty( aDados[ nLin, P_END_ORIG ] ) // Endereço de Origem

                Help( ,, "HELP","KLLA106VF", "Não foi informado o Endereço de Origem na linha " + cValToChar( nLin ), 1, 0)
                lRet := .F.

            ElseIf Empty( aDados[ nLin, P_END_DEST ] ) // Endereço Destino

                Help( ,, "HELP","KLLA106VF", "Não foi informado o Endereço de Destino na linha " + cValToChar( nLin ), 1, 0)
                lRet := .F.

            ElseIf ( aDados[ nLin, P_USA_LOTE ] .Or. aDados[ nLin, P_USA_SUBLOTE ] ) .And. Empty( aDados[ nLin, P_LOTE ] ) // Lote

                Help( ,, "HELP","KLLA106VF", "Não foi informado o Lote na linha " + cValToChar( nLin ), 1, 0)
                lRet := .F.

            ElseIf aDados[ nLin, P_USA_SUBLOTE ] .And. Empty( aDados[ nLin, P_SUB_LOTE ] ) // Sub Lote

                Help( ,, "HELP","KLLA106VF", "Não foi informado o Sub Lote na linha " + cValToChar( nLin ), 1, 0)
                lRet := .F.

            Else

                DbSelectArea("SBE")
                DbSetOrder(1) // BE_FILIAL + BE_LOCAL + BE_LOCALIZ + BE_ESTFIS
                If !SBE->( DbSeek( xFilial("SBE") + aDados[ nLin, P_LOC_DEST ] + aDados[ nLin, P_END_DEST ] ) )
                    Help( ,, "HELP","KLLA106VF", "Não foi possível encontrar o Cadastro conforme o Local " + AllTrim( cLocal ) + " e Endereço " + AllTrim( cEnd ) + " na linha " + cValToChar( nLin ), 1, 0)
                    lRet := .F.
                EndIf

            EndIf

        EndIf

        // Se alguma linha está inválida, já pode sair do Loop dos dados
        If ! lRet
            Exit
        EndIf

    Next

Return( lRet )


//Função F4 Lotes
Static Function ShowF4Lote()

    Local cAliAtu := ""
    Local aArea := {}

    If lExecF
        Return
    EndIf

    cAliAtu := Alias()
    aArea := GetArea()
    lExecF := .T. // Variavel Private para executar as funções padrão apenas uma vez.

    // As variaveis abaixo NÃO devem ser declaradas, pois a função F4Lote() padrão utilizara o aCols para carregar os dados
    aCols := {{"","","","",.F.}}
    n := 1
    nPosLote := 1
    nPosLotCTL := 2
    nPosDValid := 3

    F4Lote(,,,"KLLA106", aVetor[oLbx:nAT,P_PRODUTO], aVetor[oLbx:nAT,P_LOC_ORIG] )

    If Len( aCols ) > 0
        // Na função padrão acima, o sistema carrega no aCols algumas informações
        If oLbx:ColPos == P_LOTE
            aVetor[oLbx:nAT,P_LOTE] := PadR( AllTrim( aCols[n,nPosLotCTL] ), 20, "" )
        ElseIf oLbx:ColPos == P_SUB_LOTE
            aVetor[oLbx:nAT,P_SUB_LOTE] := PadR( AllTrim( aCols[n,nPosLote] ), 6, "" )
        EndIf
    EndIf

    // Limpo as variaveis
    aCols := {}
    n := 1
    nPosLote := 1
    nPosLotCTL := 2
    nPosDValid := 3
    lExecF := .F.

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )

Return


//Função chamada pela Consulta Padrão Específica criada com
//nome "Ressuprimento", para que o usuário possa escolher
//uma Opção quando estiver campo de Endereço Origem/Destino.
User Function AltF4Campo()

    Local cCampo := ReadVar()
    Local cProd := ""
    Local cLocal := ""
    Local cLoteCtrl := ""
    Local cNumLote := ""
    Local nOpc := 0

    cProd := FwFldGet("ZZC_PRODUT")

    If cCampo $ "M->ZZC_LOTECT_M->ZZC_NUMLOT"

        nOpc := AVISO("Selecione uma opção", "Deseja realizar a consulta do Cadastro de Lote/Sub Lote ou dos Saldos ? ",;
            { "Saldos", "Cadastro", "Fechar"}, 2)

        If nOpc == 2
            MATC060() // Rotina padrão que irá mostrar o Saldo dos Lote/Sub Lote
        ElseIf nOpc == 1
            // As variaveis abaixo NÃO devem ser declaradas, pois a função F4Lote() padrão utilizara o aCols para carregar os dados
            aCols := {{"","","","",.F.}}
            n := 1
            nPosLote := 1
            nPosLotCTL := 2
            nPosDValid := 3
            cLocal := FwFldGet("ZZC_LOCORI")

            F4Lote(,,,"KLLA106", cProd, cLocal )

            If Len( aCols ) > 0 .And. !Empty( aCols[n,nPosLotCTL] )
                // aCols é carregada na função padrão F4Lote()
                cLoteCtrl := PadR( AllTrim( aCols[n,nPosLotCTL] ), 20, "" )
                cNumLote  := PadR( AllTrim( aCols[n,nPosLote] ), 6, "" )

                // Na função padrão acima, o sistema carrega no aCols algumas informações
                If cCampo == "M->ZZC_LOTECT"

                    DbSelectArea("SB8")
                    DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
                    If !SB8->( DbSeek( xFilial("SB8") + cProd + cLocal + cLoteCtrl ) )
                        Help( ,, "HELP","AltF4Campo", "Não foi possível localizar o Lote " + AllTrim( cLoteCtrl ) +;
                            " para o Produto " + AllTrim( cProd ) +;
                            " e Local " + AllTrim( cLocal ), 1, 0)

                    Else
                        cRetAltF4 := cLoteCtrl
                    EndIf


                ElseIf cCampo == "M->ZZC_NUMLOT"

                    DbSelectArea("SB8")
                    DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
                    If !SB8->( DbSeek( xFilial("SB8") + cProd + cLocal + cLoteCtrl + cNumLote ) )
                        Help( ,, "HELP","AltF4Campo", "Não foi possível localizar o Lote " + AllTrim( cLoteCtrl ) + " e Sub Lote " + AllTrim( cNumLote ) +;
                            " para o Produto " + AllTrim( cProd ) +;
                            " e Local " + AllTrim( cLocal ), 1, 0)

                    Else
                        cRetAltF4 := cNumLote
                    EndIf

                EndIf
            EndIf

            // Limpo as variaveis
            aCols := {}
            n := 1
            nPosLote := 1
            nPosLotCTL := 2
            nPosDValid := 3

        EndIf // validação "nOpc == 2" do retorno da função Aviso().

    ElseIf cCampo $ "M->ZZC_ENDORI_M->ZZC_LOCALIZ_M->ZZC_NUMSER"

        nOpc := AVISO("Selecione uma opção", "Deseja realizar a consulta do Cadastro do endereço ou dos Saldos ? ",;
            { "Saldos", "Cadastro", "Fechar"}, 2)

        // Abre a Consulta padrão do Cadastro de Endereços
        If nOpc == 2
            Conpad1(,,,"SBE", cRetAltF4 )
        ElseIf nOpc == 1

            // As variaveis abaixo NÃO devem ser declaradas, pois a função F4Localiz() padrão utilizara o aCols para carregar os dados
            aHeader := {}
            aCols := {}
            nPos241Loc := 3
            nPosLote := 4
            nPosLotCTL := 5
            nPosNumSer := 7
            n := Len( aCols )
            cTM := "501"

            aAdd(aHeader,{ "Produto" , "D3_COD",		"", 15, 0, ".f."," ", "C", "" } )
            aAdd(aHeader,{ "Local"   , "D3_LOCAL",		"", 15, 0, ".f."," ", "C", "" } )
            aAdd(aHeader,{ "Localiz" , "D3_LOCALIZ",	"", 15, 0, ".f."," ", "C", "" } )
            aAdd(aHeader,{ "Sub Lote", "D3_NUMLOTE",	"", 15, 0, ".f."," ", "C", "" } )
            aAdd(aHeader,{ "Lote"	 , "D3_LOTECTL",	"", 15, 0, ".f."," ", "C", "" } )
            aAdd(aHeader,{ "Quant"	 , "D3_QTDVEN" ,	"", 15, 2, ".f."," ", "N", "" } )
            aAdd(aHeader,{ "Num Seri", "D3_NUMSERI",	"", 15, 0, ".f."," ", "C", "" } )

            If cCampo == "M->ZZC_ENDORI"
                cLocal := FwFldGet("ZZC_LOCORI")
            ElseIf cCampo == "M->ZZC_LOCALI"
                cLocal := FwFldGet("ZZC_LOCDES")
            ElseIf cCampo == "M->ZZC_NUMSER"
                cLocal := FwFldGet("ZZC_LOCORI")
            EndIf

            aAdd( aCols, { cProd, cLocal, "", "", "", 0, "", .F. } )
            n := Len( aCols )

            F4Localiz(,,,"A241", cProd, cLocal,, "" )

            If Len( aCols ) > 0

                DbSelectArea("SBE")
                DbSetOrder(1) // BE_FILIAL + BE_LOCAL + BE_LOCALIZ + BE_ESTFIS
                If !SBE->( DbSeek( xFilial("SBE") + cLocal + aCols[n,nPos241Loc] ) )
                    Help( ,, "HELP","AltF4Campo", "Não foi possível encontrar o Local " + AllTrim( cLocal ) + " e Endereço " + AllTrim( aCols[n,nPos241Loc] ), 1, 0)
                    lRet := .F.
                ElseIf cCampo == "M->ZZC_ENDORI"
                    cRetAltF4 := aCols[n,nPos241Loc]
                ElseIf cCampo == "M->ZZC_LOCALI"
                    cRetAltF4 := aCols[n,nPos241Loc]
                ElseIf cCampo == "M->ZZC_NUMSER"
                    cRetAltF4 := aCols[n,nPosNumSer]
                EndIf

            EndIf

            aHeader := {}
            aCols := {}
            nPos241Loc := 3
            nPosLote := 4
            nPosLotCTL := 5
            nPosNumSer := 7
            n := 0
            cTM := ""
        EndIf // validação "nOpc == 2" do retorno da função Aviso().
    EndIf

Return(.T.)


    //Funcao F4 Endereços
Static Function ShowF4End()
    Local cAliAtu := ""
    Local cLocal := ""
    Local aArea := {}

    If lExecF
        Return
    EndIf

    cAliAtu := Alias()
    aArea := GetArea()
    lExecF := .T.

    // As variaveis abaixo NÃO devem ser declaradas, pois a função F4Localiz() padrão utilizara o aCols para carregar os dados
    aHeader := {}
    aCols := {}
    nPos241Loc := 3
    nPosLote := 5
    nPosLotCTL := 4
    nPosNumSer := 7

    aAdd(aHeader,{ "Produto" , "D3_COD",		"", 15, 0, ".f."," ", "C", "" } ) // 1
    aAdd(aHeader,{ "Local"   , "D3_LOCAL",		"", 15, 0, ".f."," ", "C", "" } ) // 2
    aAdd(aHeader,{ "Localiz" , "D3_LOCALIZ",	"", 15, 0, ".f."," ", "C", "" } ) // 3
    aAdd(aHeader,{ "Sub Lote", "D3_NUMLOTE",	"", 15, 0, ".f."," ", "C", "" } ) // 4
    aAdd(aHeader,{ "Lote"	 , "D3_LOTECTL",	"", 15, 0, ".f."," ", "C", "" } ) // 5
    aAdd(aHeader,{ "Quant"	 , "D3_QTDVEN" ,	"", 15, 2, ".f."," ", "N", "" } ) // 6
    aAdd(aHeader,{ "Num Seri", "D3_NUMSERI",	"", 15, 0, ".f."," ", "C", "" } ) // 7

    If oLbx:ColPos == P_END_ORIG
        cLocal := aVetor[oLbx:nAT,P_LOC_ORIG]
    ElseIf oLbx:ColPos == P_NUM_SERIE
        cLocal := aVetor[oLbx:nAT,P_LOC_ORIG]
    ElseIf oLbx:ColPos == P_END_DEST
        cLocal := aVetor[oLbx:nAT,P_LOC_DEST]
    EndIf

    aAdd( aCols, { aVetor[oLbx:nAT,P_PRODUTO], cLocal, "", "", "", 0, "", .F. } )

    n := Len( aCols )
    cTM := "501"

    //F4Localiz(,,,"A410", aVetor[oLbx:nAT,P_PRODUTO], cLocal )
    F4Localiz(,,,"A241", aVetor[oLbx:nAT,P_PRODUTO], cLocal,,"" )

    If Len( aCols ) > 0

        // Na função padrão acima, o sistema carrega no aCols algumas informações
        // Jorge Alberto - Solutio - 28/11/2018 - Alterando o campo.
        If oLbx:ColPos == P_END_ORIG // P_NUM_SERIE
            aVetor[oLbx:nAT,P_LOTE]     := PadR( AllTrim( aCols[ n, nPosLotCTL ] ), 20, "" )
            aVetor[oLbx:nAT,P_SUB_LOTE] := PadR( AllTrim( aCols[ n, nPosLote   ] ), 06, "" )
            aVetor[oLbx:nAT,P_NUM_SERIE]:= PadR( AllTrim( aCols[ n, nPosNumSer ] ), 20, "" )
            aVetor[oLbx:nAT,P_END_ORIG] := PadR( AllTrim( aCols[ n, nPos241Loc ] ), 15, "" )
        Else
            aVetor[oLbx:nAT,oLbx:ColPos] := PadR( AllTrim( aCols[ n, nPos241Loc ] ), 15, "" )
        EndIf

    EndIf

    aHeader := {}
    aCols := {}
    cTM := ""
    lExecF := .F.

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )

Return


    //F5 Exibição de Saldos
Static Function ShowF5()

    Local cAliAtu := ""
    Local aArea   := {}

    If lExecF
        Return
    EndIf

    cAliAtu := Alias()
    aArea   := GetArea()
    lExecF  := .T. // Variavel Private para executar as funções padrão apenas uma vez.

    MATC060() // Rotina padrão que irá mostrar o Saldo dos Lote

    lExecF := .F.

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aArea )

Return


    /*
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³Funcao    ³ A10FilPV ³ Autor ³ Jorge Alberto-Solutio ³ Data ³ 10/05/18 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descricao ³ Mostrar na tela os parametros para que o sistema encontre  ³±±
    ±±³          ³ a Solicitacao Manual e possa gerar o Pedido de Venda.      ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Parametros³ Nenhum                                                     ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Retorno   ³ Nenhum                                                     ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Lifemed                                                    ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
    */
User Function A10FilPV()
    Local aDados 	:= {}
    Local aArea     := GetArea()
    Local cAlias    := Alias()
    Local cPerg 	:= "KLLA106CA2"
    Local lEnd      := .F.

    aAdd(aDados,{ "Documento","Documento","Documento","mv_ch1","C",10 ,0,0,"C","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","",""," ","" })
    aAdd(aDados,{ "TES"      ,"TES"      ,"TES"      ,"mv_ch2","C",03 ,0,0,"C","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","",""," ","" })

    If pergunte(cPerg,.T.)
        Processa( { |lEnd| A10PedidoVenda(lEnd) } , "Liberando Faturamento", "Processamento....", .F. )
    EndIf

    If !Empty( cAlias )
        DbSelectArea( cAlias )
    EndIf
    RestArea( aArea )

Return


    /*
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³Funcao    ³A10PedidoVenda³ Autor³Jorge Alberto-Solutio ³Data ³ 10/05/18³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descricao ³ Incluir Pedido de Venda para a Solicitacao Manual que      ³±±
    ±±³          ³ foi informada na tela pelo usuario.                        ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Parametros³ Nenhum                                                     ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Retorno   ³ Nenhum                                                     ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Lifemed                                                    ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
    */
Static Function A10PedidoVenda()

    Local aCabec := {}
    Local aItens := {}
    Local aLinha := {}
    Local cItem  := "00"
    Local nPos   := 0
    Local cDoc   := ""
    Local dDtValid := CtoD("")

    PRIVATE lMsErroAuto := .F.

    //busca as informações do documento para gerar o pedido de venda com base nele
    _cQuery := "SELECT ZZC.*, A1_COD, A1_LOJA, A1_TRANSP "
    _cQuery += "  FROM "+RetSqlName("ZZC")+" ZZC "
    _cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 ON SA1.D_E_L_E_T_ <> '*' AND ZZC_LOCDES = A1_ATSEPAR "
    _cQuery += " WHERE ZZC.D_E_L_E_T_ <> '*' AND ZZC_D3_DOC <> '' AND ( ZZC_PEDIDO IS NULL OR ZZC_PEDIDO = '' ) "
    _cQuery += " AND ZZC_DOCZZA = '"+AllTrim(MV_PAR01)+"' "
    //Memowrit("c:\temp\gera_pv_"+AllTrim(MV_PAR01)+".sql", _cQuery)
    _cQuery := ChangeQuery(_cQuery)
    DbUseArea(.t.,"TOPCONECT",TcGenQry(,,_cQuery),"ZZCQ",.f.,.f.)

    ProcRegua(0)

    Dbselectarea("ZZCQ")
    If ZZCQ->(Eof())
        Alert("Não foi possível criar pedido para o documento solicitado. Verifique se o cliente está com o local configurado, "+;
            "ou se esse documento ainda não foi transformado em pedido de venda")
    Else
        aCabec := {}
        aItens := {}

        //busca o proximo numero do pedido
        cDoc := GetSxeNum("SC5","C5_NUM")
        RollBackSx8()
        DbSelectArea("SC5")
        DbSetOrder(1)
        While DbSeek( xFilial("SC5") + cDoc )
            ConfirmSX8()
            cDoc := GetSxeNum("SC5","C5_NUM")
        Enddo

        aadd(aCabec,{"C5_FILIAL"	,ZZCQ->ZZC_FILIAL	,Nil})
        aadd(aCabec,{"C5_NUM"   	,cDoc				,Nil})
        aadd(aCabec,{"C5_CLIENTE"   ,ZZCQ->A1_COD		,Nil})
        aadd(aCabec,{"C5_LOJACLI"	,ZZCQ->A1_LOJA		,Nil})
        aadd(aCabec,{"C5_TIPO"		,"N"				,Nil})
        aadd(aCabec,{"C5_TRANSP"	,ZZCQ->A1_TRANSP	,Nil})
        aadd(aCabec,{"C5_CONDPAG"	,"999"				,Nil})
        aadd(aCabec,{"C5_TABELA"	,"009"				,Nil})
        aadd(aCabec,{"C5_VEND1"		,"351"				,Nil})
        aadd(aCabec,{"C5_TPFRETE"	,"C"				,Nil})
        aadd(aCabec,{"C5_OBSPD"		,ZZCQ->ZZC_DOCZZA	,Nil})

        While ZZCQ->( !EOF() )

            IncProc("Processando itens")

            aLinha := {}

            // Jorge Alberto - Solutio - 28/11/2018 - Verifica se já existem registros com as mesmas características para somar as quantidades
            nPos := aScan( aItens , {|x| x[02,2] == ZZCQ->ZZC_PRODUT .And.;
                x[03,2] == ZZCQ->ZZC_LOCDES .And.;
                x[08,2] == ZZCQ->ZZC_NUMSER .And.;
                x[10,2] == ZZCQ->ZZC_LOTECT .And.;
                x[11,2] == ZZCQ->ZZC_NUMLOT } )

            If nPos > 0
                aItens[nPos,5,2] := aItens[nPos,5,2] + ZZCQ->ZZC_QTRANS

            Else
                nPrcTab := Posicione("DA1",1,xFilial("DA1")+"009"+ZZCQ->ZZC_PRODUT,"DA1_PRCVEN")

                If nPrcTab == 0 .Or. Empty(nPrcTab)
                    nPrcTab := 1
                EndIf

                cItem := Soma1( cItem, 2)

                // Jorge Alberto - Solutio - 28/11/2018 - Criada a função para pegar a Validade do Lote ou deixar a data vazia.
                dDtValid := DtValidLtS( ZZCQ->ZZC_PRODUT, ZZCQ->ZZC_LOCDES, ZZCQ->ZZC_LOTECT, ZZCQ->ZZC_NUMLOT )

                aadd(aLinha,{"C6_ITEM"		,cItem				,Nil}) // 1
                aadd(aLinha,{"C6_PRODUTO"	,ZZCQ->ZZC_PRODUT	,Nil}) // 2
                aadd(aLinha,{"C6_LOCAL"		,ZZCQ->ZZC_LOCDES	,Nil}) // 3
                //aadd(aLinha,{"C6_TES"		,"720"				,Nil}) // 4
                aadd(aLinha,{"C6_TES"		,MV_PAR02			,Nil}) // 4
                aadd(aLinha,{"C6_QTDVEN"	,ZZCQ->ZZC_QTRANS	,Nil}) // 5
                aadd(aLinha,{"C6_QTDLIB"	,0					,Nil}) // 6
                aadd(aLinha,{"C6_PRCVEN"	,nPrcTab			,Nil}) // 7
                aadd(aLinha,{"C6_LMSERIE"	,ZZCQ->ZZC_NUMSER	,Nil}) // 8
                aadd(aLinha,{"C6_LMVALID"	,dDtValid			,Nil}) // 9
                aadd(aLinha,{"C6_LMLOTE"	,ZZCQ->ZZC_LOTECT	,Nil}) // 10
                // Jorge Alberto - Solutio - 28/11/2018 - Inclusao do campo
                aadd(aLinha,{"C6_LMSBLOT"	,ZZCQ->ZZC_NUMLOT	,Nil}) // 11
                aadd(aItens,aLinha)

            EndIf

            ZZCQ->( DbSkip() )
        EndDo

        lMsErroAuto := .F.
        IncProc("Executando rotina automática de inclusão do PV")

        MSExecAuto({|x,y,z|mata410(x,y,z)},aCabec,aItens,3)

        If !lMsErroAuto
            MsgInfo("Incluido com sucesso o Pedido de Venda "+cDoc)

            ZZCQ->( DbGoTop() )

            DbSelectArea("ZZC")
            DbSetOrder(2)
            DbSeek(ZZCQ->ZZC_FILIAL+ZZCQ->ZZC_DOCZZA)
            While ZZC->( !EOF() ) .And. xFilial("ZZC") + ZZC->ZZC_DOCZZA == ZZCQ->ZZC_FILIAL + ZZCQ->ZZC_DOCZZA

                If Empty( ZZC->ZZC_PEDIDO ) .And. !Empty( ZZC->ZZC_D3_DOC )
                    RecLock("ZZC",.F.)
                    ZZC->ZZC_PEDIDO := cDoc
                    MsUnlock()
                EndIf

                ZZC->( DbSkip() )
            EndDo

        Else
            MostraErro()
        EndIf

    EndIf

    ZZCQ->(dbclosearea())

Return


    /*
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³Funcao    ³DtValidLtS³ Autor ³ Jorge Alberto-Solutio ³ Data ³ 10/05/18 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descricao ³ Criada a função para pegar a Validade do Lote ou então     ³±±
    ±±³          ³ deixar a data vazia.										  ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Parametros³ Nenhum                                                     ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Retorno   ³ Nenhum                                                     ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Lifemed                                                    ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
    */
Static Function DtValidLtS( _cProd, _cLocal, _cLoteCtrl, _cNumLote )

    Local dDtValid    := CtoD("")
    Local lUsaLote    := Rastro( _cProd, "L" )
    Local lUsaSubLote := Rastro( _cProd, "S" )

    If ( lUsaLote .And. !Empty( _cLoteCtrl ) )

        DbSelectArea("SB8")
        DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
        If SB8->( DbSeek( xFilial("SB8") + _cProd + _cLocal + _cLoteCtrl ) )
            dDtValid := SB8->B8_DTVALID
        EndIf

    EndIf

    If ( lUsaSubLote .And. !Empty( _cLoteCtrl ) .And. !Empty( _cNumLote ) )

        DbSelectArea("SB8")
        DbSetOrder(3) // B8_FILIAL + B8_PRODUTO + B8_LOCAL + B8_LOTECTL + B8_NUMLOTE + DTOS(B8_DTVALID)
        If SB8->( DbSeek( xFilial("SB8") + _cProd + _cLocal + _cLoteCtrl + _cNumLote ) )
            dDtValid := SB8->B8_DTVALID
        EndIf

    EndIf

Return( dDtValid )


//Função para consulta do saldo na SBF - RAFAEL SCHEBLES - 26/02/2019
Static Function SaldoSBF()

    Local _nSaldoSBF := 0
    Local cquerySBF := ""

    cquerySBF := "SELECT SUM(BF_QUANT) BF_QUANT "
    cquerySBF += "FROM "+RetSqlName("SBF")+" "
    cquerySBF += "WHERE BF_PRODUTO = '"+ZZBQ->ZZB_PRODUT+"' AND BF_LOCAL = '"+ZZBQ->ZZB_LOCAL+"' AND BF_LOCALIZ = '"+ZZBQ->ZZB_LOCALI+"' "
    cquerySBF += "AND D_E_L_E_T_ <> '*' "

    DbUseArea(.t.,"TOPCONECT",TcGenQry(,,cquerySBF),"SLDSBF",.f.,.f.)

    _nSaldoSBF := SLDSBF->BF_QUANT

    SLDSBF->(DBCloseArea())

Return _nSaldoSBF



//Função para Limpeza de ressuprimentos enviados para DCF 
//que não constam mais na tabela - chamada da rotina
User Function CLKLLA106()

//Local aAreaAnt := GETAREA()

    //Faz a correção de registros
    Processa( {|| PrcClean() },"Aguarde processando registros ZZC ..." )

    //RestArea(aAreaAnt)   // Retorna o ambiente anterior. Ou seja, as informações do alias SA1.
    DBSelectArea("ZZC")
    DBGotop()

    oBrowse:Refresh()



Return


//Rotina que executa a limpeza efetiva da ZZC
Static Function PrcClean()

Local cQuery := ""

    //Busca de todos os registros ZZC com Status W e que não possuem mais registro na DCF
    cQuery := "SELECT R_E_C_N_O_ "
    cQuery += "FROM "+RetSqlName("ZZC")+" "
    cQuery += "WHERE ZZC_STATUS = 'W' AND ZZC_FILIAL = '"+xFilial("ZZC")+"' "
    cQuery += "AND D_E_L_E_T_ <> '*' "
    cQuery += "AND ZZC_DOCDCF NOT IN (SELECT DISTINCT DCF_DOCTO FROM "+RetSqlName("DCF")+" WHERE DCF_FILIAL = '"+xFilial("DCF")+"' AND D_E_L_E_T_ <> '*') "
    cQuery += "AND ZZC_DOCDCF <> ' ' "

    //Produtos que possuem movimentação via convocacao
	if Select("xTmpZZC") <> 0
		xTmpZZC->(DbCloseArea())
	endif

    cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "xTmpZZC", .F., .T.)

    xTmpZZC->(DBGotop())
    
    nTotReg := Contar("xTmpZZC","!Eof()")
    ProcRegua(nTotReg)
    xTmpZZC->(DbGoTop())

    nRegP := 0
    nPerc := 0

    While xTmpZZC->(!eof())

        nRegP ++
	    nPerc := (nRegP/nTotReg)*100

        IncProc("Andamento: "+Transform(nPerc, "@E 999.99")+"%")

        ZZC->( dbGoTo( xTmpZZC->R_E_C_N_O_ ) )

        Reclock("ZZC",.f.)
            ZZC->(DBDelete())
        MsUnlock()

        xTmpZZC->(DBSkip())
    Enddo
 
RETURN NIL
