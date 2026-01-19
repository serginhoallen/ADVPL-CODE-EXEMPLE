#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "topconn.ch"
#include "TOTVS.CH"  
 
/*------------------------------------------------------------------------------------------------------*
 | P.E.:  PaypalCC                                                                                      |
 | Desc:  Função que integra o pagamento via cartao de credito para o paypal                            |
 *------------------------------------------------------------------------------------------------------*/
 
User Function PaypalCC(cNum, cParcela, cPrefixo, cTipo,lPainel)
    Local lRet:= .T.
    Local aItem:= {}
    Local cCNPJ := ''
    Local nTotal,i:= 0
	Local cDescProd := ''
    Private aHeadOut := {}
	Private cUniJson := '' 
	Private oRest := FWRest():New("https://protheus-connector.zenvia.com") 
 	
 	dbSelectArea("SE1")
	dbSetOrder(1) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If dbSeek(xFilial("SE1")+cPrefixo+cNum+cParcela+cTipo) 	
	    If SE1->E1_ZENFMRC=="2"
		    cCNPJ:=SE1->E1_ZENCNPJ
			
			// Busca os ítens do pedido
			IIF( Select('TMPPED')  !=0, TMPPED->(DbCLoseArea()  ), ) 
			cQuery := " SELECT *  "
			cQuery += "   FROM "+RetSqlName("SC6")+" C6 "
			cQuery += "   WHERE C6.D_E_L_E_T_ != '*'   "
			cQuery += "   AND C6.C6_NUM = '"+SE1->E1_PEDIDO+"'  "
			cQuery += "   AND C6.C6_CLI = '"+SE1->E1_CLIENTE+"'  "
			cQuery += "   AND C6.C6_LOJA = '"+SE1->E1_LOJA+"'  "
			cQuery += "   AND C6.C6_NOTA = '"+SE1->E1_NUM+"'  "
			cQuery += "   AND C6.C6_SERIE = '"+SE1->E1_PREFIXO+"' "
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPPED", .T., .T. )
				
			nTotal:=0
			If TMPPED->(!eof())	
				While TMPPED->(!eof())
					nTotal+=TMPPED->C6_VALOR
					
					// Ajusta a descrição dos produ tos
					If TMPPED->C6_PRODUTO == '001748'
						cDescProd := 'Compra Online Zenvia - SVA'
					ElseIf TMPPED->C6_PRODUTO == '001750'
						cDescProd := 'Compra Online Zenvia - Licenciamento'
					Else 
						cDescProd := TMPPED->C6_DESCRI
					EndIf 
					
					aadd(aItem,{TMPPED->C6_ITEM, TMPPED->C6_VALOR, "1", cDescProd, cDescProd})
					TMPPED->(dbskip())
				EndDo
				
				// Monta o Json para solicitação de cobrança
			   	cUniJson := '{"totalCost" : "'+Alltrim(Transform(nTotal, "@R 999999999.99"))+'",'
				cUniJson += '"protheusId" : "'+AllTrim(SE1->E1_ZENCTRO)+'",'
			   	cUniJson += '"currency" : "BRL",'
			   	cUniJson += '"invoiceNumber" : "'+SE1->E1_PEDIDO+'",' 
			   	If len(Alltrim(cCNPJ))>11  
			   		cUniJson += '"customerCnpjCpf" : "'+Alltrim(Transform(cCNPJ, "@R 99.999.999/9999-99"))+'",'
			   	Else
			   		cUniJson += '"customerCnpjCpf" : "'+Alltrim(Transform(cCNPJ, "@R 999.999.999-99"))+'",'
			   	EndIf
			   	cUniJson += '"transactionDescription" : "Compra online Zenvia",'
			   	cUniJson += '"items": [' 
			   	
				   	For i:=1 to len(aItem)
			   			If i >= 2
			    			cUniJson += ','
						EndIf
				   		cUniJson += '{'
				   		cUniJson += '"sku" : "'+Alltrim(aItem[i][1])+'",' 
				   		cUniJson += '"price" : "'+Alltrim(Transform(aItem[i][2],"@R 999999999.99"))+'",' 
				   		cUniJson += '"quantity" : "'+Alltrim(aItem[i][3])+'",' 
				   		cUniJson += '"description" : "'+Alltrim(aItem[i][4])+'",' 
				   		cUniJson += '"name" : "'+Alltrim(aItem[i][5])+'"' 
				   		cUniJson += '}'
					Next   	 
			   	cUniJson += ']' 
			   	cUniJson += '}' 
			EndIf
			
			If cUniJson<>''	
				oRest:SetPath("/api/v1/charge/actions/execute-credit-card-charge") 
			 	oRest:SetPostParams(cUniJson) 
			  	aadd(aHeadOut,"Content-Type: application/json")
				aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
			      
			    If oRest:Post(aHeadOut) // Executa o Post
			      	conOut(oRest:GetResult())
					// Após o sucesso da requisição será recebido o retorno por um novo Post no WS_CreditCard
					If lPainel // Se está sendo executado pelo SmartClient
						MsgInfo('Solicitação de cobrança enviada com sucesso.')
					Else 
						ConOut('Solicitacao de cobranca enviada com sucesso.')  
					EndIf 

			      	//+-------------------------------------------+
					//| Grava o processamento em uma tabela de LOG|
					//+-------------------------------------------+
					U_ZENA010(SE1->E1_NUM,;      // Campos Chave
							 "PAYPAL CC",;       // Rotina executada
							 Date(),;			 // Data da execucao
							 Time(),;			 // Hora da execucao
							 oRest:GetResult(),; // Mensagem resumida
							 oRest:cResult,;     // Mensagem detalhada
							 "CC",;              // Tipo de operacao
							 "1",;				 // Tipo de ocorrencia (1 = OK, 2 = Erro)
					 		 cUniJson)			 // Estrutura Json enviada na requisicao
			    Else 
			      	conout(oRest:GetLastError()) 
					// Após o sucesso da requisição será recebido o retorno por um novo Post no WS_CreditCard
					If lPainel // Se está sendo executado pelo SmartClient
						Alert('Solicitação de cobrança retornou erro.' + oRest:GetLastError() + ' / ' + oRest:cResult)
					Else 
						ConOut('Solicitacao de cobranca retornou erro.' + oRest:GetLastError() + ' / ' + oRest:cResult)  
					EndIf 

			      	//+-------------------------------------------+
					//| Grava o processamento em uma tabela de LOG|
					//+-------------------------------------------+
					U_ZENA010(SE1->E1_NUM,;			// Campos Chave
							 "PAYPAL CC",;			// Rotina executada
							 Date(),;		        // Data da execucao
							 Time(),;		        // Hora da execucao
							 oRest:GetLastError(),;	// Mensagem resumida
							 oRest:cResult,;        // Mensagem detalhada
							 "CC",;					// Tipo de operacao
							 "2",;					// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 		 cUniJson)              // Estrutura Json enviada na requisicao
			    Endif  	 		        
			Else 
				If lPainel // Se está sendo executado pelo SmartClient
					Alert('Pedido não encontrado para montar cobrança.')
				Else 
					ConOut('Pedido nao encontrado para montar cobranca.')  
				EndIf 
			EndIf  
		Else 
			If lPainel // Se está sendo executado pelo SmartClient
				Alert('Forma de pagamento não é Cartão de Crédito. Verifique!')
			Else 
				ConOut('Forma de pagamento nao e Cartao de Credito. Verifique!')  
			EndIf 
	    EndIf
	EndIf    
Return lRet
