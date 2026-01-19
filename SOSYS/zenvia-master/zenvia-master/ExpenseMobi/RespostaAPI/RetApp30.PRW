#Include 'Protheus.ch'
#include 'parmtype.ch'
#Include "TopConn.ch"


// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RetApp30.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                   		##
// Data......: 15/10/2020                                                           ##
// Objetivo..: Classe responsável por montar um Json com as despesas que            ##
//             serão enviadas ao App                                                ## 
// 																					##
// ###################################################################################

Class RetApp30

    Data cJson     as STRING // Recebe o Json da despesa
    Data cCompleto as STRING // Monta o cabeçalho e o Json da despesa

    METHOD New() CONSTRUCTOR
    Method MontaJson()

EndClass

Method New() Class RetApp30
    
    ::cJson     := ''//JsonObject():New()
    ::cCompleto := ''//JsonObject():New()

Return Self

Method MontaJson(oBuscar) Class RetApp30 // Monta o cabeçalho e adiciona a despesa paga

    //::oJson['chaveempresa']  := '495D142B-A45C-4398-A28A-B239968EEA8A'
    //::oJson['despesas']      := '[' + AllTrim(OBUSCAR:ADESPESAS[nI][8]) + ']'
    //::oJson['datapagamento'] := Val(FWTimeStamp(4,stod(OBUSCAR:ADESPESAS[nI][7]))+'000')

    ::cJson := '{"chaveempresa": "495D142B-A45C-4398-A28A-B239968EEA8A",'
    ::cJson += '"despesas": '+'[' + AllTrim(OBUSCAR:ADESPESAS[nI][8]) + '],'
    ::cJson += '"datapagamento": '+FWTimeStamp(4,stod(OBUSCAR:ADESPESAS[nI][7]))+'000'+'}'

    //::oCompleto['method'] := 'realizarPagamento'
    //::oCompleto['key']    := 'p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k'
    //::oCompleto['param']  := cJson//::oJson
    ::cCompleto := '{"method": "realizarPagamento",'
    ::cCompleto += '"key": "p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k",'
    ::cCompleto += '"param": ' + ::cJson + '}'

    //ConOut("RetApp30 - Json criado: " + (::oCompleto:ToJson()))
    ConOut("RetApp30 - Json criado: " + ::cCompleto)
Return(::cCompleto)
