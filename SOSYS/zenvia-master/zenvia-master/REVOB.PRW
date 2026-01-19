#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#INCLUDE 'TbiConn.CH'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: ReguaCob.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                      ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Leonardo Nichele - Sosys Business Insight                            ##
// Data......: 31/01/2021                                                           ##
// Objetivo..: Revisão de ocorrências bancárias se estão ocorrendo corretamente e   ##
//             emissão de relatórios via e-mail para o suporte e usuários Zenvia.   ##
// -------------------------------------------------------------------------------- ## 
// ###################################################################################

User Function Revob()

    Local cQuery        := ''
    Local pAssunto      := 'Relatório de ocorrências bancárias - TOTVS PROTHEUS - ZENVIA'
    Local pCorpo        := ''
    Local pAnexos       := {}
    Local pMostraLog    := .F.
    Local pUsaTLS       := .T.
    Local cPrefix       := ''
    Local cTit          := ''
    Local cParc         := ''
    Local cTipo         := ''
    Local cDtOcor       := ''
    Local cDtAnt        := ''
    Local cDtNova       := ''
    Local cCampAlt      := ''
    Local cPortado      := ''
    Local cNumbco       := ''
    Local cBordero      := ''
    Local cTxt          := ''
    Local cCaminho      := '\revob.txt'
    Local lOk           := .T.
    Local cArq          := ''
    Local cCabRel       := ''
    Local cCabRel2      := ''

    PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101'

    Private cEmails       := GETMV("MV_RELEMAIL")
    Private pPara         := cEmails

    ConOut('Programa Revob iniciado - Revisor de ocorrencias bancarias.')

    //================================================================##
    // Para realização de testes na query usar os seguintes valores:  ##
    // - FI2_DTOCOR = '20200228'                                      ##
    // - FI2_GERADO <> 2                                              ##
    // - SELECT TOP 10                                                ##
    //================================================================##

    IIF( Select('TMP') !=0, TMP->(DbCLoseArea()),)
	cQuery := "SELECT FI2_PREFIX, FI2_TITULO, FI2_PARCEL, FI2_TIPO, FI2_DTOCOR, FI2_VALANT, FI2_VALNOV, FI2_CAMPO, E1_PORTADO, E1_NUMBCO, E1_NUMBOR FROM " + RetSqlName("FI2") + ' AS FI2 '
    cQuery += "INNER JOIN " + RetSqlName("SE1") + " AS E1 ON FI2.FI2_TITULO = E1.E1_NUM AND FI2.FI2_PREFIX = E1_PREFIXO AND FI2.FI2_PARCEL = E1_PARCELA "
	cQuery += "WHERE FI2.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' ' AND "
    cQuery += "(FI2_OCORR = '06' OR FI2_OCORR = '07' AND  FI2_PREFIX IN('RSP','SVA','FAT')) AND FI2_DTOCOR = GETDATE() AND FI2_GERADO <> 1   "
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMP", .T., .T.)
    ConOut(cQuery)

    If TMP->(EOF())
        ConOut('Nao foram encontradas ocorrencias bancarias no dia ' + CValToChar(Date()) + ' as ' + CValToChar(Time()))
        lOk := .F.
    EndIf
    
    If lOk == .T.
        While !TMP->(EOF())
            cPrefix  := Alltrim(TMP->FI2_PREFIX)
            cTit     := Alltrim(TMP->FI2_TITULO)
            cParc    := Alltrim(TMP->FI2_PARCEL)
            cTipo    := Alltrim(TMP->FI2_TIPO)
            cDtOcor  := Alltrim(TMP->FI2_DTOCOR)
            cDtAnt   := Alltrim(TMP->FI2_VALANT)
            cDtNova  := Alltrim(TMP->FI2_VALNOV)
            cCampAlt := Alltrim(TMP->FI2_CAMPO)
            cPortado := Alltrim(TMP->E1_PORTADO)
            cNumbco  := Alltrim(TMP->E1_NUMBCO)
            cBordero := Alltrim(TMP->E1_NUMBOR)
            cCabRel  := "TOTVS PROTHEUS - Revisor de ocorrências bancárias" + chr(13)+chr(10)
            cCabRel2 := PadR("Prefixo", 7) + ' ' + PadR("Título", 9) + ' ' + PadR("Parcela", 7) + ' ' + PadR("Tipo", 4) + ' '  + PadR("Data da ocorrência", 18) + ' '  + PadR("Data Anterior", 13) + ' '  + PadR("Data Nova", 10) + ' '  + PadR("Campo Alterado", 14) + ' '  + PadR("Portador", 8) + ' '  + PadR("Número do Banco", 15) + ' '  + PadR("Bordero", 7) + ' '  + chr(13)+chr(10)
            cTxt     += PadR(cPrefix, 7) + ' ' + PadR(cTit, 9) + ' ' + PadR(cParc, 7) + ' ' + PadR(cTipo, 4) + ' ' + PadR(cDtOcor, 18) + ' ' + PadR(cDtAnt, 13) + ' ' + PadR(cDtNova, 10) + ' ' + PadR(cCampAlt, 14) + ' ' + PadR(cPortado, 8) + ' ' + PadR(cNumbco, 15) + ' ' + PadR(cBordero, 7) + chr(13)+chr(10)
            cArq     := cCabRel + chr(13)+chr(10) + cCabRel2 + cTxt
            TMP->(DBSKIP())
        EndDo

        nHandle := FCREATE(cCaminho)
        FWRITE(nHandle, cArq)
        FCLOSE(nHandle)
        pAnexos := cCaminho + "|"
        pCorpo := 'Seguem as ocorrências bancárias com erros encontrados. Relatório gerado em ' + CValToChar(Date()) + ' ás ' + CValToChar(Time())
        U_zzEnvMail(pPara, pAssunto, pCorpo, pAnexos, pMostraLog, pUsaTLS)
    EndIf

    RESET ENVIRONMENT
Return
