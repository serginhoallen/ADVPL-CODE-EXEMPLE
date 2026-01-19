/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ANCTB102GR  ¦ Autor ¦ 		      ¦ Data ¦ 2018/12/18	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Ponto de entrada para tratativa do temporario antes da 	  ¦¦¦
¦¦¦gravação do lançamento 												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦	nOpc,dDataLanc,cLote,cSubLote,cDoc						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function ANCTB102GR
	local aArea := getArea()
	
	if DtoS(Date()) <= '20190201'
		restArea(aArea)
		return
	endif
		
	if INCLUI .and. alltrim(FUNNAME()) == "CTBA102"
		fCmpAdc()
		fWFApr(1)
	endif

	if ALTERA .and. alltrim(FUNNAME()) == "CTBA102" .and. !Empty(TMP->CT2_XDTAPV) .and. iif(Type("gwLApr")== 'L',.T.,.F.)
		fWFApr(2)
	endif

	restArea(aArea)
return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fCmpAdc  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/12/18	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para gravar os campos adicionais na inclusao 	 	  ¦¦¦
¦¦¦lancamento		  													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fCmpAdc
	local gwUsrIn := RetCodUsr() 	
	local gwLote := cLote
	local gwSLote := cSubLote
	local gwDoc := cDoc

	TMP->(DbGoTop())

	while !TMP->(EoF()) 
		TMP->CT2_XUSRIN := gwUsrIn
		TMP->CT2_XNOMIN :=  UsrFullName(gwUsrIn)
		
		DbSelectArea("ZZ9")
		ZZ9->(DbSetOrder(1))

		if ZZ9->(DbSeek(gwUsrIn))
			TMP->CT2_XUSRAP := ZZ9->ZZ9_USRAPV
		elseif ZZ9->(DbSeek("*"))
			TMP->CT2_XUSRAP := ZZ9->ZZ9_USRAPV
		else
			Aviso("Aprovacao nao gravada","Nao foi encontrado usuario aprovador para " + alltrim(gwUsrIn)+ " - " +alltrim(UsrFullName(gwUsrIn))+ ".",{"Fechar"},1)
		endif
		
		TMP->CT2_XNOMAP := UsrFullName(ZZ9->ZZ9_USRAPV)
		
		TMP->CT2_XDTAPV := StoD("")
		TMP->CT2_XHRAPV := ""
		
		TMP->(DbSkip())
	enddo

return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fWFInc  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/12/18	 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Envio para workflow na inclusao de lancamento	     	 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fWFApr(gwOper)
	local cCC	     						:= ""
	local cAssunto	 						:= ""
	local cBody 							:= ""
	local cFile								:= ""
	local cBcc								:= ""

	local gwLote := cLote
	local gwSLote := cSubLote
	local gwDoc := cDoc
	local gwDtLc := dDataLanc
	local gwUsrIn := RetCodUsr()
	local gwValDig := 0 	
	local aArea := getArea()
	
	DbSelectArea("TMP")
	TMP->(DbGoTop())
	
	While !TMP->(EoF())
		gwValDig += TMP->CT2_VALOR
		TMP->(DbSkip())
	enddo
	
	TMP->(DbGoTop())
	if gwOper == 1
		cAssunto := "Inclusão de Lançamento Lote " +alltrim(gwLote)+ " Sublote " +alltrim(gwSLote)+ " Documento " +alltrim(gwDoc)

		DbSelectArea("ZZ9")
		ZZ9->(DbSetOrder(1))

		if ZZ9->(DbSeek(gwUsrIn))
			cCC := alltrim(UsrRetMail(ZZ9->ZZ9_USRAPV))
		elseif ZZ9->(DbSeek("*"))
			cCC := alltrim(UsrRetMail(ZZ9->ZZ9_USRAPV))
		endif

	elseif gwOper == 2
		cAssunto := "Aprovação de Lançamento Lançamento Lote " +alltrim(gwLote)+ " Sublote " +alltrim(gwSLote)+ " Documento " +alltrim(gwDoc)
		cCC := alltrim(UsrRetMail(TMP->CT2_XUSRIN))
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
	cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "
	cBody	 += " <p> " + cAssunto + " </p> 
	cBody	 += " </div > "
	cBody	 += " <div class='container' > "
	cBody	 += "   <header>  " //<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
	cBody	 += "       <table width='623' border='0'> "
	cBody	 += "         <tbody> "
	cBody	 += "           <tr> "
	cBody	 += "            <td>Lote:</td> "
	cBody	 += "            <td>" + alltrim(gwLote) +"</td> "
	cBody	 += "          	 <td>Sublote:</td> " 
	cBody	 += "          	 <td>" + alltrim(gwSLote) + "</td> "			
	cBody	 += "        	</tr> "	
	cBody	 += "        	<tr> "
	cBody	 += "            <td>Documento:</td> "
	cBody	 += "            <td>" +alltrim(gwDoc)+ " </td> "

	if gwOper == 1	
		cBody	 += "          	 <td>Emissão:</td> "
		cBody	 += "          	 <td>" +alltrim(DtoC(gwDtLc))+ "</td> "
		cBody	 += "      	    </tr> "
		cBody	 += "           <tr> "
		cBody	 += "            <td>Codigo Usuario:</td> "
		cBody	 += "            <td>"+alltrim(gwUsrIn)+"</td> "
		cBody	 += "            <td>Usuario: </td> "
		cBody	 += "            <td><b>" + alltrim(UsrFullName(gwUsrIn)) + "</b></td> "				
		cBody	 += "           </tr> "

	elseif gwOper == 2
		cBody	 += "          	 <td>Data Aprovação:</td> "
		cBody	 += "          	 <td>" +alltrim(DtoC(TMP->CT2_XDTAPV))+ "</td> "
		cBody	 += "      	    </tr> "
		cBody	 += "           <tr> "
		cBody	 += "            <td>Codigo Usuario:</td> "
		cBody	 += "            <td>"+alltrim(TMP->CT2_XUSRAPV)+"</td> "
		cBody	 += "            <td>Usuario Aprovador: </td> "
		cBody	 += "            <td><b>" + alltrim(UsrFullName(TMP->CT2_XUSRAPV)) + "</b></td> "				
		cBody	 += "           </tr> "
	endif

	cBody	 += "           <tr> "
	cBody	 += "            <td>Valor Digitado: </td> "
	cBody	 += "            <td><b>" + cValtoChar(round(gwValDig,2)) + "</b></td> "				
	cBody	 += "           </tr> "
	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "

	u_sendMail(cCC,cBcc,cAssunto,cBody,cFile)
	
	restArea(aArea)
return
