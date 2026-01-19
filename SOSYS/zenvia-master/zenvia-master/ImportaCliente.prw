#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: ImportaCliente.PRW                                                              ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       		                  ##
// Data......: 26/05/2021                                                                 ##
// Objetivo..: Importa clientes por execAuto                                              ##
//                                                                                        ##
// #########################################################################################

Class cadastroDeCliente 

    
    Method new()
    Method execAutoCliente()

EndClass 

method new () class cadastroDeCliente

    

return Self

Method execAutoCliente(aDadosCli) class cadastroDeCliente

    Local aSA1Auto := {}
    Local nI := 0
    Local nRet := 0

    Private lMsErroAuto := .F.
    //Local nHandle := FCreate(cLogDir + "\log_importacao_xml_" + FWTimeStamp() + ".txt")

    For nI := 1 to Len(aDadosCli)

        aSA1Auto := {}
        
        aAdd(aSA1Auto,{"A1_COD    " , ::A1_COD       , Nil })
        aAdd(aSA1Auto,{"A1_LOJA   " , ::A1_LOJA      , Nil })
        aAdd(aSA1Auto,{"A1_NOME   " , ::A1_NOME      , Nil })
        aAdd(aSA1Auto,{"A1_PESSOA " , ::A1_PESSOA    , Nil })
        aAdd(aSA1Auto,{"A1_END    " , ::A1_END       , Nil })
        aAdd(aSA1Auto,{"A1_NREDUZ " , ::A1_NREDUZ    , Nil })
        aAdd(aSA1Auto,{"A1_BAIRRO " , ::A1_BAIRRO    , Nil })
        aAdd(aSA1Auto,{"A1_TIPO   " , ::A1_TIPO      , Nil })
        aAdd(aSA1Auto,{"A1_EST    " , ::A1_EST       , Nil })
        aAdd(aSA1Auto,{"A1_NATUREZ" , ::A1_NATUREZ   , Nil })
        aAdd(aSA1Auto,{"A1_CEP    " , ::A1_CEP       , Nil })
        aAdd(aSA1Auto,{"A1_MUN    " , ::A1_MUN       , Nil })
        aAdd(aSA1Auto,{"A1_DDD    " , ::A1_DDD       , Nil })
        aAdd(aSA1Auto,{"A1_TEL    " , ::A1_TEL       , Nil })
        aAdd(aSA1Auto,{"A1_CGC    " , ::A1_CGC       , Nil })
        aAdd(aSA1Auto,{"A1_PAIS   " , ::A1_PAIS      , Nil })
        aAdd(aSA1Auto,{"A1_CODPAIS" , ::A1_CODPAIS   , Nil })
        aAdd(aSA1Auto,{"A1_HPAGE  " , ::A1_HPAGE     , Nil })
        aAdd(aSA1Auto,{"A1_ZENCRM " , ::A1_ZENCRM    , Nil })
        aAdd(aSA1Auto,{"A1_ZENINTE" , ::A1_ZENINTE   , Nil })
        aAdd(aSA1Auto,{"A1_ESTADO "  ,::A1_ZENINTE   , Nil })
        
        MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,3)  // Chamada para cadastrar o cliente.

        If lMsErroAuto 
            ConOut("Erro ao incluir cliente.")
            //mostraerro()
            nRet := 1
        Else
            Conout("Cliente incluído com sucesso!")
            nRet := 2
        EndIf  
    Next nI 

return
