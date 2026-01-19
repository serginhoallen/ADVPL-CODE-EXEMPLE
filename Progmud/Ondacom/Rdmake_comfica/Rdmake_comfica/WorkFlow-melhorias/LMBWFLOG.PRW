#INCLUDE 'APWEBEX.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TBICONN.CH'

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma³ LMBWFLOG   ºAutor  ³Elizabete  O. Brito  º Data ³  03/01/20  º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³ Rotina para executar o Envio\Retorno do Formulario de         º±±
±±º          Autenticacao via ADVPL ASP                                     º±±
±±ÌÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßPROßßßßßßßßßßßßßßßßßßßßßßß
* Obs: A chamada no navegador devera ser:                                    º±±
º±± Http://servidor:porta/u_lmbwflog.apw?cTipOp=XXXXXX&cNumero=xxxxxx&cEmp=xx&cFil=xx&cRegSCR==xxxxxx
±±º Alteracoes:                                                             º±±
±±º 01/08/23- Inclusao do retorno de erro de autenticacao de senha na       º±±
º±±           aprovacao via WF (Thabata Castilho)                           º±±
*/
User Function LMBWFLOG
Local cHtml := ''

PutGlbValue("lLoginOk", "1")

Web Extended Init cHtml

If HttpGet->cTipOp <> Nil
	ConOut( '*** Executando processo de Envio de WF de autenticacao ***' )
	ConOut( '***Abrindo empresa ' + HttpGet->cEmp + ' Filial ' + HttpGet->cFil + ' , conforme parametros passados. ***' )

	u_StartWebEx(  HttpGet->cEmp ,  HttpGet->cFil , .T. )

	IF !EMPTY( (cMsgErro := U_RegAprov(HttpGet->cRegSCR)) )
		cHtml := U_RespServ(cMsgErro)
	Else
		ConOut( '*** Montando html para envio de WF de autenticacao de ' + HttpGet->cTipOp + ': ' + HttpGet->cNumero + '***' )          
		cHtml := h_LMBWFLOG()          // Rotina que monta o formulário de autenticacao
	EndIf
Else
	ConOut( '*** Executando processo de Retorno de WF de autenticacao ***' )
	ConOut( '***Abrindo empresa ' + HttpPost->cEmp + ' Filial ' + HttpPost->cFil + ' , conforme parametros passados. ***' )

	u_StartWebEx(  HttpPost->cEmp ,  HttpPost->cFil , .T. )

	IF !EMPTY( (cMsgErro := U_RegAprov(HttpPost->CRREG)) )
		cHtml := U_RespServ(cMsgErro)
	Else
		Conout('*** Retorno do Workflow - Realizando a validacao da senha do usuario do Reg: ' + ALLTRIM(HttpPost->CRREG) + ' ***')
		SCR->(dbGoto(VAL(HttpPost->CRREG)))
		StartJob("U_LMBVLLOG", GetEnvServer(), .T., HttpPost->cEmp, HttpPost->cFil, UsrRetName(SCR->CR_USER), HttpPost->CodKey, @cHtml)
		If Empty(cHtml) .And. GetGlbValue("lLoginOk") == "1"
			Conout('*** Retorno do Workflow - Usuário : ' + SCR->CR_USER + ' validado! ***')
			SCR->( DbSetOrder( 1 ) )   
			SCR->( dbGoto(VAL(HttpPost->CRREG)) )
		
			SC7->( DbSetOrder( 1 ) )   
			SC7->( DbSeek( xFilial("SC7") + LEFT(SCR->CR_NUM, LEN(SC7->C7_NUM)) ) )
		
			Conout('*** Criando WF de Aprovacao para o PC : ' + SC7->C7_NUM + ' ***')
			cHtml := h_LMBFRMPC()
		else
			//Thabata Castilho 01/08/23 - mostrar erro de senha
			cHtml := U_RespServ("Usuario e\ou senha Invalido. Processo de Aprovacao nao sera efetuado.")	
		EndIf
	EndIf
EndIf

Web Extended End

Return cHtml


/*************************************************************
/ RespServ - Rotina que retorna a resposta para o servidor   /
 ************************************************************/
User Function RespServ(cResp)
Local cHtml := ""

cHtml := '<html>'
cHtml += '<body>'"
cHtml += '<style type="text/css">'
cHtml += '.table  {border-bottom:1px solid #999; border-right:1px solid #999; border-left:1px solid #999; border-top:1px solid #999; margin:1em auto}'
cHtml += '.top_bg {background-color:#98FB98; center repeat-x; margin:0; padding:0; font-family: Verdana, Arial; font-size: 17px}'
cHtml += '</style>'
cHtml += '<table width="100%" class="table">'
cHtml += '<tr>'
cHtml += '<td align="left" class="top_bg" height="50px"><b>' + cResp + '</b></td>'
cHtml += '</tr>'
cHtml += '</table>'
cHtml += '</body>'
cHtml += '</html>'

Return cHtml 


/******************************************************************************************************************
/ RegAprov - Rotina que localiza o registro correspondente da alcada, verificando se encontrou, se esta deletado   /
 ******************************************************************************************************************/
User Function RegAprov(cRegSCR, cTipDoc)
Local cQrySCR := "", cMsgErro := ''

Default cTipDoc := "PC"

SC7->(DbSetOrder(1))
SCR->(DbSetOrder(1))
SE2->(DbSetOrder(1))
SC8->(DbSetOrder(1))

cQrySCR := "SELECT D_E_L_E_T_ AS REGDEL, CR_FILIAL, CR_TIPO, CR_NUM, CR_APROV, CR_GRUPO, CR_NIVEL FROM " + RetSqlName("SCR") 
cQrySCR += " WHERE R_E_C_N_O_ = " + cRegSCR

If SELECT("QSCR") > 0
	QSCR->(dbCloseArea())
EndIf
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySCR),"QSCR",.T.,.T.)	

If QSCR->(eof()) 
	// SCR não existe
	Conout("*** Registro de Aprovacao nao encontrado na base de dados (Reg SCR: " + cRegSCR + "). ***")
	cMsgErro := 'Registro de Aprovacao nao encontrado na base de dados (' + cRegSCR + ').'
//	cMsgErro := 'Approval record not found in database (' + cRegSCR + ').'

ElseIf QSCR->REGDEL <> ' '
	// SCR existe, mas esta deletado
	cCompl := ''
	// EOB - 03/03/2021 - Verifica se encontra o documento, conforme o tipo
	If cTipDoc == "PC"
		If SC7->( DbSeek( xFilial("SC7") + LEFT(QSCR->CR_NUM, LEN(SC7->C7_NUM)) ) )
			cCompl := IIF(SC7->C7_TIPO = 1, 'Pedido de Compra: ', 'Autorizacao de Entrega: ') + ALLTRIM(QSCR->CR_NUM) 
		EndIf
	/*
	ElseIf cTipDoc == "SC"
		If SC1->( DbSeek( xFilial("SC1") + LEFT(QSCR->CR_NUM, LEN(SC1->C1_NUM)) ) )
			cCompl := 'Solicitacao de Compra: ' + ALLTRIM(QSCR->CR_NUM)
		EndIf
	*/
	EndIf
	Conout("*** Registro de Aprovacao ref. " + cCompl + " nao encontrado na base de dados. ***")
	cMsgErro := 'Registro de aprovacao ref. ' + cCompl + ' nao encontrado na base de dados.'

Else
	// SCR existe, nao esta deletado
	// Será verificado a existencia do documento e se ja foi processado
	// EOB - 03/03/2021 - Verifica se encontra o documento, conforme o tipo
	If cTipDoc == "PC"
		If !SC7->( DbSeek( xFilial("SC7") + LEFT(QSCR->CR_NUM, LEN(SC7->C7_NUM)) ) )
			Conout('*** Registro do Pedido - Filial: ' + cFilAnt + ' Pedido: ' + ALLTRIM(QSCR->CR_NUM) + ' nao encontrado na base de dados. ***')
			If SC7->C7_TIPO = 1
				cMsgErro := 'Pedido de compras ' + SC7->C7_NUM + ' nao encontrado na base de dados.'
//				cMsgErro := 'Purchase Order ' + ALLTRIM(QSCR->CR_NUM) + ' not found in database.'
			Else
				cMsgErro := 'Autorizacao de Entrega ' + SC7->C7_NUM + ' nao encontrado na base de dados.'
//				cMsgErro := 'Delivery Authorization ' + ALLTRIM(QSCR->CR_NUM) + ' not found in database.'
			EndIf	
		Else
			Conout('*** Registro SCR: ' + cRegSCR + ' Filial: ' + cFilAnt + ' Pedido: ' + ALLTRIM(QSCR->CR_NUM) + ' encontrado na base de dados ***')
		EndIf
	/*
	ElseIf cTipDoc == "SC"
		If !SC1->( DbSeek( xFilial("SC1") + LEFT(QSCR->CR_NUM, LEN(SC1->C1_NUM)) ) )
			Conout('*** Registro da SC - Filial: ' + cFilAnt + ' SC: ' + ALLTRIM(QSCR->CR_NUM) + ' nao encontrado na base de dados. ***')
			cMsgErro := 'Purchase Request ' + ALLTRIM(QSCR->CR_NUM) + ' not found in database.'
		Else
			Conout('*** Registro SCR: ' + cRegSCR + ' Filial: ' + cFilAnt + ' SC: ' + ALLTRIM(QSCR->CR_NUM) + ' encontrado na base de dados ***')
		EndIf
	*/
	EndIf

	IF EMPTY(cMsgErro)
		SCR->( dbGoto( VAL(cRegSCR) ) )
		DO While !SCR->(eof()) .AND. SCR->(CR_FILIAL + CR_TIPO + CR_NUM ) == QSCR->(CR_FILIAL + CR_TIPO + CR_NUM) 
			If SCR->CR_APROV == QSCR->CR_APROV .AND. SCR->CR_GRUPO == QSCR->CR_GRUPO .AND. SCR->CR_NIVEL == QSCR->CR_NIVEL
				Conout("*** Encontrou o reg.SCR - Filial: " + cFilAnt + ", " + cTipDoc + ": " + ALLTRIM(QSCR->CR_NUM) + ", Grupo: " + QSCR->CR_GRUPO + ", Aprov.: " + QSCR->CR_APROV + ", Nivel: " + QSCR->CR_NIVEL +  "***")
				If VAL(SCR->CR_STATUS) > 2
					If cTipDoc == "PC"
						If SC7->C7_TIPO = 1
							cMsgErro := 'Pedido de Compras ' + SC7->C7_NUM + ' ja processado!' 
//							cMsgErro := 'Purchase Order ' + SC7->C7_NUM + ' already processed.' 
						Else
							cMsgErro := 'Autorizacao de Entrega ' + SC7->C7_NUM + " ja processada!' 
//							cMsgErro := 'Delivery Authorization ' + SC7->C7_NUM + " already processed.' 
						EndIf
						Conout("*** Encontrou o reg. na SCR, porem, registro ja processado conforme PC + Grupo + Aprov + Nivel ***")
						Exit
					/*
					ElseIf cTipDoc == "SC"
						cMsgErro := 'Purchase Request ' + SC1->C1_NUM + ' already processed.' 
						Conout("*** Encontrou o reg. na SCR, porem, registro ja processado conforme SC + Grupo + Aprov + Nivel ***")
						Exit
					*/
					EndIf
				EndIf
			EndIf
			SCR->(dbSkip())
		EndDo
		SCR->( dbGoto( VAL(cRegSCR) ) )
	EndIf 
EndIf
QSCR->(dbCloseArea())

Return cMsgErro	


User Function LMBVLLOG(cEmpAux, cFilAux, cUsrAux, cPassAux, cHtml)

	RpcSetType(3)
	If !RpcSetEnv(cEmpAux, cFilAux, cUsrAux, cPassAux)
		Conout('*** Retorno do Workflow - Usuario Invalido')
		cHtml := U_RespServ("Usuario Invalido. Processo de Aprovacao nao sera efetuado.")
	//	cRet := U_RespServ("Invalid user. Approval process will not be performed.")
		PutGlbValue("lLoginOk", "2")
	Else
		RpcClearEnv()
	EndIf

Return Nil
