#INCLUDE "TOTVS.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: ReguaCob.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                      ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios e Leonardo Nichele - Sosys Business Insight        ##
// Data......: 09/12/2021                                                           ##
// Objetivo..: Avalia e dispara o processo de bloqueio de clientes devedores.       ##
//             Faz um POST para bloquear contratos baseado em regras Zenvia.        ##
// -------------------------------------------------------------------------------- ## 
// Regras....: # 2 days before bill expires                                         ##
//             # 5 days after bill expired                                          ##
//             # 7 days after bill expired                                          ##
//             # 10 days after bill expired                                         ##
//             # 3 Meses com 3 faturas uma em cada mês - Rescisão                   ##
//                                                                                  ##
// Parâmetros de teste - > .T., 026658, ZS_1NDMTUS | Via Automático                 ##
// ###################################################################################

User Function ReguaCob(lAuto, cCustomer, cContract, cNum, cParcela, cPrefixo)

    Local cQuery     := ''                              // Recebe a query pro banco
    Local cSemaforo  := ''                              // Recebe se a regra está ligada ou não
    Local cJson      := ''                              // Recebe o Json a ser enviado
    Local cAction    := ''                              // Recebe o tipo de aviso a ser enviado
    Local cDays      := ''                              // Recebe os dias de aviso
    Local cPath      := 'api/v1/charging-rule'          // Recebe o Path do serviço
    Local cDateStmp  := ''                              // Recebe timestamp
    Local cLog       := ''                              // Recebe os títulos que geraram a notificação pro contrato
    Local cActionQry := ''                              // Recebe a data de vencimento para o tipo de regra
    Local nI,nJ      := 0                               // Contadores
    Local nRegras    := 0                               // Tipos de regras a serem buscadas
    Local aFaturas   := {}                              // Títulos a serem enviados
    Local cBol_NFSe  AS STRING                          // E1_LINKBOL
	Local cBol_FAT   AS STRING                          // E1_LINKFAT
	Local cNFSe      AS STRING                          // E1_LINKNOT
	Local cXML       AS STRING                          // E1_LINKXML
    Local lValid     := .F.

    Private aHeadOut := {}
	Private oRest := FWRest():New("https://protheus-connector-hlg.zenvia.com/")

    // Validação - Manual .F. ou Auto .T.
    If lAuto == .T.
        ConOut('Execução: Automatica')
    Else
        RPCSetType(3) // Inicia o ambiente
        RpcSetEnv('01', '0101  ', 'Admin')
        ConOut('Processo: Manual')
    EndIf

    // Quantidade de regras para executar
    If cValToChar(DoW(date())) $ '17' // Final de semana não bloqueia nem rescinde contratos
        nRegras :=  5 // Quantidade de regras para executar
    Else 
        nRegras := 5 // Quantidade de regras para executar
    EndIf

    For nJ := 1 to nRegras

        // UNBLOCK em situação automática.
        If lAuto == .T.
            nJ := 6
        EndIf

        // Reinicializa as variáveis por execução de tipo de regra
        aFaturas := {}
        cJson := '{'   

        // Seleciona o tipo de regra a ser verificada
        Do Case
            Case nJ == 1
                cSemaforo := SuperGetMv("MV_EARLY", .T., '1' ) // Recebe se pode ou não seguir o processo
                If cSemaforo == '2' 
                    Loop // Passa para a Proxima regra
                EndIf 

                cAction := 'EARLY_WARNING' // 2 days before bill expires
                cDays := '2'
                cActionQry := "AND E1_VENCREA = '" + DtoS(date()+2) + "' AND "
            Case nJ == 2
                cSemaforo := SuperGetMv("MV_WARN5", .T., '1' ) // Recebe se pode ou não seguir o processo
                If cSemaforo == '2' 
                    Loop // Passa para a Proxima regra
                EndIf 

                cAction := 'WARNING' // 5 days after bill expired
                cDays := '5'
                cActionQry := "AND E1_VENCREA = '" + DtoS(date()-5) + "' AND "
            Case nJ == 3
                cSemaforo := SuperGetMv("MV_WARN7", .T., '1' ) // Recebe se pode ou não seguir o processo
                If cSemaforo == '2' 
                    Loop // Passa para a Proxima regra
                EndIf 

                cAction := 'WARNING' // 7 days after bill expired 
                cDays := '7'
                cActionQry := "AND E1_VENCREA = '" + DtoS(date()-7) + "' AND "
            Case nJ == 4
                cSemaforo := SuperGetMv("MV_BLOCK", .T., '1' ) // Recebe se pode ou não seguir o processo
                If cSemaforo == '2' 
                    Loop // Passa para a Proxima regra
                EndIf 

                cAction := 'BLOCK' // 10 days after bill expired
                cDays := '10'
                cActionQry := "AND E1_VENCREA BETWEEN '" + DtoS(date()-12) + "' AND '"+DtoS(date()-(10))+"' AND " // Incluí finais de semana
            Case nJ == 5
                cSemaforo := SuperGetMv("MV_RESCIND", .T., '1' ) // Recebe se pode ou não seguir o processo
                If cSemaforo == '2' 
                    Loop // Passa para a Proxima regra
                EndIf 

                cAction := 'RESCIND' // Fatura vencida dentro de 3 meses 
                cDays := '90'
                cActionQry := "AND E1_VENCREA BETWEEN '" + DtoS(date()-92) + "' AND '"+DtoS(date()-(90))+"' AND " // Incluí finais de semana
            Case nJ == 6
                cSemaforo := SuperGetMv("MV_UNBLOCK", .T., '1' ) // Recebe se pode ou não seguir o processo
                If cSemaforo == '2' 
                    Loop // Passa para a Proxima regra
                EndIf 
                
                cAction := 'UNBLOCK' // Desbloqueio
                cDays := 0
                cActionQry := "AND E1_ZENCTRO = '" + cContract + "' AND E1_CLIENTE = '"+cCustomer+"' AND (E1_PARCELA <> '" + cParcela + "' AND E1_NUM <> '" + cNum + "' AND E1_PREFIXO <> '" + cPrefixo + "') AND "
                If MV_UNBLOCK == '2' 
                    return 
                EndIf 
        EndCase

        cLog := DtoS(date()) + '/' + cAction + '/'

        IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), ) // Busca as faturas CRM e Chargify
	    cQuery := "SELECT E1_NUM,E1_ZENCTRO,E1_VENCTO,E1_ZENFMRC,E1_VENCREA,E1_NFELETR,E1_VALOR,E1_LINKXML,E1_LINKBOL,E1_LINKNOT,E1_LINKFAT,E1_PREFIXO FROM " + RetSqlName("SE1") + ' '
	    cQuery += "WHERE E1_SALDO > 0 AND (E1_PREFIXO = 'RSP' OR E1_PREFIXO = 'SVA' OR E1_PREFIXO = 'FAT') AND E1_FILIAL = " + xFilial('SE1') + " "
        //cQuery += "AND E1_VENCTO > '20210205' AND" // Apenas para teste
        cQuery += cActionQry
        cQuery += " D_E_L_E_T_ = '' "
	    cQuery += " ORDER BY E1_VENCTO "
	    dbUseArea( .F., "TOPCONN", TcGenQry(,,cQuery), "TMPSE1", .T., .T. )
        ConOut(cQuery)
    
        While !TMPSE1->(Eof()) // só entra se tiver algum registro da query usada
            If nJ == 6     // se encontrou títulos encerra a durante a regra de UNBLOCK
                Return
            EndIf

            // Monta o timestamp
            cDateStmp := STRTRAN(FWTimeStamp(3,date(),time()),'T',' ')  

            // Monta as informações para o json + informações de log
            Aadd(aFaturas,{ cAction                                                            ,; // [1] Action
                            cDays                                                              ,; // [2] Days
                            AllTrim(TMPSE1->E1_ZENCTRO)                                        ,; // [3] ProtheusId
                            cDateStmp                                                          ,; // [4] UpdatedAt
                            TMPSE1->E1_NUM                                                     ,; // [5] Número do titulo
                            TMPSE1->E1_VENCTO                                                  ,; // [6] Vencimento
                            TMPSE1->E1_ZENFMRC                                                 ,; // [7] Forma de pagamento
                            TMPSE1->E1_VENCREA                                                 ,; // [8] Vencimento do titulo
                            AllTrim(TMPSE1->E1_NFELETR)                                        ,; // [9] Número da NFSE
                            Padl(AllTrim(Transform((TMPSE1->E1_VALOR),"@E 999,999,999.99")),20),; // [10] Valor do titulo
                            AllTrim(TMPSE1->E1_LINKXML)                                        ,; // [11] NFSE XML Link - RSP
                            AllTrim(TMPSE1->E1_LINKNOT)                                        ,; // [12] NFSE Link - RSP
                            AllTrim(TMPSE1->E1_LINKBOL)                                        ,; // [13] Boleto - RSP
                            AllTrim(TMPSE1->E1_LINKFAT)                                        ,; // [14] Boleto Fat - SVA
                            TMPSE1->E1_PREFIXO                                                 }) // [15] Formato RSP ou SVA
            TMPSE1->(dbskip())
        EndDo

        If nJ == 6 // Tem que validar o nJ aqui
            // Monta o timestamp
            cDateStmp := STRTRAN(FWTimeStamp(3,date(),time()),'T',' ')  

            // Monta as informações para o json + informações de log
            Aadd(aFaturas,{ cAction                                                         ,; // [1] Action
                            cDays                                                           ,; // [2] Days
                            AllTrim(SE1->E1_ZENCTRO)                                        ,; // [3] ProtheusId
                            cDateStmp                                                       ,; // [4] UpdatedAt
                            SE1->E1_NUM                                                     ,; // [5] Número do titulo
                            SE1->E1_VENCTO                                                  ,; // [6] Vencimento
                            SE1->E1_ZENFMRC                                                 ,; // [7] Forma de pagamento
                            DtoS(SE1->E1_VENCREA)                                           ,; // [8] Vencimento do titulo
                            AllTrim(SE1->E1_NFELETR)                                        ,; // [9] Número da NFSE
                            Padl(AllTrim(Transform((SE1->E1_VALOR),"@E 999,999,999.99")),20),; // [10] Valor do titulo
                            AllTrim(SE1->E1_LINKXML)                                        ,; // [11] NFSE XML Link - RSP
                            AllTrim(SE1->E1_LINKNOT)                                        ,; // [12] NFSE Link - RSP
                            AllTrim(SE1->E1_LINKBOL)                                        ,; // [13] Boleto - RSP
                            AllTrim(SE1->E1_LINKFAT)                                        ,; // [14] Boleto Fat - SVA
                            SE1->E1_PREFIXO                                                 }) // [15] Formato RSP ou SVA
            SE1->(dbskip())
        EndIf
        
        For nI := 1 to Len(aFaturas)
            lValid := .F.
            dbSelectArea("SZ1")
            dbSetOrder(1)

            If dbSeek(xFilial('SZ1') + AllTrim(aFaturas[nI][3]))
                cBanco := CValToChar(SZ1->Z1_BANCO)
            EndIf

            Do Case
  	        Case aFaturas[nI][7] == '1'
			    cFormaPag := "TICKET"
		    Case aFaturas[nI][7] == '2'
			    cFormaPag := "CREDIT_CARD"
		    Case aFaturas[nI][7] == '5'
			    cFormaPag := "DEPOSIT"		
	        EndCase

            If aFaturas[nI][15] == 'SVA'
                aFaturas[nI][9] := 'null'
            Else
                aFaturas[nI][9] := aFaturas[nI][9]
            EndIf

            cJson += '"action":"' + aFaturas[nI][1] + '",'
            cJson += '"days":' + CValToChar(aFaturas[nI][2]) + ',''
            cJson += '"protheusId":"' + aFaturas[nI][3] + '",'
            cJson += '"paymentType":"' + cFormaPag + '",'
            cJson += '"dueDate":"' + DtoC(StoD(aFaturas[nI][8])) + '",'
            cJson += '"invoiceNumber":"' + aFaturas[nI][15] + aFaturas[nI][5] + '",'
            If aFaturas[nI][9] <> 'null' .AND. aFaturas[nI][9] <> ""
                cJson += '"nfseNumber":"' + aFaturas[nI][9] + '",'
            EndIf 
            cJson += '"amount":"' + aFaturas[nI][10] + '",''
            cJson += '"invoiceTypes": ['

            cBol_NFSe := aFaturas[nI][13]
	        cBol_FAT  := aFaturas[nI][14]
	        cNFSe     := aFaturas[nI][12]
	        cXML      := aFaturas[nI][11]
        	
	        If !Empty(cXML)
		        cJson += '{"type":"NFSE_XML",'
		        cJson += '"url":"' + cXML + '",'
                cJson += '"label": "Nota Fiscal - XML"}'
                lValid := .T.
	        EndIf

	        If !Empty(cNFSe)
		        If lValid == .T.
			        cJson += ','
		        EndIf 
		        cJson += '{"type":"NFSE",'
		        cJson += '"url":"' + cNFSe + '",'
                cJson += '"label": "Nota Fiscal"}'
		        lValid := .T.
	        EndIf

            If !Empty(cBol_NFSe)
            	If lValid == .T.
			        cJson += ','
		        EndIf 
		        cJson += '{"type":"BOLETO",'
		        cJson += '"url":"' + cBol_NFSe + '",'
                cJson += '"label": "Boleto - NFSE"}'
	        EndIf 
	
	        If !Empty(cBol_FAT)
		        If lValid == .T.
			        cJson += ','
		        EndIf 
		        cJson += '{"type":"BOLETO_FAT",'
		        cJson += '"url":"' + cBol_FAT + '",'
                cJson += '"label": "Boleto - Fatura"}'
		        lValid := .T.
	        EndIf

            cJson += '],'
            cJson += '"bankCode":"' + cBanco + '",'
            cJson += '"updatedAt":"' + CValToChar(aFaturas[nI][4]) + '"}'
            cLog += aFaturas[nI][3] + CValToChar(aFaturas[nI][5]) + CValToChar(aFaturas[nI][6]) + '/'

            aHeadOut := {} // reiniciar variável 
            oRest:SetPath(cPath)
	        oRest:SetPostParams(cJson)
	        aadd(aHeadOut,"Content-Type: application/json")
	        aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

            If oRest:Post(aHeadOut) // Disparando Json
                ConOut('Json Enviado: ' + cJson)
                ConOut(cLog)

            // Grava o processamento em uma tabela de LOG
	    	U_ZENA010(DtoS(date()),;						 // Campos Chave
	      		"REGUACOB",;								 // Rotina executada
	    		Date(),;									 // Data da execucao
	    		Time(),;									 // Hora da execucao
	    		"POST de invoice CRM enviada com sucesso.",; // Mensagem resumida
	    		cLog,;						                 // Mensagem detalhada
	    		"POST",;									 // Tipo de operacao
	    		"1",;										 // Tipo de ocorrencia (1 = OK, 2 = Erro)
	    		cJson)	 								     // Estrutura Json enviada na requisicao
            Else 
	    	    ConOut('Json enviado com erro no retorno: ' + cJson)
	    	    conout(oRest:GetLastError()) 
                ConOut(cLog)
    
	    	// Grava o processamento em uma tabela de LOG
	    	U_ZENA010(DtoS(date()),;			  // Campos Chave
	      		"REGUACOB",;					  // Rotina executada
	    		Date(),;						  // Data da execucao
	    		Time(),;						  // Hora da execucao
	    		"Erro no POST de invoice CRM .",; // Mensagem resumida
	    		oRest:GetLastError(),;            // Mensagem detalhada
	    		"POST",;						  // Tipo de operacao
	    		"2",;							  // Tipo de ocorrencia (1 = OK, 2 = Erro)
	    		cJson)	 					      // Estrutura Json enviada na requisicao
            EndIf
        Next nI
    Next nJ
    RpcClearEnv()
Return
