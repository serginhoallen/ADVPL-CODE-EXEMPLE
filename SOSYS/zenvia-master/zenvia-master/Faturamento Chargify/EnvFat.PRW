#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: ENVFAT.PRW                                                                ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 06/03/2020                                                           ##
// Objetivo..: Quando é chamado recebe os dados da fatura recebida e envia para     ##
//			   invoiceZenviaCode o Valor do Pagamento, e Documents					## 
// 			   - Chamado de FA070TIT e F200TIT										##
//					                                            					##
// ###################################################################################
User Function ENVFAT(lFA070TIT, lF200TIT)
	
	Local cJsn 	      := "" // Json com as informacoes
	Local cBusca      := "" // Busca o c5_invoice da fatura
	Local cErroEnv    := "" // Erro no envio do Json
	Local cModalidade := ""
    Local cFormaPag   := ""
	Local aSimbolo    := StrToKarr(SuperGetMV("MV_MOEDAZE", .F., 'BRL;USD;EUR;JPY;GBP;MXN;COP;CLP'),';')
	Local aHeadOut    := {} // Array enviado com o Json
	Local nMoeda      := 0

	Private oRest := FWRest():New("https://protheus-connector.zenvia.com") // Endereço de Homologação
	
	Do Case
		Case lFA070TIT == .T. // Se veio da baixa manual
			ConOut("==  ENVFAT - Iniciado por Baixa Manual  ==")
		Case lF200TIT == .T. // Se veio da baixa de CNAB
			ConOut("==  ENVFAT - Iniciado por Baixa Automatica  ==")
	EndCase
		
	ConOut("==  Fatura - "+ SE1->E1_NUM + "  ==")
	IIF( Select('T_SC5')  !=0, T_SC5->(DbCLoseArea()  ), ) // Busca o invoice na SC5 com o numero da fatura.
		
	cBusca := ""
	cBusca := "SELECT C5_INVOICE," 
	cBusca += "       C5_MOEDA   "
	cBusca += "  FROM " + RetSqlName("SC5") 
	cBusca += " WHERE D_E_L_E_T_ <> '*'"
	cBusca += "   AND C5_NOTA     = '" + AllTrim(SE1->E1_NUM)     + "'"
	cBusca += "   AND C5_SERIE    = '" + AllTrim(SE1->E1_PREFIXO) + "'"

	dbUseArea( .T., "TOPCONN", TcGenQry(,,cBusca), "T_SC5", .T., .T. )
		
	If Empty(T_SC5->C5_INVOICE)
		T_SC5->(dbCloseArea())
		ConOut("Fatura sem Invoice")
		ConOut("=== ENVFAT - Fim ===")
		Return
	EndIf

	cJsn := '{'

	If lFA070TIT
		If T_SC5->C5_MOEDA == 1
			cJsn +=	'"amountPaid":' + AllTrim(Str(M->nValRec)) + ',' // Valor pago na baixa manual
		Else 
			cJsn +=	'"amountPaid":' + AllTrim(Str(SE1->E1_VALOR)) + ',' // Valor pago na baixa manual
		EndIf 
	Else
		cJsn +=	'"amountPaid":' + AllTrim(Str(SE1->E1_VALOR)) + ','// Valor pago do CNAB
	EndIf

    cJsn += '"subscriptionZenviaCode":"' + AllTrim(SE1->E1_ZENCTRO) + '",' // Contrato na SE1
	cJsn += '"documents":[' //  SE1 -> BOL, NF para Pre

	If SE1->E1_PREFIXO == "BOL" .AND. SE1->E1_TIPO == "BOL" // Valida se Fatura é pré
		cJsn += '{"documentType":"NFSE_XML",'
		cJsn += '"url":"' + AllTrim(SE1->E1_LINKXML) + '"},' // Link do XML
		cJsn += '{"documentType":"NFSE",'
		cJsn += '"url":"' + AllTrim(SE1->E1_LINKNOT) + '"}' // Link da NF
	EndIf		

	cJsn += '],'

    // Pesquisa a Modalidade e a Forma de Pagamento para o Contrato
	dbselectarea("SZ1")
	dbSetOrder(1) // Filial + Codigo + Cliente + Loja
	If dbSeek(xFilial("SZ1") + SE1->E1_ZENCTRO + SE1->E1_CLIENTE + SE1->E1_LOJA)
		//Moeda
		nMoeda := SZ1->Z1_MOEDA
		If nMoeda == 0
			nMoeda := 1
		EndIf

        // Modalidade
        Do Case
		   Case SZ1->Z1_MODALID == '1'
		        cModalidade := "POST_PAID"
		   Case SZ1->Z1_MODALID == '2'
		        cModalidade := "PRE_PAID"
           OtherWise
		        cModalidade := "POST_PAID" // Caso o contrato esteja errado será considerado como Pós
		EndCase

        // Forma de Pagamento
        Do Case
  	       Case SZ1->Z1_FORMPAG == '1'
			    cFormaPag := "BOLETO"
		   Case SZ1->Z1_FORMPAG == '2'
			    cFormaPag := "CREDIT_CARD"
		   Case SZ1->Z1_FORMPAG == '3' // Forma não implementada
			    cFormaPag := "CHEQUE"
		   Case SZ1->Z1_FORMPAG == '4' // Forma não implementada
			    cFormaPag := "DINHEIRO"
		   Case SZ1->Z1_FORMPAG == '5'
			    cFormaPag := "DEPOSIT"
		   OtherWise 
		        cFormaPag := "INEXISTENTE"		
	    EndCase

	Endif

    // Modalidade
    cJsn += '"planType":"' + cModalidade + '",'
	
	//Moeda
	cJsn += '"currency":"' + aSimbolo[nMoeda] + '",' // Símbolo da Moeda
    
	// Forma de Pagamento
	cJsn += '"paymentMethodType":"' + cFormaPag + '"'
    cJsn += '}'

	oRest:SetPath("/api/v1/invoices/" + AllTrim(T_SC5->C5_INVOICE) + "/payments") // resto do caminho com o invoice
	oRest:SetPostParams(cJsn)
	aadd(aHeadOut,"Content-Type: application/json")
	aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
  
	If oRest:Post(aHeadOut) // Envia o arquivo
		Conout(cJsn)
		ConOut("=== Postado ===")
		DbSelectArea("SZY")
    	DbSetOrder(1)
		If dbseek(xFilial("SZY")+SE1->E1_ZENCTRO+SE1->E1_NUM)
       		RecLock("SZY",.F.)
				SZY->ZY_ENVIADO := '1' //  0 - Pendente / 1 - Invoice Enviada / 3 - Erro
       			SZY->ZY_INVOICE := "1" // 1 - Invoice Enviada / 3 - Erro
				SZY->ZY_JSON := cJsn
       		MsUnLock()
		EndIf
		ConOut(oRest:GetResult())
	Else 
		cErroEnv := (oRest:GetLastError())
		DbSelectArea("SZY")
    	DbSetOrder(1)
		If dbseek(xFilial("SZY")+SE1->E1_ZENCTRO+SE1->E1_NUM)
       		RecLock("SZY",.F.)
       			SZY->ZY_INVOICE := "3" // 1 - Invoice Enviada / 3 - Erro
				SZY->ZY_ENVIADO := '3'
				SZY->ZY_JSON    := cJsn
				SZY->ZY_ERRO    := cErroEnv
       		MsUnLock()
		EndIf
		ConOut("=== Erro ao Postar - " + cErroEnv + " ===")
	EndIf
	ConOut ("=== ENVFAT - Fim ===")

Return
