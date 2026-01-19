User Function CTBA020

	local aParam := PARAMIXB
	local xRet := .T.
	local oObj := ''
	local cIdPonto := ''
	local cIdModel := ''
	local lIsGrid := .F.
	local nLinha := 0
	local nQtdLinhas := 0
	local aArea := GetArea()
	local gwModel
	local oModelCT1 //Plano de contas  - CT1MASTER
	local oModelCVD //Plano de contas Referenciais - CVDDETAIL
	local oModelCTS //Visão gerencial - CTSDETAIL


	if aParam <> Nil
		oObj:= aParam[1]
		cIdPonto:= aParam[2]
		cIdModel:= aParam[3]
		lIsGrid := (Len(aParam) > 3)

		//		if lIsGrid
		//			nQtdLinhas := oObj:GetQtdLine()
		//			nLinha := oObj:=nLine
		//		endif

		//Validacao total do formulario, requer retorno logico
		if cIdPonto == 'FORMPOS'



			/*__________________________________________________________________________
			¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
			¦¦¦	MODELCOMMITNTTS 													  ¦¦¦
			¦¦+----------+------------------------------------------------------------¦¦¦
			¦¦¦Após a gravação total do modelo e fora da transação.					  ¦¦¦	
			¦¦¦Parâmetros Recebidos:												  ¦¦¦	
			¦¦¦	1     O        Objeto do formulário ou do modelo, conforme o caso	  ¦¦¦	
			¦¦¦	2     C        ID do local de execução do ponto de entrada			  ¦¦¦	
			¦¦¦	3     C        ID do formulário										  ¦¦¦	
			¦¦+----------+------------------------------------------------------------¦¦¦
			¦¦¦Retorno:																  ¦¦¦	
			¦¦¦Não espera retorno													  ¦¦¦	
			¦¦+-----------------------------------------------------------------------+¦¦
			¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
			*/
		elseif cIdPonto == 'MODELCOMMITNTTS' 
			gwModel		:= FWModelActive()
			oFieldCT1 := gwModel:GetModel("CT1MASTER") // Pegar o objeto de campos
			nOp := gwModel:GetOperation() // 1 - View; 3 - Insert; 4 - Update; 5 - Delete; 6 - Only Update

			if nOp == 3
				fWorkFlow()
			endif

			/*__________________________________________________________________________
			¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
			¦¦¦	FORMCOMMITTTSPRE 													  ¦¦¦
			¦¦+----------+------------------------------------------------------------¦¦¦
			¦¦¦Antes da gravação da tabela do formulário.				  			  ¦¦¦	
			¦¦¦Parâmetros Recebidos:											      ¦¦¦
			¦¦¦1     O        Objeto do formulário ou do modelo, conforme o caso      ¦¦¦
			¦¦¦2     C        ID do local de execução do ponto de entrada			  ¦¦¦
			¦¦¦3     C        ID do formulário										  ¦¦¦
			¦¦¦4     L        Se .T. indica novo registro (Inclusão)                  ¦¦¦
			¦¦¦  			  se .F. registro já existente (Alteração / Exclusão)	  ¦¦¦	
			¦¦+----------+------------------------------------------------------------¦¦¦
			¦¦¦Retorno:																  ¦¦¦	
			¦¦¦Não espera retorno													  ¦¦¦	
			¦¦+-----------------------------------------------------------------------+¦¦
			¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
			*/
		elseif cIdPonto == 'FORMCOMMITTTSPRE'	

		endif
	endif
	restArea(aArea)
return xRet


static function fWorkFlow()
	local cCC := ""
	local cBCC := ""
	local cAssunto := ""
	local cBody := ""
	local cFile := ""
	local gwEvent := "995" // 995 - INCLUSAO DE CONTAS CONTABEIS 
	local lWFICont := GetMV("MV_XWFICON",,.F.) //Habilitar/Desabilitar Workflow inclusao de Conta  
	
	if !lWFICont
		return
	endif
	
	cCC := u_fMailEvent(gwEvent)
	cAssunto := "Inclusão de Nova Conta Contábil: " + alltrim(oFieldCT1:getValue("CT1_CONTA")) + " - " + alltrim(oFieldCT1:getValue("CT1_DESC01"))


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
	cBody	 += " <body> "
	cBody	 += " <div style=' 120%; vertical-align: middle; text-align:center; font-family:verdana; font-size: 250%; color: #FFFFFF; background-color: #1E90FF; border: 0px solid black; '> "
	cBody	 += " <p> " + cAssunto + " </p> 
	cBody	 += " </div > " 
	cBody	 += " <div class='container' > "
	cBody	 += "   <header>  " //<img src='http://portaldocandidato.triunfoconcebra.com.br/pc/imagens-rh/topo_fundo.jpg' width='1216' height='149'> "
	cBody	 += "       <table width='623' border='0'> "
	cBody	 += "         <tbody> "
	cBody	 += "           <tr> "
	cBody	 += "            <td width='159'>Conta:</td> "
	cBody	 += "            <td width='448' style = ' font-size: 150%; color: blue'  > <b>" + alltrim(oFieldCT1:getValue("CT1_CONTA")) + " - " + alltrim(oFieldCT1:getValue("CT1_DESC01")) + " </b></td> "
	cBody	 += "        	</tr> "		
	cBody	 += "        	<tr> "
	cBody	 += "            <td>Data de Inclusão:</td> "
	cBody	 += "            <td>" + DtoC(date())+" - " + Time() + " </td> "
	cBody	 += "      	    </tr> "
	cBody	 += "           <tr> "
	cBody	 += "            <td>Usuario: </td> "
	cBody	 += "            <td><b>" + AllTrim(cUserName) + "</b></td> "				
	cBody	 += "           </tr> "
	cBody	 += "        </tbody> "
	cBody	 += "     </table> "
	cBody	 += "  </header> "
	cBody	 += " </div> "
	cBody	 += " </body> "
	cBody	 += " </html> "

	u_sendMail(cCC,cBCC,cAssunto,cBody,cFile)


return 