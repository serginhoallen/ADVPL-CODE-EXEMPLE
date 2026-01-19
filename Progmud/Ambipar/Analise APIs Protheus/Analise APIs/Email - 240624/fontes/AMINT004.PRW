#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#INCLUDE "FILEIO.CH"

User Function AMINT004()
Return .T.


	#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINT004
Projeto Acqua
Método GET da API para retornar as informações do arquivo xml da nota fiscal de entrada
@author    George Guerra
@version   12.1.33
@since     08/07/2022
/*/
//------------------------------------------------------------------------------------------

	WSRESTFUL thomp_consultanotaentrada DESCRIPTION "WebService Rest Consulta de Nota Fiscal de Entrada"

		WSDATA cnpj			  	AS STRING
		WSDATA chavenfe       	AS CHARACTER OPTIONAL
		WSDATA cnpjfornecedor 	AS CHARACTER OPTIONAL
		WSDATA notafiscal   	AS CHARACTER OPTIONAL
		WSDATA datade     		AS CHARACTER OPTIONAL
		WSDATA dataate     		AS CHARACTER OPTIONAL
		WSDATA nomeFornecedor	AS CHARACTER OPTIONAL
		WSDATA retornaArquivos  AS BOOLEAN OPTIONAL

		WSMETHOD GET DESCRIPTION "Consulta de Nota Fiscal de Entradas" WSSYNTAX "/thomp_consultanotaentrada/" PATH "/thomp_consultanotaentrada/"

	END WSRESTFUL



WSMETHOD GET WSSERVICE thomp_consultanotaentrada

	Local lGet			:= .T.						AS LOGICAL
	Local oObjRet		:= QryResponse():New()		AS OBJECT
	Local cDescRet  	:= ''						AS CHARACTER
	Local nStatRet  	:= 400						AS NUMERIC
	Local cErrorBloc	:= ''						AS CHARACTER
	Local cApiKey 		:= ''						AS CHARACTER
	Local lErroBloc		:= .F.						AS LOGICAL
	Local bErrorBloc	:= ErrorBlock({ |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) })		AS CODEBLOCK

	Private oUDLOGFONTE	:= UDLOGFONTE():New('AMINCLPV',.F.)
	Private oXmlRet		:= Nil              AS OBJECT
	Private oObjSecun	:= Nil              AS OBJECT

	// -------------------------------------
	// Faz Autenticação via APITOKEN [SX6]
	// --------------------------------------
	::SetHeader('Access-Control-Allow-Credentials' , "true")

	cApiKey := ::GetHeader('api-key')

	If U_ChkApiKey( cApiKey )

		Begin Sequence

			Default ::cnpj			 := ""
			Default ::chavenfe       := ""
			Default ::cnpjfornecedor := ""
			Default ::notafiscal	 := ""
			Default ::datade      	 := ""
			Default ::dataate      	 := ""
			Default ::nomeFornecedor := ""
			Default ::retornaArquivos := .F.

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			IF !ExistDir(LOG_DIRECTORY)
				MakeDir(LOG_DIRECTORY)
			EndIF

			oObjRet:SetEmpresa(::cnpj)

			If Len(oObjRet:aEmpresa) == 0
				nStatRet    := 401
				cDescRet    := "CNPJ emitente " + ::cnpj + " não possui uma filial correspondente no protheus..."
				oUDLOGFONTE:Write(cDescRet)
				Break
			Endif

			::SetContentType('application/problem+json')        // define o formato do retorno

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/thomp_consultanotaentrada/')
			oObjRet:SetEntidade('nota')

			/*
			RpcClearEnv()
			RpcSetType(3)
			RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])
			*/

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			fGet(oObjRet, ::chavenfe, @nStatRet, @cDescRet, ::cnpjfornecedor, ::notafiscal, ::datade, ::dataate, ::nomeFornecedor, ::retornaArquivos)

		End Sequence

		ErrorBlock(bErrorBloc)

		If lErroBloc
			If nStatRet == 200
				nStatRet := 401
				cDescRet := "Erro fatal na execução da consulta: " + cErrorBloc
			EndIf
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
		oObjRet:SetInstance('/thomp_consultanotaentrada/')
		oObjRet:SetEntidade('nota')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet

Static Function fGet(oObjRet, cChaveNfe, nStatRet, cDescRet, cFornecedor, cNotaFiscal, cDataDe, cDataAte,cNomeFornecedor,lRetornaArquivos)

	Local cQuery        := ""				AS CHARACTER
	Local cXML          := ""               AS CHARACTER
	Local cError        := ""               AS CHARACTER
	Local cWarning      := ""               AS CHARACTER
	Local cFiltro       := ""               AS CHARACTER
	Local aArrPrinc     := {}               AS ARRAY
	Local aNotas        := {}               AS ARRAY
	Local oNotas
	Local nZ			:= 0				AS NUMERIC
	Local cAlias        := GetNextAlias()	AS CHARACTER
	Local oStatement    := FWPreparedStatement():New()	AS OBJECT
	Local cFileXML      := ""
	Local cFilePDF      := ""
	Local cDoc          := ""
	Local cSerie        := ""
	Local cCNPJ         := ""
	Local cPath_File    := "\nf-e\"

	Local oJson := LTJsonObject():New()
	Local oData := LTJsonObject():New()


	aArrPrinc	:= { ;
		{"dataHoraEmissao", "oXmlRet:_NfeProc:_Nfe:_InfNfe:_Ide:_DHEmi:Text"},;
		{"valorNota", "oXmlRet:_NfeProc:_Nfe:_InfNfe:_Total:_IcmsTot:_vNF:Text"},;
		{"nomeFornecedor", "oXmlRet:_NfeProc:_Nfe:_InfNfe:_emit:_xNome:Text"};
		}

	If ! Empty(cFornecedor)
		cFiltro += " AND ZNF.ZNF_CNPJ = '"+cFornecedor+"'"
	EndIf
	If ! Empty(cNotaFiscal)
		cFiltro += " AND substring(ZNF.ZNF_CHAVE,26,9) LIKE '%"+cNotaFiscal+"%'"
	EndIf
	If ! Empty(cNomeFornecedor)
		cFiltro += " AND UPPER(ZNF.ZNF_NOME) LIKE '%"+Upper(cNomeFornecedor)+"%'"
	EndIf
	If ! Empty(cChaveNfe)
		cFiltro += " AND ZNF.ZNF_CHAVE = '"+cChaveNfe+"'"
	EndIf
	If ! Empty(cDataDe)
		cFiltro += " AND ZNF.ZNF_DTEMIS >= '"+cDataDe+"'"
	EndIf
	If ! Empty(cDataAte)
		cFiltro += " AND ZNF.ZNF_DTEMIS <= '"+cDataAte+"'"
	EndIf

	cQuery  := "SELECT"
	cQuery  += "      ZNF.ZNF_FILIAL, substring(ZNF.ZNF_CHAVE,26,9) DOC,substring(ZNF.ZNF_CHAVE,23,3) SERIE, ZNF_CHAVE,"
	cQuery  += "      CASE"
	cQuery  += "      	WHEN F1_STATUS IS NULL THEN 'Nota Fiscal não Inserida'" //Nota não inserida
	cQuery  += "      	WHEN F1_STATUS = '' THEN 'Nota Fiscal não Classificada'"    //Pré-nota não classificada
	cQuery  += "      	ELSE 'Nota Fiscal Classificada'"                        //Nota fiscal classificada
	cQuery  += "      END STATUS,ZNF.R_E_C_N_O_ ZNFRECNO"
	cQuery  += "   FROM " + RetSQLName("ZNF") + " ZNF"
	cQuery  += "      LEFT JOIN "+RetSqlName("SF1")+" SF1 ON"
	cQuery  += "      F1_FILIAL = '"+xFilial("ZNF")+"' AND"
	cQuery  += "      F1_CHVNFE = ZNF_CHAVE AND"
	cQuery  += "      SF1.D_E_L_E_T_ = ''"
	cQuery  += "   WHERE ZNF.ZNF_FILIAL = '" + xFilial("ZNF") + "'"
	cQuery  += cFiltro
	cQuery  += "       AND ZNF_TPDOC = 'NF-e'"
	cQuery  += "       AND ZNF.ZNF_DOC = ''"
	cQuery  += "       AND ZNF.D_E_L_E_T_ = ''"

	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf

	oStatement:SetQuery(cQuery)
	//For nP := 1 To Len(aArrCmpos)
	//    oStatement:SetString(nP, aArrCmpos[nP])
	//Next nP

	PLSQuery(oStatement:GetFixQuery(), cAlias)

	(cAlias)->(DbGoTop())

	nStatRet  := 200
	cDescRet  := 'Consulta realizada com sucesso.'

	If (cAlias)->(EoF())
		cDescRet  := 'Nenhum registro encontrado.'
		nStatRet  := 201
	Else

		While ! (cAlias)->(EoF())

			//aArrNodes  := {}
			//aArrayNotas := {}

			//DbSelectarea("ZNF")
			//ZNF->(DbSetOrder(1))
			//ZNF->(DbGoTop())
			//If ZNF->(DbSeek(xFilial("ZNF") + (cAlias)->ZNF_CHAVE))
			ZNF->(dbGoTo((cAlias)->ZNFRECNO))

			cXML    := ZNF->ZNF_XML
			oXmlRet := XMLParser(cXML, "_", @cError, @cWarning)

			If !Empty(cXML) //.AND. Utils():GetType("oXmlRet:_NfeProc") <> "U"

				//Retorna arquivo com XML da NFe
				If lRetornaArquivos
					cDoc   := AllTrim(oXmlRet:_NfeProc:_Nfe:_InfNfe:_Ide:_nNF:Text)
					cSerie := AllTrim(oXmlRet:_NfeProc:_Nfe:_InfNfe:_Ide:_serie:Text)
					cCNPJ  := AllTrim(oXmlRet:_NfeProc:_Nfe:_InfNfe:_emit:_CNPJ:Text)
					cFileXML := U_RETXML_AMFUNCNF(cPath_File,cXML,cDoc,cSerie,cCNPJ)
					cFilePDF := U_PDFNFE_AMFUNCNF(cPath_File,ZNF->ZNF_CHAVE,cXML)
				EndIf

				oNotas := LTJsonObject():New()
				oNotas:PutVal("numero", AllTrim((cAlias)->DOC))
				oNotas:PutVal("serie" , AllTrim((cAlias)->SERIE))

				For nZ := 1 To Len(aArrPrinc)
					If Utils():GetType(aArrPrinc[nZ][2]) <> "U"
						//AAdd(aArrayNotas, { aArrPrinc[nZ][1], &(aArrPrinc[nZ][2]), .T., "C" })
						oNotas:PutVal(aArrPrinc[nZ][1] , StrTran(StrTran(AllTrim(&(aArrPrinc[nZ][2])),"'",""),'"',''))
						//cConteud := fRemAsc(Alltrim(EncodeUTF8(&(cVarConte))))
						//oNotas:PutVal(aArrPrinc[nZ][1], cConteud)
					EndIf
				Next nZ

				oNotas:PutVal("chaveNFe" , AllTrim((cAlias)->ZNF_CHAVE) )
				oNotas:PutVal("status"   , Alltrim(EncodeUTF8((cAlias)->STATUS)) )
				If lRetornaArquivos
					oNotas:PutVal("xml"      ,U_RETB64_AMFUNCNF(cFileXML) )
					oNotas:PutVal("pdf"      ,U_RETB64_AMFUNCNF(cFilePDF) )
				EndIf

				AADD(aNotas,oNotas)

				Ferase(cFileXML)
				Ferase(cFilePDF)
			EndIf
			//EndIf

			(cAlias)->(DbSkip())

		EndDo

		//AAdd(aArrayDados, aNotas)
		If Len(aNotas) > 0
			oData:PutVal("nota", aNotas)
		Else
			nStatRet  := 201
			cDescRet  := 'Nenhum registro encontrado.'
		EndIf

	EndIf

	(cAlias)->(DbCloseArea())

	oStatus := LTJsonObject():New()
	oStatus:PutVal("status", nStatRet)
	oStatus:PutVal("codigo", "001")
	oStatus:PutVal("descricao", cDescRet)
	oStatus:PutVal("instance", "/thomp_consultanotaentrada/")

	oJson:PutVal("status",oStatus)

	If Len(aNotas) > 0
		oJson:PutVal("data", oData)
	EndIf

	cJson := oJson:ToJson()

	oObjRet:SetCodigo('001')
	oObjRet:SetDescricao(cDescRet)
	oObjRet:SetEntidade('nota')
	//oObjRet:SetArrData(aArrayDados)
	oObjRet:SetJsonRet(cJson)

Return(.T.)


Static Function fRemASC(cString)
	Local aPesq		:= {Chr(13)+CHR(10), '"', '¥', 'ª', '$', '*', '\', "'"}
	Local nX		:= 0
	Default cString := ""

	// Remove caracteres
	If !Empty(cString)
		For nX := 1 To Len(aPesq)
			cString := StrTran(cString, aPesq[nX])
		Next nX
	EndIf
Return cString
