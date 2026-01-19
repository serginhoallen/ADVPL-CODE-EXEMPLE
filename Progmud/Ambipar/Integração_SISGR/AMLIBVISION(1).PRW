#INCLUDE 'protheus.ch'
#INCLUDE 'parmtype.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

#Define COLUNA_1		540
#Define COLUNA_2		880
#Define COLUNA_3		1130
#Define COLUNA_4		1380
#Define COLUNA_5		1850
#Define ALTURA_CABEC	80
#Define ALTURA_CAMPOS	80
#Define ALTURA_SACADO	210
#Define LARG_PONT		20
#Define ESP_PONT		20
#Define ALIN_ESQ		0
#Define ALIN_DIR		1
#Define ALIN_CEN		2
#Define MARGEM_ESQ		50
#Define MARGEM_DIR	 	2300
#Define PIC_DATAS		"dd/mm/yyyy"
#DEFINE PADRAO_SISGR    "S"
#DEFINE PADRAO_VISION   "V"
#DEFINE PADRAO_CARGO    "C"

/*/{Protheus.doc} AMLIBVISION
Biblioteca de funções para integração com o sistema Vision

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021

@obs     	Atualização 2023.10.24. Eurai Rapelli - #107854 - wTMH Ambipar: Problemas envio de notas para Vision e Sisgr (No 202310241270637
@obs		Atualização 2024.01.26. Eurai Rapelli -  #111473 - wTMH Ambipar: NFSe CANCELADA NAO RETORNA PRO VISION CONTROLLER (No 202401251369875
/*/
User Function AMGET_TOKEN(cURL,cPadrao,cErro,cJson_Envio,cJson_Retorno)
	Local cToken          := ""
	Local ckeyType        := ""
	Local cEndPoint       := ""
	Local aReqHead        := {}
	Local oJson
	Local oJSonRet
	Local cJSONSend       := ""
	Local cUsuario        := ""
	Local cPassword       := ""
	Local lSolicita       := .T.

	Default cJson_Envio   := ""
	Default cJson_Retorno := ""

	AAdd(aReqHead, 'Content-Type: application/json')

	// oRestClient := FWRest():New('https://lux.logithink.it:9002/wsproduto/')
	// oRestClient:setPath(SM0->M0_CGC+"/1")
	// If oRestClient:Get()
	// 	cRetorno	:= oRestClient:GetResult()
	// 	oLicResult	:= JsonObject():new()
	// 	cErroJson	:= oLicResult:fromJson(cRetorno)

	// 	If empty(cErroJson)
	// 		If upper(oLicResult:getJsonObject("status")) == 'OK'
	// 			lRet 		:= .T.
	// 		Else
	// 			cResult	:= oLicResult:GetJsonObject("mensagem")
	// 		Endif
	// 	Else
	// 		cResult	:= "O JSON retornado pelo link de licenças logithink é inválido."
	// 		cResult	+= CRLF + CRLF + " JSON retornado: " + allTrim(cRetorno)
	// 		cResult	+= CRLF + CRLF + " Erro apresentado ao converter o JSON recebido: " + allTrim(cErroJson)
	// 	Endif
	// Else
	//    cResult	:= "Não foi possível realizar a comunicação com o link de liberação de licenças logithink: " + cEnderecoIP
	//    cResult	+= CRLF + CRLF + "Por favor, confira a liberação deste endereço no firewall."
	//    cResult	+= CRLF + CRLF + "Erro apresentado: " + oRestClient:GetLastError()
	//    cResult	+= CRLF + CRLF + "Código HTTP(Exibido a partir da release 23): " + oRestClient:GetHTTPCode()
	// Endif

	If cPadrao == PADRAO_VISION
		cUsuario  := SuperGetMv("AM_USRLVIS",.F.,"PROTHEUS")
		cPassword    := SuperGetMv("AM_PASLVIS",.F.,"PROTHEUS")
		cEndPoint     := AllTrim(SuperGetMv("AM_EPLGVIS"  ,.F.,"/api/login"))
		//Formata senha no padrão MD5
		cPassword := Upper(MD5(cPassword,2))

		//Formata Json
		cJSONSend := '{'
		cJSONSend += '"usuario": "'+cUsuario+'",'
		cJSONSend += '"senha": "'+cPassword+'"'
		cJSONSend += '}'
	ElseIf cPadrao == PADRAO_CARGO
		cUsuario  := SuperGetMv("AM_USRLCAR",.F.,"PROTHEUS")
		cPassword    := SuperGetMv("AM_PASLCAR",.F.,"PROTHEUS")
		cEndPoint     := AllTrim(SuperGetMv("AM_EPLGCAR"  ,.F.,"/token"))
		//Formata Json
		cJSONSend := '{'
		cJSONSend += '"login": "'+cUsuario+'",'
		cJSONSend += '"senha": "'+cPassword+'",'
		cJSONSend += '"perfil": 3'
		cJSONSend += '}'
	Else
		lSolicita := .F.
	EndIf

	If lSolicita

		// cJSONSend   := FWNoAccent(cJSONSend)
		// cHeaderRet	:= ''
		// cRespJSON   := HTTPQuote(cURL + cEndPoint , 'POST', "", EncodeUTF8(cJSONSend), , aReqHead, @cHeaderRet)
		// cRespJSON	:= DecodeUTF8(cRespJSON)
		// If At('200 OK',cHeaderRet) > 0 .OR. At('201',cHeaderRet) > 0 .OR. At('204',cHeaderRet) > 0
		// 	oJSonRet := JsonObject():new()
		// 	oJSonRet:FromJson(cRespJSON)
		// 	oJSonRet:GetJsonValue("access_token", @cToken, @ckeyType)
		// Else
		// 	cErro := "Falha na requisição do Token de conexão com o sistema Vision: "+Chr(13)+Chr(10)+oJson:GetLastError()+Chr(13)+Chr(10)+AllTrim(oJson:GetResult())
		// Endif

		oJson := FWRest():New(cURL)
		oJson:SetPath(cEndPoint) //("/v2/groups")
		oJson:SetPostParams(cJSONSend)

		If oJson:POST(aReqHead)
			If cPadrao == PADRAO_VISION
				cToken := AllTrim(cValtoChar(oJson:GetResult()))
				cToken := StrTran(cToken,'"','')
			ElseIf cPadrao == PADRAO_CARGO
				//FwJSONDeserialize(oJson:cResult, @oJsonRet) // DESERIALIZAÇÃO DE STRING PARA OBJETO
				oJSonRet := JsonObject():new()
        		oJSonRet:FromJson(oJson:GetResult())
				oJSonRet:GetJsonValue("access_token", @cToken, @ckeyType)
				//cToken := oJsonRet:access_token
			EndIf
		Else
			cErro := "Falha na requisição do Token de conexão com o sistema Vision: "+Chr(13)+Chr(10)+oJson:GetLastError()+Chr(13)+Chr(10)+AllTrim(oJson:GetResult())
		EndIf
		cJson_Envio := cJSONSend
		cJson_Retorno := oJson:GetResult()
	EndIf

Return(cToken)



/*/{Protheus.doc} AMNFEGXML
Função principal para gerar XML para NFe

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
User Function AMNFEGXML(cNota,cSerie,cCNPJ,cLocal,cEspecie)
	// Local cColTipo := "1"
	// Local lUsaColab := UsaColaboracao( cColTipo )
	Local nTipo := 1
	Local dDataIni := Ctod('01/01/2000')
	Local dDataFim := Ctod('31/12/2049')
	Local cFile_XML := ""

	// If IsReady(,,,lUsaColab)
		// cIdEnt := GetIdEnt(lUsaColab)
	// EndIf
	cIdEnt := RetIdEnti()
	If !Empty(cIdEnt)
		If cEspecie == "SPED"
			Processa({|lEnd| SpedPExp(cIdEnt,cSerie,cNota,cNota,cLocal,lEnd,dDataIni,dDataFim,cCNPJ,cCNPJ,nTipo,,cSerie,@cFile_XML)},"Processando","Aguarde, exportando arquivos",.F.)
		ElseIf cEspecie == "RPS"
			Processa({|lEnd| RPSSpedPExp(cIdEnt,cSerie,cNota,cNota,cLocal,@cFile_XML)},"Processando","Aguarde, exportando arquivos",.F.)
		EndIf
	EndIf

Return(cLocal+cFile_XML)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IsReady

Função que testa conexão com webservice

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

Static Function IsReady(cURL,nTipo,lHelp,lUsaColab)

	Local cHelp    := ""
	local cError	:= ""
	Local lRetorno := .F.
	DEFAULT nTipo := 1
	DEFAULT lHelp := .F.
	DEFAULT lUsaColab := .F.
	if !lUsaColab
		If FunName() <> "LOJA701"
			If !Empty(cURL) .And. !PutMV("MV_SPEDURL",cURL)
				RecLock("SX6",.T.)
				&('SX6->X6_FIL     := xFilial( "SX6" )')
				&('SX6->X6_VAR     := "MV_SPEDURL"')
				&('SX6->X6_TIPO    := "C"')
				&('SX6->X6_DESCRIC := "URL SPED NFe"')
				MsUnLock()
				PutMV("MV_SPEDURL",cURL)
			EndIf
			SuperGetMv() //Limpa o cache de parametros - nao retirar
			DEFAULT cURL      := PadR(GetNewPar("MV_SPEDURL","http://"),250)
		Else
			If !Empty(cURL) .And. !PutMV("MV_NFCEURL",cURL)
				RecLock("SX6",.T.)
				&('SX6->X6_FIL     := xFilial( "SX6" )')
				&('SX6->X6_VAR     := "MV_NFCEURL"')
				&('SX6->X6_TIPO    := "C"')
				&('SX6->X6_DESCRIC := "URL de comunicação com TSS"')
				MsUnLock()
				PutMV("MV_NFCEURL",cURL)
			EndIf
			SuperGetMv() //Limpa o cache de parametros - nao retirar
			DEFAULT cURL      := PadR(GetNewPar("MV_NFCEURL","http://"),250)
		EndIf
		//Verifica se o servidor da Totvs esta no ar
		if(isConnTSS(@cError))
			lRetorno := .T.
		Else
			If lHelp
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
			EndIf
			lRetorno := .F.
		EndIf


		//Verifica se Há Certificado configurado
		If nTipo <> 1 .And. lRetorno

			if( isCfgReady(, @cError) )
				lRetorno := .T.
			else
				If nTipo == 3
					cHelp := cError

					If lHelp .And. !"003" $ cHelp
						Aviso("SPED",cHelp,{"OK"},3)
						lRetorno := .F.

					EndIf

				Else
					lRetorno := .F.

				EndIf
			endif

		EndIf

		//Verifica Validade do Certificado
		If nTipo == 2 .And. lRetorno
			isValidCert(, @cError)
		EndIf
	else
		lRetorno := ColCheckUpd()
		if lHelp .And. !lRetorno .And. !lAuto
			MsgInfo("UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 2.0")
		endif
	endif

Return(lRetorno)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetIdEnt

Retorna código de entidade

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

Static Function GetIdEnt(lUsaColab)

	local cIdEnt := ""
	local cError := ""

	Default lUsaColab := .F.

	If !lUsaColab

		cIdEnt := getCfgEntidade(@cError)

		if(empty(cIdEnt))
			Aviso("SPED", cError, {"OK"}, 3)

		endif

	else
		if !( ColCheckUpd() )
			Aviso("SPED","UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 2.0",{"OK"},3)
		else
			cIdEnt := "000000"
		endif
	endIf

Return(cIdEnt)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} SpedPExp

Baixa XML e salva em pasta

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

Static Function SpedPExp(cIdEnt,cSerie,cNotaIni,cNotaFim,cDirDest,lEnd,dDataDe,dDataAte,cCnpjDIni,cCnpjDFim,nTipo,lCTe,cSerMax,cFile_XML)

	Local aDeleta  := {}

	Local cChvNFe  	:= ""
	Local cCNPJDEST := Space(14)
	Local cDestino 	:= cDirDest
	Local cIdflush  := cSerie+cNotaIni
	Local cModelo  	:= ""
	Local cNFes     := ""
	Local cPrefixo 	:= ""
	Local cURL     	:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cXml		:= ""
	local cVerMDfe		:= ""
//local cNumMdfe		:= ""
	Local cColTipo	:= ""

	Local lOk      	:= .F.
	Local lFlush  	:= .T.
	Local lFinal   	:= .F.
	Local lUsaColab	:= .F.
	Local lSdoc     := TamSx3("F2_SERIE")[1] == 14
    Local lSPDNFE01 := ExistBlock("SPDNFE01")
    Local lFISEXPNFE := ExistBlock("FISEXPNFE")

	Local nHandle  	:= 0
	Local nX        := 0
	Local cErro		:= ""
	Local cAviso	:= ""

	Local oRetorno
	Local oWS
	Local oXml

	local lValidSerie := .F.

	Default nTipo	:= 1
	Default cNotaIni:= ""
	Default cNotaFim:= ""
	Default dDataDe	:= CtoD("  /  /  ")
	Default dDataAte:= CtoD("  /  /  ")
	Default lCTe	:= IIf(FunName()$"SPEDCTE,TMSA200,TMSAE70,TMSA500,TMSA050",.T.,.F.)
	Default cSerMax := cSerie

//--------------------------------------------------
//		Corrigi diretorio de destino e 
//			verifica se é diretório válido
//--------------------------------------------------
//If !SpedVldDir(@cDestino)
//	return .T.
//EndIf

	If lCte
		cColTipo := "2"
	ElseIf nTipo == 5 //MDF-e
		cColTipo := "5"
	Else
		cColTipo := "1"
	EndIf

	lUsaColab := UsaColaboracao( cColTipo )

	If nTipo == 3
		If !Empty( GetNewPar("MV_NFCEURL","") )
			cURL := PadR(GetNewPar("MV_NFCEURL","http://"),250)
		Endif
	Endif

	If IntTMS() .and. lCTe//Altera o conteúdo da variavel quando for carta de correção para o CTE
		cTipoNfe := "SAIDA"
	EndIf
	ProcRegua(Val(cNotaFim)-Val(cNotaIni))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia processamento                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While lFlush

		If ( nTipo == 1 .And. !lUsaColab ).Or. nTipo == 3 .Or. (nTipo == 4 .And. !lUsaColab) .Or. (nTipo == 5 .And. !lUsaColab)
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN        := "TOTVS"
			oWS:cID_ENT           := cIdEnt
			oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"
			oWS:cIdInicial        := IIf(nTipo==4,'58'+cIdflush,cIdflush) // cNotaIni
			oWS:cIdFinal          := IIf(nTipo==4,'58'+cSerMax+cNotaFim,cSerMax+cNotaFim)
			oWS:dDataDe           := dDataDe
			oWS:dDataAte          := dDataAte
			oWS:cCNPJDESTInicial  := cCnpjDIni
			oWS:cCNPJDESTFinal    := cCnpjDFim
			oWS:nDiasparaExclusao := 0
			lOk:= oWS:RETORNAFX()
			oRetorno := oWS:oWsRetornaFxResult
			lOk := iif( valtype(lOk) == "U", .F., lOk )

			If lOk
				ProcRegua(Len(oRetorno:OWSNOTAS:OWSNFES3))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exporta as notas                                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				For nX := 1 To Len(oRetorno:OWSNOTAS:OWSNFES3)

					//Ponto de Entrada para permitir filtrar as NF
					If lSPDNFE01
						If !ExecBlock("SPDNFE01",.f.,.f.,{oRetorno:OWSNOTAS:OWSNFES3[nX]})
							loop
						Endif
					Endif

					oXml    := oRetorno:OWSNOTAS:OWSNFES3[nX]
					oXmlExp := XmlParser(oRetorno:OWSNOTAS:OWSNFES3[nX]:OWSNFE:CXML,"_",@cErro,@cAviso)
					cXML	:= ""
					If Utils():GetType("oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ")<>"U"
						cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CNPJ:TEXT)
					ElseIF Utils():GetType("oXmlExp:_NFE:_INFNFE:_DEST:_CPF")<>"U"
						cCNPJDEST := AllTrim(oXmlExp:_NFE:_INFNFE:_DEST:_CPF:TEXT)
					Else
						cCNPJDEST := ""
					EndIf
					cVerNfe := IIf(Utils():GetType("oXmlExp:_NFE:_INFNFE:_VERSAO:TEXT") <> "U", oXmlExp:_NFE:_INFNFE:_VERSAO:TEXT, '')
					cVerCte := Iif(Utils():GetType("oXmlExp:_CTE:_INFCTE:_VERSAO:TEXT") <> "U", oXmlExp:_CTE:_INFCTE:_VERSAO:TEXT, '')
					cVerMDfe:= Iif(Utils():GetType("oXmlExp:_MDFE:_INFMDFE:_VERSAO:TEXT") <> "U", oXmlExp:_MDFE:_INFMDFE:_VERSAO:TEXT, '')

					If !Empty(oXml:oWSNFe:cProtocolo)
						cNotaIni := oXml:cID
						cIdflush := cNotaIni
						cNFes := cNFes+cNotaIni+CRLF
						cChvNFe  := NfeIdSPED(oXml:oWSNFe:cXML,"Id")
						cModelo := cChvNFe
						cModelo := StrTran(cModelo,"NFe","")
						cModelo := StrTran(cModelo,"CTe","")
						cModelo := StrTran(cModelo,"MDFe","")
						cModelo := SubStr(cModelo,21,02)

						Do Case
						Case cModelo == "57"
							cPrefixo := "CTe"
						Case cModelo == "65"
							cPrefixo := "NFCe"
						Case cModelo == "58"
							cPrefixo := "MDFe"
						OtherWise
							if '<cStat>301</cStat>' $ oXml:oWSNFe:cxmlPROT .or. '<cStat>302</cStat>' $ oXml:oWSNFe:cxmlPROT
								cPrefixo := "den"
							else
								cPrefixo := "NFe"
							endif
						EndCase

						cChvNFe	:= iif( cModelo == "58", SubStr(cChvNFe,5,44), SubStr(cChvNFe,4,44) )
						//--------------------------------------------------
						// Exporta MDFe - (Autorizada)
						//--------------------------------------------------
						nHandle := FCreate(cDestino+cChvNFe+"-"+cPrefixo+".xml")
						If nHandle > 0
							cCab1 := '<?xml version="1.0" encoding="UTF-8"?>'
							If cModelo == "57"
								//cCab1  += '<cteProc xmlns="http://www.portalfiscal.inf.br/cte" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/cte procCTe_v'+cVerCte+'.xsd" versao="'+cVerCte+'">'
								cCab1  += '<cteProc xmlns="http://www.portalfiscal.inf.br/cte" versao="'+cVerCte+'">'
								cRodap := '</cteProc>'
							Else
								Do Case
								Case cVerNfe <= "1.07"
									cCab1 += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/nfe procNFe_v1.00.xsd" versao="1.00">'
								Case cVerNfe >= "2.00" .And. "cancNFe" $ oXml:oWSNFe:cXML
									cCab1 += '<procCancNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="' + cVerNfe + '">'
								OtherWise
									cCab1 += '<nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="' + cVerNfe + '">'
								EndCase
								cRodap := '</nfeProc>'
							EndIf
							FWrite(nHandle,AllTrim(cCab1))
							FWrite(nHandle,AllTrim(oXml:oWSNFe:cXML))
							FWrite(nHandle,AllTrim(oXml:oWSNFe:cXMLPROT))
							FWrite(nHandle,AllTrim(cRodap))
							FClose(nHandle)
							aadd(aDeleta,oXml:cID)

							cXML := AllTrim(cCab1)
							cXML += AllTrim(oXml:oWSNFe:cXML)
							cXML += AllTrim(oXml:oWSNFe:cXMLPROT)
							cXML += AllTrim(cRodap)
							If !Empty(cXML)
								If lFISEXPNFE
									ExecBlock("FISEXPNFE",.f.,.f.,{cXML})
								Endif
							EndIF
						EndIf

						If File(cDestino+cChvNFe+"-"+cPrefixo+".xml")
							cFile_XML := cChvNFe+"-"+cPrefixo+".xml"
						EndIf
					EndIf

					IncProc()
				Next nX

			Else
				//Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+CRLF+STR0046,{"OK"},3)
				lFinal := .T.
			EndIf

			If lSdoc
				cIdflush := AllTrim(Substr(cIdflush,1,14) + Soma1(AllTrim(substr(cIdflush,15))))
			Else
				if IsIncallStack("TMSAE73") .and. len(alltrim(cSerie)) == 2
					cIdflush :=  AllTrim(Substr(cIdflush,1,5) + Soma1(AllTrim(substr(cIdflush,6))))
					lValidSerie := .T.
				else
					cIdflush :=  AllTrim(Substr(cIdflush,1,3) + Soma1(AllTrim(substr(cIdflush,4))))
				endif
			EndIf
			If lOk
				If cIdflush <= AllTrim(cNotaIni) .Or. Len(oRetorno:OWSNOTAS:OWSNFES3) == 0 .Or. Empty(cNfes) .Or. ;
						cIdflush <= If(lSdoc,Substr(cNotaIni,1,14)+Replicate('0',Len(AllTrim(mv_par02))-Len(Substr(Rtrim(cNotaIni),15)))+Substr(Rtrim(cNotaIni),15),;
						Substr(cNotaIni,1,3)+Replicate('0',Len(AllTrim(mv_par02))-Len(Substr(Rtrim(cNotaIni),4)))+Substr(Rtrim(cNotaIni),4)); // Importou o range completo
					.OR. lValidSerie
					lFlush := .F.
				/*
				If !Empty(cNfes)
					If Aviso("SPED","Solicitação processada com sucesso.",{"Sim","Não"}) == 1	//"Solicitação processada com sucesso."
						if alltrim(FunName()) == 'SPEDMDFE'
							if empty(cNumMdfe)
								Aviso("SPED","Não há dados",{"Ok"})	// "Não há dados"
							else
								Aviso("Atenção!!!","XML Exportados para"+" "+Upper(cDestino)+CRLF+CRLF+cNumMdfe,{"Ok"})
							endif
						else
							// Exporta Legado
							Aviso("Atenção!!!","XML Exportados para"+" "+Upper("XML Exportados para")+CRLF+CRLF+cNFes,{"Ok"})//STR0151-"XML Exportados para", "XML's Exportados para"
						endif
					EndIf
				else
					Aviso("SPED","Não há dados",{"Ok"})	// "Não há dados"
				EndIf
				*/
				EndIf
			Else
				lFlush := .F.
			Endif
			delclassintf()
		EndIF
	EndDo

Return (.T.)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} RPSSpedPExp

Baixa XML RPS e salva em pasta

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

Static Function RPSSpedPExp(cIdEnt,cSerie,cNotaIni,cNotaFim,cDirDest,cFile_XML)

	Local cCodMun	:= if( type( "oSigamatX" ) == "U",SM0->M0_CODMUN,oSigamatX:M0_CODMUN )
	Local cDestino 	:= ""
	Local cDrive   	:= ""
	Local cIdflush  := cSerie+cNotaIni
	Local cURL     	:= PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cXml		:= ""
	Local cNota 	:= cNotaIni // Recebe a nota inicial
	Local cFile	:= "" // Recebe o caminho e o arquivo a ser gravado
	Local cProc	:= ""

	Local nHdl 	:= 0


	Default cNotaIni:=""
	Default cNotaFim:=""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrigi diretorio de destino                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SplitPath(cDirDest,@cDrive,@cDestino,"","")
	cDestino := cDrive+cDestino


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia processamento                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While Val(cNota) <= Val(cNotaFim)

		ProcRegua(Val(cNota))

		cIdflush  := cSerie+cNota

		oWS := WsNFSE001():New()
		oWS:cUSERTOKEN            := "TOTVS"
		oWS:cID_ENT               := cIdEnt
		oWS:cCodMun               := cCodMun
		oWS:_URL                  := AllTrim(cURL)+"/NFSE001.apw"
		oWS:nDIASPARAEXCLUSAO     := 0
		oWS:OWSNFSEID:OWSNOTAS    := NFSe001_ARRAYOFNFSESID1():New()

		aadd(oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1,NFSE001_NFSES1():New())
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:CCODMUN  := cCodMun
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:cID      := cIdflush
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:cXML     := " "
		oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:CNFSECANCELADA := " "

		If ExecWSRet(oWS,"RETORNANFSE")

			If Len(oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5) > 0

				cXml  := encodeUTF8(oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFE:cXMLPROT)
				If !Empty(cXml)

					cFile := "NFSe_" + Alltrim(cSerie) + AllTrim(cNota) + ".XML"

					nHdl  :=	MsFCreate (cDirDest+cFile)

					If ( nHdl >= 0 )
						FWrite (nHdl, cXml)
						FClose (nHdl)
						cProc += AllTrim(cNota) +" Série: " + AllTrim(cSerie) +" | XML - Emissão." + CRLF
					EndIf

				EndIf

				//Tratamento para geração do XML Cancelado.FDL.

				If Utils():GetType( "oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFECANCELADA:cXMLPROT" ) <> "U"
					cXml  := encodeUTF8(oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFECANCELADA:cXMLPROT)
					If !Empty(cXml)

						cFile := "NFSe_Cancelada_" + Alltrim(cSerie) + AllTrim(cNota) + ".XML"

						nHdl  :=	MsFCreate (cDirDest +cFile)

						If ( nHdl >= 0 )
							FWrite (nHdl, cXml)
							FClose (nHdl)
							cProc += AllTrim(cNota) +" Série: " + AllTrim(cSerie) +" | XML - Cancelado." + CRLF
						EndIf

					EndIf
				EndIf
			EndIf

		EndIf

		cNota := soma1(alltrim(cNota))

	EndDo

	If File(cDirDest+cFile)
		cFile_XML := cFile
	EndIf

//If !Empty(cProc)

//	Aviso("XML de Retorno da Prefeitura","XML gerado das notas:" + CRLF + cProc,{"OK"},3)

//EndIf

	FreeObj(oWS)
	oWS := nil
	delClassIntF()

Return nil



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMXMLNFSE

Retorna XML utilizado para impressão da nota

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMXMLNFSE(cLocal,cDoc,cSerie)
	Local cNmBDTSS  := GETMV("GB_NMBDTSS",,'')
	Local cIPBDTSS  := GETMV("GB_IPBDTSS",,'')
	Local nPoBDTSS  := GETMV("GB_POBDTSS",,0)
	Local nConTSS   := 0
	Local cQuery    := "", cXml := ""
	Local cAlias    := "QTSS"
	Local cIdent    := ""
	Local cFile := ""

//Pega o IDENT da empresa
	cIdent := RetIdEnti()

	nConTSS:= TCLink(AllTrim(cNmBDTSS),AllTrim(cIPBDTSS),nPoBDTSS)
	If nConTSS > 0
		cQuery := "SELECT CONVERT(VARCHAR(8000),CONVERT(varbinary(8000),XML_TSS)) XML_TSS"
		cQuery += " FROM SPED051"
		cQuery += " WHERE"
		cQuery += " ID_ENT = '"+cIdent+"' AND STATUSCANC = '0' AND "
		cQuery += " NFSE_ID = '"+cDoc+cSerie+"' "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)
		If !(cAlias)->(Eof())
			cXml := (cAlias)->XML_TSS
			If !Empty(cXml)
				cFile:= cLocal + "NFSe_" + Alltrim(cDoc) + '_' + AllTrim(cSerie) + ".XML"
				If File(cFile)
					Ferase(cFile)
				EndIf
				MemoWrite(cFile,cXml)
				//Else
				//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Erro na recuperação do XML (Tabela SPED051).')
			EndIf
			//Else
			//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Nota de serviço não encontrada na tabela SPED051.')
		EndIf
		(cAlias)->(dbCloseArea())
		//Else
		//	AADD(aErros, Alltrim(cDoc)+'-'+Alltrim(cSerie) + ' -> Problemas na conexão ao banco de dados do TSS. (Parâmetros: GB_NMBDTSS, GB_IPBDTSS e GB_POBDTSS)')
	EndIf
	TcUnLink(nConTSS)
Return(cFile)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMPDFNFSE

Retorna PDF de nota impressa

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMPDFNFSE(cDirPdf, cFileXml)
	Local cError := "", cWarning := "", cFilePDF := ""
	Local oNFSe

	oNFSe := XmlParserFile(cFileXML,"_",@cError,@cWarning)
	If Empty(cError)
		U_AM51001NFSE(cDirPdf, @cFilePDF, oNFSe)
	EndIf

Return(cFilePDF)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMPDFBOLETO

Retorna PDF de boleto impresso

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMPDFBOLETO(cDirPdf, cPrefixo, cNumero, cParcela, cTipo)

	local cPdf		:= ""
	local cNomePdf	:= oBol:getIdPdf(cPrefixo, cNumero, cParcela, cTipo)
	local oPdf   	:= LibPdfObj():newLibPdfObj(cNomePdf, cDirPdf)
	local nI		:= 0

	private nOpcao	:= 0
	private nInico	:= 0

	oPrint := oPdf:getFwMsPrinter()

	oPrint:startPage()

	for nI := 1 to 2

		nOpcao	:= nI
		nInicio	:= if(nOpcao == 1, 50, 1550)

		fImpDados(cPrefixo, cNumero, cParcela, cTipo)

	next nI

	oPrint:endPage()

	if oPdf:create()
		cPdf := oPdf:getPdfFile()
	endIf

return cPdf


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} fImpLayout

Configura layout de boleto

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

Static Function fImpLayout()

	Local nI		:= 0
	Local nLinha	:= 0
	Local nQtdPont  := 0
	Local nPosPont  := 0
	Local nLargBox  := 2500
	Local nLinhaBox := if(nOpcao == 1, 1060, 2560)

	// Box Agrupador
	oPrint:Box((nInicio + ALTURA_CABEC), MARGEM_ESQ, nLinhaBox, nLargBox)

	// Pontilhado caso esteja Imprimindo a Via com o Codigo de Barras
	If (nOpcao == 2)
		nLinha 	 	:= (nInicio - 200)
		nPosPont	:= MARGEM_ESQ
		nQtdPont 	:= (MARGEM_DIR - MARGEM_ESQ) / (LARG_PONT + ESP_PONT)
		For nI := 1 To nQtdPont
			oPrint:Line(nLinha, nPosPont, nLinha, (nPosPont + LARG_PONT))
			nPosPont += (LARG_PONT + ESP_PONT)
		Next nI
	EndIf

	// Linhas Verticais do Cabecalho
	oPrint:Line(nInicio, COLUNA_1, nInicio + ALTURA_CABEC, COLUNA_1)
	oPrint:Line(nInicio, COLUNA_2, nInicio + ALTURA_CABEC, COLUNA_2)

	// Segunda a Sexta Linha Horizontal
	nLinha := (nInicio + ALTURA_CABEC)
	For nI := 2 To 6
		nLinha += ALTURA_CAMPOS
		oPrint:Line(nLinha, MARGEM_ESQ, nLinha, nLargBox)
	Next nI

	// Linhas Verticais dos Dados dos Titulos
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 3)
	oPrint:Line(nLinha, COLUNA_1, nLinha + (ALTURA_CAMPOS * 2), COLUNA_1)
	oPrint:Line(nLinha, COLUNA_2, nLinha + (ALTURA_CAMPOS * 2), COLUNA_2)
	oPrint:Line(nLinha, COLUNA_3, nLinha + (ALTURA_CAMPOS * 2), COLUNA_3)
	oPrint:Line(nLinha, COLUNA_4, nLinha + (ALTURA_CAMPOS * 2), COLUNA_4)

	// Quinta Linha Vertical
	nLinha := (nInicio + ALTURA_CABEC)
	oPrint:Line(nLinha, COLUNA_5, nLinha + (ALTURA_CAMPOS * 9) + ALTURA_SACADO, COLUNA_5)

	// Linhas Horizontais dos Campos a Direita do Quadro de Instrucoes de Cobranca
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 4)
	For nI := 1 To 5
		oPrint:Line(nLinha, COLUNA_5, nLinha, nLargBox)
		nLinha += ALTURA_CAMPOS
	Next nI

	// Linhas Horizontais do Quadro Pagador
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 9)
	oPrint:Line(nLinha, MARGEM_ESQ, nLinha, nLargBox)
	nLinha += ALTURA_SACADO
	oPrint:Line(nLinha, MARGEM_ESQ, nLinha, nLargBox)

Return


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} fImpDados

Impressao dos Dados dos Boletos

@author    Joaquim Novaes Jr
@version   12
@since     08/10/2021
/*/
//------------------------------------------------------------------------------------------

Static Function fImpDados(cPrefixo, cNumero, cParcela, cTipo)

	Local oFun			:= AdvplFun():New()
	Local cBanco		:= ""
	Local cDigBco		:= ""
	Local cImpBanco		:= ""
	Local cNomeBanco	:= ""
	Local cLogotipo		:= ""
	Local cLocalPag		:= ""
	Local cCedente		:= ""
	Local cEndCedente	:= ""
	Local cAgencia		:= ""
	Local cCodCedente	:= ""
	Local cNumDoc		:= ""
	Local cEspDoc		:= ""
	Local cAceite		:= ""
	Local cNossoNum		:= ""
	Local cDvNossoNum	:= ""
	Local cImpNossoNum	:= ""
	Local cUsoBanco		:= ""
	Local cCarteira		:= ""
	Local cEspecie		:= ""
	Local cQuantidade	:= ""
	Local cValor		:= ""
	Local cLin1Sacado 	:= ""
	Local cLin2Sacado 	:= ""
	Local cLin3Sacado 	:= ""
	Local cConvenio		:= ""
	Local cCodBaixa		:= ""
	Local cTxtAutent  	:= ""
	Local cCodBarras	:= ""
	Local cTpCodBar		:= ""
	Local cPicValores	:= PesqPict("SE1", "E1_VALOR")

	Local nI			:= 0
	Local nLinha		:= 0
	Local nSavLinha		:= 0
	Local nLin1Logo 	:= 0
	Local nLin2Logo 	:= 0
	Local nColLogo		:= 0
	Local nLargLogo		:= 0
	Local nAltLogo		:= 0
	Local nValorDoc		:= 0
	Local nDescAbat		:= 0
	Local nOutrasDed	:= 0
	Local nMoraMulta	:= 0
	Local nOutrosAcre 	:= 0
	Local nVlrCobrado	:= 0
	Local nColCodBar	:= 0
	Local nLinCodBar	:= 0
	Local nLargCodBar	:= 0
	Local nAltCodBar	:= 0
	Local nIncLin1		:= 35
	Local nIncLin2		:= 46
	Local nIncTitCol	:= 15
	Local nIncCposCol	:= 20
	Local nColTit1		:= (MARGEM_ESQ + nIncTitCol)
	Local nColCpo1		:= (nColTit1 + nIncCposCol)
	Local nColTit2		:= (COLUNA_1 + nIncTitCol)
	Local nColCpo2		:= (nColTit2 + nIncCposCol)
	Local nColTit3		:= (COLUNA_2 + nIncTitCol)
	Local nColCpo3		:= (nColTit3 + nIncCposCol)
	Local nColTit4		:= (COLUNA_3 + nIncTitCol)
	Local nColCpo4		:= (nColTit4 + nIncCposCol)
	Local nColTit5		:= (COLUNA_4 + nIncTitCol)
	Local nColCpo5		:= (nColTit5 + nIncCposCol)
	Local nColTit6		:= (COLUNA_5 + nIncTitCol)
	Local nColCpo6		:= (MARGEM_DIR - 145)
	Local dVencto		:= CtoD("")
	Local dDataDoc		:= CtoD("")
	Local dDtProc		:= CtoD("")
	Local oArial07		:= TFont():New("Arial", 09, 09, , .F., , , , , .F.)
	Local oArial08N		:= TFont():New("Arial", 10, 10, , .T., , , , , .F.)
	Local oArial10N		:= TFont():New("Arial", 12, 12, , .T., , , , , .F.)
	Local oArial12N		:= TFont():New("Arial", 14, 14, , .T., , , , , .F.)
	Local oArial20N		:= TFont():New("Arial", 22, 22, , .T., , , , , .F.)
	//Local oFontCodBar 	:= TFont():New("Courier new", nil, -16, .T.)
	Local aInstrucoes	:= {}
	local aTxtRecibo	:= {}
	Local aArea			:= getArea()
	Local aAreaSEE		:= SEE->(getArea())
	Local aAreaSE1		:= SE1->(getArea())
	Local aAreaSA1		:= SA1->(getArea())
	Local aAreaSA6		:= SA6->(getArea())
	Local aAreaZB1		:= ZB1->(getArea())
	Local aAreaZB2		:= ZB2->(getArea())
	Local aAreaZB3		:= ZB3->(getArea())

	// Posiciona todas as tabelas necessarias
	oBol:posicionaTabelas(cPrefixo, cNumero, cParcela, cTipo)

	// Consiste o Nosso Numero
	if !Empty(ZB1->ZB1_GRVNN) .AND. !Empty(SE1->E1_ZZDVNN) .and. Empty(SE1->E1_NUMBCO)
		if (Type("oMainWnd") == "O")
			oFun:showHelp("Título Iconsistente", "Não é possível gerar Boleto para o Título "+cPrefixo+cNumero+cParcela+cTipo+;
				" pois o mesmo possui DV do Nosso Número mas não possui Nosso Número.", "Execute a Rotina de Restauração de Boletos")
		endIf
		return .F.
	endIf

	fImpLayout()

	// Coleta os Dados da Configuracao do Boleto
	cBanco 		:= ZB1->ZB1_BANCO
	cDigBco		:= ZB1->ZB1_DIGBCO
	if ZB1->(FieldPos("ZB1_IMPBCO") > 0)
		cImpBanco := ZB1->ZB1_IMPBCO
	endIf
	cLocalPag	:= AllTrim(&(ZB1->ZB1_LOCPAG))
	dVencto		:= &(ZB1->ZB1_VENCTO)
	cCedente	:= AllTrim(&(ZB1->ZB1_CEDENTE))
	if ZB1->(FieldPos("ZB1_ENDCED") > 0)
		cEndCedente	:= AllTrim(&(ZB1->ZB1_ENDCED))
	endIf
	cAgencia	:= AllTrim(&(ZB1->ZB1_AGEIMP))
	cCodCedente	:= AllTrim(&(ZB1->ZB1_CODCED))
	dDataDoc	:= &(ZB1->ZB1_DTDOC)
	cNumDoc		:= AllTrim(&(ZB1->ZB1_NUMDOC))
	cEspDoc		:= AllTrim(&(ZB1->ZB1_ESPDOC))
	cAceite		:= AllTrim(&(ZB1->ZB1_ACEITE))
	dDtProc		:= &(ZB1->ZB1_DTPROC)
	cNossoNum	:= AllTrim(&(ZB1->ZB1_NOSSON))
	cDvNossoNum	:= AllTrim(&(ZB1->ZB1_DVNNUM))
	cImpNossoNum:= cNossoNum + If(ZB1->ZB1_IMPDV <> "N", "-"+cDvNossoNum, "")
	cUsoBanco	:= AllTrim(&(ZB1->ZB1_USOBCO))
	cCarteira	:= AllTrim(&(ZB1->ZB1_CARTEI))
	cEspecie	:= AllTrim(&(ZB1->ZB1_ESPECI))
	cQuantidade	:= AllTrim(&(ZB1->ZB1_QUANTI))
	cValor		:= AllTrim(&(ZB1->ZB1_VALOR))
	nValorDoc	:= &(ZB1->ZB1_VLDOC)
	nDescAbat	:= &(ZB1->ZB1_DESABA)
	nOutrasDed	:= &(ZB1->ZB1_OUTDED)
	nMoraMulta	:= &(ZB1->ZB1_MORMUL)
	nOutrosAcre := &(ZB1->ZB1_OUTACR)
	cLin1Sacado := AllTrim(&(ZB1->ZB1_SACAD1))
	cLin2Sacado := AllTrim(&(ZB1->ZB1_SACAD2))
	cLin3Sacado := AllTrim(&(ZB1->ZB1_SACAD3))
	cCodBaixa	:= AllTrim(&(ZB1->ZB1_CODBX))
	cConvenio	:= AllTrim(&(ZB1->ZB1_CONVEN))
	nLin1Logo	:= ZB1->ZB1_LI1LOG
	nLin2Logo	:= ZB1->ZB1_LI2LOG
	nColLogo	:= ZB1->ZB1_COLLOG
	nLargLogo	:= ZB1->ZB1_LARLOG
	nAltLogo	:= ZB1->ZB1_ALTLOG
	cLogotipo	:= AllTrim(ZB1->ZB1_LOGO)
	cNomeBanco	:= AllTrim(ZB1->ZB1_NOME)
	cTpCodBar	:= AllTrim(ZB1->ZB1_TPBAR)
	nLinCodBar	:= ZB1->ZB1_LINBAR
	nColCodBar	:= ZB1->ZB1_COLBAR
	nLargCodBar	:= ZB1->ZB1_LARBAR
	nAltCodBar	:= ZB1->ZB1_ALTBAR

	// EOB - 22/10/2020
	IF cBanco == '341'
		cImpNossoNum:= cCarteira + " / " + cNossoNum + If(ZB1->ZB1_IMPDV <> "N", "-"+cDvNossoNum, "")
	ENDIF

	// Calcula o Valor Cobrado
	If (ZB1->ZB1_IMPVLC == "S")
		nVlrCobrado := nValorDoc
		nVlrCobrado -= nDescAbat
		nVlrCobrado -= nOutrasDed
		nVlrCobrado += nMoraMulta
		nVlrCobrado += nOutrosAcre
	EndIf

	// Impressao do Logotipo ou Nome do Banco
	If !Empty(cLogotipo) .AND. File(cLogotipo)
		nLinha := If(nOpcao == 1, nLin1Logo, nLin2Logo)
		oPrint:sayBitmap(nLinha, nColLogo, cLogotipo, nLargLogo, nAltLogo)
	Else
		nLinha := (nInicio + ALTURA_CABEC) - 65
		oPrint:Say(nLinha, nColTit1, cNomeBanco, oArial12N)
	EndIf

	// Codigo do Banco na Camara de Compensacao
	nLinha := (nInicio + ALTURA_CABEC) - 20
	if Empty(cImpBanco)
		cImpBanco := cBanco+"-"+cDigBco
	endIf
	oPrint:Say(nLinha+5, nColTit2+80, cImpBanco, oArial20N)

	// Coleta a String do Codigo de Barras
	cCodBarras := oBol:getStrCodBarras()

	//MemoWrite("Y:\Desktop\boleto.txt", "cCodBarras: " + cCodBarras + CRLF+CRLF + "oBol:getStrLinDig(cCodBarras): " + oBol:getStrLinDig(cCodBarras))

	// Impressao da Linha Digitavel
	oPrint:Say(nLinha+8, nColTit3+60, oBol:getStrLinDig(cCodBarras), oArial10N)

	// Texto Recibo do Sacado
	if (nOpcao == 1)
		oPrint:Say(nLinha+12, (MARGEM_DIR - 35), "Recibo do Pagador", oArial07, , , , ALIN_DIR)
	endIf

	// Primeira Linha de Dados - Local de Pagamento e Vencimento
	nLinha := (nInicio + ALTURA_CABEC) + 25
	oPrint:Say(nLinha, nColTit1, "Local de Pagamento", oArial07)
	oPrint:Say(nLinha, nColTit6, "Vencimento", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cLocalPag, oArial08N)
	oPrint:Say(nLinha, nColCpo6, oFun:StrData(dVencto), oArial08N, , , , ALIN_DIR)

	// Segunda Linha de Dados - Beneficiario e Agencia/Codigo do Beneficiario
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColTit1, "Beneficiário", oArial07)
	oPrint:Say(nLinha, nColTit6, "Agência/Código do Beneficiário", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cCedente, oArial08N)
	if (cBanco == "748")
		oPrint:Say(nLinha, nColCpo6, AllTrim(cAgencia)+"."+cCodCedente, oArial08N, , , , ALIN_DIR)
	else
		oPrint:Say(nLinha, nColCpo6, AllTrim(cAgencia)+" / "+cCodCedente, oArial08N, , , , ALIN_DIR)
	endIf

	// Terceira Linha de Dados - Endereço do Beneficiario e Nosso Numero
	nLinha += (nIncLin2 - 5)
	oPrint:Say(nLinha, nColTit1, "Endereço Beneficiário / Beneficiário Avalista", oArial07)
	oPrint:Say(nLinha, nColTit6, "Nosso Número", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cEndCedente, oArial08N)
	oPrint:Say(nLinha, nColCpo6, cImpNossoNum, oArial08N, , , , ALIN_DIR)

	// Quarta Linha de Dados - Data do Documento, Numero do Documento, Especie Doc., Aceite, Data do Proc. e Valor do Documento
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColTit1, "Data do Documento", oArial07)
	oPrint:Say(nLinha, nColTit2, "Número do Documento", oArial07)
	oPrint:Say(nLinha, nColTit3, "Espécie Doc.", oArial07)
	oPrint:Say(nLinha, nColTit4, "Aceite", oArial07)
	oPrint:Say(nLinha, nColTit5, "Data de Processamento", oArial07)
	oPrint:Say(nLinha, nColTit6, "(=) Valor do Documento", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1+140, oFun:StrData(dDataDoc), oArial08N)
	oPrint:Say(nLinha, nColCpo2+30, cNumDoc, oArial08N)
	oPrint:Say(nLinha, nColCpo3+80, cEspDoc, oArial08N)
	oPrint:Say(nLinha, nColCpo4+80, cAceite, oArial08N)
	oPrint:Say(nLinha, nColCpo5+140, oFun:StrData(dDtProc), oArial08N)
	oPrint:Say(nLinha, nColCpo6, AllTrim(Transform(nValorDoc, cPicValores)), oArial08N, , , , ALIN_DIR)

	// Quinta Linha de Dados - Uso do Banco, Carteira, Especie, Quantidade, Valor e Desconto/Abatimento
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColTit1, "Uso do Banco", oArial07)
	oPrint:Say(nLinha, nColTit2, "Carteira", oArial07)
	oPrint:Say(nLinha, nColTit3, "Espécie", oArial07)
	oPrint:Say(nLinha, nColTit4, "Quantidade", oArial07)
	oPrint:Say(nLinha, nColTit5, "Valor", oArial07)
	oPrint:Say(nLinha, nColTit6, "(-) Desconto/Abatimento", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1+140, cUsoBanco, oArial08N)
	oPrint:Say(nLinha, nColCpo2+100, cCarteira, oArial08N)
	oPrint:Say(nLinha, nColCpo3+80, cEspecie, oArial08N)
	oPrint:Say(nLinha, nColCpo4+80, cQuantidade, oArial08N)
	oPrint:Say(nLinha, nColCpo5+140, cValor, oArial08N)
	If (nDescAbat > 0)
		oPrint:Say(nLinha, nColCpo6, AllTrim(Transform(nDescAbat, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf

	// Instrucoes de Cobranca
	nLinha += nIncLin2
	nSavLinha := nLinha
	oPrint:Say(nLinha, nColTit1, "Instruções (Todas as informações deste bloqueto são de exclusiva responsabilidade do beneficiário)", oArial07)
	nLinha += (nIncLin1 + 10)

	aInstrucoes := oBol:getInstrucoes()

	For nI := 1 To Len(aInstrucoes)
		oPrint:Say(nLinha, nColCpo1, aInstrucoes[nI], oArial08N)
		nLinha += nIncLin2
	Next nI

	// Demais Valores do Titulo
	nLinha := nSavLinha
	oPrint:Say(nLinha, nColTit6, "(-) Outras Deduções", oArial07)
	nLinha += nIncLin2
	If (nOutrasDed > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nOutrasDed, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColTit6, "(+) Mora/Multa", oArial07)
	nLinha += nIncLin2
	If (nMoraMulta > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nMoraMulta, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColTit6, "(+) Outros Acréscimos", oArial07)
	nLinha += nIncLin2
	If (nOutrosAcre > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nOutrosAcre, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColTit6, "(=) Valor Cobrado", oArial07)
	nLinha += nIncLin2
	If (nVlrCobrado > 0)
		oPrint:Say(nLinha-8, nColCpo6, AllTrim(Transform(nVlrCobrado, cPicValores)), oArial08N, , , , ALIN_DIR)
	EndIf
	nLinha += nIncLin1
	nSavLinha := (nLinha - 5)
	oPrint:Say(nLinha, nColTit6, "Codigo de Baixa", oArial07)
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColCpo6, cCodBaixa, oArial08N, , , , ALIN_DIR)
	nLinha += nIncLin1

	// Dados do Pagador
	nLinha := nSavLinha
	oPrint:Say(nLinha, nColTit1, "Pagador", oArial07)
	nLinha += nIncLin1
	oPrint:Say(nLinha, nColCpo1, cLin1Sacado, oArial08N)
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColCpo1, cLin2Sacado, oArial08N)
	nLinha += nIncLin2
	oPrint:Say(nLinha, nColCpo1, cLin3Sacado, oArial08N)
	nLinha += nIncLin2
	If cBanco == "422"	//Atualização 2019.06.03. Eurai Rapelli - #23556 - Alteracao em texto fixo do BOLETO. Banco safra homologação
		oPrint:Say(nLinha, nColTit1, "Sacador / Avalista:", oArial07)
	Else
		oPrint:Say(nLinha, nColTit1, "Pagador / Avalista:", oArial07)
	Endif
	If (ZB1->(FieldPos("ZB1_PAGAVA") > 0) .and. !Empty(ZB1->ZB1_PAGAVA))
		oPrint:Say(nLinha-2, nColCpo1+220, &(ZB1->ZB1_PAGAVA), oArial08N)
	EndIf

	// Codigo de Barras
	If (nOpcao == 2)
//		oPrint:int25(nLinCodBar, nColCodBar, cCodBarras, nLargCodBar, nAltCodBar, .F., .F., oFontCodBar)		
//					 cTypeBar  nRow 		nCol  		cCode             lCheck   lHorz nWidth 	  nHeigth          cFont
		oPrint:FWMSBAR("INT25", nLinCodBar, nColCodBar, cCodBarras, oPrint, .F., , .T.,  nLargCodBar, nAltCodBar, .F., "Arial", NIL, .F., 2, 2,.F.)
		if (Len(cCodBarras) != 44)
			oPrint:Say(nLinCodBar + 250, nColCodBar + 10, "A string do código de barras deve possuir 44 posições. Valor obtido: "+cCodBarras, oArial08N)
		endIf
	EndIf

	// Textos Recibo do Sacado / Autenticacao Mecanica / Ficha de Compensacao
	nLinha := (nInicio + ALTURA_CABEC) + (ALTURA_CAMPOS * 9) + ALTURA_SACADO + 15

	if (nOpcao == 1)
		nSavLinha := nLinha
		aTxtRecibo := oBol:getTxtRecibo()
		for nI := 1 to Len(aTxtRecibo)
			if (nI <= 5)
				oPrint:Say(nLinha, nColCpo1, aTxtRecibo[nI], oArial07)
				nLinha += nIncLin1
			endIf
		next nI
		nLinha := nSavLinha
	endIf

	cTxtAutent := "Autenticação Mecânica"
	If (nOpcao == 2)
		cTxtAutent += " / Ficha de Compensação"
	EndIf
	oPrint:Say(nLinha+8, nColTit6-65, cTxtAutent, oArial07)

	// Gravacao dos Dados do Boleto no Titulo
	SE1->(RecLock("SE1", .F.))
	SE1->E1_PORTADO := oBol:cBanco
	SE1->E1_AGEDEP	:= oBol:cAgencia
	SE1->E1_CONTA	:= oBol:cConta
	SE1->E1_ZZSUBCO := oBol:cSubConta
	SE1->E1_ZZDVNN	:= cDvNossoNum
	If !Empty(ZB1->ZB1_GRVNN)
		SE1->E1_NUMBCO := &(ZB1->ZB1_GRVNN)
	EndIf
	SE1->(MsUnlock())

	oBol:gravaBoleto()

	RestArea(aAreaSEE)
	RestArea(aAreaSE1)
	RestArea(aAreaSA1)
	RestArea(aAreaSA6)
	RestArea(aAreaZB1)
	RestArea(aAreaZB2)
	RestArea(aAreaZB3)
	RestArea(aArea)

Return .T.
