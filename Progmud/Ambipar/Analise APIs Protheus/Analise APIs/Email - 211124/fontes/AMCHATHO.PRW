#include 'Protheus.ch'
#include 'Rwmake.ch'
#include 'Topconn.ch'
#include 'Colors.ch'
#include 'Font.ch'
#include 'Totvs.ch'
#include 'TBICONN.ch'
#INCLUDE "FILEIO.CH"

#Define PAG_BOLETO         "B"
#Define PAG_DEPOSITO       "D"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMCHATHO

Programa que possui as funções de integração de chamados com Thompson nos processos de
inclusão, classificação e estorno de nota de entrada.

@author    Joaquim Novaes Jr
@version   12
@since     14/11/2024
/*/
//------------------------------------------------------------------------------------------


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ABRE_AMCHATHO

Abre chamado no Thompson.

@author    Joaquim Novaes Jr
@version   12
@since     14/11/2024
/*/
//------------------------------------------------------------------------------------------

User Function ABRE_AMCHATHO(lJob,cUser_Inc)

	Local lRet := .T.
	Local cURL := AllTrim(SuperGetMv("AM_THOURL",.F.,"https://demo.wtmh.com.br/integracao"))
	Local cEndPoint := AllTrim(SuperGetMv("AM_THOCHAM",.F.,"/chamado/"))
	Local cUser := AllTrim(SuperGetMv("AM_THOUSER",.F.,""))
	Local cPassword := AllTrim(SuperGetMv("AM_THOPASS",.F.,""))
	Local cToken := Encode64(cUser+":"+cPassword)
	Local cTipo_Chamado := AllTrim(SuperGetMv("AM_THOTPCH",.F.,"CP.019 - Pagamento Gerais"))
	Local cEmpresa_Relacionada := AllTrim(SuperGetMv("AM_THOEMPR",.F.,"09.255.903/0001-98 | AMBIPAR ENVIRONMENTAL CENTROESTE S/A"))
	Local cID_PDF := AllTrim(SuperGetMv("AM_THOIDDA",.F.,"101346"))
	Local aReqHead := {}
	Local cSend_Json := ""
	Local cResult := ""
	Local aDanfe := GERA_DANFE(SF1->F1_FILIAL,SF1->F1_CHVNFE)
	Local cVencimento := ""
	Local cEmail := IIF(lJob,IIF(Empty(cUser_Inc),cUser,AllTrim(UsrRetMail(cUser_Inc))),AllTrim(UsrRetMail(__cUserID)))
	Local cErro := ""

	Private oResp_JSON

	SA2->(dbSetOrder(1))
	SA2->(dbSeek(xFilial("SA2")+SF1->(F1_FORNECE+F1_LOJA)))

	SE2->(dbSetOrder(6))
	If SE2->(dbSeek(xFilial("SE2")+SF1->(F1_FORNECE+F1_LOJA+F1_SERIE+F1_DOC)))
		cVencimento := Dtoc(SE2->E2_VENCREA)
	EndIf

	SD1->(dbSetOrder(1))
	SD1->(dbSeek(xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)))

	//Montagem do Json
	cSend_Json := '{'
	cSend_Json += '   "tipo_chamado": "'+cTipo_Chamado+'",'
	cSend_Json += '   "titulo": "'+AllTrim(SA2->A2_CGC)+' - '+AllTrim(SA2->A2_NREDUZ)+' - '+AllTrim(SF1->F1_DOC)+IIF(!Empty(cVencimento),' - ','')+cVencimento+'",'
	cSend_Json += '   "mensagem": "Abertura via WEBSERVICE - Usuario: '+cEmail+'",'
	//cSend_Json += '   "empresa_relacionada":"'+cEmpresa_Relacionada+'",'
	cSend_Json += '   "empresa_requerente":"'+cEmpresa_Relacionada+'",'
	cSend_Json += '   "requerente":"'+cEmail+'",'
	cSend_Json += '   "form":{'
	cSend_Json += '      "fields":{'
	cSend_Json += '         "c21":"'+SD1->D1_PEDIDO+'",'
	cSend_Json += '         "c5":"'+IIF(cTipo_Pagamento == PAG_BOLETO,'Boleto (Incluir em Anexo)','Dep\u00F3sito (Informar Dados Banc\u00E1rios abaixo)')+'",'
	IF cTipo_Pagamento == PAG_DEPOSITO
		cSend_Json += '         "c9":"'+AllTrim(SA2->A2_BANCO)+'",'
		cSend_Json += '         "c13":"'+AllTrim(SA2->A2_AGENCIA)+'",'
		cSend_Json += '         "c18":"'+AllTrim(SA2->A2_NUMCON)+'",'
	EndIf
	cSend_Json += '         "c32":"IMPORTANTE: O Titular da Conta devera ser o proprio Fornecedor"'
	cSend_Json += '      }'
	cSend_Json += '   },'
	cSend_Json += '   "documentos":{'
	cSend_Json += '      "'+cID_PDF+'":{'
	cSend_Json += '         "tmp_name": "data:application/pdf; base64,'+aDanfe[2]+'",'
	cSend_Json += '         "name": "'+aDanfe[1]+'",'
	cSend_Json += '         "size": '+AllTrim(Str(aDanfe[3]))
	cSend_Json += '         }'
	cSend_Json += '      }'
	cSend_Json += ' }'
	//cSend_Json += '}'

	AAdd(aReqHead, 'Content-Type: application/json')
	AAdd(aReqHead, 'Authorization: basic '+cToken)
	AAdd(aReqHead, 'Content-Length: '+AllTrim(Str(Len(cSend_Json))))

	//AAdd(aReqHead, 'Authorization: basic am9hcXVpbS5ub3ZhZXNAbG9naXRoaW5rLml0OkxvZ2l0aGlua0AyNUA=')

	//cResp_Json := HTTPPost(cURL+cEndPoint, /*cGetParms*/, cSend_Json, /*nTimeOut*/, aReqHead, @cHeadGet)

	oRest := FwRest():New(cURL)
	//oRest:SetPath(cEndPoint+"?client_id=bf6e5a2d-f8f5-3328-96b6-65578e1c4a36&start_date=1900-01-01&end_date=2049-12-31&offset=1&limit=50&order=desc")
	oRest:SetPath(cEndPoint)
	oRest:SetPostParams(cSend_Json)

	oRest:POST(aReqHead)
	//Transforma o retorno em um JSON
	oResp_JSON := JsonObject():New()
	cResult := DecodeUTF8(oRest:GetResult(),"CP1252")
	oResp_JSON:FromJson(cResult)

	If Type("oResp_Json['numero']") == "N"
		cChamado := AllTrim(Str(oResp_Json['numero']))
	Else
		cErro := "Erro na abertura do chamado no Sistema Thompson."
		If Type("oResp_Json['error']") <> "U"
			cErro += " Erro: "+AllTrim(Str(oResp_Json['error']))
		EndIf
		If Type("oResp_Json['msg']") <> "U"
			cErro += IIF(Type("oResp_Json['error']") == "U",""," - ")+"Mensagem: "+AllTrim(oResp_Json['msg'])
		EndIf

		Aadd(aMensag  , {"", cErro})
		lGeraDoc := .F.
		lRet := .F.
	EndIf


Return(lRet)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GERA_DANFE

Gera Danfe para ser enviada na abertura do chamado.

@author    Joaquim Novaes Jr
@version   12
@since     14/11/2024
/*/
//------------------------------------------------------------------------------------------

Static Function GERA_DANFE(cF1_FILIAL,cF1_CHVNFE)

	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local cXML := ""
	Local cError   := ""
	Local cWarning := ""
	Local oBNfe
	Local cFile_pdf := cF1_CHVNFE+"_danfe.pdf"
	Local cDanfe_Base64 := ""
	Local nHdl		:= 0
	Local nLen		:= 0
	Local cBody		:= ''
	Local nSize := 0

	cQuery := "SELECT ZNF.R_E_C_N_O_ ZNFRECNO"+Chr(13)+Chr(10)
	cQuery += " FROM "+RetSqlName("ZNF")+" ZNF"+Chr(13)+Chr(10)
	cQuery += " WHERE"+Chr(13)+Chr(10)
	cQuery += " ZNF_FILIAL = '"+cF1_FILIAL+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZNF_CHAVE = '"+cF1_CHVNFE+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZNF.D_E_L_E_T_ = ''"
	MPSysOpenQuery( cQuery, cAlias )
	If !(cAlias)->(Eof())
		ZNF->(dbGoTo((cAlias)->ZNFRECNO))
		cXML     := ZNF->ZNF_XML
		oBNfe    := XmlParser(cXML,"_",@cError,@cWarning)

		U_MONNF003(oBNfe /* Objeto parseado do XML*/,cF1_CHVNFE /* Chave da NF */,"\spool\" /* Local de gravação */,.F. /*Não Abre o arquivo*/, .T. /* Não exibe o setup*/)

		If File("\spool\"+cFile_pdf)
			nHdl := fOpen("\spool\"+cFile_pdf,FO_READ,,.F.)

			nLen := fSeek(nHdl,0,FS_END)
			fSeek(nHdl, 0)
			fRead(nHdl, @cBody, nLen)
			fClose(nHdl)

			cDanfe_Base64 := Encode64(cBody,Nil,.F.,.F.)
			aFile := Directory("\spool\"+cFile_pdf)

			nSize := aFile[1,2]
		EndIf
	EndIf
	(cAlias)->(dbCloseArea())

Return({cFile_pdf,cDanfe_Base64,nSize})


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} RESP_AMCHATHO

Pega responsabilidade do chamado no Thompson.

@author    Joaquim Novaes Jr
@version   12
@since     14/11/2024
/*/
//------------------------------------------------------------------------------------------
User Function RESP_AMCHATHO(lJob,cUser_Inc)

	Local lRet := .T.
	Local cURL := AllTrim(SuperGetMv("AM_THOURL",.F.,"https://demo.wtmh.com.br/integracao"))
	Local cEndPoint := AllTrim(SuperGetMv("AM_THOCHAM",.F.,"/chamado/"))
	Local cUser := AllTrim(SuperGetMv("AM_THOUSER",.F.,""))
	Local cPassword := AllTrim(SuperGetMv("AM_THOPASS",.F.,""))
	Local cToken := Encode64(cUser+":"+cPassword)
	Local aReqHead  := {}
	Local cEmail := IIF(lJob,IIF(Empty(cUser_Inc),cUser,AllTrim(UsrRetMail(cUser_Inc))),AllTrim(UsrRetMail(__cUserID)))
	Local cResult := ""
	Local oRest

	Private oResp_JSON

	//Montagem do Json
	cSend_Json := '{'
	cSend_Json += '   "numero": '+cChamado+','
	cSend_Json += '  "acao": "pegar_responsabilidade",'
	cSend_Json += '   "mensagem": "Pegando Responsabilidade via WEBSERVICE - Usuario: '+cEmail+'"'
	cSend_Json += '}'

	AAdd(aReqHead, 'Content-Type: application/json')
	AAdd(aReqHead, 'Authorization: Basic '+cToken)
	AAdd(aReqHead, 'Content-Length: '+AllTrim(Str(Len(cSend_Json))))

	oRest := FwRest():New(cURL)
	//oRest:SetPath(cEndPoint+"?client_id=bf6e5a2d-f8f5-3328-96b6-65578e1c4a36&start_date=1900-01-01&end_date=2049-12-31&offset=1&limit=50&order=desc")
	oRest:SetPath(cEndPoint)
	//oRest:SetPostParams(cSend_Json)

	oRest:PUT(aReqHead,cSend_Json)
	cResult := DecodeUTF8(oRest:GetResult(),"CP1252")

	oResp_JSON := JsonObject():New()
	oResp_JSON:FromJson(cResult)

	If Type("oResp_Json['numero']") <> "N"
		cErro := "Erro ao tentar pegar a responsabilidade do chamado "+cChamado+" no Sistema Thompson."
		If Type("oResp_Json['error']") <> "U"
			cErro += " Erro: "+AllTrim(Str(oResp_Json['error']))
		EndIf
		If Type("oResp_Json['msg']") <> "U"
			cErro += IIF(Type("oResp_Json['error']") == "U",""," - ")+"Mensagem: "+AllTrim(oResp_Json['msg'])
		EndIf

		Aadd(aMensag  , {"", cErro})
		lGeraDoc := .F.
		lRet := .F.
	EndIf

Return(lRet)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ATEND_AMCHATHO

Realiza atendimento do chamado no Thompson.

@author    Joaquim Novaes Jr
@version   12
@since     14/11/2024
/*/
//------------------------------------------------------------------------------------------
User Function ATEND_AMCHATHO(lJob,cUser_Inc)

	Local lRet := .T.
	Local cURL := AllTrim(SuperGetMv("AM_THOURL",.F.,"https://demo.wtmh.com.br/integracao"))
	Local cEndPoint := AllTrim(SuperGetMv("AM_THOCHAM",.F.,"/chamado/"))
	Local cUser := AllTrim(SuperGetMv("AM_THOUSER",.F.,""))
	Local cPassword := AllTrim(SuperGetMv("AM_THOPASS",.F.,""))
	Local cToken := Encode64(cUser+":"+cPassword)
	Local aReqHead  := {}
	Local cEmail := IIF(lJob,IIF(Empty(cUser_Inc),cUser,AllTrim(UsrRetMail(cUser_Inc))),AllTrim(UsrRetMail(__cUserID)))
	Local cResult := ""
	Local oRest

	Private oResp_JSON

	//Montagem do Json
	cSend_Json := '{'
	cSend_Json += '   "numero": '+cChamado+','
	cSend_Json += '  "acao": "atender",'
	cSend_Json += '  "mensagem": "Atendimento de Chamado via WEBSERVICE - Usuario: '+cEmail+'",'
	cSend_Json += '  "decisao": "'+IIF(cTipo_Pagamento == PAG_BOLETO,"boleto","deposito")+'"'
	cSend_Json += '}'

	AAdd(aReqHead, 'Content-Type: application/json')
	AAdd(aReqHead, 'Authorization: Basic '+cToken)
	AAdd(aReqHead, 'Content-Length: '+AllTrim(Str(Len(cSend_Json))))

	oRest := FwRest():New(cURL)
	//oRest:SetPath(cEndPoint+"?client_id=bf6e5a2d-f8f5-3328-96b6-65578e1c4a36&start_date=1900-01-01&end_date=2049-12-31&offset=1&limit=50&order=desc")
	oRest:SetPath(cEndPoint)
	//oRest:SetPostParams(cSend_Json)

	oRest:PUT(aReqHead,cSend_Json)
	cResult := DecodeUTF8(oRest:GetResult(),"CP1252")

	oResp_JSON := JsonObject():New()
	oResp_JSON:FromJson(cResult)

	If Type("oResp_Json['numero']") <> "N"
		cErro := "Erro ao realizar o atendimento do chamado "+cChamado+" no Sistema Thompson."
		If Type("oResp_Json['error']") <> "U"
			cErro += " Erro: "+AllTrim(Str(oResp_Json['error']))
		EndIf
		If Type("oResp_Json['msg']") <> "U"
			cErro += IIF(Type("oResp_Json['error']") == "U",""," - ")+"Mensagem: "+AllTrim(oResp_Json['msg'])
		EndIf

		Aadd(aMensag  , {"", cErro})
		lGeraDoc := .F.
		lRet := .F.
	EndIf

Return(lRet)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ENCERRA_CHAMADO

Encerra chamado no Thompson.

@author    Joaquim Novaes Jr
@version   12
@since     14/11/2024
/*/
//------------------------------------------------------------------------------------------

User Function ENCER_AMCHATHO()

	Local cURL := AllTrim(SuperGetMv("AM_THOURL",.F.,"https://demo.wtmh.com.br/integracao"))
	Local cEndPoint := AllTrim(SuperGetMv("AM_THOCHAM",.F.,"/chamado/"))
	Local cUser := AllTrim(SuperGetMv("AM_THOUSER",.F.,""))
	Local cPassword := AllTrim(SuperGetMv("AM_THOPASS",.F.,""))
	Local cToken := Encode64(cUser+":"+cPassword)
	Local aReqHead  := {}
	Local cResult := ""
	Local cChamado := SF1->F1_ZZCHAMA
	Local oRest
    Local lRet := .T.

	Private oResp_JSON

	//Montagem do Json
	cSend_Json := '{'
	cSend_Json += '  "numero": '+cChamado+','
	cSend_Json += '  "acao": "encerrar",'
	cSend_Json += '  "mensagem": "Encerramento de chamado pois documento '+IIF(Funname() == 'MATA140','teve sua classificacao estornada','foi excluido')+'."'
	cSend_Json += '}'

	AAdd(aReqHead, 'Content-Type: application/json')
	AAdd(aReqHead, 'Authorization: Basic '+cToken)
	AAdd(aReqHead, 'Content-Length: '+AllTrim(Str(Len(cSend_Json))))

	oRest := FwRest():New(cURL)
	//oRest:SetPath(cEndPoint+"?client_id=bf6e5a2d-f8f5-3328-96b6-65578e1c4a36&start_date=1900-01-01&end_date=2049-12-31&offset=1&limit=50&order=desc")
	oRest:SetPath(cEndPoint)
	//oRest:SetPostParams(cSend_Json)

	oRest:PUT(aReqHead,cSend_Json)
	cResult := DecodeUTF8(oRest:GetResult(),"CP1252")

	oResp_JSON := JsonObject():New()
	oResp_JSON:FromJson(cResult)

	If Type("oResp_Json['numero']") <> "N"
		lRet := .F.
	EndIf

Return(lRet)
