#INCLUDE "protheus.ch"

/*/{Protheus.doc} GRJOB003.PRW
Job para agendamento de geracao automatica
de Arquivo de Cobranca - FINA150
@author By Wise
@since 02/2023
@version 1.0
/*/
User Function GRJOB003()

    Local cEmpProc := "01"
    Local cFilProc := "01"

    Private nTecla := nil
    //Prepara o Env caso nao seja execucao por Schedule
    If !FWGetRunSchedule()
        RpcSetEnv(cEmpProc,cFilProc)
		CONOUT("Iniciando abertura de Empresa ----> [GRJOB003]: Empresa-"+cEmpProc+" Filial-"+cFilProc)
    Else
        cEmpProc := cEmpAnt
        cFilProc := cFilAnt
        CONOUT("Iniciando processo agendado ----> [GRJOB003]: Empresa-"+cEmpProc+" Filial-"+cFilProc)
    EndIf

    JobExec()

    //Limpa o Env caso nao seja execucao por Schedule
    If !FWGetRunSchedule()
        RpcClearEnv()
    EndIf

    CONOUT("Fim do processo ----> [GRJOB003]: Empresa-"+cEmpProc+" Filial-"+cFilProc)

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

    Local aBorderos   := {}
    Local cAliasSEE   := GetNextAlias()
    Local cQuerySEE   := ""
    Local cOutPath    := GetMv("GR_OUTCNAB",,"\nexxera\out\gcard_bancos\")
    Local cCodBanco   := ""
    Local cPrefixo    := ""
    Local bFileName   := {|| cOutPath + Alltrim(cCodBanco) + Alltrim(cPrefixo) + DtoS(Date()) + StrTran(Time(),":","") }

    //Privates da FINA150
    PRIVATE cCadastro := OemToAnsi("Comunicação Bancária - Envio Cobrança")
    PRIVATE cNomeSai  := ""
    PRIVATE cArqBkp   := ""
    PRIVATE lAborta   := .F.

    ProcLogIni( {}, "FINA150" )

    SEE->(DbSetOrder(1))

    cQuerySEE += " select EE_CODIGO, "
    cQuerySEE += "     EE_AGENCIA, "
    cQuerySEE += "     EE_DVAGE, "
    cQuerySEE += "     EE_CONTA, "
    cQuerySEE += "     EE_DVCTA, "
    cQuerySEE += "     EE_SUBCTA, "
    cQuerySEE += "     EE_XCFCNAB, "
    cQuerySEE += "     EE_XPRFCOB, "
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

        cCodBanco   := (cAliasSEE)->EE_CODIGO
        cPrefixo    := (cAliasSEE)->EE_XPRFCOB
        aBorderos   := BuscaBorderos(cPrefixo)

        If Len(aBorderos) == 2 .And. !Empty(aBorderos[1]) .And. !Empty(aBorderos[2])

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ A funcao SomaAbat reabre o SE1 com outro nome pela ChkFile, pois ³
            //³ o filtro do SE1, desconsidera os abatimentos							|
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            SomaAbat("","","","R")

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Variaveis utilizadas para parametros   ³
            //³ mv_par01		 // Do Bordero 		   ³
            //³ mv_par02		 // Ate o Bordero 	   ³
            //³ mv_par03		 // Arq.Config 		   ³
            //³ mv_par04		 // Arq. Saida    	   ³
            //³ mv_par05		 // Banco     		   ³
            //³ mv_par06		 // Agenciao     	   ³
            //³ mv_par07		 // Conta   		   ³
            //³ mv_par08		 // Sub-Conta  		   ³
            //³ mv_par09		 // Cnab 1 / Cnab 2    ³
            //³ MV_PAR10		 // Considera Filiais  ³
            //³ MV_PAR11		 // De Filial   	   ³
            //³ MV_PAR12		 // Ate Filial         ³
            //³ MV_PAR13		 // Quebra por ?	   ³
            //³ MV_PAR14		 // Seleciona Filial?  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

            pergunte("AFI150",.F.)

            MV_PAR01 := aBorderos[1]            // Do Bordero
            MV_PAR02 := aBorderos[2]            // Ate o Bordero
            MV_PAR03 := (cAliasSEE)->EE_XCFCNAB // Arq.Config
            MV_PAR04 := Eval(bFileName)         // Arq. Saida
            MV_PAR05 := (cAliasSEE)->EE_CODIGO  // Banco
            MV_PAR06 := (cAliasSEE)->EE_AGENCIA // Agencia
            MV_PAR07 := (cAliasSEE)->EE_CONTA   // Conta
            MV_PAR08 := (cAliasSEE)->EE_SUBCTA  // Sub-Conta
            MV_PAR09 := 1                       // Cnab 1 / Cnab 2
            MV_PAR10 := 1                       // Considera Filiais? 1=Sim, 2=Nao
            MV_PAR11 := ""                      // De Filial
            MV_PAR12 := "ZZZZZZZZZZ"            // Ate Filial
            MV_PAR13 := 3                       // Quebra por? 1=Bordero, 2=Cliente, 3=Nao quebra
            MV_PAR14 := 2                       // Seleciona Filial? 1=Sim, 2=Nao

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Atualiza o log de processamento   ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            ProcLogAtu("INICIO")

            nTecla := nil
            fa150Gera("SE1")

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Atualiza o log de processamento   ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            ProcLogAtu("FIM")

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Recupera a Integridade dos dados                             ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("SE1")
            dbSetOrder(1)
        EndIf

        (cAliasSEE)->(DbSkip())
    EndDo

    (cAliasSEE)->(DbCloseArea())

Return

/*/{Protheus.doc} BuscaBorderos
Retorna os parametros Bordero De/Ate para geracao do CNAB
@author By Wise
@since 02/2023
@version 1.0
/*/
Static Function BuscaBorderos(cPrefixo)

    Local aRange    := {}
    Local cAliasSE1 := GetNextAlias()
    Local cQuerySE1 := ""
    Local aDates    := GetDateRange()
    Local nTamTipo  := TamSX3("E1_TIPO")[1]
    Local cTipoTit  := GetMv("GR_TIPOBOR",,"NF")

    cQuerySE1 += " SELECT "
    cQuerySE1 += "     MIN(SE1.E1_NUMBOR) AS MIN_NUMBOR, "
    cQuerySE1 += "     MAX(SE1.E1_NUMBOR) AS MAX_NUMBOR "
    cQuerySE1 += " FROM "
    cQuerySE1 += "     " + RetSqlName("SE1") + " SE1 "
    cQuerySE1 += " WHERE "
    cQuerySE1 += "     SE1.E1_PREFIXO = '" + cPrefixo + "' "
    cQuerySE1 += "     AND SE1.E1_EMISSAO BETWEEN '" + DtoS(aDates[1]) + "' AND '" + DtoS(aDates[2]) + "' "
    cQuerySE1 += "     AND ( SE1.E1_TIPO  <> '" + PadR(cTipoTit,nTamTipo) + "' OR (SE1.E1_TIPO = '" + PadR(cTipoTit,nTamTipo) + "' AND SE1.E1_NFELETR <> ' ') )"
    cQuerySE1 += "     AND SE1.E1_SALDO   > 0 "
    cQuerySE1 += "     AND SE1.E1_NUMBOR  <> ' ' "
    cQuerySE1 += "     AND SE1.E1_XARCNAB = ' ' "
    cQuerySE1 += "     AND SE1.E1_BAIXA   = ' ' "
    cQuerySE1 += "     AND SE1.D_E_L_E_T_ = ' ' "

    cQuerySE1 := ChangeQuery(cQuerySE1)

    If Select(cAliasSE1) > 0
        (cAliasSE1)->(DbCloseArea())
    EndIf

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuerySE1), cAliasSE1, .F., .T.)

    (cAliasSE1)->(DbGoTop())

    If !(cAliasSE1)->(Eof())

        aAdd(aRange,(cAliasSE1)->MIN_NUMBOR)
        aAdd(aRange,(cAliasSE1)->MAX_NUMBOR)
        
    EndIf

    (cAliasSE1)->(dbCloseArea())

Return aRange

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
