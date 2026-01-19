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
User Function ENVEMAIL()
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
	Local cDir 			:= "C:\TEMP\"
	Local aAnexo  		:= {}
	Local cNomArq 		:= 'arquivo_teste.pdf'
	Local cArqLoc 		:= 'c:/temp/'
	Local cArqSrv 		:= '\spool\'
	Local cHdaLogo		:= "\workflow\htm\hdaLogo.jpg"
	Local cDataHoje
	Local cDataDeEnv
	
	//
	//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0102' TABLES 'SF2,SA1,SA2,SD2,SF3,SF4,SB1,SF1,SD1,SM0'  MODULO 'FAT'
	//
	cMailServer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:= SuperGetMv( "MV_RELAUTH",,.T. )
	cMailRem	:= GetMv( "HD_REMET" )
	//
	oMailServer	:= TMailManager():New()
	oMailServer	:SetUseTLS( .T. )
	oMailServer	:SetUseSSL( .T. )
	//
	conout("Iniciando conexão Servidor")
	//
	if ":"$cMailServer // remove a porta
		cMailServer:=left( cMailServer, at (":",cMailServer)-1 )
	endif
	//
	nErro := oMailServer:Init( "", cMailServer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
	oMailServer:SetSmtpTimeout( 120 )      //seta um tempo de time out com servidor
	nErro := oMailServer:smtpconnect()
	//
	conout("Conectado ao servidor email")
	if nErro != 0
		conout("Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( nErro ))
		Memowrit("MAILNF_ERRO.TXT","Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( nErro ))
		return .F.
	endif
	//
	nErro := oMailServer:SetSMTPTimeout( 120 )
	if nErro != 0
		conout("Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout ))
		Memowrit("MAILNF_ERRO.TXT","Tempo para ajuste do protocolo expirou em : " + oMailServer:GetErrorString( nErro ))
	endif
	//
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		conout("Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro ))
		Memowrit("MAILNF_ERRO.TXT","Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro ))
		return .F.
	endif
	conout("Inicio autenticação")
	if lMailAuth  //O método SMTPAuth ao tentar realizar a autenticação do usuário no servidor de e-mail
		xRet := oMailServer:SmtpAuth( cMailConta,cMailsenha )
		if xRet <> 0
			conout("Could not authenticate on SMTP server: " + oMailServer:GetErrorString( xRet ))
			Memowrit("MAILNF_ERRO.TXT","Falha ao autenticar no Servidor SMTP: " + oMailServer:GetErrorString( xRet ))
			oMailServer:SMTPDisconnect()
			return
		endif
	Endif
	//
	cAliasSF2 := GetNextAlias()
	cQuery := "SELECT SF2.R_E_C_N_O_ AS SF2RECNO,SF2.F2_DOC,SF2.F2_OK,SF2.F2_OK02,F2_SERIE,SF2.F2_EMISSAO,SF2.F2_CHVNFE,SF2.F2_TRANSP,SA4.A4_NOME,SA4.A4_COD, SA4.A4_LNKRST,SA1.A1_EMAIL"
	cQuery += " FROM " +RetSqlName("SF2") +" SF2 "
	cQuery += " INNER JOIN " + RetSqlName( "SA4" ) + " SA4 "
	cQuery += " ON SA4.A4_FILIAL = '" + xFilial("SA4")+"'"
	cQuery += " AND SA4.A4_COD = SF2.F2_TRANSP"
	cQuery += " AND SA4.D_E_L_E_T_ = ' ' "
	cQuery += " INNER JOIN " + RetSqlName( "SA1" ) + " SA1 ON SA1.A1_FILIAL = '" + xFilial("SA1")+"'"
	cQuery += " AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA  AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE SF2.F2_FILIAL='" +xFilial("SF2")+"'"
	cQuery += " AND SF2.F2_OK02 <>'ENV_'"
	cQuery += " AND SF2.F2_CHVNFE <>''"
	cQuery += " AND SF2.F2_TRANSP <>''"
	cQuery += " AND SA4.A4_NOME <>''"
	cQuery += " AND SA4.A4_LNKRST <>''"
	cQuery += " AND SF2.D_E_L_E_T_ = ''"
	cQuery += "ORDER BY "+SqlOrder(SF2->(IndexKey()))
	cQuery := ChangeQuery( cQuery )
	memowrit('C:\temp\QryENVIMAIL_'+FWTimeStamp(1)+'.TXT',cQuery)
	DbSelectArea( "SM0" )
	cCnpjRem:= SM0->M0_CGC
	cTelRem	:= SM0->M0_TEL
	DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasSF2, .F., .T. )
	dbSelectArea(cAliasSF2)
	dbGoTop()
	//
	count to nRegQry
	if nRegQry<1
		Conout("Nenhum Registro na Query")
	endif
	dbGoTop()
	while !(eof())
		cDataDeEnv	:= MonthSum(STOD((cAliasSF2)->(F2_EMISSAO)),1)
		cDataHoje 	:= date()
		cEmail 		:= "marcio@leef.com.br" //alltrim((cAliasSF2)->A1_EMAIL)+";assis@leef.com.br"
		xnrec:=(cAliasSF2)->SF2RECNO
		DbSelectArea("SF2")
		DBGoto( xnrec)
		cF2OK 	:= SF2->F2_OK
		dbSelectArea(cAliasSF2)
		oMessage:=TMailMessage():New()  //Apos a conexão, cria o objeto da mensagem
		if cDataHoje == cDataDeEnv
			cNota 		:= (cAliasSF2)->F2_DOC
			cAssunto:= ("Recebimento do pedido.")
			aEmail := Separa(cEmail,";",.T.)
			lTemErro:= .F.
			if len(aEmail)>0
				For xNx:=1 to len(aEmail)
					cEmail:= aEmail[xNx]
					oMessage:Clear()
					oMessage:cFrom           := cMailRem
					oMessage:cTo             := cEmail
					oMessage:cCc             := ""
					oMessage:cBcc            := ""
					oMessage:cSubject        := cAssunto
					oMessage:MsgBodyType( "text/html" )
					cMensagem:= ""
					cMensagem += ' <head>'
					cMensagem += '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
					cMensagem += ' <meta charset="utf-8">'
					cMensagem += ' </head>'
					cMensagem += ' <html>'
					cMensagem += ' <body>'
					cMensagem += ' <section>'
					cMensagem += ' <font face="Times, Times New Roman, serif" size="2" color="#242020">'
					cMensagem += '      <p>Prezados, <p>'
					cMensagem += '      <p>Hoje está completando 30 dias do envio do seu pedido realizado conosco através da Nota Fiscal de número: '+ cNota +'.</p>'
					cMensagem += '      <p>Você recebeu os produtos conforme combinado?</p>'
					cMensagem += '      <p>Se houver qualquer dúvida ou questionamento, não hesite em nos questionar.</a><p/>'
					cMensagem += '      <p>Ficamos à disposição.</p><BR>'
					cMensagem += '      <p>Atenciosamente,</p><BR>'
					cMensagem += '      <p>Kátia Fabiane Schneider</p>'
					cMensagem += '      <p>Assistente Comercial</p>'
					cMensagem += '      <p>'+cTelRem+'</p><BR>'
					cMensagem += '      <p><a href="https://www.hda.ind.br/"><font color="#43648B">hda.ind.br</font></a> / <a href="mailto:hda@hda.ind.br?subject=Hello%20again"><font color="#43648B">hda@hda.ind.br</font></a><p/>'
					cMensagem += '		<p><a href="https://www.hda.ind.br/"><img src="hdaLogo" alt="imgHda"></a><p/>'
					cMensagem += ' </font>'
					cMensagem += ' </section>'
					cMensagem += ' </body>'
					cMensagem += ' </html>'
					oMessage:AttachFile(cHdaLogo)
					oMessage:cBody := cMensagem // Atribui corpo da mensagem
					nErro := oMessage:Send( oMailServer ) //Envia o e-mail
					conout("Email enviado")
					If( nErro !=  0 )
						lTemErro:=.T.
						conout("Não enviou o e-mail.", oMailServer:GetErrorString( nErro  ) + " LINHA 190" )
						Memowrit("MAILNF_30DPV_"+alltrim((cAliasSF2)->F2_DOC)+"_"+alltrim((cAliasSF2)->F2_SERIE) +"ERRO.TXT","Erro ao enviar- > " + oMailServer:GetErrorString( nErro ))
					endif
				Next
			endif
			If !(lTemErro)
				// Posiciona O RECNO da query na tabela para udpate.
				xnrec:=(cAliasSF2)->SF2RECNO
				DbSelectArea("SF2")
				DBGoto( xnrec)
				if RecLock("SF2",.F.) //.T. se conseguiu lockar o registro, .F. se deu erro
					SF2->F2_OK02 := "ENV_"   // Se .T.grava valor ao campo(ENV_)
					MsunLock() //Confirma e finaliza a operação
				endif
				dbSelectArea(cAliasSF2)
			Endif
		else
			if cF2OK <> "ENV_"
				cNota 		:= (cAliasSF2)->F2_DOC
				cSerie 		:= (cAliasSF2)->F2_SERIE
				cLinkRastr	:= (cAliasSF2)->A4_LNKRST
				cNomTrans	:= (cAliasSF2)->A4_NOME
				cArquivo 	:= "DANFE_"+cNota + "_" + dToS(Date()) + "_" + StrTran(Time(), ":", "-")
				conout("cArquivo saindo com "+ cArquivo + ' ## fonte envmail.prw' )
				//Chama função que gera pdf da danfe com os parametros definidos
				U_zGerDanfe(cNota, cSerie, cDir,@cArquivo)
				aAnexo  	:= {}
				cNomArq 	:=cArquivo+'.pdf'
				cArqLoc 	:= 'c:/temp/' + cNomArq
				cArqSrv 	:= '\spool\'
				//Obs: Soh sao enviados arquivos que estao no servidor
				//Monte seu arquivo, ou busque algum ja existente na pasta local e envie o arquivo para o servidor:
				//Neste caso foi copiado o arquivo gravado na pasta c:\temp para a pasta no servidor.
				cpyT2S(cArqLoc,cArqSrv,.T.)
				aAdd(aAnexo,{cArqSrv+cNomArq})
				// Apague o arquivo do servidor para nao ficar muita sujeira no servidor:
				fErase(cArqLoc)
				cNomArq 	:=cArquivo+'.xml'
				cArqLoc 	:= 'c:/temp/' + cNomArq
				cArqSrv 	:= '\spool\'
				//Obs: Soh sao enviados arquivos que estao no servidor
				//Monte seu arquivo, ou busque algum ja existente na pasta local e envie o arquivo para o servidor:
				//Neste caso foi copiado o arquivo gravado na pasta c:\temp para a pasta no servidor.
				cpyT2S(cArqLoc,cArqSrv,.T.)
				aAdd(aAnexo,{cArqSrv+cNomArq})
				//Apague o arquivo do servidor para nao ficar muita sujeira no servidor:
				fErase(cArqLoc)
				cAssunto:= ("Link Tranportadora e DANFE em anexo")
				aEmail := Separa(cEmail,";",.T.)
				lTemErro:= .F.
				if len(aEmail)>0
					For xNx:=1 to len(aEmail)
						cEmail:= aEmail[xNx]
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
						xRet := oMessage:AttachFile( aAnexo[1][1] )
						if xRet < 0
							Conout("Arquivo não foi anexado o pdf ")
						endif
						xRet := oMessage:AttachFile( aAnexo[2][1] )
						if xRet < 0
							Conout("Arquivo não foi anexado o xml ")
						endif
						oMessage:AttachFile(cHdaLogo)
						oMessage:cBody := cMensagem // Atribui corpo da mensagem
						nErro := oMessage:Send( oMailServer ) //Envia o e-mail
						If( nErro !=  0 )
							lTemErro:=.T.
							conout("Não enviou o e-mail.", oMailServer:GetErrorString( nErro  ) + " LINHA 190" )
							Memowrit("MAILNF_30DPV_"+alltrim((cAliasSF2)->F2_DOC)+"_"+alltrim((cAliasSF2)->F2_SERIE) +"ERRO.TXT","Erro ao enviar- > " + oMailServer:GetErrorString( nErro ))
						endif
					Next
				endif
				// Posiciona O RECNO da query na tabela para udpate.
				If !(lTemErro)
					xnrec:=(cAliasSF2)->SF2RECNO
					DbSelectArea("SF2")
					DBGoto( xnrec)
					if !(eof())
						if RecLock("SF2",.F.) //.T. se conseguiu lockar o registro, .F. se deu erro
							SF2->F2_OK := "ENV_"   // Se .T.grava valor ao campo(ENV_)
							MsunLock() //Confirma e finaliza a operação
						endif
					endif
					dbSelectArea(cAliasSF2)
				EndIf
			EndIf
		endif
		dbSelectArea(cAliasSF2)
		Conout("Fim -> NF: " + (cAliasSF2)->F2_DOC)
		DBSkip()
	Enddo
	(cAliasSF2)->(DbCloseArea())
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		conout( "Não desconectou.", oMailServer:GetErrorString( nErro ) )
	EndIf
	conout("Fim do programa")
	RestArea(mtarea)
Return






















