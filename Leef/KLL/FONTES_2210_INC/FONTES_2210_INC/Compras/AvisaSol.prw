#include "PROTHEUS.CH"
#include "topconn.ch"

/*/{Protheus.doc} AvisaSol
Rotina que fará a busca pela SC e avisará ao solicitante que o produto
chegou na KLL 

@type function
@author Rafael Scheibler
@since 16/04/2020
@version P12.1.25

@return null
/*/

User Function AvisaSol()

Local cAliasSD1 := SD1->(GetArea())

Local aProdIN := {}
Local lJaEntrou

Local cQuery := ""

//Busca dados
DbSelectArea("SD1")
DbSetOrder(1)
DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.T.)

While !Eof() .and. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA == SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA

	DBSelectArea("SB1")
	DbSetOrder(1)
	DBSeek(xFilial("SB1")+SD1->D1_COD)

    lJaEntrou  := ASCAN( aProdIN , SD1->D1_COD) > 0

	IF ALLTRIM(SB1->B1_TIPO) $ "MP;MC;AI"

		//Verifica se tem Pedido de Compras
		if !empty(SD1->D1_PEDIDO) .AND. !lJaEntrou

			cNextAlias := GetNextAlias()
			cQuery := "SELECT SC1.C1_NUM,SC1.C1_SOLICIT,SC7.C7_EMISSAO "
			cQuery += "FROM "+RetSqlName("SC7")+" SC7 INNER JOIN "+RetSqlName("SC1")+" SC1 ON SC1.C1_FILIAL = SC7.C7_FILIAL AND SC1.C1_NUM = SC7.C7_NUMSC "
			cQuery += "WHERE SC7.D_E_L_E_T_ <> '*' AND SC1.D_E_L_E_T_ <> '*' "
			cQuery += "AND SC7.C7_PRODUTO = '"+SD1->D1_COD+"' "
			cQuery += "AND SC7.C7_NUM = '"+SD1->D1_PEDIDO+"' "

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cNextAlias,.F.,.T. )

			DBSelectArea(cNextAlias)
			(cNextAlias)->(DBGotop())

			_cSolicit := (cNextAlias)->C1_SOLICIT
			_cNumSC   := (cNextAlias)->C1_NUM
			_dEmissao := STOD((cNextAlias)->C7_EMISSAO)

			(cNextAlias)->(DbCloseArea())

			EnviaMail(_cSolicit,_dEmissao,SD1->D1_DOC,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_PEDIDO,_cNumSC,SD1->D1_COD)
			aaDD(aProdIN,SD1->D1_COD)

		endif
    
	ENDIF

    SD1->(DbSkip())
EndDo

RestArea(cAliasSD1)

Return


Static Function EnviaMail(cSolicita,dEmissao,cDoc,cFornece,cLojaF,cPedido,cNumSC,cProduto)

Local cDescProd := ALLTRIM(POSICIONE("SB1",1,xFilial("SB1")+cProduto,"SB1->B1_DESC"))
Local cNomeFor  := ALLTRIM(Posicione("SA2",1,xFilial("SA2")+cFornece+cLojaF,"SA2->A2_NREDUZ"))
Local aUsrAux   := FWSFAllUsers()

Local oServer
Local oMessage

Local cPopAddr  := GETMV( "ES_POP3") 	// Endereco do servidor POP3
Local cSMTPAddr := GETMV( "ES_SMTP") 	// Endereco do servidor SMTP
Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
Local lSSL      := GETMV( "MV_RELSSL")  	// Usa SSL
Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio
Local cAssunto	:= "KLL COMPRAS - CHEGADA DE MATERIAL"
Local cDestin	:= ""
Local cCopia	:= "user.protheus@safholland.com.br"
Local cBcc		:= ""
Local i

Private cMsgEnv := ""

//Pega os dados do Solicitante
/*
[n][1] Id da tabela de usuários (r_e_c_n_o_)
[n][2] Id do usuário
[n][3] Login do Usuário
[n][4] Nome do usuário
[n][5] email do usuário
[n][6] departamento do usuário
[n][7] cargo do usuário
*/
For i:=1 to len(aUsrAux)

	IF alltrim(aUsrAux[i,3]) == alltrim(cSolicita)
		cDestin   := alltrim(aUsrAux[i,5])
		cFullName := alltrim(aUsrAux[i,4])
		exit
	ENDIF

Next i

if EMPTY(cDestin)
	return
endif

//PREPARA MENSAGEM ORIGINAL PARA TODOS OS E-MAILS QUE SERÃO ENVIADOS
cMsgEnv := "<p>Ol&aacute; "+cFullName+",</p>"
cMsgEnv += "<p>O produto <strong>"+cProduto+"</strong> - <strong>"+cDescProd+"</strong> foi registrado como entrada!</p>"
//cMsgEnv += "<p>O pr&oacute;ximo passo &eacute; fazer a Solicita&ccedil;&atilde;o ao Armaz&eacute;m.</p>"
cMsgEnv += "<hr />"
cMsgEnv += "<p>Nota Fiscal: "+cDoc+"</p>"
cMsgEnv += "<p>Fornecedor: "+cNomeFor+"</p>"
cMsgEnv += "<p>Data: "+DTOC(Date())+"</p>"
cMsgEnv += "<p>Pedido de Compra: "+cPedido+"</p>"
cMsgEnv += "<p>Emiss&atilde;o do Pedido: "+DTOC(dEmissao)+"</p>"
cMsgEnv += "<p>Solicita&ccedil;&atilde;o de Compra: "+cNumSC+"</p>"
cMsgEnv += "<hr />"
cMsgEnv += "<p><strong>&gt;&gt; AVISO AUTOM&Aacute;TICO - N&Atilde;O RESPONDA ESTA MENSAGEM &lt;&lt;</strong></p>"
cMsgEnv += "<p>&nbsp;</p>"

    oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )

	oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com

	// Inicializa
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	if oServer:SetSMTPTimeout(nSMTPTime) != 0
	  U_xConout("[ERROR]Falha ao definir timeout")
	  return .F.
	endif

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cMsgEnv

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return
