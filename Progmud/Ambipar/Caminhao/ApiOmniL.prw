//+----------------------------------------------------------------------------------------------+//
//|Empresa  - Logithink                                                                          |//
//|          - Av Dr JosÃ© Bonifacio Coutinho Nogueira, 150, Campinas/SP                         |//
//|          - Fone: 4003-6585                                                                   |//
//|          - Site: www.logithink.it                                                            |//
//+----------------------------------------------------------------------------------------------+//
//|Programa  | APIOMNIL             | Autor | Alexandre Marson          | Data |  19/07/2021     |//
//+----------------------------------------------------------------------------------------------+//
//|Uso       | AMBIPAR                                                                           |//
//+----------------------------------------------------------------------------------------------+//
//Atu. 2022/02/20. Anderson Fernandes - #94034 - Correção mais de um DOC por viagem
/*Atu 2023.10.25. Anderson Fernandes - Correção conexao DBF pós migração. */

#include 'protheus.ch'
#include 'restful.ch'
#Include "topconn.ch"

User Function ApiOLJob()

	Local nI
	Local aNEWSM0		:= {}
	Local nU			:= 0
	Private aSM0     	:= {}
	Private cUserName 	:= "Administrador"

/*	MsOpenDbf(.T., "DBFCDX", "SIGAMAT.EMP", "NEWSM0", .T., .F.)
	dbSetIndex("SIGAMAT.IND")
	Set(_SET_DELETED, .T.)

	dbSelectArea("NEWSM0")
	NEWSM0->(dbSetOrder(1))
	NEWSM0->(dbGotop())*/

	RpcClearEnv()
	RpcSetType(3)
	RpcSetEnv("00", "14143",,, "GFE")
	aNEWSM0 := FWLoadSM0()

	for nU := 1 to len(aNEWSM0)
		If aNEWSM0[nU][3] == "14"
			aAdd(aSM0,{aNEWSM0[nU][1], aNEWSM0[nU][2]})
		EndIf
	Next

	For nI := 1 To Len(aSM0)

		RpcClearEnv()
		RpcSetType(3)
		RpcSetEnv(aSM0[nI][1], aSM0[nI][2],,, "GFE")

		aAdd(aEmpresas, aSM0[nI][1] + aSM0[nI][2])

		ConOut("Incio | Integracao Omnilink | Empresa: " + aSM0[nI][1] + aSM0[nI][2] + " em " + DtoC(Date())+ " - " + Time())

		U_ApiOmniL()

		ConOut("Fim   | Integracao Omnilink | Empresa: " + aSM0[nI][1] + aSM0[nI][2] + " em " + DtoC(Date())+ " - " + Time())
		ConOut("@@@")

		RpcClearEnv()

	Next nI

	If Select("NEWSM0") > 0
		dbSelectArea("NEWSM0")
		NEWSM0->(dbCloseArea())
	EndIf

Return( Nil )


User Function ApiOmniL()
//	Private _USUARIO	:= SuperGetMv("ZZ_OLNKUSR", .F., "webcol_evonik@ambipar.com")
//	Private _USUARIO	:= SuperGetMv("ZZ_OLNKUSR", .F., "juliano.bariceli@ambipar.com")
	Private _USUARIO	:="thayla.sousa@ambipar.com"
//	Private _SENHA		:= SuperGetMv("ZZ_OLNKPWD", .F., "e32720e12dbb23f66773165b6124cc53")
//	Private _SENHA		:= SuperGetMv("ZZ_OLNKPWD", .F., "4d3c65d3c074e96373aeecd83c0d6cef")
	Private _SENHA		:= "45c005a50fb81c947ad97d4130fbf3f6"
	Private _WSDLURL	:= SuperGetMv("ZZ_OLNKURL", .F., "https://api.showtecnologia.com/api")
	Private _EMPWCOL	:= SuperGetMv("ZZ_OLNKWCL", .F., "62695036")

	Private _TOKEN		:= NIL

	Private _RASTREADOR	:= NIL
	Private _ULTIMOSEQ	:= NIL

	BEGIN SEQUENCE

		If !AliasInDic("ZL1")
			Help(,,'NOX3X2IX',,'Dicionario de dados desatualizado',1,0,,,,,, {'Atualize o dicionario de dados para criacao da tabela ZL1'})
			Break
		EndIf

		ChkFile("ZL1")

		// Verifica formato do parametro de definicao dos clientes que serao considerador pela rotina
		If Empty(_EMPWCOL)
			conout("Erro: Parametro ZZ_OLNKWCL nao informado ou nao separado por '/'.")
			BREAK
		EndIf

		// Obtem token
		If !fGetToken()   
			BREAK
		EndIf

		// Obtem posicao atual dos rastreadores
		If !fGetPosicao()
			BREAK
		EndIf

	END SEQUENCE

Return( Nil )

Static Function fGetToken()
	Local lRet		:= .T.
	Local oRest		:= Nil
	Local oJson		:= Nil
	Local oJsonRet	:= ""
	Local aHeadStr	:= {}
	Local cBodyStr	:= ""

	BEGIN SEQUENCE

		Aadd(aHeadStr, "Content-Type: application/json")
		AAdd(aHeadStr, "charset: UTF-8")

		cBodyStr := '{"user":"' + _USUARIO + '","password":"' + _SENHA + '"}'

		oRest := FWRest():New(_WSDLURL)
		oRest:SetPath("/login")
		oRest:SetPostParams(cBodyStr)

		If !(oRest:Post(aHeadStr))
			lRet := .F.
			conout( "Erro: " + oRest:GetLastError() )
			BREAK
		EndIf

		oJson := JSONObject():New()
		oJsonRet := oJson:FromJson( oRest:GetResult() )

		if ValType(oJsonRet) != "U"
			lRet := .F.
			conout( "Erro: " + oJsonRet )
			BREAK
		EndIf

		_TOKEN := oJson:GetJsonText("token")

		If Empty(_TOKEN)
			lRet := .F.
			conout( "Erro: Nao foi possivel capturar o token")
			BREAK
		EndIf

	END SEQUENCE

	FreeObj(oJson)
	FreeObj(oJsonRet)
	FreeObj(oRest)

Return( lRet )

Static Function fGetPosicao()
	Local lRet		:= .T.
	Local oRest		:= Nil
	Local oJson		:= Nil
	Local oJsonRet	:= Nil
	Local aHeadStr	:= {}
	Local aDados	:= {}

	Local nX		:= 0

	Local cPlaca	:= ""
	Local cData		:= ""
	Local cSerial	:= ""
	Local cLat		:= ""
	Local cLng		:= ""
	Local cEnd		:= ""

	Local cCodVei	:= ""
	Local cViagem	:= ""
	Local cDataPre	:= ""
	Local cDataEnt	:= ""
	Local cCodOCo	:= ""

	Local cQry		:= ""
	Local cAliasQry	:= ""
	Local dDatfrot	:= ""
	Local cEmpWCol	:= FormatIn(_EMPWCOL, "/")

	Local cSeekZL1	:= ""
 	BEGIN SEQUENCE

        dDatfrot := alltrim(str(year(date())))+alltrim(str(month(date())))+"01"

		// Querie para obter as viagens ativas dos clientes parametrizados em ZZ_OLNKWCL
		cQry:="SELECT 		DTQ_FILIAL," + CRLF
		cQry+="				DTQ_FILORI," + CRLF
		cQry+="				DTQ_VIAGEM," + CRLF
		cQry+="				DTC_NFEID," + CRLF
		cQry+="				DA3_PLACA," + CRLF
		cQry+="				A2_CGC," + CRLF
		cQry+="				DTW_DATPRE AS DTW_DATPRE," + CRLF
		cQry+="				DTW_HORPRE AS DTW_HORPRE," + CRLF
		cQry+="				DUA_CODOCO AS DUA_CODOCO," + CRLF
		cQry+="				DUA_DATOCO AS DUA_DATOCO," + CRLF
		cQry+="				DUA_HOROCO AS DUA_HOROCO," + CRLF
		cQry+="				DTC_CLIDEV," + CRLF
		cQry+="				DTC_LOJDEV," + CRLF
		cQry+="				DTW_ATIVID AS DTW_ATIVID" + CRLF
		cQry+="	FROM		" + RetSqlName("DTQ") + " DTQ (NOLOCK) " + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DTR") + " DTR (NOLOCK) " + CRLF
		cQry+="	ON			DTR.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DTR_FILIAL = DTQ_FILIAL" + CRLF
		cQry+="	AND			DTR_FILORI = DTQ_FILORI" + CRLF
		cQry+="	AND			DTR_VIAGEM = DTQ_VIAGEM" + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DA3") + " DA3 (NOLOCK) " + CRLF
		cQry+="	ON			DA3.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DA3_FILIAL = DTR_FILIAL" + CRLF
		cQry+="	AND			DA3_COD    = DTR_CODVEI" + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("SA2") + " SA2 (NOLOCK) " + CRLF
		cQry+="	ON			SA2.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			A2_FILIAL = DTR_FILIAL" + CRLF
		cQry+="	AND			A2_COD    = DTR_CODFOR" + CRLF
		cQry+="	AND			A2_LOJA   = DTR_LOJFOR" + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DTA") + " DTA (NOLOCK) " + CRLF
		cQry+="	ON			DTA.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DTA_FILIAL = DTR_FILIAL" + CRLF
		cQry+="	AND			DTA_FILORI = DTR_FILORI" + CRLF
		cQry+="	AND			DTA_VIAGEM = DTR_VIAGEM" + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DT6") + " DT6 (NOLOCK) " + CRLF
		cQry+="	ON			DT6.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DT6_FILIAL = DTA_FILIAL" + CRLF
		cQry+="	AND			DT6_FILORI = DTA_FILORI" + CRLF
		cQry+="	AND			DT6_FILDOC = DTA_FILDOC" + CRLF
		cQry+="	AND			DT6_DOC    = DTA_DOC" + CRLF
		cQry+="	AND			DT6_SERIE  = DTA_SERIE" + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DTC") + " DTC (NOLOCK) " + CRLF
		cQry+="	ON			DTC.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DTC_FILIAL = DT6_FILIAL" + CRLF
		cQry+="	AND			DTC_FILORI = DT6_FILORI" + CRLF
		cQry+="	AND			DTC_FILDOC = DT6_FILDOC" + CRLF
		cQry+="	AND			DTC_LOTNFC = DT6_LOTNFC" + CRLF
		cQry+="	AND			DTC_CLIDEV IN " + cEmpWCol + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DTW") + " DTW (NOLOCK) " + CRLF
		cQry+="	ON			DTW.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DTW_FILIAL = DTQ_FILIAL" + CRLF
		cQry+="	AND			DTW_FILORI = DTQ_FILORI" + CRLF
		cQry+="	AND			DTW_VIAGEM = DTQ_VIAGEM" + CRLF
		cQry+="	AND			DTW.R_E_C_N_O_ = ( " + CRLF
		cQry+="									SELECT		MAX(DTWX.R_E_C_N_O_) " + CRLF
		cQry+="									FROM		DTW000 DTWX (NOLOCK) " + CRLF
		cQry+="									WHERE		DTWX.D_E_L_E_T_ = '' " + CRLF
		cQry+="									AND			DTWX.DTW_FILIAL = DTQ_FILIAL " + CRLF
		cQry+="									AND			DTWX.DTW_FILORI = DTQ_FILORI " + CRLF
		cQry+="									AND			DTWX.DTW_VIAGEM = DTQ_VIAGEM" + CRLF
		cQry+="									) " + CRLF
		cQry+="	INNER JOIN	" + RetSqlName("DUA") + " DUA (NOLOCK) " + CRLF
		cQry+="	ON			DUA.D_E_L_E_T_ = ''" + CRLF
		cQry+="	AND			DUA_FILIAL = DTQ_FILIAL" + CRLF
		cQry+="	AND			DUA_FILORI = DTQ_FILORI" + CRLF
		cQry+="	AND			DUA_VIAGEM = DTQ_VIAGEM" + CRLF
		cQry+="	AND			DUA.R_E_C_N_O_ = ( " + CRLF
		cQry+="									SELECT		MAX(DUAX.R_E_C_N_O_)  " + CRLF
		cQry+="									FROM		DUA000 DUAX (NOLOCK)  " + CRLF
		cQry+="									WHERE		DUAX.D_E_L_E_T_ = '' " + CRLF
		cQry+="									AND			DUAX.DUA_FILIAL = DTQ_FILIAL " + CRLF
		cQry+="									AND			DUAX.DUA_FILORI = DTQ_FILORI " + CRLF
		cQry+="									AND			DUAX.DUA_VIAGEM = DTQ_VIAGEM " + CRLF
		cQry+="								) " + CRLF
		cQry+="	WHERE 		DTQ.D_E_L_E_T_ = '' " + CRLF
		cQry+="	AND			DTQ_FILIAL = '14'" + CRLF
		//cQry+="	AND			DTQ_FILORI = '" + FwCodFil()  + "'" + CRLF
		cQry+="	AND 		DTQ_DATGER >= '"+dDatfrot+"'" + CRLF
		cQry+="	AND 		DUA_CODOCO <> 'TFVG' " + CRLF
		cQry+="	AND 		DA3.DA3_PLACA IN ('EGA5G03', 'FRU6F45') " + CRLF
		cQry+="	AND			(" + CRLF
		cQry+="					SELECT		COUNT(1)" + CRLF
		cQry+="					FROM		" + RetSqlName("ZL1") + " ZL1 (NOLOCK) " + CRLF
		cQry+="					WHERE		ZL1.D_E_L_E_T_ = ''" + CRLF
		cQry+="					AND			ZL1_FILIAL = DTQ_FILIAL" + CRLF
		cQry+="					AND			ZL1_FILORI = DTQ_FILORI" + CRLF
		cQry+="					AND			ZL1_VIAGEM = DTQ_VIAGEM" + CRLF
		cQry+="					AND			ZL1_CHVNFE = DTC_NFEID" + CRLF
		cQry+="					AND			ZL1_CODOCO = '01' "  + CRLF
		cQry+="				) = 0" + CRLF
		cQry+="	 ORDER BY DA3.DA3_PLACA" + CRLF

	cAliasQry := MPSysOpenQuery(cQry)

	Do While (cAliasQry)->( !EoF() )

		cCodVei		:= Upper(AllTrim(StrTran((cAliasQry)->DA3_PLACA,"-","")))
		cViagem		:= AllTrim((cAliasQry)->DTQ_VIAGEM)
		cCodOco		:= AllTrim((cAliasQry)->DUA_CODOCO)
		cFilTes := (cAliasQry)->DTQ_FILORI

		If !Empty( (cAliasQry)->DTW_DATPRE )
			cDataPre	:= SubStr((cAliasQry)->DTW_DATPRE,1,4)+"-"+SubStr((cAliasQry)->DTW_DATPRE,5,2)+"-"+SubStr((cAliasQry)->DTW_DATPRE,7,2)
		Else
			cDataPre	:= ""
		EndIf

		If AllTrim((cAliasQry)->DUA_CODOCO) == "01" .And.  !Empty( (cAliasQry)->DUA_DATOCO )
			cDataEnt	:= SubStr((cAliasQry)->DUA_DATOCO,1,4)+"-"+SubStr((cAliasQry)->DUA_DATOCO,5,2)+"-"+SubStr((cAliasQry)->DUA_DATOCO,7,2) + ;
				Space(1) + ;
				SubStr((cAliasQry)->DUA_HOROCO,1,2)+":"+SubStr((cAliasQry)->DUA_HOROCO,3,2)+":00"
		Else
			cDataEnt	:= ""
		EndIf
		aHeadStr:={}

		Aadd(aHeadStr, "Content-Type: application/json")
		AAdd(aHeadStr, "charset: UTF-8")
		AAdd(aHeadStr, "x-access-token: " + _TOKEN)

		cAtuDat := alltrim(str(year(date()))) +"-"+alltrim(str(month(date())))+"-"+alltrim((day2str(date())))+Space(1)+"00:58:39"

		cJson := '{'
		cJson += '  "datahora": "'+cAtuDat+'",'
		cJson += '  "campos": ["veiculo","data","serial", "localizacao"],'
		cJson += '  "placas": ["'+alltrim(cCodVei)+'"]'
		cJson += '}'

		oJson := JSONObject():New()
		oJson:FromJson(cJson)

		oRest := FWRest():New(_WSDLURL)
		oRest:SetPath("/frotas/monitoramento/grid")
		oRest:SetPostParams(oJson:ToJson())

		If !(oRest:Post(aHeadStr))
			lRet := .F.
			conout( "Erro: " + oRest:GetLastError() )
			(cAliasQry)->( dbSkip() )
			Loop
		EndIf

		oRJson := JSONObject():New()
		oRJson:FromJson( oRest:GetResult() )

		if ValType(oJsonRet) != "U"
			lRet := .F.
			conout( "Erro: " + oJsonRet )
			BREAK
		EndIf

	    aadd(aDados,oRJson['dados']['grid'])

		If Len(aDados[1]) == 0
			lRet := .F.
			conout( "Erro: Nao existe dados de geolocalizacao")
			BREAK
		EndIf

		If !Empty(cCodVei)

			For nX:=1 to Len(aDados[1])

				cPlaca		:= Upper(AllTrim(StrTran(aDados[1][nX]['veiculo']['placa'],"-","")))
				cData		:= AllTrim(aDados[1][nX]["data"])
				cSerial		:= Upper(AllTrim(aDados[1][nX]["serial"]))
				cLat		:= cValToChar(Round(aDados[1][nX]['localizacao']['latitude'],4))
				cLng		:= cValToChar(Round(aDados[1][nX]['localizacao']['longitude'],4))
				cEnd		:= Upper(AllTrim(NoAcento(DecodeUTF8(aDados[1][nX]['localizacao']['endereco'], "cp1252"))))

				If cPlaca == cCodVei .And. AllTrim(cLat) != "0" .And. AllTrim(cLng) != "0"
					cSeekZL1 := FwxFilial()+;
					FwCodFil()+;
					Padr(cViagem, TamSX3("ZL1_VIAGEM")[01])+;
					Padr(cLat, TamSX3("ZL1_LATITU")[01])+;
					Padr(cLng, TamSX3("ZL1_LONGET")[01])+;
					Padr(cCodOCo, TamSX3("ZL1_CODOCO")[01])+;
					Padr(cData, TamSX3("ZL1_DTHRGE")[01])+;
					Padr(AllTrim((cAliasQry)->DTC_NFEID ), TamSX3("DTC_NFEID")[01])

				    DbSelectArea("ZL1")
				    DbSetOrder(04)
			        if  !DbSeek(cSeekZL1)
					    Exit
				    EndIf
				EndIf

			Next nX

			

			If cPlaca == cCodVei .And. AllTrim(cLat) != "0" .And. AllTrim(cLng) != "0"
	
				lVeri := .f.
				If cCodOCo <> '01'
					lveri := .T.
				EndIf

				cQueZL1 := " SELECT	 * "
				cQueZL1 += " FROM " + RetSqlName("ZL1")
				cQueZL1 += " WHERE ZL1_VIAGEM = '"+cViagem+"' "
				cQueZL1 += " AND ZL1_CHVNFE = '"+AllTrim((cAliasQry)->DTC_NFEID )+"' "
				cQueZL1 += " AND ZL1_LONGET = '"+cLng+"' "
				cQueZL1 += " AND ZL1_LATITU = '"+cLat+"' "
				cQueZL1 += " AND D_E_L_E_T_ = '' "

				If SELECT("cQueZL1") > 0
					cQueZL1->(DbCloseArea())
				EndIf

				TcQuery cQueZL1 New Alias "cQueZL1"

				If cQueZL1->(EOF())	.OR. !lVeri
					If ZL1->( !Found() )

						RecLock("ZL1", .T. )
						ZL1->ZL1_FILIAL := FwxFilial()
						ZL1->ZL1_FILORI := cFilTes//FwCodFil()
						ZL1->ZL1_VIAGEM := cViagem
						ZL1->ZL1_CODRAS := cSerial
						ZL1->ZL1_CHVNFE := AllTrim((cAliasQry)->DTC_NFEID )
						ZL1->ZL1_CODVEI := cCodVei
						ZL1->ZL1_CGCTRA := AllTrim( SM0->M0_CGC ) //AllTrim((cAliasQry)->A2_CGC )
						ZL1->ZL1_CODOCO := cCodOCo
						ZL1->ZL1_LONGET := cLng
						ZL1->ZL1_LATITU := cLat
						ZL1->ZL1_ENDERE := cEnd
						ZL1->ZL1_DTHRGE := cData
						ZL1->ZL1_STATUS := "0"
						ZL1->ZL1_CODCLI := AllTrim((cAliasQry)->DTC_CLIDEV )
						ZL1->ZL1_LOJCLI := AllTrim((cAliasQry)->DTC_LOJDEV )
						ZL1->ZL1_DATPRE := cDataPre
						ZL1->ZL1_DATENT := cDataEnt
						ZL1->ZL1_ATIVID := AllTrim((cAliasQry)->DTW_ATIVID )
						ZL1->( MsUnlock() )

					EndIf
				EndIf
				cQueZL1->(DbCloseArea())
			EndIf

		EndIf

		(cAliasQry)->( dbSkip() )

	EndDo

END SEQUENCE

If !Empty(cAliasQry) .And. Select(cAliasQry) > 0
	(cAliasQry)->( dbCloseArea() )
EndIf

FreeObj(aDados)
FreeObj(oJson)
FreeObj(oJsonRet)
FreeObj(oRest)

Return( lRet )
