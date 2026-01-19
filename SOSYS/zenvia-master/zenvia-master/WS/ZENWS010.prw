#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENWS010 ³ Autor ³ Denis Rodrigues     ³ Data ³ 11/02/2016 ³±±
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
±±³ Uso      ³ Especifico Cliente ZENVIA - ZENCLIENTE                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

WSRESTFUL ZENCLIENTE DESCRIPTION "API para Integração do Cadastro do Cliente do Protheus."

	WSDATA A1_FILIAL	AS STRING
	WSDATA A1_COD		AS STRING
	WSDATA A1_LOJA	    AS STRING
	WSDATA A1_NOME	    AS STRING
	WSDATA A1_PESSOA	AS STRING
	WSDATA A1_END		AS STRING
	WSDATA A1_NREDUZ	AS STRING
	WSDATA A1_BAIRRO	AS STRING
	WSDATA A1_TIPO 	    AS STRING
	WSDATA A1_EST		AS STRING
	WSDATA A1_ESTADO	AS STRING
	WSDATA A1_CEP		AS STRING
	WSDATA A1_COD_MUN	AS STRING
	WSDATA A1_MUN		AS STRING
	WSDATA A1_DDD		AS STRING
	WSDATA A1_TEL		AS STRING
	WSDATA A1_CGC		AS STRING
	WSDATA A1_INSCR	    AS STRING
	WSDATA A1_INSCRM	AS STRING
	WSDATA A1_PAIS	    AS STRING
	WSDATA A1_RECISS	AS STRING
	WSDATA A1_COND	    AS STRING
	WSDATA A1_CODPAIS	AS STRING
	WSDATA A1_HPAGE	    AS STRING
	WSDATA A1_MSBLQL	AS STRING
	WSDATA A1_ZENIMP	AS STRING	
	WSDATA A1_ZENINCL	AS STRING
	WSDATA A1_ZENCRM	AS STRING
	WSDATA A1_ZENINTE	AS STRING
	WSDATA A1_DTHRDE    AS STRING
	WSDATA A1_DTHRATE   AS STRING

	WSMETHOD GET  	DESCRIPTION "Lista entidades do Cadastros de Clientes do Protheus."		WSSYNTAX "/zencliente?a1_cod=T99965&a1_loja=01"
	WSMETHOD POST 	DESCRIPTION "Insere entidades no Cadastro de Clientes do Protheus." 	WSSYNTAX "/"
	WSMETHOD PUT  	DESCRIPTION "Altera as entidades no Cadastro de Clientes do Protheus." 	WSSYNTAX "/"
	WSMETHOD DELETE	DESCRIPTION "Exclui as entidades no Cadastro de Clientes do Protheus." 	WSSYNTAX "/zencliente?a1_cod=T99965&a1_loja=01"
 
END WSRESTFUL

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
WSMETHOD GET WSRECEIVE A1_FILIAL, A1_COD,A1_LOJA,A1_NOME,A1_PESSOA,A1_END,A1_NREDUZ,A1_BAIRRO,A1_TIPO,A1_EST,A1_ESTADO,A1_CEP,;
					A1_COD_MUN,A1_MUN,A1_DDD,A1_TEL,A1_CGC,A1_INSCR,A1_INSCRM,A1_PAIS,A1_RECISS,A1_CODPAIS,;
					A1_HPAGE,A1_MSBLQL,A1_ZENIMP,A1_ZENINCL,A1_ZENCRM,A1_ZENINTE,A1_DTHRDE,A1_DTHRATE WSSERVICE ZENCLIENTE					

	Local cQuery	:= ""
	Local cAliasT	:= GetNextAlias()
	Local cMsg		:= ""
	Local cA1Fil	:= ""
	Local nX		:= 0
	Local lOK		:= .T.
	Local cDataDe	:= ""
	Local cDataAte	:= ""
	Local cHoraDe	:= ""
	Local cHoraAte	:= ""

	Local lParam    := ( ::A1_DTHRDE == NIL  .or. ::A1_DTHRATE == NIL )
	Local cAmbiente := GetEnvServer()

	RPCSetType(3)	
		 
	::SetContentType("application/json")	// define o tipo de retorno do método

	/*
	ConOut("EXECUTANDO METODO GET CLIENTE")
	
	ConOut(::A1_FILIAL)
	ConOut(::A1_COD)
	ConOut(::A1_LOJA)
	ConOUt(::A1_NOME)
	COnOut(::A1_PESSOA)
	ConOut(::A1_END)
	ConOut(::A1_NREDUZ)
	ConOUt(::A1_BAIRRO)
	ConOut(::A1_TIPO)
	ConOUt(::A1_EST)
	ConOUt(::A1_ESTADO)
	ConOut(::A1_CEP)
	ConOut(::A1_COD_MUN)
	ConOut(::A1_MUN)
	ConOUt(::A1_DDD)
	ConOut(::A1_TEL)
	ConOut(::A1_CGC)
	ConOut(::A1_INSCR)
	ConOUt(::A1_INSCRM)
	ConOut(::A1_PAIS)
	ConOut(::A1_RECISS)
	ConOut(::A1_CODPAIS)
	ConOUt(::A1_HPAGE)
	ConOut(::A1_MSBLQL)	
	ConOut(::A1_ZENIMP)
	ConOut(::A1_ZENINCL)
	ConOut(::A1_ZENCRM)
	ConOut(::A1_ZENINTE)
	ConOut(::A1_DTHRDE)
	ConOut(::A1_DTHRATE)
	*/

	ConOut( "[INFO][ZENVIA] [ZENCLIENTE GET RECEBIDO ] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + If( !lParam, ::A1_DTHRDE + " - " + ::A1_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )	
			
	//+--------------------------------------------------------+
	//| Verificar se passou pelo menos a filial como parametro |
	//+-------------------------	-------------------------------+
	If Empty( ::A1_FILIAL )
	
		lOK := .F.	
		cMsg := "Informar filial nos parametros."
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
		U_ZENA010("",;		// Campos Chave
				 "CLIENTE",;	// Rotina executada
				 Date(),;		// Data da execucao
				 Time(),;		// Hora da execucao
				 cMsg,;		// Mensagem resumida
				 cMsg,;		// Mensagem detalhada
				 "GET",;		// Tipo de operacao
				 "2",;		// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 "")	 		// Estrutura Json enviada na requisicao
				 
		::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Informar filial nos parametros"')
		::SetResponse('}')
		//SetRestFault( 1, "Informar filial nos parametros." )			
		
	EndIf
						
	If lOK
	
		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( ::A1_FILIAL ) == "0"
			cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
		Else
			cA1Fil := PadR( ::A1_FILIAL, TamSX3("A1_FILIAL")[01] )
		EndIf
			
		cQuery := " SELECT A1_FILIAL,"
		cQuery += "        A1_COD,"
		cQuery += "        A1_LOJA,"
		cQuery += "        A1_NOME,"
		cQuery += "        A1_PESSOA,"
		cQuery += "        A1_END,
		cQuery += "        A1_NREDUZ,"
		cQuery += "        A1_BAIRRO,"
		cQuery += "        A1_TIPO,"
		cQuery += "        A1_EST,"
		cQuery += "        A1_ESTADO,"
		cQuery += "        A1_CEP,"
		cQuery += "        A1_COD_MUN,"
		cQuery += "        A1_MUN,"
		cQuery += "        A1_DDD,"
		cQuery += "        A1_TEL,"
		cQuery += "        A1_CGC,"
		cQuery += "        A1_INSCR,"
		cQuery += "        A1_INSCRM,"
		cQuery += "        A1_PAIS,"
		cQuery += "        A1_RECISS,"
		cQuery += "        A1_CODPAIS,"
		cQuery += "        A1_TPESSOA,"
		cQuery += "        A1_HPAGE,"
		cQuery += "        A1_MSBLQL,"
		cQuery += "        A1_ZENIMP,"
		cQuery += "        A1_ZENINCL,"
		cQuery += "        A1_ZENCRM,"
		cQuery += "        A1_ZENINTE,"		
		cQuery += "        A1_ZENDTHR"			
		cQuery += " FROM "+RetSQLName("SA1")
		cQuery += " WHERE A1_FILIAL = '" + cA1Fil + "'"
		
		If !Empty( ::A1_COD )
			cQuery += "	AND A1_COD = '" + ::A1_COD + "'"
		EndIf
			
		If !Empty( ::A1_LOJA )
			cQuery += "	AND A1_LOJA = '" + ::A1_LOJA + "'"
		EndIf 
			
		If !Empty( ::A1_NOME )
			cQuery += "	AND A1_NOME = '" + Upper( ::A1_NOME ) + "'"
		EndIf
				 
		If !Empty( ::A1_PESSOA )			
			cQuery += "	AND A1_PESSOA = '" + ::A1_PESSOA + "'"
		EndIf
			
		If !Empty( ::A1_END )
			cQuery += "	AND A1_END = '" + Upper( ::A1_END ) + "'"
		EndIf
			
		If !Empty( ::A1_NREDUZ )
			cQuery += "	AND A1_NREDUZ = '" + Upper( ::A1_NREDUZ ) + "'"
		EndIf
			
		If !Empty( ::A1_BAIRRO )
			cQuery += "	AND A1_BAIRRO = '" + Upper( ::A1_BAIRRO ) + "'"
		EndIf
			
		If !Empty( ::A1_TIPO )
			cQuery += "	AND A1_TIPO = '" + ::A1_TIPO + "'"
		EndIf
		
		If !Empty( ::A1_EST )
			cQuery += "	AND A1_EST = '" + Upper( ::A1_EST ) + "'"
		EndIf

		If !Empty( ::A1_ESTADO )
			cQuery += "	AND A1_ESTADO = '" + Upper( ::A1_ESTADO ) + "'"
		EndIf		
			
		If !Empty( ::A1_CEP )
			cQuery += "	AND A1_CEP = '" + ::A1_CEP + "'"
		EndIf
				
	   	If !Empty( ::A1_COD_MUN )
			cQuery += "	AND A1_COD_MUN = '" + ::A1_COD_MUN + "'"
		EndIf
	   		
		If !Empty( ::A1_MUN )
	   		cQuery += "	AND A1_MUN = '" + Upper( ::A1_MUN ) + "'"
	   	EndIf
	   			 		
	   	If !Empty( ::A1_DDD )
	   		cQuery += "	AND A1_DDD = '" + ::A1_DDD + "'"
	   	EndIf
	   		
	   	If !Empty( ::A1_TEL )
	   		cQuery += "	AND A1_TEL = '" + ::A1_TEL + "'"
	   	EndIf
	   			
		If !Empty( ::A1_CGC )
			cQuery += "	AND A1_CGC = '" + ::A1_CGC + "'"
		EndIf
	   		
		If !Empty( ::A1_INSCR )
	   		cQuery += "	AND A1_INSCR = '" + ::A1_INSCR + "'"
	   	EndIf	
	   		
	   	If !Empty( ::A1_INSCRM )
	   		cQuery += "	AND A1_INSCRM = '" + ::A1_INSCRM + "'"
	   	EndIf
	   		
	   	If !Empty( ::A1_PAIS )
			cQuery += "	AND A1_PAIS = '" + ::A1_PAIS + "'"
		EndIf
		
	   	If !Empty( ::A1_RECISS )
	   		cQuery += "	AND A1_RECISS = '" + ::A1_RECISS + "'"
	   	EndIf
	   	
	   	If !Empty( ::A1_CODPAIS )
	   		cQuery += "	AND A1_CODPAIS = '" + ::A1_CODPAIS + "'"
	   	EndIf		
	   		   		
	   	If !Empty( ::A1_HPAGE )
	   		cQuery += "	AND A1_HPAGE = '" + ::A1_HPAGE + "'"
	   	EndIf

	   	If !Empty( ::A1_MSBLQL )
	   		cQuery += "	AND A1_MSBLQL = '" + ::A1_MSBLQL + "'"
	   	EndIf	   	
	
	   	If !Empty( ::A1_ZENIMP )
	   		cQuery += "	AND A1_ZENIMP = '" + Upper( ::A1_ZENIMP ) + "'" 
	   	EndIf
	   		
	   	If !Empty( ::A1_ZENINCL )
	   		cQuery += "	AND A1_ZENINCL = '" + Upper( ::A1_ZENINCL ) + "'" 
	   	EndIf	   		

	   	If !Empty( ::A1_ZENCRM )
	   		cQuery += "	AND A1_ZENCRM = '" + Upper( ::A1_ZENCRM ) + "'" 
	   	EndIf
	   		
	   	If !Empty( ::A1_ZENINTE )
	   		cQuery  += "  AND A1_ZENINTE = '" + ::A1_ZENINTE + "'"
	   	EndIf
	   		   
	   	If !Empty( ::A1_DTHRDE ) .Or. !Empty( ::A1_DTHRATE )
	   	
			cDataDe	:= DtoS( CtoD( SubStr( ::A1_DTHRDE, 1, 10 ) ) )
	   		cDataAte	:= DtoS( CtoD( SubStr( ::A1_DTHRATE,1, 10 ) ) ) 
	   		cHoraDe	:= SubStr( ::A1_DTHRDE, 11 ) 
	   		cHoraAte	:= SubStr( ::A1_DTHRATE, 11 )
	   		
	   		cDataDe	:= SubStr( cDataDe, 1,4 ) + "-" + SubStr( cDataDe, 5,2 ) + "-" + SubStr( cDataDe, 7,2 )
	   		cDataAte	:= SubStr( cDataAte, 1,4 ) + "-" + SubStr( cDataAte, 5,2 ) + "-" + SubStr( cDataAte, 7,2 )
	   			   		
	   		cQuery  += "  AND A1_ZENDTHR BETWEEN '" + cDataDe + " " + cHoraDe  + "' AND '" + cDataAte + " " + cHoraAte + "'"
	   		
	   	EndIf
	   		   	
		cQuery += "	AND D_E_L_E_T_<>'*'"
		cQuery += " ORDER BY A1_COD"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )

		If ( cAliasT )->( !EOF() )
		
			::SetResponse('[')
	  		  		
			While ( cAliasT )->( !EOF() )
		  		
				If nX >= 1
					::SetResponse(',')
				EndIf
				
				cDataDe	:= SubStr( ( cAliasT )->A1_ZENDTHR, 9,2 ) +"/"+ SubStr( ( cAliasT )->A1_ZENDTHR, 6,2 ) +"/"+ SubStr( ( cAliasT )->A1_ZENDTHR, 1,4 ) 
		   		cHoraDe	:= SubStr( ( cAliasT )->A1_ZENDTHR, 12 ) 
		   				    		
				::SetResponse( '{"A1_FILIAL":'	+ CHR(34)	 + ( cAliasT )->A1_FILIAL			+ CHR(34)	 +;
							 ',"A1_COD":'		+ CHR(34)	 + ( cAliasT )->A1_COD				+ CHR(34)	 +;
							 ',"A1_LOJA":'	    + CHR(34)	 + ( cAliasT )->A1_LOJA			    + CHR(34)	 +;
							 ',"A1_NOME":'	    + CHR(34)	 + AllTrim( ( cAliasT )->A1_NOME )	+ CHR(34)	 +;
							 ',"A1_PESSOA":'	+ CHR(34)	 + AllTrim( ( cAliasT )->A1_PESSOA )+ CHR(34)	 +;
							 ',"A1_END":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_END )	+ CHR(34)	 +;
							 ',"A1_NREDUZ":'	+ CHR(34)	 + AllTrim( ( cAliasT )->A1_NREDUZ )+ CHR(34)	 +;
							 ',"A1_BAIRRO":'	+ CHR(34)	 + AllTrim( ( cAliasT )->A1_BAIRRO )+ CHR(34)	 +;
							 ',"A1_TIPO":'	    + CHR(34)	 + ( cAliasT )->A1_TIPO			    + CHR(34)	 +;
							 ',"A1_EST":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_EST )	+ CHR(34)	 +;
							 ',"A1_ESTADO":'	+ CHR(34)	 + AllTrim( ( cAliasT )->A1_ESTADO )+ CHR(34)	 +;
							 ',"A1_CEP":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_CEP )	+ CHR(34)	 +;
							 ',"A1_COD_MUN":'	+ CHR(34)	 + ( cAliasT )->A1_COD_MUN 			+ CHR(34)	 +;
							 ',"A1_MUN":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_MUN )	+ CHR(34)	 +;
							 ',"A1_DDD":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_DDD )	+ CHR(34)	 +;
							 ',"A1_TEL":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_TEL )	+ CHR(34)	 +;
							 ',"A1_CGC":'		+ CHR(34)	 + AllTrim( ( cAliasT )->A1_CGC )	+ CHR(34)    +;
							 ',"A1_INSCR":'	    + CHR(34)	 + AllTrim( ( cAliasT )->A1_INSCR )	+ CHR(34)	 +;
							 ',"A1_INSCRM":'	+ CHR(34)	 + AllTrim( ( cAliasT )->A1_INSCRM )+ CHR(34)	 +;
							 ',"A1_PAIS":'	    + CHR(34)	 + AllTrim( ( cAliasT )->A1_PAIS )	+ CHR(34)	 +;
							 ',"A1_RECISS":'	+ CHR(34)	 + AllTrim( ( cAliasT )->A1_RECISS )+ CHR(34)	 +;					
							 ',"A1_CODPAIS":'	+ CHR(34)	 + ( cAliasT )->A1_CODPAIS			+ CHR(34)	 +;							 
							 ',"A1_HPAGE":'	    + CHR(34)	 + AllTrim( ( cAliasT )->A1_HPAGE )	+ CHR(34)	 +;
							 ',"A1_ZENDTHR":'	+ CHR(34)	 + cDataDe + cHoraDe				+ CHR(34)	 +;
							 ',"A1_ZENIMP":'	+ CHR(34)	 + ( cAliasT )->A1_ZENIMP 			+ CHR(34)	 +;
							 ',"A1_ZENINCL":'	+ CHR(34)	 + ( cAliasT )->A1_ZENINCL 			+ CHR(34)	 +;
							 ',"A1_ZENCRM":'	+ CHR(34)	 + ( cAliasT )->A1_ZENCRM 			+ CHR(34)	 +;
							 ',"A1_ZENINTE":'	+  cValToChar( ( cAliasT )->A1_ZENINTE ) 	 	+;							 
							 ',"A1_MSBLQL":'	+ CHR(34)	 + ( cAliasT )->A1_MSBLQL 			+ CHR(34)	 +;
							 ',"A1_TPESSOA":'	+ CHR(34)	 + ( cAliasT )->A1_TPESSOA 			+ CHR(34)	 +'}')
							 							 							 											 							 							 							 			
				nX++
			    	
				( cAliasT )->( dbSkip() )
		  			
			EndDo
	  	
			::SetResponse(']')
	  		
			( cAliasT )->( dbCloseArea() )
	  	
		Else
			
			::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Nenhum cliente a ser exibido."')
			::SetResponse('}')
			lOK := .F.
			//SetRestFault( 2, "Nenhum cliente a ser exibido." )
								
			cMsg := "Nao existem clientes para serem listados. Possiveis causas:" + CRLF
			cMsg += " - A tabela de clientes esta vazia." + CRLF
			
	 		//+-------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG|
 			//+-------------------------------------------+
			U_ZENA010("",;							// Campos Chave
					 "CLIENTE",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Nenhum cliente a ser listado.",;	// Mensagem resumida
					 cMsg,;							// Mensagem detalhada
					 "GET",;							// Tipo de operacao
					 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 "")	 							// Estrutura Json enviada na requisicao					 
			
		EndIf

	EndIf

	ConOut( "[INFO][ZENVIA] [ZENCLIENTE GET RETORNADO] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "] [" + If( !lParam, ::A1_DTHRDE + " - " + ::A1_DTHRATE, " SEM PARAMETRO" ) + "] [" + cAmbiente + "]" )	  	

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo POST ³ Autor ³ Denis Rodrigues ³ Data ³  11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para inclusao de entidades no Cadastro de Clientes  ³±±
±±³          ³ do Protheus                                                ³±±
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
WSMETHOD POST WSRECEIVE NULLPARAM WSSERVICE ZENCLIENTE

	Local lOK		:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog := ""
	Local cA1Fil	:= ""
	Local aVetor	:= {}
	local nInd      := 1
	Local nLockTime := 10
	Local oJson
	Local aCep 
	Local cCep
	
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.
			
	ConOut("EXECUTANDO POST CLIENTE")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
					
	//Luciano S. de Souza - 25/01/2017 - 15:30
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		If FErase( "XX4010.DTC", NIL, .T. ) == -1
			QOut( "[INFO][ZENVIA] [ZENCLIENTE POST FERASE XX4] [FALHA] [" + str( ferror(), 4 ) + "]" )
		Else
			QOut( "[INFO][ZENVIA] [ZENCLIENTE POST FERASE XX4] [SUCESSO]" )
		Endif
		FErase( "XX4010.CDX", NIL, .T. )
		FErase( "xx4010.dtc", NIL, .T. )
		FErase( "xx4010.cdx", NIL, .T. )
		// FErase( "XX4_LSS.DTC", NIL, .T. )
		// QOut( "[INFO][ZENVIA] [ZENCLIENTE PUT FERASE XX4]" )
		
	Endif
	
	If FWJsonDeserialize(cBody,@oJson)

		//+--------------------------------------------+
		//| Controle da filial compartilhada/exclusiva |
		//+--------------------------------------------+
		If AllTrim( oJson:A1_FILIAL ) == "0"
			cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
		Else
			cA1Fil := PadR( oJson:A1_FILIAL, TamSX3("A1_FILIAL")[01] )
		EndIf	
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de clientes |
		//+-----------------------------------------------------------+
		If	Empty( oJson:A1_FILIAL )	.Or.	Empty( oJson:A1_NOME )		.Or. Empty( oJson:A1_PESSOA )	.Or. ;
			Empty( oJson:A1_END )		.Or.	Empty( oJson:A1_NREDUZ )	.Or. Empty( oJson:A1_BAIRRO )	.Or. ;
			Empty( oJson:A1_TIPO )		.Or.	Empty( oJson:A1_CEP )		.Or. Empty( oJson:A1_PAIS )		.Or. ;
			Empty( oJson:A1_RECISS )	.Or.	Empty( oJson:A1_CODPAIS )	.Or. Empty( oJson:A1_MSBLQL )	.Or. ;
			Empty( oJson:A1_ZENIMP )	.Or.    Empty( oJson:A1_ZENINTE )
			
			lOK := .F.
			SetRestFault( 11, "Campos obrigatorios nao preenchidos." )			
			/*::SetResponse('{')
			::SetResponse('"errorCode": "11",')
			::SetResponse('"errorMessage": "Campos obrigatorios nao preenchidos."')
			::SetResponse('}')*/			
						
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "A1_FILIAL" 	+ CRLF
        	cMsg += "A1_NOME" 		+ CRLF
        	cMsg += "A1_PESSOA" 	+ CRLF
        	cMsg += "A1_END" 		+ CRLF
        	cMsg += "A1_NREDUZ" 	+ CRLF
        	cMsg += "A1_BAIRRO" 	+ CRLF
        	cMsg += "A1_TIPO" 		+ CRLF
	       	cMsg += "A1_CEP" 		+ CRLF
        	cMsg += "A1_PAIS" 		+ CRLF
        	cMsg += "A1_RECISS" 	+ CRLF
        	cMsg += "A1_CODPAIS" 	+ CRLF
        	cMsg += "A1_MSBLQL" 	+ CRLF
        	cMsg += "A1_ZENIMP" 	+ CRLF
        	cMsg += "A1_ZENINTE"	+ CRLF
			
			U_ZENA010( oJson:A1_NREDUZ                      ,; // Campos Chave
					   "CLIENTE"                            ,; // Rotina executada
					   Date()                               ,; // Data da execucao
					   Time()                               ,; // Hora da execucao
					   "Campos obrigatorios nao preenchidos",; // Mensagem resumida
					   cMsg                                 ,; // Mensagem detalhada
					   "POST"                               ,; // Tipo de operacao
				 	   "2"                                  ,; // Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	   cBody)	 							   // Estrutura Json enviada na requisicao					 
		
		Else// Se os campos obrigatorios estiverem preenchidos		
						
			//+----------------------------------+
			//| Valida o campo pessoa do cliente |
			//+----------------------------------+
			If !AllTrim( oJson:A1_PESSOA ) $ "FJX"
							
				cMsg := "A informacao do campo tipo de pessoa do cliente esta invalida."
				U_ZENA010( oJson:A1_NREDUZ,;					// Campos Chave
						 "CLIENTE",;							// Rotina executada
						 Date(),;								// Data da execucao
						 Time(),;								// Hora da execucao
						 "Tipo de pessoa do Cliente invalido",;	// Mensagem resumida
						 cMsg,;								// Mensagem detalhada
						 "POST",;								// Tipo de operacao
					 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 cBody)	 							// Estrutura Json enviada na requisicao						 
				
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "O Tipo de pessoa do Cliente invalido."')
				::SetResponse('}')			*/
				SetRestFault( 2, "O Tipo de pessoa do cliente invalido." )				
				
			EndIf
			
			//+--------------------------+
			//| Valida o Tipo do cliente |
			//+--------------------------+
			If !AllTrim( oJson:A1_TIPO ) $ "FLRSX"
	
				cMsg := "A informacao do campo tipo do cliente esta invalida."
				U_ZENA010( oJson:A1_NREDUZ,;			// Campos Chave
						 "CLIENTE",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Tipo do cliente invalido",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "POST",;						// Tipo de operacao
					 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 cBody)	 					// Estrutura Json enviada na requisicao						 			
			
				lOK := .F.
				SetRestFault( 3, "O Tipo de pessoa do cliente invalido." )
				/*::SetResponse('{')
				::SetResponse('"errorCode": "3",')
				::SetResponse('"errorMessage": "O Tipo do Cliente invalido."')
				::SetResponse('}')*/				
			
			EndIf
	
			//+-----------------------------+
			//| Valida se o estado e valido |
			//+-----------------------------+
			dbSelectArea("SX5")
			dbSetOrder(1)//X5_TABELA+X5_CHAVE
			If !dbSeek( xFilial("SX5") + "12" + oJson:A1_EST )
			
				cMsg := "O Estado informado na estrutura esta invalido."
				U_ZENA010(oJson:A1_NREDUZ,;				// Campos Chave
						 "CLIENTE",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Estado informado invalido",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "POST",;						// Tipo de operacao
					 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 cBody)	 					// Estrutura Json enviada na requisicao						 
										
				lOK := .F.
				SetRestFault( 4, "Estado informado invalido." )
				/*::SetResponse('{')
				::SetResponse('"errorCode": "4",')
				::SetResponse('"errorMessage": "Estado informado invalido."')
				::SetResponse('}')*/
			
			EndIf		
			
			//+-----------------------------------------+
			//| Valida o codigo do municipio do cliente |
			//+-----------------------------------------+
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			If !dbSeek( xFilial("CC2") + oJson:A1_EST + oJson:A1_COD_MUN )
			
				cMsg := "Codigo do municipio do cliente e invalida."
				U_ZENA010(oJson:A1_NREDUZ,;					// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Codigo do municipio invalido",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "POST",;							// Tipo de operacao
				 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao						 
				
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "5",')
				::SetResponse('"errorMessage": "Codigo do Municipio informado e invalido."')
				::SetResponse('}')*/
				SetRestFault( 5, "O Codigo do Municipio informado e invalido." )	
			
			EndIf	
					 	
		 	//+---------------------------------------------------------------+
			//| Valida se os campos Razao Social e Fantasia estao preenchidos |
			//+---------------------------------------------------------------+
			If Empty( oJson:A1_NOME ) .Or. Empty( oJson:A1_NREDUZ ) .Or. Empty( oJson:A1_END )
			
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Razao Social, Nome Fantasia ou Endereco nao informados."
			 	U_ZENA010(oJson:A1_NREDUZ,;	// Campos Chave
		 				 "CLIENTE",;		// Rotina executada
		 				 Date(),;			// Data da execucao
		 				 Time(),;			// Hora da execucao
		 				 "Campos Vazios",;	// Mensagem resumida
		 				 cMsg,;			// Mensagem detalhada
		 				 "POST",;			// Tipo de operacao
				 	 	 "2",;			// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)			// Estrutura Json enviada na requisicao		 				 
	
				lOK := .F.
				/*::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
				::SetResponse('}')*/
				SetRestFault( 7, "Razao Social, Nome Fantasia ou Endereco nao informados." )	
				
			EndIf		

			While nInd < nLockTime .and. !GlbLock() // Ativar o semaforo
        		ConOut('Instância aguardando, tentativa ' + AllTrim(str(nInd)))
        		sleep(500) // 500 milissegungos
        		nInd++
    		EndDo

			// Valida se o CNPJ/CPF já foi cadastrado
			If oJson:A1_PAIS <> '105'
				dbSelectArea("SA1")
				dbSetOrder(3)//SA1_FILIAL+SA1_CGC
				If dbSeek( xFilial("SA1") + oJson:A1_CGC )
					cMsg := "CNPJ/CPF ja cadastrado."
					U_ZENA010(oJson:A1_NREDUZ,;					// Campos Chave
							 "CLIENTE",;						// Rotina executada
							 Date(),;							// Data da execucao
							 Time(),;							// Hora da execucao
							 "Codigo do municipio invalido",;	// Mensagem resumida
							 cMsg,;							// Mensagem detalhada
							 "POST",;							// Tipo de operacao
					 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
					 	 	 cBody)	 						// Estrutura Json enviada na requisicao						 

					lOK := .F.
					SetRestFault( 8, "O CPF/CNPJ ja cadastrado." )	
				EndIf 
			EndIf 
		EndIf
			
		If lOK// Se todas as validacoes acima estiverem OK

          	// Elimina caracteres especiais e gráficos dos campos
   		  	__Nome_Cliente := DecodeUTF8(oJson:A1_NOME)
			__Nome_Cliente := U_TRATA_CARACTER_ESP(__Nome_Cliente   , .F., .T., .T.,.T.,.T.) // String, .-/\, CHR(13), CHR(9), Caracteres especiais, UpperCase
        
			__Ende_Cliente := DecodeUTF8(oJson:A1_END)
        	__Ende_Cliente := U_TRATA_CARACTER_ESP(__Ende_Cliente   , .F., .T., .T.,.T.,.T.)

			__City_Cliente := DecodeUTF8(oJson:A1_MUN)
			__City_Cliente := U_TRATA_CARACTER_ESP(__City_Cliente   , .F., .T., .T.,.T.,.T.)

			__Nome_Reduzid := DecodeUTF8(oJson:A1_NREDUZ)
			__Nome_Reduzid := U_TRATA_CARACTER_ESP(__Nome_Reduzid   , .F., .T., .T.,.T.,.T.)

			__Bairro       := DecodeUTF8(oJson:A1_BAIRRO)
			__Bairro       := U_TRATA_CARACTER_ESP(__Bairro         , .F., .T., .T.,.T.,.T.)
			
			__Cep          := U_TRATA_CARACTER_ESP(oJson:A1_CEP     , .T., .F., .F.,.F.,.F.)

		   	aAdd( aVetor, {"A1_NOME"    ,  __Nome_Cliente 	             , Nil} ) // Nome   // Luciano S. de Souza - 27/12/2017 - Vem com  um espaço em branco   no inicio do nome,  e isso não é permitido pelo PTH
		   	aAdd( aVetor, {"A1_PESSOA"	, oJson:A1_PESSOA	 	         , Nil} ) // Fisica/Juridica
		   	aAdd( aVetor, {"A1_END"	    , __Ende_Cliente 	             , Nil} ) // Endereco
		   	aAdd( aVetor, {"A1_NREDUZ"	, __Nome_Reduzid                 , Nil} ) // Nome Reduz.
		   	aAdd( aVetor, {"A1_BAIRRO"	, __Bairro       				 , Nil} ) // Bairro
		   	aAdd( aVetor, {"A1_TIPO"   	, oJson:A1_TIPO	 		         , Nil} ) // Tipo			
		   	aAdd( aVetor, {"A1_EST"	    , Upper( oJson:A1_EST )	         , Nil} ) // Estado
		   	aAdd( aVetor, {"A1_ESTADO"	, Upper( oJson:A1_ESTADO )       , Nil} ) // Nome do Estado do Fornecedor
		   	aAdd( aVetor, {"A1_CEP"	    , __Cep                          , Nil} ) // Cep		

		   	dbSelectArea("CC2")
		   	dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
		   	dbSeek( xFilial("CC2") + oJson:A1_EST + oJson:A1_COD_MUN )

		   	aAdd( aVetor, {"A1_COD_MUN"	, oJson:A1_COD_MUN 	, Nil} ) // Codigo do Municipio

		   	If Upper( oJson:A1_EST ) == "EX"
				  aAdd( aVetor, {"A1_MUN"	, __City_Cliente 		, Nil} ) // Nome do Municipio
		   	EndIf
						
           // Elimina caracteres especiais e gráficos dos campos
   		   __Inscr_Municipal := U_TRATA_CARACTER_ESP(oJson:A1_INSCRM, .T., .F., .F.,.F.,.F.)

		   aAdd( aVetor, {"A1_DDD"	    , oJson:A1_DDD		, Nil} ) // DDD
		   aAdd( aVetor, {"A1_TEL"	    , oJson:A1_TEL		, Nil} ) // Telefone			
		   aAdd( aVetor, {"A1_CGC"	    , oJson:A1_CGC		, Nil} ) // CNPJ/CPF
		   aAdd( aVetor, {"A1_INSCR"	, oJson:A1_INSCR	, Nil} ) // Insc. Estadual
		   aAdd( aVetor, {"A1_INSCRM"	, __Inscr_Municipal , Nil} ) // Insc. Municipal			   
 		   aAdd( aVetor, {"A1_PAIS"	    , oJson:A1_PAIS		, Nil} ) // Pais 
		   aAdd( aVetor, {"A1_RECISS"	, oJson:A1_RECISS	, Nil} ) // Recolhe ISS
		   aAdd( aVetor, {"A1_CODPAIS"	, oJson:A1_CODPAIS	, Nil} ) // Codigo do Pais			
		   aAdd( aVetor, {"A1_TPESSOA"	, oJson:A1_TPESSOA	, Nil} ) // Tipo Pessoa
		   aAdd( aVetor, {"A1_HPAGE"	, oJson:A1_HPAGE	, Nil} ) // Home Page
		   aAdd( aVetor, {"A1_MSBLQL"	, oJson:A1_MSBLQL	, Nil} ) // Bloqueado?
		   aAdd( aVetor, {"A1_ZENIMP"	, oJson:A1_ZENIMP	, Nil} ) // Controle de gravacao
		   aAdd( aVetor, {"A1_ZENINCL"	, oJson:A1_ZENINCL	, Nil} ) 
		   aAdd( aVetor, {"A1_ZENCRM"	, oJson:A1_ZENCRM	, Nil} )
		   aAdd( aVetor, {"A1_ZENINTE"	, oJson:A1_ZENINTE	, Nil} ) // Codigo de integracao CRM 
		   aAdd( aVetor, {"A1_INCISS"	, "S"			 	, Nil} ) // ISS no Preço
		   aAdd( aVetor, {"A1_RECINSS"	, "S"			 	, Nil} ) // Recolhe INSS
		   aAdd( aVetor, {"A1_RECCOFI"	, "S"			 	, Nil} ) // Rec.COFINS
		   aAdd( aVetor, {"A1_RECCSLL"	, "S"			 	, Nil} ) // Rec.CSLL
		   aAdd( aVetor, {"A1_RECPIS"	, "S"			 	, Nil} ) // Rec.PIS
			
		   lMsErroAuto    := .F.
		   lAutoErrNoFile := .T.						
		   MSExecAuto( {|x,y| Mata030(x,y)},aVetor,3 ) //3- Inclusão, 4- Alteração, 5- Exclusão
			
		   If lMsErroAuto
			
			  aMsg := GetAutoGRLog()
			  aEval(aMsg,{|x| cErrorLog += x + CRLF })
			  ConOut(cErrorLog)

		      //+--------------------------------------------+
			  //| Grava o processamento em uma tabela de LOG |
			  //+--------------------------------------------+
	 		  cMsg := "Erro ao incluir. Verifique o Log de Integracao."		 	
			  U_ZENA010( oJson:A1_NREDUZ,;	// Campos Chave
					     "CLIENTE",;		// Rotina executada
					     Date(),;			// Data da execucao
					     Time(),;			// Hora da execucao
					     cMsg,;				// Mensagem resumida
					     cErrorLog,;		// Mensagem detalhada
					     "POST",;			// Tipo de operacao
			 	 	     "2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	 	     cBody)	 			// Estrutura Json enviada na requisicao						 
		 		
			  /*::SetResponse('{')
			  ::SetResponse('"errorCode": "8",')
			  ::SetResponse('"errorMessage": "Erro ao incluir o cliente. Verifique o Log de Integracao do Protheus."')
			  ::SetResponse('}')*/
			  lOK := .F.
			  SetRestFault( 8, "Erro ao incluir o cliente. Verifique o Log de Integracao do Protheus." )					
										 		
		   Else

			  //+--------------------------------------------+
	 		  //| Grava o processamento em uma tabela de LOG |
	 		  //+--------------------------------------------+
			  U_ZENA010(oJson:A1_NREDUZ,;				// Campos Chave
					 "CLIENTE",;						// Rotina executada
					 Date(),;							// Data da execucao
					 Time(),;							// Hora da execucao
					 "Cliente incluido com sucesso",;	// Mensagem resumida
					 "Cliente incluido com sucesso.",;	// Mensagem detalhada
					 "POST",;							// Tipo de operacao
			 	 	 "1",;							    // Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	      cBody)	 						// Estrutura Json enviada na requisicao
				 	      
			  //+----------------------------------------+
			  //|Se filial compartilhada retorna 0 senao | 
			  //|a filial                                |
			  //+----------------------------------------+
			  If Empty( SA1->A1_FILIAL )
			 	 cA1Fil := "0"
			  Else
			 	 cA1Fil := SA1->A1_FILIAL
			  EndIf
										
			  ::SetResponse('{')
			  ::SetResponse('"errorCode": "9",')
			  ::SetResponse('"errorMessage": "Cliente incluido com sucesso.",')
			  //::SetResponse('"id_protheus": ' + CHR(34) + cA1Fil + "|" + SA1->A1_COD + "|" + SA1->A1_LOJA + CHR(34))
			  ::SetResponse('"id_protheus": ' + CHR(34) + SA1->A1_COD + CHR(34))				
			  ::SetResponse('}')				
				
		   EndIf
		   
		   GlbUnlock() // Liberar o semaforo									
	   EndIf
		
   Else

		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMsg += cBody
		
		//+--------------------------------------------+
		//| Grava o processamento em uma tabela de LOG |
		//+--------------------------------------------+
		U_ZENA010("",;								// Campos Chave
				 "CLIENTE",;							// Rotina executada
				 Date(),;								// Data da execucao
				 Time(),;								// Hora da execucao
				 "Nao foi possivel converter o Json",;	// Mensagem resumida
				 cMsg,; 								// Mensagem detalhada
				 "POST",;								// Tipo de operacao				 
				 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 cBody)	 							// Estrutura Json enviada na requisicao				 

/*		::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
		
		lOK := .F.
		SetRestFault( 10, "Nao foi possivel processa a estrutura Json." ) 						
						
	EndIf
	
Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo PUT ³ Autor ³ Denis Rodrigues ³ Data ³   11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para alteracao de entidades no Cadastro de Clientes ³±±
±±³          ³ do Protheus                                                ³±±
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
WSMETHOD PUT WSRECEIVE NULLPARAM WSSERVICE ZENCLIENTE

	Local lOK			:= .T.
	Local cBody		:= ::GetContent()
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cA1Fil		:= ""
	Local cCodCli		:= ""
	Local cCodLoja	:= ""
	Local cAliasT		:= GetNextAlias()
	Local cQuery		:= ""
	Local aVetor		:= {}
	Local oJson
	Local aCep 
	Local cCep
	
	Private lMsErroAuto := .F.
	
	ConOut("EXECUTANDO PUT CLIENTE")
	ConOut( cBody )

	::SetContentType("application/json")	// define o tipo de retorno do método
		 

	//Luciano S. de Souza - 25/01/2017 - 15:30
	If ( File( "XX4010.DTC" )  .or.  File( "XX4010.CDX" ) )  .OR.  ( File( "xx4010.dtc" )  .or.  File( "xx4010.cdx" ) )

		FErase( "XX4010.DTC" )
		FErase( "XX4010.CDX" )
		QOut( "[INFO][ZENVIA] [ZENCLIENTE PUT FERASE XX4]" )
		
	Endif
	
	If FWJsonDeserialize(cBody,@oJson)//Converte a estrutura jSon em Objeto ADVPL
	
		//+-----------------------------------------------------------+
		//| Validacao dos campos obrigatorios do cadastro de clientes |
		//+-----------------------------------------------------------+
		If	Empty( oJson:A1_FILIAL )	.Or.	Empty( oJson:A1_NOME )		.Or. Empty( oJson:A1_PESSOA )	.Or. ;
			Empty( oJson:A1_END )		.Or.	Empty( oJson:A1_NREDUZ )	.Or. Empty( oJson:A1_BAIRRO )	.Or. ;
			Empty( oJson:A1_TIPO )		.Or.	Empty( oJson:A1_CEP )		.Or. Empty( oJson:A1_PAIS )		.Or. ;
			Empty( oJson:A1_RECISS )	.Or.	Empty( oJson:A1_CODPAIS )	.Or. Empty( oJson:A1_ZENINTE )	.Or. ;
			Empty( oJson:A1_MSBLQL )	.Or.	Empty( oJson:A1_ZENIMP ) 

			/*::SetResponse('{')
			::SetResponse('"errorCode": "11",')
			::SetResponse('"errorMessage": "Campos obrigatorios nao preenchidos."')
			::SetResponse('}')*/			
			
			lOK := .F.
			SetRestFault( 11, "Campos obrigatorios nao preenchidos." )
			
	 		//+--------------------------------------------+
		 	//| Grava o processamento em uma tabela de LOG |
		 	//+--------------------------------------------+
			cMsg := "Existem campos obrigatorios que nao foram preenchidos." + CRLF
			cMsg += "Verifique na estrutura passada se os campos abaixo possuem conteudo:" + CRLF
			cMsg += "A1_FILIAL" 	+ CRLF
        	cMsg += "A1_NOME" 		+ CRLF
        	cMsg += "A1_PESSOA" 	+ CRLF
        	cMsg += "A1_END" 		+ CRLF
        	cMsg += "A1_NREDUZ" 	+ CRLF
        	cMsg += "A1_BAIRRO" 	+ CRLF
        	cMsg += "A1_TIPO" 		+ CRLF
	       	cMsg += "A1_CEP"		+ CRLF
        	cMsg += "A1_PAIS"		+ CRLF
        	cMsg += "A1_RECISS"	+ CRLF
        	cMsg += "A1_CODPAIS"	+ CRLF
        	cMsg += "A1_MSBLQL"	+ CRLF
        	cMsg += "A1_ZENIMP"	+ CRLF
        	cMsg += "A1_ZENINTE"	+ CRLF
			
			U_ZENA010( oJson:A1_COD,;						// Campos Chave
					 "CLIENTE",;							// Rotina executada
					 Date(),;								// Data da execucao
					 Time(),;								// Hora da execucao
					 "Campos obrigatorios nao preenchidos",;	// Mensagem resumida
					 cMsg,;								// Mensagem detalhada
					 "PUT",;								// Tipo de operacao
				 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 cBody)	 							// Estrutura Json enviada na requisicao
				 	 					 
		Else
				
			//+--------------------------------------------+
			//| Controle da filial compartilhada/exclusiva |
			//+--------------------------------------------+
			If AllTrim( oJson:A1_FILIAL ) == "0"
				cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
			Else
				cA1Fil := PadR( oJson:A1_FILIAL, TamSX3("A1_FILIAL")[01] )
			EndIf

			//+------------------------------------------------------------------+
			//| Encontra o codigo do cliente e loja a partir do campo A1_ZENINTE |
			//+------------------------------------------------------------------+
			cQuery := " SELECT A1_COD,"
			cQuery += "        A1_LOJA"
			cQuery += " FROM "+RetSQLName("SA1")
			cQuery += " WHERE A1_FILIAL = '" + cA1Fil + "'"
			cQuery += "   AND A1_ZENINTE = '" + cValToChar( oJson:A1_ZENINTE ) + "'"
			cQuery += "   AND D_E_L_E_T_ <>'*'" 
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasT,.F.,.T. )
			
			If ( cAliasT )->( !Eof() )
			
				cCodCli := ( cAliasT )->A1_COD
				cCodLoja:= ( cAliasT )->A1_LOJA
				
			Else

/*				::SetResponse('{')
				::SetResponse('"errorCode": "1",')
				::SetResponse('"errorMessage": "Codigo interno nao encontrado na tabela de clientes."')
				::SetResponse('}')*/

				lOK := .F.
				SetRestFault( 1, "Codigo interno nao encontrado na tabela de clientes." )				
				
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				cMsg :=  " Foi realizada sem sucesso uma busca pelo cliente com o numero " + cValToChar( oJson:A1_ZENINTE ) + "." + CRLF
				cMsg += "Informar um codigo existente vinculado ao cliente. " 
				U_ZENA010(cValToChar( oJson:A1_ZENINTE ),;	// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Codigo Interno nao encontrado",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "PUT",;							// Tipo de operacao
				 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 						// Estrutura Json enviada na requisicao
				 	 	 						 			
			EndIf
			( cAliasT )->( dbCloseArea() )					
					
			//+----------------------------------+
			//| Valida o campo pessoa do cliente |
			//+----------------------------------+
			If !AllTrim( oJson:A1_PESSOA ) $ "FJ"
			
				cMsg := "A informacao do campo tipo de pessoa do cliente esta invalida."
				U_ZENA010(cCodCli + cCodLoja,;					// Campos Chave
						 "CLIENTE",;							// Rotina executada
						 Date(),;								// Data da execucao
						 Time(),;								// Hora da execucao
						 "Tipo de pessoa do Cliente invalido",;	// Mensagem resumida
						 cMsg,;								// Mensagem detalhada
						 "PUT",;								// Tipo de operacao
				 	 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 							// Estrutura Json enviada na requisicao						 
				
				lOK := .F.
				SetRestFault( 2, "O Tipo de pessoa do Cliente invalido." )				
/*				::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "O Tipo de pessoa do Cliente invalido."')
				::SetResponse('}')*/
			
			EndIf
		
			//+--------------------------+
			//| Valida o Tipo do cliente |
			//+--------------------------+
			If !AllTrim( oJson:A1_TIPO ) $ "FLRSX"
	
				cMsg := "A informacao do campo tipo do cliente esta invalida."
				U_ZENA010(cCodCli + cCodLoja,;			// Campos Chave
						 "CLIENTE",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Tipo do cliente invalido",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "PUT",;						// Tipo de operacao
				 	 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	 	 cBody)	 					// Estrutura Json enviada na requisicao						 			
			
				lOK := .F.
				SetRestFault( 2, "O Tipo do Cliente invalido." )				
/*				::SetResponse('{')
				::SetResponse('"errorCode": "2",')
				::SetResponse('"errorMessage": "O Tipo do Cliente invalido."')
				::SetResponse('}')*/				
			
			EndIf
	
			//+-----------------------------+
			//| Valida se o estado e valido |
			//+-----------------------------+
			dbSelectArea("SX5")
			dbSetOrder(1)//X5_TABELA+X5_CHAVE
			If !dbSeek( xFilial("SX5") + "12" + oJson:A1_EST )
			
				cMsg := "O Estado informado na estrutura esta invalido."
				U_ZENA010( cCodCli + cCodLoja,;			// Campos Chave
						 "CLIENTE",;					// Rotina executada
						 Date(),;						// Data da execucao
						 Time(),;						// Hora da execucao
						 "Estado informado invalido",;	// Mensagem resumida
						 cMsg,;						// Mensagem detalhada
						 "PUT",;						// Tipo de operacao
				 	 	 "2",;						// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 					// Estrutura Json enviada na requisicao						 
										
				lOK := .F.
				SetRestFault( 4, "Estado informado invalido." )				
/*				::SetResponse('{')
				::SetResponse('"errorCode": "4",')
				::SetResponse('"errorMessage": "Estado informado invalido."')
				::SetResponse('}')*/				
			
			EndIf		
		
			//+-----------------------------------------+
			//| Valida o codigo do municipio do cliente |
			//+-----------------------------------------+
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			If !dbSeek( xFilial("CC2") + oJson:A1_EST + oJson:A1_COD_MUN )
			
				cMsg := "Codigo do municipio do cliente e invalida."
				U_ZENA010(cCodCli + cCodLoja,;				// Campos Chave
						 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Codigo do municipio invalido",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "PUT",;							// Tipo de operacao
				 	 	 "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 						// Estrutura Json enviada na requisicao						 
				
				lOK := .F.
				SetRestFault( 5, "Codigo do Municipio informado e invalido." )				
/*				::SetResponse('{')
				::SetResponse('"errorCode": "5",')
				::SetResponse('"errorMessage": "Codigo do Municipio informado e invalido."')
				::SetResponse('}')*/
							
			EndIf	
				
			 	
		 	//+---------------------------------------------------------------+
			//| Valida se os campos Razao Social e Fantasia estao preenchidos |
			//+---------------------------------------------------------------+
			If Empty( oJson:A1_NOME ) .Or. Empty( oJson:A1_NREDUZ ) .Or. Empty( oJson:A1_END )
			
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
		 		cMsg := "Razao Social, Nome Fantasia ou Endereco nao informados."
			 	U_ZENA010( cCodCli + cCodLoja,;	// Campos Chave
		 				 "CLIENTE",;			// Rotina executada
		 				 Date(),;				// Data da execucao
		 				 Time(),;				// Hora da execucao
		 				 "Campos Vazios",;		// Mensagem resumida
		 				 cMsg,;				// Mensagem detalhada
		 				 "PUT",;				// Tipo de operacao
				 	 	 "2",;				// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 			// Estrutura Json enviada na requisicao		 				 
	
				lOK := .F.
				SetRestFault( 7, "Razao Social, Nome Fantasia ou Endereco nao informados." )				
				/*::SetResponse('{')
				::SetResponse('"errorCode": "7",')
				::SetResponse('"errorMessage": "Razao Social, Nome Fantasia ou Endereco nao informados."')
				::SetResponse('}')*/
				
			EndIf
		
		EndIf		 		
			
		If lOK

            // Elimina caracteres especiais e gráficos dos campos
   		  	__Nome_Cliente := DecodeUTF8(oJson:A1_NOME)
			__Nome_Cliente := U_TRATA_CARACTER_ESP(__Nome_Cliente   , .F., .T., .T.,.T.,.T.) // String, .-/\, CHR(13), CHR(9), Caracteres especiais, UpperCase
        
			__Ende_Cliente := DecodeUTF8(oJson:A1_END)
        	__Ende_Cliente := U_TRATA_CARACTER_ESP(__Ende_Cliente   , .F., .T., .T.,.T.,.T.)

			__City_Cliente := DecodeUTF8(oJson:A1_MUN)
			__City_Cliente := U_TRATA_CARACTER_ESP(__City_Cliente   , .F., .T., .T.,.T.,.T.)

			__Nome_Reduzid := DecodeUTF8(oJson:A1_NREDUZ)
			__Nome_Reduzid := U_TRATA_CARACTER_ESP(__Nome_Reduzid   , .F., .T., .T.,.T.,.T.)

			__Bairro       := DecodeUTF8(oJson:A1_BAIRRO)
			__Bairro       := U_TRATA_CARACTER_ESP(__Bairro         , .F., .T., .T.,.T.,.T.)
			
			__Cep          := U_TRATA_CARACTER_ESP(oJson:A1_CEP     , .T., .F., .F.,.F.,.F.)

			aAdd( aVetor, {"A1_FILIAL"	, cA1Fil			 	 , Nil} ) // Filial
			aAdd( aVetor, {"A1_COD"	    , cCodCli	 		 	 , Nil} ) // Codigo
			aAdd( aVetor, {"A1_LOJA"	, cCodLoja 		 		 , Nil} ) // Loja
			aAdd( aVetor, {"A1_NOME"	, __Nome_Cliente         , Nil} ) // Nome
			aAdd( aVetor, {"A1_PESSOA"	, oJson:A1_PESSOA	 	 , Nil} ) // Fisica/Juridica
			aAdd( aVetor, {"A1_END"	    , __Ende_Cliente         , Nil} ) // Endereco
			aAdd( aVetor, {"A1_NREDUZ"	, __Nome_Reduzid         , Nil} ) // Nome Reduz.
			aAdd( aVetor, {"A1_BAIRRO"	, __Bairro               , Nil} ) // Bairro
			aAdd( aVetor, {"A1_TIPO"	, oJson:A1_TIPO	 		 , Nil} ) // Tipo			
			aAdd( aVetor, {"A1_EST"	    , Upper( oJson:A1_EST )	 , Nil} ) // Estado
			aAdd( aVetor, {"A1_ESTADO"	, Upper( oJson:A1_ESTADO), Nil} ) // Nome do Estado do Fornecedor
			aAdd( aVetor, {"A1_CEP"	    , __Cep 		         , Nil} ) // Cep		
			
			dbSelectArea("CC2")
			dbSetOrder(1)//CC2_FILIAL+CC2_EST+CC2_CODMUN
			dbSeek( xFilial("CC2") + oJson:A1_EST + oJson:A1_COD_MUN )
			aAdd( aVetor, {"A1_COD_MUN"	, oJson:A1_COD_MUN 		, Nil} ) // Codigo do Municipio
			
			If Upper( oJson:A1_EST ) == "EX"
				aAdd( aVetor, {"A1_MUN"	, __City_Cliente  		, Nil} ) // Nome do Municipio
			EndIf
			
            // Elimina caracteres especiais e gráficos dos campos
   		    __Inscr_Municipal := U_TRATA_CARACTER_ESP(oJson:A1_INSCRM, .T., .F., .F.,.F.,.F.)

			aAdd( aVetor, {"A1_DDD"	    , oJson:A1_DDD	 		    , Nil} ) // DDD
			aAdd( aVetor, {"A1_TEL"	    , oJson:A1_TEL	 		    , Nil} ) // Telefone			
			aAdd( aVetor, {"A1_CGC"	    , oJson:A1_CGC	 		    , Nil} ) // CNPJ/CPF
			aAdd( aVetor, {"A1_INSCR"	, oJson:A1_INSCR	 		, Nil} ) // Insc. Estadual
			aAdd( aVetor, {"A1_INSCRM"	, __Inscr_Municipal         , Nil} ) // Insc. Municipal
			aAdd( aVetor, {"A1_PAIS"	, oJson:A1_PAIS	 		    , Nil} ) // Pais
			aAdd( aVetor, {"A1_CODPAIS"	, oJson:A1_CODPAIS	 		, Nil} ) // Codigo do Pais			
			aAdd( aVetor, {"A1_TPESSOA"	, oJson:A1_TPESSOA	 		, Nil} ) // Tipo Pessoa
			aAdd( aVetor, {"A1_HPAGE"	, oJson:A1_HPAGE	 		, Nil} ) // Home Page
			aAdd( aVetor, {"A1_MSBLQL"	, oJson:A1_MSBLQL	 		, Nil} ) // Bloqueado?
			aAdd( aVetor, {"A1_ZENIMP"	, oJson:A1_ZENIMP	 		, Nil} ) // Controle de gravacao
			aAdd( aVetor, {"A1_ZENINCL"	, oJson:A1_ZENINCL	 		, Nil} ) 
			aAdd( aVetor, {"A1_ZENCRM"	, oJson:A1_ZENCRM	 		, Nil} )
			aAdd( aVetor, {"A1_ZENINTE"	, oJson:A1_ZENINTE	 		, Nil} ) // Codigo de integracao CRM 

			// Alterado em 12/05/2017 pra nao ajustar esses campos em uma alteração pelo CRM devido a clientes publicos - Bruna
			// aAdd( aVetor, {"A1_RECISS"	, oJson:A1_RECISS	 		, Nil} ) // Recolhe ISS
			// aAdd( aVetor, {"A1_INCISS"	, "S"			 		, Nil} ) // ISS no Preço
			
			// Alterado em 11/04/2017 pra nao ajustar esses campos em uma alteração pelo CRM
			//aAdd( aVetor, {"A1_RECINSS"	, "N"			 		, Nil} ) // Recolhe INSS
			//aAdd( aVetor, {"A1_RECCOFI"	, "N"			 		, Nil} ) // Rec.COFINS
			//aAdd( aVetor, {"A1_RECCSLL"	, "N"			 		, Nil} ) // Rec.CSLL
			//aAdd( aVetor, {"A1_RECPIS"	, "N"			 		, Nil} ) // Rec.PIS 
			
			// -->> Faltou ajustar o gatilho no  A1_SIMPNAC  pra  não  mudar
	 	
			lMsErroAuto    := .F.
			lAutoErrNoFile := .T.
			MSExecAuto( {|x,y| Mata030(x,y)},aVetor,4 ) //3- Inclusão, 4- Alteração, 5- Exclusão
		 		
			If lMsErroAuto
			
				aMsg := GetAutoGRLog()
				aEval(aMsg,{|x| cErrorLog += x + CRLF + CRLF })
				
		 		//+--------------------------------------------+
	 			//| Grava o processamento em uma tabela de LOG |
	 			//+--------------------------------------------+
				U_ZENA010( cCodCli + cCodLoja,;					// Campos Chave
						 "CLIENTE",;							// Rotina executada
						 Date(),;								// Data da execucao
						 Time(),;								// Hora da execucao
					 	 "Erro ao alterar. Verifique o Log.",;	// Mensagem resumida
					 	 cErrorLog,;							// Mensagem detalhada
					 	 "PUT",;								// Tipo de operacao
				 	 	 "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 							// Estrutura Json enviada na requisicao					 	 				
				
				lOK := .F.
				SetRestFault( 8, "Erro ao alterar o cliente. Verifique o Log de Integracao no Protheus." )
/*				::SetResponse('{')
				::SetResponse('"errorCode": "8",')
				::SetResponse('"errorMessage": "Erro ao alterar o cliente. Verifique o Log de Integracao no Protheus."')
				::SetResponse('}')*/
		 							
			Else
	
				//+--------------------------------------------+
		 		//| Grava o processamento em uma tabela de LOG |
		 		//+--------------------------------------------+
				cMsg := "Cliente "+ cCodCli +"-"+ cCodLoja + " alterado com sucesso."
				U_ZENA010(cCodCli + cCodLoja,;				// Campos Chave
			 			 "CLIENTE",;						// Rotina executada
						 Date(),;							// Data da execucao
						 Time(),;							// Hora da execucao
						 "Cliente alterado com sucesso",;	// Mensagem resumida
						 cMsg,;							// Mensagem detalhada
						 "PUT",;							// Tipo de operacao
				 	 	 "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  	 cBody)	 						// Estrutura Json enviada na requisicao						 

				::SetResponse('{')
				::SetResponse('"errorCode": "9",')
				::SetResponse('"errorMessage": "Cliente alterado com sucesso."')
				::SetResponse('}')				
							 									 		
			EndIf
																				
		EndIf
		
	Else
	
		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+		
		cMsg := "Nao foi possivel converter a estrutura Json em objeto. Verifique se a estrutura esta correta." + CRLF
		cMSg += cBody
		U_ZENA010( "",;								// Campos Chave
				  "CLIENTE",;							// Rotina executada
				  Date(),;							// Data da execucao
				  Time(),;							// Hora da execucao
				  "Nao foi possivel converter o Json",;	// Mensagem resumida
				  cMsg,; 								// Mensagem detalhada
				  "PUT",;								// Tipo de operacao
				  "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
				  cBody)	 							// Estrutura Json enviada na requisicao

		lOK := .F.
		SetRestFault( 10, "Nao foi possivel processar a estrutura Json." )				  				  

		/*::SetResponse('{')
		::SetResponse('"errorCode": "10",')
		::SetResponse('"errorMessage": "Nao foi possivel processar a estrutura Json."')
		::SetResponse('}')*/
					 			
	EndIf

Return( lOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Metodo DELETE ³ Autor ³ Denis Rodrigues ³ Data ³11/02/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Metodo para exclusao de entidades no Cadastro de Clientes ³±±
±±³          ³ do Protheus                                                ³±±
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
WSMETHOD DELETE WSRECEIVE A1_FILIAL,A1_COD,A1_LOJA WSSERVICE ZENCLIENTE

	Local lOK			:= .T.
	Local cMsg		:= ""
	Local cErrorLog 	:= ""
	Local cA1Fil		:= ""
	Local aVetor		:= {}
	Local oJson
	
	Private lMsErroAuto    := .F.
	Private lAutoErrNoFile := .T.
	
	ConOut("EXECUTANDO DELETE ZENCLIENTE")
	ConOUt( ::A1_FILIAL )
	ConOUt( ::A1_COD )
	ConOut( ::A1_LOJA )

	::SetContentType("application/json")	// define o tipo de retorno do método
	
	//+-------------------------------------------------+
 	//| Verifica se foi informado os parametros no link |
 	//+-------------------------------------------------+
	If Empty( ::A1_FILIAL ) .Or. Empty( ::A1_COD ) .Or. Empty( ::A1_LOJA )
		
		lOK := .F.

		//+--------------------------------------------+
 		//| Grava o processamento em uma tabela de LOG |
 		//+--------------------------------------------+
 		cMsg := "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros:"
 		cMsg += "A1_FILIAL + A1_COD + A1_LOJA"
 		
		U_ZENA010( "",;									// Campos Chave
				  "CLIENTE",;								// Rotina executada
				  Date(),;								// Data da execucao
				  Time(),;								// Hora da execucao
				  "Parametros necessarios nao informados",;	// Mensagem resumida
				  cMsg,;									// Mensagem detalhada
				  "DELETE",;								// Tipo de operacao
		 	 	  "2",;				                       // Tipo de ocorrencia (1 = OK, 2 = Erro)
		 	  	  "")	 			                       // Estrutura Json enviada na requisicao				  
 							
		/*::SetResponse('{')
		::SetResponse('"errorCode": "1",')
		::SetResponse('"errorMessage": "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros: A1_FILIAL + A1_COD + A1_LOJA "')
		::SetResponse('}')*/
		SetRestFault( 1, "Para realizar a exclusao de um cliente a chave deve ser informada nos parametros: A1_FILIAL + A1_COD + A1_LOJA" )				
		
	Else
	
		//+------------------------------------------------+
		//| Testa o campo Filial - Compartilhado/Exclusivo |
		//+------------------------------------------------+
		If AllTrim( ::A1_FILIAL ) == "0"
			cA1Fil := Space( TamSX3("A1_FILIAL")[01] )
		Else
			cA1Fil := AllTrim( ::A1_FILIAL )
		EndIf
	
		//+------------------------------+
		//| Verifica se existe o cliente |
		//+------------------------------+	
		dbSelectArea("SA1")
		dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
		If !dbSeek( PadR( cA1Fil, TamSX3("A1_FILIAL")[01] ) + ::A1_COD + ::A1_LOJA )
			
			lOK := .F.		
			SetRestFault( 2, "Cliente nao encontrado." )
			/*::SetResponse('{')
			::SetResponse('"errorCode": "2",')
			::SetResponse('"errorMessage": "Cliente nao encontrado."')
			::SetResponse('}')*/
		
		 	//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
			cMsg := "Nao foi possivel localizar um cliente com a chave " + cA1Fil +"-"+ ::A1_COD +"-"+ ::A1_LOJA + " a exclusao nao foi realizada."
			 					
			U_ZENA010( cA1Fil + ::A1_COD + ::A1_LOJA,;	// Campos Chave
				 	  "CLIENTE",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  "Cliente nao encontrado",;		// Mensagem resumida
					  cMsg,;							// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
			 	 	  "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 	  	  "")	 						// Estrutura Json enviada na requisicao					  
			 					
		EndIf
		 					
	EndIf		
		 							 			 							 	
	If lOK// Se estiver tudo OK com as validacoes
	
		aAdd( aVetor, {"A1_FILIAL"	, cA1Fil		, Nil } ) // Filial
		aAdd( aVetor, {"A1_COD"   	, ::A1_COD	, Nil } ) // Codigo
		aAdd( aVetor, {"A1_LOJA"	, ::A1_LOJA	, Nil } ) // Loja
	 	
		lMsErroAuto    := .F.
		lAutoErrNoFile := .T.
		MSExecAuto( {|x,y| Mata030(x,y)},aVetor,5 ) //3- Inclusão, 4- Alteração, 5- Exclusão
	 		
		If lMsErroAuto
			
			aMsg := GetAutoGRLog()
			aEval(aMsg,{|x| cErrorLog += x + CRLF + CRLF })
		 		
			//+--------------------------------------------+
	 		//| Grava o processamento em uma tabela de LOG |
	 		//+--------------------------------------------+
	 		cMsg := "Erro na exclusao do cliente. Verifique o Log de Integracao do Protheus."
			U_ZENA010( cA1Fil + ::A1_COD + ::A1_LOJA,;	// Campos Chave
					  "CLIENTE",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  cMsg,;							// Mensagem resumida
					  cErrorLog,;						// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
				 	  "2",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  "")	 						// Estrutura Json enviada na requisicao					  
					  
			/*::SetResponse('{')
			::SetResponse('"errorCode": "3",')
			::SetResponse('"errorMessage": "Erro na exclusao do cliente. Verifique o Log de Integracao do Protheus."')
			::SetResponse('}')*/
			lOK := .F.
			SetRestFault( 3, "Erro na exclusao do cliente. Verifique o Log de Integracao do Protheus." )				
				
		Else

			//+--------------------------------------------+
 			//| Grava o processamento em uma tabela de LOG |
 			//+--------------------------------------------+
			cMsg := "Cliente " + cA1Fil + ::A1_COD + ::A1_LOJA + " excluido com sucesso."
			U_ZENA010( cA1Fil + ::A1_COD + ::A1_LOJA,;	// Campos Chave
					  "CLIENTE",;						// Rotina executada
					  Date(),;						// Data da execucao
					  Time(),;						// Hora da execucao
					  "Cliente excluido com sucesso",;	// Mensagem resumida
					  cMsg,;							// Mensagem detalhada
					  "DELETE",;						// Tipo de operacao
				 	  "1",;							// Tipo de ocorrencia (1 = OK, 2 = Erro)
				 	  "")	 						// Estrutura Json enviada na requisicao					  
		 						
			::SetResponse('{')
			::SetResponse('"errorCode": "4",')
			::SetResponse('"errorMessage": "Cliente excluido com sucesso."')
			::SetResponse('}')						
		 		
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

