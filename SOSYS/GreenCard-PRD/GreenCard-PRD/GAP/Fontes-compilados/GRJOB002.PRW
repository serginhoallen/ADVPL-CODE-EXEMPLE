#INCLUDE "protheus.ch"

/*/{Protheus.doc} GRJOB002.PRW
Job para agendamento de geracao automatica
de Bordero de Cobranca - FINA060
@author By Wise
@since 02/2023
@version 1.0
/*/
User Function GRJOB002()

    Local cEmpProc := "01"
    Local cFilProc := "01"

    //Prepara o Env caso nao seja execucao por Schedule
    If !FWGetRunSchedule()
        RpcSetEnv(cEmpProc,cFilProc)
		CONOUT("Iniciando abertura de Empresa ----> [GRJOB002]: Empresa-"+cEmpProc+" Filial-"+cFilProc)
    Else
        cEmpProc := cEmpAnt
        cFilProc := cFilAnt
        CONOUT("Iniciando processo agendado ----> [GRJOB002]: Empresa-"+cEmpProc+" Filial-"+cFilProc)
    EndIf

    JobExec()

    //Limpa o Env caso nao seja execucao por Schedule
    If !FWGetRunSchedule()
        RpcClearEnv()
    EndIf

    CONOUT("Fim do processo ----> [GRJOB002]: Empresa-"+cEmpProc+" Filial-"+cFilProc)

Return

/*/{Protheus.doc} SchedDef
Definicao da parametrizacao do Job
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function SchedDef()

    Local aOrder := {}
    Local aParam := {}

    aAdd(aParam,"P")            //P - Processo, R - Relatorio
    aAdd(aParam,"PARAMDEF")     //Codigo do Pergunte (SX1), "PARAMDEF" para processos sem parametros
    aAdd(aParam,"")             //(Relatorio) Alias
    aAdd(aParam,aClone(aOrder)) //(Relatorio) Ordem
    aAdd(aParam,"")             //(Relatorio) Titulo

Return aParam

/*/{Protheus.doc} JobExec
Processo principal do Job
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function JobExec()

    Local cAliasSEE   := GetNextAlias()
    Local cQuerySEE   := ""
    Local jParameters := JsonObject():New()
    Local cPrefixo    := ""
    Local cNumBor     := ""
    Local cSituacao   := GetMv("GR_SITBOR",,"1")
    Local cEspecie    := GetMv("GR_ESPBOR",,"99")
    Local aTitulos    := {}

    SEE->(DbSetOrder(1))

    cQuerySEE += " select EE_CODIGO, "
    cQuerySEE += "     EE_AGENCIA, "
    cQuerySEE += "     EE_DVAGE, "
    cQuerySEE += "     EE_CONTA, "
    cQuerySEE += "     EE_DVCTA, "
    cQuerySEE += "     EE_SUBCTA, "
    cQuerySEE += "     EE_XPRFCOB, "
    cQuerySEE += "     EE_XNUMBOR, "
    cQuerySEE += "     R_E_C_N_O_ AS EE_RECNO "
    cQuerySEE += " from " + RetSqlName("SEE") + " SEE "
    cQuerySEE += " where EE_FILIAL = '" + xFilial("SEE") + "' "
    cQuerySEE += "     and EE_XPRFCOB <> ' ' "
    cQuerySEE += "     and SEE.D_E_L_E_T_ = ' ' "
    cQuerySEE += " order by "
    cQuerySEE += "     EE_CODIGO, "
    cQuerySEE += "     EE_AGENCIA, "
    cQuerySEE += "     EE_CONTA, "
    cQuerySEE += "     EE_SUBCTA "

    cQuerySEE := ChangeQuery(cQuerySEE)

    If Select(cAliasSEE) > 0
        (cAliasSEE)->(DbCloseArea())
    EndIf

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuerySEE), cAliasSEE, .F., .T.)

    (cAliasSEE)->(DbGoTop())

    While !(cAliasSEE)->(Eof())

        cPrefixo := (cAliasSEE)->EE_XPRFCOB
        cNumBor  := Soma1(GetMv("MV_NUMBORR")) //IIf(Empty( (cAliasSEE)->EE_XNUMBOR), GetLastNum(cPrefixo), Soma1((cAliasSEE)->EE_XNUMBOR ) )
        aTitulos := {}

        jParameters['Banco']           := (cAliasSEE)->EE_CODIGO
        jParameters['Agencia']         := (cAliasSEE)->EE_AGENCIA
        jParameters['Conta']           := (cAliasSEE)->EE_CONTA
        jParameters['Situacao']        := cSituacao
        jParameters['NumumeroBordero'] := cNumBor
        jParameters['Subconta']        := (cAliasSEE)->EE_SUBCTA
        jParameters['Especie']         := cEspecie

        aTitulos := BuscaTitulos(cPrefixo)
        If GeraBordero(jParameters,aClone(aTitulos))
            SEE->(DbGoTo((cAliasSEE)->EE_RECNO))

            SEE->(Reclock("SEE",.F.))
            SEE->EE_XNUMBOR := cNumBor
            SEE->(MsUnlock())
        EndIf

        (cAliasSEE)->(DbSkip())
    EndDo

    (cAliasSEE)->(DbCloseArea())

Return

/*/{Protheus.doc} BuscaTitulos
Retorna o array com os titulos a serem incluidos no Bordero
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function BuscaTitulos(cPrefixo)

    Local aTit      := {}
    Local cAliasSE1 := GetNextAlias()
    Local cQuerySE1 := ""
    Local aDates    := GetDateRange()
    Local nTamTipo  := TamSX3("E1_TIPO")[1]
    Local cTipoTit  := GetMv("GR_TIPOBOR",,"NF")

    cQuerySE1 += " SELECT "
    cQuerySE1 += "     SE1.E1_FILIAL, "
    cQuerySE1 += "     SE1.E1_PREFIXO, "
    cQuerySE1 += "     SE1.E1_NUM, "
    cQuerySE1 += "     SE1.E1_PARCELA, "
    cQuerySE1 += "     SE1.E1_TIPO "
    cQuerySE1 += " FROM "
    cQuerySE1 += "     " + RetSqlName("SE1") + " SE1 "
    cQuerySE1 += " WHERE "
    cQuerySE1 += "     SE1.E1_PREFIXO = '" + cPrefixo + "' "
    cQuerySE1 += "     AND SE1.E1_EMISSAO BETWEEN '" + DtoS(aDates[1]) + "' AND '" + DtoS(aDates[2]) + "' "
    cQuerySE1 += "     AND ( SE1.E1_TIPO  <> '" + PadR(cTipoTit,nTamTipo) + "' OR (SE1.E1_TIPO = '" + PadR(cTipoTit,nTamTipo) + "' AND SE1.E1_NFELETR <> ' ') )"
    cQuerySE1 += "     AND SE1.E1_SALDO   > 0 "
    cQuerySE1 += "     AND SE1.E1_NUMBOR  = ' ' "
    cQuerySE1 += "     AND SE1.E1_BAIXA   = ' ' "
    cQuerySE1 += "     AND SE1.D_E_L_E_T_ = ' ' "

    cQuerySE1 := ChangeQuery(cQuerySE1)

    If Select(cAliasSE1) > 0
        (cAliasSE1)->(DbCloseArea())
    EndIf

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuerySE1), cAliasSE1, .F., .T.)

    (cAliasSE1)->(DbGoTop())

    While !(cAliasSE1)->(Eof())

        aAdd(aTit,;
            {;
            {"E1_FILIAL"  ,(cAliasSE1)->E1_FILIAL },;
            {"E1_PREFIXO" ,(cAliasSE1)->E1_PREFIXO },;
            {"E1_NUM"     ,(cAliasSE1)->E1_NUM },;
            {"E1_PARCELA" ,(cAliasSE1)->E1_PARCELA },;
            {"E1_TIPO"    ,(cAliasSE1)->E1_TIPO };
            })

        (cAliasSE1)->(DbSkip())
    EndDo

    (cAliasSE1)->(dbCloseArea())

Return aTit

/*/{Protheus.doc} GeraBordero
Execucao da rotina automatica FINA060
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function GeraBordero(jParameters,aTit)

    Local aBor      := {}

    //-- Variáveis utilizadas para o controle de erro da rotina automática
    Local aErroAuto := {}
    Local cErroRet  := ""
    Local nCntErr   := 0

    Default aTit    := {}

    Private lMsErroAuto    := .F.
    Private lMsHelpAuto    := .T.
    Private lAutoErrNoFile := .T.

    If Empty(aTit) .OR. jParameters['Situacao'] == "0" //Caso não encontre títulos ou situação 0 deve sair da rotina.
        Return(.F.)
    EndIf

    //Informações bacárias para o borderô
    aAdd(aBor, {"AUTBANCO"   , PadR(jParameters['Banco']          ,TamSX3("A6_COD")[1])     })
    aAdd(aBor, {"AUTAGENCIA" , PadR(jParameters['Agencia']        ,TamSX3("A6_AGENCIA")[1]) })
    aAdd(aBor, {"AUTCONTA"   , PadR(jParameters['Conta']          ,TamSX3("A6_NUMCON")[1])  })
    aAdd(aBor, {"AUTSITUACA" , PadR(jParameters['Situacao']       ,TamSX3("E1_SITUACA")[1]) })
    aAdd(aBor, {"AUTNUMBOR"  , PadR(jParameters['NumumeroBordero'],TamSX3("E1_NUMBOR")[1])  }) // Caso não seja passado o número será obtido o próximo pelo padrão do sistema
    aAdd(aBor, {"AUTSUBCONTA", PadR(jParameters['Subconta']       ,TamSX3("EA_SUBCTA")[1])  })
    aAdd(aBor, {"AUTESPECIE" , PadR(jParameters['Especie']        ,TamSX3("EA_ESPECIE")[1]) })

    If jParameters['Situacao'] $ "2|7" // Carteira descontada deve ser informada as taxas e data do movimento
        aAdd(aBor, {"AUTTXDESC" , jParameters['TaxaDesconto'] })
        aAdd(aBor, {"AUTTXIOF"  , jParameters['TaxaIOF']      })
        aAdd(aBor, {"AUTDATAMOV", jParameters['DataMovimento']})
    EndIf

    MSExecAuto({|a, b| FINA060(a, b)}, 3,{aBor,aTit})

    If lMsErroAuto

        aErroAuto := GetAutoGRLog()
        For nCntErr := 1 To Len(aErroAuto)
            cErroRet += aErroAuto[nCntErr]
        Next

        Conout(cErroRet)
    
    EndIf

Return !lMsErroAuto

/*/{Protheus.doc} GetLastNum
Busca o ultimo numero de bordero para o prefixo
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function GetLastNum(cPrefixo)

    Local cNextNum  := ""
    Local cAliasTrb := GetNextAlias()
    Local cQuery    := "select "
    cQuery += "    SEA.EA_FILIAL, "
    cQuery += "    SEA.EA_PREFIXO, "
    cQuery += "    SEA.EA_CART, "
    cQuery += "    MAX(SEA.EA_NUMBOR) AS MAX_NUMBOR "
    cQuery += "from "+	RetSqlName("SEA") + " SEA "
    cQuery += "where "
    cQuery += "    SEA.EA_FILIAL = '"+	xFilial("SEA") + "' "
    cQuery += "    and SEA.EA_PREFIXO = '"+	cPrefixo + "' "
    cQuery += "    and SEA.EA_CART    = 'R' "
    cQuery += "    and SEA.D_E_L_E_T_ = ' ' "
    cQuery += "group by "
    cQuery += "    SEA.EA_FILIAL, "
    cQuery += "    SEA.EA_PREFIXO, "
    cQuery += "    SEA.EA_CART "
    cQuery += "order by EA_PREFIXO "

    cQuery := ChangeQuery(cQuery)

    If Select(cAliasTrb) > 0
        (cAliasTrb)->(DbCloseArea())
    EndIf

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb, .F., .T.)

    (cAliasTrb)->(DbGoTop())

    If !(cAliasTrb)->(Eof())
        cNextNum := Soma1((cAliasTrb)->MAX_NUMBOR)
    Else
        cNextNum := StrZero(1,TamSX3("EA_NUMBOR")[1])
    EndIf

    (cAliasTrb)->(DbCloseArea())

Return cNextNum

/*/{Protheus.doc} GetDateRange
Busca os dois ultimos dias uteis
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function GetDateRange()

    Local dBase := Date()
    Local dInicio := (dBase - 1)

    While DateWorkDay(dInicio, dBase) < 2
        dInicio := dInicio - 1
    EndDo

Return {dInicio,dBase}
