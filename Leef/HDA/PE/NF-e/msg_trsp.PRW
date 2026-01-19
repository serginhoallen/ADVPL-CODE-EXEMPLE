#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#include 'parmtype.ch'
#include "tbiconn.ch"

/*/{Protheus.doc} msg_trsp
Envio de email do link da transportadora por JOB
Quanto exitir chave de retorno do sefaz enviar msg para clientes... anexo danfe e xml.
@type function
@version  
@author Marcio Furtado
@since 30/06/2021 -
@param cEmp, character, Numero da Empresa
@param cFil, character, Filial da Empresa
@return return_type, return_description
/*/
User Function msg_trsp(cEmp,cFil)
	Local mtarea		:= getarea()
	Local lMailAuth
	Local cMensagem		:= ""
	local cAssunto		:= ""
	Local cTelRem 		:= "(54) 3298 2100 Ramal 2102"
	Local cMailRem
	Local xNx
	Local cMailServer
	Local cMailConta
	Local cMailSenha
	Local cEmail
	Local cNomTrans
	Local cCnpjRem
	Local cNota
	Local cSerie
	Local cLinkRastr
	Local nErro			:=0
	Local nRegQry 		:=0
	Local xRet
	Local oMailServer
	Local oMessage
	Local cArqSrv 		:= '\spool\'
	Local cHdaLogo		:= "\workflow\htm\hdaLogo.jpg"
	Default cCFOPs 		:=  ""
	Default cEmp   		:=  "01"
	Default cFil   		:=  "0102"
	//varinfo("cEmp",cEmp)		
	PREPARE ENVIRONMENT EMPRESA cEmp[1] FILIAL cEmp[2] TABLES 'SF2,SA1,SA2,SD2,SF3,SF4,SB1,SF1,SD1,SM0'  MODULO 'FAT'


	cCFOPs 		:= Alltrim(SuperGetMV( "HD_CFOP" )) // CRIAR PARAMETRO
	if empty(cCFOPs) 
		cCFOPs := '5101,5401,5405,5922,5116,5118,5923,5949,5916,6101,6107,6102,6108,6922,6116,6118,6923,6949,6916,6401'
	endif

	cMailServer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:= SuperGetMv( "MV_RELAUTH",,.T. )
	cMailRem	:= GetMv( "HD_REMET" )//  "carlos.galimberti@gmail.com"
	oMailServer	:= TMailManager():New()
	//oMailServer	:SetUseTLS( .F. )
	//oMailServer	:SetUseSSL( .F. )

	conout("Iniciando conexão Servidor")
	if ":"$cMailServer // remove a porta
		cMailServer:=left( cMailServer, at (":",cMailServer)-1 )
	endif
	nErro := oMailServer:Init( "", cMailServer, cMailConta, cMailSenha,  , 25 ) //587 função init para setar os dados.
	oMailServer:SetSmtpTimeout( 120 )      //seta um tempo de time out com servidor
	nErro := oMailServer:smtpconnect()
	conout("Conectado ao servidor email")
	if nErro != 0
		xMsg:="Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		return
	endif
	/*nErro := oMailServer:SetSMTPTimeout( 120 )
	if nErro != 0
		xMsg:="Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
		conout(xMsg)
	endif
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		xMsg:="Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		return
	endif*/
		
	if lMailAuth  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
		xRet := oMailServer:SmtpAuth( cMailConta,cMailsenha )
		if xRet <> 0
			xMsg:="Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet )
			oMailServer:SMTPDisconnect()
			conout(xMsg)
			return
		endif
	Endif

	cAliasSF2 := GetNextAlias()

	cQuery := "SELECT DISTINCT SF2.R_E_C_N_O_ AS SF2RECNO,SF2.F2_DOC,SF2.F2_OK03,F2_SERIE,SF2.F2_EMISSAO,SF2.F2_CHVNFE,SF2.F2_TRANSP,SA4.A4_NOME,SA4.A4_COD, SA4.A4_LNKRST,SA1.A1_EMAIL"
	cQuery += " FROM " +RetSqlName("SF2") +" SF2 "

	cQuery += " INNER JOIN " + RetSqlName( "SD2" ) + " SD2 "
	cQuery += " ON SD2.D2_FILIAL = '" + xFilial("SD2")+"'"

	cQuery += " AND SD2.D2_DOC = SF2.F2_DOC "
	cQuery += " AND SD2.D2_SERIE = SF2.F2_SERIE "
	cQuery += " AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
	cQuery += " AND SD2.D2_LOJA = SF2.F2_LOJA "
	cQuery += " AND SD2.D_E_L_E_T_ = ' ' "

	cQuery += " INNER JOIN " + RetSqlName( "SA4" ) + " SA4 "
	cQuery += " ON SA4.A4_FILIAL = '" + xFilial("SA4")+"'"
	cQuery += " AND SA4.A4_COD = SF2.F2_TRANSP"
	cQuery += " AND SA4.D_E_L_E_T_ = ' ' "

	cQuery += " INNER JOIN " + RetSqlName( "SA1" ) + " SA1 ON SA1.A1_FILIAL = '" + xFilial("SA1")+"'"
	cQuery += " AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA  AND SA1.D_E_L_E_T_ = ' ' "
	
	cQuery += " WHERE SF2.F2_FILIAL='" +  xFilial("SF2") + "' "
	cQuery += " AND SD2.D2_CF IN " + FormatIn(cCFOPs,",")
	cQuery += " AND SF2.F2_OK03 =''" 
	cQuery += " AND SF2.F2_CHVNFE <>'' "
	cQuery += " AND SF2.F2_TRANSP <>'' "
	cQuery += " AND SA4.A4_NOME <>'' "
	cQuery += " AND SA4.A4_LNKRST <>'' "
	cQuery += " AND SF2.D_E_L_E_T_ = '' "

	cQuery := ChangeQuery( cQuery )

	DbSelectArea( "SM0" )
	cCnpjRem:= SM0->M0_CGC
	cTelRem	:= SM0->M0_TEL
	memowrit('\SPOOL\Qry_msg_trsp_'+FWTimeStamp(1)+'.TXT',cQuery)

	DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasSF2, .F., .T. )
	dbSelectArea(cAliasSF2)
	dbGoTop()

	count to nRegQry
	if nRegQry<1
		Conout("Nenhum Registro na Query")
	endif
	dbGoTop()	
	while !(eof())
	
		cEmail 		:= alltrim((cAliasSF2)->A1_EMAIL)
		xnrec:=(cAliasSF2)->SF2RECNO

		DbSelectArea("SF2")
		DBGoto(xnrec)
		dbSelectArea(cAliasSF2)
		oMessage:=TMailMessage():New()  //Apos a conexão, cria o objeto da mensagem

		cNota 		:= (cAliasSF2)->F2_DOC
		cSerie 		:= (cAliasSF2)->F2_SERIE
		cLinkRastr	:= (cAliasSF2)->A4_LNKRST
		cNomTrans	:= (cAliasSF2)->A4_NOME
		cDataEmis   := (cAliasSF2)->F2_EMISSAO
		cArquivo 	:= "DANFE_"+cNota + "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "-")
		//conout("cArquivo saindo com "+ cArquivo + ' ## fonte msg_trsp.prw' )
		U_zGerDanfe(cNota, cSerie, cArqSrv, @cArquivo) // compilar esse fonte no rpo do schedule.]
		
		Attach_1 	:= '\spool\' + cArquivo +'.pdf' 
		Attach_2	:= '\spool\' + cArquivo +'.xml' 

		cAssunto:= "Tranportadora e DANFE em anexo"
		aEmail := Separa(cEmail,";",.F.)

		lTemErro:= .F.
		lOkSndMail := .F.

		if len(aEmail)>0
			For xNx:=1 to len(aEmail)
				cEmail:= aEmail[xNx]
				
				if empty(cEmail)
					loop
				endif

				oMessage:Clear()
				oMessage:cFrom           := cMailRem
				oMessage:cTo             := cEmail
				oMessage:cCc             := ""
				oMessage:cBcc            := ""
				oMessage:cSubject        := EncodeUTF8(cAssunto, "cp1252")
				oMessage:MsgBodyType( "text/html" )
				cMensagem := ''
    			cMensagem += ' <head>'
				cMensagem += ' <title>Minha pagina</title>'
				//cMensagem += ' <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"> '
				cMensagem += ' <meta http-equiv="Content-Type" content="text/html ; charset="utf-8"/>'
				cMensagem += ' <meta charset="utf-8"/>'
				cMensagem += ' </head>'
				cMensagem += ' <html>'
				cMensagem += ' <body>'
				cMensagem += ' <section>'
				cMensagem += ' <font face="arial" size="2" color="#356589">'
				cMensagem += '      <p>Prezados, </p>'
				cMensagem += '      <p>Seu pedido já foi faturado pela transportadora '+ cNomTrans +'.</p>'
				cMensagem += '      <p> Seguem dados para rastreamento: </p></font></section>'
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
				cMensagem += '      <font face="Arial" size="2" color="#356589">'
				cMensagem += '      <p>Acesse o link abaixo e informe o CNPJ e número da nota fiscal para acompanhar sua mercadoria e verificar a previsão de entrega.</p>'
				cMensagem += '      <p><a href="' + cLinkRastr +'"><font color="#43648B">'+cLinkRastr+'</font></a><p/>'
				cMensagem += '      <p>Ficamos à disposição.</p><br>'
				cMensagem += '      <p>Atenciosamente,</p><br>'
				cMensagem += '      <p>Kátia Fabiane Schneider</p>'
				cMensagem += '      <p>Assistente Comercial</p>'
				cMensagem += '      <p>'+cTelRem+'</p><BR>'
				cMensagem += '      <p><a href="https://www.hda.ind.br/"><font color="#43648B">hda.ind.br</font></a> / <a href="mailto:hda@hda.ind.br?subject=Hello%20again"><font color="#43648B">hda@hda.ind.br</font></a><p/>'
				cMensagem += '		<p><a href="https://www.hda.ind.br/"><img src="hdaLogo.jpg" alt="imgHd"></a></p>'
				cMensagem += ' </font>'
				cMensagem += ' </section>'
				cMensagem += ' </body>'
				cMensagem += ' </html>'
				
				xRet := oMessage:AttachFile( Attach_1 ) // aAnexo[1][1] )
				if xRet < 0
					Conout("Arquivo não foi anexado o pdf ")
				endif
				xRet := oMessage:AttachFile( Attach_2 ) // aAnexo[2][1] )
				if xRet < 0
					Conout("Arquivo não foi anexado o xml ")
				endif
				oMessage:AttachFile(cHdaLogo)
				oMessage:cBody := cMensagem // Atribui corpo da mensagem

				//Connecta e autentica para envio de e-mail.
				osrv := TMailManager():new()
				osrv:Init( "", cMailServer, cMailConta, cMailSenha,  , 25 )
				oSrv:SetSMTPTimeout(120)
				oSrv:SMTPConnect()
				oSrv:SmtpAuth(cMailConta, cMailSenha)

				nErro := oMessage:Send( oSrv ) //Envia o e-mail
				If( nErro !=  0 )
					lTemErro:=.T.
					conout("Não enviou o e-mail.", oMailServer:GetErrorString( nErro  ) + " LINHA 190" )
					Memowrit("lfdanfe_"+alltrim((cAliasSF2)->F2_DOC)+"_"+alltrim((cAliasSF2)->F2_SERIE) +"ERRO.TXT","Erro ao enviar- > " + oMailServer:GetErrorString( nErro ))
				else
					lokSndMail := .t.
				endif
			Next
		endif

		//Posiciona O RECNO da query na tabela para udpate. 
		If lOkSndMail //Testa de algum e-mail da lista foi enviado
			xnrec:=(cAliasSF2)->SF2RECNO
			DbSelectArea("SF2")
			DBGoto( xnrec)
			if !(eof())
				if RecLock("SF2",.F.) //.T. se conseguiu lockar o registro, .F. se deu erro
					SF2->F2_OK03 := "ENVi"   // Se .T.grava valor ao campo(ENVi)
					MsunLock() //Confirma e finaliza a operação
				endif
			endif
			dbSelectArea(cAliasSF2)
		EndIf
		
		// apaga os arquivos temporarios do PDF e XML
		fErase(Attach_1)
		fErase(Attach_2)
		dbSelectArea(cAliasSF2)
		//Conout("Fim -> NF: " + (cAliasSF2)->F2_DOC)
		DBSkip()
		//	exit // comentar
	Enddo
	(cAliasSF2)->(DbCloseArea())
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		conout( "Não desconectou.", oMailServer:GetErrorString( nErro ) )
	EndIf
	conout("Fim do programa")
	RestArea(mtarea)
	RESET ENVIRONMENT
Return
