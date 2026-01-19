#INCLUDE "PROTHEUS.CH"
#Include "RestFul.CH"
#include "rwmake.ch"
#include "TbiConn.ch"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: CotacaoMex.PRW                                                                  ##
// Tipo......: (X) Fonte  ( ) Gatilho  ( ) Ponto de Entrada     	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       		                  ##
// Data......: 29/07/2021                                                                 ##
// Objetivo..: Busca cotação de moedas MXN/USD                                            ##
//                                                                                        ##
// #########################################################################################

User Function BuscarMoeda()

    Local cDataAtual    := ""  // Recebe a data atual
    Private nValDOL     := 0   // Recebe o valor de compra da moeda
    Private nValREAL    := 0

    
    ConOut("Atumoeda - INICIO")

	PREPARE ENVIRONMENT EMPRESA '02' FILIAL '0101' 

    cDataAtual := DtoS(Date()) // Recebe a data atual em string
    
    //dDatabase  := STOD("20210205")
    //cDataAtual := DtoS(FirstDate(dDatabase)) 
    //cUltimodiames := DtoS(LastDate(dDatabase))

    //While cDataAtual <= cUltimodiames
        RecebeTaxa(cDataAtual) // Recebe o valor a ser atualizado da taxa


        // Atualiza a SM2 com a taxa ou cria um novo registro com a taxa
        DbSelectArea("SM2") 
        DbSetOrder(1) 

        If DbSeek( cDataAtual )
            SM2->(RecLock('SM2',.F.))
            SM2->M2_MOEDA2 := nValDol
            SM2->M2_MOEDA3 := nValREAL
            SM2->(MsUnlock())
        Else 
            SM2->(RecLock('SM2',.T.))
            SM2->M2_DATA   := STOD(cDataAtual)
            SM2->M2_MOEDA2 := nValDol
            SM2->M2_MOEDA3 := nValREAL
            SM2->(MsUnlock())
        EndIf 
        //cDataAtual := DTOS(STOD(cDataAtual) + 1)
    //End


    IIF( Select('T_SM2')  !=0, T_SM2->(DbCLoseArea()  ), ) // Busca os últimos 30 dias 
	cQuery := "SELECT * FROM " + RetSqlName("SM2") + " WHERE D_E_L_E_T_ <> '*' AND "
    cQuery += "M2_DATA BETWEEN '" + DtoS(Date()-2) + "' AND '" + DtoS(Date()) + "'" 
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SM2", .T., .T. )
    ConOut(cQuery)
    
    While T_SM2->(!eof())

        If T_SM2->M2_MOEDA2 == 0
            RecebeTaxa(T_SM2->M2_DATA)
            
            DbSelectArea("SM2")
	        DbSetOrder(1) 
            If DbSeek( T_SM2->M2_DATA )
                SM2->(RecLock('SM2',.F.))
                    SM2->M2_MOEDA2 := nValDol
                    SM2->M2_MOEDA3 := nValREAL
                SM2->(MsUnlock())
            EndIf 
        EndIf 
        T_SM2->( dbskip() )
    EndDo 

    Reset Environment 
Return (.T.)

Static Function RecebeTaxa(cDataAtual)

    Local oMXN                 // Objeto Json
    Local cUrl          := ""  // Monta Url para consulta de taxa
    Local cRetornoDolar := ""  // Recebe taxa dolar de peso mexicano
    Local cRetornoReal  := ""  // Recebe taxa real de peso mexicano
            
    // Valida o dia da semana
    If Dow(StoD(cDataAtual)) == 2 // Se for segunda
        cDataAtual := DtoS(DataValida(StoD(cDataAtual) - 3,.F.))
    ElseIf Dow(StoD(cDataAtual)) == 1 // Se for domingo
        cDataAtual := DtoS(DataValida(StoD(cDataAtual) - 2,.F.))
    Else // Se for dia normal pegar da data anterior
        cDataAtual := DtoS(DataValida(StoD(cDataAtual) - 1,.F.))
    EndIf
    
    cUrl := 'https://economia.awesomeapi.com.br/USD-MXN/1?start_date=' + cDataAtual + '&end_date=' + cDataAtual // Atualiza a Url a ser utilizada

    cRetornoDolar := HttpGet(cUrl,,120,,) 

    While cRetornoDolar == "[]"
        cDataAtual := DtoS(STOD(cDataAtual)-1)
        cUrl := 'https://economia.awesomeapi.com.br/USD-MXN/1?start_date=' + cDataAtual + '&end_date=' + cDataAtual
        cRetornoDolar := HttpGet(cUrl,,120,,)
    End

    If FWJsonDeserialize(cRetornoDolar,@oMXN) // Converte o Json recebido
        If At('ask',cRetornoDolar) <> 0 // Valida se o campo preço de venda existe
            nValDOL := Val(oMXN[1]:ASK)
        Else 
            nValDol := 0
        EndIf 
    EndIf 

    cUrl := 'https://economia.awesomeapi.com.br/BRL-MXN/1?start_date=' + cDataAtual + '&end_date=' + cDataAtual
   

    cRetornoReal := HttpGet(cUrl,,120,,) 

    While cRetornoReal == "[]"
        cDataAtual := DtoS(STOD(cDataAtual)-1)
        cUrl := 'https://economia.awesomeapi.com.br/USD-MXN/1?start_date=' + cDataAtual + '&end_date=' + cDataAtual
        cRetornoReal := HttpGet(cUrl,,120,,)
    End

    If FWJsonDeserialize(cRetornoReal,@oMXN) // Converte o Json recebido
        If At('ask',cRetornoReal) <> 0 // Valida se o campo preço de venda existe
            nValREAL := Val(oMXN[1]:ASK)
        Else 
            nValREAL := 0
        EndIf 
    EndIf 
Return 
