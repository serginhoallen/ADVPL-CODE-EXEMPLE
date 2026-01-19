#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MT094END   ºAutor  ³ Diego BUeno             º Data ³    27/10/2017 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ O ponto de entrada MT094END permite que seja considerada a Filial   º±±
±±º          ³ na rotina de Liberação de Documentos.O mesmo não possui parâmetros  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºO ponto de entrada MT094END trás as seguintes informações: Número do Documento, º±±
±±ºTipo do Documento, Operação que está sendo executada (Aprovação, Transferência  º±±
±±ºe/ou Superior) e filial do documento com controle de alçadas, para serem usadas º±±
±±ºconforme necessidade do usuário. O mesmo não possui retorno e tem por finalidadeº±±
±±ºsomente mostrar as informações.												   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³CHAMADO/REQ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|            |          |           |                                            |±±
±±|            |          |           |                                            |±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
User Function MT094END()
	local aArea := getArea()
	Local cDocto    := PARAMIXB[1] 		//Número do Documento
	Local cTipo    := PARAMIXB[2]		//Tipo do documento (PC, NF, SA, IP, AE)
	Local nOpc        := PARAMIXB[3]	//Operação a ser executada (1-Aprovar, 2-Estornar, 3-Aprovar pelo Superior, 4-Transferir para Superior, 5-Rejeitar, 6-Bloquear)
	Local cFilDoc := PARAMIXB[4]		//Filial do documento
	local lEnvFor := getMv("MV_XENVFOR",,.F.) //Habilita o envio automatico de e-mail apos aprovacao completa
	local lLeadTime := getmv("MV_XLTIME",,.F.)
	/** Funcoes de controle do ConcebraPro / Jopy */
	//u_GwMTA097S()

	//Se parametro solicitacao emergencial ativado e pedido e emergencial e o pedido estiver completamente aprovado.
	if  alltrim(cTipo) == iif(GetMv("MV_APRPCEC",,.F.),'IP','PC')  .AND. u_fTudoLiberado(cFilDoc,cDocto,cTipo)

		fWorkFlow(cFilDoc,alltrim(cDocto),nOpc)

		//Aprovar documento
		if nOpc == 1
			//Escrever informacoes de LeadTime
			if lLeadTime
				u_fLeadTime("SCR")
			endif
			//Enviar espelho do pedido para o fornecedor
			if lEnvFor
				dbSelectArea("SC7")
				SC7->(dbSetOrder(1))
				If SC7->(dbSeek(cFilDoc+alltrim(cDocto)))
					cAlias := "SC7"
					nReg := SC7->(Recno())
					nOpcx := 0
					cCCusto := SC7->C7_CC


					u_fEnvFor(cAlias,nReg,nOpcx)

				endif

			endif

			u_fGrvCond(cFilDoc, cDocto,SC7->C7_FORNECE, SC7->C7_LOJA,1)
		endif

		


	endif
	
	//Enviar para os outros aprovadores, quando pedido for aprovado
	if  alltrim(cTipo) == iif(GetMv("MV_APRPCEC",,.F.),'IP','PC') .and. (nOpc == 1 .or. nOpc == 3 .or. nOpc == 4 )
		fEnvApr(cFilDoc,alltrim(cDocto))
	endif
	restArea(aArea)
Return



/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWorkFlow  ¦ Autor ¦ Joao Elso  ¦ Data ¦ 2018/08/08   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Funcao para enviar workflow aprovacao pedido emergencial   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fWorkFlow(gwFil,cPedido,nOpc)
	local cEmails := ""
	local aItens := {}
	local xCount := 1
	Local cEoL  := chr(13) + chr(10)
	Local cAssunto := ""
	Local EmailApro := ""
	local cEmissao := sToD("")
	local nTotal := 0
	local cStatus := ""
	local lSCEme := getmv("MV_XSCEME",,.F.)
	local cEvento := ""
	local cEmerg := "Normal"



	DbSelectArea("SAN")
	SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

	if SAN->(DbSeek(xFilial("SAN") + '997' )) // 997 é o evento customizado APROVACAO/REJEICAO
		cEvento := "Evento 997 Aprovacao/Rejeicao PC."

		while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + '997'
			cEmails += AllTrim(UsrRetMail(SAN->AN_USER)) + ';'
			SAN->(DbSkip())
		enddo


	endif



	DbSelectArea("SC7")
	SC7->(DbSetOrder(1))//C7_FILIAL, C7_NUM, C7_ITEM, C7_SEQUEN, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_



	if SC7->(DbSeek(gwFil + alltrim(cPedido)))

		//Pedido de compras emergencial
		if SC7->C7_XTPSOLI == '2' .AND. lSCEme
			cEmerg := "Emergencial"
		endif

		// Obtem o e-mail do Comprador
		if ! AllTrim(UsrRetMail(SC7->C7_USER)) $ cEmails
			cEmails += AllTrim(UsrRetMail(SC7->C7_USER))+";"
		endif

		while SC7->(C7_FILIAL + alltrim(C7_NUM) ) == gwFil + alltrim(cPedido)

			cFilSoc := SC7->C7_FILIAL
			cNumSoc := SC7->C7_NUMSC
			cIteSoc := SC7->C7_ITEMSC

			if SC1->(DbSeek(cFilSoc+cNumSoc+cIteSoc))
				EmailSolic := alltrim(UsrRetMail(SC1->C1_USER))
				if !(EmailSolic $ cEmails)
					cEmails += EmailSolic + ';'
				endif
			endif

			cEmissao := SC7->C7_EMISSAO
			aAdd(aItens,{SC7->C7_PRODUTO,SC7->C7_DESCRI,SC7->C7_QUANT,SC7->C7_DATPRF,SC7->C7_OBS,SC7->C7_CC,SC7->C7_RATEIO,SC7->C7_PRECO,SC7->C7_TOTAL})
			nTotal += SC7->C7_TOTAL
			SC7->(DbSkip())
		enddo
	endif

	if nOpc == 1
		cAssunto := "Aprovação - Pedido de Compras "+cEmerg+": Filial: "+gwFil+" Numero: "+alltrim(cPedido)

		cStatus := "Aprovado"


	elseif nOpc == 5
		cAssunto := "Rejeição - Pedido de Compras "+cEmerg+": Filial: "+gwFil+" Numero: "+alltrim(cPedido)
		cStatus := "Rejeitado"
	endif

	cHtml := '<html> '+cEoL
	cHtml += '<head> '+cEoL
	cHtml += '<meta name=Title content=""> '+cEoL
	cHtml += '<meta name=Keywords content=""> '+cEoL
	cHtml += '<meta http-equiv=Content-Type content="text/html; charset=macintosh"> '+cEoL
	cHtml += '<style>'+cEoL
	cHtml += 'table, th, td {'+cEoL
	cHtml += 'border: 1px solid black;'+cEoL
	cHtml += 'border-collapse: collapse;'+cEoL
	cHtml += '} '+cEoL
	cHtml += 'th, td { '+cEoL
	cHtml += 'padding: 5px; '+cEoL
	cHtml += '} '+cEoL
	cHtml += '</style> '+cEoL
	cHtml += '</head> '+cEoL
	cHtml += "<body lang=PT-BR style='tab-interval:36.0pt'> "+cEoL
	cHtml += '<div> '+cEoL
	cHtml += ' '+cEoL
	cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEoL
	cHtml += '<br> '+cEoL

	cHtml += "<section> "+cEoL
	cHtml += "<table style= '120%'> "+cEoL
	cHtml += "<tbody> "+cEoL
	cHtml += "<tr> "+cEoL

	cHtml += '<td><b>Filial</b></td>'+cEoL
	cHtml += '<td>'+gwFil + '</td> '+cEoL

	cHtml += '<td><b>Número Pedido</b></td>'+cEoL
	cHtml += '<td>'+cPedido+ '</td> '+cEoL

	cHtml += '<td><b>Tipo do Pedido</b></td>'+cEoL
	cHtml += '<td>'+cEmerg+ '</td> '+cEoL

	cHtml += "</tr> "+cEoL

	cHtml += "<tr> "+cEoL
	cHtml += "<td><b>Status</b></td>"+cEoL
	cHtml += "<td>"+cStatus+"</td>"+cEoL
	cHtml += '<td><b>Data de Emissao da PC</b></td>' +cEoL
	cHtml += '<td>'+DTOC(cEmissao)+ '</td> '+cEoL

	cHtml += "</tr> "+cEoL
	cHtml += "</tbody> "+cEoL
	cHtml += "</table> "+cEoL
	cHtml += "</section>"+cEoL



	for xCount := 1 to len(aItens)
		cHtml +="<p>Item "+cValtoChar(xCount)+"</p>"

		cHtml += "<section> "+cEoL
		cHtml += "<table style= '120%'> "+cEoL
		cHtml += "<tbody> "+cEoL

		cHtml += "<tr> "+cEoL
		cHtml += "<td><b>Cod Produto</b></td> "+cEoL
		cHtml += "<td><b>Desc: </b></td> "+cEoL
		cHtml += "<td><b>Quantidade </b></td> "+cEoL
		cHtml += '<td><b>Preço Unit</b></td>'+cEoL
		cHtml += '<td><b>Total Item</b></td>'+cEoL
		cHtml += '<td><b>Data prev. da Necessidade</b></td>'+cEoL
		cHtml += '<td><b>Observação</td></b>' +cEoL
		cHtml += '<td><b>Centro de Custo</b></td>' +cEoL
		cHtml += "</tr>"+cEoL

		cHtml += "<tr>"+cEoL
		cHtml += "<td>"+alltrim(aItens[xCount][1])+"</td> "+cEoL
		cHtml += '<td>'+alltrim(aItens[xCount][2]) +"</td>"+cEoL
		cHtml += "<td>"+alltrim(TRANSFORM(aItens[xCount][3],X3Picture("C1_QUANT")))+"</td>"+cEoL
		cHtml += '<td>'+TRANSFORM(aItens[xCount][8],"@E 999,999,999.99")+'</td>'+cEoL
		cHtml += '<td>'+TRANSFORM(aItens[xCount][9],"@E 999,999,999.99")+'</td> '+cEoL
		cHtml += '<td>'+DTOC(aItens[xCount][4])+'</td>'+cEoL
		cHtml += '<td>' +alltrim(aItens[xCount][5])+ '</td> '+cEoL
		cHtml += '<td>'+iif(alltrim(aItens[xCount][7]) == '2',;
			alltrim(aItens[xCount][6]) + ' - '+ alltrim(Posicione('CTT',1,xFilial('CTT')+cValtoChar(aItens[xCount][6]),'CTT_DESC01')),;
			' Item com Rateio de Centro de Custo.' )+'</td>' +cEoL
		cHtml += "</tr>"+cEoL

		cHtml += "</tbody> "+cEoL
		cHtml += "</table> "+cEoL
		cHtml += "</section>"+cEoL
		cHtml += '<br> '+cEoL
	next xCount

	cHtml += '<br> '+cEoL

	cHtml += '<p><b>Total Pedido: '+TRANSFORM(nTotal,"@E 999,999,999.99")+'</b></p>'+cEoL

	cHtml += '<br> '+cEoL
	cHtml += '<p><o:p>&nbsp;</o:p></p> '+cEoL
	cHtml += ' '+cEoL
	cHtml += "<i >E-mail enviado automaticamento. Não há necessidade de resposta. "+cEvento+" (MT094END) "+cEoL
	cHtml += '</i> '+cEoL
	cHtml += ' '+cEoL
	cHtml += '</div> '+cEoL
	cHtml += ' '+cEoL
	cHtml += '</body> '+cEoL
	cHtml += '</html> '+cEoL


	EmailApro := u_fEmailApro(gwFil,cPedido)
	cEmails += EmailApro + ';'

	u_sendMail(cEmails,"",cAssunto,cHtml)

return


static function fEnvApr(_cFilial,_cNum)

	Local aArea  							:= GetArea()
	local aAreaSC7   						:= SC7->(GetArea())
	local cCC	     						:= ""//Dados para WorkFlow.
	local cAssunto	 						:= ""//Dados para WorkFlow.
	local cBody 							:= ""//Dados para WorkFlow.
	local cFile								:= ""//Dados para WorkFlow.
	local cBcc								:= GetMv("MV_XEMALT",,"")//Usuarios, que vão receber e-mails,Adicionais. separados por ponto e virgula.
	Local cSituacao						    := ''
	local lSCEme := getmv("MV_XSCEME",,.F.)
	local cEmerg := "Normal"
	local cMailRespo := getMv("MV_XERESP",,"marcelo.almeida@triunfoconcebra.com.br")
	local cEvento := ""
	default _cNum 	 						:= ""
	default _cFilial 						:= ""

	SC7->(DbSelectArea("SC7"))
	SC7->(DbSetOrder(1))
	SC7->(DbGotop())
	if SC7->(DbSeek(_cFilial+_cNum))

		if SC7->C7_XTPSOLI == '2' .AND. lSCEme
			cEmerg := "Emergencial"
		endif

		nAprovacao := 1
		cCC := U_fEmailApro(_cFilial,_cNum,,nAprovacao) // Obtem os e-mails dos Aprovadores

		cAssunto += SC7->C7_FILIAL + "/" + SC7->C7_NUM + " - Aprovação Pedido de Compras "  + cEmerg
		cSituacao := " <td style = ' font-size: 150%; color: blue' >Pedido aguardando aprovação</td> "

		cBody	 := " <html> "
		cBody	 += " <head> "
		cBody	 += " <meta charset='utf-8'> "
		cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "
		cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "
		cBody	 += " <title>Simple Theme</title> "
		cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "
		cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "
		cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "
		cBody	 += " <!--[if lt IE 9]> "
		cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "
		cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "
		cBody	 += "     <![endif]--> "
		cBody += '<style>'
		cBody += 'table, th, td {'
		cBody += 'border: 1px solid black;'
		cBody += 'border-collapse: collapse;'
		cBody += '} '
		cBody += 'th, td { '
		cBody += 'padding: 5px; '
		cBody += '} '
		cBody += '</style> '
		cBody	 += " </head> "
		cBody	 += " <body> "  // height: 149px; width: 1216px;
			//		cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-image: url(http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg); border: 0px solid black; '> "
		cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "
		cBody	 += " <p> " + cAssunto + " </p>
		cBody	 += " </div > "
		cBody	 += " <div class='container' > "
		cBody	 += "   <header>  " //<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
		cBody	 += "       <table width='623' border='0'> "
		cBody	 += "         <tbody> "
		cBody	 += "           <tr> "
		cBody	 += "            <td width='159'>Pedido:</td> "
		cBody	 += "            <td width='448' style = ' font-size: 150%; color: blue'  > <b>" + SC7->C7_FILIAL + " - " + SC7->C7_NUM + " </b></td> "
		cBody	 += "          	 <td>Situação:</td> " + cSituacao
		cBody	 += "        	</tr> "
		cBody	 += "        	<tr> "
		cBody	 += "            <td>Fornecedor:</td> "
		cBody	 += "            <td>" + SC7->C7_FORNECE + "/" + SC7->C7_LOJA + " - " + AllTrim(Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE + SC7->C7_LOJA,"A2_NOME")) + " </td> "
		cBody	 += "          	 <td>Emissão:</td> "
		cBody	 += "          	 <td>" + DtoC(SC7->C7_EMISSAO) + "</td> "
		cBody	 += "      	    </tr> "
		cBody	 += "           <tr> "
		cBody	 += "            <td>Cnpj:</td> "
		cBody	 += "            <td>"+AllTrim(Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE + SC7->C7_LOJA,"A2_CGC"))+"</td> "
		cBody	 += "            <td>Ultimo Aprovador: </td> "
		cBody	 += "            <td><b>" + AllTrim(cUserName) + "</b></td> "
		cBody	 += "           </tr> "

		cBody	 += "     </tbody> "
		cBody	 += "     </table> "

		//Itens


		cBody	 += "   <section> "
		cBody	 += "   <h2 class='noDisplay'> </h2> "


		cBody	 += "    <p > <br> </p> "
		cBody	 += "   <table style= '120%'> "
		cBody	 += "     <tbody> "

		cBody	 += " 		<tr> "
		cBody	 += "        <td width='138'><b>Item</b></td> "
		cBody	 += "        <td width='138'><b>Codigo do Produto</b></td> "
		cBody	 += "        <td width='391'><b>Descrição do Produto</b></td> "
		cBody	 += "        <td width='128'><b>Quantidade</b></td> "
		cBody	 += "        <td width='118'><b>Preço</b></td> "
		cBody	 += "        <td width='119'><b>Valor Total do Item</b></td> "
		cBody	 += "        <td width='135'><b>Centro de Custo</b></td> "
		cBody	 += "        <td width='135'><b>Descrição do Centro de Custo</b></td> "
		cBody	 += "       </tr> "

		while SC7->(C7_FILIAL + C7_NUM) == _cFilial + _cNum
			cBody	 += " 		<tr> "
			cBody	 += " 			<td style= 'color: blue'>"+SC7->C7_ITEM+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+SC7->C7_PRODUTO+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_DESC")+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+Transform(SC7->C7_QUANT ,"@E 999,999,999.99")+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+Transform(SC7->C7_PRECO ,"@E 999,999,999.99")+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+Transform(SC7->C7_TOTAL ,"@E 999,999,999.99")+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+SC7->C7_CC+"</td> "
			cBody	 += " 			<td style= 'color: blue'>"+Posicione("CTT",1,xFilial("CTT")+SC7->C7_CC,"CTT_DESC01")+"</td> "
			cBody	 += " 		</tr> "
			SC7->(DbSkip())
		enddo

		cBody	 += "     </tbody> "
		cBody	 += "     </table> "
		cBody	 += "   </section> "



		cBody	 += " <br><br><i> <b>IMPORTANTE:</b> Esta mensagem foi gerada automaticamente, portanto não há necessidade de responder ao remetente. Caso tenha recebido por engano avisem-nos através do número (62)3623-8989 ou pelo e-mail: "+cMailRespo+". (CBRA022) </i><br><br>"

		cBody	 += " </body> "
		cBody	 += " </html> "

		conout("CBRA022 " +DtoC(Date()) + " " + time() + ">> O e-mail enviado para " + cCC + " " + cBcc + " devido " + cAssunto)


		u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)

		restArea(aAreaSC7)
		restArea(aArea)
	endif

Return
