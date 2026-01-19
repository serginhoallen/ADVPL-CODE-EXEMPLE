#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

WSRESTFUL clientes DESCRIPTION "Classe para os Clientes"

WSDATA count AS INTEGER
WSDATA startIndex AS INTEGER


WSMETHOD GET DESCRIPTION "Retorno de parametros para os Clientes" WSSYNTAX "/clientes || /clientes/{id}"


END WSRESTFUL


//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
//Â EXEMPLO DE GET (REST/SERVER)				  Â
//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ

WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE clientes
	
	LOCAL 	i
	LOCAL   sQry   		:=  ""
	LOCAL 	RetProd  	:= 	{}
	
	//DEFINE O TIPO DE ROTORNO
	::SetContentType("application/json")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â   EXEMPLO DE URL: http://localhost:8080/clientes/aURLParms[1]/aURLParms[2]         Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â - Essa função foi desenvolvida para retornar os clientes atraves do código do	   Â
	//Â cliente + loja do cliente                                                          Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â - PARAMETROS 																	   Â
	//Â - -------------------------------------------------------------------------------- Â
	//Â - PARAMETRO 1 DA URI (É O CODIGO DO CLIENTE + LOJA )							   Â
	//Â - PARAMETRO 2 DA URI (É O CODIGO DO ULTIMO REGISTRO RETORNADO {DEFAULT É 1} )      Â
	//Â - -------------------------------------------------------------------------------- Â
	//Â - OBS : 																		   Â
	//Â 	   A CONSULTA RETORNARÁ NO MAX 500 REGISTROS POR VEZ, CASO NÃO SEJA INFORMADO  Â
	//Â NENHUM PARAMETRO, A CONSULTA RETORNARA NAO RETORNARA NENHUM 					   Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	
	If Len(::aURLParms) > 0
		//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
		//Â VERIFICA SE HÁ APENAS UM PARAMETRO, POISE HOUVER DOIS PRECISA RESULTAR OS PROXIMOS   Â
		//Â DO CADASTRO DE PRODUTO APARTIR DO SEGUNDO PARAMETRO DA URI                           Â
		//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
		IF Len(::aURLParms) > 1
			
			IF ::aURLParms[1] != "ultimo"
				::SetResponse('{"cod_erro":102, "desc_erro":"PARAMETRO 1 INCORRETO!"}')
			ELSE
				
				sQry  := ""
				//					 [1]    [2]      [3]       [4]       [5]                   [6]          [7]        [8]     [9]     [10]       [11]       [12]      [13]  [14]      [15]
				sQry  += " SELECT A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_END, (A1_DDD+A1_TEL) AS TEL, A1_CONTATO, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG, A1_VEND, A1_CGC  , A1_CEP, R_E_C_N_O_"
				sQry  += "  FROM "+RETSQLNAME("SA1")+" WHERE D_E_L_E_T_ = '' AND  R_E_C_N_O_  > "+::aURLParms[2]
				RetCli 	:=  U_Qry2Array( sQry )
				conout(sQry)
				IF LEN(RetCli) > 0
					//RETORNA NO MAXIMO 500 REGISTROS
					IF LEN( RetCli	) > 500
						//MOSTRA SO 500
						DEFAULT ::startIndex := 1
						
						::SetResponse('[')
						For i := 1 TO 500
							
							If i > ::startIndex
								::SetResponse(',')
							EndIf
							
								
							//MONTA O JSON DE RETORNO
							sJson   :=''
							sJson 	+='{'
							sJson 	+='"cod_cliente": "' +ALLTRIM( RetCli[i][1] ) +'",' 			//A1_COD
							sJson 	+='"loja_cliente": "'+ALLTRIM( RetCli[i][2] ) +'",'			//A1_LOJA
							sJson 	+='"nome": "'        +ALLTRIM( RetCli[i][3] ) +'",' 				//A1_NOME
							sJson 	+='"nome_reduz": "'  +ALLTRIM( RetCli[i][4] ) +'",'  			//A1_NREDUZ
							sJson 	+='"endereco": "'    +ALLTRIM( RetCli[i][5] ) +'",'             //A1_END
							sJson 	+='"telefone": "'    +ALLTRIM( RetCli[i][6] ) +'",'            //(A1_DDD+A1_TEL)
							sJson 	+='"contato": "'     +ALLTRIM( RetCli[i][7] ) +'",'             //A1_CONTATO
							sJson 	+='"complemento": "' +ALLTRIM( RetCli[i][8] ) +'",'             //A1_COMPLEM
							sJson 	+='"municipio": "'   +ALLTRIM( RetCli[i][9] ) +'",'             //A1_MUN
							sJson 	+='"estado": "'      +ALLTRIM( RetCli[i][10] ) +'",'             //A1_EST
							sJson 	+='"latitude": "'    +ALLTRIM( RetCli[i][11] ) +'",'             //A1_DLATI
							sJson 	+='"longitude": "'   +ALLTRIM( RetCli[i][12] ) +'",'             //A1_DLONG
							sJson 	+='"vendedor": "'    +ALLTRIM( RetCli[i][13] ) +'",'             //A1_VEND
							sJson 	+='"cgc": "'         +ALLTRIM( RetCli[i][14] ) +'",'             //A1_CGC
							sJson 	+='"cep": "'         +ALLTRIM( RetCli[i][15] ) +'",'                 //A1_CEP
							sJson 	+='"ultimo":' + CVALTOCHAR( RetCli[i][16] )                 //R_E_C_N_O_
							sJson 	+='}'
							
							::SetResponse( sJson )
							
						Next
						
						::SetResponse(']')
						
					ELSE
						DEFAULT ::startIndex := 1
						
						::SetResponse('[')
						For i := 1 TO LEN( RetCli )
							If i > ::startIndex
								::SetResponse(',')
							EndIf
							//MONTA O JSON DE RETORNO
							sJson   :=''
							sJson 	+='{'
							sJson 	+='"cod_cliente": "' +ALLTRIM( RetCli[i][1] ) +'",' 			//A1_COD
							sJson 	+='"loja_cliente": "'+ALLTRIM( RetCli[i][2] ) +'",'			//A1_LOJA
							sJson 	+='"nome": "'        +ALLTRIM( RetCli[i][3] ) +'",' 				//A1_NOME
							sJson 	+='"nome_reduz": "'  +ALLTRIM( RetCli[i][4] ) +'",'  			//A1_NREDUZ
							sJson 	+='"endereco": "'    +ALLTRIM( RetCli[i][5] ) +'",'             //A1_END
							sJson 	+='"telefone": "'    +ALLTRIM( RetCli[i][6] ) +'",'            //(A1_DDD+A1_TEL)
							sJson 	+='"contato": "'     +ALLTRIM( RetCli[i][7] ) +'",'             //A1_CONTATO
							sJson 	+='"complemento": "' +ALLTRIM( RetCli[i][8] ) +'",'             //A1_COMPLEM
							sJson 	+='"municipio": "'   +ALLTRIM( RetCli[i][9] ) +'",'             //A1_MUN
							sJson 	+='"estado": "'      +ALLTRIM( RetCli[i][10] ) +'",'             //A1_EST
							sJson 	+='"latitude": "'    +ALLTRIM( RetCli[i][11] ) +'",'             //A1_DLATI
							sJson 	+='"longitude": "'   +ALLTRIM( RetCli[i][12] ) +'",'             //A1_DLONG
							sJson 	+='"vendedor": "'    +ALLTRIM( RetCli[i][13] ) +'",'             //A1_VEND
							sJson 	+='"cgc": "'         +ALLTRIM( RetCli[i][14] ) +'",'             //A1_CGC
							sJson 	+='"cep": "'         +ALLTRIM( RetCli[i][15] ) +'",'                 //A1_CEP
							sJson 	+='"ultimo":' + CVALTOCHAR( RetCli[i][16] )                 //R_E_C_N_O_
							sJson 	+='}'
							
							::SetResponse( sJson )
						Next
						
						::SetResponse(']')
						
					ENDIF
				ELSE
					::SetResponse('{"cod_erro":103, "desc_erro":"CONSULTA NAO RETORNOU REGISTROS!"}')
				ENDIF
				
			ENDIF
			
		ELSE
			sQry  := ""
			//					 [1]    [2]      [3]       [4]       [5]                   [6]          [7]        [8]     [9]     [10]       [11]       [12]      [13]  [14]      [15]
			sQry  += " SELECT A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_END, (A1_DDD+A1_TEL) AS TEL, A1_CONTATO, A1_COMPLEM, A1_MUN, A1_EST, A1_DLATI, A1_DLONG, A1_VEND, A1_CGC  , A1_CEP, R_E_C_N_O_"
			sQry  += "  FROM "+RETSQLNAME("SA1")+" WHERE D_E_L_E_T_ = '' AND A1_COD = '"+SUBSTR(::aURLParms[1],1,6)+"' AND A1_LOJA = '"+SUBSTR(::aURLParms[1],7,2)+"'
			RetCli 	:=  U_Qry2Array( sQry )
			
			IF LEN(RetCli) > 0
				
				//MONTA O JSON DE RETORNO
				sJson   :=''
				sJson 	+='{'
				sJson 	+='"cod_cliente": "' +ALLTRIM( RetCli[1][1] ) +'",' 			//A1_COD
				sJson 	+='"loja_cliente": "'+ALLTRIM( RetCli[1][2] ) +'",'			//A1_LOJA
				sJson 	+='"nome": "'        +ALLTRIM( RetCli[1][3] ) +'",' 				//A1_NOME
				sJson 	+='"nome_reduz": "'  +ALLTRIM( RetCli[1][4] ) +'",'  			//A1_NREDUZ
				sJson 	+='"endereco": "'    +ALLTRIM( RetCli[1][5] ) +'",'             //A1_END
				sJson 	+='"telefone": "'    +ALLTRIM( RetCli[1][6] ) +'",'            //(A1_DDD+A1_TEL)
				sJson 	+='"contato": "'     +ALLTRIM( RetCli[1][7] ) +'",'             //A1_CONTATO
				sJson 	+='"complemento": "' +ALLTRIM( RetCli[1][8] ) +'",'             //A1_COMPLEM
				sJson 	+='"municipio": "'   +ALLTRIM( RetCli[1][9] ) +'",'             //A1_MUN
				sJson 	+='"estado": "'      +ALLTRIM( RetCli[1][10] ) +'",'             //A1_EST
				sJson 	+='"latitude": "'    +transform(RetCli[1][11],"@R 999.99999999999999") +'",'             //A1_DLATI
				sJson 	+='"longitude": "'   +transform(RetCli[1][12],"@R 999.99999999999999") +'",'             //A1_DLONG
				sJson 	+='"vendedor": "'    +ALLTRIM( RetCli[1][13] ) +'",'             //A1_VEND
				sJson 	+='"cgc": "'         +ALLTRIM( RetCli[1][14] ) +'",'             //A1_CGC
				sJson 	+='"cep": "'         +ALLTRIM( RetCli[1][15] ) +'"'                 //A1_CEP
				sJson 	+='}'
				
			
				::SetResponse( sJson )
			ELSE
				//MENSAGEM DE ERRO
				::SetResponse('{"cod_erro":101, "desc_erro":"CLIENTE NAO ENCONTRADO!"}')
			ENDIF
			
		ENDIF
		
	Else
		::SetResponse('{"cod_erro":104, "desc_erro":"PARAMETROS INVALIDOS PARA PESQUISA!!"}')
	EndIf
	
Return .T.


