/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT235AIR  ¦ Autor ¦				    ¦ Data ¦ 2018/08/23   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦O Ponto de Entrada: MT235AIR será executado sempre ao final do         ¦¦¦
¦¦¦processamento de eliminação por resíduo, para cada item do Pedido de   ¦¦¦
¦¦¦Compra, Solicitação de Compras e Contrato de Parceria permitindo que   ¦¦¦
¦¦¦sejam realizadas customizações do usuário.De acordo com o processo que ¦¦¦
¦¦¦for executado, deverá ser verificado o Número indicativo do arq.em 	  ¦¦¦
¦¦¦verificação conforme está descrito naseção de parâmetros do ponto de   ¦¦¦
¦¦¦entrada.																  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MT235AIR
	local NomeAlias := ParamIXB[1] //Alias do arq.em verificação: "SC7","SC3" ou "SC1"
	local NumAlias := ParamIXB[2] //Número indicativo do arq.em verificação: 1 = "SC7"2 = "SC3" 3 = "SC1"
	local lWFRes := getMv("MV_XWFRES",,.F.)
	local lEscZZ5 := GetMv("MV_XESCZZ5",,.F.)
	local RecSC7 := SC7->(RECNO())
	local lAutomatico := (ProcName(2) $ 'U_CBRA026')
	local lLog := GetMv("MV_XRESLO",,.F.)

	if NumAlias = 1 .AND. lWFRes
		fWorkFlow(RecSC7,lAutomatico)
	endif
	if lEscZZ5
		U_fGrvCond(SC7->C7_FILIAL,SC7->C7_NUM,SC7->C7_FORNECE,SC7->C7_LOJA,3)
	endif
	if lLog
		fGrvLog(SC7->C7_FILIAL,SC7->C7_NUM,SC7->C7_ITEM,SC7->C7_FORNECE,SC7->C7_LOJA,lAutomatico)
	endif


return


static function fWorkFlow(RecSC7,lAutomatico)
	local aArea := getArea()
	local cCC	     						:= ""//Dados para WorkFlow.
	local cAssunto	 						:= ""//Dados para WorkFlow.
	local cBody 							:= ""//Dados para WorkFlow.
	local cBcc 							 	:= ""//Dados para WorkFlow.
	local cFile								:= ""//Dados para WorkFlow.
	local cEvento := GetMv("MV_XWFELI",,"988") //Codigo do Evento para workflow eliminacao de residuos
	local cEoL := chr(13) + chr(10)

	local cSituacao := ""

	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_

	// Obtem o e-mail do Solicitante
	if SC1->(DbSeek(SC7->C7_FILIAL+SC7->C7_NUM))
		cCC+= AllTrim(UsrRetMail(SC1->C1_USER))+";"
	endif

	// Obtem o e-mail do Comprador
	if ! AllTrim(UsrRetMail(SC7->C7_USER)) $ cCC
		cCC+= AllTrim(UsrRetMail(SC7->C7_USER))+";"
	endif

	// Obtem o e-mail do usuario logado que esta alterando ou excluindo o pedido de compras
	if ! AllTrim(UsrRetMail(RetCodUsr())) $ cCC
		cCC+= AllTrim(UsrRetMail(RetCodUsr()))+";"
	endif
	//Obtem e-mails dos eventos
	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_

	if SX5->(DbSeek(xFilial("SX5") + 'E3' + cEvento))
		cDescEvent := SX5->X5_DESCRI
	endif

	DbSelectArea("SAN")
	SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

	if SAN->(DbSeek(xFilial("SAN") + cEvento ))


		while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + cEvento
			cCC += AllTrim(UsrRetMail(SAN->AN_USER))+";"
			SAN->(DbSkip())
		enddo
	endif


	cCC += U_fEmailApro(SC7->C7_FILIAL,SC7->C7_NUM,"01") //Obtem e-mails dos aprovadores, vericar parametro MV_XEMTOD

	cAssunto +=  SC7->C7_FILIAL + "/" + SC7->C7_NUM + " - Eliminação " +iif(lAutomatico ,"Automatica ",'')+ "de residuo do pedido de compras "
	cSituacao := " <td style = ' font-size: 150%; color: red' >Pedido eliminado por residuo</td> "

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
	cBody	 += "            <td>" + SC7->C7_FORNECE + "/" + SC7->C7_LOJA + " - " + AllTrim(Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+ SC7->C7_LOJA,"A2_NOME")) + " </td> "
	cBody	 += "          	 <td>Emissão:</td> "
	cBody	 += "          	 <td>" + DtoC(SC7->C7_EMISSAO) + "</td> "
	cBody	 += "      	    </tr> "
	cBody	 += "           <tr> "
	cBody	 += "            <td>Cnpj:</td> "
	cBody	 += "            <td>"+AllTrim(Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+ SC7->C7_LOJA,"A2_CGC"))+"</td> "
	cBody	 += "            <td>Usuario: </td> "
	cBody	 += "            <td><b>" + IIF(lAutomatico,"Automatico ",AllTrim(cUserName)) + "</b></td> "
	cBody	 += "           </tr> "
	cBody	 += "        </tbody> "
	cBody	 += "     </table> "

	cBody	 += "  </header> "
	cBody    += "<i >E-mail enviado automaticamento. Não há necessidade de resposta. "+cEvento+" (MT235SAIR) "+cEoL
	cBody    += '</i> '+cEoL
	cBody	 += " </body> " 
	u_sendMail(cCC,'',cAssunto,cBody,cFile)
	restArea(aArea)
return


static function fGrvLog(gwFilial,gwPedido,gwItem,gwFornece,gwLoja,lAutomatico)
	local aArea := GetArea()
	DbSelectArea("ZZ6")
	RecLock("ZZ6",.T.)

	gwTipo := iif(lAutomatico,'2','1')

	ZZ6->ZZ6_FILIAL := gwFilial
	ZZ6->ZZ6_NUM := gwPedido
	ZZ6->ZZ6_ITEM := gwItem
	ZZ6->ZZ6_DATA := DATE()
	ZZ6->ZZ6_FORNEC := gwFornece
	ZZ6->ZZ6_LOJA := gwLoja
	ZZ6->ZZ6_TIPO = gwTipo
	ZZ6->(MsUnlock())

	restArea(aArea)
return