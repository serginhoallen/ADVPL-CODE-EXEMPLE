#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include "Totvs.ch"
#include "Rwmake.ch"
#Include "Tbiconn.ch"

/*/{Protheus.doc} SULA001
Gera lista de produtos vendidos para o cliente,
dispara email com a lista.
Chamada da função.
@type function
@author Mauro Silva
@since 13/05/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function SULA001()
                            
    Local lTela         := .T. // VERIFICAR FORMA DE AUTOMATIZAR SELECAO DE ENVIO -- PARAMETRO PROVISORIO

	Local   nRet		:= 0
	Private nOpc		:= 0
       
	Private _cArq		:= ""
	Private nHandle		:= 0
	Private cDirDocs	:= MsDocPath()
	Private cPath		:= "C:\CLIENTES\"
	Private cCrLf		:= CHR(13) + CHR(10)
	Private _cMail		:= GETMV("MV_MAILLST")
	Private lEnviado	:= .F.
	Private _nQtdM		:= 0
	Private _nEnv		:= 0
	
	Private _cCliente   := Space(6)
	Private _oCliente
	Private _oDlg
	
	Private aAutoAux	:= {}
	Private aCabec		:= {}
	Private aItens		:= {}
	Private cCodTab		:= ""
	Private cCondPag	:= ""
	Private lMSErroAuto	:= .F.
	Private cItemSeq	:= Replicate( "0" , GetSx3Cache( "C6_ITEM" , "X3_TAMANHO" ) )

	
	If !ExistDir(cPath)
		nRet := MakeDir(cPath)
		If nRet != 0
			MsgBox( "Não foi possível criar o diretório 'C:\CLIENTES\'. Erro: " + cValToChar( FError() ) )
			Return()
		EndIf
	EndIf

/*
	If FunName() == "MATA030"

		Processa( {|| SULA001A(SA1->A1_COD ,SA1->A1_LOJA,Alltrim(SA1->A1_EMAIL)) }," Processando..","Aguarde....." )
		
	Else
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbGoTop()
		Do While !EOF("SA1")
			If SA1->A1_GLISTA == "S"
				Processa( {|| SULA001A(SA1->A1_COD ,SA1->A1_LOJA,Alltrim(SA1->A1_EMAIL),Alltrim(SA1->A1_NOME)) }," Processando..","Aguarde....." )
			EndIf
			DbSelectArea("SA1")
			DbSkip()
		EndDo
		SA1->(DbCloseArea())
		
	EndIf
*/
	
	If lTela // REVISAR 
			
		DEFINE MSDIALOG _oDlg TITLE "SELECIONA O CLIENTE" FROM C(187),C(410) TO C(604),C(906) PIXEL
		
		@ C(025),C(025) Say "COD. CLIENTE:" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
		@ C(022),C(065) MsGet _oCliente Var _cCliente F3("SA1") Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
				
		@ C(175),C(040) Button "Confirma" Size C(037),C(012) ACTION(nOpc := 1, _oDlg:End() ) PIXEL OF _oDlg
		@ C(175),C(165) Button "Cancela" Size C(037),C(012) ACTION(nOpc := 0, _oDlg:End() ) PIXEL OF _oDlg
	
		ACTIVATE MSDIALOG _oDlg CENTERED
	
	
		If nOpc == 1
	
			DbSelectArea("SA1")
			DbSetOrder(1)
			If DbSeek(xFilial("SA1") + _cCliente)
				Processa( {|| SULA001A(SA1->A1_COD ,SA1->A1_LOJA,Alltrim(SA1->A1_EMAIL),Alltrim(SA1->A1_NOME)) }," Processando..","Aguarde....." )			   
			EndIf
		Else
			MSGALERT("CANCELADO")
		EndIf
			
	EndIf
	
	If nOpc == 1		 
		
		cMsgInfo := ""        
	 	cMsgInfo += "[SUCESSO]" + CRLF
		cMsgInfo += "Enviado(s) "+StrZero(_nEnv,3)+", de "+StrZero(_nQtdM,3)+" email(s)." + CRLF
		
		MSGINFO(cMsgInfo)
    EndIf
    
Return()



/*/{Protheus.doc} SULA001A
Gera lista de produtos vendidos para o cliente,
dispara email com a lista.
@type function
@author Mauro Silva
@since 13/05/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function SULA001A(_cCodCli,_cLojaCli,_cEmail,_cNome)

	Local oExcelApp
	Local _lArqTmp	:= .F.
	
	_cArq		:= Alltrim(_cCodCli)+Alltrim(_cLojaCli)+"_"+DTOS(DATE())
	nHandle := MsfCreate(cDirDocs + "\" + _cArq + ".CSV", 0)

	If nHandle >= 0

	// <<<<<< Monta o cabeçalho.
		FWrite(nHandle,;
			CHR(160)+Alltrim(_cCodCli)+Alltrim(_cLojaCli)+";" +;
			_cNome)
		FWrite(nHandle, cCrLf)
		
		FWrite(nHandle,;
			"Codigo do produto;" +;
			"Descrição;" +;                           	
			"Quantidade")
		FWrite(nHandle, cCrLf)
	
		cQuery := " SELECT DISTINCT(D2_COD), B1_DESC "
		cQuery += " FROM "+ RETSQLNAME("SD2") +" SD2, "+ RETSQLNAME("SB1") +" SB1 "
		cQuery += " WHERE SD2.D2_CLIENTE = '"+ _cCodCli +"' "
		cQuery += " AND SD2.D2_LOJA = '"+ _cLojaCli +"' "
		cQuery += " AND SB1.B1_COD = SD2.D2_COD "
		cQuery += " AND SB1.B1_CODFAB BETWEEN '000001' AND '000002' "
		cQuery += " AND SB1.B1_MSBLQL <> '1' "
		cQuery += " AND SD2.D_E_L_E_T_ <> '*' "
		cQuery += " AND SB1.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY SD2.D2_COD "
		
		If Select("TMP") <>  0
			TMP->(DbCloseArea())
		EndIf
						
		TcQuery cQuery New Alias "TMP"
				
		If Select("TMP") <>  0
			Do While !Eof("TMP")
	
		// <<<<<< Monta os dados da planilha.
				Fwrite(nHandle,CHR(160)+ALLTRIM(TMP->D2_COD) + " ;")
				Fwrite(nHandle,ALLTRIM(TMP->B1_DESC) + " ;")
				Fwrite(nHandle, "0" +;
					cCrLf )
					
				_lArqTmp := .T.
			
				DbSelectArea("TMP")
				DbSkip()
			EndDo
		EndIf
	
		TMP->(DbCloseArea())
	
		FWrite(nHandle,"")
	
		Fclose(nHandle)
		If _lArqTmp
			// Chamada para envio do email.
			_nQtdM++
			SULA001B(_cNome,(cDirDocs + "\" + _cArq + ".CSV"))
			CpyS2T( cDirDocs + "\" + _cArq + ".CSV", cPath, .T. )
		EndIf
		FErase(cDirDocs + "\" + _cArq + ".CSV", 0)
		_lArqTmp := .F.
		
	EndIf
	
Return()



Static Function SULA001B(_cNome,_cAnexo)

	Local _cHtm		:= ""
	Local _cAssun	:= GetMv("MV_RELSUBT") // "Lista de produtos Sullab para pedido de venda."
	Local _cConta	:= GetMv("MV_RELACNT")
	Local _cDe		:= GetMv("MV_RELFROM")
	Local _cServer	:= GetMv("MV_RELSERV")
	Local _cSenha	:= GetMv("MV_RELPSW ")
	
	// Local nTent		:= 1
	// Local nMaxTent	:= 3
	
	Local cMsg := ""
	Local xRet
	Local oServer, oMessage
	Local lMailAuth	:= SuperGetMv("MV_RELAUTH",,.F.)
	Local nPorta := 587
	
	
	_cHtm += " <html> "
	_cHtm += " <head> "
	_cHtm += "   <meta content='text/html; charset=ISO-8859-1' http-equiv='content-type'> "
	_cHtm += "   <title>lista_produto_sullab</title> "
	_cHtm += " </head> "
	_cHtm += " <body> "
	_cHtm += " <p style='font-family: Calibri;' class='MsoNormal'><span style='color: red;'>Prezado cliente "+Substr(_cNome,1,30)+",<o:p></o:p></span></p> "
	_cHtm += " <p style='font-family: Calibri;' class='MsoNormal'><span style='color: red;'><o:p>&nbsp;</o:p>Segue em anexo, lista de produtos para você realizar seu pedido. "
	_cHtm += " <o:p></o:p></span></p> "
	_cHtm += " <p style='font-family: Calibri;' class='Default'><span style='font-size: 11pt; color: red;'><o:p>&nbsp;</o:p></span><br> "
	_cHtm += " <b><u><span style='font-size: 11pt; color: red;'>Política de processamento de pedidos Sullab</span></u></b><span style='font-size: 11pt; color: red;'>:</span></p> "
	_cHtm += " <span style='font-size: 11pt; color: red;'><o:p>&nbsp;</o:p></span> "
	_cHtm += " <ul style='margin-top: 0cm; font-family: Calibri;' type='disc'> "
	_cHtm += "   <li class='Default' style='color: red; margin-bottom: 1.5pt;'> "
	_cHtm += "     <span style='font-size: 11pt;'>Faturamento mínimo: <b>R$ 350,00</b>;<o:p></o:p></span></li> "
	_cHtm += " </ul> "
	_cHtm += " <ul style='margin-top: 0cm; font-family: Calibri;' type='disc'> "
	_cHtm += "   <li class='Default' style='color: red;'><span style='font-size: 11pt;'>Faturamento com frete por conta da Sullab: a partir de "
	_cHtm += "     <b>R$ 1.000,00</b>;<o:p></o:p></span></li> "
	_cHtm += " </ul> "
	_cHtm += " <ul style='margin-top: 0cm; font-family: Calibri;' type='disc'> "
	_cHtm += "   <li class='xmsonormal' style='color: red;'>Horário de recebimento dos pedidos para serem processados e despachados no mesmo dia. Para entregas em:<o:p></o:p></li> "
	_cHtm += "   <ul style='margin-top: 0cm;' type='circle'> "
	_cHtm += "     <li class='xmsolistparagraph' style='color: red; margin-left: 0cm;'> "
	_cHtm += " Porto Alegre até às <b>10h;</b><o:p></o:p></li> "
	_cHtm += "     <li class='xmsolistparagraph' style='color: red; margin-left: 0cm;'> "
	_cHtm += " Santa Catarina até às <b>12h;</b><o:p></o:p></li> "
	_cHtm += "     <li class='xmsolistparagraph' style='color: red; margin-left: 0cm;'> "
	_cHtm += " Demais cidades do interior do Rio Grande do Sul até às <b>13h30min;</b><o:p></o:p></li> "
	_cHtm += "   </ul> "
	_cHtm += " </ul> "
	_cHtm += " <span style='color: red; font-family: Calibri;'>Retornar as informações constantes neste pedido via e-mail.<br> "
	_cHtm += " <br> "
	_cHtm += " Obs.: O arquivo em anexo, deve ter alterado apenas o campo 'Quantidade' alterado para os produtos desejados.<br> "
	_cHtm += " Os demais campos/linhas, devem permanecer da mesma maneira. "
	_cHtm += " </span> "
	_cHtm += " </body> "
	_cHtm += " </html> "
    
	
	oMessage:= TMailMessage():New()
	oMessage:Clear()
   
	oMessage:cDate	 := cValToChar( Date() )
	oMessage:cFrom 	 := _cDe //_cConta   // Assis - 230821- 1503 estava pegando o from errado, necessita do @sullab.com.br
	oMessage:cTo 	 := _cMail
	oMessage:cSubject:= _cAssun
	oMessage:cBody 	 := _cHtm
	

	xRet := oMessage:AttachFile( _cAnexo )
	If xRet < 0
		cMsg := "O arquivo " + _cAnexo + ", não foi anexado!"
		Alert( cMsg )
		Return()
	EndIf
	// Assis - Para retirar a Porta. Assis - 230821- 1503
	if ":"$_cServer // remove a porta
		_cServer:=left( _cServer, at (":",_cServer)-1 )
	endif
	// Assi - Fim 
	oServer := tMailManager():New()
	oServer:SetUseTLS( .F. ) //Indica se será utilizará a comunicação segura através de SSL/TLS (.T.) ou não (.F.)
   
	xRet := oServer:Init( "", _cServer, _cConta, _cSenha, 0, nPorta ) //inicilizar o servidor
	If xRet != 0
		Alert("O servidor SMTP não foi inicializado: " + oServer:GetErrorString( xRet ) )
		Return()
	EndIf
   
	xRet := oServer:SetSMTPTimeout( 60 ) //Indica o tempo de espera em segundos.
	If xRet != 0
		Alert("Não foi possível definir " + cProtocol + " tempo limite para " + cValToChar( nTimeout ))
	EndIf
   
	xRet := oServer:SMTPConnect()
	If xRet <> 0
		Alert("Não foi possível conectar ao servidor SMTP: " + oServer:GetErrorString( xRet ))
		Return()
	EndIf
   
	If lMailAuth
		//O método SMTPAuth ao tentar realizar a autenticação do 
		//usuário no servidor de e-mail, verifica a configuração 
		//da chave AuthSmtp, na seção [Mail], no arquivo de 
		//configuração (INI) do TOTVS Application Server, para determinar o valor.
		xRet := oServer:SmtpAuth( _cConta, _cSenha )
		If xRet <> 0
			cMsg := "Could not authenticate on SMTP server: " + oServer:GetErrorString( xRet )
			Alert( cMsg )
			oServer:SMTPDisconnect()
			return
		EndIf
	Endif
	xRet := oMessage:Send( oServer )
	If xRet <> 0
		Alert("Não foi possível enviar mensagem: " + oServer:GetErrorString( xRet ))
	Else
		_nEnv++
	EndIf
   
	xRet := oServer:SMTPDisconnect()
	If xRet <> 0
		Alert("Não foi possível desconectar o servidor SMTP: " + oServer:GetErrorString( xRet ))
	EndIf
	

Return()
