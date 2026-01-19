#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS010 ³ Autor ³ Pietro Lopes	      ³ Data ³ 01/11/2019 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico Web service para integracao do Protheus com o CRM1 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Contrato ZENVIA - CONTRACTS                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL CONTRACTS DESCRIPTION "API para Integração do Cadastro do Contrato no Protheus."

	WSDATA subscriptionZenviaCode AS STRING
	WSDATA protheuId              AS STRING
	WSDATA CONTRACT               AS STRING OPTIONAL
	WSDATA DATAINI                AS STRING OPTIONAL
	WSDATA DATAFIN                AS STRING OPTIONAL
	
	WSMETHOD GET CONTRATOCLIENTE DESCRIPTION "Lista entidades do Cadastros de Contratos do Protheus." WSSYNTAX "/contracts?subscriptionZenviaCode=12312312312&protheuId=001212"
	WSMETHOD GET PORTAL DESCRIPTION "Envio de faturas de um contrato." PATH "/{CONTRACT}/payment-history"
	WSMETHOD POST 	DESCRIPTION "Insere entidades no Cadastro de Contratos do Protheus." 		      WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades no Cadastro de Contratos do Protheus." 	      WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades no Cadastro de Contratos do Protheus." 	      WSSYNTAX "/contracts?subscriptionZenviaCode=12312312312"
 
END WSRESTFUL

WSMETHOD GET PORTAL WSRECEIVE CONTRACT,DATAINI,DATAFIN WSSERVICE CONTRACTS

	Local cMsgRes     := ''          // Recebe log de erro resumida
	Local cMsgDet     := ''          // Recebe log de erro detalhada
	Local cContrato   := ''          // Recebe o contrato passado na URL
	Local cDataIni    := ''          // Recebe data inicial
	Local cDataFin    := ''          // Recebe data final
	Local cQuery      := ''          // Recebe a query dos pedidos de venda
	Local cDataRef    := ''          // referenceDate
	Local cValRef     := ''          // value
	Local cValRSP     := ''			 // Valor da RSP separada
	Local cStatus     := ''          // status
	Local cNota       := ''          // url ou invoice
	Local cBoleto     := ''          // url ou bill
	Local cXml        := ''          // url ou xml
	Local cSva        := ''			 // url ou sva
	Local cCliente    := ''          // protheusId
	Local cMesRef     := ''          // referenceMonth
	Local cAnoRef     := ''          // referenceYear
	Local cEmisRef    := ''          // issuedAt
	Local cVencRef    := ''          // dueAt
	Local cBaixaRef   := ''          // paymentDate
	Local cFormaRec   := ''			 // Forma de pagamento do título
	Local cCrmLegacy  := ''		     // C5_ZENCHVU fatura CRM
	Local cJuros      := ''          // interestValue
	Local cDesc       := ''          // discountValue
	Local cJson       := ''          // recebe o json dos sucessos
	Local cStatusNFSe := ''			 // Recebe o status de pagamento da NFSe
	Local cStatusSVA  := ''			 // Recebe o status de pagamento da Fatura
	Local cBaixaSVA   := ''			 // Recebe dado de baixa da SVA
	Local lOk         := .T.         // Valida os processos
	Local lSalesforce := .F.         // Identifica a chamada do serviço
	Local nI          := 0           // Contador
	Local aParam      := ::aURLParms // Recebe os parâmetros da URL
	Local cDataLimite := GetMv('MV_ZENDTLI')
	Local nSaldoSva   := 0			 // Saldo da SVA
	Local nValSVA	  := 0			 // Valor da SVA separada

	RPCSetType(3)	 
	::SetContentType("application/json")	// define o tipo de retorno do método

	If Len(aParam) == 0 // Valida os parâmetros recebidos
		// Grava o processamento em uma tabela de LOG |
		cMsgRes := "Informar ao menos o Contrato nos parametros."
		cMsgDet := "EXEMPLO: contracts/CONTRATO/payment-history?dataini=2020-01-01&datafin=2020-01-31"
		U_ZENA010("PORTAL"    ,; // Campos Chave
			      "WSCONTRACT",; // Rotina executada
			      Date()      ,; // Data da execucao
			      Time()      ,; // Hora da execucao
			      cMsgRes     ,; // Mensagem resumida
			      cMsgDet     ,; // Mensagem detalhada
			      "GET"       ,; // Tipo de operacao
			      "2"         ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
			      "")	 		 // Estrutura Json enviada na requisicao

		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar o contrato nos parametros"')
		::SetResponse('}')

		HTTPSetStatus(400, "ERRO" )
		lOk := .F.
	Else 
		If !Empty(aParam[1]) .AND. !Empty(aParam[2]) // Valida contrato e demais dados opcionais
			cContrato := UPPER(Alltrim(aParam[1]))
			cDataIni := DtoS(MonthSub(Date(),6))
			cDataFin := DtoS(Date())
			If !Empty( ::DATAINI ) .AND. !Empty( ::DATAFIN )
				cDataIni := StrTran(AllTrim(::DATAINI),'-','')
				cDataFin := StrTran(AllTrim(::DATAFIN),'-','')
				lSalesforce := .T.
			EndIf 
			ConOut(cDataIni)
			ConOut(cDataFin)
		Else 
			cMsgRes := "Campo do contrato vazio"
			cMsgDet := "EXEMPLO: contracts/CONTRATO/payment-history?dataini=2020-01-01&datafin=2020-01-31"
			U_ZENA010("PORTAL",;	// Campos Chave
				"WSCONTRACT",;		// Rotina executada
				Date(),;			// Data da execucao
				Time(),;			// Hora da execucao
				cMsgRes,;			// Mensagem resumida
				cMsgDet,;			// Mensagem detalhada
				"GET",;				// Tipo de operacao
				"2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
				"")	 				// Estrutura Json enviada na requisicao

			::SetResponse('{')
			::SetResponse('"errorCode": "1",')
			::SetResponse('"errorMessage": "Informar o contrato nos parametros"')
			::SetResponse('}')

			HTTPSetStatus(400, "ERRO" )
			lOk := .F.
		EndIf 
	EndIf 


	DbSelectArea("SZ1") // Valida se o contrato existe
	DbSetOrder(1) // Filial + Contrato
	If dbseek(xFilial("SZ1") + cContrato ) .AND. lOk == .T.
		cCliente := AllTrim(SZ1->Z1_CLIENTE)
	Else 
		cMsgRes := "Contrato nao encontrado na SZ1"
		U_ZENA010("PORTAL",;	// Campos Chave
			"WSCONTRACT",;		// Rotina executada
			Date(),;			// Data da execucao
			Time(),;			// Hora da execucao
			cMsgRes,;			// Mensagem resumida
			cMsgRes,;			// Mensagem detalhada
			"GET",;				// Tipo de operacao
			"2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
			"")	 				// Estrutura Json enviada na requisicao

		::SetResponse('{')
		::SetResponse('"httpStatusCode": 404,')
		::SetResponse('"message": "No contracts were found for this zenviaCode"')
		::SetResponse('}')

		HTTPSetStatus(404, "ERRO" )
		lOk := .F.
	EndIf 

	If lOk == .T.
		IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), )
		cQuery := "SELECT * FROM " + RetSQLName("SE1") + " WHERE D_E_L_E_T_<>'*' AND E1_ZENCTRO = '"+cContrato+"' AND "
		cQuery += "E1_PREFIXO IN ('RPS','FAT','SUB','RSP','SVA') AND E1_TIPOLIQ = '' AND E1_EMISSAO BETWEEN '"+cDataIni+"' AND '"+cDataFin+"' AND E1_MOEDA = '1' and E1_VENCREA < '"+cDataLimite+"'"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSE1", .T., .T. )

		::SetResponse('[')
		cJson := '['

		While TMPSE1->(!EOF())	
			nValSVA := 0
			If !Empty(TMPSE1->E1_PEDIDO)
				DbSelectArea("SC5") // Valida se o contrato existe
				DbSetOrder(1) // Filial + Pedido
				If dbseek(xFilial("SC5") + TMPSE1->E1_PEDIDO )
					If !Empty(SC5->C5_ZENDTCM)
						cDataRef   := DtoS(CtoD('01/' + AllTrim(SC5->C5_ZENDTCM)))
						cDataRef   := SubStr(cDataRef,0,4) + '-' + SubStr(cDataRef,5,2) + '-' + SubStr(cDataRef,7,2)
						cMesRef    := cMonth(CtoD('01/' + AllTrim(SC5->C5_ZENDTCM)))
						cAnoRef    := AllTrim(Str(Year(CtoD('01/' + AllTrim(SC5->C5_ZENDTCM)))))
						cCrmLegacy := AllTrim(Str(SC5->C5_ZENCHVU))
					Else
						cDataRef   := AllTrim(DtoS(MonthSub(StoD(TMPSE1->E1_EMISSAO),1)))
						cDataRef   := SubStr(cDataRef,0,4) + '-' + SubStr(cDataRef,5,2) + '-' + SubStr(cDataRef,7,2)
						cMesRef    := cMonth(MonthSub(StoD(AllTrim(TMPSE1->E1_EMISSAO)),1))
						cAnoRef    := AllTrim(Str(Year(MonthSub(StoD(AllTrim(TMPSE1->E1_EMISSAO)),1))))
						cCrmLegacy := AllTrim(Str(SC5->C5_ZENCHVU))
					EndIf
				EndIf 	
			Else 
				cZENDTCM := GetComp(TMPSE1->E1_FILIAL + TMPSE1->E1_PREFIXO + TMPSE1->E1_NUM+TMPSE1->E1_PARCELA +TMPSE1->E1_TIPO + TMPSE1->E1_CLIENTE +TMPSE1->E1_LOJA)	
				IF !EMPTY (cZENDTCM)
					cDataRef :=cZENDTCM
					cDataRef := DtoS(CtoD('01/' + AllTrim(cZENDTCM)))
					cDataRef := SubStr(cDataRef,0,4) + '-' + SubStr(cDataRef,5,2) + '-' + SubStr(cDataRef,7,2)
					cMesRef  := cMonth(CtoD('01/' + AllTrim(cZENDTCM)))
					cAnoRef  := AllTrim(Str(Year(CtoD('01/' + AllTrim(cZENDTCM)))))
				ELSE
					cDataRef := AllTrim(DtoS(MonthSub(StoD(TMPSE1->E1_EMISSAO),1)))
					cDataRef := SubStr(cDataRef,0,4) + '-' + SubStr(cDataRef,5,2) + '-' + SubStr(cDataRef,7,2)
					cMesRef  := cMonth(MonthSub(StoD(AllTrim(TMPSE1->E1_EMISSAO)),1))
					cAnoRef  := AllTrim(Str(Year(MonthSub(StoD(AllTrim(TMPSE1->E1_EMISSAO)),1))))
				ENDIF
				cCrmLegacy := GetCrmCode(TMPSE1->E1_FILIAL + TMPSE1->E1_PREFIXO + TMPSE1->E1_NUM+TMPSE1->E1_PARCELA +TMPSE1->E1_TIPO + TMPSE1->E1_CLIENTE +TMPSE1->E1_LOJA)
			EndIf 

			If !Empty(TMPSE1->E1_BAIXA)
				cBaixaRef := AllTrim(TMPSE1->E1_BAIXA)
				cBaixaRef := SubStr(cBaixaRef,0,4) + '-' + SubStr(cBaixaRef,5,2) + '-' + SubStr(cBaixaRef,7,2)
			EndIf 

			cSva :=''
			if TMPSE1->E1_PREFIXO =='RSP'
				nValSVA := VALRSP(TMPSE1->E1_PREFIXO, TMPSE1->E1_NUM , @cSva , @nSaldoSva, @cBaixaSVA)
				cValRef  := TMPSE1->E1_VALOR + nValSVA
				cValRef  := StrTran(AllTrim(Str(cValRef)),',','.')
			ELSEIF TMPSE1->E1_PREFIXO =='SVA'
				cValRef := VALSVA(TMPSE1->E1_PREFIXO, TMPSE1->E1_NUM, TMPSE1->E1_VALOR )
				if cValRef == 0
					TMPSE1->(DbSkip())
					loop
				Else 
					cValRef  := StrTran(AllTrim(Str(cValRef)),',','.')
				endif 
			ELSE 
				cValRef  := StrTran(AllTrim(Str(TMPSE1->E1_VALOR)),',','.')
			ENDIF 
			
			If Empty(TMPSE1->E1_BAIXA) .AND. (empty(cSva) .or. nSaldoSva <> 0 ) 
				cStatus := "EM_ABERTO" 
			ElseIf !Empty(TMPSE1->E1_BAIXA) .AND. TMPSE1->E1_SALDO==0 .and. nSaldoSva == 0
				cStatus := "QUITADO"
			Else 
				cStatus := "PARCIAL"
			EndIf

			If Empty(TMPSE1->E1_BAIXA)
				cStatusNFSe := 'EM_ABERTO'
			ElseIf !Empty(TMPSE1->E1_BAIXA) .AND. TMPSE1->E1_SALDO==0
				cStatusNFSe := 'QUITADO'
			Else 
				cStatusNFSe := 'PARCIAL'
			EndIf 

			cStatusSVA := ''
			If TMPSE1->E1_PREFIXO =='RSP'
				If Empty(cBaixaSVA) 
					cStatusSVA := 'EM_ABERTO'
				ElseIf !Empty(cBaixaSVA) .AND. nSaldoSva == 0 
					cStatusSVA := 'QUITADO'
				Else
					cStatusSVA := 'PARCIAL'
				EndIf 
			EndIf 

			cFormaRec := AllTrim(TMPSE1->E1_ZENFMRC) // 1- BOLETO 2- CREDIT_CARD 5- DEPOSIT
			Do Case 
				Case cFormaRec == '1'
					cFormaRec := "BOLETO"
				Case cFormaRec == '2'
					cFormaRec := "CREDIT-CARD"
				Case cFormaRec == '5'
					cFormaRec := "DEPOSIT"
			EndCase

			cEmisRef   := SubStr(TMPSE1->E1_EMISSAO,0,4) + '-' + SubStr(TMPSE1->E1_EMISSAO,5,2) + '-' + SubStr(TMPSE1->E1_EMISSAO,7,2)
			cVencRef   := SubStr(TMPSE1->E1_VENCREA,0,4) + '-' + SubStr(TMPSE1->E1_VENCREA,5,2) + '-' + SubStr(TMPSE1->E1_VENCREA,7,2)
			
			If !Empty(TMPSE1->E1_LINKBOL) .AND. (StoD(TMPSE1->E1_EMISSAO) >= StoD('20210401'))
				cBoleto := SubStr(AllTrim(TMPSE1->E1_LINKBOL),0,At('.pdf',AllTrim(TMPSE1->E1_LINKBOL))-1) + '_portal.pdf'
			Else 
				cBoleto := AllTrim(TMPSE1->E1_LINKBOL)
			EndIf 

			cXml       := AllTrim(TMPSE1->E1_LINKXML)
			
			If !Empty(TMPSE1->E1_LINKNOT) .AND. (StoD(TMPSE1->E1_EMISSAO) >= StoD('20210401'))
				cNota := SubStr(AllTrim(TMPSE1->E1_LINKNOT),0,At('.pdf',AllTrim(TMPSE1->E1_LINKNOT))-1) + '_portal.pdf'
			Else 
				cNota := AllTrim(TMPSE1->E1_LINKNOT)
			EndIf 

			cJuros     := AllTrim(Str(TMPSE1->E1_JUROS+TMPSE1->E1_MULTA)) 
			cDesc      := AllTrim(Str(TMPSE1->E1_DESCONT)) 
			cValRSP    := StrTran(AllTrim(Str(TMPSE1->E1_VALOR)),',','.')

			If nI >= 1
				::SetResponse(',')
				cJson += ','
			EndIf 

			If lSalesforce
				::SetResponse('{')
				::SetResponse('"referenceMonth":"' + cMesRef + '",')
				::SetResponse('"referenceYear":"' + cAnoRef + '",')
				::SetResponse('"status":"' + cStatus + '",')
				::SetResponse('"protheusId":"' + cCliente + '",')
				::SetResponse('"value":"' + cValRef + '",')
				::SetResponse('"zenviaCode":"' + cContrato + '",')
				::SetResponse('"issuedAt":"' + cEmisRef + '",')
				::SetResponse('"dueAt":"' + cVencRef + '",')
				::SetResponse('"paymentDate":"' + cBaixaRef + '",')
				cJson += '{'
				cJson += '"referenceMonth":"' + cMesRef + '",'
				cJson += '"referenceYear":"' + cAnoRef + '",'
				cJson += '"status":"' + cStatus + '",'
				cJson += '"protheusId":"' + cCliente + '",'
				cJson += '"value":"' + cValRef + '",'
				cJson += '"zenviaCode":"' + cContrato + '",'
				cJson += '"issuedAt":"' + cEmisRef + '",'
				cJson += '"dueAt":"' + cVencRef + '",'
				cJson += '"paymentDate":"' + cBaixaRef + '",'

				::SetResponse('"documents":[')
				::SetResponse('{')
				::SetResponse('"type":"BOLETO",')
				::SetResponse('"url":"' + cBoleto + '"')
				::SetResponse('},')
				::SetResponse('{')
				::SetResponse('"type":"XML",')
				::SetResponse('"url":"' + cXml + '"')
				::SetResponse('},')
				::SetResponse('{')
				::SetResponse('"type":"INVOICE",')
				::SetResponse('"url":"' + cNota + '"')
				::SetResponse('}')
				::SetResponse(']')
				::SetResponse('}')
				cJson += '"documents":['
				cJson += '{'
				cJson += '"type":"BOLETO",'
				cJson += '"url":"' + cBoleto + '"'
				cJson += '},'
				cJson += '{'
				cJson += '"type":"XML",'
				cJson += '"url":"' + cXml + '"'
				cJson += '},'
				cJson += '{'
				cJson += '"type":"INVOICE",'
				cJson += '"url":"' + cNota + '"'
				cJson += '}'
				cJson += ']'
				cJson += '}'
			Else 
    			::SetResponse('{')
				cJson += '{'

    			::SetResponse('"referenceDate":"' + cDataRef + '",')
				::SetResponse('"dueDate":"' + cVencRef + '",')
				::SetResponse('"paymentMethod":"' + cFormaRec + '",')
				::SetResponse('"value":"' + cValRef + '",')
				::SetResponse('"interestValue":"' + cJuros + '",')
				::SetResponse('"discountValue":"' + cDesc + '",')
    			::SetResponse('"situation":"' + cStatus + '",')
				::SetResponse('"crmLegacyFatuId":' + cCrmLegacy + ',')
				cJson += '"referenceDate":"' + cDataRef +'",'
				cJson += '"dueDate":"' + cVencRef + '",'
				cJson += '"paymentMethod":"' + cFormaRec + '",'
				cJson += '"value":"' + cValRef + '",'
				cJson += '"interestValue":"' + cJuros + '",'
				cJson += '"discountValue":"' + cDesc + '",'
    			cJson += '"situation":"' + cStatus + '",'
				cJson += '"crmLegacyFatuId":' + cCrmLegacy + ','

				//Parte referente ao Bot
				cJson += '"documentos":{'
				cJson += '"invoice": "' + cBoleto + '",'
				cJson += '"bill": "' + cNota + '",'
				cJson += '"xml": "' + cXml + '",'
				cJson += '"invoiceSVA": "' + AllTrim(cSva) + '"},'
				::SetResponse('"documentos":{')
				::SetResponse('"invoice": "' + cBoleto + '",')
				::SetResponse('"bill": "' + cNota + '",')
				::SetResponse('"xml": "' + cXml + '",')
				::SetResponse('"invoiceSVA": "' + AllTrim(cSva) + '"},')

				::SetResponse('"documents":[{')
				::SetResponse('"url":"' + cNota + '",')
				::SetResponse('"type": "invoice"},')
				::SetResponse('{"url":"' + cBoleto + '",')
				::SetResponse('"type": "bill",')
				::SetResponse('"status": "' + cStatusNFSe + '",')
				::SetResponse('"value":"' + cValRSP + '"},')
				::SetResponse('{"url":"' + cXml + '",')
				::SetResponse('"type": "xml"},')
				::SetResponse('{"url":"' + alltrim(cSva) + '",')
				::SetResponse('"type": "invoiceSVA",')
				::SetResponse('"status": "' + cStatusSVA + '",')
				
				If nValSVA == 0
					::SetResponse('"value":""}]}')
				Else 
					::SetResponse('"value":"' + StrTran(AllTrim(Str(nValSVA)),',','.') + '"}]}')
				EndIf 

				cJson += '"documents":[{'
    			cJson += '"url":"' + cNota + '",'
				cJson += '"type": "invoice"},'
				cJson += '"{url":"' + cBoleto + '",'
    			cJson += '"type": "bill",'
				cJson += '"status": "' + cStatusNFSe + '",'
				cJson += '"valueRsp":"' + cValRSP + '"},'
    			cJson += '"{url":"' + cXml + '",'
				cJson += '"type": "xml"},'
				cJson += '"{url":"' + alltrim(cSva) + '",'
				cJson += '"type": "invoiceSVA",'
				cJson += '"status": "' + cStatusSVA + '",'
        		If nValSVA == 0
					cJson += '"valueSva":""}]}'
				Else
					cJson += '"valueSva":"' + StrTran(AllTrim(Str(nValSVA)),',','.') + '"}]}'
				EndIf 
			EndIf 
			TMPSE1->(dbskip())
			nI++
		EndDo 
		::SetResponse(']')
		cJson += ']'
		
		cMsgRes := "Faturas para o contrato " + cContrato
		U_ZENA010(cContrato,;	// Campos Chave
			"WSCONTRACT",;		// Rotina executada
			Date(),;			// Data da execucao
			Time(),;			// Hora da execucao
			cMsgRes,;			// Mensagem resumida
			"",;				// Mensagem detalhada
			"GET",;				// Tipo de operacao
			"1",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
			cJson)	 			// Estrutura Json enviada na requisicao
		HTTPSetStatus(200, "OK" )
	EndIf 
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Denis Rodrigues ³ Data ³   11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para listagem do Cadastro de clientes do Protheus   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Contrato ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

WSMETHOD GET CONTRATOCLIENTE WSRECEIVE subscriptionZenviaCode,protheuId WSSERVICE CONTRACTS					
	
	Local cValida   := ''             // Valida qual requisição está sendo feita
	Local cMsg      := ''             // Recebe mensagem de erro
	Local cContrato := ''             // Recebe o contrato para pesquisar
	Local cCliente  := ''             // Recebe o ProtheusId para buscar os contratos desse cliente
	Local cMsgRes   := ''             // Recebe a mensagem resumida do log
	Local cJson     := ''             // Recebe o json dos sucessos
	Local cA1Fil    := ''             // Recebe a filial da SA1 para buscar a SZ1
	Local cQuery    := ''             // Recebe a query dos contratos e pedidos
	Local cProduto  := ''             // Produto de um contrato
	Local cStatus   := ''             // Status ativo ou inativo de um contrato
	Local cBanco    := ''			  // Recebe o banco
	Local cConta    := ''			  // Recebe a conta 
	Local cAgencia  := ''			  // Recebe a agencia
	Local cAmbiente := GetEnvServer() // Recebe o environment do servidor
	Local cAliasT   := GetNextAlias() // Recebe o alias da query
	Local nX		:= 0 			  // Contador
	Local nY		:= 0 			  // Contador
	Local nMoeda    := 0			  // Recebe a moeda do contrato
	Local lOK		:= .T.        	  // Validações
	Local aMoedas := StrToKarr(SuperGetMV("MV_MOEDAZE", .F., 'BRL;USD;EUR;JPY;GBP'),';')
	
	RPCSetType(3)	
	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If Empty( ::subscriptionZenviaCode ) .AND. Empty( ::protheuId )
		// Grava o processamento em uma tabela de LOG |
		cMsg := "Informar subscriptionZenviaCode ou protheuId nos parametros."
		U_ZENA010("CONTRATOCLIENTE",;	// Campos Chave
			"CONTRACTC",;				// Rotina executada
			Date(),;					// Data da execucao
			Time(),;					// Hora da execucao
			cMsg,;						// Mensagem resumida
			cMsg,;						// Mensagem detalhada
			"GET",;						// Tipo de operacao
			"2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
			"")	 						// Estrutura Json enviada na requisicao

		cValida := 'ERRO'
	EndIf

	If !Empty( ::subscriptionZenviaCode )
		ConOut('SubscriptionZenviaCode Recebido')
		cContrato := AllTrim(::subscriptionZenviaCode)
		cValida := 'CONTRATO'
	EndIf 

	If !Empty( ::protheuId )
		ConOut('protheuId Recebido')
		cCliente := AllTrim(::protheuId)
		cValida := 'CLIENTE'
	EndIf 

	Do Case 
		Case cValida == 'ERRO'
			HTTPSetStatus(400, "ERRO" )		 
			::SetResponse('{"errorCode": "1","errorMessage": "Informar subscriptionZenviaCode ou protheuId nos parametros"}')
			SetRestFault( 1, "Informar subscriptionZenviaCode ou protheuId nos parametros", .T.,400 )
		Case cValida == 'CONTRATO'	
			ConOut( "[INFO][ZENVIA] [CONTRACTS GET RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cAmbiente + "]" )	

			DbSelectArea("SZ1")
			DbSetOrder(1)
			If dbseek(xFilial("SZ1") + cContrato )
				cCliente := AllTrim(SZ1->Z1_CLIENTE)
				If !Empty(SZ1->Z1_STATUS)
					cStatus := "ATIVO"
				Else 
					cStatus := "INATIVO"// verificar o que deve ser feito em caso vazio
				EndIf 
			EndIf 

			IIF( Select('T_PED') !=0, T_PED->(DbCLoseArea()  ), )
			cQuery := "SELECT C6_DESCRI FROM " + RetSQLName("SC6") + " C6 INNER JOIN " + RetSQLName("SC5") + " C5 "
			cQuery += "ON C5.C5_NUM = C6.C6_NUM WHERE C5.D_E_L_E_T_<>'*' AND C6.D_E_L_E_T_<>'*' AND "
			cQuery += "C6.C6_CLI = '"+cCliente+"' AND C5.C5_ZENCTRO = '"+cContrato+"'"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PED", .T., .T. )
			
			While T_PED->(!eof())
				cProduto := AllTrim(T_PED->C6_DESCRI)
				T_PED->( dbskip() )
			EndDo 

			If Empty(cProduto)
				cStatus := "INATIVO"
			Endif  

			T_PED->(dbCloseArea())

			cA1Fil := Space( TamSX3("A1_FILIAL")[01] )

			cQuery := " SELECT * "
			cQuery += " FROM "+RetSQLName("SZ1")
			cQuery += " WHERE Z1_CODIGO = '" + cContrato + "'"
			cQuery += "	AND D_E_L_E_T_<>'*'"
			cQuery += " ORDER BY Z1_CODIGO"
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

			If ( cAliasT )->( !EOF() )
				cJson := '['

				While ( cAliasT )->( !EOF() )
					If nX >= 1
						cJson += ','
					EndIf

					cJson += '{'
					cJson += '"subscriptionZenviaCode": "'+Alltrim(( cAliasT )->Z1_CODIGO) + '",'
					cJson += '"customerProtheusId": "'+Alltrim(( cAliasT )->Z1_CLIENTE) + '",'

					If Alltrim(( cAliasT )->Z1_FORMPAG)=="1"
						cJson += '"paymentMethodType": "BOLETO",'
					ElseIf Alltrim(( cAliasT )->Z1_FORMPAG)=="2"
						cJson += '"paymentMethodType": "CREDIT_CARD",'
					ElseIf Alltrim(( cAliasT )->Z1_FORMPAG)=="5"
						cJson += '"paymentMethodType": "DEPOSIT",'
					EndIf	

					If Alltrim(( cAliasT )->Z1_MODALID)=="1"
						cJson += '"planType": "POSTPAID",'
					ElseIf Alltrim(( cAliasT )->Z1_MODALID)=="2"
						cJson += '"planType": "PREPAID",'
					Endif

					If Alltrim(( cAliasT )->Z1_ZENIMP)=="S"
						cJson += '"integrateWithCrmLegacy": true,'
					ElseIf Alltrim(( cAliasT )->Z1_ZENIMP)=="N"
						cJson += '"integrateWithCrmLegacy": false,'
					EndIf

					cJson += '"product": "'+cProduto+'",'

					// Moeda do Contrato
					nMoeda := ( cAliasT )->Z1_MOEDA
					If nMoeda == 0
						nMoeda := 1
					EndIf 

					cJson += '"currency": "'+aMoedas[nMoeda]+'",'

					cBanco   := IIF(Empty(AllTrim(( cAliasT )->Z1_BANCO)),'033',AllTrim(( cAliasT )->Z1_BANCO))
					cAgencia := IIF(Empty(AllTrim(( cAliasT )->Z1_AGENCIA)),'0079',AllTrim(( cAliasT )->Z1_AGENCIA))
					cConta   := IIF(Empty(AllTrim(( cAliasT )->Z1_CONTA )),'29000505-9',AllTrim(( cAliasT )->Z1_CONTA ))

					cJson += '"bankAccount": { "bankCode": "' + cBanco + '",'
					cJson += '"branchNumber": "' + cAgencia + '",'
					cJson += '"number": "' + SubStr(cConta,0,At('-',cConta)-1) + '",'
					cJson += '"checkDigit": "' + SubStr(cConta,At('-',cConta)+1,1) + '" },'
					
					cJson += '"status": "'+cStatus+'"'
					cJson += '}'

					nX++
					( cAliasT )->( dbSkip() )
				EndDo 

				cJson += ']'
				::SetResponse(cJson)

				cMsgRes := "Dados do contrato " + cContrato
				U_ZENA010("subscriptionZenviaCode",;	// Campos Chave
					"WSCONTRACT",;						// Rotina executada
					Date(),;							// Data da execucao
					Time(),;							// Hora da execucao
					cMsgRes,;							// Mensagem resumida
					cJson,;								// Mensagem detalhada
					"GET",;								// Tipo de operacao
					"1",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
					"")	 								// Estrutura Json enviada na requisicao

				HTTPSetStatus(200, "OK" )
				( cAliasT )->( dbCloseArea() )
			Else

				::SetResponse('{"errorCode": "2","errorMessage": "Nenhum contrato a ser exibido."}')
				lOK := .F.
				SetRestFault( 2, "Nenhum contrato a ser exibido.", .T.,400 )
				cMsg := "Nao existem contratos para serem listados." + CRLF

				// Grava o processamento em uma tabela de LOG
				U_ZENA010("subscriptionZenviaCode",;	// Campos Chave
					"CONTRACTC",;						// Rotina executada
					Date(),;							// Data da execucao
					Time(),;							// Hora da execucao
					"Nenhum contrato a ser listado.",;	// Mensagem resumida
					cMsg,;								// Mensagem detalhada
					"GET",;								// Tipo de operacao
					"2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
					"")	 								// Estrutura Json enviada na requisicao					 
			EndIf

			ConOut( "[INFO][ZENVIA] [CONTRACTS GET RETORNADO] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + cAmbiente + "]" )

		Case cValida == 'CLIENTE'
			aRetorno := GetprotheuId(cCliente) // Faz a busca pelos contratos de um cliente (A1_COD)

			If Len(aRetorno) > 0
				::SetResponse('[')
				cJson := '['
				For nY := 1 to Len(aRetorno)
					If nY > 1
						::SetResponse(',')
						cJson += ','
					EndIf

					::SetResponse('{')
					::SetResponse('"contractID": "' + aRetorno[nY][1] + '",')
					::SetResponse('"product": "' + aRetorno[nY][2] + '",')
					::SetResponse('"status": "' + aRetorno[nY][3] + '"')
					::SetResponse('}')
					cJson += '{'
					cJson += '"contractID": "' + aRetorno[nY][1] + '",'
					cJson += '"product": "' + aRetorno[nY][2] + '",'
					cJson += '"status": "' + aRetorno[nY][3] + '"'
					cJson += '}'

				Next nY 
				::SetResponse(']')
				cJson += ']'
				
				cMsgRes := "Dados de contrato para o cliente " + cCliente
				U_ZENA010("protheusID",;	// Campos Chave
					"WSCONTRACT",;			// Rotina executada
					Date(),;				// Data da execucao
					Time(),;				// Hora da execucao
					cMsgRes,;				// Mensagem resumida
					cJson,;					// Mensagem detalhada
					"GET",;					// Tipo de operacao
					"1",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
					"")	 					// Estrutura Json enviada na requisicao

				HTTPSetStatus(200, "OK" )
			Else 
				::SetResponse('{')
				::SetResponse('"httpStatusCode": 404,')
				::SetResponse('"message": "No contracts were found for this zenviaCode"')
				::SetResponse('}')

				cMsgRes := "Nenhum contrato encontrado para esse protheusID"
				U_ZENA010("protheusID",;	// Campos Chave
					"WSCONTRACT",;			// Rotina executada
					Date(),;				// Data da execucao
					Time(),;				// Hora da execucao
					cMsgRes,;				// Mensagem resumida
					cMsgRes,;				// Mensagem detalhada
					"GET",;					// Tipo de operacao
					"2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
					"")	 					// Estrutura Json enviada na requisicao
			EndIf  
	EndCase
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Pietro Lopes ³ Data ³  11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Cadastro de Contratos  ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Contrato ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE CONTRACTS

	Local lOK   := .T.
	Local cBody := ::GetContent()
	Local cMsg  := ""
	Local cBanco := ''
	Local cConta := ''
	Local cAgencia := ''
	Local nInd  := 1
	Local nLockTime := 10
	Local nMoeda := 0
	Local aMoedas := StrToKarr(SuperGetMV("MV_MOEDAZE", .F., 'BRL;USD;EUR;JPY;GBP'),';')
	Local oJson
	
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.
			
	ConOut("EXECUTANDO POST CLIENTE")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	//Luciano S. de Souza - 25/01/2017 - 15:30
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		If FErase( "XX4010.DTC", NIL, .T. ) == -1
			QOut( "[INFO][ZENVIA] [CONTRACTS POST FERASE XX4] [FALHA] [" + str( ferror(), 4 ) + "]" )
		Else
			QOut( "[INFO][ZENVIA] [CONTRACTS POST FERASE XX4] [SUCESSO]" )
		Endif
		FErase( "XX4010.CDX", NIL, .T. )
		FErase( "xx4010.dtc", NIL, .T. )
		FErase( "xx4010.cdx", NIL, .T. )
		// FErase( "XX4_LSS.DTC", NIL, .T. )
		// QOut( "[INFO][ZENVIA] [CONTRACTS PUT FERASE XX4]" )
		
	Endif
	
	If FWJsonDeserialize(cBody,@oJson)
		// Validacao dos campos obrigatorios do cadastro de clientes
		If	Empty( oJson:subscriptionZenviaCode )	.Or.	Empty( oJson:customerProtheusId )		.Or. Empty( oJson:paymentMethodType )	.Or. ;
			Empty( oJson:planType ) 
			
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 11, "Campos obrigatorios nao preenchidos.", .T.,400 )	
			::SetResponse('{"errorCode": "1","errorMessage": "Campos obrigatorios nao preenchidos"}')

			// Grava o processamento em uma tabela de LOG
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
	        cMsg += "subscriptionZenviaCode" 		+ CRLF
	        cMsg += "customerProtheusId" 	+ CRLF
	        cMsg += "paymentMethodType" 		+ CRLF
	        cMsg += "planType" 	+ CRLF
			
			U_ZENA010( oJson:subscriptionZenviaCode,;	// Campos Chave
				"CONTRATOC",;							// Rotina executada
				Date(),;								// Data da execucao
				Time(),;								// Hora da execucao
				"Campos obrigatorios nao preenchidos",;	// Mensagem resumida
				cMsg,;									// Mensagem detalhada
				"POST",;								// Tipo de operacao
				"2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 								// Estrutura Json enviada na requisicao					 
		EndIf
		
		While nInd < nLockTime .and. !GlbLock() // Ativar o semaforo
        	ConOut('Instância aguardando, tentativa ' + AllTrim(str(nInd)))
        	sleep(500) // 500 milissegungos
        	nInd++
    	EndDo

		dbSelectArea("SZ1") // Verifica se o contrato existe no sistema  
		dbSetOrder(1) // Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
		If dbSeek( xFilial("SZ1") + PadR( oJson:subscriptionZenviaCode, TamSX3("Z1_CODIGO")[01] ) )
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 1, "Contrato ja cadastrado.", .T., 400 )	
			::SetResponse('{"errorCode": "1","errorMessage": "Contrato ja cadastrado."}')		

			// Grava o processamento em uma tabela de LOG
			cMsg := "Ja existe um registro com a chave informada (" + oJson:subscriptionZenviaCode + "). O POST foi cancelado."
			U_ZENA010(oJson:subscriptionZenviaCode,;	// Campos Chave
				"CONTRATOC",;							// Rotina executada
				Date(),;								// Data da execucao
				Time(),;								// Hora da execucao
				"Contrato ja consta no cadastro.",;		// Mensagem resumida
				cMsg,;									// Mensagem detalhada
				"POST",;								// Tipo de operacao
	 	 	 	"2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	cBody) 									// Estrutura Json enviada na requisicao					 
		EndIf

		dbSelectArea("SA1") // Valida se existe o cliente e loja 
		dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( xFilial("SA1") + oJson:customerProtheusId + PadR( "01", TamSX3("Z1_LOJA")[01] ) )
		
			cMsg := "O cliente informado nao foi encontrado no sistema."
			U_ZENA010(oJson:customerProtheusId,;	// Campos Chave
				"CONTRATOC",;						// Rotina executada
				Date(),;							// Data da execucao
				Time(),;							// Hora da execucao
				"Contrato nao encontrado",;			// Mensagem resumida
				cMsg,;								// Mensagem detalhada
				"POST",;							// Tipo de operacao
	 	 	 	"2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	cBody) 								// Estrutura Json enviada na requisicao					 

			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 2, "O cliente informado nao foi encontrado no sistema.", .T., 400 )
			::SetResponse('{"errorCode": "1","errorMessage": "O cliente informado nao foi encontrado no sistema."}')
		EndIf
		
		// Valida plano
		If !Alltrim(oJson:planType)=="POSTPAID" .AND. !Alltrim(oJson:planType)=="PREPAID"
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 3, "Plano invalido.", .T., 400 )
			::SetResponse('{"errorCode": "1","errorMessage": "Plano invalido."}')
		EndIf	
		
		// Valida pagamento
		If !Alltrim(oJson:paymentMethodType)=="BOLETO" .AND. !Alltrim(oJson:paymentMethodType)=="CREDIT_CARD" .AND. !Alltrim(oJson:paymentMethodType)=="DEPOSIT"
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 4, "Pagamento invalido.", .T., 400 )
			::SetResponse('{"errorCode": "1","errorMessage": "Pagamento invalido."}')
		EndIf

		//Valida moeda
		nMoeda := aScan(aMoedas,AllTrim(oJson:currency))
		If nMoeda == 0 
			nMoeda := 1
		EndIf 

		// Recebe os dados bancários
		If valtype(oJson:bankAccount) <> 'U'
			cBanco   := AllTrim(oJson:bankAccount:bankCode)
			cConta   := AllTrim(oJson:bankAccount:number) + '-' + AllTrim(Str(oJson:bankAccount:checkDigit))
			cAgencia := AllTrim(oJson:bankAccount:branchNumber)
		EndIf 
												
		If lOK // Se todas as validacoes acima estiverem OK
			GlbUnlock() // Liberar o semaforo
			dbSelectArea("SZ1")
			RecLock( "SZ1",.T. )
				SZ1->Z1_FILIAL 	:= xFilial("SZ1")
				SZ1->Z1_CODIGO 	:= oJson:subscriptionZenviaCode
				SZ1->Z1_CLIENTE	:= oJson:customerProtheusId
				SZ1->Z1_LOJA	:= PadR( "01", TamSX3("Z1_LOJA")[01] )
				SZ1->Z1_ZENIMP 	:= "N"
				SZ1->Z1_BANCO   := IIF(Empty(cBanco),'001',cBanco)
				SZ1->Z1_AGENCIA := IIF(Empty(cAgencia),'4121',cAgencia)
				SZ1->Z1_CONTA   := IIF(Empty(cConta),'5269-8',cConta)
				SZ1->Z1_PEDCOMR	:= "2"
				SZ1->Z1_AUTORIZ	:= "2"
				SZ1->Z1_SVA     := oJson:sva
				SZ1->Z1_SMTP_PP := IIF(Upper(AllTrim(oJson:protocol)) == 'SMTP' .OR. Upper(AllTrim(oJson:protocol)) == 'SMPP' , Upper(AllTrim(oJson:protocol)),'N' )
				SZ1->Z1_MOEDA   := nMoeda

				If Alltrim(oJson:planType)=="POSTPAID"
					SZ1->Z1_MODALID	:= "1"	
				ElseIf Alltrim(oJson:planType)=="PREPAID"
					SZ1->Z1_MODALID	:= "2"	
				EndIf

				If Alltrim(oJson:paymentMethodType)=="BOLETO"
					SZ1->Z1_FORMPAG	:= "1"	
				ElseIf Alltrim(oJson:paymentMethodType)=="CREDIT_CARD"
					SZ1->Z1_FORMPAG	:= "2"	
				ElseIf Alltrim(oJson:paymentMethodType)=="DEPOSIT"
					SZ1->Z1_FORMPAG	:= "5"		
				EndIf				
			Msunlock()
			
            // Envia para a função que trata o complemento do cadastro de cliente conforme contrato
			If Alltrim(oJson:planType) == "PREPAID"
  			   GRAVA_CONTRACT_PRE(oJson:customerProtheusId, PadR( "01", TamSX3("Z1_LOJA")[01] ))
            Endif

			// Grava o processamento em uma tabela de LOG 
	 		cMsg := "Contrato incluido com sucesso."
			U_ZENA010(oJson:subscriptionZenviaCode,;	// Campos Chave
				"CONTRATOC",;							// Rotina executada
				Date(),;	  							// Data da execucao
				Time(),;								// Hora da execucao
				cMsg,;									// Mensagem resumida
				cMsg,; 									// Mensagem detalhada
				"POST",;								// Tipo de operacao
	 	 	 	"1",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	cBody) 									// Estrutura Json enviada na requisicao	
	 	 		 	 	 					 
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Contrato incluido com sucesso.",')
			::SetResponse('"protheusId": ' + CHR(34) + oJson:subscriptionZenviaCode + CHR(34) )
			::SetResponse('}')					 								 		
		EndIf
	Else
		GlbUnlock() // Liberar o semaforo
		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		
		// Grava o processamento em uma tabela de LOG 
		U_ZENA010("",;												// Campos Chave
				 "CONTRATOC",;										// Rotina executada
				 Date(),;											// Data da execucao
				 Time(),;											// Hora da execucao
				 "Nao foi possivel processar a estrutura Json",;	// Mensagem resumida
				 cMsg,; 											// Mensagem detalhada
				 "POST",;											// Tipo de operacao
 	 	 	 	 "2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 	 	 cBody) 											// Estrutura Json enviada na requisicao				 
		
		HTTPSetStatus(400, "ERRO" )
		SetRestFault( 5, "Nao foi possivel processar a estrutura Json.", .T., 400 )		
		::SetResponse('{"errorCode": "1","errorMessage": "Nao foi possivel processar a estrutura Json."}')
	EndIf
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro de Contratos ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Contrato ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE CONTRACTS

	Local lOK   := .T.
	Local cBody := ::GetContent()
	Local cMsg  := ""
	Local cCliente := ''
	Local cBanco   := ''
	Local cAgencia := ''
	Local cConta   := ''
	Local nInd  := 1
	Local nLockTime := 10
	Local oJson

	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT CLIENTE")
	ConOut( cBody )
	::SetContentType("application/json") // define o tipo de retorno do método
	
	//Luciano S. de Souza - 25/01/2017 - 15:30
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )
		FErase( "XX4010.DTC" )
		FErase( "XX4010.CDX" )
		QOut( "[INFO][ZENVIA] [CONTRACTS PUT FERASE XX4]" )
	Endif
	
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto ADVPL
		// Validacao dos campos obrigatorios do cadastro de clientes
		If	Empty( oJson:subscriptionZenviaCode )	.Or. Empty( oJson:paymentMethodType )	.Or. ;
			Empty( oJson:planType )
			
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 11, "Campos obrigatorios nao preenchidos.", .T., 400 )

			// Grava o processamento em uma tabela de LOG 
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
	        cMsg += "subscriptionZenviaCode" 		+ CRLF
	        cMsg += "paymentMethodType" 		+ CRLF
	        cMsg += "planType" 	+ CRLF
			
			U_ZENA010( oJson:subscriptionZenviaCode,;	// Campos Chave
				"CONTRATOC",;							// Rotina executada
				Date(),;								// Data da execucao
				Time(),;								// Hora da execucao
				"Campos obrigatorios nao preenchidos",;	// Mensagem resumida
				cMsg,;									// Mensagem detalhada
				"PUT",;								// Tipo de operacao
				"2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
				cBody)	 								// Estrutura Json enviada na requisicao					 
		
		EndIf
	
		While nInd < nLockTime .and. !GlbLock() // Ativar o semaforo
        	ConOut('Instância aguardando, tentativa ' + AllTrim(str(nInd)))
        	sleep(500) // 500 milissegungos
        	nInd++
    	EndDo

		dbSelectArea("SZ1") // Verifica se o contrato existe no sistema 
		dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
		If !dbSeek( xFilial("SZ1") + PadR( oJson:subscriptionZenviaCode, TamSX3("Z1_CODIGO")[01] ) )
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 1, "Contrato nao cadastrado.", .T., 400 )			

			// Grava o processamento em uma tabela de LOG 
			cMsg := "Nao existe um registro com a chave informada (" + oJson:subscriptionZenviaCode + "). O POST foi cancelado."
			U_ZENA010(oJson:subscriptionZenviaCode,;	// Campos Chave
				"CONTRATOC",;							// Rotina executada
				Date(),;								// Data da execucao
				Time(),;								// Hora da execucao
				"Contrato ja consta no cadastro.",;		// Mensagem resumida
				cMsg,;									// Mensagem detalhada
				"PUT",;								// Tipo de operacao
	 	 	 	"2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	cBody) 									// Estrutura Json enviada na requisicao					 
		EndIf

		//Valida plano
		If !Alltrim(oJson:planType)=="POSTPAID" .AND. !Alltrim(oJson:planType)=="PREPAID"
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 3, "Plano invalido.", .T., 400 )
		EndIf	
		
		//Valida pagamento
		If !Alltrim(oJson:paymentMethodType)=="BOLETO" .AND. !Alltrim(oJson:paymentMethodType)=="CREDIT_CARD" .AND. !Alltrim(oJson:paymentMethodType)=="DEPOSIT"
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 4, "Pagamento invalido.", .T., 400 )
		EndIf
		
		If valtype(oJson:integrateWithCrmLegacy)!="L"
			lOK := .F.
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 5, "integrateWithCrmLegacy deve ser uma variavel logica.", .T., 400 )
		EndIf	

		// Recebe os dados bancários
		If valtype(oJson:bankAccount) <> 'U'
			cBanco   := AllTrim(oJson:bankAccount:bankCode)
			cConta   := AllTrim(oJson:bankAccount:number) + '-' + AllTrim(Str(oJson:bankAccount:checkDigit))
			cAgencia := AllTrim(oJson:bankAccount:branchNumber)
		EndIf 
			 		
		If lOK
			GlbUnlock() // Liberar o semaforo
			dbSelectArea("SZ1")
			dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
			If dbSeek( xFilial("SZ1") + PadR( oJson:subscriptionZenviaCode, TamSX3("Z1_CODIGO")[01] ) )	
				cCliente := SZ1->Z1_CLIENTE
				dbSelectArea("SZ1")
				RecLock( "SZ1",.F. )
					SZ1->Z1_CODIGO	:= Alltrim(oJson:subscriptionZenviaCode)
					SZ1->Z1_PEDCOMR	:= "2"
					SZ1->Z1_AUTORIZ	:= "2"
					SZ1->Z1_BANCO   := IIF(Empty(cBanco),'001',cBanco)
					SZ1->Z1_AGENCIA := IIF(Empty(cAgencia),'4121',cAgencia)
					SZ1->Z1_CONTA   := IIF(Empty(cConta),'5269-8',cConta)
					SZ1->Z1_PEDCOMR	:= "2"
					SZ1->Z1_AUTORIZ	:= "2"
					SZ1->Z1_SVA     := oJson:sva
					SZ1->Z1_SMTP_PP := IIF(Upper(AllTrim(oJson:protocol)) == 'SMTP' .OR. Upper(AllTrim(oJson:protocol)) == 'SMPP' , Upper(AllTrim(oJson:protocol)),'N' )

					If oJson:integrateWithCrmLegacy
						SZ1->Z1_ZENIMP 	:= "S"
					Else
						SZ1->Z1_ZENIMP 	:= "N"
					EndIf

					If Alltrim(oJson:planType)=="POSTPAID"
						SZ1->Z1_MODALID	:= "1"	
					ElseIf Alltrim(oJson:planType)=="PREPAID"
						SZ1->Z1_MODALID	:= "2"	
					EndIf		

					If Alltrim(oJson:paymentMethodType)=="BOLETO"
						SZ1->Z1_FORMPAG	:= "1"	
					ElseIf Alltrim(oJson:paymentMethodType)=="CREDIT_CARD"
						SZ1->Z1_FORMPAG	:= "2"	
					ElseIf Alltrim(oJson:paymentMethodType)=="DEPOSIT"
						SZ1->Z1_FORMPAG	:= "5"		
					EndIf									
				Msunlock()
				SZ1->(dbCloseArea())
			EndIf

            // Envia para a função que trata o complemento do cadastro de cliente conforme contrato
			If Alltrim(oJson:planType) == "PREPAID"
			   GRAVA_CONTRACT_PRE(cCliente, PadR( "01", TamSX3("Z1_LOJA")[01] ))
            Endif

			// Grava o processamento em uma tabela de LOG 
	 		cMsg := "Contrato alterado com sucesso."
			U_ZENA010(oJson:subscriptionZenviaCode,;	// Campos Chave
				"CONTRATOC",;							// Rotina executada
				Date(),;	  							// Data da execucao
				Time(),;								// Hora da execucao
				cMsg,;									// Mensagem resumida
				cMsg,; 									// Mensagem detalhada
				"PUT",;								// Tipo de operacao
	 	 	 	"1",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
	 	 	 	cBody) 									// Estrutura Json enviada na requisicao	
	 	 	
			HTTPSetStatus(201, "Incluido" ) 	 	 					 
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Contrato alterado com sucesso.",')
			::SetResponse('"protheusId": ' + CHR(34) + oJson:subscriptionZenviaCode + CHR(34) )
			::SetResponse('}')					 							 		
		EndIf
	Else
		GlbUnlock() // Liberar o semaforo
		lOK := .F.
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		
		// Grava o processamento em uma tabela de LOG 
		U_ZENA010("",;										// Campos Chave
			"CONTRATOC",;									// Rotina executada
			Date(),;										// Data da execucao
			Time(),;										// Hora da execucao
			"Nao foi possivel processar a estrutura Json",;	// Mensagem resumida
			cMsg,; 											// Mensagem detalhada
			"PUT",;											// Tipo de operacao
 	 	 	"2",;											// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 	cBody) 											// Estrutura Json enviada na requisicao				 
		
		HTTPSetStatus(400, "ERRO" )
		SetRestFault( 5, "Nao foi possivel processar a estrutura Json.", .T., 400 )		
	EndIf
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades no Cadastro de Contratos ³±±
±±³          ³ do Protheus                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Contrato ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSMETHOD DELETE WSRECEIVE A1_FILIAL,A1_COD,A1_LOJA WSSERVICE CONTRACTS

	Local lOK		:= .T.
	Local cMsg		:= ''
	Local cQuery    := ''
	
	ConOut("EXECUTANDO DELETE CONTRACTS")
	ConOUt( ::CONTRACT )

	::SetContentType("application/json") // define o tipo de retorno do método

	If Empty( ::CONTRACT ) // Verifica se foi informado os parametros no link 
		lOK := .F.

 		// Grava o processamento em uma tabela de LOG 
 		cMsg := "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros:"
 		cMsg += "CONTRATO"
		U_ZENA010( "",;										// Campos Chave
				  "CONTRATOC",;								// Rotina executada
				  Date(),;									// Data da execucao
				  Time(),;									// Hora da execucao
				  "Parametros necessarios nao informados",;	// Mensagem resumida
				  cMsg,;									// Mensagem detalhada
				  "DELETE",;								// Tipo de operacao
		 	 	  "2",;				                      	// Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	  	  "")	 			                      	// Estrutura Json enviada na requisicao				  
		HTTPSetStatus(400, "ERRO" )
		SetRestFault( 1, "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros: CONTRATO" )				
	Else
	
		//+-------------------------------+
		//| Verifica se existe o Contrato |
		//+-------------------------------+	
		IIF( Select('T_SZ1') !=0, T_SZ1->(DbCLoseArea()  ), )
		cQuery := "SELECT * FROM " + RetSQLName("SZ1") + " WHERE D_E_L_E_T_ = ' ' AND Z1_CODIGO = '"+AllTrim(::CONTRACT)+"'"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SZ1", .T., .T. )
		
		If T_SZ1->(!eof())
			dbSelectArea("SZ1")
			dbSetOrder(1)//Z1_FILIAL+Z1_CODIGO+Z1_CLIENTE+Z1_LOJA
			If dbSeek( xFilial("SZ1") + T_SZ1->Z1_CODIGO )
				RecLock("SZ1",.F.)
      				SZ1->( DbDelete() )
      			MsUnLock()
			EndIf 
			HTTPSetStatus(200, "OK" )
		Else 
			lOK := .F.		
			HTTPSetStatus(400, "ERRO" )
			SetRestFault( 2, "Contrato nao encontrado ou deletado." )

		 	//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
			cMsg := "Nao foi possivel localizar um cliente com a chave " + ::CONTRACT + " a exclusao nao foi realizada."
			 					
			U_ZENA010( ::CONTRACT,;	// Campos Chave
				 	  "CONTRATOC",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  "Contrato nao encontrado",;		// Mensagem resumida
					  cMsg,;							// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
			 	 	  "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	  	  "")	 						// Estrutura Json enviada na requisicao					  		
		EndIf				
	EndIf		
Return( lOK )

													
Static Function ZENMS() 
Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 

Static Function GetprotheuId(cCliente) // Busca o protheuId

	Local aDados := {}
	Local cProd  := ''
	Local i      := 0
	
	PRIVATE aRetorno := {}

	DbSelectArea("SZ1")
	DbSetOrder(2) // cliente+loja
	If dbseek(xFilial("SZ1") + cCliente )
		While (SZ1->(!eof())) .AND. AllTrim(SZ1->Z1_CLIENTE) ==  AllTrim(cCliente)
			aadd(aDados,{AllTrim(SZ1->Z1_CODIGO),IIF(!Empty(SZ1->Z1_STATUS),"ATIVO","INATIVO")})
			SZ1->( dbskip() )
		EndDo
	EndIf 

	For i := 1 to Len(aDados)
		IIF( Select('T_PED') !=0, T_PED->(DbCLoseArea()  ), )
		cQuery := "SELECT C6_DESCRI FROM " + RetSQLName("SC6") + " C6 INNER JOIN " + RetSQLName("SC5") + " C5 "
		cQuery += "ON C5.C5_NUM = C6.C6_NUM WHERE C5.D_E_L_E_T_<>'*' AND C6.D_E_L_E_T_<>'*' AND "
		cQuery += "C6.C6_CLI = '"+cCliente+"' AND C5.C5_ZENCTRO = '"+aDados[i][1]+"' GROUP BY C6_DESCRI"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PED", .T., .T. )

		cProd := ''
		While T_PED->(!eof())
			cProd := AllTrim(T_PED->C6_DESCRI)
			aadd(aRetorno,{aDados[i][1],cProd,aDados[i][2]})
			T_PED->( dbskip() )
		EndDo 
		
		If Empty(cProd)
			aadd(aRetorno,{aDados[i][1],'','INATIVO'}) // Validar como retornar caso não tenha sido faturado o cliente ainda
		EndIf 
	Next i 
Return ( aRetorno )

Static function GetComp(cChave)
Local aArea :=GetArea()
Local cComp := ' '
	SE1->(DbSetOrder(1))
	FI7->(DbSetOrder(2))

	if SE1->(DbSeek(cChave))
	if  EMPTY(SE1->E1_TIPOLIQ) .and. !EMPTY(SE1->E1_NUMLIQ)
		if fI7->(DbSeek(cChave))
			IIF( Select('TMPC5')  !=0, TMPC5->(DbCLoseArea()  ), )
			cQuery :="SELECT * FROM SC5010 WHERE C5_NOTA ='"+FI7->FI7_NUMORI+"' and C5_SERIE ='"+FI7->FI7_PRFORI+"' and D_E_L_E_T_= ' '"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC5", .T., .T. )

			if ! TMPC5->(eof())
				cComp := TMPC5->C5_ZENDTCM
				TMPC5->(DbCloseArea())
			endif 

		else 
			conout('não foi possivel encontrar titulo original da Liquidação  ')
		endif 
	Else 
		IIF( Select('TMPC5')  !=0, TMPC5->(DbCLoseArea()  ), )
		cQuery :="SELECT * FROM SC5010 WHERE C5_NOTA ='"+SE1->E1_NUM+"' and C5_SERIE ='"+SE1->E1_PREFIXO+"' and D_E_L_E_T_= ' '"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC5", .T., .T. )

			if ! TMPC5->(eof())
				cComp := TMPC5->C5_ZENDTCM
				TMPC5->(DbCloseArea())
			endif 
	Endif  	
	endif 
RestArea(aArea)	
return cComp 

static function VALRSP(_cPrefixo , _cNum ,cSva , nSaldoSva, cBaixaSVA)
Local nVal:= 0
	
	IIF( Select('TMPC51')  !=0, TMPC51->(DbCLoseArea()  ), )
	cQuery :="SELECT * FROM SC5010 WHERE C5_NOTA ='"+_cNum+"' and C5_SERIE ='"+_cPrefixo+"' and D_E_L_E_T_= ' ' and C5_PREFPED ='"+_cPrefixo+"'"
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC51", .T., .T. )
	IF !TMPC51->(EOF()) .and. !empty (TMPC51->C5_AMARRA)
		IIF( Select('TMPC52')  !=0, TMPC52->(DbCLoseArea()  ), )
		cQuery :="SELECT * FROM SC5010 WHERE C5_AMARRA ='"+TMPC51->C5_AMARRA+"'  and D_E_L_E_T_= ' ' and C5_PREFPED ='SVA'"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC52", .T., .T. )
			if !TMPC52->(eof())
				IIF( Select('TMPSE11')  !=0, TMPSE11->(DbCLoseArea()  ), )
				cQuery := " SELECT * FROM SE1010 WHERE E1_NUM ='"+TMPC52->C5_NOTA+"' " 
				cQuery += " AND E1_PREFIXO ='"+TMPC52->C5_SERIE+"' AND D_E_L_E_T_=' ' "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSE11", .T., .T. )
				IF !TMPSE11->(EOF())
					If !Empty(TMPSE11->E1_LINKFAT) .AND. (StoD(TMPSE11->E1_EMISSAO) >= StoD('20210401'))
						cSva := SubStr(AllTrim(TMPSE11->E1_LINKFAT),0,At('.pdf',AllTrim(TMPSE1->E1_LINKFAT))-1) + '_portal.pdf'
					Else 
						cSva := AllTrim(TMPSE11->E1_LINKFAT)
					EndIf 
					
					nVal 	  := TMPSE11->E1_VALOR
					nSaldoSva := TMPSE11->E1_SALDO
					cBaixaSVA := TMPSE11->E1_BAIXA
					TMPSE11->(DbCloseArea())
				ENDIF 
			TMPC52->(DbCloseArea())
			endif 
		TMPC51->(DbCloseArea())
	ENDIF 

return nVal 


static function VALSVA(_cPrefixo , _cNum , nValor)
Local nVal:= 0	
	IIF( Select('TMPC51')  !=0, TMPC51->(DbCLoseArea()  ), )
	IIF( Select('TMPC52')  !=0, TMPC52->(DbCLoseArea()  ), )
	cQuery :="SELECT * FROM SC5010 WHERE C5_NOTA ='"+_cNum+"' and C5_SERIE ='"+_cPrefixo+"' and D_E_L_E_T_= ' ' and C5_PREFPED ='"+_cPrefixo+"'"
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC51", .T., .T. )
	IF !TMPC51->(EOF()) .and. !empty (TMPC51->C5_AMARRA)

		cQuery :="SELECT * FROM SC5010 WHERE C5_AMARRA ='"+TMPC51->C5_AMARRA+"'  and D_E_L_E_T_= ' ' and C5_PREFPED ='RSP'"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC52", .T., .T. )
			if !TMPC52->(eof())
				nVal := 0
				TMPC52->(DbCloseArea())
			Else 
				nVal := nValor
			endif  
		TMPC51->(DbCloseArea())
	ENDIF 
return nVal 

Static function GetCrmCode(cChave)

Local aArea :=GetArea()
Local cComp := '0'
	SE1->(DbSetOrder(1))
	FI7->(DbSetOrder(2))

	if SE1->(DbSeek(cChave))
	if  EMPTY(SE1->E1_TIPOLIQ) .and. !EMPTY(SE1->E1_NUMLIQ)
		if fI7->(DbSeek(cChave))
			IIF( Select('TMPC5')  !=0, TMPC5->(DbCLoseArea()  ), )
			cQuery :="SELECT * FROM SC5010 WHERE C5_NOTA ='"+FI7->FI7_NUMORI+"' and C5_SERIE ='"+FI7->FI7_PRFORI+"' and D_E_L_E_T_= ' '"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC5", .T., .T. )

			if ! TMPC5->(eof())
				cComp := AllTrim(Str(TMPC5->C5_ZENCHVU))
				TMPC5->(DbCloseArea())
			endif 

		else 
			conout('não foi possivel encontrar titulo original da Liquidação  ')
		endif 
	Else 
		IIF( Select('TMPC5')  !=0, TMPC5->(DbCLoseArea()  ), )
		cQuery :="SELECT * FROM SC5010 WHERE C5_NOTA ='"+SE1->E1_NUM+"' and C5_SERIE ='"+SE1->E1_PREFIXO+"' and D_E_L_E_T_= ' '"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPC5", .T., .T. )

			if ! TMPC5->(eof())
				cComp := AllTrim(Str(TMPC5->C5_ZENCHVU))
				TMPC5->(DbCloseArea())
			endif 
	Endif  	
	endif 
RestArea(aArea)	
return cComp 

// ------------------------------------------------------------------------------------------------- //
// Função que realiza a inclusão ou alteração dos dados do Cliente incluído (POST) ou Alterado (PUT) //
// referente ao tratamento de envio de PIX.                                                          //
// A Regra é:                                                                                        //
// Se pModalidade = 1, indica que é um contrato PÓS (AI0_RECPIX := 3 - Não Gera PIX)                 //
// Se pModalidade = 2, indica que é um contrato PRÉ (AI0_RECPIX := 1 - Gera PIX s/envio de Email)    //
// Se não existe o registro na tabela AI0 - Complemento do Cadastro de Cliente,o Inclui senão Altera //
// Parâmetros recebidos.: pCliente    -> Código do Cliente                                           //
//                        pLoja       -> Loja do Cliente                                             //
// ------------------------------------------------------------------------------------------------- //

Static Function GRAVA_CONTRACT_PRE(pCliente, pLoja)

   // Verifica existem dados de complemento para o Cliente na tabela AI0
   dBselectarea("AI0")
   dBsetorder(1)
   If dBseek(xFilial("AI0") + pCliente + pLoja)
	// Altera o registro quando encontra
	  RecLock( "AI0", .F. )
      AI0->AI0_RECPIX := "1" //  1 = Gera PIX sem envio de notificação via email
      Msunlock()

   Else
   // Inclui registro quando não encontra
	  RecLock( "AI0", .T. )   
      AI0->AI0_CODCLI := pCliente
      AI0->AI0_LOJA   := pLoja
      AI0->AI0_INTEG  := "2 "
      AI0->AI0_RECPIX := "1" // 1 = Gera PIX sem envio de notificação via email
	  Msunlock()
   
   Endif

Return(.T.)   
