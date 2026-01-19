#INCLUDE "PROTHEUS.CH"
/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CBRA022    ºAutor  ³ Diego Bueno      º Data ³  27/09/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envia e-mail de notificacao da alteracao do Pedido Compras.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#DEFINE CAMPO 	 1
#DEFINE CONTEUDO 2
#DEFINE TITULO   3

#DEFINE ITEM       1
#DEFINE PRODUTO    2
#DEFINE DESCPROD   3
#DEFINE QUANT      4
#DEFINE PRECO      5
#DEFINE VALOR      6
#DEFINE CC         7
#DEFINE DESCCC     8
#DEFINE ALTERACOES 9

User Function CBRA022(_cFilial,_cNum,cOrigem)
	Local aArea  							:= GetArea()
	local aAreaSC7   						:= SC7->(GetArea())
	local cCC	     						:= ""//Dados para WorkFlow.
	local cAssunto	 						:= ""//Dados para WorkFlow.
	local cBody 							:= ""//Dados para WorkFlow.
	local _cSql 							:= ""
	local cFile								:= ""//Dados para WorkFlow.
	local nAprovado 						:= 0
	local cBcc								:= GetMv("MV_XEMALT",,"")//Usuarios, que vão receber e-mails,Adicionais. separados por ponto e virgula.
	local lMandaPraQuemLiberou          	:= GetMv("MV_XEMTOD",,.T.)// Se envia tambem para os aprovadores do Pedido de Compras
	Local lRejeitado						:= .F.
	Local CEOL								:= chr(13) + chr(10)
	Local cFilNum							:= ""
	Local nTotAntigo						:= 0
	Local aConteudoAtual					:= {}
	Local lAlterouAlgumItem 				:= .F.
	Local aFieldAter						:= {}
	Local aDeletados						:= {}
	Local aInclusos							:= {}
	Local aAlterados						:= {}
	Local cConteudoAnterior				    := ''
	Local cNovoConteudo                     := ''
	Local cSituacao						    := ''
	Local nRecSC7							:= 0
	local xJusMail := GetMv("MV_XJUSEM",,"")
	local lJust := GetMv("MV_XLJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa
	local lSCEme := getmv("MV_XSCEME",,.F.)
	local cEmerg := "Normal"
	local cMailRespo := getMv("MV_XERESP",,"marcelo.almeida@triunfoconcebra.com.br")
	local cEvento := ""
	default _cNum 	 						:= ""
	default _cFilial 						:= ""
	default cOrigem							:= ""

	//Para inclusão
	if Upper(cOrigem) == "INCLUSAO"

		if SC7->C7_XTPSOLI == '2' .AND. lSCEme
			cEmerg := "Emergencial"
		endif

		cCC := fGetMails(SC7->C7_FILIAL,SC7->C7_NUM,SC7->C7_NUMSC,SC7->C7_USER)

		cEvento := '987'
		//Para evento 987 - INCLUSAO DE PEDIDO DE COMPRAS EMERGENCIAL
		DbSelectArea("SX5")
		SX5->(DbSetOrder(1))//X5_FILIAL, X5_TABELA, X5_CHAVE, R_E_C_N_O_, D_E_L_E_T_

		if SX5->(DbSeek(xFilial("SX5") + 'E3' + cEvento))
			cDescEvent := SX5->X5_DESCRI
		endif

		DbSelectArea("SAN")
		SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

		if SAN->(DbSeek(xFilial("SAN") + cEvento ))


			while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + cEvento
				cCC += AllTrim(UsrRetMail(SAN->AN_USER)) + ";"
				SAN->(DbSkip())
			enddo
		endif

		cAssunto += SC7->C7_FILIAL + "/" + SC7->C7_NUM + " - Inclusao do pedido de compras "  + cEmerg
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
		cBody	 += "            <td>Usuario: </td> "
		cBody	 += "            <td><b>" + AllTrim(cUserName) + "</b></td> "
		cBody	 += "           </tr> "

		cBody	 += "     </tbody> "
		cBody	 += "     </table> "

		//Itens
		if SC7->(DbSeek(_cFilial + _cNum))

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

		endif

		cBody	 += " <br><br><i> <b>IMPORTANTE:</b> Esta mensagem foi gerada automaticamente, portanto não há necessidade de responder ao remetente. Caso tenha recebido por engano avisem-nos através do número (62)3623-8989 ou pelo e-mail: "+cMailRespo+". (CBRA022) </i><br><br>"

		cBody	 += " </body> "
		cBody	 += " </html> "

		conout("CBRA022 " +DtoC(Date()) + " " + time() + ">> O e-mail enviado para " + cCC + " " + cBcc + " devido " + cAssunto)


		u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)

		restArea(aAreaSC7)
		Return()
	endif

	cBcc += iif(empty(cBcc),xJusMail,";"+xJusMail)

	_cSql += " SELECT  C7_NUM,C7_FILIAL,  C7_XQTDALT," + IIF(lJust," C7_XJUSEX, ","")+cEol
	_cSql += "C7_EMISSAO, C7_XTPSOLI,"+cEol
	_cSql += " 	A2_NOME,A2_NREDUZ,C7_FORNECE,C7_LOJA,"+cEol
	_cSql += " 	CASE "+cEol
	_cSql += " 		WHEN A2_TIPO = 'J' THEN SUBSTRING(A2_CGC,1,2)+'.'+SUBSTRING(A2_CGC,3,3)+'.'+SUBSTRING(A2_CGC,6,3)+'/'+SUBSTRING(A2_CGC,9,4)+'-'+SUBSTRING(A2_CGC,13,2) "+cEol
	_cSql += " 		WHEN A2_TIPO = 'F' THEN SUBSTRING(A2_CGC,1,3)+'.'+SUBSTRING(A2_CGC,4,3)+'.'+SUBSTRING(A2_CGC,7,3)+'-'+SUBSTRING(A2_CGC,10,2) "+cEol
	_cSql += " 	END A2_CGC " +cEol
	_cSql += " FROM " + RetSqlName("SC7") + " SC7 "+cEol
	_cSql += " LEFT JOIN " + RetSqlName("SA2") + " SA2 ON A2_FILIAL = '"+xFilial("SA2")+"' AND A2_COD = C7_FORNECE AND A2_LOJA = C7_LOJA AND  SA2.D_E_L_E_T_ = SC7.D_E_L_E_T_ "+cEol
	_cSql += " WHERE SC7.D_E_L_E_T_ <> '*' AND C7_FILIAL = '"+_cFilial+"' AND C7_RESIDUO = '' AND  C7_NUM = '"+_cNum+"'"+cEol
	_cSql += " GROUP BY C7_NUM,C7_FILIAL,C7_EMISSAO,A2_NOME,A2_NREDUZ,C7_FORNECE,C7_LOJA,A2_TIPO,A2_CGC, C7_XQTDALT" + IIF(lJust," ,C7_XJUSEX ","")+",C7_XTPSOLI" +cEol

	MemoWrite( "C:\temp\cbra022.txt",_cSql )

	_cSql := ChangeQuery(_cSql)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	dbUseArea(.T.,"TOPCONN", TCGenQry(,,_cSql), "TRB", .F., .T.)
	TcSetField("TRB","C7_EMISSAO","D",8,0)
	TcSetField("TRB","C7_XQTDALT","N",3,0)

	SC7->(DbSelectArea("SC7"))
	SC7->(DbSetOrder(1))
	SC7->(DbGotop())

	TRB->(DbGotop())

	While ! TRB->(eof())

		if SC7->(DbSeek(TRB->C7_FILIAL+TRB->C7_NUM))

			if TRB->C7_XTPSOLI == '2' .AND. lSCEme
				cEmerg := "Emergencial"
			endif

			cCC	    := ""//Dados para WorkFlow.
			cAssunto:= ""//Dados para WorkFlow.
			cBody	:= ""//Dados para WorkFlow.
			_cSql 	:= ""
			aDeletados	:= {}
			aInclusos	:= {}
			aAlterados	:= {}

			cCC := fGetMails(SC7->C7_FILIAL,SC7->C7_NUM,SC7->C7_NUMSC,SC7->C7_USER)

			if Upper(cOrigem) == "EXCLUSAO"
				cAssunto += TRB->C7_FILIAL + "/" + TRB->C7_NUM + " - Exclusão do pedido de compras "  + cEmerg
				cSituacao := " <td style = ' font-size: 150%; color: red' >Pedido Excluido</td> "
			elseif Upper(cOrigem) == "ALTERACAO"
				cAssunto += TRB->C7_FILIAL + "/" + TRB->C7_NUM + " - " + AllTrim(Str(TRB->C7_XQTDALT + 1 )) + ". alteração do pedido de compras " + cEmerg
				cSituacao := " <td style = ' font-size: 150%; color: blue' >Pedido aguardando aprovação</td> "
			endif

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
			cBody	 += "            <td width='448' style = ' font-size: 150%; color: blue'  > <b>" + TRB->C7_FILIAL + " - " + TRB->C7_NUM + " </b></td> "
			cBody	 += "          	 <td>Situação:</td> " + cSituacao
			cBody	 += "        	</tr> "
			cBody	 += "        	<tr> "
			cBody	 += "            <td>Fornecedor:</td> "
			cBody	 += "            <td>" + TRB->C7_FORNECE + "/" + TRB->C7_LOJA + " - " + AllTrim(TRB->A2_NOME) + " </td> "
			cBody	 += "          	 <td>Emissão:</td> "
			cBody	 += "          	 <td>" + DtoC(TRB->C7_EMISSAO) + "</td> "
			cBody	 += "      	    </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Cnpj:</td> "
			cBody	 += "            <td>"+TRB->A2_CGC+"</td> "
			cBody	 += "            <td>Usuario: </td> "
			cBody	 += "            <td><b>" + AllTrim(cUserName) + "</b></td> "
			cBody	 += "           </tr> "
			//Justificativa
			if Upper(cOrigem) == "EXCLUSAO" .AND. lJust
				cBody	 += "           <tr> "
				cBody	 += "            <td>Justificativa:</td> "
				cBody	 += '            <td colspan="3">'+alltrim(TRB->C7_XJUSEX)+'</td> '
				cBody	 += "           </tr> "
			endif
			cBody	 += "        </tbody> "
			cBody	 += "     </table> "

			cBody	 += "  </header> "

			nPosItem := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_ITEM" })
			nPosProd := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_PRODUTO" })
			nPosQuant:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_QUANT" })
			nPosPreco:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_PRECO" })
			nPosValor:= aScan(aHeader,{|x| AllTrim(x[2]) == "C7_TOTAL" })
			nPosCC   := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_CC" })

			For nGw := 1 to Len(aCols)

				If SC7->( DbSeek(SC7->C7_FILIAL + SC7->C7_NUM +  aCols[nGw,nPosItem], .F.) ) .And. ;
						( aCols[nGw,Len(aCols[nGw])]  .Or. Upper(cOrigem) == "EXCLUSAO"  /*.Or. Upper(cOrigem) == "RESIDUO" */) // Item ou pedido foi deletado/residuo
					aAdd(aDeletados, {SC7->C7_ITEM, SC7->C7_PRODUTO, Posicione("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO,"B1_DESC" ), SC7->C7_QUANT,;
						SC7->C7_PRECO, SC7->C7_TOTAL, SC7->C7_CC, Posicione("CTT",1,xFilial("CTT") + SC7->C7_CC,"CTT_DESC01" ) , {}  } )
				ElseIf ! aCols[nGw,Len(aCols[1])] .And. ! Upper(cOrigem) == "EXCLUSAO"  .And. ! Upper(cOrigem) == "RESIDUO" ;
						.And. ! SC7->( DbSeek(SC7->C7_FILIAL + SC7->C7_NUM +  aCols[nGw,nPosItem], .F. ) )// Item foi incluso
					aAdd(aInclusos, {aCols[nGw,nPosItem], aCols[nGw,nPosProd], Posicione("SB1",1,xFilial("SB1") + aCols[nGw,nPosProd],"B1_DESC" ), aCols[nGw,nPosQuant] ,;
						aCols[nGw,nPosPreco], aCols[nGw,nPosValor], aCols[nGw,nPosCC], Posicione("CTT",1,xFilial("CTT") + aCols[nGw,nPosCC],"CTT_DESC01" ) , {}  } )
				ElseIf ! aCols[nGw,Len(aCols[1])] .And. !Upper(cOrigem) == "EXCLUSAO"  .And. !Upper(cOrigem) == "RESIDUO"  ;
						.And. SC7->( DbSeek(SC7->C7_FILIAL + SC7->C7_NUM +  aCols[nGw,nPosItem], .F. ) ) // Item foi alterado

					aFieldAter 	      := {}
					aConteudoAtual    := {}
					lAlterouAlgumItem := .F.

					// Obtem dados do item pedido antes da Alteracao
					dbSelectArea("SX3")
					SX3->(dbSetOrder(1))  // X3_ARQUIVO
					if SX3->(dbSeek("SC7"))

						cCampos := ""
						While ! SX3->(EOF()) .And. SX3->X3_ARQUIVO == "SC7"

							if SX3->X3_CONTEXT <> 'V' // Campo virtual
								cConteudo := &(SX3->X3_ARQUIVO + "->" + SX3->X3_CAMPO)
								aAdd( aConteudoAtual , { AllTrim(SX3->X3_CAMPO), cConteudo,  AllTrim(SX3->X3_TITULO) } )
							endif
							SX3->(DbSkip())
						End

					endif

					For nI := 1 To Len(aConteudoAtual)

						nPos := aScan(aHeader,{|x| AllTrim(x[2]) == aConteudoAtual[nI,CAMPO] })

						if nPos > 0 .And. aCols[nGw,nPos] <> aConteudoAtual[nI,CONTEUDO]
							lAlterouAlgumItem := .T.

							if ValType(aConteudoAtual[nI,CONTEUDO]) == 'N'
								cConteudoAnterior := Transform(aConteudoAtual[nI,CONTEUDO] ,"@E 999,999,999.99")
							ElseIf ValType(aConteudoAtual[nI,CONTEUDO]) == 'D'
								cConteudoAnterior := DtoC(aConteudoAtual[nI,CONTEUDO])
							ElseIf ValType(aConteudoAtual[nI,CONTEUDO]) == 'L'
								cConteudoAnterior := if(aConteudoAtual[nI,CONTEUDO],'TRUE','FALSE')
							ElseIf ValType(aConteudoAtual[nI,CONTEUDO]) <> 'C'
								cConteudoAnterior := Str(aConteudoAtual[nI,CONTEUDO])
							Else
								cConteudoAnterior := AllTrim(aConteudoAtual[nI,CONTEUDO])
							Endif

							if ValType(aCols[nGw,nPos]) == 'N'
								cNovoConteudo := Transform(aCols[nGw,nPos] ,"@E 999,999,999.99")
							ElseIf ValType(aCols[nGw,nPos]) == 'D'
								cNovoConteudo := DtoC(aCols[nGw,nPos])
							ElseIf ValType(aCols[nGw,nPos]) == 'L'
								cNovoConteudo := if(aCols[nGw,nPos],'TRUE','FALSE')
							ElseIf ValType(aCols[nGw,nPos]) <> 'C'
								cNovoConteudo := Str(aCols[nGw,nPos])
							Else
								cNovoConteudo := AllTrim(aCols[nGw,nPos])
							Endif

							//				 {	NOME_DO_CAMPO          ,    CONTEUDO_ANTERIOR       ,   NOVO_CONTEUDO    }
							aAdd( aFieldAter, { aConteudoAtual[nI,TITULO], cConteudoAnterior, cNovoConteudo } )

						endif

					Next

					if lAlterouAlgumItem

						aAdd(aAlterados, {SC7->C7_ITEM, SC7->C7_PRODUTO, Posicione("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO,"B1_DESC" ), SC7->C7_QUANT,;
							SC7->C7_PRECO, SC7->C7_TOTAL, SC7->C7_CC, Posicione("CTT",1,xFilial("CTT") + SC7->C7_CC,"CTT_DESC01" ) , aClone(aFieldAter)  } )

					Endif

				Endif

			Next

			// Reset variaveis
			aConteudoAtual    := {}
			lAlterouAlgumItem := .F.
			aAlterado		  := {}

			if Len(aDeletados) > 0

				cBody	 += "   <section> "
				cBody	 += "   <h2 class='noDisplay'> </h2> "
				cBody	 += "    <p  style = ' font-size: 125% ' ><br> <b> Itens que foram excluidos do Pedido de Compras </b> <br> </p> "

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
				cBody    += "        <td width='135'><b>Centro de Custo</b></td>"
				cBody	 += "        <td width='135'><b>Descrição do Centro de Custo</b></td> "
				cBody	 += "       </tr> "

				For nGz := 1 to Len(aDeletados)


					cBody	 += " 		<tr> "
					cBody	 += " 			<td style= 'color: red'>"+aDeletados[nGz][ITEM]+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+aDeletados[nGz][PRODUTO]+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+aDeletados[nGz][DESCPROD]+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+Transform(aDeletados[nGz][QUANT] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+Transform(aDeletados[nGz][PRECO] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+Transform(aDeletados[nGz][VALOR] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+aDeletados[nGz][CC]+"</td> "
					cBody	 += " 			<td style= 'color: red'>"+aDeletados[nGz][DESCCC]+"</td> "
					cBody	 += " 		</tr> "
				Next

				cBody	 += "     </tbody> "
				cBody	 += "     </table> "

				cBody	 += "   </section> "

			endif


			if Len(aInclusos) > 0

				cBody	 += "   <section> "
				cBody	 += "   <h2 class='noDisplay'> </h2> "
				cBody	 += "    <p  style = ' font-size: 125% ' ><br> <b> Novos Itens Inclusos no Pedido de Compras </b> <br> </p>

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

				For nGz := 1 to Len(aInclusos)
					cBody	 += " 		<tr> "
					cBody	 += " 			<td style= 'color: blue'>"+aInclusos[nGz][ITEM]+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+aInclusos[nGz][PRODUTO]+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+aInclusos[nGz][DESCPROD]+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+Transform(aInclusos[nGz][QUANT] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+Transform(aInclusos[nGz][PRECO] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+Transform(aInclusos[nGz][VALOR] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+aInclusos[nGz][CC]+"</td> "
					cBody	 += " 			<td style= 'color: blue'>"+aInclusos[nGz][DESCCC]+"</td> "
					cBody	 += " 		</tr> "
				Next

				cBody	 += "     </tbody> "
				cBody	 += "     </table> "
				cBody	 += "   </section> "

			endif

			if Len(aAlterados) > 0

				cBody	 += "   <section> "
				cBody	 += "   <h2 class='noDisplay'> </h2> "
				cBody	 += "    <p  style = ' font-size: 125% ' ><br> <b> Itens que foram alterados no Pedido de Compras </b> <br> </p>

				For nGz := 1 to Len(aAlterados)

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

					cBody	 += " 		<tr> "
					cBody	 += " 			<td>"+aAlterados[nGz][ITEM]+"</td> "
					cBody	 += " 			<td>"+aAlterados[nGz][PRODUTO]+"</td> "
					cBody	 += " 			<td>"+aAlterados[nGz][DESCPROD]+"</td> "
					cBody	 += " 			<td>"+Transform(aAlterados[nGz][QUANT] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td>"+Transform(aAlterados[nGz][PRECO] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td>"+Transform(aAlterados[nGz][VALOR] ,"@E 999,999.99")+"</td> "
					cBody	 += " 			<td>"+aAlterados[nGz][CC]+"</td> "
					cBody	 += " 			<td>"+aAlterados[nGz][DESCCC]+"</td> "
					cBody	 += " 		</tr> "

					cBody	 += "     </tbody> "
					cBody	 += "     </table> "

					cBody	 += " 	<br> <i>Campos alterados do item " + aAlterados[nGz][ITEM]  + ": </i> "

					cBody	 += "   <table style= '120%'> "
					cBody	 += "     <tbody> "

					cBody	 += " 		<tr> "
					cBody	 += " 			<td><b>Campo</b></td> 	<td><b>Conteudo Anterior</b></td> 	<td><b>Novo Conteudo</b></td> "
					cBody	 += " 		</tr> "

					For nGy := 1 to Len(aAlterados[nGz][ALTERACOES])
						cBody	 += " 		<tr> "
						cBody	 += " 			<td>"+aAlterados[nGz][ALTERACOES][nGy][1]+"</td> 	<td style= 'color: blue'>"+aAlterados[nGz][ALTERACOES][nGy][2]+"</td> 	<td style= 'color: red'>"+aAlterados[nGz][ALTERACOES][nGy][3]+"</td> "
						cBody	 += " 		</tr> "
					Next

					cBody	 += "     </tbody> "
					cBody	 += "     </table> "

				Next

				cBody	 += "   </section> "

			endif



			cBody	 += " <br><br><i> <b>IMPORTANTE:</b> Esta mensagem foi gerada automaticamente, portanto não há necessidade de responder ao remetente. Caso tenha recebido por engano avisem-nos através do número (62)3623-8989 ou pelo e-mail: "+cMailRespo+". (CBRA022) </i><br><br>"


			cBody	 += " </body> "
			cBody	 += " </html> "

			If Len(aDeletados) > 0 .Or. Len(aInclusos) > 0 .Or. Len(aAlterados)	> 0

				conout("CBRA022 " +DtoC(Date()) + " " + time() + ">> O e-mail enviado para " + cCC + " " + cBcc + " devido " + cAssunto)


				u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)

			endif

		endif

		TRB->(DbSkip())

	End

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	/*RestArea(aAreaSCR)
	RestArea(aAreaSAK)*/
	RestArea(aAreaSC7)
	RestArea(aArea)

Return()

static function fGetMails(gdFilial,gdPedNum,gdSCNum,C7USER)
	local cCC := ""
	local aAreaSC1 := SC1->(GetArea())

	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))//C1_FILIAL, C1_NUM, C1_ITEM, C1_ITEMGRD, R_E_C_N_O_, D_E_L_E_T_
	SC1->(DbGoTop())

	// Obtem o e-mail do Solicitante
	if SC1->(DbSeek(gdFilial+gdSCNum))
		cCC+= AllTrim(UsrRetMail(SC1->C1_USER))+";"
	endif

	restArea(aAreaSC1)

			// Obtem o e-mail do Comprador
	if ! AllTrim(UsrRetMail(C7USER)) $ cCC
		cCC += AllTrim(UsrRetMail(C7USER))+";"
	endif

	// Obtem os e-mails dos Aprovadores
	nAprovacao := 0
	cCC += U_fEmailApro(gdFilial,gdPedNum,,nAprovacao)

			// Obtem o e-mail do usuario logado que esta alterando ou excluindo o pedido de compras
	if ! AllTrim(UsrRetMail(RetCodUsr())) $ cCC
		cCC+= AllTrim(UsrRetMail(RetCodUsr()))+";"
	endif

return cCC
