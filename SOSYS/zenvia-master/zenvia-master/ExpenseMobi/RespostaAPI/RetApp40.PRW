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
// Objetivo..: Fonte responsável pela conexão e envio do Json ao App                ## 
// 																					##
// ###################################################################################

Class RetApp40

    Data sPostRet as Object

    METHOD New() CONSTRUCTOR
    Method Enviar()

EndClass

Method New() Class RetApp40
    
    sPostRet := JsonObject():New() // Recebe a resposta do App

Return Self

Method Enviar(oJson,oBuscar) Class RetApp40

    Local cUrl       := "https://wsv.expensemobi.com.br/ExpenseMobilityFinal/integracao"//"https://hm-wsv.expensemobi.com.br/ExpenseMobilityFinal/integracao"// Homologação
    Local cHeadRet   := ""
    Local cJson      := ""
    Local nTimeOut   := 120
    Local aHeadOut   := {}

    aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
    aadd(aHeadOut,'Content-Type: application/json')
    aadd(aHeadOut,'key: p3qwASw6L7NZhhxhWNRD009Ljq6A0w4k')
    
    cJson := oJson:cCompleto
    
    sPostRet := DecodeUTF8(HttpPost(cUrl,,cJson,nTimeOut,aHeadOut,@cHeadRet))

    if AT("errorcode", sPostRet ) == 0  // Valida se foi enviado com sucesso ou erro

        conout("RetApp40 - Acesso a API realizado com sucesso")
        
        DbSelectArea("SE2") // Altera o Status da despesa
	    DbSetOrder(1) 
        If DbSeek( xFilial("SE2") + oBuscar:aDespesas[nI][1] + oBuscar:aDespesas[nI][2] + oBuscar:aDespesas[nI][3] + oBuscar:aDespesas[nI][4] + oBuscar:aDespesas[nI][5] + oBuscar:aDespesas[nI][6] )
            RecLock("SE2",.F.)
                E2_ENVAPP := '1'
            MsUnLock()
        EndIf 
        SE2->(dbCloseArea())

        U_ZENA010(  oBuscar:aDespesas[nI][2]     ,; // Campos Chave
	    	        "APIMOBILE"                  ,; // Rotina executada
	    	        Date()                       ,; // Data da execucao
	    	        Time()                       ,; // Hora da execucao
	    	        "Despesa enviada com sucesso",;	// Mensagem resumida
	    	        cJson                        ,; // Mensagem detalhada ou Estrutura Json enviada
	    	        "POST"                       ,; // Tipo de operacao
	    	        "1")                            // Tipo de ocorrencia (1 = OK, 2 = Erro)
    Else 
        conout("Erro, Resposta da API vazia, revise os dados de acesso ou disponibilidade da API")
        
        DbSelectArea("SE2") // Altera o Status da despesa
	    DbSetOrder(1) 
        If DbSeek( xFilial("SE2") + oBuscar:aDespesas[nI][1] + oBuscar:aDespesas[nI][2] + oBuscar:aDespesas[nI][3] + oBuscar:aDespesas[nI][4] + oBuscar:aDespesas[nI][5] + oBuscar:aDespesas[nI][6] )
            RecLock("SE2",.F.)
                E2_ENVAPP := '2'
            MsUnLock()
        EndIf 
        SE2->(dbCloseArea())

        U_ZENA010(  oBuscar:aDespesas[nI][2]     ,; // Campos Chave
	    	        "APIMOBILE"                  ,; // Rotina executada
	    	        Date()                       ,; // Data da execucao
	    	        Time()                       ,; // Hora da execucao
	    	        "Erro ao enviar a despesa"   ,;	// Mensagem resumida
	    	        sPostRet                     ,; // Mensagem detalhada ou Estrutura Json enviada
	    	        "POST"                       ,; // Tipo de operacao
	    	        "2"                           ) // Tipo de ocorrencia (1 = OK, 2 = Erro)
    EndIf 

    FreeObj(oJson)
    Sleep(2000)
return
