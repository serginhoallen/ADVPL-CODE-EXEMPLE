#Include "Protheus.ch"

/*/{Protheus.doc} A140EXC
// Ponto de entrada utilizado pelo importador da ConexãoNF-e para limpar a variável __cInterNet e forçar 
a apresentação dos alertas customizados durante a importação.
@author ConexãoNF-e
@since 02/03/2022
@version 1.0
@return lRet, .T.
@see (https://atendimento.conexaonfe.com.br/kb/)
/*/
User Function A140EXC()

    Local lRet := .T.
    Local ExpL1     := .T.// Rotina de usuário.
    Local aTitulos  := {}
    Local aDadosTit := {}
    Local i

    // Ponto de chamada ConexãoNF-e sempre primeira instrução
    lRet := U_GTPE003()

    //    Regra existente
     
    SE2->(DbOrderNickName("KEYF1"))
    If SE2->(DbSeek(xFilial("SE2") + FWCodFil()  + SF1->(F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + "N")))
        While SE2->(!EOF()) .And. SE2->(DbSeek(xFilial("SE2") + FWCodFil()  + SF1->(F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + "N")))
            aDadosTit := {}	
            aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
            aAdd(aDadosTit,{"E2_PREFIXO" ,SE2->E2_PREFIXO	, Nil})
            aAdd(aDadosTit,{"E2_NUM"     ,SE2->E2_NUM		, Nil})
            aAdd(aDadosTit,{"E2_PARCELA" ,SE2->E2_PARCELA	, Nil})
            aAdd(aDadosTit,{"E2_TIPO"    ,SE2->E2_TIPO		, Nil})
            aAdd(aDadosTit,{"E2_FORNECE" ,SE2->E2_FORNECE 	, Nil})
            aAdd(aDadosTit,{"E2_LOJA"    ,SE2->E2_LOJA		, Nil})
                
            Private lAutoErrNoFile := .T.
            Private lMsHelpAuto := .T.
            Private lMsErroAuto := .F.

            MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
                
            If lMsErroAuto
                aErroLog := GetAutoGRLog()
                cErroLog := ""
                For i := 1 To Len(aErroLog)
                    cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
                Next i
                cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão das Parcelas.',cErroLog))
                ExpL1 := .F.
            Else
                ExpL1 := .T.
            Endif		
        EndDo 
    EndIf

    lRet:=(lRet=ExpL1)

Return lRet
