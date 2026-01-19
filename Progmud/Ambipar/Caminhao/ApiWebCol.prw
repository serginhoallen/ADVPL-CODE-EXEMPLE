//+----------------------------------------------------------------------------------------------+//
//|Empresa  - Logithink                                                                          |//
//|          - Av Dr JosÃ© Bonifacio Coutinho Nogueira, 150, Campinas/SP                         |//
//|          - Fone: 4003-6585                                                                   |//
//|          - Site: www.logithink.it                                                            |//
//+----------------------------------------------------------------------------------------------+//
//|Programa  | APIWEBCOL            | Autor | Alexandre Marson          | Data |  25/05/2021     |//
//+----------------------------------------------------------------------------------------------+//
//|Uso       | AMBIPAR                                                                           |//
//+----------------------------------------------------------------------------------------------+//
/*OBS 2023.10.25. Anderson Fernandes - Correção conexao DBF pós migração. */

#include 'protheus.ch'
#include 'restful.ch'

User Function ApiWCJob(aSM0)

	Local nI
	Local nSleep		:= 	1  as numeric

	//Private aSM0      	:= {}
	Private cUserName 	:= "Administrador"

	Default aSM0    	:= {'00', '14154'}

	cSemaforo			:= "\semaforo\ApiWCJob"+aSM0[1]+"_"+aSM0[2]+".LCK"
	Begin Sequence
		//criação de semaforo
/*	Do While ( nHdlLock := FCreate(cSemaforo) ) < 0	//Atualização 2018.07.12. Eurai Rapelli - Estorna itens liberados
		Sleep(nSleep)
		nSleep++
		If nSleep > 10
			ConOut("Aguardando | Integracao WebCol |  em " + DtoC(Date())+ " - " + Time())
			Break
		Endif
	EndDo*/

/*	MsOpenDbf(.T., "DBFCDX", "SIGAMAT.EMP", "NEWSM0", .T., .F.)
	dbSetIndex("SIGAMAT.IND")
	Set(_SET_DELETED, .T.)

	dbSelectArea("NEWSM0")
	NEWSM0->(dbSetOrder(1))
	NEWSM0->(dbGotop())*/

/*	While !NEWSM0->( EOF() )
		If Left(NEWSM0->M0_CODFIL,2) == "14"
			aAdd(aSM0,{AllTrim(NEWSM0->M0_CODIGO), AllTrim(NEWSM0->M0_CODFIL)})
		EndIf
		NEWSM0->(dbSkip())
	EndDo*/

//	For nI := 1 To Len(aSM0)

		RpcClearEnv()
		RpcSetType(3)
		RpcSetEnv(aSM0[1], aSM0[2],,, "GFE")

		aAdd(aEmpresas, aSM0[1] + aSM0[2])

		ConOut("Incio | Integracao WebCol | Empresa: " + aSM0[1] + aSM0[2] + " em " + DtoC(Date())+ " - " + Time())

		U_ApiWebCol()

		ConOut("Fim   | Integracao WebCol | Empresa: " + aSM0[1] + aSM0[2] + " em " + DtoC(Date())+ " - " + Time())
		ConOut("@@@")

		RpcClearEnv()

//	Next nI

	If Select("NEWSM0") > 0
		dbSelectArea("NEWSM0")
		NEWSM0->(dbCloseArea())
	EndIf
	End Sequence
Return( Nil )


User Function ApiWebCol()

	Private _USUARIO	:= SuperGetMv("ZZ_WCOLEML", .F., "webcol_evonik@ambipar.com")
	Private _SENHA  	:= SuperGetMv("ZZ_WCOLPWD", .F., "fCgChpDDZeScZlB")
	Private _TOKEN  	:= ""
	Private _DIRSAVE	:= AllTrim(SuperGetMv("ZZ_WCOLDIR", .F., "C:\WEBCOL\"))
	Private _ARQSAVE	:= "wc_" + AllTrim(FwxFilial()) + AllTrim(FwCodFil()) + "_" + DtoS(Date()) + StrTran(Left(Time(),6),":","") + ".txt"
	Private _WRITELOG	:= Nil

	BEGIN SEQUENCE
		
	/*	if !fSaveLog()
			Help(,,'NOARQLOG',,'Impossivel criar arquivo de log.',1,0,,,,,, {'Verifique o caminho informado no parametro ZZ_WCOLDIR.'})
			BREAK
		EndIf

		If !AliasInDic("ZL1")
			Help(,,'NOX3X2IX',,'Dicionario de dados desatualizado',1,0,,,,,, {'Atualize o dicionario de dados para criacao da tabela ZL1'})
			BREAK
		EndIf
		
		//ChkFile("ZL1")*/

		If !fGetToken()
			ConOut("WEBCOL | Erro ao gerar TOKEN") 
			BREAK
		EndIf
		
		fGeoLocate()

		/*fCanhoto()*/

	END SEQUENCE

Return( Nil )


Static Function fGetToken()
	LOCAL lRet		:= .T.
	Local oRest     := Nil
	Local cUri      := SuperGetMv("ZZ_WCOLLGN", .F., "https://base.evonik.webcol.systems/login")
	Local aHeadStr  := {}
	Local cBodyStr  := ""
	Local oJson     := Nil

	BEGIN SEQUENCE

		aadd(aHeadStr,"Content-Type: application/json; charset=utf-8")

		cBodyStr := '{"email":"' + _USUARIO + '","password":"' + _SENHA + '"}'

		oRest := FWRest():New(cUri)
		oRest:SetPath("")
		oRest:SetPostParams(cBodyStr)
		
		If !(oRest:Post(aHeadStr))
			
			fSaveLog( Replicate("+",100) )
			fSaveLog( "@@ LOGIN" )
			fSaveLog( Space(3) + cUri )
			fSaveLog( "@@ HEADER" )
			aEval(aHeadStr, {|xValue| fSaveLog( Space(3) + AllTrim(xValue) ) })
			fSaveLog( "@@ BODY: " )
			fSaveLog( Space(3) + cBodyStr )
			fSaveLog( "@@ RETURN: " )
			fSaveLog( Space(3) + oRest:GetLastError() )

			lRet := .F.
			BREAK

		EndIf

		oJson    := JsonObject():New()
		oJson:fromJson( oRest:GetResult() )

		if ValType(oJson) == "C"
			lRet := .F.
			BREAK
		EndIf

		_TOKEN := oJson:GetJsonText("token")
		
		If Empty(_TOKEN)
			lRet := .F.
			BREAK
		EndIf

	END SEQUENCE

	FreeObj( oJson )
	FreeObj( oRest )
	
Return( lRet )


Static Function fGeoLocate() // GEOLOCALIZACAO
	Local lRet		:= .T.
	Local oRest     := Nil
	Local cUri      := SuperGetMv("ZZ_WCOLGEO", .F., "https://tracking.evonik.webcol.systems/invoice-geolocations/")
	Local aHeadStr  := {}
	Local cBodyStr  := ""
	Local oJson     := Nil
	Local cQry		:= ""
	Local cAliasQry	:= ""
	Local lErro		:= .F.
	Local cErro		:= ""

	BEGIN SEQUENCE
		
		cAtuDat := alltrim(str(year(date()))) +"-"+"01"+"-"+alltrim(str(month(date())))+Space(1)+"00:58:39"

		cQry := "SELECT		ZL1_FILIAL," + CRLF
		cQry += "			ZL1_FILORI," + CRLF
		cQry += "			ZL1_VIAGEM," + CRLF
		cQry += "			ZL1_CHVNFE," + CRLF
		cQry += "			ZL1_ENDERE," + CRLF
		cQry += "			ZL1_LATITU," + CRLF
		cQry += "			ZL1_LONGET," + CRLF
		cQry += "			ZL1_CODVEI," + CRLF
		cQry += "			ZL1_CGCTRA," + CRLF
		cQry += "			ZL1_DATPRE," + CRLF
		cQry += "			ZL1_CODOCO," + CRLF
		cQry += "			ZL1_DATENT," + CRLF
		cQry += "			ZL1_DTHRGE," + CRLF
		cQry += "			ZL1.R_E_C_N_O_ ZL1RECNO "                 + CRLF
		cQry += "FROM		" + RetSqlName("ZL1") + " ZL1 (NOLOCK) "  + CRLF
		cQry += "WHERE		ZL1.D_E_L_E_T_ = '' "                     + CRLF
		cQry += "AND		ZL1_FILIAL = '14'"       + CRLF
		//cQry += "AND		ZL1_FILORI = '" + FwCodFil() + "'"        + CRLF
		cQry += "AND		ZL1_STATUS = '0' "                        + CRLF
		cQry += "  AND CONVERT(datetime, LTRIM(RTRIM(ZL1_DTHRGE)), 103) >= CONVERT(datetime, '"+cAtuDat+"', 103) " + CRLF
		//cQry += "AND		ZL1_CHVNFE = '32231062695036004858550060000424591608282961' "
		cQry += "ORDER BY	ZL1_FILIAL, " + CRLF
		cQry += "			ZL1_FILORI, " + CRLF
		cQry += "			ZL1_VIAGEM, " + CRLF
		cQry += "			ZL1_CODOCO  " + CRLF

		ConOut("WEBCOL  | QUERY "+ cQry)
		cAliasQry := MPSysOpenQuery(cQry)

		Do While (cAliasQry)->( !EoF() )

			lRet	:= .T.
			lErro	:= .F.
			cErro	:= ""

			//Chamado #77222 - 20220117761069
			//Anderson Fernandes - Logithink - 2022.01.26.
			cLocali := (cAliasQry)->ZL1_DTHRGE
			If At("/",cLocali) > 0
				cData	:= SubStr(cLocali,1,10)
				//devido a configuração de data foi necessario fazer via função de strning
				cDataTra:= SubStr(cData,7,4)+"-"+SubStr(cData,4,2) +"-"+SubStr(cData,1,2)
				cLocali := StrTran(cLocali,cData,cDataTra)
			EndIf				

			//If aLLTRIM((cAliasQry)->ZL1_VIAGEM) == "085353"
			//	ALERT("AQUI")
			//EndIf	
			aHeadStr:={}
			aadd(aHeadStr,"Content-Type: application/json; charset=utf-8")
			aadd(aHeadStr,"Authorization: Bearer " + _TOKEN )

			cBodyStr := ''
			cBodyStr += '{'
			cBodyStr += '	"geolocations": ['
			cBodyStr += '		{'
			cBodyStr += '		"chave_nf":"' + AllTrim( (cAliasQry)->ZL1_CHVNFE ) + '"'
			cBodyStr += ','
			cBodyStr += '		"localizacao":"' + AllTrim( (cAliasQry)->ZL1_ENDERE ) + '"'
			cBodyStr += ','
			cBodyStr += '		"latitude":"' + AllTrim((cAliasQry)->ZL1_LATITU ) + '"'
			cBodyStr += ','
			cBodyStr += '		"longitude":"' + AllTrim((cAliasQry)->ZL1_LONGET ) + '"'
			cBodyStr += ','
			cBodyStr += '		"placa_veiculo":"' + AllTrim( (cAliasQry)->ZL1_CODVEI ) + '"'
			cBodyStr += ','
			cBodyStr += '		"cnpj_transportadora":"' + AllTrim( (cAliasQry)->ZL1_CGCTRA ) + '"'
			cBodyStr += ','
			cBodyStr += '		"previsao_entrega":"' + AllTrim( (cAliasQry)->ZL1_DATPRE ) + '"'
			cBodyStr += ','
			cBodyStr += '		"ocorrencia":' + cValToChar(Val(AllTrim( (cAliasQry)->ZL1_CODOCO )))
			cBodyStr += ','
			cBodyStr += '		"data_entrega":"' + AllTrim( (cAliasQry)->ZL1_DATENT ) + '"'
			cBodyStr += ','
			cBodyStr += '		"data_geolocalizacao":"' + cLocali + '"'
			cBodyStr += '		}'
			cBodyStr += '	]'
			cBodyStr += '}'

			oRest := FWRest():New(cUri)
			oRest:SetPath("")
			oRest:SetPostParams(cBodyStr)

			If !(oRest:Post(aHeadStr))

				fSaveLog( Replicate("+",100) )
				fSaveLog( "@@ INVOICE-GEOLOCATIONS" )
				fSaveLog( Space(3) + cUri )
				fSaveLog( "@@ HEADER" )
				aEval(aHeadStr, {|xValue| fSaveLog( Space(3) + AllTrim(xValue) ) })
				fSaveLog( "@@ BODY: " )
				fSaveLog( Space(3) + cBodyStr )
				fSaveLog( "@@ RETURN: " )
				fSaveLog( Space(3) + oRest:GetLastError() )

				lRet := .F.

			EndIf

			If lRet

				oJson := JSONObject():New()
				oJson:FromJson( oRest:GetResult() )

				If ValType(oJson) != "C"

					If Len(oJson:GetJsonObject("errors")) > 0
						lErro := .T.
						cErro := Upper(FwNoAccent(oJson:GetJsonObject("errors")[01]["errors"]))
						If Empty(cErro)
							cErro := Upper(FwNoAccent(oJson:GetJsonObject("errors")[01]["error"]))
						EndIf
					EndIf

					dbSelectArea("ZL1")
					dbSetOrder(01)
					dbGoTop()
					dbGoTo( (cAliasQry)->ZL1RECNO )

					RecLock("ZL1", .F.)
					ZL1->ZL1_STATUS := IIf( lErro, "E"	, "1" )
					ZL1->ZL1_WCERRO := IIf( lErro, cErro, "" )

					ZL1->( MsUnlock() )

				EndIf
			Else
				oJson := JSONObject():New()
				oJson:FromJson( oRest:GetResult() )

				If ValType(oJson) != "C"
					aError := oJson:GetJsonObject("error")
					If ValType(aError) <> 'U'
						If Len(aError:GetJsonObject("message")) > 0
							lErro := .T.
							cErro := Upper(FwNoAccent(aError:GetJsonObject("message")))
						EndIf
					Else	
						lErro := .T.
						cErro := "ERRO DE CONEXAO"
					EndIf	

					If lErro
						RecLock("ZL1", .F.)
						ZL1->ZL1_STATUS := IIf( lErro, "E"	, "1" )
						ZL1->ZL1_WCERRO := IIf( lErro, cErro, "" )

						ZL1->( MsUnlock() )
					EndIf
				EndIf
			EndIf

			(cAliasQry)->( dbSkip() )

		EndDo

	END SEQUENCE

	FreeObj( oJson )
	FreeObj( oRest )

Return( Nil )


Static Function fCanhoto() // IMAGEM DO CANHOTO
	Local lRet			:= .T.
	Local cUri      	:= SuperGetMv("ZZ_WCOLCHT", .F., "https://tracking.evonik.webcol.systems/upload-canhoto/")
	Local cImageDir   	:= SuperGetMv("ZZ_WCOLDIR", .F., "\canhoto")
	Local cRet      	:= ""
	Local cFilePath		:= ""
	Local cFileName		:= ""
	Local cFileExt		:= ""
	Local aFiles	 	:= {}
	Local nLenFiles		:= 0
	Local cFileMask		:= "*.*"
	Local cFile			:= ""
	Local nX			:= 0
	Local aHeadStr		:= {}
	Local cPostStr		:= ""
	Local cHttpPost		:= ""
	Local nTimeOut		:= 120
	Local cHeadRet		:= ""

	BEGIN SEQUENCE

		cFilePath := cImageDir + IIf( Right( cImageDir, 1) == "\", "", "\" )

		If !ExistDir( cFilePath )
			cRet := "Diretorio de imagens nao encontrado."
			lRet := .F.
			BREAK
		EndIf

		aFiles := Directory( cFilePath + cFileMask )

		nLenFiles := IIf( Len(aFiles) > 20, 20, Len(aFiles) )

		For nX:=1 To nLenFiles

			If !File(  cFilePath + aFiles[nX,1] )
				cRet := "Imagem " + aFiles[nX,1] + " nao encontrada."
				lRet := .F.
				Loop
			EndIf

			cFile := cFilePath + aFiles[nX,1]

			SplitPath(cFile,,,@cFileName,@cFileExt)

			If !(Lower(cFileExt) $ ".png/.jpg/.pdf")
				cRet := "Arquivo " + aFiles[nX,1] + " diferente de JPG/PNG/PDF."
				Loop
			EndIf

			aHeadStr := {}
			aadd(aHeadStr,"User-Agent: Mozilla/4.0 (compatible; Protheus " + GetBuild() + ")")
			aadd(aHeadStr,"Content-Type: multipart/form-data")
			aadd(aHeadStr,"Content-Type: text/xml")
			aadd(aHeadStr,"Authorization: Bearer " + _TOKEN )

			cPostStr := ""
			cPostStr += 'Content-Disposition: form-data; name="image"; filename="' + cFile + '"' + CRLF
			cPostStr += 'Content-Disposition: form-data; name="chave_nf"; value="' + "35210362695036003703550060002185601406905861" + '"' + CRLF
			cPostStr += 'Content-Disposition: form-data; name="image"; value="' + cFileName + cFileExt + '"' + CRLF

			cHttpPost := HttpPost(cUri,"",cPostStr,nTimeOut,aHeadStr,@cHeadRet)

			if !Empty(cHttpPost)
				If At( "ID", Upper(cHttpPost) ) > 0
					lRet := .T.
				Else
					lRet := .F.
				EndIf
			else
				lRet := .F.
			endif

		Next nX

	END SEQUENCE

Return( lRet )

Static Function fSaveLog( cLog, lSave )
	Local lRet		:= .T.
	Local cFileLOG	:= _DIRSAVE + IIf( Right( _DIRSAVE, 1) == "\", "", "\" ) + _ARQSAVE

	Default lSave	:= .F.

	BEGIN SEQUENCE

		If Empty(_DIRSAVE)
			BREAK
		EndIf

		If lSave
			_WRITELOG:Close()
			BREAK
		EndIf

		If _WRITELOG != Nil
			_WRITELOG:Write(cLog + CRLF )
			BREAK
		Endif

		If !ExistDir( _DIRSAVE )
			If MakeDir( _DIRSAVE ) != 0
				Help(,,'NODIRLOG',,'Diretorio para gravacao do log de processamento nao encontrado.',1,0,,,,,, {'Verifique o parametro ZZ_WCOLDIR'})
				lRet := .F.
				BREAK
			EndIf
		EndIf

		_WRITELOG := FWFileWriter():New(cFileLOG, .F.)

		If !_WRITELOG:Create()
			lRet := .F.
			BREAK
		Endif

	END SEQUENCE

Return( lRet )
