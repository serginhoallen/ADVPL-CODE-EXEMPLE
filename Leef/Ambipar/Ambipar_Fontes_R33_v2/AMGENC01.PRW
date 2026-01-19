#INCLUDE "TOTVS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "FILEIO.CH"


Static cCRLF	:= CRLF


User Function AMGENC01()
Return(Nil)

/*/{Protheus.doc} AMGENC01
Classe generica. Funções para usos diversos..

@type		class
@author		Eurai Rapelli
@since 		2020.03.04

/*/
Class AMGENC01

	Data cRootLog
	Data cDataLog
	Data cError

	Method New() Constructor

	Method AcaLog( cArquivo, cTexto )

	Method ConoutLog( cRotina, cLog, cEmpLog, cFilLog ) 
	
	Method SendMail( cPara, cAssunto, cTextoEnv, aUrlAnexo )
	Method SendMailWF( cUsrMail, cTitulo, cMensagem, cFileName, lFunctions )
	Method SendMailWM( cUsrMail, cTitulo, cMensagem, cFileName )
	Method ShowLogUA( cLog )
	

EndClass

/*/{Protheus.doc} New
Metodo New

@type		method
@author		Eurai Rapelli
@since 		2020.03.04
/*/
Method New() Class AMGENC01


::cRootLog	:= '\LOG_FONTE\'
::cDataLog	:= Dtos(Date())
::cError	:= ''

Return( Self )





/*/{Protheus.doc} AcaLog
Log

@author		Eurai Rapelli
@since 		2020.09.17

@example	oAMGENC01 := AMGENC01():New(); oAMGENC01:AcaLog( cArquivo, cTexto )
/*/
Method AcaLog( cArquivo, cTexto ) Class AMGENC01
Local nHdl 		:= 0

If !File(cArquivo)
	nHdl := FCreate(cArquivo)
Else
	nHdl := FOpen(cArquivo, FO_READWRITE)
Endif
FSeek(nHdl,0,FS_END)
cTexto += cCRLF
FWrite(nHdl, cTexto, Len(cTexto))
FClose(nHdl)

Return( Nil )



/*/{Protheus.doc} ConoutLog
Log de Pasta.

@type		method	
@author		Eurai Rapelli
@since 		2020.09.17

@example	oAMGENC01 := AMGENC01():New(); oAMGENC01:ConoutLog( cRotina, cLog, cEmpLog, cFilLog )
/*/
Method ConoutLog( cRotina, cLog, cEmpLog, cFilLog ) Class AMGENC01
Local cDirLog	:= ''
Local cTexto	:= ''

Default cRotina	:= FunName()
Default cLog	:= ''
Default cEmpLog	:= 'EMP-JOB'
Default cFilLog	:= 'FIL-JOB'


If Type('cEmpAnt') <> 'U'
	cEmpLog := cEmpAnt
Endif
If Type('cFilAnt') <> 'U'
	cFilLog := cFilAnt
Endif
If Type('cUserName') == 'U'
	cUserName := 'USR-JOB'
Endif

cDirLog	:= ::cRootLog + cRotina
FWMakeDir( cDirLog )

//If Select('SM0') > 0
cTexto	:= 'Empresa: ' + cValtoChar(cEmpLog) + cValtoChar(cFilLog) + ' - '
//Endif
cTexto	+= 'Hora: ' + Time() + ' - '
cTexto	+= cUserName + ' - '
cTexto	+= 'Linha: ' + cValtoChar(ProcLine(1)) + ' - '
cTexto	+= cLog

::AcaLog( cDirLog + '\' + ::cDataLog + '.LOG', cTexto )


Return( Nil )




/*/{Protheus.doc} SendMail
Envia email

@author		Eurai Rapelli
@since 		2018.03.22

@param		cPara				, Caracter		, Destinatario do e-mail
@param		cAssunto			, Caracter		, Assunto do e-mail
@param		cTextoEnv			, Caracter		, Texto, corpo do e-mail
@param		aUrlAnexo			, Array			, Envia as url de anexo

@return		True or False		, Boolean		, Email foi enviado?

@obs		oAMGENC01 := AMGENC01():New(); oAMGENC01:SendMail( cPara, cAssunto, cTextoEnv, aUrlAnexo )
@obs		oAMGENC01 := AMGENC01():New(); oAMGENC01:SendMail( 'eurairapelli@gmail.com', 'TESTE', 'TESTE' )
/*/
Method SendMail( cPara, cAssunto, cTextoEnv, aUrlAnexo ) CLASS AMGENC01
Local oServer	:= Nil
Local oMessage	:= Nil
Local cTexto	:= ''

Local nSMTPTime	:= 60 //GetMV("MV_RELTIME")	//Timeout no Envio de E-Mail;
Local cSvrAddr	:= ""					//Endereco do servidor POP3/IMAP
Local nSrvPort	:= 0					//Porta do servidor POP/IMAP
Local cSMTPAddr	:= GetMV("MV_RELSERV")	//Nome do Servidor de Envio de E-Mail utilizado nos relatorios;
Local nSMTPPort	:= 25					//Porta do servidor SMTP
Local cUser		:= GetMV("MV_RELACNT")	//Conta a ser utilizada no envio de E-Mail para os relatorios;
Local cUserFrom	:= GetMV("MV_RELFROM")	//E-Mail utilizado no campo FROM no envio de relatorios por E-Mail;
Local cPass		:= GetMV("MV_RELPSW")	//Senha da Conta de E-Mail para envio de relatorios;
Local cUserAuten:= GetMV("MV_RELAUSR")	//Usuario para Autenticacao no Servidor de E-Mail;
Local cPassAut	:= GetMV("MV_RELAPSW")	//Senha de Autenticação da Conta de E-Mail para envio de relatorios;
Local cMailAud	:= GetMv("MV_MAILADT")	//Conta oculta de auditoria utilizada no envio de E-Mail para os relatorios;
Local lUseSSL	:= GetMv("MV_RELSSL")	//Define se o envio e recebimento de E-Mail na rotina SPED utilizara conexao segura (SSL);
Local lUseTLS	:= GetMv("MV_RELTLS")	//Informe se o servidor de SMTP possui conexao do tipo segura (SSL/TLS);
Local lAutentica:= GetMv("MV_RELAUTH")	//Servidor de E-Mail necessita de Autenticacao? Determina se o Servidor necessita de Autenticacao;

Local cUsuario	:= cUser

Local nErr		:= 0
Local nI		:= 1							// For dos anexos
Local nPos		:= 0

Local lRet		:= .T.

Local cDrive	:= ''
Local cDir		:= ''
Local cNome		:= ''
Local cExt		:= ''

Default aUrlAnexo	:= {}//Se nao passar nenhum anexo, assume array vazio



::cError := '' 

/*-----------+-----------------------------------------------------------------------------+----------------------+----------------------+
| PARAMETRO  | DESCRICAO                                                                   | EXEMPLO E-MAIL TOTVS | EXEMPLO E-MAIL GMAIL |
+------------+-----------------------------------------------------------------------------+----------------------+----------------------+
| MV_MAILADT |Conta oculta de auditoria utilizada no envio de E-Mail para os relatorios; ..|email@dominio.com.br  |email@dominio.com.br  |
| MV_RELACNT |Conta a ser utilizada no envio de E-Mail para os relatorios; ................|usuario               |usuario@gmail.com     |
| MV_RELPSW  |Senha da Conta de E-Mail para envio de relatorios; ..........................|*** senha ***         |*** senha ***         |
| MV_RELAUTH |Servidor de E-Mail necessita de Autenticacao? Determina se o Servidor........|.T.                   |.T.                   |
|            |necessita de Autenticacao; ..................................................|                      |                      |
| MV_RELAUSR |Usuario para Autenticacao no Servidor de E-Mail; ............................|usuario               |usuario@gmail.com     |
| MV_RELAPSW |Senha para Autenticacao no Servidor de E-Mail; ..............................|*** senha ***         |*** senha ***         |
| MV_RELFROM |E-Mail utilizado no campo FROM no envio de relatorios por E-Mail; ...........|usuario@totvs.com.br  |usuario@gmail.com     |
| MV_RELSERV |Nome do Servidor de Envio de E-Mail utilizado nos relatorios; ...............|mail.totvs.com.br:587 |smtp.gmail.com:465    |
| MV_RELSSL  |Define se o envio e recebimento de E-Mail na rotina SPED utilizara conexao...|.F.                   |.T.                   |
|            |segura (SSL); ...............................................................|                      |                      |
| MV_RELTIME |Timeout no Envio de E-Mail; .................................................|120                   |120                   |
| MV_RELTLS  |Informe se o servidor de SMTP possui conexao do tipo segura (SSL/TLS); ......|.T.                   |.F.                   |
+------------+-----------------------------------------------------------------------------+----------------------+---------------------*/
/*
==> MV_RELAPSW

MV_RELACNT == wf@universoadvpl.com
MV_RELAUSR == wf@universoadvpl.com
MV_RELFROM == wf@universoadvpl.com
MV_RELAUTH == .T.
MV_RELPSW == 'SENHA'
MV_RELAPSW == 'SENHA' DE AUTENTICACAO
MV_RELSERV == mail.universoadvpl.com:587
MV_RELSSL == .F.
MV_RELTLS == .T.
*/


Begin Sequence


If Empty(cSMTPAddr) .OR. Empty(cUser) .OR. Empty(cUserAuten) .OR. Empty(cUserFrom) .OR. Empty(cPass)
	::cError	:= "Verifique os parametros: "
	::cError	+= cCRLF + "MV_RELSERV, MV_RELACNT, MV_RELAUSR, MV_RELFROM ou MV_RELPSW!!!"
	::cError	+= cCRLF + "MV_RELACNT == usuario@gmail.com"
	::cError	+= cCRLF + "MV_RELFROM == usuario@gmail.com"
	::cError	+= cCRLF + "MV_RELAUTH == .T."
	::cError	+= cCRLF + "MV_RELAUSR == usuario@gmail.com"
	::cError	+= cCRLF + "MV_RELPSW == 'SENHA'"
	::cError	+= cCRLF + "MV_RELAPSW == 'SENHA AUTENTICACAO'"
	::cError	+= cCRLF + "MV_RELSERV == smtp.gmail.com:465"
	::cError	+= cCRLF + "MV_RELSSL == .T."
	::cError	+= cCRLF + "MV_RELTLS == .F."
	MsgAlert( ::cError, "AMGENC01/SendMail" )
	lRet := .F.; Break
Endif	

If Empty(cPara)
	::cError	:= "Parametro 'Para' tem preenchimento obrigatorio!!!"
	MsgAlert( ::cError, "AMGENC01/SendMail" )
	lRet := .F.; Break
Endif


//CASO O ENDERECO DO SERVER TENHA A PORTA INFORMADA, SEPARA OS CAMPOS
If At(":",cSMTPAddr) > 0
	nSMTPPort := Val(Substr(cSMTPAddr,At(":",cSMTPAddr)+1,Len(cSMTPAddr)))
	cSMTPAddr := Substr(cSMTPAddr,0,At(":",cSMTPAddr)-1)
EndIf

// Instancia um novo TMailManager
oServer := tMailManager():New()

// Usa SSL na conexao Gmail
If lUseSSL
	oServer:setUseSSL( lUseSSL )
Endif
If lUseTLS
	oServer:setUseTLS( lUseTLS )
Endif

// Inicializa
nErr := oServer:Init(cSvrAddr, cSMTPAddr, cUser, cPass, , nSMTPPort)

If nErr <> 0
	::cError	:= "[Init]Falha ao conectar" + Str(nErr,6) + oServer:GetErrorString(nErr)
	MsgAlert( ::cError, "AMGENC01/SendMail" )
	lRet := .F.; Break
Endif

//DEFINE O TEMPO DE ESPERA PARA UMA CONEXAO ESTABELECIDA COM O SERVIDOR DE E-MAIL SMTP (SIMPLE MAIL TRANSFER PROTOCOL)
If nSMTPTime <= 0

	//Conout("[TIMEOUT] DISABLE")

Else

	//Conout("[TIMEOUT] ENABLE()")
	nErr := oServer:SetSmtpTimeOut(nSMTPTime)

	If nErr != 0
		::cError	:= "[SetSmtpTimeOut]Falha ao setar " + Str(nErr,6) + oServer:GetErrorString(nErr)
		MsgAlert( ::cError, "AMGENC01/SendMail" )
		oServer:SMTPDisconnect()
		lRet := .F.; Break
	Endif
	
Endif

// Conecta ao servidor
nErr := oServer:smtpConnect()
If nErr <> 0
	
	nPos := At("@",cUsuario)
	
	If nPos > 0
		
		cUsuario := Substr(cUsuario,1,nPos - 1)
		
		cPass := oServer:Init("",cSMTPAddr,cUsuario,cPass,,nSMTPPort)
		
		If nErr <> 0
			::cError	:= "[Init]Falha ao conectar: " + Str(nErr,6) + oServer:GetErrorString(nErr)
			MsgAlert( ::cError, "AMGENC01/SendMail" )
			lRet := .F.; Break
		Endif

	Else
		
		cUsuario := cUser
		
		nErr := oServer:Init("",cSMTPAddr,cUsuario,cPass,,nSMTPPort)
		
		If nErr <> 0
			::cError	:= "[Init]Falha ao conectar: " + Str(nErr,6) + oServer:GetErrorString(nErr)
			MsgAlert( ::cError, "AMGENC01/SendMail" )
			lRet := .F.; Break
		Endif
		
	Endif

	nErr := oServer:SMTPConnect()
	
	If nErr <> 0
		::cError	:= "[SMTPConnect]Falha ao conectar: " + Str(nErr,6) + oServer:GetErrorString(nErr)
		MsgAlert( ::cError, "AMGENC01/SendMail" )
		oServer:smtpDisconnect()
		lRet := .F.; Break
	Endif
	
Endif

// Realiza autenticacao no servidor
If lAutentica
	
	nErr := oServer:smtpAuth(cUserAuten, cPassAut)
	
	If nErr <> 0
		::cError	:= "[smtpAuth]Falha ao autenticar: " + Str(nErr,6) + oServer:GetErrorString(nErr)
		MsgAlert( ::cError, "AMGENC01/SendMail" )
		oServer:smtpDisconnect()
		lRet := .F.; Break
	Endif
	
Endif
	
// Cria uma nova mensagem (TMailMessage)
oMessage := tMailMessage():new()
oMessage:clear()
oMessage:cFrom    := cUserFrom
oMessage:cTo      := cPara
oMessage:cCC      := ""
oMessage:cBCC     := ""
//oMessage:cBCC     := cMailAud
oMessage:cSubject := cAssunto
oMessage:cBody    := StrTran( cTextoEnv, cCRLF, '<BR>' )

For nI:=1 to Len( aUrlAnexo )
    
	If File( aUrlAnexo[nI] )//Adiciona um attach
		If oMessage:AttachFile( aUrlAnexo[nI] ) < 0
			::cError	:= "[AttachFile]Erro ao atachar o arquivo: " + Str(nErr,6) + oServer:GetErrorString(nErr)
			MsgAlert( ::cError, "AMGENC01/SendMail" )
			Loop
		Else
			SplitPath( aUrlAnexo[nI], @cDrive, @cDir, @cNome, @cExt )
			oMessage:AddAtthTag( 'Content-Disposition: attachment; filename=' + cNome + cExt )//adiciona uma tag informando que é um attach e o nome do arq
		Endif
	Endif 

Next nI

// Envia a mensagem
nErr := oMessage:send(oServer)
If nErr <> 0
	::cError	:= "[send]Falha ao enviar: " + Str(nErr,6) + oServer:GetErrorString(nErr)
	MsgAlert( ::cError, "AMGENC01/SendMail" )
	oServer:smtpDisconnect()
	lRet := .F.; Break
Endif

// Disconecta do Servidor
oServer:SmtpDisconnect()

End Sequence

Return( lRet )




/*/{Protheus.doc} SendMailWF
Envia e-mail

@type		method	
@author		Eurai Rapelli
@since 		2020.03.04

@example	oAMGENC01 := AMGENC01():New(); oAMGENC01:SendMailWF( cUsrMail, cTitulo, cMensagem, cFileName, lFunctions )
/*/
Method SendMailWF( cUsrMail, cTitulo, cMensagem, cFileName, lFunctions ) Class AMGENC01
Local oProcess	:= Nil
Local oHtml		:= Nil

Local cEndHtml	:= "\workflow\html\wfmessage.htm"
Local cFuncs	:= ''
Local nI		:= 01

Default cTitulo		:= 'Envio'
Default cMensagem	:= ''
Default cFileName	:= ''
Default lFunctions	:= .F.

If !File( cEndHtml )
	MsgInfo( 'Não existe o arquivo: ' + cEndHtml, 'Workflow não será enviado' )
	Return( Nil )
Endif
//cUsrMail := 'eurai.rapelli@b2finance.com'

oProcess := TWFProcess():New( "MAILWF", "Envio Mensagem" )

oProcess:NewTask( "MAILWF", cEndHtml )
oHtml    := oProcess:oHTML


cTitulo	:= StrTran(cTitulo,"ã","a")
cTitulo	:= StrTran(cTitulo,"ç","c")
cTitulo	:= StrTran(cTitulo,"é","e")

cMensagem := StrTran( cMensagem, cCRLF, '<BR>' )
// cMensagem := StrTran( cMensagem, Chr(32), '&nbsp;' )
cMensagem := StrTran( cMensagem, Chr(9), '&nbsp;&nbsp;&nbsp;' )

oProcess:cSubject := cTitulo
oProcess:cTo      := cUsrMail
If cFileName <> ''
	oProcess:AttachFile( cFileName )
Endif

If lFunctions
    For nI := 01 to 06
        cFuncs += 'Funcao: ' + Upper(AllTrim(ProcName(nI))) + ' Linha: ' + cValtoChar(ProcLine(nI)) + '<BR>'
    Next nI
Endif

oHtml:ValByName( "TITULO"	, cTitulo )
oHtml:ValByName( "AMBIENTE"	, GetEnvServer() )
// oHtml:ValByName( "EMPRESA"	, cEmpAnt + ' - ' + FWEmpName(cEmpAnt) )
oHtml:ValByName( "EMPRESA"	, cEmpAnt + ' - ' + FWFilialName(,,2) )
oHtml:ValByName( "DATA"		, Dtoc(MsDate()) + ' - ' + Time() )						
oHtml:ValByName( "MENSAGEM"	, cFuncs + '<BR>' + cMensagem )

 
 
oProcess:Start()
oProcess:Finish()



Return( Nil )




/*/{Protheus.doc} SendMailWM
Envia e-mail

@type		method	
@author		Eurai Rapelli
@since 		2020.02.22

@example	oAMGENC01 := AMGENC01():New(); oAMGENC01:SendMailWM( cUsrMail, cTitulo, cMensagem, lFunctions )
/*/
Method SendMailWM( cUsrMail, cTitulo, cMensagem, cFileName, lFunctions ) Class AMGENC01
Local cEndHtml	:= "\workflow\html\wfmessage.htm"
Local cFuncs	:= ''

Local cHtml		:= ''
Local nI		:= 01
Local aFileSend	:= {}

Default cTitulo		:= 'Envio'
Default cMensagem	:= ''
Default cFileName	:= ''




If !File( cEndHtml )
	MsgInfo( 'Não existe o arquivo: ' + cEndHtml, 'Workflow não será enviado' )
	Return( Nil )
Endif


If lFunctions
    For nI := 01 to 06
        cFuncs += 'Funcao: ' + Upper(AllTrim(ProcName(nI))) + ' Linha: ' + cValtoChar(ProcLine(nI)) + '<BR>'
    Next nI
Endif


cTitulo		:= StrTran(cTitulo,"ã","a")
cTitulo		:= StrTran(cTitulo,"ç","c")
cTitulo		:= StrTran(cTitulo,"é","e")



cMensagem 	:= StrTran( cMensagem, cCRLF, '' )




cHtml 		:= StrTran( AllTrim(MemoRead(cEndHtml)), cCRLF, '' )
cHtml	 	:= StrTran( cHtml, '!TITULO!', cTitulo )
cHtml	 	:= StrTran( cHtml, '!AMBIENTE!', GetEnvServer() )
cHtml	 	:= StrTran( cHtml, '!EMPRESA!', cFilAnt + ' - ' + FWFilialName(,,2) )
cHtml	 	:= StrTran( cHtml, '!DATA!', Dtoc(MsDate()) + ' - ' + Time() )
cHtml	 	:= StrTran( cHtml, '!MENSAGEM!', cMensagem )
If cFileName <> ''
	aAdd( aFileSend, cFileName )
Endif

::SendMail( AllTrim(cUsrMail), cTitulo, cFuncs + cHtml, aFileSend )



Return( Nil )




/*/{Protheus.doc} Method -> ShowLogUA
Mostra Log

@author		Eurai Rapelli
@since 		2021.08.16

@example	oAMGENC01 := AMGENC01():New(); oAMGENC01:ShowLogUA( 'TESTE' )
/*/
Method ShowLogUA( cLog ) Class AMGENC01
Local oDlg		:= Nil

Local oBar01  	:= Nil
Local oBtnBmp01	:= Nil	//Botão FINAL

Local oPnlItens	:= Nil

Local oMemo01	:= Nil


Local oFont07a	:= TFont():New("Mono AS",07,14,,.F.,,,,.T.,.F.)


AutoGrLog( 'HELP: ' + cCRLF + cLog )
lMsErroAuto := .T.

oDlg		:= MSDialog():New( 000,000,600,800,"LOG",,,.F.,,,,,,.T.,,,.T. )
oDlg:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )

oPnlItens			:= TPanel():NEW( 000, 000, "", oDlg, , .T., , CLR_BLUE, , 000, 000, .T., .T.)
oPnlItens:Align	:= CONTROL_ALIGN_ALLCLIENT

oMemo01			:= tMultiget():New(030,005,{|u|if(Pcount()>0,cLog:=UPPER(u),cLog)},oPnlItens,190,120,,,,,,.T.)
oMemo01:Align	:= CONTROL_ALIGN_ALLCLIENT
oMemo01:oFont	:= oFont07a
oMemo01:lReadOnly	:= .T.

oBar01		:= TBar():New( oDlg,25,35,.T.,,,'fw_degrade_menu',.T. )
oBtnBmp01 	:= TBtnBmp2():New( 000, 000, 035, 070, 'FINAL' ,,,,			{|| oDlg:End() }, oBar01,'FINAL',,.F.,.F. )

oDlg:Activate(,,,.T.) 

Return( Nil )

