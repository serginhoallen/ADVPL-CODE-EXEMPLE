#INCLUDE "TOTVS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PostJson ³ Autor ³ Joao Elso          ³ Data ³ 2018/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ joaoelsovieira@gwaya.com       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza HttpPost em WebService Woli.                ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus x WOLI                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function PostJson(cUrlBase,cJson)
	//	Local cUrlRoot := AllTrim(GetMV("MV_XWLURLB",,""))
	//Local nTimeOut := GetMV("MV_XTIMEOU",,120)
	local cUrl := ""
	Local aHeader  := {}
	Local cHeadRet := ""
	Local cHttpCod := ""
	Local sPostRet := " { } " 
	Local cAuthori := ""
	Local cHeaderRet := ''
	Local oRestClient
	local oRetorno := nil

	Local gwTken01 := ""
	Local gwTken02 := ""

	Local   cEoL         := chr(13)+chr(10)
	Default cUrlBase := ""
	Default cJson    := ""    

	lRet := u_fToken(.T.)

	gwTken01 := alltrim(getmv("MV_XWLTKN1",,""))
	gwTken02 := alltrim(getmv("MV_XWLTKN2",,""))

	if Empty(cUrlBase)
		cErro := "URLBASE vazia!"   
	endif

	if Empty(gwTken01) .OR. Empty(gwTken02)
		cUrl := cUrlBase
		cError := "Token de Autenticacao Vazio (PostJson)"+cEoL+"Por favor verificar parametros: MV_XWLTKN1 e MV_XWLTKN2."
		Aviso("Token de Autenticacao Vazio (PostJson)","Por favor verificar parametros: MV_XWLTKN1 e MV_XWLTKN2.",{"Fechar"}, 1 )
		return {"ERRO","ERRO",cUrl +cEoL+ cError}
	endif

	///******************************************************* //
	// Montagem do Header para o HTTPost                       //      
	///******************************************************* //
	cAuthori := "bearer " + "bearer " + gwTken01 + gwTken02 
	aHeader := {}
	Aadd(aHeader, "Authorization: " + cAuthori )
	Aadd(aHeader, "Content-Type: application/json" ) /* application/x-www-form-urlencoded" */ 

	///******************************************************* //
	// Montagem do HTTPost                                      //      
	///******************************************************* // 
	cUrl := /*cUrlRoot +*/ cUrlBase
	oRestClient := FWRest():New(cUrl)
	oRestClient:SetPostParams(cJson)
	oRestClient:setPath("")
	oRestClient:Post(aHeader)	

	cError := oRestClient:GetLastError()

	if "OK" $ cError
		sPostRet    := EnCodeUtf8(AllTrim(oRestClient:GetResult()))
		cHeaderRet  := oRestClient:ORESPONSEH:CREASON
		cHttpCod    := oRestClient:ORESPONSEH:CSTATUSCODE
	elseif oRestClient:ORESPONSEH:CSTATUSCODE == '500'
		AVISO( "Erro servidor WOLI (PostJson)", "Ocorreu um erro no servidor WOLI, por favor entrar em contato com o responsavel da WOLI ", {"Fechar"}, 1 )
	elseif "Unauthorized" $ cError //Erro autenticação, tentar autenticar novamente
		lRet := u_fToken(.T.)
		if lRet
			cAuthori := "bearer " + gwTken01 + gwTken02
			aHeader := {}
			Aadd(aHeader, "Authorization: " + cAuthori)
			Aadd(aHeader, "Content-Type: application/json" )

			oRestClient:SetPostParams(cJson)
			oRestClient:setPath("")
			oRestClient:Post(aHeader)

			cError := oRestClient:GetLastError()

			if "OK" $ cError
				sPostRet    := EnCodeUtf8(AllTrim(oRestClient:GetResult()))
				cHeaderRet  := oRestClient:ORESPONSEH:CREASON
				cHttpCod    := oRestClient:ORESPONSEH:CSTATUSCODE
			else 
				cError := oRestClient:GetLastError()
				AVISO( "Nao foi possivel autenticar (PostJson)", "Nao foi possivel autenticar no WOLI por favor autenticar manualmente e executar a rotina novamente.", {"Fechar"}, 1 )
			endif	
		endif
	endif

	FreeObj(oRestClient)
	FreeObj(oRetorno)
Return {iif ( Valtype(cHttpCod) == "C", cHttpCod,"" ),iif (Valtype(sPostRet) == "C", sPostRet,""),iif( ValType(cError) == "C",alltrim(cUrl +cEoL+ cError),cUrl)}
