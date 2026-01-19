#Include "TOTVS.ch"
#Include "PROTHEUS.ch"
#Include "RWMAKE.ch"

#Define  CRLF Chr(13)+Chr(10)

// ##################################################################################
// LEEF TECNOLOGIA                                                                 ##
// ------------------------------------------------------------------------------- ##
// Referencia: SCBPE.PRW                                                           ##
// Parâmetros: aParam (Quando Via Schedule)                                        ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 31/03/2020                                                          ##
// Objetivo..: Realizar Download de arquivos BP-e. Web Service RodoSoft            ##
//           : - Executado manualmente ou via Schedule                             ##
// ##################################################################################

User Function SCBPE(aParam)
	Local cData       := DTOC(DATE())

	Private lEhJob 	  := iSBlind()
	Private cMVBPeDIR
	Private cMVBPeURL
	Private cMVBPeUSR
	Private cMVBPePSW
	Private cUF
	Private cDataDow
	Private nCount    := 0

	If lEhJob
		RPCSetType(3)
		RpcSetEnv( aParam[1], aParam[2])
	EndIf

	cDataDow := DTOC(dDatabase)

	If !lEhJob
		
		If !MsgYesNo("Deseja realizar o Download dos arquivos BP-e referentes a Data Base " + cDataDow + " ?", "Atenção"); Return; EndIf
	EndIf

	MsgUsuario(.T., "Executando Download BP-e referente a Data " + cDataDow + " => " + cData + " - " + TIME())
	
	cMVBPeDIR := AllTrim(SuperGetMv("LF_BPEDIR", .F., ""))  // Diretório de destino do arquivo BP-e
	cMVBPeURL := AllTrim(SuperGetMv("LF_BPEURL", .F., ""))  // Informação da Url do Web Service BP-e
	cMVBPeUSR := AllTrim(SuperGetMv("LF_BPEUSR", .F., ""))  // Usuário acesso Web Service BP-e
	cMVBPePSW := AllTrim(SuperGetMv("LF_BPEPSW", .F., ""))  // Senha acesso Web Service BP-e

	If Empty(cMVBPeDIR)
		MsgUsuario(lEhJob, "Parâmetro referente ao diretório de destino do arquivo BP-e não existe ou está vazio. Verificar parâmetro LF_BPEDIR.")
	
	ElseIf !ExistDir(cMVBPeDIR)
		MsgUsuario(lEhJob, "Diretório de destino do arquivo BP-e não encontrado. Verificar o parâmetro LF_BPEDIR." + CRLF + cMVBPeDIR)

	ElseIf Empty(cMVBPeURL)
		MsgUsuario(lEhJob, "Parâmetro referente a URL do Web Service não existe ou está vazio. Verificar parâmetro LF_BPEURL.")

	ElseIf Empty(cMVBPeUSR)
		MsgUsuario(lEhJob, "Parâmetro referente ao usuário do Web Service não existe ou está vazio. Verificar parâmetro LF_BPEUSR.")

	ElseIf Empty(SM0->M0_ESTENT)
		MsgUsuario(lEhJob, "O Campo 'Estado Fiscal/Entrega' não está preenchido no cadastro de filiais. Favor realizar o cadastro.")
	
	Else
		
		If lEhJob
			BAIXABpe()
			RpcClearEnv()
		
		Else
			Processa( {|| BAIXABpe() }, "Download BPEs", "Aguarde...", .F. )
		EndIf
	EndIf

	MsgUsuario(.T., "Fim da execução do Download BPEs => " + cData + " - " + TIME() + " => " + AllTrim(STR(nCount)) + " Arquivos Baixados")
Return

Static Function BAIXABpe
	Local oRest    := FWRest():New(cMVBPeURL)
	Local aHeader  := {}
	Local oJson    := JsonObject():New()
	Local nI       := 0
	Local lOk      := .T.
	
	Aadd(aHeader, "Content-Type: application/json")

	// --- Etapa 1
	// ----------------------------------------------------------
	oRest:setPath("/autorizacao")
	oRest:SetPostParams(jAcesso())

    If !oRest:Post(aHeader)
		ImpErro(oRest); Return
	EndIf
        
	If ValType(oJson:FromJson(oRest:GetResult())) != "U"
		Return
	EndIf
	// ----------------------------------------------------------
		
	Aadd(aHeader, "Authorization: Bearer " + oJson["Token"])

	// --- Etapa 2
	// ----------------------------------------------------------
	oRest:setPath("/bpe/obter_quantidade")
	oRest:SetPostParams(jData())

	If !oRest:Post(aHeader)
		ImpErro(oRest); Return
	EndIf
						
	If ValType(oJson:FromJson(oRest:GetResult())) != "U"
		Return
	EndIf
	// ----------------------------------------------------------

	// --- Etapa 3
	// ----------------------------------------------------------
	oRest:setPath("/bpe/obter_proximo_xml")

	If !lEhJob
		ProcRegua(oJson["Quantidade"])
	EndIf

	For nI := 1 To oJson["Quantidade"]
				
		If !lEhJob
			IncProc()
		EndIf
				
		If (lOk := oRest:Post(aHeader))

			If (lOk := (ValType(oJson:FromJson(oRest:GetResult())) == "U"))
				lOk := GRAVABPE(oJson)
			EndIf
				
		Else
			ImpErro(oRest)
		EndIf

		If lOk; nCount += 1
		Else; Exit
		EndIf

	Next nI
	// ----------------------------------------------------------

	If nCount > 0
		MsgUsuario(lEhJob, "Realizado o Download de " + AllTrim(STR(nCount)) + " arquivo(s) BP-e", "INFO")
			
	Else
		
		If lOk
			MsgUsuario(lEhJob, "Não há BP-es para Download na data " + cDataDow, "INFO")
		EndIf
	EndIf
		
Return

Static Function ImpErro(oRest)
	MsgUsuario(lEhJob, oRest:GetLastError() + CRLF + oRest:CRESULT)
Return

Static Function jAcesso()
    Local bObject := {|| JsonObject():New()}
    Local oJson   := Eval(bObject)

    oJson["Login"]  := cMVBPeUSR
    oJson["Senha"]  := cMVBPePSW
	oJson["Estado"] := CODUF(SM0->M0_ESTENT)

Return (oJson:ToJson())

Static Function jData()
    Local bObject := {|| JsonObject():New()}
    Local oJson   := Eval(bObject)

    oJson["Data"] := cDataDow
    
Return (oJson:ToJson())

Static Function GRAVABPE(oJson)
	Local lRet     := .T.
	Local oFWriter

	oFWriter := FWFileWriter():New(cMVBPeDIR + "\" + oJson["ChaveBpe"] + ".XML", .T.)
    
    If !oFWriter:Create()
        MsgUsuario(lEhJob, "Não foi possível criar arquivo BP-es" + CRLF + oFWriter:Error():Message)
		Return .F.
	EndIf 
         
	oFWriter:Write(oJson["Xml"])
	oFWriter:Close()

Return lRet

Static Function MsgUsuario(lConsole, cTexto, cTipo)
	Default cTipo := "ALERT"
	
	If lConsole
		Conout(FwNoAccent(cTexto))
	
	Else
		MsgBox(cTexto, "Download BP-e", cTipo) 
	EndIf
Return

Static Function CODUF(cUf)
	Local nX         := 0
	Local cRetorno   := ""
	Local aUF        := {}

	cUf := AllTrim(Upper(cUf))

	aadd(aUF, {"RO","11"})
	aadd(aUF, {"AC","12"})
	aadd(aUF, {"AM","13"})
	aadd(aUF, {"RR","14"})
	aadd(aUF, {"PA","15"})
	aadd(aUF, {"AP","16"})
	aadd(aUF, {"TO","17"})
	aadd(aUF, {"MA","21"})
	aadd(aUF, {"PI","22"})
	aadd(aUF, {"CE","23"})
	aadd(aUF, {"RN","24"})
	aadd(aUF, {"PB","25"})
	aadd(aUF, {"PE","26"})
	aadd(aUF, {"AL","27"})
	aadd(aUF, {"SE","28"})
	aadd(aUF, {"BA","29"})
	aadd(aUF, {"MG","31"})
	aadd(aUF, {"ES","32"})
	aadd(aUF, {"RJ","33"})
	aadd(aUF, {"SP","35"})
	aadd(aUF, {"PR","41"})
	aadd(aUF, {"SC","42"})
	aadd(aUF, {"RS","43"})
	aadd(aUF, {"MS","50"})
	aadd(aUF, {"MT","51"})
	aadd(aUF, {"GO","52"})
	aadd(aUF, {"DF","53"})
	aadd(aUF, {"EX","99"})

	If !Empty(cUF)
		nX := aScan(aUF,{|x| x[1] == cUF})
		
		If nX <> 0
			cRetorno := aUF[nX][2]
		EndIf
	EndIf

Return cRetorno