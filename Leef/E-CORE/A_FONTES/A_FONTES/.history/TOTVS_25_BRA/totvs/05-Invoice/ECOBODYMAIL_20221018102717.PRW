#include "Protheus.ch"



User Function InvMBody(lInterno)
	Local cTxtUS    := ''
	Local cTxtEx   := ''
	Local cTxtLadoLogo := ''
	cTxtUs := ''
	cTxtUs += ' <html>'
	cTxtUs += ' <head>'
	cTxtUs += '     <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cTxtUs += '     <meta charset="utf-8">'
	cTxtUs += ' '
	cTxtUs += '     <style>'
	cTxtUs += '         td#blocoN {'
	cTxtUs += '             border: 0px;'
	cTxtUs += '             font-weight: bold;'
	cTxtUs += '         }'
	cTxtUs += ' '
	cTxtUs += '         table#Fontverdana {'
	cTxtUs += '             border: 0px;'
	cTxtUs += '             font-family: verdana;'
	cTxtUs += '         }'
	cTxtUs += ' '
	cTxtUs += '         td#bloco {'
	cTxtUs += '             border: 0px;'
	cTxtUs += '         }'
	cTxtUs += ' '
	cTxtUs += '         td#blocoA {'
	cTxtUs += '             border: 0px;'
	cTxtUs += '             background-color: yellow;'
	cTxtUs += '         }'
	cTxtUs += ' '
	cTxtUs += '         span#blocoA {'
	cTxtUs += '             border: 0px;'
	cTxtUs += '             background-color: yellow;'
	cTxtUs += '         }'
	cTxtUs += ' '
	cTxtUs += '         td#rodape {'
	cTxtUs += '             color: red;'
	cTxtUs += '             border: 0px;'
	cTxtUs += '             font-style: italic;'
	cTxtUs += '         }'
	cTxtUs += '     </style>'
	cTxtUs += ' </head>'
	cTxtUs += ' '
	cTxtUs += ' <body>'
	cTxtUs += '     <table>'
	cTxtUs += '         <tr>'
//	cTxtUs += '             <td width=20%><img style="width: 181px; height: 74px;" alt="STDT" src="%LOGO%"></TD>'
//	cTxtUs += '             <td width=50%><strong style="font-size: 22px">'+cTxtLadoLogo+'</strong></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '     </table><BR /></BR>'
	cTxtUs += '     <table style="width:80%" id="Fontverdana">'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco">Dear customer,</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '     </table>'
	cTxtUs += '     <br>'
	cTxtUs += '     <table style="width:80%" id="Fontverdana">'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco">Please find attached your e-Core invoice.</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="blocoN">As we are now working 100% remotely, we ask that you please remit digital payment via'
	cTxtUs += '                 ACH/Wire and do not issue paper checks as we cannot guarantee timely delivery.</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <td id="bloco">If you have any queries regarding this invoice, feel free to contact us.</td>'
	cTxtUs += '     </table>'
	cTxtUs += '     <br><br>'
	cTxtUs += '     <table style="width:80%" id="Fontverdana">'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco">Payment Terms:</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco">Please advise us when payment is made by emailing your payment details and invoice'
	cTxtUs += '                 information to billing@e-core.com. Instruct your bank to make the payment in US dollars.</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><span id="blocoA">Full invoice amount must be remitted - any additional fees or tax are your'
	cTxtUs += '                     responsibility.</span></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	if !lInterno
		cTxtUs += '         <tr>'
		cTxtUs += '             <td id="bloco">IMPORTANT:</td>'
		cTxtUs += '         </tr>'
		cTxtUs += '         <tr>'
		cTxtUs += '             <td id="bloco"><br></td>'
		cTxtUs += '         </tr>'
		cTxtUs += '         <tr>'
		cTxtUs += '             <td id="bloco">All incurred charges of the remittance belong to the sender (OUR).</td>'
		cTxtUs += '         </tr>'
		cTxtUs += '         <tr>'
		cTxtUs += '             <td id="bloco">No momento de fechar o contrato de c&acirc;mbio, informar que todas as despesas de banqueiro s&atilde;o por conta do remetente (modalidade OUR - o benefici&aacute;rio dever&aacute; receber o valor integral da invoice).</td>'
		cTxtUs += '         </tr>'
	endif
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="rodape">Please confirm receipt of this email.</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco"><br></td>'
	cTxtUs += '         </tr>'
	cTxtUs += '         <tr>'
	cTxtUs += '             <td id="bloco">Thank you.</td>'
	cTxtUs += '         </tr>'
	cTxtUs += '     </table>'
	cTxtUs += ' </body>'
	cTxtUs += ' </html>'

	cTxtEx := ''
	cTxtEx += ' <html>'
	cTxtEx += ' <head>'
	cTxtEx += '     <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />'
	cTxtEx += '     <meta charset="utf-8">'
	cTxtEx += '     <style>'
	cTxtEx += '         td#blocoN {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '             font-weight: bold;'
	cTxtEx += '         }'
	cTxtEx += '         table#Fontverdana {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '             font-family: verdana;'
	cTxtEx += '         }'
	cTxtEx += '         td#bloco {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '         }'
	cTxtEx += '         td#blocoA {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '             background-color: yellow;'
	cTxtEx += '         }'
	cTxtEx += '         span#blocoA {'
	cTxtEx += '             border: 0px;'
	cTxtEx += '             background-color: yellow;'
	cTxtEx += '         }'
	cTxtEx += '         td#rodape {'
	cTxtEx += '             color: red;'
	cTxtEx += '             border: 0px;'
	cTxtEx += '             font-style: italic;'
	cTxtEx += '         }'
	cTxtEx += '     </style>'
	cTxtEx += ' </head>'
	cTxtEx += ' <body>'
	cTxtEx += '     <table>'
	cTxtEx += '         <tr>'
	//cTxtEx += '             <td width=20%><img style="width: 181px; height: 74px;" alt="STDT" src="%LOGO%"></TD>'
	//cTxtEx += '             <td width=50%><strong style="font-size: 22px">'+cTxtLadoLogo+'</strong></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '     </table><BR /></BR>'
	cTxtEx += '     <table style="width:80%" id="Fontverdana">'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">Dear customer,</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '     </table>'
	cTxtEx += '     <br>'
	cTxtEx += '     <table style="width:80%" id="Fontverdana">'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">Please find attached your e-Core invoice.</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="blocoN">As we are now working 100% remotely, we ask that you please remit digital payment via
	cTxtEx += '                 ACH/Wire and do not issue paper checks as we cannot guarantee timely delivery.</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <td id="bloco">If you have any queries regarding this invoice, feel free to contact us.</td>'
	cTxtEx += '     </table>'
	cTxtEx += '     <br><br>'
	cTxtEx += '     <table style="width:80%" id="Fontverdana">'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">Payment Terms:</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">Please advise us when payment is made by emailing your payment details and invoice'
	cTxtEx += ' information to billing@e-core.com. Instruct your bank to make the payment in US dollars.</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><span id="blocoA">Full invoice amount must be remitted - any additional fees or tax are your responsibility.</span></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">IMPORTANT:</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">All incurred charges of the remittance belong to the sender (OUR).</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">No momento de fechar o contrato de c&acirc;mbio, informar que todas as despesas de banqueiro s&atilde;o por conta do remetente (modalidade OUR - o benefici&aacute;rio dever&aacute; receber o valor integral da invoice).</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="rodape">Please confirm receipt of this email.</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco"><br></td>'
	cTxtEx += '         </tr>'
	cTxtEx += '         <tr>'
	cTxtEx += '             <td id="bloco">Thank you.</td>'
	cTxtEx += '         </tr>'
	cTxtEx += '     </table>'
	cTxtEx += ' </body>'
	cTxtEx += ' </html>'
Return(iif(lInterno,cTxtUS,cTxtEx))

USer function LfLerA(cArqLer)
	Local oFile
	Local cMesRet   := ''
	Local cTxtRet   := ''
	default cArqLer := ''
	if len(alltrim(cArqLer))  == 0
		cMesRet += "Arquivo npara leitura não foi informado" + CRLF
	else
		if !(File(cArqLer))
			cMesRet+= "Arquivo: " + cArqLer + CRLF
			cMesRet+= "Nao foi possivel encontrado." + CRLF

		else
			oFile := FWFileReader():New(cArqLer)
			if (oFile:Open())
				cTxtRet := oFile:FullRead() // EFETUA A LEITURA DO ARQUIVO
        /*
		while (oFile:hasLine())
			cTxtRet+=oFile:GetLine()
		end
        */
			else
				cMesRet+= "Arquivo: " + cArqLer + CRLF
				cMesRet+= "Nao foi possivel abrir o arquivo." + CRLF
				cMesRet+= "Erro: "+ cValToChar( FError() ) + CRLF
			endif
			oFile:Close()
		endif
	endif
return(cTxtRet)



/*
Prezado cliente, 

Segue em anexo a Nota Fiscal N° XXXX/XX, junto com os dados bancários para pagamento. 

Abaixo segue detalhes do pagamento:
 
Valor Bruto:      R$      X.XXX,XX
(-) Impostos:     R$        XXX,XX (1,5% de IR, 0,65% de PIS, 3% de COFINS 1,00% de CSLL  / Total: 6,15%)
Total a Pagar:    R$      X.XXX,XX

Forma de Pagamento: Depósito, Parcela única

Vencimento: XX/XX/XXXX

Favor confirmar o recebimento deste e-mail.

Dados Bancários MLV
Banco: Banco Santander (033)
Agência: 3834
Conta Corrente: 130042095
CNPJ: 15.111.904/0001-61
Chave PIX: 15111904000161
Razão Social: MLV PRODUTOS E SERVICOS EM TECNOLOGIA DA INFORMACA

Dados Bancários e-Core Soluções em TI
Banco: Banco Santander (033)
Agência: 2090
Conta Corrente: 13001419-4
CNPJ: 03.182.155/0001-84
Chave PIX: 03182155000184
Razão Social: E-CORE SOLUÇÕES EM TECNOLOGIA DA INFORMAÇÃO LTDA

Qualquer dúvida, estou à disposição.

/*
Em anexo preciso ir o XML da Nota Fiscal e o PDF da Nota;
Na Linha "Impostos" a mensagem que vai aparecer depende do valor dos impostos. Por exemplo se a soma dos valores forem maior que R$ 0,00, após o valor do impostos deve aparecer a mensagem " (1,5% de IR, 0,65% de PIS, 3% de COFINS 1,00% de CSLL  / Total: 6,15%)  " conforme modelo que enviei. Porém se o valor de impostos for igual a R$ 0,00, dai a precisa mostrar a mensagem " (Operação Isenta de retenções)  "
v/ No modelo eu coloquei os dados da MLV e o da e-Core BR, mas no corpo do email só vai os dados da base da Nota Fiscal;
v/ Se possivel, ter como escolher qual será o título do email, pois alguns clientes nos pedem um título especifico no e-mail;
Endereço de envio dos email, acredito que vamos pegar dos campos A1_EMAIL + E1_MAILCOB;
v/ Se possivel, deixar como padrão que os email serão enviados com cópia da billing@e-core.com e comercial@e-core.com;
*/

/*
Char	Dec	Hex	Entity	Name
 	160	00A0	&nbsp;	NO-BREAK SPACE
¡	161	00A1	&iexcl;	INVERTED EXCLAMATION MARK
¢	162	00A2	&cent;	CENT SIGN
£	163	00A3	&pound;	POUND SIGN
¤	164	00A4	&curren;	CURRENCY SIGN
¥	165	00A5	&yen;	YEN SIGN
¦	166	00A6	&brvbar;	BROKEN BAR
§	167	00A7	&sect;	SECTION SIGN
¨	168	00A8	&uml;	DIAERESIS
©	169	00A9	&copy;	COPYRIGHT SIGN
ª	170	00AA	&ordf;	FEMININE ORDINAL INDICATOR
«	171	00AB	&laquo;	LEFT-POINTING DOUBLE ANGLE QUOTATION MARK
¬	172	00AC	&not;	NOT SIGN
­	173	00AD	&shy;	SOFT HYPHEN
®	174	00AE	&reg;	REGISTERED SIGN
¯	175	00AF	&macr;	MACRON
°	176	00B0	&deg;	DEGREE SIGN
±	177	00B1	&plusmn;	PLUS-MINUS SIGN
²	178	00B2	&sup2;	SUPERSCRIPT TWO
³	179	00B3	&sup3;	SUPERSCRIPT THREE
´	180	00B4	&acute;	ACUTE ACCENT
µ	181	00B5	&micro;	MICRO SIGN
¶	182	00B6	&para;	PILCROW SIGN
·	183	00B7	&middot;	MIDDLE DOT
¸	184	00B8	&cedil;	CEDILLA
¹	185	00B9	&sup1;	SUPERSCRIPT ONE
º	186	00BA	&ordm;	MASCULINE ORDINAL INDICATOR
»	187	00BB	&raquo;	RIGHT-POINTING DOUBLE ANGLE QUOTATION MARK
¼	188	00BC	&frac14;	VULGAR FRACTION ONE QUARTER
½	189	00BD	&frac12;	VULGAR FRACTION ONE HALF
¾	190	00BE	&frac34;	VULGAR FRACTION THREE QUARTERS
¿	191	00BF	&iquest;	INVERTED QUESTION MARK
À	192	00C0	&Agrave;	LATIN CAPITAL LETTER A WITH GRAVE
Á	193	00C1	&Aacute;	LATIN CAPITAL LETTER A WITH ACUTE
Â	194	00C2	&Acirc;	LATIN CAPITAL LETTER A WITH CIRCUMFLEX
Ã	195	00C3	&Atilde;	LATIN CAPITAL LETTER A WITH TILDE
Ä	196	00C4	&Auml;	LATIN CAPITAL LETTER A WITH DIAERESIS
Å	197	00C5	&Aring;	LATIN CAPITAL LETTER A WITH RING ABOVE
Æ	198	00C6	&AElig;	LATIN CAPITAL LETTER AE
Ç	199	00C7	&Ccedil;	LATIN CAPITAL LETTER C WITH CEDILLA
È	200	00C8	&Egrave;	LATIN CAPITAL LETTER E WITH GRAVE
É	201	00C9	&Eacute;	LATIN CAPITAL LETTER E WITH ACUTE
Ê	202	00CA	&Ecirc;	LATIN CAPITAL LETTER E WITH CIRCUMFLEX
Ë	203	00CB	&Euml;	LATIN CAPITAL LETTER E WITH DIAERESIS
Ì	204	00CC	&Igrave;	LATIN CAPITAL LETTER I WITH GRAVE
Í	205	00CD	&Iacute;	LATIN CAPITAL LETTER I WITH ACUTE
Î	206	00CE	&Icirc;	LATIN CAPITAL LETTER I WITH CIRCUMFLEX
Ï	207	00CF	&Iuml;	LATIN CAPITAL LETTER I WITH DIAERESIS
Ð	208	00D0	&ETH;	LATIN CAPITAL LETTER ETH
Ñ	209	00D1	&Ntilde;	LATIN CAPITAL LETTER N WITH TILDE
Ò	210	00D2	&Ograve;	LATIN CAPITAL LETTER O WITH GRAVE
Ó	211	00D3	&Oacute;	LATIN CAPITAL LETTER O WITH ACUTE
Ô	212	00D4	&Ocirc;	LATIN CAPITAL LETTER O WITH CIRCUMFLEX
Õ	213	00D5	&Otilde;	LATIN CAPITAL LETTER O WITH TILDE
Ö	214	00D6	&Ouml;	LATIN CAPITAL LETTER O WITH DIAERESIS
×	215	00D7	&times;	MULTIPLICATION SIGN
Ø	216	00D8	&Oslash;	LATIN CAPITAL LETTER O WITH STROKE
Ù	217	00D9	&Ugrave;	LATIN CAPITAL LETTER U WITH GRAVE
Ú	218	00DA	&Uacute;	LATIN CAPITAL LETTER U WITH ACUTE
Û	219	00DB	&Ucirc;	LATIN CAPITAL LETTER U WITH CIRCUMFLEX
Ü	220	00DC	&Uuml;	LATIN CAPITAL LETTER U WITH DIAERESIS
Ý	221	00DD	&Yacute;	LATIN CAPITAL LETTER Y WITH ACUTE
Þ	222	00DE	&THORN;	LATIN CAPITAL LETTER THORN
ß	223	00DF	&szlig;	LATIN SMALL LETTER SHARP S
à	224	00E0	&agrave;	LATIN SMALL LETTER A WITH GRAVE
á	225	00E1	&aacute;	LATIN SMALL LETTER A WITH ACUTE
â	226	00E2	&acirc;	LATIN SMALL LETTER A WITH CIRCUMFLEX
ã	227	00E3	&atilde;	LATIN SMALL LETTER A WITH TILDE
ä	228	00E4	&auml;	LATIN SMALL LETTER A WITH DIAERESIS
å	229	00E5	&aring;	LATIN SMALL LETTER A WITH RING ABOVE
æ	230	00E6	&aelig;	LATIN SMALL LETTER AE
ç	231	00E7	&ccedil;	LATIN SMALL LETTER C WITH CEDILLA
è	232	00E8	&egrave;	LATIN SMALL LETTER E WITH GRAVE
é	233	00E9	&eacute;	LATIN SMALL LETTER E WITH ACUTE
ê	234	00EA	&ecirc;	LATIN SMALL LETTER E WITH CIRCUMFLEX
ë	235	00EB	&euml;	LATIN SMALL LETTER E WITH DIAERESIS
ì	236	00EC	&igrave;	LATIN SMALL LETTER I WITH GRAVE
í	237	00ED	&iacute;	LATIN SMALL LETTER I WITH ACUTE
î	238	00EE	&icirc;	LATIN SMALL LETTER I WITH CIRCUMFLEX
ï	239	00EF	&iuml;	LATIN SMALL LETTER I WITH DIAERESIS
ð	240	00F0	&eth;	LATIN SMALL LETTER ETH
ñ	241	00F1	&ntilde;	LATIN SMALL LETTER N WITH TILDE
ò	242	00F2	&ograve;	LATIN SMALL LETTER O WITH GRAVE
ó	243	00F3	&oacute;	LATIN SMALL LETTER O WITH ACUTE
ô	244	00F4	&ocirc;	LATIN SMALL LETTER O WITH CIRCUMFLEX
õ	245	00F5	&otilde;	LATIN SMALL LETTER O WITH TILDE
ö	246	00F6	&ouml;	LATIN SMALL LETTER O WITH DIAERESIS
÷	247	00F7	&divide;	DIVISION SIGN
ø	248	00F8	&oslash;	LATIN SMALL LETTER O WITH STROKE
ù	249	00F9	&ugrave;	LATIN SMALL LETTER U WITH GRAVE
ú	250	00FA	&uacute;	LATIN SMALL LETTER U WITH ACUTE
û	251	00FB	&ucirc;	LATIN SMALL LETTER U WITH CIRCUMFLEX
ü	252	00FC	&uuml;	LATIN SMALL LETTER U WITH DIAERESIS
ý	253	00FD	&yacute;	LATIN SMALL LETTER Y WITH ACUTE
þ	254	00FE	&thorn;	LATIN SMALL LETTER THORN
ÿ	255	00FF	&yuml;*/



	
	 <html>
	 <head>
	     <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	     <meta charset="utf-8">
	     <style>
	         td#blocoN {
	             border: 0px;
	             font-weight: bold;
	         }
	         table#Fontverdana {
	             border: 0px;
	             font-family: verdana;
	         }
	         td#bloco {
	             border: 0px;
	         }
	         td#blocoA {
	             border: 0px;
	             background-color: yellow;
	         }
	         span#blocoA {
	             border: 0px;
	             background-color: yellow;
	         }
	         td#rodape {
	             color: red;
	             border: 0px;
	             font-style: italic;
	         }
	     </style>
	 </head>
	 <body>
	     <table>
	         <tr>
	 '             <td width=20%><img style="width: 181px; height: 74px;" alt="STDT" src="%LOGO%"></TD>
	 '             <td width=50%><strong style="font-size: 22px">'+cTxtLadoLogo+'</strong></td>
	         </tr>
	     </table><BR /></BR>
	     <table style="width:80%" id="Fontverdana">
	         <tr>
	             <td id="bloco">Dear customer,</td>
	         </tr>
	     </table>
	     <br>
	     <table style="width:80%" id="Fontverdana">
	         <tr>
	             <td id="bloco">Please find attached your e-Core invoice.</td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="blocoN">As we are now working 100% remotely, we ask that you please remit digital payment vi
	                 ACH/Wire and do not issue paper checks as we cannot guarantee timely delivery.</td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <td id="bloco">If you have any queries regarding this invoice, feel free to contact us.</td>
	     </table>
	     <br><br>
	     <table style="width:80%" id="Fontverdana">
	         <tr>
	             <td id="bloco">Payment Terms:</td>
	         </tr>
	         <tr>
	             <td id="bloco">Please advise us when payment is made by emailing your payment details and invoice
	 information to billing@e-core.com. Instruct your bank to make the payment in US dollars.</td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco"><span id="blocoA">Full invoice amount must be remitted - any additional fees or tax are your responsibility.</span></td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco">IMPORTANT:</td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco">All incurred charges of the remittance belong to the sender (OUR).</td>
	         </tr>
	         <tr>
	             <td id="bloco">No momento de fechar o contrato de c&acirc;mbio, informar que todas as despesas de banqueiro s&atilde;o por conta do remetente (modalidade OUR - o benefici&aacute;rio dever&aacute; receber o valor integral da invoice).</td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="rodape">Please confirm receipt of this email.</td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco"><br></td>
	         </tr>
	         <tr>
	             <td id="bloco">Thank you.</td>
	         </tr>
	     </table>
	 </body>
	 </html>
