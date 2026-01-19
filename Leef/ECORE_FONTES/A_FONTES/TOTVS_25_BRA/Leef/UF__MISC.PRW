#include "protheus.ch"
User function OnlyNb(cVarTXT,campoM)
////////////////////////////////////////////////////////////////////////
// Função feita para somente usar nos Valid dos campo no dicionario   //
// cVarTXT - é a Variavel de memoria do campo  ex: M->E2_CBARRAS      //
// campoM  - é o nome do campo. Ex: "E2_CBARRAS"                      //
////////////////////////////////////////////////////////////////////////
	Local cVarNum :=''
	Local cVarCar := alltrim(cVarTXT)
	Local nX := 0
	Local xCampoM :=''
	Local xReturn := .T.
	default campoM := Nil
	for nX:=1 to len(cVarCar)
		cVarNum+=iif(substr(cVarCar,nX,1)$"1234567890",substr(cVarCar,nX,1),'')
	Next nX
	xReturn:=cVarNum
	if campoM <> Nil
		xCampoM:="M->"+campoM
		&xCampoM:=PadR(cVarNum, TamSX3(campoM)[01])
		xReturn:=.T.
	endif
Return(xReturn)
//  iif(Findfunction("U_OnlyNb"),U_OnlyNb(M->E2_CBARRAS,"E2_CBARRAS"),.T.)


user function Leefer()
return(('LEEF'$Upper(usrFullName (RetCodUsr ( ) ))  .or. 'LEEF'$Upper(usrRetMail (RetCodUsr ( ) ))))


USer function RetSmrtC()
	Local cLib
	Local cTexto := ''
	Local nRetSmrtC:= GetRemoteType(@cLib) // -> 1 se executar TOTVS SmartClient em versão Windows
	Local aTPECLI := {{0,'Smart Client ver. 6 e 7 Win.'},;
		{1,'Smart Client ver. 8 e 10 Win(*).'},;
		{2,'Smart Client ver. 8 e 10 Linux/MacOS(*).'},;
		{3,'Não utilizado.'},;
		{4,'TELNET do módulo 4GL.'},;
		{5,'Smart Client HTML.'},;
		{6,'Não utilizado.'},;
		{7,'TOTVS Smart Client Win. CE (experimental, não homologado)'}}
	cTexto:='Tipo/Exec/SmartCliente = '+alltrim(cvaltochar(aTPECLI[(nRetSmrtC+1),1]))+'-'+aTPECLI[(nRetSmrtC+1),2] + CRLF
	cTexto+='Lib SmartClient = ' +cLib + CRLF
return(cTexto)

User Function LfSrv()
	Local cTXT := ''
	Local cPasTU := GetTempPath(.T., .T.)
	cTxt += '-AppServer -----------------------' + CRLF
	cTxt += TipoSrv()
	cTxt += '-SmartClient----------------------' + CRLF
	cTxt +=U_RetSmrtC()
	cTxt += '-GetTempPath(.T.,.T.)-------------' + CRLF
	cTxt +=  cPasTU + CRLF
	cTxt += '-AD USer -------------------------' + CRLF
	cTxt +=  u_OSUser() + CRLF
	FWAlertInfo(cTxt, "Tipo Execução AppSERVER/Smartclient")
Return

Static Function TipoSrv
	Local cOSSrv:=iif(IsSrvUnix(),"Running on Linux","Running on Windows")  + CRLF
	Local cIS64:= iif(isSrv64(),"AppServer 64 bit","AppServer Non 64 bit")  + CRLF
//Retorna o tipo de execução do Application Server. 
	Local nRet := GetServerType()   // Resultado: 1
	Local aTPESRV:= {{0,'None'},{1,'Console (texto)'},{2,'ISAPI (Web)'},{3,'FAT (Gráfico)'}}
//0=None, 1=Console (texto), 2=ISAPI (Web) e 3=FAT (Gráfico).
	Local cTEAPPS := 'Tipo/Exec/AppServer = '+ alltrim(cvaltochar(aTPESRV[(nRet+1),1]))+'-'+aTPESRV[(nRet+1),2] + CRLF
Return(cOSSrv+cIS64+cTEAPPS)

/*/{Protheus.doc} LFEWebAg
Função que verifica se Existe a Seção [WEBAGENT] no Appserver .Ini
@type function
@version 1.0
@author Daniel Assis
@since 6/15/2024
@return variant, Retorno Lógico, caso encontre retorna .T. True , False .F. 
/*/
user function LFEWebAg()
	Local lRet :=.F.
	lRet:=U_LFChkINI("WEBAGENT")
Return(lRet)


/*/{Protheus.doc} LFChkINI
Função que executa a checagem do arquivo INI do appserver
@type function
@version 1.0
@author Daniel Assis
@since 6/15/2024
@param _cSecao, variant, Seção a procurar no Arquivo INI
@param _cChave, variant, Chave da Seção a procurar no arquivo INI
@return variant, Quando há somente o Parametro para verificar a Seção, retorno logico(existe ou não), quando informada a Chave, retorno Caracter com o conteudo da Chave
/*/
user function LFChkINI(_cSecao,_cChave)
	Local aIniSession := Nil
	Local lRet :=.F.
	Local cSecao := ''
	Local lOnlySec := .T.
	Default _cChave := Nil
	if  (lOnlySec := (_cChave == Nil))
		cSecao := upper(alltrim(_cSecao))
		aIniSession := GetIniSessions("APPSERVER.INI")
		Aeval(aIniSession,{|X| iif(upper(alltrim(X)) == cSecao ,lRet:=.T.,Nil)})
		xRet:=lRet
	else
		cServerIni := GetSrvIniName()
		cSecao := _cSecao
		cChave :=_cChave
		cPadrao := "undefined"
		cRetVlr := alltrim(cvaltochar(GetPvProfString(cSecao, cChave, cPadrao, cServerIni)))
		lRet := !(cRetVlr == cPadrao )
		if lRet
			xRet:=cRetVlr
		endif
	endif
Return(xRet)

/*/{Protheus.doc} LFGETINI
Executa a Leitura de um arquivo .INI  retornando as Seções,Chave e valores.
@type function
@version 1.0
@author Daniel Assis
@since 6/15/2024
@param cArqIni, character, Arquivo Ini como caminho(Path) completo
@return variant, Array multidimensional por Seção e subarray com as chaves e valores
/*/
User FUNCTION LFGETINI(cArqIni)
	Local i, n, cLine, cVal, nLines, cTxt, cFile
	Local dat_  := {}
	Local aRSeC:={}
	Local aRChv := {}
	Local cSeCao:=''
	cFile:= cArqIni
	cTxt   := memoread( cFile )
	nLines := mlCount( cTxt,254,3,.f. )
	aRSeC:={}
	aRChv := {}
	cSeCao:=''
	for i  := 1 to nLines
		if !empty( cLine := alltrim(memoLine( cTxt,254,i,3,.f. )) )
			if left(cLine,1) == '['
				if len(aRChv) >  0
					aadd(aRSeC,{cSeCao,aRChv})
					aRChv := {}
				endif
				nRat:= At(']',cLine)
				cSeCao:=substr(cLine,2,(nRat-3))
			endif
			if ( n := at( "#",cLine ) ) > 0
				cLine := substr( cLine,1,n-1 )
			endif
			if ( n := at( "=",cLine ) ) > 0
				if !empty( cVal := alltrim( substr( cLine,n+1 ) ) )
					aadd( dat_,{ lower( alltrim( substr( cLine,1,n-1 ) ) ),cVal } )
					aadd(aRChv,{ lower( alltrim( substr( cLine,1,n-1 ) ) ),cVal } )
				endif
			endif
		endif
	next
	if len(aRChv) >  0
		aadd(aRSeC,{cSeCao,aRChv})
	endif
Return(aRSeC)


User Function LFSUPLOG()
	Local aZIPLFBK := {}  // LfGetLog()  // Função Static abaixo
	Local aFieldSM0 := {"M0_CODIGO","M0_CODFIL","M0_NOMECOM", "M0_CGC"}
	Private aSM0Data2 := FWSM0Util():GetSM0Data(cEmpAnt, cFilAnt, aFieldSM0)
	Private cHORAEXP := FWTimeStamp(1)
	cHORAEXP := left(cHORAEXP,len(cHORAEXP)-2)
	cHORAEXP := right(cHORAEXP,len(cHORAEXP)-2)
	aZIPLFBK := LfGetLog()  // Função Static abaixo
	if len(aZIPLFBK)>0
		cLstArq:=''
		nCont := 0
		cTmpAlia:=''
		aeval(aZIPLFBK,{|X| cLstArq += "Arquivo : "+X+" "+ CRLF })
		if len(cRetArqZip:=LeefBK(aZIPLFBK)) > 0
			cMsg:="Gerado om sucesso o arquivo ("+cRetArqZip+") "+CRLF+"Contém os arquivos:"+CRLF+cLstArq
			FWAlertSuccess(cMsg, "LeefBK")
			if FWAlertYesNo("Dejesa Salvar em outra Pasta ?", "LeefBK")
				bError := ErrorBlock( {|| lRet := .F., LFBKErr(  ) } )
				Begin Transaction
					cSavArq:=''
					cPasta:=alltrim(LeefBkSv())
					if right(cPasta,1) <> '\'
						cPasta+='\'
					endif
					if (nPos:=RAT('\',cRetArqZip)) >0
						cSavArq:=cPasta+right(cRetArqZip,(len(cRetArqZip)-nPos))
					else
						cSavArq:=cPasta+cRetArqZip
					endif
					if !(lRetCpy:=__CopyFile( cRetArqZip, cSavArq ))
						FWAlertError( "Erro ao Salvar LeefBK:"+CRLF+"Origem: "+cRetArqZip+CRLF+"Destino: "+cSavArq)
					else
						FWAlertSuccess( "LeefBK salvo com sucesso !"+CRLF+"Origem: "+cRetArqZip+CRLF+"Destino: "+cSavArq,"LeefBK")
					endif
				End Transaction
				ErrorBlock(bError)
			endif
		else
			FWAlertError( "Erro ao Gerar o LeefBK, arquivo ("+cRetArqZip+")" )
		endif
	endif
return

static Function LfGetLog()
	Local cServerIni 	:= GetSrvIniName()
	Local cSecao 		:= 'GENERAL'
	Local cPadrao 		:= space(255)
	Local aChvConf		:= {{'InstallPath',cSecao,''},{'consolelog',cSecao,''},{'consolefile',cSecao,''}}
	Local cRetVlr 		:= ''
	Local lOk 			:= .F.
	Local nKK 			:= 0
	Local cPathBin		:= ''
	Local cRutPthDta 	:= GetSrvProfString("RootPath",space(255))
	Local cErrLogPth	:= cRutPthDta+GetSrvProfString("StartPath",space(255))
	Local lContinua		:= .F.
	Local cArqCnsLog	:= ''
	Local cArqErrLog	:= cErrLogPth+iif((right(cErrLogPth,1) == '\') ,'','\')+'error.log'
	Local aBkpLog		:= {}

	// Adiquirindo a pasta do Binário
	if 	upper('Protheus_data')$upper(cRutPthDta)
		if right(cRutPthDta,1) == '\'
			cDigBra:=  ''
		else
			cDigBra:=  '\'
		endif
		cPathBin:=StrTran(cRutPthDta,'Protheus_Data'+cDigBra,'Protheus'+cDigBra+'bin\appserver\')
		if file(cPathBin+'appserver.exe')
			lContinua:=.T.
		endif
	endif
	// Adiquirndo possiveis caminhos do console.log
	For nKK := 1 to len(aChvConf)
		lOk := .F.
		cRetVlr := ''
		cRetVlr := alltrim(cvaltochar(GetPvProfString(aChvConf[nKK,2], aChvConf[nKK,1], cPadrao, cServerIni)))
		if  lOk := (!(empty(cRetVlr)))
			aChvConf[nKK,3]:= cRetVlr
		endif
	Next
	if !(empty(aChvConf[3,3]))
		cArqCnsLog := aChvConf[3,3] + '\console.log'
	else
		if lContinua
			cArqCnsLog := cPathBin+'console.log'
		endif
	endif
	if file(cArqCnsLog)
		aadd(aBkpLog,cArqCnsLog)
	endif
	// Adquirindo o arquivo erro.log
	if file(cArqErrLog)
		aadd(aBkpLog,cArqErrLog)
	endif
return(aBkpLog)

static Function LeefBK(acFilesTZ)
	Local cNomZip		:= ''
	Local aFiles		:= {}
	Local cArqZip		:= ''

	cNomZip		:= "\CPROVA\LeefLogBkp_"+aSM0Data2[1,2]+"_"+aSM0Data2[2,2]+"_"+aSM0Data2[3,2]+"_"+aSM0Data2[4,2]+"_"+cHORAEXP+".zip"
	if Valtype(acFilesTZ)  == 'C'
		aadd(aFiles,acFilesTZ)
	elseif Valtype(acFilesTZ)  == 'A'
		aFiles :=acFilesTZ
	else
		FwAlertWarning("[LeefBK - Tipo do parametros recebido inválido !]")
	endif
	if len(aFiles) >0
		if !(leefzip(aFiles,cNomZip))
			MsgAlert("[LeefBk - Falha ao compactar arquivos !]")
		else
			cArqZip := cNomZip
		endif
	ENDIF
return(cArqZip)

static Function leefzip(acFilesTZ,cFileZip)
	local aFiles := {}
	Local lRet := .T.
	if Valtype(acFilesTZ)  == 'C'
		aadd(aFiles,acFilesTZ)
	elseif Valtype(acFilesTZ)  == 'A'
		aFiles :=acFilesTZ
	else
		lRet := .F.
	endif
	if lRet
		nret := FZip(cFileZip,afiles,'\CPROVA\')
		if (lRet :=((nret := FZip(cFileZip,afiles,'\CPROVA\')) == 0))
			conout("Arquivo zip criado com sucesso")
		else
			conout("Não foi possível criar o arquivo zip")
		endif
	endif
Return(lRet)


