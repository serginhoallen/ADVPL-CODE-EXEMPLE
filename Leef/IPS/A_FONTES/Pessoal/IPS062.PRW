#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"

/*
Funcao IPS062()
Envio de email para o RH com dados 
de dias de ferias vencidas.
*/
User Function IPS062()

	Local _cPerg   := PADR("IPS061",10)
	Local _nTpData := 0
	Local _IniPer1, _FimPer1, _Dias, _IniPer2, _FimPer2
	
	Pergunte( _cPerg, .F. )
	
	dbSelectArea("SRF")
	dbSetOrder(1)
	dbGoTop()
	//dbSeek( xFilial("SRF") + "" )
	
	While !SRF->( Eof() )
	
		_IniPer1 := DTOS( SRF->RF_DATABAS )
		cDia := SubStr( _IniPer1, 7, 2 )
		cMes := SubStr( _IniPer1, 5, 2 )
		cAno := SubStr( _IniPer1, 1, 4 )
		
		If( cDia == "01" .And. cMes == "01" )
			cDia := "31"; cMes := "12"
			_FimPer1 := cAno + cMes + cDia
			_FimPer1 := STOD( _FimPer1 )
			_IniPer1 := SRF->RF_DATABAS
		Else
			_IniPer1 := SRF->RF_DATABAS - 1
			_IniPer1 := DTOS( _IniPer1 )
			cDia := SubStr( _IniPer1, 7, 2 )
			cMes := SubStr( _IniPer1, 5, 2 )
			cAno := StrZero( Val( SubStr( _IniPer1, 1, 4 ) ) + 1, 4 )
			_FimPer1 := cAno + cMes + cDia
			_FimPer1 := STOD( _FimPer1 )
			_IniPer1 := SRF->RF_DATABAS
		EndIf

		_IniPer2 := _FimPer1 + 1
		_IniPer2 := DTOS( _IniPer2 )
		cDia := SubStr( _IniPer2, 7, 2 )
		cMes := SubStr( _IniPer2, 5, 2 )
		cAno := SubStr( _IniPer2, 1, 4 )
		
		If( cDia == "01" .And. cMes == "01" )
			cDia := "31"; cMes := "12"
			_FimPer2 := cAno + cMes + cDia
			_FimPer2 := STOD( _FimPer2 )
			_IniPer2 := _FimPer1 + 1
		Else
			cAno := StrZero( Val( SubStr( _IniPer2, 1, 4 ) ) + 1, 4 )
			_FimPer2 := cAno + cMes + StrZero( Val( cDia ) - 1, 2 )
			_FimPer2 := STOD( _FimPer2 )
			_IniPer2 := _FimPer1 + 1
		EndIf

		If( _FimPer1 < ddatabase )
			nDias := ( 2.5 * Int( ( ddatabase - _FimPer1 ) / 30 ) ) + 30
		Else
			nDias := 30
		EndIf
		
		If( nDias >= mv_par05 )
			IPS062b( nDias, _IniPer1, _FimPer1, _IniPer2, _FimPer2 )
		EndIf

		SRF->( dbSkip() )
	End
	

Return( .T. )

/*
Funcao IPS062b()
Efetua o envio de email.
*/
Static Function IPS062b( ndias, iniper1, fimper1, iniper2, fimper2 )
    
	Local cEmailTo, cEmailBcc, cMailConta, cMailServer, cMailSenha
	Local lOk		:= .F.		// Variavel que verifica se foi conectado OK
	Local lSendOk	:= .F.		// Variavel que verifica se foi enviado OK
	Local cMsg      := ''

	cMsg+='<html> <head> <title>AVISO DE VENCIMENTO DE PER&Iacute;ODO AQUISITIVO DE F&Eacute;RIAS</title></head><body>'
	cMsg+='<table border=1 width="657" height="29" cellspacing="1" bordercolorlight="#0099cc" bordercolordark="#0099cc" bordercolor="#0099cc" bgcolor="#0099cc" >'
	cMsg+='<tr><td width="606" height="1" align="left" bordercolor="#0099cc" bordercolorlight="#0099cc" bordercolordark="#0099cc" bgcolor="#0099cc">'
	cMsg+='<img src="http://www.totvs.com/imgs/imgtopo.jpg" border="0"></td></tr>'
	cMsg+='<tr><td width="606" height="1" align="left" bordercolor="#0099cc" bordercolorlight="#0099cc" bordercolordark="#0099cc" bgcolor="#0099cc" >'
	cMsg+='<p align="center"><font size="3" face="Courier New" color="#FFFFFF"><b>'+SRF->RF_MAT+' - '+Posicione("SRA",1,xFilial("SRF")+SRF->RF_MAT,"RA_NOME")+'</b></font></td></tr>'
	cMsg+='<tr><td height="26" bordercolor="#0099cc" bordercolorlight="#0099cc" bordercolordark="#0099cc" bgcolor="#FFFFFF" width="606" style="padding:15px;"><font size="3" face="Verdana" color="#000000">'
	cMsg+='<br>Este funcion&aacute;rio tem <b>'+STRZERO( ndias, 3 )+' </b>dia(s) de f&eacute;rias vencidas.<br><br><table>'
	cMsg+='<tr><td><b>Data de Admiss&atilde;o:</b> </td><td>'+DTOC(Posicione("SRA",1,xFilial("SRF")+SRF->RF_MAT,"RA_ADMISSA"))+'</td></tr>'
	cMsg+='<tr><td><b>In&iacute;cio 1o Periodo Aquisitivo:</b> </td><td>'+DTOC(iniper1)+'</td></tr>'
	cMsg+='<tr><td><b>Vencimento 1o Periodo Aquisitivo:</b> </td><td>'+DTOC(fimper1)+'</td></tr>'
	If( nDias >= 30 )
		cMsg+='<tr><td><b>In&iacute;cio 2o Periodo Aquisitivo:</b> </td><td>'+DTOC(iniper2)+'</td></tr>'
		cMsg+='<tr><td><b>Vencimento 2o Periodo Aquisitivo:</b> </td><td>'+DTOC(fimper2)+'</td></tr>'
	EndIf
	cMsg+='</table></td></tr></table><BR></body></html>'
	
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
						SUBJECT "Vencimento do Período Aquisitivo de Férias";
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
