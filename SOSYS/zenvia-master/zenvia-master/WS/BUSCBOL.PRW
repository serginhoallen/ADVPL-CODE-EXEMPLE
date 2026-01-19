#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: BUSCBOL.PRW                                                               ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 28/01/2020                                                           ##
// Objetivo..: Enviar link de boleto e NF de um contrato dentro do periodo de data. ##
// 																					##
// Recebe o contrato com data inicial e final.					 					##
// ###################################################################################

	WSRESTFUL BUSCABOL DESCRIPTION "API para envio de boletos."

	WSDATA CONTRACT  AS STRING
	WSDATA STARTDATE AS STRING
	WSDATA ENDDATE	 AS STRING    

	WSMETHOD GET DESCRIPTION "Envio do CONTRACT com datas de inicio e final."  WSSYNTAX "/contract=ZN-035465-004-17&startDate=20191001&endDate=20191005"

	END WSRESTFUL

	WSMETHOD GET WSRECEIVE CONTRACT, STARTDATE, ENDDATE, WSSERVICE BUSCABOL

	Local lOK       := .T.
	Local cQuery    := ""
	Local aBol := {}
	Local i := 0
	Local cJson := ""
	
	RPCSetType(3)	

	::SetContentType("application/json")	// define o tipo de retorno do método

	If ValType( ::CONTRACT ) == "U" .Or. Empty( ::CONTRACT )
		
		
		cMsg := "Necessario informar o parametro Contract" + CRLF
				
		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		
		U_ZENA010("",;												// Campos Chave
				"BUSCABOL",;										// Rotina executada
				Date(),;											// Data da execucao
				Time(),;											// Hora da execucao
				"Necessario informar o parametro Contract",;		// Mensagem resumida
				cMsg,;												// Mensagem detalhada
				"GET",;												// Tipo de operacao
 	 	 		"2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		"") 												// Estrutura Json enviada na requisicao	
 	 	
 	 	 
 	 	SetRestFault( 1, "Necessario informar no parametro Contract." )
 	 	lOK:=.F.

	ElseIf ValType( ::STARTDATE ) == "U" .Or. Empty( ::STARTDATE )
		cMsg := "Necessario informar o parametro StartDate" + CRLF

		//+-------------------------------------------+
		//| Grava o processamento em uma tabela de LOG|
		//+-------------------------------------------+
		U_ZENA010("",;												// Campos Chave
			"BUSCABOL",;											// Rotina executada
			Date(),;												// Data da execucao
			Time(),;												// Hora da execucao
			"Necessario informar o parametro StartDate",;			// Mensagem resumida
			cMsg,;													// Mensagem detalhada
			"GET",;													// Tipo de operacao
			"2",;													// Tipo de ocorrencia (1 = OK, 2 = Erro)
			"") 													// Estrutura Json enviada na requisicao	 

		SetRestFault( 1, "Necessario informar no parametro StartDate." )
		lOK:=.F.

	ElseIf ValType( ::ENDDATE ) == "U" .Or. Empty( ::ENDDATE )

		cMsg := "Necessario informar o parametro EndDate" + CRLF

		//+-------------------------------------------+
		//| Grava o processamento em uma tabela de LOG|
		//+-------------------------------------------+

		U_ZENA010("",;												// Campos Chave
			"BUSCABOL",;											// Rotina executada
			Date(),;												// Data da execucao
			Time(),;												// Hora da execucao
			"Necessario informar o parametro EndDate",;				// Mensagem resumida
			cMsg,;													// Mensagem detalhada
			"GET",;													// Tipo de operacao
			"2",;													// Tipo de ocorrencia (1 = OK, 2 = Erro)
			"") 													// Estrutura Json enviada na requisicao	

		SetRestFault( 1, "Necessario informar no parametro EndDate." )
		lOK:=.F. 		 

	Else	
	
		cContract := ::CONTRACT
		cDeData   := ::STARTDATE
		cAteData  := ::ENDDATE
		cDeData   := strtran(cDeData,"-","")
		cAteData  := strtran(cAteData,"-","")

		DbSelectArea("SE1")	
		DbSetOrder(1)
				 
		IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), )
			cQuery:= " SELECT * FROM SE1010 WHERE D_E_L_E_T_<>'*' AND E1_ZENCTRO='"+cContract+"' AND (E1_BAIXA='' OR E1_SALDO>0) "
			cQuery+= " AND E1_EMISSAO BETWEEN '"+cDeData+"' AND '"+cAteData+"' AND E1_LINKNOT<>'' AND E1_LINKBOL<>'' "
			cQuery+= "ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM"

		dbUseArea( .F., "TOPCONN", TcGenQry(,,cQuery), "TMPSE1", .T., .T. )
		
		While TMPSE1->(!eof())
			aadd(aBol,{"https://protheus-connector.zenvia.com/"+Substr(Alltrim(TMPSE1->E1_LINKBOL),AT( "w", TMPSE1->E1_LINKBOL ),999), "https://protheus-connector.zenvia.com/"+Substr(Alltrim(TMPSE1->E1_LINKNOT),AT( "w", TMPSE1->E1_LINKNOT ),999)})
			TMPSE1->(dbskip())
		EndDo 
			If len(aBol)<1
				cJson := '[]'
				::SetResponse(cJson)
			EndIf			
			If len(aBol)>0
				cJson := '['
					For i:=1 to len(aBol)
						cJson += '{'
						cJson += '"BOLETO" : "'+aBol[i][1]+'"'
						cJson += ',  "NOTA" : "'+aBol[i][2]+'"}'
						If i < len (aBol)
							cJson += ','
						endif
					Next
						cJson += ']'
						::SetResponse(cJson)
			EndIf
			
		Endif
Return lOK    

