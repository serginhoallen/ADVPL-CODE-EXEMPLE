#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CBRR010   ºAutor  ³Carlos Galimberti   º Data ³  10/25/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Notifica por e-mail os Pedidos de Compra Pendentes de      º±±
±±º          ³ Liberação                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACOM                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CBRR010()

local cMailRespo := getMv("MV_XERESP",,"marcelo.almeida@triunfoconcebra.com.br")

RpcSetType(3) 
RpcSetEnv("01", "01",,,"SX6")

//CRLF :=  CHR(13)+CHR(10)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca parametros                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMailConta	:= GETMV("MV_EMCONTA") //Conta utilizada p/envio do email
	cMailServer	:= GETMV("MV_RELSERV")    //Server 
	cMailSenha	:= GETMV("MV_EMSENHA")

/*		--³ Controle de Aprovacao : CR_STATUS -->                ³
		--³ 01 - Bloqueado p/ sistema (aguardando outros niveis) ³
		--³ 02 - Aguardando Liberacao do usuario                 ³
		--³ 03 - Pedido Liberado pelo usuario                    ³
		--³ 04 - Pedido Bloqueado pelo usuario                   ³
		--³ 05 - Pedido Liberado por outro usuario               ³
	
*/


cAliasTMP :=  "QryPC"

BEGINSQL ALIAS cAliasTMP

SELECT C7_NUM,C7_ITEM,C7_DATPRF,C7_PRECO,C7_TOTAL-C7_VLDESC,C7_DESCRI, C7_OBS,C7_EMISSAO, CR_USER, A2_NOME FROM %table:SC7% SC7,%table:SCR% SCR, %table:SA2% SA2
WHERE C7_NUM = CR_NUM 
AND C7_FILIAL = CR_FILIAL 
AND C7_QUANT > C7_QUJE 
AND SC7.%notdel% 
AND C7_CONAPRO <> 'L' 
AND SCR.%notdel%
AND SA2.%notdel%
AND CR_STATUS = '02'               
AND A2_FILIAL = '  '
AND A2_COD = C7_FORNECE
AND A2_LOJA = C7_LOJA
ORDER BY CR_USER,C7_DATPRF

ENDSQL          

DBSelectArea(cAliasTMP)
While !eof()

	aPC   := {}                                                            
	cUser := CR_USER
	While !eof() .and. cUser == CR_USER 
	    aadd(aPC, {C7_NUM,C7_ITEM,C7_DATPRF,C7_PRECO,C7_TOTAL,C7_DESCRI,A2_NOME}) 
		DBSkip()
	Enddo           
	PswOrder(1)
	PswSeek(cUser,.t.)
	aRet := PswRet()
	
	cMail := aRet[1,14]
	Gera_email(aPC,cMail,aRet)        
Enddo	
qrypc->(DBCloseArea())
RPCClearEnv()
Return

Static Function Gera_email(aPedidos,cUser,aRet)
	cHtml :=	'<?xml version="1.0" encoding="iso-8859-1"?>'
	cHtml +=	'<!doctype html public "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">'
	cHtml +=	'<html>'
    cHtml +=   '<head>'  
   //	cHtml += 		'<H3 font="arial" color="black">Mensagem Automatica: Este e-mail de notificacao realiza efetua sobre os pedidos de compra pendentes de liberacao</H3>' + CRLF
	cHtml += 		'<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">' 
	cHtml += 		'<link rel="stylesheet" href="css/rhonline.css" type="text/css">' 
	cHtml += '<style>'
	cHtml += 'table, th, td {'
    cHtml += 'border: 1px solid black;'
    cHtml += 'border-collapse: collapse;'
	cHtml += '} '
	cHtml += 'th, td { '
	cHtml += 'padding: 5px; '
	cHtml += '} '
	cHtml += '</style> '
	cHtml += 	'</head>' 
	cHtml += 	'<body bgcolor="#FFFFFF" text="#000000" font="arial"> Prezado(a) ' + aRet[1,4] + ", " + 'Você está recebendo uma notificacao dos pedidos de compra pendentes de aprovação. Convidamos a entrar no ERP para realizar a análise do(s) pedido(s) de compra que segue(m) abaixo: '
  	//cHtml += 		'<Table width="515" border="0" cellspacing="0" cellpadding="0">'


	//Separador
	cHtml +=			"<TABLE style= '120%'>"
	cHtml +=				"<TBODY>" 
	cHtml +=					"<TR>" 
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Pedido" + '</b></font></td>'
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Item" + '</b></font></td>'
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Data de Entrega" + '</b></font></td>' 
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Preço" + '</b></font></td>' 
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Total" + '</b></font></td>' 
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Descrição" + '</b></font></td>' 
	cHtml += 					'<td align="left"><font face="Arial" size="02" color="#000033"><b>' + "Fornecedor" + '</b></font></td>' 
	//cHtml += 					'<td align="right"><font face="Arial" size="02" color="#000082"><b>' + "Observacao" + '</b></font></td>' 
	//cHtml += 					'<td>&nbsp;</td>'
	cHtml +=	 				"</TR>" 
//	cHtml +=				"</TBODY>" 
//	cHtml +=			"</TABLE>"

//	cHtml +=			"<TABLE border='1' width='100%' cellpadding='0' cellspacing='0' style='border-collapse: collapse' bordercolor='#111111' width='100%' id='AutoNumber1'>" 
//	cHtml +=				"<TBODY>"
     
	dbselectArea(cAliasTMP)         
	
	For n1 := 1 to Len(aPedidos)

		cNum    := qrypc->C7_NUM
		cItem   := qrypc->C7_ITEM
		cDatPRF := qrypc->C7_DATPRF
	    cHtml +=					"<TR>" //+ CRLF
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + aPedidos[n1,1]+ '</font></td>'
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + aPedidos[n1,2] + '</font></td>'
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + DTOC(STOD(aPedidos[n1,3])) + '</font></td>' 
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + Transform(aPedidos[n1,4],"@E 999,999.999.99") + '</font></td>' 
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + Transform(aPedidos[n1,5],"@E 999,999,999.99") + '</font></td>' 
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + aPedidos[n1,6] + '</font></td>' 
	    cHtml += 					'<td align="left" border="1"><font face="Arial" size="02" color="#000000">' + aPedidos[n1,7] + '</font></td>' 
//	    cHtml += 					'<td align="right"><font face="Arial" size="02" color="#000082"><b>' + qrypc->C7_OBS + '</b></font></td>' 
	//cHtml += 					'<td>&nbsp;</td>'
	    cHtml +=	 				"</TR>" //+ CRLF
	Next
            
	cHtml +=				"</TBODY>" + CRLF

	cHtml += 		'</TABLE>' + CRLF
  //	cHtml += 		'<p align="right"><a href="javascript:self.print()"><img src="imagens/imprimir.gif" width="90" height="28" hspace="20" border="0"></a></p>' + CRLF
	cHtml += 	'</body>' + CRLF
	cHtml += 	'<body font-"arial"> <b> IMPORTANTE:</b> Esta mensagem foi gerada automaticamente, portanto não há necessidade de responder ao remetente. Caso tenha recebido por engano avisem-nos através do número (62)3623-8989 ou pelo e-mail: '+cMailRespo+'. (CBRR010)' + CRLF
	cHtml += '</html>' + CRLF
    
	lEnvioOK := GPEMail("**Pedidos de Compra a Liberar**",cHtml,cmail)  
Return