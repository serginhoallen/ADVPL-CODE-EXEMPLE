#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"

/*
Funcao IPS061()
Envio de email para o RH com dados dos contratos
de experiencia que estao vencendo.
*/
User Function IPS061()

	Local _cPerg   := PADR("IPS061",10)
	Local _nTpData := 0
	Private _nDias := _nDias1 := _nDias2 := 0
	
	IPS061c( _cPerg )
	Pergunte( _cPerg, .F. )
	
	dbSelectArea("SRA")
	dbSetOrder(1)
	dbGoTop()
	
	While !SRA->( Eof() )
	
		// Testa o primeiro vencimento
		If( !Empty( SRA->RA_VCTOEXP ) )
			_nDias1 := SRA->RA_VCTOEXP - ddatabase
			If( _nDias1 >= 0 .And. _nDias1 <= mv_par01 )
				_nTpData := 1
				_nDias := _nDias1
			EndIf
		EndIf
		
		// Testa o segundo vencimento
		If( !Empty( SRA->RA_VCTEXP2 ) )
			_nDias2 := SRA->RA_VCTEXP2 - ddatabase
			If( _nDias2 >= 0 .And. _nDias2 <= mv_par02 )
				_nTpData := 2
				_nDias := _nDias2
			EndIf
		EndIf
        
		// Efetua o envio do email
		If( _nTpData > 0 )
			IPS061d(_nTpData, _nDias)
			_nTpData := 0
		EndIf

		SRA->( dbSkip() )
	End
	

Return( .T. )

/*
Funcao IPS061d()
Efetua o envio de email.
*/
Static Function IPS061d( ntipo, ndias )
    
	Local cEmailTo, cEmailBcc, cMailConta, cMailServer, cMailSenha
	Local lOk		:= .F.		// Variavel que verifica se foi conectado OK
	Local lSendOk	:= .F.		// Variavel que verifica se foi enviado OK
	Local cMsg      := ''

	cMsg+='<html> <head> <title>AVISO DE VENCIMENTO DO CONTRATO DE EXPERI&Ecirc;NCIA</title></head><body>'
	cMsg+='<table border=1 width="657" height="29" cellspacing="1" bordercolorlight="#0099cc" bordercolordark="#0099cc" bordercolor="#0099cc" bgcolor="#0099cc" >'
	cMsg+='<tr><td width="606" height="1" align="left" bordercolor="#0099cc" bordercolorlight="#0099cc" bordercolordark="#0099cc" bgcolor="#0099cc">'
	cMsg+='<img src="http://www.totvs.com/imgs/imgtopo.jpg" border="0"></td></tr>'
	cMsg+='<tr><td width="606" height="1" align="left" bordercolor="#0099cc" bordercolorlight="#0099cc" bordercolordark="#0099cc" bgcolor="#0099cc" >'
	cMsg+='<p align="center"><font size="3" face="Courier New" color="#FFFFFF"><b>'+SRA->RA_MAT+' - '+SRA->RA_NOME+'</b></font></td></tr>'
	cMsg+='<tr><td height="26" bordercolor="#0099cc" bordercolorlight="#0099cc" bordercolordark="#0099cc" bgcolor="#FFFFFF" width="606" style="padding:15px;"><font size="3" face="Verdana" color="#000000">'
	cMsg+='<br>Falta(m)<b> '+STRZERO( ndias, 3 )+' </b>dia(s) para o '+STRZERO( ntipo, 1 )+'&ordm; vencimento do contrato de experi&ecirc;ncia.<br><br>'
	cMsg+='<b>Data de Admiss&atilde;o:</b> '+DTOC(SRA->RA_ADMISSA)+'<br>'
	cMsg+='<b>Data 1o Vencimento:</b> '+DTOC(SRA->RA_VCTOEXP)+'<br>'
	cMsg+='<b>Data 2o Vencimento:</b> '+DTOC(SRA->RA_VCTEXP2)+'<br>'
	cMsg+='</td></tr></table><BR></body></html>'
	
	cEmailTo    := mv_par03
	cEmailBcc   := mv_par04
	cMailConta	:= GETMV("MV_EMCONTA")
	cMailServer	:= GETMV("MV_RELSERV")
	cMailSenha	:= GETMV("MV_EMSENHA")
	cMensagem   := cMsg
	      
	//Verifica se existe o SMTP Server
	If 	Empty(cMailServer)
		Help(" ",1,"SEMSMTP")
	EndIf
	
	//Verifica se existe a CONTA 
	If 	Empty(cMailConta)
		Help(" ",1,"SEMCONTA")
	EndIf
	
	//Verifica se existe a Senha
	If 	Empty(cMailSenha)
		Help(" ",1,"SEMSENHA")
	EndIf                                              

	// Envia e-mail com os dados necessarios
	If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
		CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk
		If 	lOk                                                                          
			SEND MAIL 	FROM cMailConta;
						TO cEmailTo;
						BCC cEmailBcc;
						SUBJECT "Vencimento do Contrato de Experiencia";
						BODY cMensagem;  
						RESULT lSendOk 
			If !lSendOk
				//Erro no Envio do e-mail
				GET MAIL ERROR cError
				MsgInfo( cError, "Erro no envio de Email" )
			EndIf
			DISCONNECT SMTP SERVER
		Else
			//Erro na conexao com o SMTP Server
			GET MAIL ERROR cError
			MsgInfo( cError, "Erro no envio de Email" )
		EndIf

	EndIf

Return( .T. )

/*
Funcao IPS061b()
Chamar as perguntas no menu para atualizar os valores
de periodo e email.
*/
User Function IPS061b()

	Local _cPerg := "IPS061"
	IPS061c( _cPerg )
	Pergunte( _cPerg, .T. )

Return( .T. )

/*
Funcao IPS061c()
Configura as perguntas no SX1
*/
Static Function IPS061c( cPerg )

	PutSx1( cPerg,"01","Dias Antes 1o Vcto. ?","","","mv_ch1","N", 3,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","")
	PutSx1( cPerg,"02","Dias Antes 2o Vcto. ?","","","mv_ch2","N", 3,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","")
	PutSx1( cPerg,"03","Enviar email para   ?","","","mv_ch3","C",80,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","","")
	PutSx1( cPerg,"04","Enviar copia para   ?","","","mv_ch4","C",80,0,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","","")
	PutSx1( cPerg,"05","Dias Limite Ferias  ?","","","mv_ch5","N", 3,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","","")

Return( .T. )