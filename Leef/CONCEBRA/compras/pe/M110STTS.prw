#INCLUDE "TOPCONN.CH"
#Include 'Protheus.ch'
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ M110STTS  ¦ Autor ¦            ¦ Data ¦ 2018/08/07   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO¦Function A110Inclui, A110Altera, e A110Deleta responsaveis ¦¦¦
¦¦¦pela inclusão, alteração, exclusão e cópia das Solicitações de Compras.¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Após a gravação da Solicitação pela função A110Grava em inclusão,      ¦¦¦
¦¦¦alteração e exclusão , localizado fora da transação possibilitando 	  ¦¦¦
¦¦¦assim a inclusao de interface após a gravação de todas as solicitações.¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Carregar os e-mails dos aprovadores						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function M110STTS
	local nOp := PARAMIXB[2] //Operação: 1 = Inclusão, 2 = Alteração, 3 = Exclusão
	local lRet := .T.

	local aArea := getArea()


	if(nOp == 1 .OR. nOp == 2)
		u_fAprSC(SC1->C1_FILIAL,SC1->C1_NUM,nOp)


		fWorkFlow(SC1->C1_FILIAL,SC1->C1_NUM,SC1->C1_EMISSAO,SC1->C1_USER,nOp)
	endif

	restArea(aArea)
return lRet

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWorkFlow  ¦ Autor ¦ Joao Elso  ¦ Data ¦ 2018/08/07   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Funcao para enviar workflow inclusao solicitac emergencial ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


static function fWorkFlow(gwfilial,cSolicitacao,cEmissao,cUsr,nOp)
	local cEmails := ""
	local lSCEme := getmv("MV_XSCEME",,.F.)
	Local cEoL  := chr(13) + chr(10)
	local cAssunto :=  "Inclusao de Solicitacao de Compras"
	local gwUsr := RetCodUsr()
	local gwNome :=  UsrFullName(gwUsr)
	local gwEmail := alltrim(UsrRetMail(gwUsr))

	local gwAprov := ""
	local gwCodAp := ""
	local gwEmailAp := ""

	local cCC  := ""
	local cBcc := ""
	local cFile := ""
	local cBody := ""

	local aArea := getArea()

	cEmails += gwEmail +';'

	DbSelectArea("SAN")
	SAN->(DbSetOrder(3))//AN_FILIAL, AN_EVENTO, AN_USER, AN_GRUSER, AN_EMAIL, R_E_C_N_O_, D_E_L_E_T_

	if SAN->(DbSeek(xFilial("SAN") + '998' )) // 998 é o evento customizado para inclusao de solicitacao tipo emergencia

		while ! SAN->(EOF()) .And. SAN->(AN_FILIAL + AN_EVENTO) == xFilial("SAN") + '998'
			
			if !(AllTrim(UsrRetMail(SAN->AN_USER)) $ cEmails)
				cEmails += AllTrim(UsrRetMail(SAN->AN_USER)) + ';'
			endif
			
			if !Empty(SAN->AN_EMAIL) .and. !(AllTrim(SAN->AN_EMAIL) $ cEmails)
				cEmails += AllTrim(SAN->AN_EMAIL) + ';'
			endif


			SAN->(DbSkip())
		enddo

	endif

	if nOp == 1
		if lSCEme
			if grvTpSoli == '2'
				cAssunto :=  "Inclusao de Solicitacao de Compras Emergencial"
			endif

		endif
	endif



	gwAprov := SC1->C1_XAPSC

	DbSelectArea("SAK")
	SAK->(DbSetOrder(1))//AK_FILIAL, AK_COD, R_E_C_N_O_, D_E_L_E_T_
	SAK->(DbGoTop())


	if SAK->(DbSeek(xFilial("SAK")+ gwAprov))
		gwCodAp := SAK->AK_USER
		gwEmailAp := alltrim(UsrRetMail(gwCodAp))
		cEmails += gwEmailAp + ';'
	endif

	if SC1->(DbSeek(gwFilial+ cSolicitacao))

		cBody	 := " <html> " + cEoL
		cBody	 += " <head> "+ cEoL
		cBody	 += " <meta charset='utf-8'> "+ cEoL
		cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "+ cEoL
		cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "+ cEoL
		cBody	 += " <title>Simple Theme</title> "+ cEoL
		cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "+ cEoL
		cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "+ cEoL
		cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "+ cEoL
		cBody	 += " <!--[if lt IE 9]> "+ cEoL
		cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "+ cEoL
		cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "+ cEoL
		cBody	 += "     <![endif]--> "+ cEoL
		cBody += '<style>'+ cEoL
		cBody += 'table, th, td {'+ cEoL
		cBody += 'border: 1px solid black;'+ cEoL
		cBody += 'border-collapse: collapse;'+ cEoL
		cBody += '} '+ cEoL
		cBody += 'th, td { '+ cEoL
		cBody += 'padding: 5px; '+ cEoL
		cBody += '} '+ cEoL
		cBody += '</style> '+ cEoL
		cBody	 += " </head> "+ cEoL
		cBody	 += " <body> "+ cEoL
		cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "+ cEoL
		cBody	 += " <p> " + cAssunto + " </p> "+ cEoL
		cBody	 += " </div > "+ cEoL
		cBody	 += " <div class='container' > "+ cEoL
		cBody	 += "   <header>  " + cEoL//<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
		cBody	 += "       <table width='623' border='0'> "+ cEoL
		cBody	 += "         <tbody> "+ cEoL
		cBody	 += "           <tr> "+ cEoL
		cBody	 += "            <td width='159'>Solicitacao:</td> "+ cEoL
		cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b>" + alltrim(SC1->C1_NUM)+" </b></td> "+ cEoL
		cBody	 += "            <td width='159'>Data de Emissao:</td> "+ cEoL
		cBody	 += "            <td width='448' style = ' font-size: 150%;'  > <b>" + DtoC(SC1->C1_EMISSAO)+" </b></td> "+ cEoL
		cBody	 += "        	</tr> "+ cEoL
		cBody	 += "            <td>Usuario Inclusão: </td> "+ cEoL
		cBody	 += "            <td><b>" + alltrim(gwUsr) + "</b></td> "+ cEoL
		cBody	 += "            <td>Nome Usuario: </td> "+ cEoL
		cBody	 += "            <td><b>" + alltrim(gwNome) + "</b></td> "+ cEoL
		cBody	 += "           </tr> "+ cEoL
		cBody	 += "        	</tr> "+ cEoL
		cBody	 += "            <td>Aprovador: </td> "+ cEoL
		cBody	 += "            <td><b>" + alltrim(gwAprov) + "</b></td> "+ cEoL
		cBody	 += "            <td>Nome Aprovador: </td> "+ cEoL
		cBody	 += "            <td><b>" + alltrim(UsrFullName(gwCodAp)) + "</b></td> "+ cEoL
		cBody	 += "           </tr> "+ cEoL

		while !SC1->(EoF()) .AND. SC1->(C1_FILIAL + C1_NUM) == (gwFilial+ cSolicitacao)



			cBody	 += "           <tr> "
			cBody	 += "            <td>Item: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_ITEM)  + "</b></td> " //Retorna a Data Inclusao
			cBody	 += "           </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Produto: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_PRODUTO)  + "</b></td> " //Retorna a Data Inclusao
			cBody	 += "            <td>Descricao: </td> "
			cBody	 += "            <td><b>" + alltrim(POSICIONE("SB1",1,xFilial("SB1")+SC1->C1_PRODUTO,"B1_DESC"))  + "</b></td> " //Retorna a Data Inclusao
			cBody	 += "           </tr> "
			cBody	 += "           <tr> "
			cBody	 += "            <td>Quantidade: </td> "
			cBody	 += "            <td><b>" + cValtoChar(SC1->C1_QUANT) + "</b></td> " //Retorna a Data Inclusao
			cBody	 += "            <td>Observacao: </td> "
			cBody	 += "            <td><b>" + alltrim(SC1->C1_OBS)  + "</b></td> " //Retorna a Data Inclusao
			cBody	 += "           </tr> "
			SC1->(DbSkip())
		enddo
	endif


	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "
	cBody 	 += "<i>E-mail enviado automaticamento. Não há necessidade de resposta. (M110STTS) "+cEoL
	cBody	 += " </div> "
	cBody	 += " </body> "
	cBody	 += " </html> "


	u_sendMail(cEmails,cBcc,cAssunto,cBody,cFile)

	restArea(aArea)
return