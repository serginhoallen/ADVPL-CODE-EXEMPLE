#Include "Protheus.ch"
#Include "TBiConn.ch"

/******************************************************************************************
*** Fonte: AjusCont.PRW                                                                 ***
*** Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                ***
*******************************************************************************************
*** Autor.....: Marcelo Colvero - Sosys Business Insight                                ***
*** Data......: 18/12/2024                                                              ***
*** Objetivo..: Rotina para alterar a conta contábil (CT2_DEBITO)                       ***
*******************************************************************************************
*** Releases..: Criação do fonte	como User Funcion                                   ***
******************************************************************************************/

User Function AjusCont()
    Local cQuery := ""
    Local cPrefixo := ""
    Local cNumTit := ""
    Local cParcela := ""
    Local cTipo := ""
    Local cFornece := ""
    Local cLoja := ""
    Local nAtual := 0
    Local nTotal := 0
    Local cArquivo := ""
    Local aDados := {}
    Local cLogTxt := ""
    Local nI := 0

    //PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" MODULO "CTB"
    
    cArquivo := "C:\TEMP\LogAlteracao_"+ DtoS(dDataBase) +".txt"

    //Seleciona a SE2
    DbSelectArea("SE2")
    //Pega o indice 1 da SE2
    SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
    //Seleciona a SED
    DbSelectArea("SED")
    //Pega o indice 1 da SED
    SED->(DbSetOrder(1)) //ED_FILIAL+ED_CODIGO
    //Seleciona CT2
    DbSelectArea("CT2")

    //Consulta registros na CT2
    cQuery := "SELECT CT2_KEY, R_E_C_N_O_ RECNO "
    cQuery += "FROM "+ RetSqlName("CT2") +" CT2 "
    cQuery += "WHERE CT2_FILIAL = '"+ xFilial("CT2") +"' AND YEAR(CT2_DATA) = YEAR(GETDATE()) "
    //cQuery += "WHERE CT2_FILIAL = '"+ xFilial("CT2") +"' AND CT2_DATA BETWEEN '20240601' AND '20240630' "
    cQuery += "AND CT2_ORIGEM LIKE '530/001%' AND CT2_DEBITO = '2110101000001' AND CT2.R_E_C_D_E_L_ = 0 "
    If Select("QRY") != 0
        QRY->(DbCloseArea())
    EndIf
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.T.,.T.)

    //Conta quantos registros existem, e seta no tamanho da régua
    Count to nTotal
    ProcRegua(nTotal)
    
    //Percorre todos os registros da query
    QRY->(DbGoTop())
    While QRY->(!Eof())
        //Incrementa a mensagem na regua
        nAtual++
        IncProc("Alterando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

        cPrefixo := SubStr(QRY->CT2_KEY,5,3)
        cNumTit := SubStr(QRY->CT2_KEY,8,9)
        cParcela := SubStr(QRY->CT2_KEY,17,2)
        cTipo := SubStr(QRY->CT2_KEY,19,3)
        cFornece := SubStr(QRY->CT2_KEY,30,8)
        cLoja := SubStr(QRY->CT2_KEY,38,2)

        //Posiciona na SE2
        If SE2->(DbSeek(xFilial("SE2")+ cPrefixo + cNumTit + cParcela + cTipo + cFornece + cLoja))
            //Posiciona na SED
            If SED->(DbSeek(xFilial("SED")+ SE2->E2_NATUREZ))
                CT2->(DbGoTo(QRY->RECNO))
                aAdd(aDados,{"RECNO: "+cValToChar(QRY->RECNO)})
                aAdd(aDados,{"CT2_DEBITO antes: "+ CT2->CT2_DEBITO})
                RecLock("CT2",.F.)
                    CT2->CT2_DEBITO := SED->ED_CONTA
                CT2->(MsUnLock())
                aAdd(aDados,{"CT2_DEBITO depois: "+ Ct2->CT2_DEBITO})
            EndIf
        EndIf
        QRY->(DbSkip())
    EndDo
    QRY->(DbCloseArea())

    If Len(aDados) > 0
        For nI := 1 to Len(aDados)
            cLogTxt += aDados[nI,1] +Chr(13)+Chr(10)
        Next nI
        MemoWrite(cArquivo,cLogTxt)
    EndIf

    MsgInfo("Processo Finalizado! Alterados "+ cValToChar(nTotal)+ " registros.")

    //RESET ENVIRONMENT

Return
