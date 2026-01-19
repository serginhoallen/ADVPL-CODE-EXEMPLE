#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     º Autor ³ Lucas Pereira      º Data ³  11/04/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ ponto de entrada meus pedidos ARRAY CABECALHO PEDIDOS      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ESTRUTURA ARRAY
alltrim(TMP->A1_NOME),;     	  					// 1
alltrim(TMP->A1_NREDUZ),;    						// 2
alltrim(TMP->A1_PESSOA),;       					// 3
alltrim(TMP->A1_CGC),;     							// 4
alltrim(TMP->A1_INSCR),;   							// 5
alltrim(TMP->A1_SUFRAMA),;    					 	// 6
alltrim(TMP->A1_END),; 	  							// 7
alltrim(TMP->A1_COMPLEM),;    						// 8
alltrim(TMP->A1_BAIRRO),;   						// 9
alltrim(TMP->A1_CEP),; 	   							// 10
alltrim(TMP->A1_MUN),; 	  	 						// 11
IIF(TMP->A1_EST=='EX','',TMP->A1_EST),;     	 	// 12
alltrim(cObersv),;    	 							// 13
strtran(strtran(alltrim(TMP->A1_EMAIL),"	","")," ",""),;		// 14
alltrim(TMP->(A1_DDD+" "+A1_TEL)),;     	  		// 15
alltrim(TMP->(A1_DDD+" "+A1_TELEX)),;     	   		// 16
iif(!empty(TMP->del).or.TMP->A1_MSBLQL == '1',"true","false"),;     			// 17  
TMP->A1_COD,;                              			// 18
TMP->A1_VEND,;										// 19
TMP->REC,;											// 20
TMP->A1_GRPTRIB,;									// 21
TMP->A1_MSBLQL,;									// 22
TMP->A1_TABELA,;									// 23
TMP->A1_COND,;										// 24
TMP->A1_CODSEG,;									// 25
TMP->A1_GRPVEN,;									// 26
TMP->A1_FAX,;										// 27
iif(TMP->A1_MSBLQL == '1',"true","false"),;			// 28
TMP->A1_LC,;										// 29 - Limite de credito
TMP->A1_SALDUP,;									// 30 - Saldo duplicata
TMP->A1_SALPEDL})									// 31 - Saldo Pedido Liberado
/*/

User Function MP_CLIARRAY
	local cFilMp 	:= PARAMIXB[1]	// FILIAL DA CONTA MEUS PEDIDOS
	local cCtaMp 	:= PARAMIXB[2]	// CODIGO DA CONTA MEUS PEDIDOS
	local nz	 	:= PARAMIXB[3]	// POSICAO DO ARRAY ACONTAS
	local aArrayCli := PARAMIXB[4]	// ARRAY INFOR DO CLIENTE

	local rAreaSA1  := GetArea("SA1")
	local cCliLoja	:= aArrayCli[18]
	
	aArrayCli[23] := "" //LIMPA TAB
	aArrayCli[24] := "" //LIMPA COND
	
	restarea(rAreaSA1)
Return(aArrayCli)
