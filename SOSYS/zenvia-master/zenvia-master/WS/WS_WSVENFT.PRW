#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ SO_WSVENFT  ³ Autor ³ Pietro Lopes	  ³ Data ³ 11/01/2018 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Servico WebService para envio das notas que irão vencer    ³±±
±±³          ³ 					                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA - SO_WSVENFT                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
WSRESTFUL VENCIMENTO DESCRIPTION "API para envio de faturas a vencer."

	WSDATA DE_DATA	AS STRING
	WSDATA ATE_DATA	AS STRING
	WSDATA FORMA_PAGAMENTO AS STRING
	WSDATA PAG_PARCIAL AS STRING     

	WSMETHOD GET DESCRIPTION "Envio das faturas a vencer, junto ao boleto em base64."  WSSYNTAX "/vencimento?de_data=20180111&ate_data=20180112&forma_pagamento=pre&pag_parcial=false"

END WSRESTFUL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo GET ³ Autor ³ Pietro Lopes ³	  Data ³   11/01/2018 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para envio das faturas a vencer, junto ao boleto    ³±±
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

WSMETHOD GET WSRECEIVE DE_DATA, ATE_DATA, FORMA_PAGAMENTO, PAG_PARCIAL WSSERVICE VENCIMENTO
	                                               
	Local lOK			:= .T.
	//Local lParam		:= ( ::E1_TIPDOC == NIL )	
	//Local cAmbiente	:= GetEnvServer()
	Local cMsg := ""
	Local cDeData	:=""   
	Local cAteData	:=""
	Local cQuery	:=""
	Local cQuery2 	:=""
	Local nCont 	:=0
	Local cEmail	:=""
	Local cContra	:= ""
	Local nValor:= 0
	Local nNum:= ""
	Local aPre:= {}
	Local aPos:={}
	Local cFormPag:=''
	Local cJson := ''
	Local nPre:=0
	Local nPos:=0 
	
	if ::PAG_PARCIAL == NIL	
		::PAG_PARCIAL :=''
	endif 

	RPCSetType(3)	
	
	::SetContentType("application/json")	// define o tipo de retorno do método
	
	If ValType( ::DE_DATA ) == "U" .Or. Empty( ::DE_DATA )
	    cMsg := "Necessario informar o parametro de_data" + CRLF
				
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
 	 	 SetRestFault( 1, "Necessario informar no parametro de_data." )
 	 	 lOK:=.F.	
	ElseIf ValType( ::ATE_DATA ) == "U" .Or. Empty( ::ATE_DATA )
		
		
		cMsg := "Necessario informar o parametro ate_data" + CRLF
				
		//+-------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG|
 		//+-------------------------------------------+
		/*
		U_ZENA010("",;												// Campos Chave
				 "FATURA",;										// Rotina executada
				 Date(),;												// Data da execucao
				 Time(),;												// Hora da execucao
				 "Necessario informar o parametro ate_data",;	// Mensagem resumida
				 cMsg,;												// Mensagem detalhada
				 "GET",;												// Tipo de operacao
 	 	 		 "2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
 	 	 		 "") 												// Estrutura Json enviada na requisicao	
 	 	*/
 	 	 
 	 	SetRestFault( 1, "Necessario informar no parametro ate_data." )
 	 	lOK:=.F. 		 
	Else
		
		ConOut( "[INFOWS][VENCIMENTO_FAT INICIO]")
		
		cPagPar  := UPPER(::PAG_PARCIAL)
		cDeData  := ::DE_DATA
		cAteData := ::ATE_DATA 
		cDeData	 := strtran(cDeData,"-","")
		cAteData := strtran(cAteData,"-","")   
		
		//CONTRATOS x CONTAS
		//SZ1 e SZ2
		
		//DADOS SOLICITADOS POR ELZIO
 	 	//- data de vencimento
		//- id
		//- email dos responsáveis financeiros
		//- numero da nota
		//- valor total
		//- nome das contas daquela fatura à vencer
		//----------
		//mandar forma de pagamento deste cliente, pois se for 1 ele vai o boleto, caso seja 5 vai sem o boleto
		
		//IREI REALIZAR DUAS CONSULTAS... UMA PARA PRE E UMA PARA POS, POIS PRE(BOL) NAO GERA PEDIDO
		If !empty(::FORMA_PAGAMENTO)
			If Alltrim(UPPER(::FORMA_PAGAMENTO))=="POS"//SE FOR POS, IRA TRAZER SOMENTE POS
				cFormPag:="POS"
			EndIf
			If Alltrim(UPPER(::FORMA_PAGAMENTO))=="PRE"//SE FOR PRE, IRA TRAZER SOMENTE PRE
				cFormPag:="PRE"
			EndIf
		Else
			cFormPag:="POS"//CASO FORMA DE PAGAMENTO ESTEJA EM BRANCO ELE TRAZ OS 2 TIPOS
		EndIf
		
 		If cFormPag=="POS" .AND. cPagPar=="FALSE" 
				IIF( Select('TMPPOS')  !=0, TMPPOS->(DbCLoseArea()  ), ) 
				cQuery := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery += "   E1_PARCELA, E1_VALOR, E1_NFELETR, C5_ZENCHVU, E1_ZENFMRC, E1_LINKBOL, E1_LINKXML,E1_LINKFAT, E1_LINKNOT, E1_ZENCHVU, E1_PREFIXO, E1_FILIAL, E1_NUMLIQ  "
				cQuery += "   FROM SE1010 E1 INNER JOIN SC5010 C5 ON E1_PEDIDO = C5_NUM   "
				cQuery += "   AND E1_CLIENTE = C5_CLIENTE    "
				cQuery += "   AND E1_LOJA = C5_LOJACLI  "
				cQuery += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery += "   AND C5.D_E_L_E_T_ != '*'  "
				cQuery += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				cQuery += "   AND E1.E1_TIPO = 'NF'  "
				cQuery += "   AND (E1.E1_SALDO=E1.E1_VALOR)  "
				cQuery += "   AND E1.E1_PREFIXO IN ('FAT','RPS','SUB','SVA','RSP')  "
				//cQuery += "   AND E1.E1_PREFIXO IN ('BOL')  "
				cQuery += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				//cQuery += "   AND E1.E1_SALDO > 0  "
				cQuery += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPPOS", .T., .T. )
			
				//TCSetField("TMPPOS","E1_SALDO"	,"N",14,2)
				
				While TMPPOS->(!EOF())
					  
				    aAdd( aPos, { TMPPOS->VENCTO,TMPPOS->E1_NUM, TMPPOS->E1_NFELETR, TMPPOS->E1_ZENCTRO, TMPPOS->E1_VALOR, TMPPOS->E1_ZENFMRC, TMPPOS->E1_PREFIXO, TMPPOS->E1_NUM, TMPPOS->E1_PARCELA, TMPPOS->E1_FILIAL, TMPPOS->E1_LINKBOL, TMPPOS->E1_LINKNOT, TMPPOS->E1_LINKXML,TMPPOS->E1_LINKFAT ,TMPPOS->E1_PREFIXO } )
					
					TMPPOS->(dbskip())
				EndDo
				
				IIF( Select('TMPFAT')  !=0, TMPFAT->(DbCLoseArea()  ), ) 
				cQuery3 := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery3 += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery3 += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery3 += "   E1_PARCELA, E1_VALOR, E1_NFELETR, E1_ZENFMRC, E1_ZENCHVU, E1_PREFIXO, E1_FILIAL, E1_NUMLIQ, E1_LINKBOL  "
				cQuery3 += "   FROM SE1010 E1 "
				cQuery3 += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery3 += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				cQuery3 += "   AND (E1.E1_SALDO=E1.E1_VALOR)  "
				cQuery3 += "   AND E1.E1_PREFIXO = 'FAT'  "
				cQuery3 += "   AND E1.E1_NUMLIQ<>''  "
				cQuery3 += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				cQuery3 += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery3), "TMPFAT", .T., .T. )
				
				While TMPFAT->(!EOF())
						cCHVU:=''
						IIF( Select('TMPRPS')  !=0, TMPRPS->(DbCLoseArea()  ), )
						cQuery4 := "   SELECT E5_NUMERO, E5_PREFIXO, E5_PARCELA  "
						cQuery4 += "   FROM SE5010 E5 "
						cQuery4 += "   WHERE E5.E5_MOTBX = 'LIQ'  "
						cQuery4 += "   AND E5.E5_DOCUMEN = '"+TMPFAT->E1_NUMLIQ+"'  "
						cQuery4 += "   AND E5.E5_TIPO = 'NF'  "
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery4), "TMPRPS", .T., .T. )
						
						If TMPRPS->(!EOF())
							dbselectarea("SE1")
							dbsetorder(1)
							If dbseek(xfilial("SE1") + TMPRPS->E5_PREFIXO + TMPRPS->E5_NUMERO + TMPRPS->E5_PARCELA)
								dbselectarea("SC5")
						   		dbsetorder(1)
								If dbseek(xfilial("SC5") + SE1->E1_PEDIDO)
							   		cCHVU:=SC5->C5_ZENCHVU
							  		aAdd( aPos, { TMPFAT->VENCTO, TMPFAT->E1_NUM, SE1->E1_NFELETR, TMPFAT->E1_ZENCTRO, TMPFAT->E1_VALOR, TMPFAT->E1_ZENFMRC, TMPFAT->E1_PREFIXO, TMPFAT->E1_NUM, TMPFAT->E1_PARCELA, TMPFAT->E1_FILIAL, TMPFAT->E1_LINKBOL, SE1->E1_LINKNOT, SE1->E1_LINKXML,SE1->E1_LINKFAT ,SE1->E1_PREFIXO } )
								EndIf
								dbclosearea("SE5")
							EndIf
							dbclosearea("SE1")
						EndIf
						
					TMPFAT->(dbskip())
				EndDo	 		        
		EndIf
		
		If cFormPag=="POS" .AND. cPagPar=="TRUE" 
				IIF( Select('TMPPOS')  !=0, TMPPOS->(DbCLoseArea()  ), ) 
				cQuery := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery += "   E1_PARCELA, E1_VALOR, E1_NFELETR, C5_ZENCHVU, E1_ZENFMRC, E1_LINKBOL, E1_LINKXML, E1_LINKFAT, E1_LINKNOT, E1_ZENCHVU, E1_PREFIXO, E1_FILIAL, E1_NUMLIQ  "
				cQuery += "   FROM SE1010 E1 INNER JOIN SC5010 C5 ON E1_PEDIDO = C5_NUM   "
				cQuery += "   AND E1_CLIENTE = C5_CLIENTE    "
				cQuery += "   AND E1_LOJA = C5_LOJACLI  "
				cQuery += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery += "   AND C5.D_E_L_E_T_ != '*'  "
				cQuery += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				cQuery += "   AND E1.E1_TIPO = 'NF'  "
				cQuery += "   AND (E1.E1_BAIXA <> '') "
				cQuery += "   AND E1.E1_PREFIXO IN ('FAT','RPS','SUB','SVA','RSP')  "
				//cQuery += "   AND E1.E1_PREFIXO IN ('BOL')  "
				cQuery += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				cQuery += "   AND E1.E1_SALDO > 0  " // Colocado de volta pra caracterizar pagameto parcial
				cQuery += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPPOS", .T., .T. )
			
				//TCSetField("TMPPOS","E1_SALDO"	,"N",14,2)
				
				While TMPPOS->(!EOF())
					  
				    aAdd( aPos, { TMPPOS->VENCTO, TMPPOS->E1_NUM, TMPPOS->E1_NFELETR, TMPPOS->E1_ZENCTRO, TMPPOS->E1_VALOR, TMPPOS->E1_ZENFMRC, TMPPOS->E1_PREFIXO, TMPPOS->E1_NUM, TMPPOS->E1_PARCELA, TMPPOS->E1_FILIAL, TMPPOS->E1_LINKBOL, TMPPOS->E1_LINKNOT, TMPPOS->E1_LINKXML, TMPPOS->E1_LINKFAT,TMPPOS->E1_PREFIXO } )
					
					TMPPOS->(dbskip())
				EndDo
				
				IIF( Select('TMPFAT')  !=0, TMPFAT->(DbCLoseArea()  ), ) 
				cQuery3 := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery3 += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery3 += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery3 += "   E1_PARCELA, E1_VALOR, E1_NFELETR, E1_ZENFMRC, E1_ZENCHVU, E1_PREFIXO, E1_FILIAL, E1_NUMLIQ, E1_LINKBOL  "
				cQuery3 += "   FROM SE1010 E1 "
				cQuery3 += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery3 += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				cQuery3 += "   AND (E1.E1_BAIXA <> '')  "
				cQuery3 += "   AND E1.E1_PREFIXO = 'FAT'  "
				cQuery3 += "   AND E1.E1_NUMLIQ<>''  "
				cQuery3 += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				cQuery3 += "   AND E1.E1_SALDO > 0  "
				cQuery3 += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery3), "TMPFAT", .T., .T. )
				
				While TMPFAT->(!EOF())
						cCHVU:=''
						IIF( Select('TMPRPS')  !=0, TMPRPS->(DbCLoseArea()  ), )
						cQuery4 := "   SELECT E5_NUMERO, E5_PREFIXO, E5_PARCELA  "
						cQuery4 += "   FROM SE5010 E5 "
						cQuery4 += "   WHERE E5.E5_MOTBX = 'LIQ'  "
						cQuery4 += "   AND E5.E5_DOCUMEN = '"+TMPFAT->E1_NUMLIQ+"'  "
						cQuery4 += "   AND E5.E5_TIPO = 'NF'  "
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery4), "TMPRPS", .T., .T. )
						
						If TMPRPS->(!EOF())
							dbselectarea("SE1")
							dbsetorder(1)
							If dbseek(xfilial("SE1") + TMPRPS->E5_PREFIXO + TMPRPS->E5_NUMERO + TMPRPS->E5_PARCELA)
								dbselectarea("SC5")
						   		dbsetorder(1)
								If dbseek(xfilial("SC5") + SE1->E1_PEDIDO)
							   		cCHVU:=SC5->C5_ZENCHVU
							  		aAdd( aPos, { TMPFAT->VENCTO, TMPFAT->E1_NUM, SE1->E1_NFELETR, TMPFAT->E1_ZENCTRO, TMPFAT->E1_VALOR, TMPFAT->E1_ZENFMRC, TMPFAT->E1_PREFIXO, TMPFAT->E1_NUM, TMPFAT->E1_PARCELA, TMPFAT->E1_FILIAL, TMPFAT->E1_LINKBOL, SE1->E1_LINKNOT, SE1->E1_LINKXML ,SE1->E1_LINKFAT,SE1->E1_PREFIXO } )
								EndIf
								dbclosearea("SE5")
							EndIf
							dbclosearea("SE1")
						EndIf
						
					TMPFAT->(dbskip())
				EndDo	 		        
		EndIf

		If cFormPag=="POS" .AND. Empty(cPagPar) // Forma de Pagamento vazio, busca faturas abertas e parciais
				IIF( Select('TMPPOS')  !=0, TMPPOS->(DbCLoseArea()  ), ) 
				cQuery := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery += "   E1_PARCELA, E1_VALOR, E1_NFELETR, C5_ZENCHVU, E1_ZENFMRC, E1_LINKBOL, E1_LINKXML,E1_LINKFAT, E1_LINKNOT, E1_ZENCHVU, E1_PREFIXO, E1_FILIAL, E1_NUMLIQ  "
				cQuery += "   FROM SE1010 E1 INNER JOIN SC5010 C5 ON E1_PEDIDO = C5_NUM   "
				cQuery += "   AND E1_CLIENTE = C5_CLIENTE    "
				cQuery += "   AND E1_LOJA = C5_LOJACLI  "
				cQuery += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery += "   AND C5.D_E_L_E_T_ != '*'  "
				cQuery += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				cQuery += "   AND E1.E1_TIPO = 'NF'  "
				cQuery += "   AND E1.E1_PREFIXO IN ('FAT','RPS','SUB','SVA','RSP')  "
				cQuery += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				cQuery += "   AND E1.E1_SALDO > 0  "
				cQuery += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPPOS", .T., .T. )

				While TMPPOS->(!EOF())
					  
				    aAdd( aPos, { TMPPOS->VENCTO, TMPPOS->E1_NUM, TMPPOS->E1_NFELETR, TMPPOS->E1_ZENCTRO, TMPPOS->E1_VALOR, TMPPOS->E1_ZENFMRC, TMPPOS->E1_PREFIXO, TMPPOS->E1_NUM, TMPPOS->E1_PARCELA, TMPPOS->E1_FILIAL, TMPPOS->E1_LINKBOL, TMPPOS->E1_LINKNOT, TMPPOS->E1_LINKXML , TMPPOS->E1_LINKFAT,TMPPOS->E1_PREFIXO } )
					
					TMPPOS->(dbskip())
				EndDo
				
				IIF( Select('TMPFAT')  !=0, TMPFAT->(DbCLoseArea()  ), ) 
				cQuery3 := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery3 += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery3 += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery3 += "   E1_PARCELA, E1_VALOR, E1_NFELETR, E1_ZENFMRC, E1_ZENCHVU, E1_PREFIXO, E1_FILIAL, E1_NUMLIQ, E1_LINKBOL  "
				cQuery3 += "   FROM SE1010 E1 "
				cQuery3 += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery3 += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				cQuery3 += "   AND E1.E1_PREFIXO = 'FAT'  "
				cQuery3 += "   AND E1.E1_NUMLIQ<>''  "
				cQuery3 += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				cQuery3 += "   AND E1.E1_SALDO > 0  "
				cQuery3 += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery3), "TMPFAT", .T., .T. )
				
				While TMPFAT->(!EOF())
						cCHVU:=''
						IIF( Select('TMPRPS')  !=0, TMPRPS->(DbCLoseArea()  ), )
						cQuery4 := "   SELECT E5_NUMERO, E5_PREFIXO, E5_PARCELA  "
						cQuery4 += "   FROM SE5010 E5 "
						cQuery4 += "   WHERE E5.E5_MOTBX = 'LIQ'  "
						cQuery4 += "   AND E5.E5_DOCUMEN = '"+TMPFAT->E1_NUMLIQ+"'  "
						cQuery4 += "   AND E5.E5_TIPO = 'NF'  "
						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery4), "TMPRPS", .T., .T. )
						
						If TMPRPS->(!EOF())
							dbselectarea("SE1")
							dbsetorder(1)
							If dbseek(xfilial("SE1") + TMPRPS->E5_PREFIXO + TMPRPS->E5_NUMERO + TMPRPS->E5_PARCELA)
								dbselectarea("SC5")
						   		dbsetorder(1)
								If dbseek(xfilial("SC5") + SE1->E1_PEDIDO)
							   		cCHVU:=SC5->C5_ZENCHVU
							  		aAdd( aPos, { TMPFAT->VENCTO, TMPFAT->E1_NUM, SE1->E1_NFELETR, TMPFAT->E1_ZENCTRO, TMPFAT->E1_VALOR, TMPFAT->E1_ZENFMRC, TMPFAT->E1_PREFIXO, TMPFAT->E1_NUM, TMPFAT->E1_PARCELA, TMPFAT->E1_FILIAL, TMPFAT->E1_LINKBOL, SE1->E1_LINKNOT, SE1->E1_LINKXML , SE1->E1_LINKFAT ,SE1->E1_PREFIXO} )
								EndIf
								dbclosearea("SE5")
							EndIf
							dbclosearea("SE1")
						EndIf
						
					TMPFAT->(dbskip())
				EndDo	 		        
		EndIf
		
		/*If cFormPag=="PRE" .OR. cFormPag=="PREPOS" 
				IIF( Select('TMPPRE')  !=0, TMPPRE->(DbCLoseArea()  ), ) 
				cQuery2 := " SELECT E1_ZENCTRO,LTrim(rTrim(E1_NUM)) AS E1_NUM,  "
				cQuery2 += " Convert(VarChar(10), cast(E1_VENCTO as date),126) AS VENCTO, "                
				cQuery2 += "  E1_VLCRUZ-E1_IRRF-(E1_PIS+E1_COFINS+E1_CSLL) AS E1_SALDO,  " 
				cQuery2 += "   E1_PARCELA, E1_VALOR, E1_NFELETR, E1_ZENCHVU, E1_ZENFMRC, E1_PREFIXO, E1_FILIAL, E1_LINKBOL, E1_LINKNOT, E1_LINKXML  "
				cQuery2 += "   FROM SE1010 E1"
				cQuery2 += "   WHERE E1.D_E_L_E_T_ != '*'   "
				cQuery2 += "   AND E1.E1_PREFIXO  <> 'CRM'  "
				//cQuery2 += "   AND E1.E1_NFELETR <> ''  "
				cQuery2 += "   AND (E1.E1_BAIXA = '' OR E1.E1_SALDO>0)  "
				cQuery2 += "   AND E1.E1_PREFIXO IN ('BOL')  "
				cQuery2 += "   AND E1.E1_VENCTO BETWEEN '"+cDeData+"' AND  '"+cAteData+"'   "
				cQuery2 += "  ORDER BY E1_PARCELA, E1_ZENCTRO, E1_NUM  "
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery2), "TMPPRE", .T., .T. )
			
				//TCSetField("TMPPRE","E1_SALDO"	,"N",14,2) 
				While TMPPRE->(!EOF())
				    aAdd( aPre, { TMPPRE->VENCTO, TMPPRE->E1_ZENCHVU, TMPPRE->E1_NFELETR, TMPPRE->E1_ZENCTRO, TMPPRE->E1_VALOR, TMPPRE->E1_ZENFMRC, TMPPRE->E1_PREFIXO, TMPPRE->E1_NUM, TMPPRE->E1_PARCELA, TMPPRE->E1_FILIAL, TMPPRE->E1_LINKBOL, TMPPRE->E1_LINKNOT, TMPPRE->E1_LINKXML  } )

					TMPPRE->(dbskip())
				EndDo 
		EndIf
*/
        nCont:=0
        ::SetResponse('[')
		cJson := '['
        
        If Len(aPos)>0 
        	For nPos:=1 to Len(aPos)
	        	If nCont >= 1
			    	::SetResponse(',')
					cJson += ','
				EndIf 
        		::SetResponse('{')
				::SetResponse('"DATA_VENCTO": "'+aPos[nPos][1]+'",')//E1_VENCREA
				::SetResponse('"NUM_FAT": "'+ALLTRIM(aPos[nPos][15])+Alltrim(aPos[nPos][2])/*Alltrim(Transform(aPos[nPos][2], "@E 999999"))*/+'",')//C5_ZENCHVU
				::SetResponse('"NUM_RPS": "'+Alltrim(aPos[nPos][3])+'",')//E1_NFELETR
				::SetResponse('"CONTRATO": "'+Alltrim(aPos[nPos][4])+'",')//E1_ZENCTRO
				::SetResponse('"VALOR_TOT": "'+Alltrim(Transform(aPos[nPos][5], "@E 999,999,999.99"))+'",')//E1_VALOR
				::SetResponse('"FORMA_PAG": "'+Alltrim(U_ZenFormPag(aPos[nPos][6]))+'",')//E1_ZENFMRC
				::SetResponse('"DOCUMENTOS": [')
				cJson += '{'
				cJson += '"DATA_VENCTO": "'+aPos[nPos][1]+'",'
				cJson += '"NUM_FAT": "'+ALLTRIM(aPos[nPos][15])+Alltrim(aPos[nPos][2])/*Alltrim(Transform(aPos[nPos][2], "@E 999999"))*/+'",'
				cJson += '"NUM_RPS": "'+Alltrim(aPos[nPos][3])+'",'
				cJson += '"CONTRATO": "'+Alltrim(aPos[nPos][4])+'",'
				cJson += '"VALOR_TOT": "'+Alltrim(Transform(aPos[nPos][5], "@E 999,999,999.99"))+'"}'
				if aPos[nPos][7] =='SVA'
					::SetResponse('{')	
					::SetResponse('"tipo": "FAT",')
					::SetResponse('"url": "'+Alltrim(aPos[nPos][14])+'"')
					::SetResponse('},')
				else
					::SetResponse('{')	
					::SetResponse('"tipo": "BOLETO",')
					::SetResponse('"url": "'+Alltrim(aPos[nPos][11])+'"')
					::SetResponse('},')
				endif
				::SetResponse('{')	
				::SetResponse('"tipo": "NOTA",')
				::SetResponse('"url": "'+Alltrim(aPos[nPos][12])+'"')
				::SetResponse('},')
				::SetResponse('{')
				::SetResponse('"tipo": "XML",')
				::SetResponse('"url": "'+Alltrim(aPos[nPos][13])+'"')  
				::SetResponse('}')
				::SetResponse(']')
				::SetResponse('}')
        		nCont++
        		dbselectarea("SZZ")
				dbsetorder(1)
				If !DbSeek(xFilial("SZZ") + Alltrim(Transform(aPos[nPos][2], "@E 999999")))
					RecLock("SZZ",.T.)
						SZZ->ZZ_FILIAL  := xFilial("SZZ")
						SZZ->ZZ_PEDIDO  := Alltrim(Transform(aPos[nPos][2], "@E 999999"))
						SZZ->ZZ_STATUS  := "PENDENTE"
						SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
					MsUnLock()
				EndIf
        	Next	
        ElseIf Len(aPre)>0          
        	nCont:=0
        	For nPre:=1 to Len(aPre)
        		If nCont >= 1
			    	::SetResponse(',')
					cJson += ','
				EndIf 
        		::SetResponse('{')
				::SetResponse('"DATA_VENCTO": "'+aPre[nPre][1]+'",')//E1_VENCREA
				::SetResponse('"NUM_FAT": "'+ALLTRIM(aPos[nPos][15])+Alltrim(aPre[aPre][2])/*Alltrim(Transform(aPre[nPre][2], "@E 999999"))*/+'",')//E1_ZENCHVU
				::SetResponse('"NUM_RPS": "'+Alltrim(aPre[nPre][3])+'",')//E1_NFELETR
				::SetResponse('"CONTRATO": "'+Alltrim(aPre[nPre][4])+'",')//E1_ZENCTRO
				::SetResponse('"VALOR_TOT": "'+Alltrim(Transform(aPre[nPre][5], "@E 999,999,999.99"))+'",')//E1_VALOR
				::SetResponse('"FORMA_PAG": "'+Alltrim(U_ZenFormPag(aPre[nPre][6]))+'",')//E1_ZENFMRC
				::SetResponse('"DOCUMENTOS": [')
				cJson += '{'
				cJson += '"DATA_VENCTO": "'+aPre[nPre][1]+'",'
				cJson += '"NUM_FAT": "'+ALLTRIM(aPos[nPos][15])+Alltrim(aPre[aPre][2])/*Alltrim(Transform(aPre[nPre][2], "@E 999999"))*/+'",'
				cJson += '"NUM_RPS": "'+Alltrim(aPre[nPre][3])+'",'
				cJson += '"CONTRATO": "'+Alltrim(aPre[nPre][4])+'",'
				cJson += '"VALOR_TOT": "'+Alltrim(Transform(aPre[nPre][5], "@E 999,999,999.99"))+'"}'
				if aPos[nPos][7] =='SVA'
					::SetResponse('{')	
					::SetResponse('"tipo": "FAT",')
					::SetResponse('"url": "'+Alltrim(aPos[nPos][14])+'"')
					::SetResponse('},')
				else
					::SetResponse('{')	
					::SetResponse('"tipo": "BOLETO",')
					::SetResponse('"url": "'+Alltrim(aPos[nPos][11])+'"')
					::SetResponse('},')
				endif
				::SetResponse('{')
				::SetResponse('"tipo": "NOTA",')
				::SetResponse('"url": "'+Alltrim(aPos[nPos][12])+'"')
				::SetResponse('},')
				::SetResponse('{')
				::SetResponse('"tipo": "XML",')
				::SetResponse('"url": "'+Alltrim(aPos[nPos][13])+'"')  
				::SetResponse('}')
				::SetResponse(']')
				::SetResponse('}')
				nCont++
				dbselectarea("SZZ")
				dbsetorder(1)
				If !DbSeek(xFilial("SZZ") + Alltrim(Transform(aPre[nPre][2], "@E 999999")))
					RecLock("SZZ",.T.)
						SZZ->ZZ_FILIAL  := xFilial("SZZ")
						SZZ->ZZ_PEDIDO  := Alltrim(Transform(aPre[nPre][2], "@E 999999"))
						SZZ->ZZ_STATUS  := "PENDENTE"
						SZZ->ZZ_DATAHR  := strtran(DTOC(date()),"/","-")+" "+time()
					MsUnLock()
				EndIf
        	Next
        EndIf           
        ::SetResponse(']')
		cJson += ']'
	EndIf
	U_ZENA010("",;					 // Campos Chave
		"WSVENFT",;					 // Rotina executada
		Date(),;					 // Data da execucao
		Time(),;					 // Hora da execucao
		"Json enviado",;			 // Mensagem resumida
		cDeData + ' - ' + cAteData,; // Mensagem detalhada
		"GET",;						 // Tipo de operacao
		"1",;						 // Tipo de ocorrencia (1 = OK, 2 = Erro)
		cJson)						 // Estrutura Json enviada na requisicao	
Return lOK 	
