#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunM030
Rotinas genéricas para MATA030 - KLL

@author Rafael Scheibler
@since 22/09/2021
@version P12.1.25
/*/
//-------------------------------------------------------------------
User Function xA1Email()

Local cRet      := ""
Local lRet      := .t.
Local cTemp     := ALLTRIM(M->A1_EMAIL)
Local aTemp
Local i

    cTemp := StrTran( cTemp, ",", ";" )  //troca virgula por ponto-e-virgula
    cTemp := StrTran( cTemp, " ", ";" )  //troca espacos por ponto-e-virgula
    cTemp := StrTran( cTemp, ";;", ";" ) //tira ponto-e-virgula duplicado
    cTemp := StrTran( cTemp, " ", "" )   //tira espaços em branco

    aTemp := StrTokArr( cTemp , ";" )

    For i:=1 to len(aTemp)

        if IsEmail(aTemp[i])
            cRet += alltrim(aTemp[i])+";"

            if "@kll.com.br" $ aTemp[i] .or. "@safholland.com.br" $ aTemp[i]
                MsgInfo("O e-mail " + aTemp[i] + " deve ser verificado!", "INFORMAÇÃO")
            ENDIF

        else
            MsgAlert(aTemp[i] + " não é um e-mail válido!", "ATENÇÃO")
            lRet := .f.
        endif

    next

    IF lRet
        M->A1_EMAIL := PADR(substr(cRet,1,len(cRet)-1),TamSX3("A1_EMAIL")[1]) //VAI FAZER AS SUBSTITUIÇÕES NECESSÁRIAS
    ENDIF

Return lRet

/*
//Rotina WHEN campo B1_BLQFIN
User Function xWBLQFIN()

Local lRet   := .f.
Local cUserP := GETMV("ES_USRFINB") //User Permitido Desbloquear Financeiro

IF ALTERA
    if RetCodUsr() $ cUserP
        lRet := .t.
    endif
ELSEIF INCLUI
    lRet := .f.
ENDIF

Return lRet

//Rotina WHEN campo B1_BLQFIS
User Function xWBLQFIS()

Local lRet   := .f.
Local cUserP := GETMV("ES_USRFINB") //User Permitido Desbloquear Financeiro

IF ALTERA
    if RetCodUsr() $ cUserP
        lRet := .t.
    endif
ELSEIF INCLUI
    lRet := .f.
ENDIF

Return lRet


//Rotina WHEN MSBLQL - Somente libera campo se Bloqueio FIS e FIN estiverem == 2
User Function xWBLQBLQ

Local lRet := .f.
Local lFiscal := IIF(RetCodUsr()$GetMV("ES_USRFISB"),.T.,.F.)
Local lFinanc := IIF(RetCodUsr()$GetMV("ES_USRFINB"),.T.,.F.)

IF ALTERA
    if M->A1_BLQFIN == "2" .AND. M->A1_BLQFIS == "2"
        IF RetCodUsr() <> "000000" .and. lFiscal
            If MSGYESNO( "Área Financeira já aprovou o cadastro. Deseja liberar em definitivo?", "DESBLOQUEIO CLIENTE - FISCAL" )
                M->A1_MSBLQL := '2' //Desbloqueia
            EndIf
        ELSEIF RetCodUsr() <> "000000" .and. lFinanc
            If MSGYESNO( "Área Fiscal já aprovou o cadastro. Deseja liberar em definitivo?", "DESBLOQUEIO CLIENTE - FINANCEIRO" )
                M->A1_MSBLQL := '2' //Desbloqueia
            EndIf
        ELSE
            If MSGYESNO( "Deseja desbloquear o cadastro do cliente?", "DESBLOQUEIO CLIENTE" )
                M->A1_MSBLQL := '2' //Desbloqueia
            EndIf
        ENDIF
        lRet := .t.
    endif
ELSEIF INCLUI
    lRet := .f.
ENDIF

Return lRet
*/
