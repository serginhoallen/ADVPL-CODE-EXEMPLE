#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: CancelChar.PRW                                                                  ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                     		      ##
// Data......: 18/09/2020                                                                 ##
// Objetivo..: Buscar NFSe canceladas e transmitidas para a prefeitura                    ##
//             utilizando o campo F3_CODRSEF e enviando ao Chargify                       ## 
// URL.......: https://<HOST>/api/v1/invoices/{invoiceZenviaCode}/actions/cancel-invoice  ##
// 																					      ##
// #########################################################################################


User Function CancChar()

    Local cJsn      := '{ "reason": "Cancelamento de NFSe no Protheus" }' // Motivo de cancelamento
    Local cBusca    := ""                                                 // Recebe a Query
    Local cErro     := ""                                                 // Recebe o erro do envio ao Chargify
    Local cTntEnv   := ""                                                 // Recebe o número de tentativas de envio com erro
    Local cAssunto  := "Cancelamento de NFSe no Chargify"                 // Assunto do email em caso de erros consecutivos
    Local cCorpo    := "Mais de 3 erros consecutivos no envio da NFSe: "  // Corpo do email enviado em caso de erros consecutivos
    Local cDtAtu    := DtoS(Date())                                       // Recebe a data atual
    Local nI        := 0                                                  // Contadores
    Local aNotas    := {}                                                 // Recebe as notas canceladas
    Local aHeadOut  := {}                                                 // Array enviado com o Json
    Local aDestErro := {'guilherme.barrios@terceiros.zenvia.com'}         // Array que recebe os endereços de emails para enviar 
    Local oEmail                                                          // Objeto para envio de email
    Local lOkEmail  := .F.                                                // Recebe o retorno do email
 
    Private oRest := FWRest():New("https://protheus-connector.zenvia.com") // Endereço de Homologação

    PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' TABLES 'SC5,SF3' MODULO 'FAT'
    
        ConOut("===  CANCCHAR - INICIO  ===")
        IIF( Select('T_F3')  !=0, T_F3->(DbCLoseArea()  ), ) // Busca as notas canceladas nos Livros Fiscais
	    cBusca := "SELECT F3_SERIE, F3_NFISCAL, F3_CLIEFOR " 
	    cBusca += "FROM " + RetSqlName("SF3") + " WHERE D_E_L_E_T_ <> '*' AND F3_CODISS <> '' AND F3_OBSERV = 'NF CANCELADA' "
        cBusca += "AND F3_CODRSEF = 'S' AND F3_DTCANC = '" + cDtAtu + "' AND (F3_ENVCHAR = '' OR F3_ENVCHAR = '3')"
	    dbUseArea( .T., "TOPCONN", TcGenQry(,,cBusca), "T_F3", .T., .T. )
        ConOut(cBusca)

        ConOut("============================================================")
        ConOut("Notas Canceladas de "+ cDtAtu)
        While T_F3->(!eof())
            aadd(aNotas,{AllTrim(T_F3->F3_SERIE),AllTrim(T_F3->F3_NFISCAL),AllTrim(T_F3->F3_CLIEFOR)}) // Recebe as notas canceladas
            ConOut(AllTrim(T_F3->F3_NFISCAL))
            T_F3->( dbskip() )
        EndDo
        ConOut("============================================================")
        T_F3->(dbCloseArea())

        For nI := 1 to len(aNotas) // Pela quantidade de Notas canceladas
            IIF( Select('T_C5')  !=0, T_C5->(DbCLoseArea()  ), ) // Busca as Invoices nos pedidos
            cBusca := "SELECT C5_NUM, C5_INVOICE, C5_ZENCTRO, C5_TNTENV "
            cBusca += "FROM " + RetSqlName("SC5") + " WHERE D_E_L_E_T_ <> '*' AND C5_NOTA = '' AND C5_ZENCTRO LIKE 'ZS_%' "
            cBusca += "AND C5_CLIENTE = '" + aNotas[nI][3] + "' AND C5_FILIAL <> '0601' AND (C5_ENVCHAR = '' OR C5_ENVCHAR = '3') AND (C5_TNTENV <= '3' OR C5_TNTENV = '')"
	        dbUseArea( .T., "TOPCONN", TcGenQry(,,cBusca), "T_C5", .T., .T. )
            ConOut(cBusca)  
            
            If !Empty(T_C5->C5_INVOICE) // Valida se possui invoice
                ConOut("C5_NUM: "+T_C5->C5_NUM+" C5_INVOICE: "+T_C5->C5_INVOICE+" C5_ZENCTRO: "+T_C5->C5_ZENCTRO+" F3_NFISCAL: "+aNotas[nI][2])
                oRest:SetPath("/api/v1/invoices/" + AllTrim(T_C5->C5_INVOICE) + "/actions/cancel-invoice") // resto do caminho com o invoice
	            oRest:SetPostParams(cJsn) // Variável enviada
	            aadd(aHeadOut,"Content-Type: application/json")
                aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

                If oRest:Post(aHeadOut) // Envia o arquivo
                    // Grava o log da chamada
                    U_ZENA010( aNotas[nI][2],;           // Campos Chave
	    	        "CANCHARGIFY",;			             // Rotina executada
	    	        Date(),;					         // Data da execucao
	    	        Time(),;					         // Hora da execucao
	    	        "Cancelamento enviado com sucesso",; // Mensagem resumida
	    	        cJsn,;                               // Mensagem detalhada ou Estrutura Json enviada
	    	        "POST",;					         // Tipo de operacao
	    	        "1")							     // Tipo de ocorrencia (1 = OK, 2 = Erro)

                    dbSelectArea("SF3") // Atualiza a SF3 indicando status do envio
	    	        dbSetOrder(6) // Filial + NFISCAL + SERIE
	    	        If dbSeek( xFilial("SF3") + aNotas[nI][2] + aNotas[nI][1] )
                        RecLock("SF3",.F.)
                            SF3->F3_ENVCHAR := '1' // Sucesso
                        MsUnLock()
                    EndIf 
                    SF3->(dbCloseArea())

                    dbSelectArea("SC5") // Atualiza a SC5 indicando status do envio
	    	        dbSetOrder(1) // Filial + NUM
	    	        If dbSeek( xFilial("SC5") + AllTrim(T_C5->C5_NUM) )
                        RecLock("SC5",.F.)
                            SC5->C5_ENVCHAR := '1' // Sucesso
                        MsUnLock()    
                    EndIf 
                    SC5->(dbCloseArea())
                Else 
	    	        Do Case 
                        Case Empty(T_C5->C5_TNTENV)
                            cTntEnv := '1'
                        Case !Empty(T_C5->C5_TNTENV)
                            cTntEnv := AllTrim(Str(Val(T_C5->C5_TNTENV) + 1 ))
                    EndCase
                    
                    cErro := (oRest:GetLastError())
                    // Grava o log da chamada
                    U_ZENA010( aNotas[nI][2],;          // Campos Chave
	    	            "CANCELCHARGIFY",;			    // Rotina executada
	    	            Date(),;					    // Data da execucao
	    	            Time(),;					    // Hora da execucao
	    	            "Erro ao enviar Json",;	        // Mensagem resumida
	    	            cErro,;                         // Mensagem detalhada ou Estrutura Json enviada
	    	            "POST",;					    // Tipo de operacao
	    	            "2")							// Tipo de ocorrencia (1 = OK, 2 = Erro)

                    dbSelectArea("SF3") // Atualiza a SF3 indicando status do envio
	    	        dbSetOrder(6) // Filial + NFISCAL + SERIE
	    	        If dbSeek( xFilial("SF3") + aNotas[nI][2] + aNotas[nI][1] )
                        RecLock("SF3",.F.)
                            SF3->F3_ENVCHAR := '3' // Erro
                        MsUnLock()
                    EndIf 
                    SF3->(dbCloseArea())    

                    If cTntEnv <= '3'
                        dbSelectArea("SC5") // Atualiza a SC5 indicando status do envio
	    	            dbSetOrder(1) // Filial + NUM
	    	            If dbSeek( xFilial("SC5") + AllTrim(T_C5->C5_NUM) )
                            RecLock("SC5",.F.)
                                SC5->C5_ENVCHAR := '3' // Erro
                                SC5->C5_TNTENV := cTntEnv
                            MsUnLock()
                        EndIf 
                        SC5->(dbCloseArea())
                    ElseIf cTntEnv > '3'
                        dbSelectArea("SC5") // Atualiza a SC5 indicando status do envio
	    	            dbSetOrder(1) // Filial + NUM
	    	            If dbSeek( xFilial("SC5") + AllTrim(T_C5->C5_NUM) )
                            RecLock("SC5",.F.)
                                SC5->C5_ENVCHAR := '4' // Multiplos Erros
                                SC5->C5_TNTENV := cTntEnv
                            MsUnLock()
                        EndIf 
                        SC5->(dbCloseArea())

                        oEmail := EnviarEmail():new(aDestErro,cAssunto,cCorpo+AllTrim(T_C5->C5_INVOICE),'')
                        lOkEmail := oEmail:Enviar()
                        If lOkEmail
                            cErro := "Email de multiplas tentativas foi enviado"
                            U_ZENA010( aNotas[nI][2],;              // Campos Chave
	    	                    "CANCELCHARGIFY",;			        // Rotina executada
	    	                    Date(),;					        // Data da execucao
	    	                    Time(),;					        // Hora da execucao
	    	                    "NFSe teve + 3 erros ao enviar",;	// Mensagem resumida
	    	                    cErro,;                             // Mensagem detalhada ou Estrutura Json enviada
	    	                    "POST",;					        // Tipo de operacao
	    	                    "1")							    // Tipo de ocorrencia (1 = OK, 2 = Erro)
                            freeobj(oEmail)
                        Else 
                            cErro := "Email de multiplas tentativas NAO foi enviado"
                            U_ZENA010( aNotas[nI][2],;              // Campos Chave
	    	                    "CANCELCHARGIFY",;			        // Rotina executada
	    	                    Date(),;					        // Data da execucao
	    	                    Time(),;					        // Hora da execucao
	    	                    "NFSe teve + 3 erros ao enviar",;	// Mensagem resumida
	    	                    cErro,;                             // Mensagem detalhada ou Estrutura Json enviada
	    	                    "POST",;					        // Tipo de operacao
	    	                    "2")							    // Tipo de ocorrencia (1 = OK, 2 = Erro)
                            freeobj(oEmail)
                        EndIf 
                    EndIf 
                EndIf 
            Else 
                cErro := "NFISCAL nao encontrou um pedido ou nao encontrou invoice"
                U_ZENA010( aNotas[nI][2],;          // Campos Chave
	    	        "CANCELCHARGIFY",;			    // Rotina executada
	    	        Date(),;					    // Data da execucao
	    	        Time(),;					    // Hora da execucao
	    	        "NF nao encontrou o pedido",;	// Mensagem resumida
	    	        cErro,;                         // Mensagem detalhada ou Estrutura Json enviada
	    	        "POST",;					    // Tipo de operacao
	    	        "2")							// Tipo de ocorrencia (1 = OK, 2 = Erro)
                    
                    dbSelectArea("SF3") // Atualiza a SF3 indicando status do envio
	    	        dbSetOrder(6) // Filial + NFISCAL + SERIE
	    	        If dbSeek( xFilial("SF3") + aNotas[nI][2] + aNotas[nI][1] )
                        RecLock("SF3",.F.)
                            SF3->F3_ENVCHAR := '2' // Sem Pedido de venda
                        MsUnLock()
                    EndIf 
                    SF3->(dbCloseArea())
            EndIf
            T_C5->(dbCloseArea()) 
        Next nI 
        ConOut("=====     CANCCHAR - Finalizado     =====")
	Reset ENVIRONMENT
Return
