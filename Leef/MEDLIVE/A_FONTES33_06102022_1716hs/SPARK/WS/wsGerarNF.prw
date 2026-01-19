#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"
#Include "RWMAKE.CH"
#Include "TOPCONN.CH"

WSRESTFUL WSNFS DESCRIPTION "Notas Fiscais de Saida"

    WSMETHOD POST DESCRIPTION "Incluir Notas Fiscais de Saída" WSSYNTAX "/nfs/"

END WSRESTFUL


WSMETHOD POST WSSERVICE WSNFS
    Local lOk		:= .T.
    Local cBody		:= ::GetContent()
    Local cReturn   := ""
    Local nStatus   := 0 
    //oJson := { EMPRESA: "01", FILIAL: "0101", PEDIDO: "352658", ORDEM: "0101B258456-352658", REFATURAMENTO: true ou false }
    Private oJson
    Private lMsErroAuto := .F.
    Private lAutoErrNoFile := .T.
    Private basekeep:=""
    If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
       basekeep := "KEEP_MEDLIVE.dbo."
    else
       basekeep := "KEEP_MEDLIVE_TESTES.dbo."
    endif 

    ::SetContentType("application/json") //Define o tipo de retorno do metodo

    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        lOk := .F.
        SetRestFault( 99, "Nao foi possivel processar a estrutura Json." )
    Else
        If Empty(oJson:EMPRESA)
            SetRestFault(10, "Parametro da Empresa Vazia")
        ElseIf Empty(oJson:FILIAL)
            SetRestFault(20, "Parametro da Filial Vazia")
        ElseIf Empty(oJson:PEDIDO)
            SetRestFault(30, "Parametro do pedido Vazio")
        ElseIf Empty(oJson:ORDEM)
            SetRestFault(30, "Parametro do pedido Vazio")
        Endif

        //aRetOp := { {"1  ", "45454  ", "2543543543543"}, {"1  ", "45454G  ", ""} }
        aNotas := U_AGWMSFAT(.F., oJson:EMPRESA/*cInEmp*/, oJson:FILIAL/*cInFil*/, OJson:PEDIDO/*cInPed*/, oJson:ORDEM/*cInOrdSep*/, oJson:REFATURAMENTO/*cInRefatur*/, @cReturn)
        //Conout("[WSGERARNF] 49 - Apos execucao AGWMSFAT")
        if len(aNotas) == 0
            //habilita registro da tabela de integracao do SPARK para faturar novamente.
         //Conout("[WSGERARNF] 52 - Antes da execucao UPDATE integracao_spark_retornos ")
           nStatus :=  TCSQLExec("UPDATE "+basekeep+"integracao_spark_retornos SET ret_protheus =  null,"+;
                    " notafiscal= null,serie=null,upd_spark=null " +;
                    " where filial = '"+alltrim(oJson:FILIAL)+ "' and pedido = '"+ alltrim(OJson:PEDIDO) + "' and ordem = '"+ oJson:ORDEM + "'") //AND serie = '"+alltrim(SF2->F2_SERIE)+"' ")
            if (nStatus < 0)
                conout("Falha na atualizacao da tabela integracao_spark_retornos " + alltrim(OJson:PEDIDO)+ " ----- " + TCSQLError())
            endif

            SetRestFault(40, "Houveram inconsistências ao Gerar as NFs. Verifique os itens abaixo: "+chr(13)+chr(10)+;
                "1. Verifique se os itens na SC9 já estão faturados"+chr(13)+chr(10) )
                lOk := .f.
        else
            ::SetStatus(200)
            ::SetResponse('{')
            ::SetResponse('"errorCode": "0",' )
            ::SetResponse('"errorMessage": ' + CHR(34) + "Notas Fiscais incluida com sucesso." + CHR(34) + "," )
            ::SetResponse('"id_protheus": ' + CHR(34) + aNotas[1,1] + "/" + aNotas[1,2] + CHR(34) )
            ::SetResponse('}')
        endif
    EndIf
    //CONOUT("[WSGERARNF] 72 - Fim do webservice")
Return( lOk )
