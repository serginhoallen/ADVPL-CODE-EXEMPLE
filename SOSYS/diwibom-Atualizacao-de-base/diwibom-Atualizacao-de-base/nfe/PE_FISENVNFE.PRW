#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} FISENVNFE

	https://tdn.totvs.com/display/public/TSS/FISENVNFE+-+Envio+de+NF-e
	Quando chega nesse PE,  ja  gravou na  SPED050 com os dados:  STAUS = 6  e   STATUSMAIL = 1  e  F3_CODRET = T
	Inclusive ja tenho o F3_CODESET como 100  que efetuado o " Monitor "
	E o SE1 posicionado

@type function
@version  
@author DWT Luciano Souza
@since 09/11/2022
@return variant, return_description
/*/
User Function FISENVNFE()	
	Local aIdNfe   := PARAMIXB[1]
	Local lRetorno := .T.
	Local nCntFor  := 0
	Local aArea    := FWGetArea()
	// DWT Luciano - 20221101 - Variaveis utilizadas no envio de boleto em PDF por e-mail
	Local lEnviaBolPDFEmail   := SuperGetMV( "AC_ENVBOLPDF", .F., .T. )
	Local nMvPar              := 0
	Local cProcesso           := FunName()
	Local cIdCV8              := ""
	Local cDrive, cDir, cNome, cExt
	Local lFilePDF            := .F.
	//Local nHorIni             := Time()
	Local cMsgErrorMail       := ""
	Local cEmailSA1           := ""
	Local nQtdPDFGerado       := 0
	Local nQtdNaoEMailEnviado := 0
	Local nQtdEMailEnviado    := 0
	Local nQtdRequisito       := 0

    // Lembrar que Ã© efetuado  VARIAS  notas  em uma vez sÃ³
    // EntÃ£o tem que ver a questÃ£o das mensagens de  " erro "
	// Quantidade de NF  que serï¿½o transmitidas vindo dos  MV_PAR  que o usuario  colocou
	// So vem  NF  que  não foram transmitidas,  ainda,  se a NF jï¿½ foi transmitida,  nem envia o boleto
	If  lEnviaBolPDFEmail	   
		If Len(aIdNfe) > 0	
			ProcLogIni( {}, cProcesso, , @cIdCV8 )
			ProcLogAtu( "INICIO", "Iniciando geracao de boleto em PDF e envio por e-mail", "Quantidade de notas: " + cValtoChar( Len(aIdNfe) ) + "  ",, .T. ) 			
				
			For nCntFor := 1 To Len(aIdNfe)
				cSerieBol := Subs( aIdNfe[ nCntFor ], 1, 3 )
				cNotaBol  := Subs( aIdNfe[ nCntFor ], 4, 9 )
				
				//Validar se deve gerar o boleto ou não.
				cQuery := "SELECT C5_NUM, C5_CPAGB2B, C5_NOTA, C5_SERIE FROM "+ RetSqlName("SC5") +" "
				cQuery += "WHERE C5_FILIAL = '"+ xFilial("SC5") +"' AND C5_SERIE = '"+ cSerieBol +"' "
				cQuery += "		AND C5_NOTA = '"+ cNotaBol +"' AND (C5_CPAGB2B = 'CREDIT_CARD' OR C5_CPAGB2B = 'BILL') "
				cQuery += "		AND R_E_C_D_E_L_ = 0"
				If Select("QRY") > 0
        			QRY->(DbCloseArea())
    			EndIf
    			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY",.T.,.T.)
				
				If QRY->(!Eof())
					ConOut("Nao necessario gerar boleto!")
					Loop
				EndIf 

				// DWT Luciano Souza - 20221014
				If lEnviaBolPDFEmail  .and.  FindFunction( "U_DWPFIN101" )  // .and.  NFAutorizada()
					// Requisitos para enviar o boleto por e-mail
					nSE1Saldo   := 0
					cSA1EnvMail := ""
					If TituloTemSaldo( cSerieBol, cNotaBol, @nSE1Saldo )  .and.  ClienteEnviaEMail( cSerieBol, cNotaBol, @cSA1EnvMail )  
						// Guardar os parametros MV_PAR??  pra  restaur depois pois na funÃ§Ã£o de impressÃ£o de boleto se altera os MV_PAR??
						aMvPar := {}
						For nMvPar := 1 To 40
							aAdd( aMvPar, &( "MV_PAR" + StrZero( nMvPar, 2, 0 ) ) )
						Next nMvPar

						ProcLogAtu( "MENSAGEM", "Gerando o PDF do boleto: " + cNotaBol + " pela rotina DWPFIN101",,, .T. )

						cArqPDF := ""
						FWMsgRun(, {|| cArqPDF := ExecBlock( "DWPFIN101", .F., .F., { .T., .F., cSerieBol + cNotaBol } ) }, "Processando", "Gerando o PDF do boleto: " + cNotaBol )

						lFilePDF := File( cArqPDF )
						If !lFilePDF
							SplitPath( cArqPDF, @cDrive, @cDir, @cNome, @cExt )    
							ArqPDF := "\Temp\" + cNome + cExt
						EndIf

						// Se a rotina de geração de boleto em PDF  criou o arquivo seguindo os requisitos da rotina
						   // E,  está na pasta  TEMP no  Protheus_Data
						If File( cArqPDF )
							nQtdPDFGerado++
							// Se enviou e-mail com sucesso
							cMsgErrorMail := ""
							cEmailSA1     := ""
							If !EnviaBoletoEmail( cArqPDF, cSerieBol, cNotaBol, @cMsgErrorMail, @cEmailSA1 )
								ProcLogAtu( "ERRO", "Envio do boleto por e-mail não foi possivel ser enviado.", ;
								                    "Nota: " + cNotaBol + " - Arquivo PDF: " + cArqPDF + " Erro Envio Mail: " + cMsgErrorMail + " E-Mail: " + cEmailSA1, ;
													, .T. )

								nQtdNaoEMailEnviado++
								//FwAlertError( "", "Envio do boleto por e-mail não foi possivel ser enviado." + CRLF + CRLF + "Favor verificar com o time da TI" )
							Else
								ProcLogAtu( "MENSAGEM", "Gerado e enviado por e-mail  com sucesso o PDF do boleto: " + cNotaBol + " pela rotina DWPFIN101",,, .T. )
								nQtdEMailEnviado++
							EndIf
						Else
							ProcLogAtu( "ERRO", "Arquivo PDF não encontrato: " + cNotaBol, "Nota: " + cNotaBol + " - Arquivo PDF: " + cArqPDF,, .T. )
							//FwAlertError( "", "Não foi possivel gerar o boleto em PDF" + CRLF + CRLF + "Favor verificar com o time da TI" )							
						EndIf

						If cArqPDF == ""
						    ProcLogAtu( "ALERTA", "Variavel cArqPDF: " + cArqPDF + " está vazia. NF: " + cNotaBol," Variavel cArqPDF: " + cArqPDF + " está vazia. NF: " + cNotaBol,, .T. )
						EndIf'

						// Restaura os MV_PAR??  originais da impressÃ£o da DANFE
						For nMvPar := 1 To Len( aMvPar )
							&( "MV_PAR" + StrZero( nMvPar, 2, 0 ) ) := aMvPar[ nMvPar ]
						Next nMvPar
					Else
						MailInformativo( cValToChar( nSE1Saldo ), cSA1EnvMail, cNotaBol )
						cDetalhes := "Saldo: " + cValToChar( nSE1Saldo ) + " " + cSA1EnvMail + " " + "Nota: " + cNotaBol
						ProcLogAtu( "ERRO", "Não atendeu aos requisitos para geração de boleto", cDetalhes,, .T. )
						nQtdRequisito++
					EndIf
				EndIf
			Next nCntFor 

			ProcLogAtu( "FIM", "Finalizado geracao de boleto em PDF e envio por e-mail",,, .T. )

		EndIf
	EndIf
	nHorFim := Time()
	FWRestArea( aArea )
Return  lRetorno

// - DWT Luciano 20221014 - TEMPORARIO
Static Function EnviaBoletoEmail( cArqPDF, cSerieBol, cNotaBol, cMsgErrorMail, cEmailSA1 ) AS BOOLEAN
	Local lRetorno  AS BOOLEAN 
	Local cMensagem AS CHAR
	Local cComCopia AS CHAR 
	Local cSubject  AS CHAR
	Local cToEmail  AS CHAR
	Local cDetalhes AS CHAR
	Local lBaseTST  AS BOOLEAN
	Local cDrive, cDir, cNome, cExt

	DEFAULT cMsgErrorMail := ""
	DEFAULT cArqPDF       := ""
	DEFAULT cEmailSA1     := ""

	lBaseTST  := Upper(Alltrim(FWGetTopInfo()[5]))  == "DBP12_TST"
	cComCopia := SuperGetMV( "DW_BOLPDFCC", .F., "financeiro01@diwibom.com.br;ti@diwibom.com.br;janete@diwibom.com.br;luciano.souza@dwtti.com.br" )
	cSubject  := SuperGetMV( "DW_BOLSUBJE", .F., "[DIWIBOM] - Envio de Boleto" )
	cToEmail  := AllTrim(SA1->A1_EMAIL)
	cEmailSA1 := cToEmail
	lRetorno  := .T.

	cMensagem := GeraBodyHTML( SA1->A1_COD, SA1->A1_NOME, cSerieBol, cNotaBol )

	// -- Para testes quando do uso do ambiente DESENV  ou  base  TESTE
	If (AllTrim( GetEnvServer() ) == "DESENV")  .or.  lBaseTST  .or.  (AllTrim( GetEnvServer() ) == "V33")
		cToEmail := "marcelo.colvero@sosys.com.br"
		cSubject := cSubject + " - Email enviado como  TESTE - Desconsiderar"
	EndIf

	SplitPath( cArqPDF, @cDrive, @cDir, @cNome, @cExt )    

	__ArqPDF := "\Temp\" + cNome + cExt

	// TSendMail(_cDest, _cCC, _cAssunto,_cMens,_nPorta, _cAnexo) 
	lRetorno := U_TSendMail( cToEmail, ;
	                         cComCopia, ;
							 cSubject,  ;
	                         cMensagem, ;
							 NIL,       ;
							 __ArqPDF,  ;
							 @cMsgErrorMail )

	cDetalhes := "TO: " + cToEmail + " Com Copia: " + cComCopia + " Assunto: " + cSubject + ;
	             " Cliente: " + SA1->A1_COD + " - " + SA1->A1_NOME + " Titulo: " + SF2->F2_SERIE + " - " + SF2->F2_DOC + " Nome arquivo PDF enviado: " + cArqPDF + ;
				 " Erro E-Mail: " + cMsgErrorMail
	ProcLogAtu( "MENSAGEM", "Dados de envio de e-mail", cDetalhes,, .T. )							 

	/*
		oProcess            := TWFProcess():New("BOLPDFEMAIL", "Envio de Boleto por Email")

		oProcess:cSubject   := "[DIWIBOM] - TESTE - Envio de E-mail"
		//oProcess:cFromName  := "Luciano Souza"
		//oProcess:cFromAddr  := "luciano.souza@dwtti.com.br"
		oProcess:cTo        := "luciano.souza@dwtti.com.br"
		//oProcess:cCC        := "tiago@dwtti.com.br;fiscal@diwibom.com.br;ti@diwibom.com.br"
		oProcess:cBCC       := "luciano.de.souza@gmail.com"
		oProcess:cBody      := "Enviando o boleto"
		
		oProcess:NewTask("BOLPDFEMAIL", "\workflow\fontes\BoletoPDFEMail.html") 
		oProcess:oHTML:ValByName( "p.codcli" , "XXX" )

		oProcess:AttachFile("\temp\cfatura.pdf")

		oProcess:Start()
		//oProcess:Free()
		oProcess:Finish()
	*/

Return lRetorno

/*/{Protheus.doc} GeraBodyHTML
description
@type function
@version  
@author LSSOUZA
@since 27/10/2022
@return variant, return_description
/*/
Static Function GeraBodyHTML( cCodigoCliente, cNomeCliente, cSerieNF, cNumeroNF ) AS CHARACTER
	Local lReturn        AS BOOLEAN
	Local cBodyHTML      AS CHARACTER
	//Local cCodigoCliente AS CHARACTER 
	//Local cNomeCliente   AS CHARACTER 
	//Local cSerieNF       AS CHARACTER 
	//Local cNumeroNF      AS CHARACTER 
	
	DEFAULT cCodigoCliente := ""
	DEFAULT cNomeCliente   := ""
	DEFAULT cSerieNF       := ""
	DEFAULT cNumeroNF      := ""

	lReturn := .T.
	cBodyHTML := ""
	cBodyHTML := '<html xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:w="urn:schemas-microsoft-com:office:word" xmlns:m="http://schemas.microsoft.com/office/2004/12/omml" xmlns="http://www.w3.org/TR/REC-html40"><head>'
	cBodyHTML += '<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
	cBodyHTML += '<meta name="Generator" content="Microsoft Word 15 (filtered medium)">'
	cBodyHTML += '<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}'
	cBodyHTML += 'o\:* {behavior:url(#default#VML);}'
	cBodyHTML += 'w\:* {behavior:url(#default#VML);}'
	cBodyHTML += '.shape {behavior:url(#default#VML);}'
	cBodyHTML += '</style><![endif]--><style><!--'
	cBodyHTML += '/* Font Definitions */'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Wingdings;'
	cBodyHTML += '	panose-1:5 0 0 0 0 0 0 0 0 0;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:"Cambria Math";'
	cBodyHTML += '	panose-1:2 4 5 3 5 4 6 3 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Calibri;'
	cBodyHTML += '	panose-1:2 15 5 2 2 2 4 3 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Verdana;'
	cBodyHTML += '	panose-1:2 11 6 4 3 5 4 4 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:inherit;}'
	cBodyHTML += '/* Style Definitions */'
	cBodyHTML += 'p.MsoNormal, li.MsoNormal, div.MsoNormal'
	cBodyHTML += '	{margin:0cm;'
	cBodyHTML += '	font-size:11.0pt;'
	cBodyHTML += '	font-family:"Calibri",sans-serif;}'
	cBodyHTML += 'a:link, span.MsoHyperlink'
	cBodyHTML += '	{mso-style-priority:99;'
	cBodyHTML += '	color:#0563C1;'
	cBodyHTML += '	text-decoration:underline;}'
	cBodyHTML += 'span.EstiloDeEmail22'
	cBodyHTML += '	{mso-style-type:personal-reply;'
	cBodyHTML += '	font-family:"Calibri",sans-serif;'
	cBodyHTML += '	color:windowtext;}'
	cBodyHTML += '.MsoChpDefault'
	cBodyHTML += '	{mso-style-type:export-only;'
	cBodyHTML += '	font-size:10.0pt;}'
	cBodyHTML += '@page WordSection1'
	cBodyHTML += '	{size:612.0pt 792.0pt;'
	cBodyHTML += '	margin:70.85pt 3.0cm 70.85pt 3.0cm;}'
	cBodyHTML += 'div.WordSection1'
	cBodyHTML += '	{page:WordSection1;}'
	cBodyHTML += '--></style><!--[if gte mso 9]><xml>'
	cBodyHTML += '<o:shapedefaults v:ext="edit" spidmax="1026" />'
	cBodyHTML += '</xml><![endif]--><!--[if gte mso 9]><xml>'
	cBodyHTML += '<o:shapelayout v:ext="edit">'
	cBodyHTML += '<o:idmap v:ext="edit" data="1" />'
	cBodyHTML += '</o:shapelayout></xml><![endif]-->'
	cBodyHTML += '</head>'

	cBodyHTML += '<body lang="PT-BR" link="#0563C1" vlink="#954F72" style="word-wrap:break-word">'
	cBodyHTML += '<div class="WordSection1">'
	cBodyHTML += '<p class="MsoNormal"><o:p>&nbsp;</o:p></p>'
	cBodyHTML += '<p>Prezado cliente <strong><span style="font-family:&quot;Calibri&quot;,sans-serif">' + cCodigoCliente + " - " + cNomeCliente
	cBodyHTML += '</span></strong><o:p></o:p></p>'
	cBodyHTML += '<p>Estamos lhe enviando o boleto referente a nota fiscal de número <strong><span style="font-family:&quot;Calibri&quot;,sans-serif">' + cSerieNF + " " + cNumeroNF + " "
	cBodyHTML += '</span></strong> enviada anteriormente.<o:p></o:p></p>'
	cBodyHTML += '<p>Atenciosamente<o:p></o:p></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US">Em caso de dúvidas entrar em contato:<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<div>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;color:red">DIWIBOM - Distrib. de Prod. Alim. Ltda<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">('
	cBodyHTML += '</span><span style="font-size:10.0pt;color:red">054 3218-3300<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">)'
	cBodyHTML += '</span><span style="font-size:10.0pt;color:red">054 99118-5503<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">+</span><span style="font-size:10.0pt;color:red">&nbsp;&nbsp;&nbsp;'
	cBodyHTML += '<a href="mailto:xxxxxxxxxxxxxxx@diwibom.com.br">financeiro@diwibom.com.br</a><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;color:red">Site: <a href="http://www.diwibom.com.br/">'
	cBodyHTML += '<span style="color:red">www.diwibom.com.br</span></a><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif;color:#1F497D"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif;color:#1F497D"><img border="0" width="110" height="76" style="width:1.1458in;height:.7916in" id="Imagem_x0020_4" src="cid:/workflow/image002.jpg@01D8E3A3.81D73A10">&nbsp;</span><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif">'
	cBodyHTML += '<span style="color:#1F497D">&nbsp;<img border="0" width="92" height="76" style="width:.9583in;height:.7916in" id="Imagem_x0020_2" src="cid:\workflow\image003.jpg@01D8E3A3.81D73A10"></span>&nbsp;<span style="color:#1F497D">&nbsp;&nbsp;<img border="0" width="76" height="76" style="width:.7916in;height:.7916in" id="Imagem_x0020_3" src="cid:image004.png@01D8E3A3.81D73A10"><o:p></o:p></span></span></p>'
	cBodyHTML += '<p class="MsoNormal" style="background:white"><b><span style="font-size:9.0pt;color:#323130;border:none windowtext 1.0pt;padding:0cm">Aviso legal!</span></b><span style="color:#323130"><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal" style="text-align:justify;background:white"><span style="font-size:9.0pt;font-family:inherit;color:#323130;border:none windowtext 1.0pt;padding:0cm">Este e-mail e quaisquer arquivos em anexos transmitidos, de uso exclusivo do destinatï¿½rio'
	cBodyHTML += 'pretendido, podem conter informaï¿½ï¿½es sigilosas, confidenciais, reservadas ou privilegiadas. Se vocï¿½ recebeu este e-mail e/ou qualquer arquivo anexo indevidamente, por favor, avise-nos imediatamente, eliminando-os em seguida de todos os seus bancos de dados.'
	cBodyHTML += 'A utilizaï¿½ï¿½o indevida desta mensagem e arquivos caracteriza desvio de finalidade terminantemente proibido, sendo vedadas suas reproduï¿½ï¿½es, cï¿½pias, transmissï¿½es, encaminhamentos, disseminaï¿½ï¿½es, publicaï¿½ï¿½es, modificaï¿½ï¿½es ou quaisquer outros tipos de utilizaï¿½ï¿½o'
	cBodyHTML += 'sem a prï¿½via e cabï¿½vel autorizaï¿½ï¿½o expressa, caso em que o remetente não assume responsabilidade. O desvio de finalidade implica ilï¿½cito e/ou uso abusivo, com previsï¿½es de garantia do direito do remetente e responsabilidades para o infrator previstas na legislaï¿½ï¿½o'
	cBodyHTML += 'brasileira vigente, em especial na CF 5ï¿½ XII e na LGPD 3ï¿½ e 5ï¿½ X.</span><span style="color:#323130"><o:p></o:p></span></p>'
	cBodyHTML += '</div>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<div>'
	cBodyHTML += '<div style="border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0cm 0cm 0cm">'
	cBodyHTML += '</div>'
	cBodyHTML += '</div>'
	cBodyHTML += '</body>'
	cBodyHTML += '</html>''

Return cBodyHTML

Static Function TituloTemSaldo( cSerieBol, cNotaBol, nSaldo )
	Local lRetorno := .T.
	Local aArea    := FWGetArea()

	nSaldo := GetAdvFVal( "SE1","E1_SALDO", FwXFilial("SE1") + cSerieBol + cNotaBol, 1, 0 )

	// -- So gera boleto com algum valar a pagar,  mesmo que parcial
	If nSaldo <= 0
		lRetorno := .F.
	EndIf

	FWRestArea( aArea )
Return lRetorno

Static Function ClienteEnviaEMail( cSerieBol, cNotaBol, cSA1EnvMail )
	Local lRetorno  := .T.
	Local cTipo     := ""
	Local aCliDados := {}
	Local cBoleto   := ""
	Local aArea     := FWGetArea()

	aCliDados := GetAdvFVal( "SE1", { "E1_TIPO", "E1_CLIENTE", "E1_LOJA", "E1_NUM" }, FwXFilial("SE1") + cSerieBol + cNotaBol, 1, { "", "", "", "" } ) 	
	cTipo     := aCliDados[ 1 ]  
	If cTipo # "NF" .And. cTipo # "DP" .And. cTipo # "FT"
		lRetorno := .F.
	EndIF

	cBoleto := GetAdvFVal( "SA1", "A1_BOLETO", FwXFilial("SA1") + aCliDados[2] + aCliDados[3], 1, "X" ) 	
	If cBoleto  <>  "S"   
		lRetorno := .F.
	EndIf	

	cSA1EnvMail := "Tipo: " + cTipo + " A1_BOLETO: " + cBoleto + " Cliente: " + aCliDados[2] + " Numero: " + aCliDados[4]

	FWRestArea( aArea )
Return lRetorno


/*/{Protheus.doc} MailInformativo
	(long_description)
	@type  Static Function
	@author user
	@since date
	@version version
	@param param, param_type, param_descr
	@return return, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
	/*/
Static Function MailInformativo( cSaldo, cSA1EnvMail, cNotaBol )
Local lRetorno := .T.
Local cMensagem AS CHAR
Local cComCopia AS CHAR 
Local cSubject  AS CHAR
Local cToEmail  AS CHAR
Local cDetalhes AS CHAR
Local lBaseTST  AS BOOLEAN

Local cMsgErrorMail := ""

DEFAULT cArqPDF     := ""

	lBaseTST  := Upper(Alltrim(FWGetTopInfo()[5]))  == "DBP12_TST"
	cComCopia := "luciano.souza@dwtti.com.br"
	cSubject  := "[DIWIBOM] - Envio de Boleto TESTEE - Não atendeu aos requisitos" 
	cToEmail  := "ti@diwibom.com.br"
	lRetorno  := .T.

	cMensagem := "Saldo: [" + cValToChar( nSE1Saldo ) + "]" + CHR(10)+CHR(13) + "  -  Gera Boleto: [" + cSA1EnvMail + "] " + CHR(10)+CHR(13) + "  -  Nota: [" + cNotaBol + "]"

	// -- Para testes quando do uso do ambiente DESENV  ou  base  TESTE
	If (AllTrim( GetEnvServer() ) == "DESENV")  .or.  lBaseTST  .or.  (AllTrim( GetEnvServer() ) == "V33")

		cToEmail := "luciano.souza@dwtti.com.br"
		cSubject := "[DIWIBOM] - Envio de Boleto TESTE - Não atendeu aos requisitos - Desconsiderar" 
	EndIf

	// TSendMail(_cDest, _cCC, _cAssunto,_cMens,_nPorta, _cAnexo) 
	lRetorno := U_TSendMail( cToEmail,  ;
	                         cComCopia, ;
							 cSubject,  ;
	                         cMensagem, ;
							 NIL,       ;
							 NIL,       ;
							 @cMsgErrorMail )

	cDetalhes := "TO: " + cToEmail + " Com Copia: " + cComCopia + " Assunto: " + cSubject + ;
	             " Cliente: " + SA1->A1_COD + " - " + SA1->A1_NOME + " Titulo: " + SF2->F2_SERIE + " - " + SF2->F2_DOC + " Nome arquivo PDF enviado: " + cArqPDF + ;
				 " Erro E-Mail: " + cMsgErrorMail

Return lRetorno


