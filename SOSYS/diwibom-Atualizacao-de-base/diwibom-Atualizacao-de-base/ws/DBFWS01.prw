#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"


WSRESTFUL bens DESCRIPTION "Classe para os Bens"

WSDATA count AS INTEGER
WSDATA startIndex AS INTEGER

WSMETHOD GET DESCRIPTION "Retorno de parametros para os bens" WSSYNTAX "/bens || /bens/{id}"

END WSRESTFUL


//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
//Â EXEMPLO DE GET (REST/SERVER)				  Â
//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ

WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE bens
	
	LOCAL 	i
	LOCAL   sQry   		:=  ""
	LOCAL 	RetProd  	:= 	{}
	
	//DEFINE O TIPO DE ROTORNO
	::SetContentType("application/json")
	
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â   EXEMPLO DE URL: http://localhost:8080/produtos/aURLParms[1]/aURLParms[2]         Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â - Essa função foi desenvolvida para retornar os produtos atraves do código do bem  Â
	//ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	//Â - PARAMETROS 																	   Â
	//Â - -------------------------------------------------------------------------------- Â
	//Â - PARAMETRO 1 DA URI (É O CODIGO DO BEM )										   Â
	//Â - PARAMETRO 2 DA URI (É O COFIGO DO BEM INICIAL DA CONSULTA {DEFAULT É 1} )        Â
	//Â - -------------------------------------------------------------------------------- Â
	//Â - OBS : 																		   Â
	//Â 	   A CONSULTA RETORNARÁ NO MAX 500 REGISTROS POR VEZ, CASO NÃO SEJA INFORMADO  Â
	//Â NENHUM PARAMETRO, A CONSULTA RETORNARA OS 500 PRIMEIROS REGISTROS DO CADASTRO DE   Â
	//Â PRODUTOS.																		   Â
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
				
				sQry  		:= ""
				sQry  		+= " SELECT T9_CODBEM, T9_NOME, T9_DESCSTA, T9_DESCGRP, T9_CLIENTE, "
				sQry  		+= " T9_LOJACLI, T9_TAMPAS, T9_VOLTS ,T9_PROPRI, T9_TIPO ,T9_CODMOD ,T9_DADESIV ,R_E_C_N_O_  FROM " + RETSQLNAME("ST9")
				sQry  		+= " WHERE D_E_L_E_T_ = '' AND R_E_C_N_O_ > "+CVALTOCHAR( ::aURLParms[2] )+" ORDER BY R_E_C_N_O_ "
				RetProd 	:=  U_Qry2Array( sQry )
				
				IF LEN(RetProd) > 0
					//RETORNA NO MAXIMO 500 REGISTROS
					IF LEN( RetProd	) > 500
						//MOSTRA SO 500
						DEFAULT ::startIndex := 1
						
						::SetResponse('[')
						For i := 1 TO 500
							If i > ::startIndex
								::SetResponse(',')
							EndIf
							
							sJson := MontaJson(RetProd)
							::SetResponse(sJson)
						Next
						
						::SetResponse(']')
						
					ELSE
						DEFAULT ::startIndex := 1
						
						::SetResponse('[')
						For i := 1 TO LEN( RetProd )
							If i > ::startIndex
								::SetResponse(',')
							EndIf
							sJson := MontaJson(RetProd)
							::SetResponse(sJson)
							//::SetResponse('{"cod_bem":"'+ALLTRIM(RetProd[i][1])+'","descricao":"'+ALLTRIM(RetProd[i][2])+'","status":"'+ALLTRIM(RetProd[i][3])+'","grupo":"'+ALLTRIM(RetProd[i][4])+'","ultimo":'+ALLTRIM( STR(RetProd[i][5])) +'}')
						Next
						
						::SetResponse(']')
						
					ENDIF
				ELSE
					::SetResponse('{"cod_erro":103, "desc_erro":"CONSULTA NAO RETORNOU REGISTROS!"}')
				ENDIF
				
			ENDIF
			
		ELSE
			sQry  := ""
			sQry  		+= " SELECT  T9_CODBEM, T9_NOME, T9_DESCSTA, T9_DESCGRP, T9_CLIENTE, T9_LOJACLI, "
			sQry  		+= " T9_TAMPAS, T9_VOLTS ,T9_PROPRI, T9_TIPO ,T9_CODMOD ,T9_DADESIV , R_E_C_N_O_  "
			sQry  		+= " FROM " + RETSQLNAME("ST9")
			sQry  		+= " WHERE D_E_L_E_T_ = '' AND T9_CODBEM = '"+CVALTOCHAR( ::aURLParms[1] )+"'"
			RetProd 	:=  U_Qry2Array( sQry )
			conout(sQry)
			conout("Bem: " + CVALTOCHAR( ::aURLParms[1] ))
			IF LEN(RetProd) > 0
				//SETA RESPOSTA DO GET
				::SetResponse('[')
				sJson := MontaJson(RetProd)
				::SetResponse(sJson)
				::SetResponse(']')
				
			ELSE
				//MENSAGEM DE ERRO
				::SetResponse('{"cod_erro":101, "desc_erro":"PRODUTO NAO ENCONTRADO!"}')
			ENDIF
			
		ENDIF
		
	Else
		::SetResponse('{"cod_erro":104, "desc_erro":"PARAMETROS INVALIDOS PARA PESQUISA!!"}')
	EndIf
	
Return .T.



Static Function MontaJson(RetProd)
	
	Local cJson := ""
	Local cVolts
	Local cAdesivo
	
	//  T9_CODBEM, T9_NOME, T9_DESCSTA, T9_DESCGRP, T9_CLIENTE, T9_LOJACLI, T9_TAMPAS, T9_VOLTS ,T9_PROPRI, T9_TIPO ,T9_CODMOD ,T9_DADESIV
	For nx := 1 to Len(RetProd)
	
		If nx > 1
			cJson += ','
		Endif
		cJson += '{'
		cJson += '"cod_bem":"'+ALLTRIM(RetProd[nx][1])+'",'
		cJson += '"descricao":"'+ALLTRIM(RetProd[nx][2])+'",'
		cJson += '"status":"'+ALLTRIM(RetProd[nx][3])+'",'
		cJson += '"grupo":"'+ALLTRIM(RetProd[nx][4])+'",'
		cJson += '"cliente":"'+ALLTRIM(RetProd[nx][5])+'",'
		cJson += '"loja_cli":"'+ALLTRIM(RetProd[nx][6])+'",'
		cJson += '"qtd_tampas":"'+ALLTRIM(str(RetProd[nx][7]))+'",'
		
		cVolts := ""
		Do Case
		Case ALLTRIM(RetProd[nx][8]) == '1'
			cVolts := '110'
		Case ALLTRIM(RetProd[nx][8]) == '2'
			cVolts := '220'
		Case ALLTRIM(RetProd[nx][8]) == '3'
			cVolts := 'BiVolt'
		End Case
		
		cJson += '"Volts":"'+cVolts+'",'
		cJson += '"propriedade":"'+ALLTRIM(RetProd[nx][9])+'",'
		cJson += '"tipo":"'+ALLTRIM(RetProd[nx][10])+'",' // vertical ou horizontal
		cJson += '"modelo":"'+ALLTRIM(RetProd[nx][11])+'",'
		cJson += '"desc_modelo":"'+ TABELA("ZC",RetProd[nx][11])+'",'
		
		cAdesivo := ''
		Do Case
		Case ALLTRIM(RetProd[nx][12]) == '001'
			cAdesivo := 'SPLASH DE LEITE'
		Case ALLTRIM(RetProd[nx][12]) == '002'
			cAdesivo := 'SWRIL'
		Case ALLTRIM(RetProd[nx][12]) == '004'
			cAdesivo := 'MAGNUM'
		Case ALLTRIM(RetProd[nx][12]) == '005'
			cAdesivo := 'VEK PREMIUM'
		Case ALLTRIM(RetProd[nx][12]) == '006'
			cAdesivo := 'SORVANE'
		Case ALLTRIM(RetProd[nx][12]) == '007'
			cAdesivo := 'SEM ADESIVO'
		Case ALLTRIM(RetProd[nx][12]) == '008'
			cAdesivo := 'MAGNUM/CORNETTO'
		Case ALLTRIM(RetProd[nx][12]) == '999'
			cAdesivo := 'OUTROS BENS  '
		End Case
		
		cJson += '"adesivo":"'+ cAdesivo +'",'
		cJson += '"ultimo":"'+ALLTRIM( STR(RetProd[nx][13]))+'"'
		cJson += '}'
		
	next
	
	
	
Return cJson