#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RetApp40.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                   		##
// Data......: 15/10/2020                                                           ##
// Objetivo..: Fonte responsável pela conexão com o App                             ## 
// 																					##
// ###################################################################################

User Function RetApp40(cIddesp)

    Local cUrl := "https://wsv.expensemobi.com.br/ExpenseMobilityFinal/integracao"
    Local cHeadRet := ""
    Local nTimeOut := 120
    Local aHeadOut := {}
    Local cDataAtual := FWTimeStamp(4)+'000'

    Static sPostRet

    aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
    aadd(aHeadOut,'Content-Type: application/json')
    aadd(aHeadOut,'key: p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k')
    cJson :="{'method': 'realizarPagamento','key': 'p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k','param': {'chaveempresa': '495D142B-A45C-4398-A28A-B239968EEA8A','iddespesa':"+cIddesp+", 'datapagamento':"+cDataAtual+" }}"
    sPostRet := DecodeUTF8(HttpPost(cUrl,,cJson,nTimeOut,aHeadOut,@cHeadRet))

    if !empty(sPostRet)
        conout("Acesso a API realizado com sucesso......")
    else
        conout("Erro, Resposta da API vazia, revise os dados de acesso ou disponibilidade da API")
        lOk := .F.
    endif

return sPostRet
