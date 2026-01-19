#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373    บAutor  Willian Wamser    บ Data ณ  18/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso boletos para gerar     บฑฑ
ฑฑบDesc.     ณ de pagamentos a vista 7 dias.                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED373(cPc,cEmailAdic)

	Local cQuery:=""
	Local i:=1

	Local nTotIPI:=0
	Local nTotICMS:=0
	Local nTotFrete:=0
	Local nTotSeguro:=0
	Local nTotDespes:=0
	
	Local nTotDesc1:=0
	Local nTotDesc2:=0
	Local nTotDesc3:=0
	Local nVlrDesc:=0

	Local nTotMercad:=0
	Local nTotImpost:=0

	Local NomeCompra:=""
	Local emailCompr:=""
	
	//RPCSETENV("01","01")

	cProcess := "WFVD373"
	cStatus  := "WFVD373"

	cQuery+= " SELECT C7_FORNECE, "
	cQuery+= " 	  C7_LOJA, "
	cQuery+= " 	  A2.A2_NOME, "
	cQuery+= " 	  C7_CONTATO, "
	cQuery+= " 	  A2.A2_EMAIL, "
	cQuery+= " 	  A2.A2_END, "
	cQuery+= " 	  A2.A2_MUN, "
	cQuery+= " 	  A2.A2_BAIRRO, "
	cQuery+= " 	  A2.A2_EST, "
	cQuery+= " 	  A2.A2_CEP, "
	cQuery+= " 	  '( '+A2.A2_DDD+' ) '+A2.A2_TEL AS TELEFONE, "
	cQuery+= " 	  A2.A2_CGC, "
	cQuery+= " 	  A2.A2_INSCR, "
	cQuery+= " 	  C7_COND, "
	cQuery+= " 	  E4_COND, "
	cQuery+= " 	  E4_DESCRI, "
	cQuery+= " 	  C7_NUM, "
	cQuery+= " 	  C7_EMISSAO, "
	cQuery+= " 	  CASE "
	cQuery+= " 	    WHEN C7_MOEDA = '1' THEN 'REAL' "
	cQuery+= " 	    WHEN C7_MOEDA = '2' THEN 'DOLAR' "
	cQuery+= " 	    WHEN C7_MOEDA = '3' THEN 'UFRI' "
	cQuery+= " 	    WHEN C7_MOEDA = '5' THEN 'EURO' "
	cQuery+= " 	    WHEN C7_MOEDA = '6' THEN 'RMB' "
	cQuery+= " 	    WHEN C7_MOEDA = '7' THEN 'FRANCO SUIวO' "
	cQuery+= " 	    WHEN C7_MOEDA = '8' THEN 'IENE' "
	cQuery+= " 	  END AS MOEDA, "
	cQuery+= " 	  CASE "
	cQuery+= " 	    WHEN C7_TPFRETE = 'C' THEN 'CIF' "
	cQuery+= " 	    WHEN C7_TPFRETE = 'F' THEN 'FOB' "
	cQuery+= " 	    WHEN C7_TPFRETE = 'T' THEN 'POR CONTA DE TERCEIROS' "
	cQuery+= " 	    WHEN C7_TPFRETE = 'R' THEN 'POR CONTA DO REMETENTE' "
	cQuery+= " 	    WHEN C7_TPFRETE = 'D' THEN 'POR CONTA DO DESTINATมRIO' "
	cQuery+= " 	    WHEN C7_TPFRETE = 'S' THEN 'SEMPRETE' "
	cQuery+= " 	    ELSE '' "
	cQuery+= " 	  END TIPO_FRETE, "
	cQuery+= " 	  C7_TPFRETE, "
	cQuery+= " 	  C7_FRETE, "
	cQuery+= " 	  C7_VALFRE, "
	cQuery+= " 	  C7_DESPESA, "
	cQuery+= " 	  C7_SEGURO, "
	cQuery+= " 	  C7_ITEM, "
	cQuery+= " 	  C7_PRODUTO, "
	cQuery+= " 	  C7_DESCRI, "
	cQuery+= " 	  C7_NUM, "
	cQuery+= " 	  C7_QUANT, "
	cQuery+= " 	  C7_PRECO, "
	cQuery+= " 	  C7_TOTAL, "
	cQuery+= " 	  C7_IPI, "
	cQuery+= " 	  C7_DATPRF, "
	cQuery+= " 	  C7_PICM, "
	cQuery+= " 	  C7_OBS, "
	cQuery+= " 	  C7_TOTAL *((C7_IPI / 100) + 1.0) TOTAL_IMPOSTOS, "
	cQuery+= " 	  C7_TOTAL *((C7_PICM / 100) + 1.0) - C7_TOTAL AS VALOR_ICMS, "
	cQuery+= " 	  C7_TOTAL *((C7_IPI / 100) + 1.0) - C7_TOTAL AS VALOR_IPI, "
	/*cQuery+= " 	  CASE "
	cQuery+= " 	    WHEN C7_USER = '000538' THEN 'RAFAEL ROSA' "
	cQuery+= " 	    WHEN C7_USER = '000864' THEN 'CARLOS SORA' "
	cQuery+= " 	  END COMPRADOR, "*/
	//cQuery+= " 	  CASE "
	//cQuery+= " 	    WHEN C7_USER = '000538' THEN 'COMPRAS2@VEDAMOTORS.COM.BR' "
	//cQuery+= " 	    WHEN C7_USER = '000864' THEN 'COMPRAS@VEDAMOTORS.COM.BR' "
	/*cQuery+= " 	    WHEN C7_USER = '000538' THEN 'CPD03@VEDAMOTORS.COM.BR' "
	cQuery+= " 	    ELSE 'CPD03@VEDAMOTORS.COM.BR' "*/
	//cQuery+= " 	  END EMCOMPRADO, "
	cQuery+= " 	  C7_USER, "
	cQuery+= " 	  C7_DESC1,  "
	cQuery+= " 	  C7_DESC2, "
	cQuery+= " 	  C7_DESC3, "
	cQuery+= " 	  C7_VLDESC, "
	cQuery+= " 	  B5.B5_CODOEM, "
	cQuery+= " 	  B1.B1_FABRIC, "
	cQuery+= " 	  B1.B1_UM, "
	cQuery+= " 	  C7_TRANSP, "
	cQuery+= " 	  A2TRAN.A2_NOME NOME_TRANS, "
	cQuery+= " 	  A2TRAN.A2_MUN MUN_TRANS"

	cQuery+= " 	FROM "+RetSqlName("SC7")+" C7 "
	
	cQuery+= " 	  INNER JOIN "+RetSqlName("SA2")+" A2 ON A2.A2_COD = C7_FORNECE "
	cQuery+= " 	  AND A2.A2_LOJA = C7_LOJA "
	cQuery+= " 	  AND A2.D_E_L_E_T_ = '' "
	cQuery+= " 	  AND A2.A2_FILIAL = '"+xFilial("SA2")+"' "

	cQuery+= " 	  LEFT JOIN "+RetSqlName("SA2")+" A2TRAN ON A2TRAN.A2_COD = C7_TRANSP "
	cQuery+= " 	  AND A2TRAN.A2_LOJA = C7_LOJA "
	cQuery+= " 	  AND A2TRAN.D_E_L_E_T_ <> '*' "
	cQuery+= " 	  AND A2TRAN.A2_FILIAL = '"+xFilial("SA2")+"' "
	
	cQuery+= " 	  LEFT OUTER JOIN "+RetSqlName("SE4")+" E4 ON E4_CODIGO = C7_COND "
	cQuery+= " 	  AND E4.D_E_L_E_T_ = ' ' "
	cQuery+= " 	  AND E4_FILIAL = '"+xFilial("SE4")+"' "

	cQuery+= " 	  LEFT OUTER JOIN "+RetSqlName("SB5")+" B5 ON B5_COD = C7.C7_PRODUTO "
	cQuery+= " 	  AND B5.D_E_L_E_T_ <> '*' "
	cQuery+= " 	  AND B5.B5_FILIAL = '"+xFilial("SB5")+"' "

	cQuery+= " 	  INNER JOIN "+RetSqlName("SB1")+" B1 ON B1.B1_COD = C7.C7_PRODUTO "
	cQuery+= " 	  	AND B1.D_E_L_E_T_ <> '*' "
	cQuery+= " 	  	AND B1.B1_FILIAL = '"+xFilial("SB1")+"' "
	
	cQuery+= " 	WHERE "
	cQuery+= " 	  C7_NUM = '"+cPc+"' AND "
	cQuery+= " 	  C7_FILIAL = '"+xFilial("SC7")+"' "
	cQuery+= " 	  AND C7.D_E_L_E_T_ = ' ' "
	cQuery+= " 	  AND C7_CONAPRO = 'L' "

	If Select("QRYVED373") <> 0
		QRYVED373->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED373"

	If(QRYVED373->(!Eof()))

		NomeCompra:=AllTrim(UsrFullName(AllTrim(QRYVED373->C7_USER)))
		emailCompr:=AllTrim(UsrRetMail(AllTrim(QRYVED373->C7_USER)))

		oProcess := TWFProcess():New("WFVD373",OemToAnsi("Pedido de compra - VEDAMOTORS "+QRYVED373->C7_NUM))
		oProcess:NewTask("WFVD373","\WORKFLOW\WFVD373.HTM")
		oProcess:cSubject := "Pedido de compra - VEDAMOTORS "+QRYVED373->C7_NUM
		
        oProcess:cTo := AllTrim(QRYVED373->A2_EMAIL)
		oProcess:cCC := emailCompr+";"+cEmailAdic //"CPD03@VEDAMOTORS.COM.BR"

		oProcess:oHtml:ValByName("emissao",DTOC(Date()))

		//Dados fornecedor
		oProcess:oHTML:ValByName("pc",QRYVED373->C7_NUM)        
        oProcess:oHTML:ValByName("razao",QRYVED373->A2_NOME)
        oProcess:oHTML:ValByName("endereco",QRYVED373->A2_END)
        oProcess:oHTML:ValByName("municipio",QRYVED373->A2_MUN)
        oProcess:oHTML:ValByName("telefone",QRYVED373->TELEFONE)
        oProcess:oHTML:ValByName("codigo",QRYVED373->C7_FORNECE)
        oProcess:oHTML:ValByName("loja",QRYVED373->C7_LOJA)
        oProcess:oHTML:ValByName("bairro",QRYVED373->A2_BAIRRO)
        oProcess:oHTML:ValByName("estado",QRYVED373->A2_EST)
        oProcess:oHTML:ValByName("cep",QRYVED373->A2_CEP)
        oProcess:oHTML:ValByName("cpfcnpj",QRYVED373->A2_CGC)
        oProcess:oHTML:ValByName("ie",QRYVED373->A2_INSCR)
						
		//observa็๕es
		oProcess:oHTML:ValByName("obs",QRYVED373->C7_OBS)
		//oProcess:oHTML:ValByName("comprador",QRYVED373->COMPRADOR)
		//oProcess:oHTML:ValByName("emcomprado",QRYVED373->EMCOMPRADO)
		
		oProcess:oHTML:ValByName("comprador",NomeCompra)
		oProcess:oHTML:ValByName("emcomprado",emailCompr)

		oProcess:oHTML:ValByName("conpag",QRYVED373->C7_COND+" - "+QRYVED373->E4_DESCRI)
		oProcess:oHTML:ValByName("transp",QRYVED373->C7_TRANSP+" - "+QRYVED373->NOME_TRANS +" | "+QRYVED373->MUN_TRANS)

		While (QRYVED373->(!Eof()))
			  
			AAdd(oProcess:oHtml:ValByName("it.item"),AllTrim(QRYVED373->C7_ITEM))
			AAdd(oProcess:oHTML:ValByName("it.produto"),AllTrim(QRYVED373->C7_PRODUTO))
			AAdd(oProcess:oHTML:ValByName("it.descri"),AllTrim(QRYVED373->C7_DESCRI))
			AAdd(oProcess:oHTML:ValByName("it.um"),AllTrim(QRYVED373->B1_UM))
			AAdd(oProcess:oHTML:ValByName("it.quantid"),TRANSFORM(QRYVED373->C7_QUANT, "@E 999,999,999.99"))
			AAdd(oProcess:oHTML:ValByName("it.vlunit"),TRANSFORM(QRYVED373->C7_PRECO, "@E 999,999,999.99"))
			AAdd(oProcess:oHTML:ValByName("it.txipi"),TRANSFORM(QRYVED373->C7_IPI, "@E 999,999,999.99"))
			AAdd(oProcess:oHTML:ValByName("it.vlrtot"),TRANSFORM(QRYVED373->C7_TOTAL, "@E 999,999,999.99"))
			AAdd(oProcess:oHTML:ValByName("it.dtent"),DTOC(STOD(QRYVED373->C7_DATPRF)))
            AAdd(oProcess:oHTML:ValByName("it.txicms"),TRANSFORM(QRYVED373->C7_PICM, "@E 999,999,999.99"))
			AAdd(oProcess:oHTML:ValByName("it.codoem"),AllTrim(QRYVED373->B5_CODOEM))
			AAdd(oProcess:oHTML:ValByName("it.fabric"),AllTrim(QRYVED373->B1_FABRIC))

			//Totais
			nTotIPI+=QRYVED373->VALOR_IPI
			nTotICMS+=QRYVED373->VALOR_ICMS
			If(QRYVED373->C7_TPFRETE=='C')
				nTotFrete+=QRYVED373->C7_VALFRE
			EndIf
			
			nTotSeguro+=QRYVED373->C7_SEGURO
			nTotDespes+=QRYVED373->C7_DESPESA
			nTotMercad+=QRYVED373->C7_TOTAL
			nTotImpost+=QRYVED373->TOTAL_IMPOSTOS
			nVlrDesc+=QRYVED373->C7_VLDESC

			nTotDesc1:=QRYVED373->C7_DESC1
			nTotDesc2:=QRYVED373->C7_DESC2
			nTotDesc3:=QRYVED373->C7_DESC3
			

			QRYVED373->(Dbskip())
			i+=1
		EndDo

		//Quando terminar o while em cima tem que dimimuir 1 do totalizador i para nใo dividir errado.
		If(i>1)
			i-=1
		EndIf

		//Descontos
		oProcess:oHTML:ValByName("desc1",TRANSFORM(nTotDesc1, "@E 999,999,999.99"))       
		oProcess:oHTML:ValByName("desc2",TRANSFORM(nTotDesc2, "@E 999,999,999.99"))       
		oProcess:oHTML:ValByName("desc3",TRANSFORM(nTotDesc3, "@E 999,999,999.99"))       
		oProcess:oHTML:ValByName("vlrdesc",TRANSFORM(nVlrDesc, "@E 999,999,999.99"))       

		//impostos
		oProcess:oHTML:ValByName("vlipi",TRANSFORM(nTotIPI, "@E 999,999,999.99"))        
        oProcess:oHTML:ValByName("vlfrete",TRANSFORM(nTotFrete, "@E 999,999,999.99"))
        oProcess:oHTML:ValByName("vlicms",TRANSFORM(nTotICMS, "@E 999,999,999.99"))
        oProcess:oHTML:ValByName("vldespesa",TRANSFORM(nTotDespes, "@E 999,999,999.99"))
		oProcess:oHTML:ValByName("vlseguro",TRANSFORM(nTotSeguro, "@E 999,999,999.99"))
        
		//Totais
		oProcess:oHTML:ValByName("totmerc",TRANSFORM(nTotMercad, "@E 999,999,999.99"))        
        oProcess:oHTML:ValByName("totimp",TRANSFORM(nTotImpost, "@E 999,999,999.99"))

		oProcess:oHTML:ValByName("totliq",TRANSFORM((nTotImpost+(nTotFrete)+(nTotSeguro)+(nTotDespes))-nVlrDesc, "@E 999,999,999.99"))

		oProcess:Start()
		oProcess:Finish()
		fSC7Email(cPC)

	EndIf
    
	//RpcClearEnv()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED373    บAutor  Willian Wamser    บ Data ณ  20/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para alimentar o campo C7_EVEMAIL para saber บฑฑ
ฑฑบDesc.     ณ se foi enviado o email do PC ao fornecedor.				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSC7Email(cPC)
	
	Local cQueryUpd:=""

	cQueryUpd+=" UPDATE "
	cQueryUpd+=" 	"+RetSqlName("SC7")+" "
	cQueryUpd+=" SET "
	cQueryUpd+=" 	C7_ENVIO=CASE WHEN C7_ENVIO=-1 THEN	"
	cQueryUpd+=" 					C7_ENVIO+2 "
	cQueryUpd+=" 				  WHEN C7_ENVIO>=0 THEN	"
	cQueryUpd+=" 					C7_ENVIO+1"
	cQueryUpd+=" 				  END "
	cQueryUpd+=" WHERE "
	cQueryUpd+=" 	C7_FILIAL='"+xFilial("SC7")+"' "
	cQueryUpd+=" 	AND "
	cQueryUpd+=" 	D_E_L_E_T_<>'*' "
	cQueryUpd+=" 	AND "
	cQueryUpd+=" 	C7_NUM='"+cPC+"' "
		
	nStatusDel := TCSqlExec(cQueryUpd)

	if (nStatusDel < 0)
		conout("TCSQLError(): " + TCSQLError())
	endif

Return
