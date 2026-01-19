#INCLUDE "TOTVS.ch"
#INCLUDE "FILEIO.ch"

/*/{Protheus.doc} KLLR030
Gerar excel com o acompanhamento ( SC -> PC -> NF -> ATF ) das SC's CAPEX ( Unidades Requisitantes ).
Rotina chamada do menu Compras -> Relatórios -> Específicos -> Acompanhamento SC-CAPEX
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 26/11/2021
/*/
User Function KLLR030()
    If Pergunte( "KLLR030", .T. )

        If( Empty( MV_PAR01 ) .Or. Empty( MV_PAR02 ) .Or. MV_PAR03 <= 0 )
            MsgInfo("É obrigatório informar todos os parâmetros !")
        Else
            Processa({|| GeraExcel()}, "Consultando e gerando excel... Aguarde..." )
        EndIf
    EndIf
Return


Static Function GeraExcel()

    Local cArquivo    := DtoS(Date()) + Replace(Time(),":","") + ".xml"
    Local cPath       := GetTempPath()
    Local cAba        := ""
    Local cTabela     := ""
    Local cQuery      := ""
    //Local cTipoLancto := ""
    Local cAliasQry   := GetNextAlias()
    Local aTmN1Qtd    := TamSX3("N1_QUANTD")
    Local aTmCT2Vlr   := TamSX3("CT2_VALOR")
    Local nSaldo      := MV_PAR03
    Local nTotReg     := 0
    Local oExcel
    Local oExcelApp

    cQuery += "SELECT DISTINCT C1.C1_UNIDREQ, Y3.Y3_DESC, C1.C1_NUM, C1_EMISSAO, AK.AK_NOME, CASE WHEN CR.CR_DATALIB <> ' ' THEN 'Sim' ELSE 'Não' END JAAPROVADO, CR.CR_DATALIB, C7.C7_NUM, C7.C7_EMISSAO " + Chr(13)
    cQuery += ", D1.D1_DOC, D1.D1_SERIE, D1.D1_EMISSAO, F4_ATUATF, N0.N0_DESC01 AS CLASSIFICACAO, N1_CBASE, N1_ITEM, N1_AQUISIC, N1_QUANTD, N1_DESCRIC, N1_CHAPA, N1_GRUPO, NG_CCONTAB, CT1_DESC01 " + Chr(13)
    cQuery += ", CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_LP " + Chr(13)
    cQuery += "FROM " + RetSqlName("SC1") + " C1 " + Chr(13)
    cQuery += "INNER JOIN " + RetSqlName("SY3") + " Y3 ON ( Y3.Y3_FILIAL = '"+xFilial("SY3")+"' AND Y3.Y3_COD = C1.C1_UNIDREQ AND Y3.D_E_L_E_T_  = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SCR") + " CR ON ( C1.C1_FILIAL = CR.CR_FILIAL AND CR.CR_TIPO = 'SC' AND C1.C1_NUM = CR.CR_NUM AND CR.D_E_L_E_T_  = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SAK") + " AK ON ( AK.AK_FILIAL = CR.CR_FILIAL AND AK.AK_COD = CR.CR_APROV AND AK.D_E_L_E_T_  = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SC7") + " C7 ON ( C7.C7_FILIAL = C1.C1_FILIAL AND C7.C7_NUMSC = C1.C1_NUM AND C7.C7_ITEMSC = C1.C1_ITEM AND C7.D_E_L_E_T_  = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SD1") + " D1 ON ( D1.D1_FILIAL = C7.C7_FILIAL AND D1.D1_PEDIDO = C7.C7_NUM AND D1.D1_ITEMPC = C7.C7_ITEM AND D1.D_E_L_E_T_  = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SF4") + " F4 ON ( F4.F4_FILIAL = '"+xFilial("SF4")+"' AND CASE WHEN D1.D1_TES IS NOT NULL THEN D1.D1_TES ELSE C7.C7_TES END = F4.F4_CODIGO AND F4.D_E_L_E_T_  = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SN1") + " N1 ON ( N1.N1_FILIAL = D1.D1_FILIAL AND N1.N1_CBASE||N1.N1_ITEM = D1.D1_CBASEAF AND N1.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SN0") + " N0 ON ( N0.N0_FILIAL = '"+xFilial("SN0")+"' AND N0.N0_TABELA = '07' AND N0.N0_CHAVE = N1.N1_PATRIM AND N0.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SN3") + " N3 ON ( N3.N3_FILIAL = N1.N1_FILIAL AND N3.N3_CBASE = N1.N1_CBASE AND N3.N3_ITEM = N1.N1_ITEM AND N3.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SNG") + " NG ON ( NG.NG_FILIAL = N1.N1_FILIAL AND N1.N1_GRUPO = NG.NG_GRUPO AND NG.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("CT1") + " T1 ON ( T1.CT1_FILIAL = N3.N3_FILIAL AND N3.N3_CCONTAB = T1.CT1_CONTA AND C1.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("CV3") + " V3 ON ( V3.CV3_FILIAL = '"+xFilial("CV3")+"' AND V3.CV3_TABORI = 'SD1' AND V3.CV3_RECORI = D1.R_E_C_N_O_ AND V3.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "LEFT OUTER JOIN " + RetSqlName("CT2") + " T2 ON ( T2.CT2_FILIAL = '"+xFilial("CT2")+"' AND V3.CV3_RECDES = T2.R_E_C_N_O_ AND T2.D_E_L_E_T_ = ' ' ) " + Chr(13)
    cQuery += "WHERE C1.D_E_L_E_T_ = ' ' " + Chr(13)
    cQuery += "AND C1.C1_EMISSAO BETWEEN '" + DtoS(MV_PAR01) + "' AND '" + DtoS(MV_PAR02) + "' " + Chr(13)
    cQuery += "AND C1.C1_UNIDREQ <> ' ' " + Chr(13)
    cQuery += "ORDER BY C1_UNIDREQ, C1_NUM, CT2_LINHA " + Chr(13)

    //Memowrit( "c:\temp\kllr030.sql", cQuery)

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
    TCSetField( cAliasQry, "C1_EMISSAO", "D", 8, 0 )
    TCSetField( cAliasQry, "CR_DATALIB", "D", 8, 0 )
    TCSetField( cAliasQry, "C7_EMISSAO", "D", 8, 0 )
    TCSetField( cAliasQry, "D1_EMISSAO", "D", 8, 0 )
    TCSetField( cAliasQry, "N1_QUANTD" , "N", aTmN1Qtd[1], aTmN1Qtd[2] )
    TCSetField( cAliasQry, "CT2_VALOR" , "N", aTmCT2Vlr[1], aTmCT2Vlr[2] )

    If (cAliasQry)->( EOF() )
        MsgInfo("Sem dados conforme os parâmetros informados.")
    Else
    
        oExcel  := FWMSExcel():New()
        cAba    := "CAPEX"
        cTabela := "Acompanhamento de SC - CAPEX"

        // Criação de nova aba 
        oExcel:AddworkSheet(cAba)

        // Criação de tabela
        oExcel:AddTable(cAba,cTabela)
        oExcel:SetTitleBold( .T. )

        // AddColumn(< cWorkSheet >, < cTable >, < cColumn >, < nAlign >, < nFormat >, < lTotal >)
        // Alinhamento da coluna ( 1-Left,2-Center,3-Right )
        // Codigo de formatação ( 1-General,2-Number,3-Monetário,4-DateTime )
        oExcel:AddColumn(cAba,cTabela,"Número SC"           , 1, 2, .F. ) // (cAliasQry)->C1_NUM
        oExcel:AddColumn(cAba,cTabela,"Emissão SC"          , 2, 4, .F. ) // (cAliasQry)->C1_EMISSAO
        oExcel:AddColumn(cAba,cTabela,"Aprovador"           , 1, 1, .F. ) // (cAliasQry)->AK_NOME
        oExcel:AddColumn(cAba,cTabela,"Já aprovado"         , 1, 1, .F. ) // (cAliasQry)->JAAPROVADO
        oExcel:AddColumn(cAba,cTabela,"Data Aprovação"      , 2, 4, .F. ) // (cAliasQry)->CR_DATALIB
        oExcel:AddColumn(cAba,cTabela,"Numero PC"           , 1, 2, .F. ) // (cAliasQry)->C7_NUM
        oExcel:AddColumn(cAba,cTabela,"Emissão PC"          , 2, 4, .F. ) // (cAliasQry)->C7_EMISSAO
        oExcel:AddColumn(cAba,cTabela,"Num./Série NF"       , 1, 1, .F. ) // (cAliasQry)->D1_DOC / D1_SERIE
        oExcel:AddColumn(cAba,cTabela,"Data Entrada NF"     , 2, 4, .F. ) // (cAliasQry)->D1_EMISSAO
        // oExcel:AddColumn(cAba,cTabela,"Atualiza Ativo Fixo" , 1, 1, .F. ) // (cAliasQry)->F4_ATUATF
        // oExcel:AddColumn(cAba,cTabela,"Classificação"       , 1, 1, .F. ) // (cAliasQry)->CLASSIFICACAO
        oExcel:AddColumn(cAba,cTabela,"Código Base do Bem"  , 1, 2, .F. ) // (cAliasQry)->N1_CBASE
        oExcel:AddColumn(cAba,cTabela,"Número do Item"      , 1, 2, .F. ) // (cAliasQry)->N1_ITEM
        oExcel:AddColumn(cAba,cTabela,"Aquisição"           , 2, 4, .F. ) // (cAliasQry)->N1_AQUISIC
        oExcel:AddColumn(cAba,cTabela,"Quantidade"          , 3, 2, .F. ) // (cAliasQry)->N1_QUANTD
        oExcel:AddColumn(cAba,cTabela,"Descrição"           , 1, 1, .F. ) // (cAliasQry)->N1_DESCRIC
        oExcel:AddColumn(cAba,cTabela,"Número da Plaqueta"  , 1, 2, .F. ) // (cAliasQry)->N1_CHAPA
        // oExcel:AddColumn(cAba,cTabela,"Grupo"               , 1, 1, .F. ) // (cAliasQry)->N1_GRUPO
        // oExcel:AddColumn(cAba,cTabela,"Código Contábil"     , 1, 1, .F. ) // (cAliasQry)->NG_CCONTAB
        // oExcel:AddColumn(cAba,cTabela,"Descrição"           , 1, 1, .F. ) // (cAliasQry)->CT1_DESC01
        // oExcel:AddColumn(cAba,cTabela,"Lote"                , 1, 2, .F. ) // (cAliasQry)->CT2_LOTE
        // oExcel:AddColumn(cAba,cTabela,"Sub Lote"            , 1, 2, .F. ) // (cAliasQry)->CT2_SBLOTE
        // oExcel:AddColumn(cAba,cTabela,"Documento"           , 1, 2, .F. ) // (cAliasQry)->CT2_DOC
        // oExcel:AddColumn(cAba,cTabela,"Linha"               , 1, 2, .F. ) // (cAliasQry)->CT2_LINHA
        // oExcel:AddColumn(cAba,cTabela,"Tipo de Lançamento"  , 1, 2, .F. ) // cTipoLancto
        oExcel:AddColumn(cAba,cTabela,"Conta Débito"        , 1, 2, .F. ) // (cAliasQry)->CT2_DEBITO
        oExcel:AddColumn(cAba,cTabela,"Conta Crédito"       , 1, 2, .F. ) // (cAliasQry)->CT2_CREDIT
        oExcel:AddColumn(cAba,cTabela,"Valor"               , 3, 3, .F. ) // (cAliasQry)->CT2_VALOR
        oExcel:AddColumn(cAba,cTabela,"Histórico"           , 1, 1, .F. ) // (cAliasQry)->CT2_HIST
        // oExcel:AddColumn(cAba,cTabela,"C.C. Débito"         , 1, 2, .F. ) // (cAliasQry)->CT2_CCD
        // oExcel:AddColumn(cAba,cTabela,"C.C. Crédito"        , 1, 2, .F. ) // (cAliasQry)->CT2_CCC
        // oExcel:AddColumn(cAba,cTabela,"Lanc. Padrão"        , 1, 2, .F. ) // (cAliasQry)->CT2_LP

        // oExcel:AddRow(cAba,cTabela, { "","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" } )
        oExcel:AddRow(cAba,cTabela, { "Orçamento anual",Transform(MV_PAR03,"@E 999,999,999.99"),"","","","","","","","","","","","","","","","","" } )

        dbSelectarea(cAliasQry)
        dbGoTop()
        Count To nTotReg
        dbGoTop()
        ProcRegua( nTotReg )

        While (cAliasQry)->( .NOT. EOF() )

            // If Empty( (cAliasQry)->CT2_DC )
            //     cTipoLancto := ''
            // ElseIf (cAliasQry)->CT2_DC == '1'
            //     cTipoLancto := '1-Débito'
            // ElseIf (cAliasQry)->CT2_DC == '2'
            //     cTipoLancto := '2-Crédito'
            // ElseIf (cAliasQry)->CT2_DC == '3'
            //     cTipoLancto := '3-Partida Dobrada'
            // ElseIf (cAliasQry)->CT2_DC == '4'
            //     cTipoLancto := '4-Cont.Hist'
            // ElseIf (cAliasQry)->CT2_DC == '5'
            //     cTipoLancto := '5-Rateio'
            // ElseIf (cAliasQry)->CT2_DC == '6'
            //     cTipoLancto := '6-Lcto Padrão'
            // EndIf

                                        // IIF( Empty((cAliasQry)->F4_ATUATF), "", IIF( (cAliasQry)->F4_ATUATF == "S", "Sim", "Não") ),;
                                        // (cAliasQry)->CLASSIFICACAO,;
                                        // (cAliasQry)->N1_GRUPO,;
                                        // (cAliasQry)->NG_CCONTAB,;
                                        // (cAliasQry)->CT1_DESC01,;
                                        // (cAliasQry)->CT2_LOTE,;
                                        // (cAliasQry)->CT2_SBLOTE,;
                                        // (cAliasQry)->CT2_DOC,;
                                        // (cAliasQry)->CT2_LINHA,;
                                        // cTipoLancto,;
                                        // (cAliasQry)->CT2_CCD,;
                                        // (cAliasQry)->CT2_CCC,;
                                        // (cAliasQry)->CT2_LP;

            oExcel:AddRow(cAba,cTabela, {;
                                        (cAliasQry)->C1_NUM,;
                                        (cAliasQry)->C1_EMISSAO,;
                                        (cAliasQry)->AK_NOME,;
                                        (cAliasQry)->JAAPROVADO,;
                                        (cAliasQry)->CR_DATALIB,;
                                        (cAliasQry)->C7_NUM,;
                                        (cAliasQry)->C7_EMISSAO,;
                                        IIF( Empty((cAliasQry)->D1_DOC), "", (cAliasQry)->D1_DOC + " / " + (cAliasQry)->D1_SERIE ),;
                                        (cAliasQry)->D1_EMISSAO,;
                                        (cAliasQry)->N1_CBASE,;
                                        (cAliasQry)->N1_ITEM,;
                                        (cAliasQry)->N1_AQUISIC,;
                                        (cAliasQry)->N1_QUANTD,;
                                        (cAliasQry)->N1_DESCRIC,;
                                        (cAliasQry)->N1_CHAPA,;
                                        (cAliasQry)->CT2_DEBITO,;
                                        (cAliasQry)->CT2_CREDIT,;
                                        (cAliasQry)->CT2_VALOR,;
                                        (cAliasQry)->CT2_HIST;
                                        } )
            
            nSaldo := nSaldo - (cAliasQry)->CT2_VALOR

            IncProc( "Processando SC " + (cAliasQry)->C1_NUM )

            (cAliasQry)->( DbSkip() )
        EndDo
        oExcel:AddRow(cAba,cTabela, { "Saldo",Transform(nSaldo,"@E 999,999,999.99"),"","","","","","","","","","","","","","","","","" } )

        oExcel:Activate()
        oExcel:GetXMLFile(cArquivo)

        IncProc( "Abrindo arquivo..." )

        CpyS2T("\SYSTEM\"+cArquivo, cPath)

        Sleep(2000)
    
        oExcelApp := MsExcel():New()
        oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
        oExcelApp:SetVisible(.T.)

        Sleep(1000)

        oExcel:DeActivate()
        
        FreeObj(oExcel)
        FreeObj(oExcelApp)

        fErase( "\SYSTEM\"+cArquivo )// apaga o arquivo do Servidor
    EndIf

    (cAliasQry)->( DbCloseArea() )

Return
