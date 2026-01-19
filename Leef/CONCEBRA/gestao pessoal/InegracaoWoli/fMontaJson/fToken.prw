#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fToken  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/29  	      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Fonte para autenticar e registrar o token no protheus      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fToken(Auth)

	local cUrlBase := GetMv("MV_XWLUAUT")
	local WLUsr := GetMv("MV_XWLUSR",,"")
	local WLPassw := GetMv("MV_XWLPSS",,"")
	local Grant_type := "grant_type=password"
	local WLcliId := GetMv("MV_XWLCID",,"")
	local WLcliSecret := GetMv("MV_XWLCSE",,"")
	local cParam := ''
	local cVld := alltrim(getMV("MV_XWLTVLD",,""))
	Local aVld := {}
	Local cDtVld 
	local cHVld 
	local lRet := .T.

	if Empty(cUrlBase)
		Aviso("URL Base vazio (fToken)","Por favor verificar parametro: MV_XWLUAUT.",{"Fechar"}, 1 )
		return
	endif

	cParam := WLUsr + "&"+WLPassw+ "&"+Grant_type+ "&"+WLcliId//+ '&'+WLcliSecret

	if !Empty(cVld) 
		aVld := strtokarr(cVld, ' ')
		cDtVld := CtoD(aVld[1])
		cHVld := aVld[2]
		if Empty(cVld) .OR. (cDtVld < Date() .OR. aVld[2]<time()) .OR. Auth
			lRet := fPostAut(cUrlBase,cParam)
		endif
	else
		lRet := fPostAut(cUrlBase,cParam)
	endif

return lRet

static function fPostAut(cUrlBase,cParam)
	Local cUrlRoot := AllTrim(GetMV("MV_XWLURLB",,""))
	Local nTimeOut := GetMV("MV_XTIMEOU",,120)
	Local aHeader  := {}
	Local cHeadRet := ""
	Local cHttpCod := ""
	Local sPostRet := " { } " 
	Local cNewID   := "" 
	Local cHeaderRet := ''
	Local oRestClient
	Local oRegistro
	local oRetorno := nil
	Local cMsg    := ""
	Local cEOL 	  := CHR(13) + CHR(10)
	local lRet := .T.

	Default cUrlBase := ""

	if Empty(cUrlBase)
		Aviso("URL Base vazio (fToken)","Por favor verificar parametro: MV_XWLUAUT.",{"Fechar"}, 1 )
		return
	endif

	///******************************************************* //
	// Montagem do Header para o HTTPost                       //      
	///******************************************************* // 
	aHeader := {}
	Aadd(aHeader, "Content-Type: application/x-www-form-urlencoded" )  
	//aAdd(aHeader,"Content-Length: " + Alltrim(Str(Len(cParam))) )
	Aadd(aHeader, "Cache-Control: no-cache" ) 

	///******************************************************* //
	// Montagem do HTTPost                                      //      
	///******************************************************* // 

	//sPostRet := HttpPost(cUrlRoot + cUrlBase,"",cParam,nTimeOut,aHeader,@cHeadRet) 

	oRestClient := FWRest():New(cUrlRoot + cUrlBase)
	oRestClient:SetPostParams( EnCodeUtf8(cParam))
	oRestClient:setPath("")
	oRestClient:Post(aHeader)

	sPostRet    := EnCodeUtf8(AllTrim(oRestClient:GetResult()))
	cHeaderRet  := oRestClient:ORESPONSEH:CREASON
	cHttpCod    := oRestClient:ORESPONSEH:CSTATUSCODE

	if cHttpCod == "201" .Or. cHttpCod == "200"  	

		if FWJsonDeserialize(sPostRet,@oRetorno)
			PutMV("MV_XWLTKN1",substr(alltrim(oRetorno:ACCESS_TOKEN),0,250))
			PutMV("MV_XWLTKN2",substr(alltrim(oRetorno:ACCESS_TOKEN),251,len(alltrim(oRetorno:ACCESS_TOKEN))))
			cWLHVld := u_fCtoTime(cValtoChar(SomaHoras(time(),"00."+cValtoChar(ROUND(oRetorno:EXPIRES_IN/60,0)-2) )),'.')
			cWLHVld := u_fDtTime(cWLHVld)
			PutMV("MV_XWLTVLD",alltrim(cWLHVld))
		endif

	Else
		MsgStop("Erro para autenticar, por favor tente novamente.","Erro autenticar(fToken)")
		lRet := .F.
	EndIf

	FreeObj(oRestClient)
	FreeObj(oRegistro)
	FreeObj(oRetorno)

Return lRet



