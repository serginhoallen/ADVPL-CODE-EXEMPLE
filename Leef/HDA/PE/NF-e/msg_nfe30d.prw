#Include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#include 'parmtype.ch'
#include "tbiconn.ch"
#INCLUDE "RPTDEF.CH"
#include "TOTVS.CH"
/*
 Márcio C. Furtado - Leef 
 Data 30/06/2021.
 Via Schedule 
 Envia msg para clientes após 30 dias do faturamento.
*/

User Function msg_nfe30d(cEmp,cFil)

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
	Local cCnpjRem
	Local cNota
	Local nErro			:=0
	Local nRegQry 		:=0
	Local xRet
	Local oMailServer
	Local oMessage
	Local cHdaLogo		:= "\workflow\htm\hdaLogo.jpg"
	Local cDataHoje
	Local cDataDeEnv
	Default cEmp   :=  "01"
	Default cFil   :=  "01"
		
	PREPARE ENVIRONMENT EMPRESA cEmp[1] FILIAL cEmp[4] TABLES 'SF2,SA1,SA2,SD2,SF3,SF4,SB1,SF1,SD1,SM0'  MODULO 'FAT'
    	
	cMailServer	:= Alltrim(SuperGetMV( "MV_RELSERV" ))
	cMailConta	:= Alltrim(SuperGetMv( "MV_RELACNT" ))
	cMailSenha	:= Alltrim(SuperGetMv( "MV_RELPSW" ))
	lMailAuth 	:= SuperGetMv( "MV_RELAUTH",,.T. )
	cMailRem	:= GetMv( "HD_REMET" ) 
	oMailServer	:= TMailManager():New()
	oMailServer	:SetUseTLS( .T. )
	oMailServer	:SetUseSSL( .T. )
	conout("Iniciando conexão Servidor")
	if ":"$cMailServer // remove a porta
		cMailServer:=left( cMailServer, at (":",cMailServer)-1 )
	endif
	nErro := oMailServer:Init( "", cMailServer, cMailConta, cMailSenha, 0 , 587 ) //função init para setar os dados.
	oMailServer:SetSmtpTimeout( 120 )      //seta um tempo de time out com servidor
	nErro := oMailServer:smtpconnect()
	conout("Conectado ao servidor email")
	if nErro != 0
		xMsg:=" msg_nfe30d.prw linha 56, Falha na inicialização do servidor SMTP : " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		return
	endif
	nErro := oMailServer:SetSMTPTimeout( 120 )
	if nErro != 0
		xMsg:="Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
		conout(xMsg)
	endif
	nErro := oMailServer:SMTPConnect() //realiza a conexão SMTP
	if nErro != 0
		xMsg:="Falha ao conectar no Servidor SMTP: " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
		return
	else
	endif
	conout("Inicio autenticação")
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
	cAliasSF2 := GetNextAlias()
	cQuery := "SELECT SF2.R_E_C_N_O_ AS SF2RECNO,SF2.F2_DOC,SF2.F2_OK03,F2_SERIE,SF2.F2_EMISSAO,SF2.F2_CHVNFE,SF2.F2_TRANSP,SA4.A4_NOME,SA4.A4_COD, SA4.A4_LNKRST,SA1.A1_EMAIL"
	cQuery += " FROM " +RetSqlName("SF2") +" SF2 "

	cQuery += " INNER JOIN " + RetSqlName( "SA4" ) + " SA4 "
	cQuery += " ON SA4.A4_FILIAL = '" + xFilial("SA4")+"'"
	cQuery += " AND SA4.A4_COD = SF2.F2_TRANSP"
	cQuery += " AND SA4.D_E_L_E_T_ = ' ' "

	cQuery += " INNER JOIN " + RetSqlName( "SA1" ) + " SA1 ON SA1.A1_FILIAL = '" + xFilial("SA1")+"'"
	cQuery += " AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA  AND SA1.D_E_L_E_T_ = ' ' "
	
	cQuery += " WHERE SF2.F2_FILIAL='" +xFilial("SF2")+"'"
	cQuery += " AND SF2.F2_OK03 = 'ENVi'"
	cQuery += " AND SF2.F2_CHVNFE <>''"
	cQuery += " AND SF2.F2_TRANSP <>''"
	cQuery += " AND SA4.A4_NOME <>''"
	cQuery += " AND SA4.A4_LNKRST <>''"
	cQuery += " AND SF2.D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	//memowrit('\SPOOL\Qry_MSG_NFE30D_'+FWTimeStamp(1)+'.TXT',cQuery)
	DbSelectArea( "SM0" )
	cCnpjRem:= SM0->M0_CGC
	cTelRem	:= SM0->M0_TEL

	DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasSF2, .F., .T. )
	dbSelectArea(cAliasSF2)
	dbGoTop()

	count to nRegQry
	if nRegQry<1
		Conout("Nenhum Registro na Query")
	endif
	
	dbGoTop()
	While !(eof())
		cDataDeEnv	:= MonthSum(STOD((cAliasSF2)->(F2_EMISSAO)),1) // Se já fazem 30 dias que foi enviada.
		cDataHoje 	:= date()

		cEmail   := "marcio@leef.com.br;carlos@leef.com.br" //;thomas.holz@hda.ind.br" //alltrim((cAliasSF2)->A1_EMAIL)+"
		cAssunto := ("Recebimento do pedido.")
		xnrec:=(cAliasSF2)->SF2RECNO
		
		DbSelectArea("SF2")
		DBGoto( xnrec)
		dbSelectArea(cAliasSF2)
		oMessage:=TMailMessage():New()  //Apos a conexão, cria o objeto da mensagem

		if cDataHoje == cDataDeEnv  // comentar pra teste

			cNota 	:= (cAliasSF2)->F2_DOC
			cPedido   := POSICIONE("SC6",4, xFilial("SF2")+cNota+SF2->F2_SERIE, "C6_NUM")
			dbSelectArea(cAliasSF2)
			
			cPrevisao := dtoc(stod((cAliasSF2)->(F2_EMISSAO)))
			aEmail := Separa(cEmail,";",.T.)
			lTemErro:= .F.
			if len(aEmail)>0
				For xNx:=1 to len(aEmail)
					cEmail:= aEmail[xNx]
					oMessage:Clear()
					oMessage:cFrom      := cMailRem
					oMessage:cTo        := cEmail
					oMessage:cCc        := ""
					oMessage:cBcc       := ""
					oMessage:cSubject   := "Recebimento do pedido"
					oMessage:MsgBodyType( "text/html" )
					cMensagem:= ""
					/*cMensagem += ' <head>'
					cMensagem += ' <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1"/>'
					//cMensagem += ' <meta charset="utf-8">'
					cMensagem += ' </head>'
					cMensagem += ' <html>'
					cMensagem += ' <body>'
					cMensagem += ' <section>'
					*/
					cMensagem += ' <font face="Times, Times New Roman, serif" size="2" color="#242020">'
					cMensagem += '      <p>Prezados, <p>'
					//cMensagem += '      <p>Hoje está completando 30 dias do envio do seu pedido realizado conosco através da Nota Fiscal de número: '+ cNota +'.</p>'
					//cMensagem += '      <p>Você recebeu os produtos conforme combinado?</p>'
					//cMensagem += '      <p>Se houver qualquer dúvida ou questionamento, não hesite em nos questionar.</a><p/>'

					cMensagem += '      <p>Parabéns por adquirir produtos da HDA Iluminação LED, é um prazer para nós contribuir para redução dos</p>'
					cMensagem += '      <p>custos de energia elétrica e melhoria da iluminação da sua empresa.</p>'
					cMensagem += '      <p>A partir de agora, nossa equipe de pós-venda estará à disposição para que a sua experiência como parceiro</p>'
					cMensagem += '      <p>HDA seja extremamente satisfatória.</p>'
					cMensagem += '      <p>O seu pedido foi inserido em nosso sistema, o número interno para acompanhamento do mesmo é:' + cPedido +'.</p>'
					cMensagem += '      <p>Considerando o prazo padrão da HDA, a data prevista de saída do pedido é dia:' + cPrevisao +'.</p>'
					cMensagem += '      <p>Caso o seu pedido tenha um prazo de saída diferenciado, a data será informada em um novo e-mail na </p>'
					cMensagem += '      <p>sequência.</p>'														
					cMensagem += '      <p>	Ficamos à disposição para qualquer dúvida!</p>'
					
					cMensagem += '      <p>Ficamos à disposição.</p><BR>'
					cMensagem += '      <p>Atenciosamente,</p><BR>'
					cMensagem += '      <p>Kátia Fabiane Schneider</p>'
					cMensagem += '      <p>Assistente Comercial</p>'
					cMensagem += '      <p>'+cTelRem+'</p><BR>'
					cMensagem += '      <p><a href="https://www.hda.ind.br/"><font color="#43648B">hda.ind.br</font></a> / <a href="mailto:hda@hda.ind.br?subject=Hello%20again"><font color="#43648B">hda@hda.ind.br</font></a><p/>'
					cMensagem += '		<p><a href="https://www.hda.ind.br/"><img src="hdaLogo.jpg" alt="imgHda"></a><p/>'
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
						Memowrit("msg_nfe30d_"+alltrim((cAliasSF2)->F2_DOC)+"_"+alltrim((cAliasSF2)->F2_SERIE) +"ERRO.TXT","Erro ao enviar- > " + oMailServer:GetErrorString( nErro ))
					endif
				Next
			endif
			If !(lTemErro)
				// Posiciona O RECNO da query na tabela para udpate.
				xnrec:=(cAliasSF2)->SF2RECNO
				DbSelectArea("SF2")
				DBGoto( xnrec)
				if RecLock("SF2",.F.) //.T. se conseguiu lockar o registro, .F. se deu erro
					SF2->F2_OK03 := "30OK"   // Se .T.grava valor ao campo(ENV_)
					MsunLock() //Confirma e finaliza a operação
				endif
				
				dbSelectArea(cAliasSF2)
			Endif
		endif
		dbSelectArea(cAliasSF2)
		//Conout("Fim -> NF: " + (cAliasSF2)->F2_DOC)
		DBSkip()
		
	Enddo
	nErro := oMailServer:SmtpDisconnect()
	If( nErro != 0 )
		xMsg:="Não desconectou. " + oMailServer:GetErrorString( nErro )
		conout(xMsg)
	EndIf
	conout("Fim do programa")
	RestArea(mtarea)
    RESET ENVIRONMENT
return
