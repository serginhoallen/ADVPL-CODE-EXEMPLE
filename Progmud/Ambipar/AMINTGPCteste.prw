#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINTGPC

Classe para integrar informações de valores de pedidos de compra por conta contábil,
item contábil e centro de custo.

@author    Joaquim Novaes Júnior
@version   12
@since     29/03/2023
/*/
//------------------------------------------------------------------------------------------

WSRESTFUL thomp_pedidos DESCRIPTION "WebService Rest POST de Pedidos"

	WSDATA cnpj_fil       AS STRING
	WSDATA data_de        AS STRING
	WSDATA data_ate       AS STRING
	WSDATA conta       	  AS STRING OPTIONAL
	WSDATA item       	  AS STRING OPTIONAL
	WSDATA cc       	  AS STRING OPTIONAL
	WSDATA status_atend   AS STRING OPTIONAL

	WSMETHOD POST DESCRIPTION "Pedidos" WSSYNTAX "/thomp_pedidos/" PATH "/thomp_pedidos/"

END WSRESTFUL

WSMETHOD POST WSSERVICE thomp_pedidos
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	local cJson     := Self:GetContent()
	Local cDescRet  := ''
	Local nStatRet  := 400
	//Local aArrDados := {}
	Local cApiKey 	:= ''

	Private oJson	    := JsonObject():New()
	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_pedidos',.F.)

	cErrorBloc  := ''
	lErroBloc   := .F.
	bErrorBloc  := ErrorBlock( { |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) } )

	// -------------------------------------
	// Faz Autenticação via APITOKEN [SX6]
	// --------------------------------------
	::SetHeader('Access-Control-Allow-Credentials' , "true")

	cApiKey := ::GetHeader('api-key')

	If U_ChkApiKey( cApiKey )

		oJson := FromJson(cJson)

		Begin Sequence

			if empty(cJson)
				Default ::cnpj_fil  := ""
				Default ::data_de 	:= ""
				Default ::data_ate 	:= ""
				Default ::status_atend := "P"
			else
				Default ::cnpj_fil  := oJson['cnpj_fil']
				Default ::data_de 	:= oJson['data_de']
				Default ::data_ate 	:= oJson['data_ate']
				Default ::status_atend := oJson['status_atend']
			endif

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			//Se não existir o diretório de logs dentro da Protheus Data, será criado
			IF !ExistDir(LOG_DIRECTORY)
				MakeDir(LOG_DIRECTORY)
			EndIF

			oObjRet:SetEmpresa(::cnpj_fil)
			If Len(oObjRet:aEmpresa) == 0
				nStatRet    := 401
				cDescRet    := "CNPJ emitente "+::cnpj_fil+" não possui uma filial correspondente no protheus..."

				oUDLOGFONTE:Write(cDescRet)
				Break
			Endif

			::SetContentType('application/problem+json')        // define o formato do retorno

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/thomp_pedidos/')
			oObjRet:SetEntidade('thomp_pedidos')

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			fGet(oObjRet, oJson,::data_de, ::data_ate, ::status_atend, @nStatRet, @cDescRet)

		End Sequence

		ErrorBlock(bErrorBloc)

		If lErroBloc
			//If nStatRet == 200
			nStatRet := 401
			cDescRet := "Erro fatal na execução da consulta: "+cErrorBloc
			//EndIf
			oUDLOGFONTE:Write(cErrorBloc)
		Endif

		oUDLOGFONTE:Write('FIM')
		oUDLOGFONTE:Close()

		oObjRet:SetStatus(nStatRet)
		//::SetResponse(oObjRet:Set2Response())
		::SetResponse(oObjRet:Set3Response())

		FreeObj(oObjRet)
	Else
		oObjRet:SetCodigo('001')
		oObjRet:SetInstance('/fsw/thomp_pedidos/')
		oObjRet:SetEntidade('thomp_pedidos')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet

Static Function fGet(oObjRet, oJson, cDataDe, cDataAte, cStatus_atend, nStatRet, cDescRet)

	Local cQuery        := ''
	Local oStatement    := FWPreparedStatement():New()
	Local cAlias        := GetNextAlias()
	Local cSD1          := GetNextAlias()
	Local nLimite 		:= 10000
	Local nCont         := 0
	Local cChaveCt		:= ""
	Local cChaveIt		:= ""
	Local cChaveCC		:= ""
	Local nI			:= 0
	Local aChave		:= {}
	Local oRetPed := LTJsonObject():New()
	Local oData := LTJsonObject():New()
	Local oPedido
	Local oStatus
	Local aPedido := {}
	Local cJson := ""
	Local cUserCorp := SuperGetMv("ZZ_UserESP",.F.,"")
	Local cUserIn := ""
	Local aUserIn := {}

	aUserIn := {}
	If !Empty(cUserCorp)
		aUserIn	:= StrTokArr(cUserCorp, ",")
		For nI := 1 To Len(aUserIn)
			cUserIn += "'" + AllTrim(aUserIn[nI]) + "',"
		Next nI
		cUserIn := subStr(cUserIn,1,Len(cUserIn)-1)
	EndIf
//CONTINUA AQUI O JSON ENTRA NO LAÇO PRA BAIXO
	aChave := {}
	If !Empty(cConta)
		aChave	:= StrTokArr(cConta, ",")
		For nI := 1 To Len(aChave)
			cChaveCt += "'" + AllTrim(aChave[nI]) + "',"
		Next nI
		cChaveCt := subStr(cChaveCt,1,Len(cChaveCt)-1)
	EndIf

	aChave := {}
	If !Empty(cItem)
		aChave	:= StrTokArr(cItem, ",")
		For nI := 1 To Len(aChave)
			cChaveIt += "'" + AllTrim(aChave[nI]) + "',"
		Next nI
		cChaveIt := subStr(cChaveIt,1,Len(cChaveIt)-1)
	EndIf

	aChave := {}
	If !Empty(cCC)
		aChave	:= StrTokArr(cCC, ",")
		For nI := 1 To Len(aChave)
			cChaveCC += "'" + AllTrim(aChave[nI]) + "',"
		Next nI
		cChaveCC := subStr(cChaveCC,1,Len(cChaveCC)-1)
	EndIf

	/*
	cQuery  := "SELECT CONTA,ITEM,CC,SUM(TOTAL) TOTAL,C7_CONAPRO,C7_DATPRF,C7_EMISSAO FROM ( "
	cQuery  += "SELECT "
	cQuery  += "C7_CONTA CONTA,C7_ITEMCTA ITEM,C7_CC CC,SUM(C7_TOTAL) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO "
	cQuery  += "FROM " + RetSQLName("SC7") + " SC7 "
	cQuery  += "LEFT JOIN " + RetSQLName("SCH") + " SCH ON "
	cQuery  += "SC7.C7_FILIAL = SCH.CH_FILIAL AND SC7.C7_NUM = SCH.CH_PEDIDO AND SC7.C7_ITEM = SCH.CH_ITEMPD AND  SC7.C7_FORNECE = SCH.CH_FORNECE AND SC7.C7_LOJA = SCH.CH_LOJA AND SCH.D_E_L_E_T_ = ' ' "
	cQuery  += "WHERE C7_FILIAL  = '"+xFilial("SC7")+"' AND C7_RESIDUO = '' AND  C7_CONAPRO IN ('B','L')  AND SC7.D_E_L_E_T_ = ' '   AND C7_DATPRF >= '" + cDataDe + "' AND C7_DATPRF <= '" + cDataAte + "' AND C7_CONTA <> '' AND C7_ITEMCTA <> '' "
	cQuery  += "group by C7_CONTA,C7_ITEMCTA,C7_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO "

	cQuery  += "UNION ALL "

	cQuery  += "SELECT "
	cQuery  += "CH_CONTA CONTA,CH_ITEMCTA ITEM,CH_CC CC,SUM(CH_CUSTO1) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO "
	cQuery  += "FROM " + RetSQLName("SC7") + " SC7 "
	cQuery  += "LEFT JOIN " + RetSQLName("SCH") + " SCH ON "
	cQuery  += "SC7.C7_FILIAL = SCH.CH_FILIAL AND SC7.C7_NUM = SCH.CH_PEDIDO AND SC7.C7_ITEM = SCH.CH_ITEMPD AND  SC7.C7_FORNECE = SCH.CH_FORNECE AND SC7.C7_LOJA = SCH.CH_LOJA AND SCH.D_E_L_E_T_ = ' ' "
	cQuery  += "WHERE C7_FILIAL  = '"+xFilial("SC7")+"' AND C7_RESIDUO = '' AND  C7_CONAPRO IN ('B','L')  AND SC7.D_E_L_E_T_ = ' '   AND C7_DATPRF >= '" + cDataDe + "' AND C7_DATPRF <= '" + cDataAte + "' AND C7_CONTA = '' AND C7_ITEMCTA = '' "
	cQuery  += "group by CH_CONTA,CH_ITEMCTA,CH_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO "
	cQuery  += ") T "
	If !Empty(cChaveCt) .Or. !Empty(cChaveIt) .Or. !Empty(cChaveCC)
		cQuery  += " where C7_CONAPRO IN('B','L') "
	EndIf
	If !Empty(cChaveCt)
		cQuery  += " AND CONTA IN(" + cChaveCt + ") "
	EndIf
	If !Empty(cChaveIt)
		cQuery  += " AND ITEM IN(" + cChaveIt + ") "
	EndIf
	If !Empty(cChaveCC)
		cQuery  += " AND CC IN(" + cChaveCC + ") "
	EndIf
	cQuery  += "group by CONTA,ITEM,CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO"
	*/
	cQuery := "SELECT PEDIDO,CONTA,ITEM,CC,SUM(TOTAL) TOTAL,C7_CONAPRO,C7_DATPRF,C7_EMISSAO, C7_ZZIDTHO, STATUS_NF, C7_User FROM ( "+Chr(13)+Chr(10)
	If cStatus_atend $ "TP"
		cQuery += "      SELECT C7_NUM PEDIDO, C7_CONTA CONTA,C7_ITEMCTA ITEM,C7_CC CC,SUM(ROUND((C7_QUANT-C7_QUJE)*C7_PRECO,2)) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,"+Chr(13)+Chr(10)
		cQuery += "	 	 C7_ZZIDTHO, 'PENDENTE' STATUS_NF, C7_User"+Chr(13)+Chr(10)
		cQuery += "		 FROM "+RetSqlName("SC7")+" SC7"+Chr(13)+Chr(10)
		cQuery += "		 WHERE"+Chr(13)+Chr(10)
		cQuery += "		 C7_FILIAL  = '"+xFilial("SC7")+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_RESIDUO = '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_CONAPRO IN ('B','L')  AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_DATPRF >= '"+cDataDe+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_DATPRF <= '"+cDataAte+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_CONTA <> '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_QUANT-C7_QUJE > 0 AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_ITEMCTA <> '' AND"+Chr(13)+Chr(10)
		cQuery += "		 SC7.D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
		cQuery += "		 GROUP BY C7_NUM,C7_CONTA,C7_ITEMCTA,C7_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
		cQuery += "		 UNION ALL"+Chr(13)+Chr(10)
		cQuery += "		 SELECT PEDIDO, CONTA, ITEM, CC, SUM(TOTAL) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,'PENDENTE' STATUS_NF, C7_User FROM ("+Chr(13)+Chr(10)
		cQuery += "			 SELECT C7_NUM PEDIDO, CH_CONTA CONTA,CH_ITEMCTA ITEM,CH_CC CC,SUM(CH_CUSTO1) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
		cQuery += "			 FROM "+RetSqlName("SC7")+" SC7"+Chr(13)+Chr(10)
		cQuery += "			 INNER JOIN "+RetSqlName("SCH")+" SCH ON"+Chr(13)+Chr(10)
		cQuery += "			 SC7.C7_FILIAL = SCH.CH_FILIAL AND"+Chr(13)+Chr(10)
		cQuery += "			 SC7.C7_NUM = SCH.CH_PEDIDO AND"+Chr(13)+Chr(10)
		cQuery += "			 SC7.C7_ITEM = SCH.CH_ITEMPD AND"+Chr(13)+Chr(10)
		cQuery += "			 SC7.C7_FORNECE = SCH.CH_FORNECE AND"+Chr(13)+Chr(10)
		cQuery += "			 SC7.C7_LOJA = SCH.CH_LOJA AND"+Chr(13)+Chr(10)
		cQuery += "			 SCH.D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
		cQuery += "			 WHERE"+Chr(13)+Chr(10)
		cQuery += "			 C7_FILIAL  = '"+xFilial("SC7")+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_RESIDUO = '' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_CONAPRO IN ('B','L')  AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_DATPRF >= '"+cDataDe+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_DATPRF <= '"+cDataAte+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_CONTA = '' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_ITEMCTA = '' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_QUANT-C7_QUJE > 0 AND"+Chr(13)+Chr(10)
		cQuery += "			 SC7.D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
		cQuery += "			 GROUP BY C7_NUM,CH_CONTA,CH_ITEMCTA,CH_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
		cQuery += "			 UNION"+Chr(13)+Chr(10)
		cQuery += "			 SELECT C7_NUM PEDIDO, DE_CONTA CONTA,DE_ITEMCTA ITEM,DE_CC CC,SUM((DE_CUSTO1*(-1))) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
		cQuery += "			 FROM "+RetSqlName("SC7")+" SC7"+Chr(13)+Chr(10)
		cQuery += "			 INNER JOIN "+RetSqlName("SD1")+" SD1 ON"+Chr(13)+Chr(10)
		cQuery += "			 D1_FILIAL  = '"+xFilial("SD1")+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 D1_PEDIDO = C7_NUM AND"+Chr(13)+Chr(10)
		cQuery += "			 D1_ITEMPC = C7_ITEM AND"+Chr(13)+Chr(10)
		cQuery += "			 D1_TES <> '' AND"+Chr(13)+Chr(10)
		cQuery += "			 SD1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += "			 INNER JOIN "+RetSqlName("SDE")+" SDE ON"+Chr(13)+Chr(10)
		cQuery += "			 DE_FILIAL = '"+xFilial("SDE")+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 DE_DOC = D1_DOC AND"+Chr(13)+Chr(10)
		cQuery += "			 DE_SERIE = D1_SERIE AND"+Chr(13)+Chr(10)
		cQuery += "			 DE_FORNECE = D1_FORNECE AND"+Chr(13)+Chr(10)
		cQuery += "			 DE_LOJA = D1_LOJA AND"+Chr(13)+Chr(10)
		cQuery += "			 DE_ITEMNF = D1_ITEM AND"+Chr(13)+Chr(10)
		cQuery += "			 SDE.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += "			 WHERE"+Chr(13)+Chr(10)
		cQuery += "			 C7_FILIAL  = '"+xFilial("SC7")+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_RESIDUO = '' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_CONAPRO IN ('B','L')  AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_DATPRF >= '"+cDataDe+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_DATPRF <= '"+cDataAte+"' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_CONTA = '' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_ITEMCTA = '' AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_QUJE > 0 AND"+Chr(13)+Chr(10)
		cQuery += "			 C7_QUANT-C7_QUJE > 0 AND"+Chr(13)+Chr(10)
		cQuery += "			 SC7.D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
		cQuery += "			 GROUP BY C7_NUM,DE_CONTA,DE_ITEMCTA,DE_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
		cQuery += "		 ) A"+Chr(13)+Chr(10)
		cQuery += "		 GROUP BY PEDIDO, CONTA, ITEM, CC, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
	EndIf
	If cStatus_atend == "T"
		cQuery += "		 UNION"+Chr(13)+Chr(10)
	EndIf
	If cStatus_atend $ "TA"
		cQuery += "		 SELECT C7_NUM PEDIDO, C7_CONTA CONTA,C7_ITEMCTA ITEM,C7_CC CC,SUM(ROUND(C7_QUJE*C7_PRECO,2)) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,"+Chr(13)+Chr(10)
		cQuery += "		 'ATENDIDO' STATUS_NF,C7_User"+Chr(13)+Chr(10)
		cQuery += "		 FROM "+RetSqlName("SC7")+" SC7"+Chr(13)+Chr(10)
		cQuery += "		 WHERE"+Chr(13)+Chr(10)
		cQuery += "		 C7_FILIAL  = '"+xFilial("SC7")+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_RESIDUO = '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_CONAPRO IN ('B','L')  AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_DATPRF >= '"+cDataDe+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_DATPRF <= '"+cDataAte+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_CONTA <> '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_QUJE > 0 AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_ITEMCTA <> '' AND"+Chr(13)+Chr(10)
		cQuery += "		 SC7.D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
		cQuery += "		 GROUP BY C7_NUM,C7_CONTA,C7_ITEMCTA,C7_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
		cQuery += "		 UNION"+Chr(13)+Chr(10)
		cQuery += "		 SELECT C7_NUM PEDIDO, DE_CONTA CONTA,DE_ITEMCTA ITEM,DE_CC CC,SUM(DE_CUSTO1) TOTAL, C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO, 'ATENDIDO' STATUS_NF,C7_User"+Chr(13)+Chr(10)
		cQuery += "		 FROM "+RetSqlName("SC7")+" SC7"+Chr(13)+Chr(10)
		cQuery += "		 INNER JOIN "+RetSqlName("SD1")+" SD1 ON"+Chr(13)+Chr(10)
		cQuery += "		 D1_FILIAL  = '"+xFilial("SD1")+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 D1_PEDIDO = C7_NUM AND"+Chr(13)+Chr(10)
		cQuery += "		 D1_ITEMPC = C7_ITEM AND"+Chr(13)+Chr(10)
		cQuery += "		 D1_TES <> '' AND"+Chr(13)+Chr(10)
		cQuery += "		 SD1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += "		 INNER JOIN "+RetSqlName("SDE")+" SDE ON"+Chr(13)+Chr(10)
		cQuery += "		 DE_FILIAL = '"+xFilial("SDE")+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 DE_DOC = D1_DOC AND"+Chr(13)+Chr(10)
		cQuery += "		 DE_SERIE = D1_SERIE AND"+Chr(13)+Chr(10)
		cQuery += "		 DE_FORNECE = D1_FORNECE AND"+Chr(13)+Chr(10)
		cQuery += "		 DE_LOJA = D1_LOJA AND"+Chr(13)+Chr(10)
		cQuery += "		 DE_ITEMNF = D1_ITEM AND"+Chr(13)+Chr(10)
		cQuery += "		 SDE.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
		cQuery += "		 WHERE"+Chr(13)+Chr(10)
		cQuery += "		 C7_FILIAL  = '"+xFilial("SC7")+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_RESIDUO = '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_CONAPRO IN ('B','L')  AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_DATPRF >= '"+cDataDe+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_DATPRF <= '"+cDataAte+"' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_CONTA = '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_ITEMCTA = '' AND"+Chr(13)+Chr(10)
		cQuery += "		 C7_QUJE > 0 AND"+Chr(13)+Chr(10)
		cQuery += "		 SC7.D_E_L_E_T_ = ' '"+Chr(13)+Chr(10)
		cQuery += "		 GROUP BY C7_NUM,DE_CONTA,DE_ITEMCTA,DE_CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO,C7_ZZIDTHO,C7_User"+Chr(13)+Chr(10)
	EndIf
	cQuery += "	) T"+Chr(13)+Chr(10)
	If !Empty(cChaveCt) .Or. !Empty(cChaveIt) .Or. !Empty(cChaveCC)
		cQuery += " WHERE"+Chr(13)+Chr(10)
		cQuery += " C7_CONAPRO IN('B','L')"+Chr(13)+Chr(10)
	EndIf
	If !Empty(cChaveCt)
		cQuery  += " AND CONTA IN(" + cChaveCt + ")"+Chr(13)+Chr(10)
	EndIf
	If !Empty(cChaveIt)
		cQuery  += " AND ITEM IN(" + cChaveIt + ")"+Chr(13)+Chr(10)
	EndIf
	If !Empty(cChaveCC)
		cQuery  += " AND CC IN(" + cChaveCC + ")"+Chr(13)+Chr(10)
	EndIf
	If !Empty(cUserIn)
		cQuery  += " AND C7_User NOT IN(" + cUserIn + ")"+Chr(13)+Chr(10)
	EndIf
	cQuery += "	GROUP BY PEDIDO,CONTA,ITEM,CC,C7_CONAPRO,C7_DATPRF,C7_EMISSAO,STATUS_NF,C7_ZZIDTHO,C7_User"

	oStatement:SetQuery(cQuery)

	PLSQuery(oStatement:GetFixQuery(), cAlias)

	If !(cAlias)->(Eof())
		nStatRet  := 200
		cDescRet  := 'Consulta realizada com sucesso.'
		While ! (cAlias)->(EoF()) .AND. nCont <= nLimite
			aNotas := {}
			If (cAlias)->STATUS_NF == "ATENDIDO"
				cQuery := "SELECT DISTINCT D1_DOC"
				cQuery += " FROM "+RetSqlName("SD1")+" SD1"
				cQuery += " WHERE"
				cQuery += " D1_FILIAL = '"+xFilial("SD1")+"' AND"
				cQuery += " D1_PEDIDO = '"+(cAlias)->PEDIDO+"' AND"
				cQuery += " SD1.D_E_L_E_T_ = ''"
				oStatement:SetQuery(cQuery)

				PLSQuery(oStatement:GetFixQuery(), cSD1)

				While !(cSD1)->(Eof())
					AADD(aNotas,AllTrim((cSD1)->D1_DOC) )

					(cSD1)->(dbSkip())
				End

				(cSD1)->(dbCloseArea())
			EndIf

			oPedido := LTJsonObject():New()

			oPedido:PutVal('pedido'             , AllTrim((cAlias)->PEDIDO)            )
			oPedido:PutVal('conta'              , AllTrim((cAlias)->CONTA)  		   )
			oPedido:PutVal('item'               , AllTrim((cAlias)->ITEM)  			   )
			oPedido:PutVal('centro_custo'       , AllTrim((cAlias)->CC)  			   )
			oPedido:PutVal('total' 		        , AllTrim(cValToChar((cAlias)->TOTAL)) )
			oPedido:PutVal('status'             , AllTrim((cAlias)->C7_CONAPRO) 	   )
			oPedido:PutVal('data_emissao'       , Dtoc((cAlias)->C7_EMISSAO) 		   )
			oPedido:PutVal('data_entrega'       , Dtoc((cAlias)->C7_DATPRF) 		   )
			oPedido:PutVal("status_atendimento" , AllTrim((cAlias)->STATUS_NF)         )
			oPedido:PutVal("id_thompson"        , AllTrim((cAlias)->C7_ZZIDTHO)        )
			oPedido:PutVal("nota_fiscal"        , aNotas                               )

			AADD(aPedido,oPedido)

			(cAlias)->(DbSkip())
		End

		oData:PutVal("thomp_pedidos",aPedido)

		If nCont == nLimite
			cDescRet += " Limite de "+AllTrim(Str(nLimite))+" registros selecionados."
		EndIf
	Else
		nStatRet  := 400
		cDescRet  := 'Nenhum registro encontrado.'
	EndIf
	(cAlias)->(DbCloseArea())

	oStatus := LTJsonObject():New()
	oStatus:PutVal("status", nStatRet)
	oStatus:PutVal("codigo", "001")
	oStatus:PutVal("descricao", cDescRet)
	oStatus:PutVal("instance", "/thomp_pedidos/")

	oRetPed:PutVal("status",oStatus)

	oRetPed:PutVal("data", oData)

	cJson := oRetPed:ToJson()

	oObjRet:SetCodigo('001')
	oObjRet:SetDescricao(cDescRet)
	oObjRet:SetEntidade('nota')
	//oObjRet:SetArrData(aArrayDados)
	oObjRet:SetJsonRet(cJson)

Return
