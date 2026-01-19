#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.ch"
#include "topconn.ch"
#Include "FileIo.ch"

#DEFINE CPASTAWORK 'BankTemplates'   // Mudar a pasta para outros clientes quando necessário, não esquecer que sempre dentro do protheus _data

Static cLFTitMSG := 'Leef Tools - Certs'
Static cLeefTool := 'Certs(PFX2PEM)'

Function U_LFCerts()
	if !(U_leefer())
		Return
	endif
	Private cUSrLFTLS := strzero(val(cvaltochar(RetCodUsr())),6)
	Private cHstFCrt    := ''
	Private cArqHstLF   := ''
	Private aArqsZip    := {}
	Private cSep      := "\"

	Private cWorkDir := cSep+'BankTemplates'
	Private cEmpWork := cWorkDir + cSep + cEmpAnt + cSep
	Private cEmpCert := cEmpWork +"certs"+cSep
	Private cCertPEM  := cEmpCert+"cert.pem" // Path do certificado em formato PEM
	Private cPKeyPEM  := cEmpCert+"key.pem" // Path da chave privada em formato PEM
	Private cCaPEM    := cEmpCert+"ca.pem" // Path da autoridade certificadora em formato PEM

	Private cPswCert    := ''
	Private cDstnKBP   := 'C:\LeefTools\'
	Private cPathPFX    := ""
	Private cPassPFX    := "" // Senha do certificado em base64
	Private lRDrvC      := .F.
	Private cSenhaPFX := space(20)
	Private cPFXPath  := space(50)
	Private cExtf1
	Private cDirf1
	Private cFilef1
	Private cDriverf1
	Private cHomef1
	Private cExt
	Private cTit        := 'Informação do arquivo PFX'
	Private cDir
	Private cFile
	Private cDriver
	Private cHome
	Private lCompara :=.F.
	Private l2Scpy:= .F.
	Private oMGet1 := Nil
	cHstFCrt += "Geting Working Folder..." + cWorkDir + CRLF
	lCont:=LFMkDir(cWorkDir)
	cHstFCrt += "Geting Working Group Folder..." + cEmpWork + CRLF
	lCont:=LFMkDir(cEmpWork)
	cHstFCrt += "Geting Working Group Certs Folder..." + cEmpCert + CRLF
	lCont:=LFMkDir(cEmpCert)
	cHstFCrt += "Geting Certs Parameters Protheus LF_SNTXXX " + CRLF
	GETCERT(.f.)
	If !(ExistDir( cDstnKBP ))
		if MakeDir( cDstnKBP )
			lRDrvC := .T.
		else
			cDstnKBP := 'C:\TEMP\'
		endif
	endif
	LFPRPFX(cHstFCrt)
return

Static Function LFMkDir(cFldWrkCpy)
	Local lRet :=ExistDir( cFldWrkCpy)
	if  !ExistDir( cFldWrkCpy)
		lRet:=MakeDir( cFldWrkCpy)
	EndIf
return(lRet)

Static Function LFPRPFX(cHstFCrt)
	Local cSenhaPFX := cPassPFX
	Local cPFXPath  := cPathPFX
	Local cAPFXPath := cPathPFX
	Local lGoAhead 	:= .T.
	Local lNovo 	:= .F.
	Local lTudoOk 	:= .T.
	SetPrvt("oDlg1","oGrp1","oSay1","oSay2","oGet1","oGet2","oBtn1","oBtn2")
	oDlg1      := MSDialog():New( 092,232,429,856,cLeefTool,,,.F.,,,,,,.T.,,,.T. )
	oGrp1      := TGroup():New( 004,004,048,300," Dados do Certificado Digital ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay1      := TSay():New( 016,008,{||"Arquivo PFX"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay2      := TSay():New( 029,008,{||"Senha :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oBtn1      := TButton():New( 012,280,"...",oGrp1,{|| cPFXPath:=PegaPFX(), cSenhaPFX := space(20) },012,012,,,,.T.,,"",,,,.F. )
	oGet1      := TGet():New( 014,044,{|u| If(PCount()>0,cPFXPath:=u,cPFXPath)},oGrp1,232,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPFXPath",,)
	oGet2      := TGet():New( 027,044,{|u| If(PCount()>0,cSenhaPFX:=u,cSenhaPFX)},oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","cSenhaPFX",,)
	oBtn3      := TButton():New( 052,154,"Gerar(Pem/Key/CA)",oDlg1,{||cHstFCrt += "Checking Update PFX " + CRLF ,  iif(empty(cPFXPath),lGoAhead :=.F.,Nil),cHstFCrt += "Setting Updated" + CRLF ,lNovo := (!(cAPFXPath == cPFXPath)) ,cHstFCrt += "Setting Password" + CRLF,iif(lNovo,cPassPFX:=cSenhaPFX,Nil),cHstFCrt += "Setting PFX path " + CRLF,iif(lNovo,cPathPFX:=cPFXPath,Nil),cHstFCrt += "Validating/Creating Certs" + CRLF,iif(lNovo,lTudoOk:=VldCerts(lNovo,lGoAhead),Nil),FWAlertInfo(iif(lNovo,"Importado novo Certificado Digital ","Nada será atualizado, o Arquivo PFX é o mesmo!")+CRLF+"Para uso no Cobr.Online XML - Santander","Certificado Digital"),cHstFCrt +=iif(lTudoOk,"Maintenance carried out successfully, Close!","Problems, Maintenance was unsuccessful, Close !") + CRLF,oMGet1:Refresh()},060,012,,,,.T.,,"",,,,.F. )
	oBtn3      := TButton():New( 052,225,"Backup",oDlg1,{|| LFP_FXEM(),oMGet1:Refresh() },037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 052,264,"Fechar",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
	oMGet1     := TMultiGet():New( 068,004,{|u| If(PCount()>0,cHstFCrt:=u,cHstFCrt)},oDlg1,296,088,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )

	oDlg1:Activate(,,,.T.)
	if !(Empty(cHstFCrt))
	endif
	FreeObj(oMGet1)
Return

Static Function GETCERT(lSave)
	// Path do certificado pfx exportado
	Default lSave :=  .F.
	if lSave
		dbSelectArea("SX6")
		DBSetorder(1)
		If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT000" ) )
			RecLock("SX6", .T.)
			//SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LF_SNT000"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path do certificado pfx exportado"
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPathPFX
			SX6->X6_PROPRI  := 'U'
		else
			RecLock("SX6", .F.)
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPathPFX
		EndIf
		SX6->( MsUnlock() )
	endif
	cPathPFX := iif(len(AllTrim( SuperGetMv("LF_SNT000",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT000",.F.,"") ),cPathPFX)


	// Path do certificado em formato PEM
	if lSave
		dbSelectArea("SX6")
		DBSetorder(1)
		If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT001" ) )
			RecLock("SX6", .T.)
			//SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LF_SNT001"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path do certificado em formato PEM"
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCertPEM
			SX6->X6_PROPRI  := 'U'
		else
			RecLock("SX6", .F.)
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCertPEM
		EndIf
		SX6->( MsUnlock() )
	endif
	cCertPEM := iif(len(AllTrim( SuperGetMv("LF_SNT001",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT001",.F.,"") ),cCertPEM)

	// Path da chave privada em formato PEM
	if lSave
		dbSelectArea("SX6")
		DBSetorder(1)
		If !SX6->( DbSeek( xFilial("SX6")+ "LF_SNT002" ) )
			RecLock("SX6", .T.)
//		SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LF_SNT002"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path da chave privada em formato PEM"
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPKeyPEM
			SX6->X6_PROPRI  := 'U'
		else
			RecLock("SX6", .F.)
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cPKeyPEM
		EndIf
		SX6->( MsUnlock() )
	endif
	cPKeyPEM := iif(len(AllTrim( SuperGetMv("LF_SNT002",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT002",.F.,"") ),cPKeyPEM)

	// Path da autoridade certificadora em formato PEM
	if lSave
		dbSelectArea("SX6")
		DBSetorder(1)
		If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT003" ) )
			RecLock("SX6", .T.)
			//	SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LF_SNT003"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Path da autoridade certificadora em formato PEM"
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCaPem
			SX6->X6_PROPRI  := 'U'
		else
			RecLock("SX6", .F.)
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cCaPem
		EndIf
		SX6->( MsUnlock() )
	endif
	cCaPEM := iif(len(AllTrim( SuperGetMv("LF_SNT003",.F.,"") ))>0,AllTrim( SuperGetMv("LF_SNT003",.F.,"") ),cCaPem)

	// Senha do certificado em base64
	if lSave
		dbSelectArea("SX6")
		DBSetorder(1)
		If !SX6->( DbSeek( xFilial("SX6") + "LF_SNT004" ) )
			RecLock("SX6", .T.)
			//SX6->X6_FIL 	:= xFilial("SE1")
			SX6->X6_VAR     := "LF_SNT004"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Senha do certificado em base64"
			SX6->X6_PROPRI  := 'U'
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG :=  Encode64(cPassPFX)
		else
			RecLock("SX6", .F.)
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG :=  Encode64(cPassPFX)
		EndIf
		SX6->( MsUnlock() )
	endif
	cPassPFX := AllTrim( SuperGetMv("LF_SNT004",.F.,"") )
	cPassPFX := alltrim(Decode64(cPassPFX))
	if !(oMGet1 == Nil)
		oMGet1:Refresh()
	endif
return



Static Function LFP_FXEM()
Local aArqDel := {}
	cPFXPathT := alltrim(cPathPFX)
	cPFXPath := alltrim(cPathPFX)
	cHstFCrt    += Procname(1)+' - Analisando o Cerfiticado : ' + cPFXPath  + CRLF
	cHstFCrt    += Procname(1)+' - Senha Criptografada (Encodada): ' + Encode64(cPassPFX)  + CRLF
	SplitPath( cPFXPath , @cDriver , @cDir , @cFile , @cExt )
	cPFXPathT := cDstnKBP+ cFile + cExt
	IF !(Empty( cDriver ))
		l2Scpy:= .T.
	else
		if !((upper(cPFXPath) == upper(cPathPFX)))
			l2Scpy:= .T.
		endif
	EndIF
	if l2Scpy
		IF !( __CopyFile( cPFXPathT , cPathPFX ) )
			cHstFCrt    += "Unable to copy " + cPFXPathT + " - Backup was unsuccessful !" + CRLF
			FWAlertWarning("Unable to copy " + cPFXPathT + CRLF + "Backup was unsuccessful !" )
			return
		else
			cHstFCrt    += "copy to " + cPFXPathT + " - Backup was successful !" + CRLF
		endif
	endif
	LFCrmbo()
	aInfCert    := PFXInfo( cPFXPath, cPassPFX )
	cVerCert := cValtoChar(aInfCert[1,1])
	cDestina := cvaltochar(aInfCert[1,2])
	cEmissor := cvaltochar(aInfCert[1,3])
	cDtInici := dtoc(stod('20'+left(aInfCert[1,4],6)))
	cDtFinal := dtoc(stod('20'+left(aInfCert[1,5],6)))
	cMsg        := 'Versão do Certificado    : ' + cVerCert + CRLF
	cMsg        += 'Destinatário             : ' + cDestina + CRLF
	cMsg        += 'Emissor                  : ' + cEmissor + CRLF
	cMsg        += 'Data de Validade Inicial : ' + cDtInici + CRLF
	cMsg        += 'Data de Validade Final   : <b>' + cDtFinal + '</b>' + CRLF
	cHstFCrt    += repl('-',80) +  CRLF
	cHstFCrt    += Procname(1)+' - PFXINFO - ' +  CRLF
	cHstFCrt    += cMsg
	cHstFCrt    += repl('-',80) +  CRLF
	VldCerts()
	lFCert      := file(cCertPEM)
	lFKey       := file(cPKeyPEM)
	lFCA        := file(cCaPEM)
	cOkCertF    := iif(lFCert,'OK !','not found!')
	cOkKeyF     := iif(lFKey,'OK !','not found!')
	cOkCaF      := iif(lFCA,'OK !','not found!')
	cMsg        :=	cCertPEM +'(Certificado em formato PEM) ' + cOkCertF + CRLF
	cMsg        +=	cPKeyPEM +'(Chave privada em formato PEM) ' + cOkKeyF + CRLF
	cMsg        +=	cCaPEM   +'(Autoridade Certificadora em formato PEM) ' + cOkCaF + CRLF +CRLF
	cHstFCrt    += cMsg + CRLF
	aArqDel:=SavePEM(cDstnKBP)
	cNomArqHt:=  'LeefTools_PFX2PME_'+ UsrRetName(cUSrLFTLS)+'_'+fwtimestamp(1)
	cArqHstLF:= cDstnKBP + cNomArqHt + '.txt'
	LFGRVTXT(cArqHstLF,cHstFCrt)
	aadd(aArqsZip,cArqHstLF )
	aadd(aArqsZip,cPFXPathT)
	cArqZip:= cDstnKBP + cNomArqHt + '.zip'
	cMsgRet:=LFZIP(cArqZip,aArqsZip,cPassPFX)
	FERASE(cArqHstLF)
	FERASE(cPFXPathT)
	aEval(aArqDel,{|X| FERASE(X)})
Return


Static Function PegaPFX()
	Local cMascara	:= "All PFX files (*.pfx) | *.pfx"
	Local cTitulo	:= 'Certificado Digital (.pfx)'
	Local cNewArq	:= ''
	Local _cPathXML := cEmpCert
	//cNewArq	:= 	TFileDialog( cMascara, cTitulo, 1, _cPathXML, .F., GETF_LOCALHARD + GETF_NETWORKDRIVE )
	cNewArq := cGetFile( cMascara , cTitulo, 0, _cPathXML, .F., GETF_LOCALHARD + GETF_NETWORKDRIVE ,.T., .T. )
//    cNewArq := cGetFile( cMascara , cTitulo)
	//cNewArq := cGetFile(cExtens,cTitulo1,2,,.T.,GETF_LOCALHARD+GETF_NETWORKDRIVE,.T.)
	IF Empty( cNewArq )
		cNewArq:=cEmpCert
	EndIf
return(cNewArq)

Static Function SavePEM(cDstnKBP)
	local a3Arq := {}
	if file(cCertPEM)
		SplitPath( cCertPEM , @cDriverf1 , @cDirf1 , @cFilef1 , @cExtf1 )
		cXarq := cDstnKBP + cFilef1 + cExtf1
		cRetOpe := cXarq
		cRetOpe += IIF(!( __CopyFile( cCertPEM , cXarq ) ),", Copia com Falha.",", Copiado com Sucesso.")
		if "Sucesso" $ cRetOpe
			aadd(aArqsZip,cXarq)
		endif
		cMsg += cRetOpe + CRLF
		aadd(a3Arq,cXarq)
	endif
	if file(cPKeyPEM)
		SplitPath( cPKeyPEM , @cDriverf1 , @cDirf1 , @cFilef1 , @cExtf1 )
		cXarq := cDstnKBP + cFilef1 + cExtf1
		cRetOpe := cXarq
		cRetOpe += IIF(!( __CopyFile( cPKeyPEM , cXarq ) ),", Copia com Falha.",", Copiado com Sucesso.")
		if "Sucesso" $ cRetOpe
			aadd(aArqsZip,cXarq)
		endif
		aadd(a3Arq,cXarq)
	endif
	if file(cCaPEM)
		SplitPath( cCaPEM , @cDriverf1 , @cDirf1 , @cFilef1 , @cExtf1 )
		cXarq := cDstnKBP + cFilef1 + cExtf1
		cRetOpe := cXarq
		cRetOpe += IIF(!( __CopyFile( cCaPEM , cXarq ) ),", Copia com Falha.",", Copiado com Sucesso.")
		if "Sucesso" $ cRetOpe
			aadd(aArqsZip,cXarq)
		endif
		aadd(a3Arq,cXarq)
	endif
	cHstFCrt    += cRetOpe  +  CRLF
//	FWAlertSuccess(cMsg, cTit)
return(a3Arq)


static function CmprFile
// a fazer ainda 
	if File(cPathPFX)
		aFileNew := DIRECTORY(cPFXPath)
		aFileOld := DIRECTORY(cPathPFX)
		if !((aFileNew[1,3] == aFileOld[1,3]) .and. (aFileNew[1,4] == aFileOld[1,4]))
			lCompara :=.T.
		endif
	endif
return

static Function VldCerts(lNovo,lGoAhead)
	Local cPFX      := cPathPFX
	Local cKey      := cPKeyPEM
	Local cCert     := cCertPEM
	Local cCA       := cCaPEM
	Local cPass		:= alltrim(cPassPFX)
	Local lRet      :=.t.
	Default lNovo := .F.
	Default lGoAhead := .T.
	// Verifica o arquivo PEM com o corpo do certificado
	if lNovo .and. lGoAhead
		cHstFCrt += "Deleting .key .ca .pem " + CRLF
		FErase(cKey,/*xParam*/,.T.)
		FErase(cCert,/*xParam*/,.T.)
		FErase(cCA,/*xParam*/,.T.)
	endif
	If !File( cCert )
		cHstFCrt += "Try Create Cert PEM "
		If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
			cCert    := LfcrtPm( cPFX, cPass,.t. )
			cCertPEM := cCert
			cHstFCrt += "Check!  " + CRLF
		Else
			FWAlertWarning("Não foi possível gerar o certificado digital", cLFTitMSG)
			lRet      :=.f.
			cHstFCrt += "Fail!  " + CRLF
		EndIf
	EndIf
	// Verifica o arquivo PEM com a chave privada
	If  !File( cKey )
		cHstFCrt += "Try Create Key "
		If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
			cKey     := LfchvP( cPFX, cPass ,.T.)
			cPKeyPEM := cKey
			cHstFCrt += "Check!  " + CRLF
		Else
			FWAlertWarning("Não foi possível gerar a chave privada do certificado digital ", cLFTitMSG)
			lRet      :=.f.
			cHstFCrt += "Fail!  " + CRLF
		EndIf
	EndIf

	// Verifica o arquivo PEM com a cadeia de autoridades de certificação (Certificate Authority)
	If  !File( cCA )
		cHstFCrt += "Try Create CA "
		If !Empty( cPFX ) .And. File( cPFX ) .And. !Empty( cPass )
			cCA    := LfcaC( cPFX, cPass,.T. )
			cCaPEM := cCA
			cHstFCrt += "Check!  " + CRLF
		Else
			FWAlertWarning("Não foi possível extrair a autoridade certificadora do certificado digital ", cLFTitMSG)
			lRet      :=.f.
			cHstFCrt += "Fail!  " + CRLF
		EndIf
	EndIf
	if lREt
		if lNovo
			cHstFCrt += "Successful ! " + CRLF
		endif
		GETCERT(lNovo)
	endif
Return(lRet)

Static Function LfcrtPm( cFilePfx, cPass,lNewCert )
	Local cCert  := cCertPEM
	Local cError := ""
	Local lRet
	Default lNewCert := .F.
	if lNewCert
		if File(cCert)
			fErase(cCert)
		endif
	endif
	If !File( cCert )
		lRet := PFXCERT2PEM( cFilePfx, cCert, @cError, cPass )
		If !lRet
			FWAlertWarning("Não foi possível extrair o certificado PEM", cLFTitMSG)
			cCert := ""
		EndIf
	EndIf
Return cCert

//*********************************************************************
// Função que extrai a chave privada PEM do PFX
//*********************************************************************
Static Function LfchvP( cFilePfx, cPass ,lNewCert)

	Local cKey   := cPKeyPEM
	Local cError := ""
	Local lRet
	Default lNewCert := .F.
	if lNewCert
		if File(cKey)
			fErase(cKey)
		endif
	endif

	If !File( cKey )

		lRet := PFXKEY2PEM( cFilePfx, cKey, @cError, cPass )

		If !lRet
			FWAlertWarning("Não foi possível extrair a chave privada PEM")
			cKey := ""
		EndIf

	EndIf

Return cKey

//*********************************************************************
// Função que extrai a cadeia de certificação PEM do PFX
//*********************************************************************
Static function LfcaC( cFilePfx, cPass , lNewCert)

	Local cCA    := cCaPEM
	Local cError := ""
	Local lRet
	Default lNewCert := .F.
	if lNewCert
		if File(cCA)
			fErase(cCA)
		endif
	endif

	If !File( cCA )

		lRet := PFXCA2PEM( cFilePfx, cCA, @cError, cPass )

		If !lRet
			FWAlertWarning("Não foi possível extrair a cadeia de certificação PEM")
			cCA := ""
		EndIf

	EndIf

Return cCA

static function LFCrmbo()
	cHstFCrt    += repl("#",80) + CRLF
	cHstFCrt    += 'Leef Tools ' + CRLF
	cHstFCrt    += repl("=",80) + CRLF
	cHstFCrt    += 'PFX2PEM - Arquivo PFX para 3 arquivos .PEM ' + CRLF
	cHstFCrt    += repl("=",80) + CRLF
	cHstFCrt    += 'Serão Extraidos os arquivos .PEM (Cert,Key and CA) ' + CRLF
	cHstFCrt    += repl("-",80) + CRLF
	cHstFCrt    += 'Data.....................................: ' + dtoc(date()) + CRLF
	cHstFCrt    += 'Hora.....................................: ' + Time() + CRLF
	cHstFCrt    += 'Usuário..('+cUSrLFTLS+')........................: ' + UsrRetName(RetCodUsr()) + CRLF
	cHstFCrt    += repl("#",80) + CRLF
return

static Function LFGRVTXT(cNomTxt,cTxt)
	Local _oFile:=FWFileWriter():New(cNomTxt, .T.)
	Local lCriou  := .F.
	Local lGravou := .F.
	Local lExiste := .F.
	Local lApagou := .F.
	_oFile:SetCaseSensitive(.T.)
	lExiste:=_oFile:Exists()
	if lExiste
		if !(isblind())
			if  !(MsgYesNo("Arquivo ("+cNomTxt+") já existe, Sobrepor ?", "Alerta"))
				FwFreeObj(_oFile)
				return(.F.)
			endif
		endif
		lApagou:=_oFile:Erase()
	endif
	If !(_oFile:Create())
		if !(isblind())
			FWAlertWarning("Erro ao Criar o arquivo, problema de escrita", cLFTitMSG)
		endif
	else
		lCriou := .T.
	Endif
	if lCriou
		If !(_oFile:Write(cTxt))
			if !(isblind())
				FWAlertWarning("Erro ao gravar o arquivo, problema de escrita", cLFTitMSG)
			endif
		else
			lGravou := .T.
		Endif
	endif
	if (lCriou .and. lGravou)
		_oFile:Close()
	endif
	FwFreeObj(_oFile)
Return

static Function LFZIP(cNmZip,aArqx,cPwdZip)
	Local nRet   := Nil
	local cMsgInfo := ''
	if Len(aArqx) > 0
		nret := FZip(cNmZip,aArqx,cDstnKBP,'A123456a'/*cPwdZip*/)
		if nret!=0
			cMsgInfo := "("+cNmZip+") Não foi possível criar o arquivo zip"
		else
			cMsgInfo := "("+cNmZip+")Arquivo zip criado com sucesso"
		endif
	endif
	if !(Empty(cMsgInfo))
		FWAlertWarning(cMsgInfo, cLFTitMSG)
	endif
	cHstFCrt    += cMsgInfo + CRLF
return

