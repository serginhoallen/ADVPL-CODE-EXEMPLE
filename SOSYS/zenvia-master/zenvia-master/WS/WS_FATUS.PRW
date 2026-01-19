#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ SO_WSENVFT  ³ Autor ³ Pietro Lopes	  ³ Data ³ 22/01/2019 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico WebService para envio das faturas			      ³±±
±±³          ³ 					                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA - WS_FATUS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL FATCLI DESCRIPTION "API para envio de faturas por contrato."

	WSDATA CONTRATO	AS STRING     

	WSMETHOD GET DESCRIPTION "Envio das faturas por contrato."  WSSYNTAX "/fatcli?contrato=ZN-0012345-00"

END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Pietro Lopes ³	  Data ³   11/01/2018 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para envio das faturas						      ³±±
±±³          ³ 						                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String Json                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/           

WSMETHOD GET WSRECEIVE CONTRATO WSSERVICE FATCLI

	Local lOK			:= .T.
	//Local lParam		:= ( ::E1_TIPDOC == NIL )	
	//Local cAmbiente	:= GetEnvServer()
	Local cQuery  := ""
	Local cQuery2 := ""
	Local cQuery3 := ""
	Local cQuery4 := ""
	Local cContrato := ""
	Local cStatus	:= ""
	Local cMsg	:= ""
	Local cLiq := ""
	Local cRPS := ""
	Local cFat := ""
	Local cPrefix:=""
	Local cFilial:=""
	Local cParcela:=""
	Local nValor:=0
	Local dVencRea:=date()
	Local cMesRef:=""
	Local cBoleto:=""
	Local cNota:=""
	Local cXML:=""
	//Local aFat	:= {}
	
	RPCSetType(3)	
	
	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If ValType( ::CONTRATO ) == "U" .Or. Empty( ::CONTRATO )
	    cMsg := "Necessario informar o parametro contrato" + CRLF
				
		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		/*U_ZENA010("",;												// Campos Chave
				 "FATURA",;										// Rotina executada
				 Date(),;												// Data da execucao
				 Time(),;												// Hora da execucao
				 "Necessario informar o parametro de_data",;	// Mensagem resumida
				 cMsg,;												// Mensagem detalhada
				 "GET",;												// Tipo de operacao
 	 	 		 "2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		 "") 												// Estrutura Json enviada na requisicao	 
 	 	 	 */	 
 	 	 SetRestFault( 1, "Necessario informar no parametro contrato." )
 	 	 lOK:=.F.	
	 Else
		
		ConOut( "[INFOWS][FATCLI INICIO]")
		
		cContrato:=::CONTRATO  
		
		//DADOS SOLICITADOS POR THAFAREL
 	 	//- mesRef
		//- status
		//- email dos responsáveis financeiros
		//- numero da nota
		//- valor total
		//- nome das contas daquela fatura à vencer
		//----------
		//mandar forma de pagamento deste cliente, pois se for 1 ele vai o boleto, caso seja 5 vai sem o boleto
		
		//
 		
		IIF( Select('TMPSC5')  !=0, TMPSC5->(DbCLoseArea()  ), ) 
        /*
		cQuery:= " SELECT TOP 12 E1_VALOR, E1_ZENCTRO, E1_VENCREA, E1_NUM, E1_BAIXA, E1_FILIAL, E1_PARCELA, E1_PREFIXO, E1_SALDO, E1_NFELETR "
		cQuery+= " FROM SE1010 E1 INNER JOIN SZ1010 Z1 ON Z1.Z1_CODIGO = E1.E1_ZENCTRO "  
		cQuery+= " WHERE E1.D_E_L_E_T_ != '*' " 
		cQuery+= " AND Z1.D_E_L_E_T_ != '*' "  
		cQuery+= " AND E1.E1_PREFIXO  NOT IN ('CRM','MAN') "  
		cQuery+= " AND Z1.Z1_CODIGO = '"+UPPER(Alltrim(cContrato))+"' " 
		cQuery+= " AND E1.E1_FATPREF = '' "//RENEGOCIACOES NAO ENTRAM
		cQuery+= " AND Z1.Z1_CODIGO = E1.E1_ZENCTRO "
		cQuery+= " ORDER BY E1_VENCREA "//NEW QUERY*/
		/*
		cQuery:= " SELECT TOP 12 E1_VALOR, E1_ZENCTRO, E1_VENCREA, E1_NUM, E1_BAIXA, E1_FILIAL, E1_PARCELA, E1_PREFIXO, E1_SALDO, E1_NFELETR, E1_PEDIDO, "
		cQuery+= " E1_TIPOLIQ, E1_FATPREF, E1_FATURA, E1_FILIAL, E1_EMISSAO, E1_LINKBOL, E1_LINKNOT, E1_LINKXML "
		cQuery+= " FROM SE1010 E1 "  
		cQuery+= " WHERE E1.D_E_L_E_T_ != '*' "  
		cQuery+= " AND E1.E1_PREFIXO  NOT IN ('CRM','MAN','FAT') "  
		cQuery+= " AND E1.E1_ZENCTRO = '"+UPPER(Alltrim(cContrato))+"' " 
		//cQuery+= " AND E1.E1_FATPREF = '' "//RENEGOCIACOES NAO ENTRAM
		cQuery+= " ORDER BY E1_VENCREA DESC"
		*/
		
		cQuery:= " SELECT TOP 12 C5_ZENDTCM, C5_EMISSAO, C5_ZENCTRO, C5_ZENMODL, C5_ZENCHVU, C5_NUM FROM SC5010 WHERE " 
		cQuery+= " C5_ZENCTRO='"+UPPER(Alltrim(cContrato))+"' AND D_E_L_E_T_<>'*' ORDER BY C5_EMISSAO DESC "                             
		
		//E1_BAIXA e E1_TIPOLIQ
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSC5", .T., .T. )
		//TCQuery cQuery ALIAS "TMPSE1" NEW
		
		::SetResponse('[')
		nCont:=0

		While TMPSC5->(!EOF())
		    If Alltrim(TMPSC5->C5_ZENMODL)=='1'//POSPAGO 
				IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), )
				cQuery2:= " SELECT TOP 12 E1_VALOR, E1_ZENCTRO, E1_VENCREA, E1_NUM, E1_BAIXA, E1_FILIAL, E1_PARCELA, E1_PREFIXO, E1_SALDO, E1_NFELETR, E1_PEDIDO, "
				cQuery2+= " E1_TIPOLIQ, E1_FATPREF, E1_FATURA, E1_FILIAL, E1_EMISSAO, E1_LINKBOL, E1_LINKNOT, E1_LINKXML "
				cQuery2+= " FROM SE1010 E1 "  
				cQuery2+= " WHERE E1.D_E_L_E_T_ != '*' "  
				cQuery2+= " AND E1.E1_PREFIXO  NOT IN ('CRM','MAN','FAT') "  
				cQuery2+= " AND E1.E1_PEDIDO = '"+TMPSC5->C5_NUM+"' " 
				//cQuery+= " AND E1.E1_FATPREF = '' "//RENEGOCIACOES NAO ENTRAM
				//cQuery2+= " ORDER BY E1_VENCREA DESC"
				
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery2), "TMPSE1", .T., .T. )
				
				TCSetField("TMPSE1","E1_VENCREA","D",8,0)  
	   			TCSetField("TMPSE1","E1_EMISSAO","D",8,0) 
	   			
			ElseIf Alltrim(TMPSC5->C5_ZENMODL)=='2'//PREPAGO
				IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), )
				cQuery2:= " SELECT TOP 12 E1_VALOR, E1_ZENCTRO, E1_VENCREA, E1_NUM, E1_BAIXA, E1_FILIAL, E1_PARCELA, E1_PREFIXO, E1_SALDO, E1_NFELETR, E1_PEDIDO, "
				cQuery2+= " E1_TIPOLIQ, E1_FATPREF, E1_FATURA, E1_FILIAL, E1_EMISSAO, E1_LINKBOL, E1_LINKNOT, E1_LINKXML "
				cQuery2+= " FROM SE1010 E1 "  
				cQuery2+= " WHERE E1.D_E_L_E_T_ != '*' "  
				cQuery2+= " AND E1.E1_PREFIXO  NOT IN ('CRM','MAN','FAT') "  
				cQuery2+= " AND E1.E1_ZENCHVU = "+STR(TMPSC5->C5_ZENCHVU)+" " 
				//cQuery2+= " AND E1.E1_FATPREF = '' "//RENEGOCIACOES NAO ENTRAM
				//cQuery2+= " ORDER BY E1_VENCREA DESC"
				
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery2), "TMPSE1", .T., .T. )
				
				TCSetField("TMPSE1","E1_VENCREA","D",8,0)  
				TCSetField("TMPSE1","E1_EMISSAO","D",8,0)
			EndIf 
			       
			If TMPSE1->(!EOF())
				cLiq:= ""  
				cRPS:= ""
				cMesRef:= TMPSC5->C5_ZENDTCM
				cBoleto:= ""
				cNota:= ""
				cXML:= ""
				
				//PARA LIQUIDAÇÃO SERÁ TRATADO DESSA FORMA
				If !Empty(TMPSE1->E1_BAIXA) .AND. Alltrim(TMPSE1->E1_TIPOLIQ)=='LIQ'
					IIF( Select('LIQ')  !=0, LIQ->(DbCLoseArea()  ), )
					
					cQueryLiq:= " SELECT E5_DOCUMEN FROM SE5010 WHERE D_E_L_E_T_<>'*' AND E5_NUMERO='"+TMPSE1->E1_NUM+"'  "
					cQueryLiq+= " AND E5_PREFIXO='"+TMPSE1->E1_PREFIXO+"' AND E5_SITUACA<>'C' "
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQueryLiq), "LIQ", .T., .T. )
					
					If LIQ->(!EOF())
						cLiq:=Alltrim(LIQ->E5_DOCUMEN)
					EndIf
					
					//cLiq:=Posicione("SE5", 7, xFilial("SE5")+ TMPSE1->E1_PREFIXO + TMPSE1->E1_NUM, 'E5_DOCUMEN')
					cRPS:=Alltrim(TMPSE1->E1_NFELETR)
					cMesRef:=TMPSC5->C5_ZENDTCM
					
					IIF( Select('TMPLIQ')  !=0, TMPLIQ->(DbCLoseArea()  ), )
					
					cQuery3:= " SELECT E1_VALOR, E1_ZENCTRO, E1_VENCREA, E1_NUM, E1_BAIXA, E1_FILIAL, E1_PARCELA, E1_PREFIXO, E1_SALDO, "
					cQuery3+= " E1_NFELETR, E1_TIPOLIQ, E1_FILIAL, E1_LINKBOL, E1_LINKNOT, E1_LINKXML "
					cQuery3+= " FROM SE1010 E1 "  
					cQuery3+= " WHERE E1.D_E_L_E_T_ != '*' "   
					cQuery3+= " AND E1.E1_ZENCTRO = '"+UPPER(Alltrim(cContrato))+"' " 
					cQuery3+= " AND E1.E1_NUMLIQ = '"+cLiq+"' "//BUSCO PELA LIQ-METODO NOVO
					cQuery3+= " AND E1.E1_PREFIXO = 'FAT' "
					cQuery3+= " ORDER BY E1_VENCREA"                              
					
					//E1_BAIXA e E1_TIPOLIQ
					
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery3), "TMPLIQ", .T., .T. )
					//TCQuery cQuery ALIAS "TMPSE1" NEW
			
					//TCSetField("TMPSE1","E1_SALDO"	,"N",14,2) 
					TCSetField("TMPLIQ","E1_VENCREA","D",8,0)
					
					cFat:=TMPLIQ->E1_NUM
					cPrefix:=TMPLIQ->E1_PREFIXO
					cFilial:=TMPLIQ->E1_FILIAL
					cParcela:=TMPLIQ->E1_PARCELA
					nValor:=TMPLIQ->E1_VALOR
					dVencRea:=TMPLIQ->E1_VENCREA
					cBoleto:=TMPLIQ->E1_LINKBOL
					cNota:=TMPSE1->E1_LINKNOT
					cXML:=TMPSE1->E1_LINKXML
					
					If Empty(TMPLIQ->E1_BAIXA) 
						cStatus:="EM_ABERTO"
					ElseIf !Empty(TMPLIQ->E1_BAIXA) .AND. TMPLIQ->E1_SALDO==0 
						cStatus:="QUITADO"
					Else
						cStatus:="BAIXADO"
					EndIf
				ElseIf Alltrim(TMPSE1->E1_FATPREF)<>"" .AND. Alltrim(TMPSE1->E1_FATURA)<>""
				
					IIF( Select('TMPFAT')  !=0, TMPFAT->(DbCLoseArea()  ), )
					
					cQuery4:= " SELECT E1_VALOR, E1_ZENCTRO, E1_VENCREA, E1_NUM, E1_BAIXA, E1_FILIAL, E1_PARCELA, E1_PREFIXO, "
					cQuery4+= " E1_SALDO, E1_NFELETR, E1_TIPOLIQ, E1_FILIAL, E1_LINKBOL, E1_LINKNOT, E1_LINKXML " 
					cQuery4+= " FROM SE1010 E1 "  
					cQuery4+= " WHERE E1.D_E_L_E_T_ != '*' "   
					cQuery4+= " AND E1.E1_ZENCTRO = '"+UPPER(Alltrim(cContrato))+"' " 
					//cQuery4+= " AND E1.E1_PREFIXO = '"+TMPSE1->E1_FATPREF+"' "
					cQuery4+= " AND E1.E1_NUM = '"+TMPSE1->E1_FATURA+"' "//BUSCO PELA FAT-METODO ANTIGO
					cQuery4+= " AND E1.E1_PREFIXO = '"+TMPSE1->E1_FATPREF+"' "
					cQuery4+= " ORDER BY E1_VENCREA"                              
					
					//E1_BAIXA e E1_TIPOLIQ
					
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery4), "TMPFAT", .T., .T. )
					//TCQuery cQuery ALIAS "TMPSE1" NEW
			
					//TCSetField("TMPSE1","E1_SALDO"	,"N",14,2) 
					TCSetField("TMPFAT","E1_VENCREA","D",8,0)
					
					cRPS:=Alltrim(TMPSE1->E1_NFELETR)
					cMesRef:=TMPSC5->C5_ZENDTCM
					cFat:=TMPFAT->E1_NUM
					cPrefix:=TMPFAT->E1_PREFIXO
					cFilial:=TMPFAT->E1_FILIAL
					cParcela:=TMPFAT->E1_PARCELA
					nValor:=TMPFAT->E1_VALOR
					dVencRea:=TMPFAT->E1_VENCREA
					cBoleto:=TMPFAT->E1_LINKBOL
					cNota:=TMPSE1->E1_LINKNOT
					cXML:=TMPSE1->E1_LINKXML	 
				
					If Empty(TMPFAT->E1_BAIXA) 
						cStatus:="EM_ABERTO"
					ElseIf !Empty(TMPFAT->E1_BAIXA) .AND. TMPFAT->E1_SALDO==0 
						cStatus:="QUITADO"
					Else
						cStatus:="BAIXADO"
					EndIf 
				Else
					If Empty(TMPSE1->E1_BAIXA) 
						cStatus:="EM_ABERTO"
					ElseIf !Empty(TMPSE1->E1_BAIXA) .AND. TMPSE1->E1_SALDO==0 
						cStatus:="QUITADO"
					Else
						cStatus:="BAIXADO"
					EndIf                            

					cMesRef:=TMPSC5->C5_ZENDTCM
					cRPS:=Alltrim(TMPSE1->E1_NFELETR)
					cFat:=TMPSE1->E1_NUM
					cPrefix:=TMPSE1->E1_PREFIXO
					cFilial:=TMPSE1->E1_FILIAL
					cParcela:=TMPSE1->E1_PARCELA
					nValor:=TMPSE1->E1_VALOR
					dVencRea:=TMPSE1->E1_VENCREA
					cBoleto:=TMPSE1->E1_LINKBOL
					cNota:=TMPSE1->E1_LINKNOT
					cXML:=TMPSE1->E1_LINKXML		 	
				EndIf
				
				If nCont >= 1
			    	::SetResponse(',')
				EndIf
				
				If Alltrim(cBoleto)==''
					//cBoleto:="http://187.94.63.180:15429/workflow/wsfatura/boletos/boleto_"+Alltrim(cPrefix)+"_"+Alltrim(cFat)+"_"+Alltrim(cParcela)+".pdf"
				EndIf
				If Alltrim(cNota)==''
					//cNota:="http://187.94.63.180:15429/workflow/wsfatura/notas/nota_"+Alltrim(cPrefix)+"_"+Alltrim(cFat)+"_"+Alltrim(cFilial)+".pdf"
				EndIf
				If Alltrim(cXML)==''
					//cXML:="http://187.94.63.180:15429/workflow/wsfatura/xml/xml_"+Alltrim(cFat)+"_"+Alltrim(cPrefix)+"_"+Alltrim(cFilial)+".xml"
				EndIf 
				
				::SetResponse('{')
				::SetResponse('"MESREF": "'+Alltrim(cMesRef)+'",')//E1_VENCREA //Subtrai Meses em Uma Data
				::SetResponse('"STATUS": "'+cStatus+'",')
				::SetResponse('"NUMNOTA": "'+Alltrim(cRPS)+'",')//E1_NFELETR			
				//::SetResponse('"BOLETO": "http://187.94.63.180:15429/workflow/wsfatura/boletos/boleto_'+Alltrim(cPrefix)+'_'+Alltrim(cFat)+'_'+Alltrim(cParcela)+'.pdf",')
				//::SetResponse('"NOTA": "http://187.94.63.180:15429/workflow/wsfatura/notas/nota_'+Alltrim(cPrefix)+'_'+Alltrim(cFat)+'_'+Alltrim(cFilial)+'.pdf",')
				//::SetResponse('"XML": "http://187.94.63.180:15429/workflow/wsfatura/xml/xml_'+Alltrim(cFat)+'_'+Alltrim(cPrefix)+'_'+Alltrim(cFilial)+'.xml",') 
				::SetResponse('"BOLETO": "'+Alltrim(cBoleto)+'",')
				::SetResponse('"NOTA": "'+Alltrim(cNota)+'",')
				::SetResponse('"XML": "'+Alltrim(cXML)+'",') 
				::SetResponse('"VALOR": "'+Alltrim(Transform(nValor, "@E 999,999,999.99"))+'"')//E1_VALOR
				::SetResponse('}')
				
				nCont++
				
				/*
				dbselectarea("SZZ")
				dbsetorder(1)
				If !DbSeek(xFilial("SZZ") + TMPSE1->C5_NUM)
					RecLock("SZZ",.T.)
						SZZ->ZZ_FILIAL  := xFilial("SZZ")
						SZZ->ZZ_PEDIDO  := TMPSE1->C5_NUM
						SZZ->ZZ_STATUS  := "PENDENTE"
						SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
					MsUnLock()
				EndIf
	            */
			             
				//TMPSE1->(dbskip())
			EndIf
			TMPSC5->(dbskip()) 	
		EndDo

		::SetResponse(']')
		
	EndIf
Return lOK