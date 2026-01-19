#Include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"
#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
// ##################################################################################
// LEEF TECNOLOGIA -                                                               ##
// ------------------------------------------------------------------------------- ##
// Referencia: Envio de email usando o fonte LFDANFE.PRW função zGerDanfe()        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  () Ponto de Entrada                      ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | ALINE RIBEIRO                                     ##
// Data......: 04/12/2020                                                          ##
// Objetivo..: Envio de email rastro transportadora e danfe em anexo               ##
//                                                                                 ##
// ##################################################################################

user Function ENVEMAIL()
	Local _mailArea:=Getarea()
	Private cNota
	Private cSerie
	Private cCliente
	Private cLoja
	Private cE4Forma
	//conout('[BOL+DFE] ENVEMAIL 30 '+TIME())
	cNota 		:= SF2->F2_DOC
	cSerie 		:= SF2->F2_SERIE
	SE4->(dbSetOrder(1))
	SE4->(DbSeek(xFilial("SE4")+ SF2->F2_COND))
	if !(SE4->(eof()))
		cE4Forma := alltrim(SE4->E4_FORMA)
	endif
	SA1->(dbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+ SF2->F2_CLIENT + SF2->F2_LOJA))
	cCliente	:= SA1->A1_COD
	cLoja		:= SA1->A1_LOJA
	processa({|| U_L3Mail()}, "Lendo,Xml,Danfe e Boleto ...")
	Restarea(_mailArea)
return

User Function L3Mail()
	Local mtarea		:= getarea()
	Local cMensagem		:= ""
	local cAssunto		:= ""
	Local cTelRem 		:= "(51) 9 9304-6539"
	Local cMailRem
	Local cMailServer
	Local cMailConta
	Local cMailSenha
	Local cEmail
	Local cNomTrans
	Local cCnpjRem

	Local cLinkRastr
	Local nErro			:=0
	Local xRet
	Local oMailServer
	Local oMessage
	Local cDir 			:= "D:\TOTVS\ERP\Protheus12\Protheus_data\spool\"
	Local aAnexo  		:= {}
	Local cNomArq 		:= 'arquivo_teste.pdf'
	Local cArqLoc 		:= 'D:\TOTVS\ERP\Protheus12\Protheus_data\spool\'
	Local cArqSrv 		:= '\spool\'
	Local cMedLogo		:= "\system\danfe01.bmp"
	Local nx := 1
	Local cServer    := ALLTRIM(GETMV("MV_RELSERV"))    // smtplw.com.br:587
	Local cAccount   := ALLTRIM(GETMV("MV_RELACNT"))    // medilar-idc
	Local LFE4FORMA  := SuperGetMV("LF_E4FORMA", ,"")
	Local cFrom      := 'erp@medlive.com.br' // ALLTRIM(GETMV("MV_RELAUSR"))    // erp@medlive.com.br
	Local cPassword  := ALLTRIM(GETMV("MV_RELPSW"))     // KOzVDrMK9677
	Private _nMFix1	:= SuperGetMV("FB_MFIXNF1", ,"")
	Private _nMFix2	:= SuperGetMV("FB_MFIXNF2", ,"")
	Private _nMFix3	:= SuperGetMV("FB_MFIXNF3", ,"")
	Private _nMFix4	:= SuperGetMV("FB_MFIXNF4", ,"")
	Private _nNrMsg	:= 0
	Private _aMsg   := {}
	Private _lImpDetBol := .F.
	Default cReturn := ""
	//conout('[BOL+DFE] L3MAIL 84 '+TIME())

	IF !Empty(_nMFix1)
		_nNrMsg++
	endif
	IF !Empty(_nMFix2)
		_nNrMsg++
	endif
	IF !Empty(_nMFix3)
		_nNrMsg++
	endif
	IF !Empty(_nMFix4)
		_nNrMsg++
	endif
	for nx := 1 to _nNrMsg
		_getVec(&("_nMFix"+cValtoChar(nX)),90)
	next nx
	_nNrMsg := len(_aMsg)
	cMailServer := 'smtp.gmail.com:587'                                // Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta  := 'leefremetente@gmail.com'                                // Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailRem    := 'leefremetente@gmail.com'  // ALLTRIM(GETMV("MV_RELAUSR")) //"assis@medlive.com.br"
	cMailSenha  := '23.368.068/0001-23'                                 // Alltrim(SuperGetMv( "MV_RELPSW" ))
/*
smtplw.com.br:465
medilar-idc
erp@medlive.com.br
TLS N
SSL S
*/

	cMailServer := cServer
	cMailConta  := cAccount
	cMailRem    := cFrom
	cMailSenha  := cPassword

	cCnpjRem:= SM0->M0_CGC
	cTelRem	:= SM0->M0_TEL
/*
////******	
   oServer := tMailManager():New()
   oServer:SetUseTLS( .T. )
   xRet    := oServer:Init( "", cServer, cAccount, cPassword, 0, 587 )
	if xRet != 0
      cMsg := "Falha na inicialização do servidor SMTP : " + oServer:GetErrorString( xRet )
      alert( cMsg )
      return
	endif
   xRet := oServer:SetSMTPTimeout( 60 )
	if xRet != 0
      cMsg := "Tempo para ajuste do protocolo  " + cProtocol + " expirou em " + cValToChar( nTimeout )
      alert( cMsg )
	endif
   xRet := oServer:SMTPConnect()
	if xRet <> 0
      cMsg := "Falha ao conectar no Servidor SMTP: " + oServer:GetErrorString( xRet )
      alert( cMsg )
      return
	endif
   xRet := oServer:SmtpAuth( cUser, cPass )
	if xRet <> 0
      cMsg := "Falha ao autenticar no servidor SMTP : " + oServer:GetErrorString( xRet )
      alert( cMsg )
      oServer:SMTPDisconnect()
      return
	endif
///
*/
	//
	oMailServer	:= TMailManager():New()
	oMailServer:SetUseTLS( .T. )
	// oMailServer:SetUseSSL( .T. )
	//
	//conout("Iniciando conexão Servidor")
	//conout('[BOL+DFE] L3MAIL 157 '+TIME())
	//
	nPorta := iif(':'$cMailServer,val(right(cMailServer,3)),587)
	cMailServer:=strtran(cMailServer,":587","")
	if ":"$cMailServer // remove a porta
		cMailServer:=left( cMailServer, at (":",cMailServer)-1 )
	endif
	//
	nErro := oMailServer:Init( "", cMailServer, cMailConta, cMailSenha, 0 , 587 /*nPorta*/ ) //função init para setar os dados.
	oMailServer:SetSmtpTimeout( 60 )      //seta um tempo de time out com servidor
	nErro := oMailServer:SetSMTPTimeout( 60 )
	if nErro != 0
		//conout("[BOL+DFE] Tempo para ajuste do protocolo  " + cProtocol + " expirou em " + cValToChar( nTimeout ))
	endif
	nErro := oMailServer:smtpconnect()
	if nErro != 0
		//conout("[BOL+DFE] Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( nErro ))
		return
	endif
	nErro := oMailServer:SmtpAuth( cMailConta, cMailsenha )
	if nErro <> 0
		//conout("[BOL+DFE] Could not authenticate on SMTP server: " + oMailServer:GetErrorString( nErro ))
		oMailServer:SMTPDisconnect()
		return
	endif
	oMessage:=TMailMessage():New()  //Apos a conexão, cria o objeto da mensagem
	oMessage:Clear()
	cEmail 		:= SA1->A1_EMAIL + SuperGetMv("LF_OPTMNF",.F.,"carlos.galimberti@leef.com.br")
	cLinkRastr	:= '' // SF2->A4_LNKRST
	cNomTrans	:= ''  // SF2->A4_NOME
	cArquivo 	:= "DANFE_"+alltrim(cNota) + "_" +FWTimeStamp(1)
	//conout("[BOL+DFE] cArquivo saindo com "+ cArquivo + ' ## fonte envimail.prw' )
	//Chama função que gera pdf da danfe com os parametros definidos
	U_zGerDanfe(cNota, cSerie, cDir,@cArquivo)
	aAnexo  	:= {}
	cNomArq 	:=cArquivo+'.pdf'
	cArqLoc 	:= '\spool\' + cNomArq
	cArqSrv 	:= '\spool\'
	//Obs: Soh sao enviados arquivos que estao no servidor
	//Monte seu arquivo, ou busque algum ja existente na pasta local e envie o arquivo para o servidor:
	//Neste caso foi copiado o arquivo gravado na pasta c:\temp para a pasta no servidor.
	//cpyT2S(cArqLoc,cArqSrv,.T.)
	aAdd(aAnexo,{cArqSrv+cNomArq})
	// Apague o arquivo do servidor para nao ficar muita sujeira no servidor:
	fErase(cArqLoc)
	cNomArq 	:=cArquivo+'.xml'
	cArqLoc 	:= '\spool\' + cNomArq
	cArqSrv 	:= '\spool\'
	//Obs: Soh sao enviados arquivos que estao no servidor
	//Monte seu arquivo, ou busque algum ja existente na pasta local e envie o arquivo para o servidor:
	//Neste caso foi copiado o arquivo gravado na pasta c:\temp para a pasta no servidor.
	//cpyT2S(cArqLoc,cArqSrv,.T.)
	aAdd(aAnexo,{cArqSrv+cNomArq})
	//Apague o arquivo do servidor para nao ficar muita sujeira no servidor:
	fErase(cArqLoc)
	// Fazer a geração do Boleto.
	if (cE4Forma $ LFE4FORMA)
		SE1->(Dbsetorder(1))
		SE1->(DBseek(xFilial("SE1")+cSerie+cNota))
		if !(SE1->(Eof()))
			_wArea:=getarea()
			cArquivo    := IniciaBol(cNota, cSerie, cCliente, cLoja)
			RestArea(_wArea)
			cNomArq 	:=cArquivo+'.pdf'
			cArqLoc 	:= 'D:\TOTVS\ERP\Protheus12\Protheus_data\spool\' + cNomArq
			cArqSrv 	:= '\spool\'
			//cpyT2S(cArqLoc,cArqSrv,.T.)
			aAdd(aAnexo,{cArqSrv+cNomArq})
		endif
	endif

	//Apague o arquivo do servidor para nao ficar muita sujeira no servidor:
	// fErase(cArqLoc)
    //conout('[BOL+DFE] L3MAIL 230 '+TIME())
	cAssunto:= ("Nota Fiscal Eletronica " + cNota )
	oMessage:Clear()
	oMessage:cFrom           := cMailRem
	oMessage:cTo             := cEmail
	oMessage:cCc             := ""
	oMessage:cBcc            := ""
	oMessage:cSubject        := cAssunto
	oMessage:MsgBodyType( "text/html" )
	cMensagem:= ""
	cMensagem += ' <head>'
	cMensagem += ' <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cMensagem += ' <meta charset="utf-8">'
	cMensagem += ' </head>'
	cMensagem += ' <html>'
	cMensagem += ' <body>'
	cMensagem += ' <section>'
	cMensagem += ' <font face="arial" size="2" color="#356589">'
	cMensagem += '      <p>Prezados, </p>'
	cMensagem += '      <p>Seu pedido já foi faturado.</p>'
	cMensagem += '      <p> Seguem : </p></font></section>'
	cMensagem += '      <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#415159" width="400" id="AutoNumber10">'
	cMensagem += '        <tr>'
	cMensagem += '          <td width="120"><center><font face="Arial" size="2" color="#356589"><b>CNPJ REMETENTE</b></font></center></td>'
	cMensagem += '          <td width="120"><center><font face="Arial" size="2" color="#356589"><b>'+ Transform(cCnpjRem, "@R 99.999.999/9999-99")+'</b></font></center></td>'
	cMensagem += '        </tr>'
	cMensagem += '        <tr>'
	cMensagem += '           <td width="120"><center><font face="Arial" size="2" color="#356589"><b>NOTA FISCAL</b></font></center></td>'
	cMensagem += '           <td width="120"><center><font face="Arial" size="2" color="#356589"><b>' + cNota + '</b></font></center></td>'
	cMensagem += '        </tr>'
	cMensagem += '       </table>'
	cMensagem += '      <section>'
	cMensagem += '      <font face="arial" size="2" color="#356589">'
	cMensagem += '      <p>Ficamos a disposição.</p>'
	cMensagem += '      <p>Atenciosamente,</p>'
	cMensagem += '      <p>'+sm0->m0_nomecom+'</p>'
	cMensagem += '      <p>Tel.: +55 (51) 3718-7600</p>'
	cMensagem += '      </section>'
	cMensagem += '      <p><a href="http://medlive.com.br/"><font color="#43648B">medlive.com.br</font></a> / <a href="mailto:erp@medlive.com.br?subject=Hello%20again"><font color="#43648B">erp@medlive.com.br</font></a><p/>'
	cMensagem += '		<p><a href="http://medlive.com.br/"><img src="danfe01.bmp" alt="imgHd"></a></p>'
	cMensagem += ' </font>'
	cMensagem += ' </body>'
	cMensagem += ' </html>'
	For nx:=1 to len(aAnexo)
		if File(aAnexo[nx][1])
			xRet := oMessage:AttachFile( aAnexo[nx][1] )
			if xRet < 0
				//conout("[BOL+DFE] Arquivo não foi anexado o pdf ")
			endif
		endif
	Next nx
	oMessage:AttachFile(cMedLogo)
	oMessage:cBody := cMensagem // Atribui corpo da mensagem
	nErro := oMessage:Send( oMailServer ) //Envia o e-mail
	// Posiciona O RECNO da query na tabela para udpate.
	If( nErro !=  0 )
		//conout("[BOL+DFE] Não enviou o e-mail." )   // + oMailServer:GetErrorString( str(nErro) ) + " Linha 296" )
	else
		//			    xnrec:=SF2->SF2RECNO
		//			    DbSelectArea("SF2")
		//				DBGoto( xnrec)
		//				if !(eof())
		//					if RecLock("SF2",.F.) //.T. se conseguiu lockar o registro, .F. se deu erro
		//						SF2->F2_OK := "ENV_"   // Se .T.grava valor ao campo(ENV_)
		//						MsunLock() //Confirma e finaliza a operação
		//					endif
		//				endif
	EndIf
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		//conout( "[BOL+DFE] Não desconectou.", oMailServer:GetErrorString( nErro ) )
	EndIf
	//conout("[BOL+DFE] Fim do programa ********************************************")
	RestArea(mtarea)
Return

Static Function IniciaBol(cNota, cSerie, cCliente, cLoja)
	Local oDuplic := Nil
	//conout('[BOL+DFE] INICIABOL 308 '+TIME())
	cArquivo := "BOLETO_"+alltrim(cNota) + "_" +FWTimeStamp(1)
	oDuplic:=FWMSPrinter():New(cArquivo, IMP_PDF, .F., , .T.)
	oDuplic:nDevice := IMP_PDF //IMP_SPOOL
	oDuplic:cPathPDF := "C:\temp\"
	oDuplic:SetResolution(72)
	oDuplic:SetPortrait()
	oDuplic:SetPaperSize(DMPAPER_A4)
	oDuplic:SetMargin(10,10,10,10)
	oDuplic:lServer  := .F.
	oDuplic:lViewPDF := .F.
	PixelX  := oDuplic:nLogPixelX()
	PixelY  := oDuplic:nLogPixelY()
	nMM     := 0
// 	processa({|| FBBOL001(oDuplic)}, "Buscando Dados...")
	u_FBBOLTRS(oDuplic, cSerie, cNota, cCliente, cLoja)
	oDuplic:Print()
	FreeObj(oDuplic)
	oDuplic := Nil
return(cArquivo)

Static Function _getVec(_cObs, _nTam)

	//Local _aMsg := {}
	Local _i    := 0

	_cObs := StrTran(_cObs, " ", ";")
	Do While At(";;", _cObs) != 0
		_cObs := StrTran(_cObs, ";;", ";")
	EndDo

	_aObs := {}
	Do While Len(_cObs) > 0
		If At(";", _cObs) != 0
			AADD(_aObs, SubStr(_cObs, 1, At(";", _cObs) -1))
			_cObs := Stuff(_cObs, 1, At(";", _cObs), "")
		Else
			AADD(_aObs, AllTrim(_cObs))
			_cObs := ""
		EndIf
	EndDo

	_cObs := ""
	For _i := 1 To Len(_aObs)
		If Len(_cObs + cValToChar(_aObs[_i])) > _nTam
			AADD(_aMsg, Padr(_cObs,_nTam))
			_cObs := _aObs[_i] + " "
		Else
			_cObs := _cObs + _aObs[_i] + " "
		EndIf
	Next _i

	If AllTrim(_cObs) != ""
		AADD(_aMsg, Padr(_cObs,_nTam))
	EndIf

Return //_aMsg
