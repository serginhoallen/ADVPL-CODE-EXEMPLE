#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "FILEIO.CH"
#include 'parmtype.ch'

/*/{Protheus.doc} SLBS011
Efetua o envio de mensagens de cobraça por e-mail
@type function
@author Márcio Borges
@since 04/10/2018
@version P12.1.17

@return nil
/*/

User Function SLBS011() //Funcao do Schedule


	Private lViaSchedule
	Private cRotina   := "SLBS011"

	IF Type("aParam") == "U"
		aParam := {"01","0101"} // caso nao receba nenhum parametro
	ENDIF

	IF Type("dDatabase") == "U" // Se rodado via workflow a variável dDatabase estara disponivel somente apos o Prepare Environment
		lViaSchedule := .T.
	ELSE
		lViaSchedule := .F.
	ENDIF

	CONOUT(cRotina + " - Variével lViaSchedule :")
	CONOUT(lViaSchedule)


	IF lViaSchedule
		cEmp := aParam[01]
		cFil := aParam[02]
		//cUser:= aParam[03]

		conout( cRotina + " -  VIA Schedule - Preparando Environment")
		WFPrepEnv(cEmp,cFil,cRotina)	
	ELSE
		Conout( cRotina + " -  VIA MENU    - Preparando Environment ")
	ENDIF
	
	Executa() //Chama a função para execução

	IF lViaSchedule
		Conout( cRotina + " -  VIA SCHEDULE    -  Job executado com sucesso.. FINALIZANDO ENVIRONMENT ")
		Reset Environment
	ELSE
		Conout( cRotina + " -  VIA MENU -  Job executado com sucesso.. FINALIZANDO ENVIRONMENT ")
	ENDIF
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º SLBM010 - CHAMADA DIRETA VIA MENU                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Executa()

Local aDias	:= {5,0,-2,-3,-4,-5,-6,-7} //#20920 - Rafael Loureiro >> ver condições de envio das mensagens
Local i 

Private  cNatOrgPub	:= SuperGetMV("MV_YNATOPU",,"101005#1010051#1010052") // Natureza utilizada para Órgãos Públicos


IF Type("lViaSchedule") == "U"
		lViaSchedule := .F.
ENDIF

for i:= 1 to len(aDias)

	if lViaSchedule
		ProcEml(dDatabase+aDias[i])
	else
		Processa( {|| ProcEml((dDatabase+aDias[i])) },"Aguarde o envio de e-mails ..." )
	endif
next i

if lViaSchedule
	Conout("ENVIO DE MENSAGENS DE COBRANCA -- Processo finalizado: " + dtoc(dDataBase) + " - " + TIME())
else
	MsgInfo("ENVIO DE MENSAGENS DE COBRANCA -- Processo finalizado: " + dtoc(dDataBase) + " - " + TIME(),"|| F  I  M ||")
	Conout("ENVIO DE MENSAGENS DE COBRANCA -- Processo finalizado: " + dtoc(dDataBase) + " - " + TIME())
endif

Return


///////////////////////////////////////////////////////////////////////
//Função que seleciona os títulos de acordo com a data e faz o envio //
///////////////////////////////////////////////////////////////////////

Static Function ProcEML(dData)

Local cQuery
Local aCliente := {}
Local aTitulos := {}

if Select("TEMP") <> 0
	TEMP->(DbCloseArea())
endif


	// ENVIA E-MAIL POR CLIENTE - VENCIDOS A N DIAS OU MAIS
	nDiffData := DateDiffDay(dDatabase,dData)
	lAtraso   := dData < dDatabase

cQuery := "SELECT SA1.A1_COD AS CODIGO,SA1.A1_LOJA AS LOJA,SA1.A1_NOME AS NOME,LOWER(SA1.A1_FEMAIL) AS EMAIL, " + CRLF
cQuery += "       SE1.E1_NUM AS DUPLICATA,SE1.E1_PARCELA AS PARCELA,SE1.E1_VENCREA AS VENCIMENTO,SE1.E1_SALDO AS VALOR, " + CRLF
cQuery += " ISNULL((SELECT A3_EMAIL FROM SA3010 A3 WHERE A3_FILIAL = '01' AND A3.D_E_L_E_T_ <> '*' AND A3.A3_COD = A1_VEND),' ') MAILVND "
cQuery += "FROM  "+RetSqlName("SE1")+" SE1 INNER JOIN "+RetSqlName("SA1")+" SA1 ON SE1.E1_CLIENTE = SA1.A1_COD AND SE1.E1_LOJA = SA1.A1_LOJA " + CRLF
cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' AND SA1.D_E_L_E_T_ <> '*' " + CRLF
cQuery += "  AND SE1.E1_SALDO > 0 " + CRLF
cQuery += "  AND (SE1.E1_TIPO = 'NF' OR SE1.E1_TIPO = 'BOL' OR SE1.E1_TIPO = 'DP') " + CRLF
cQuery += "  AND SE1.E1_VENCREA = '"+ DtoS (dData) + "'  " + CRLF
cQuery += "  AND SA1.A1_FEMAIL LIKE '%@%' AND SA1.A1_FEMAIL LIKE '%.%' " + CRLF
 //se for atraso não considerar o rating, não enviar para orgão publico 
 If !lAtraso
 	cQuery += "  AND SA1.A1_RATING <= 80 "  + CRLF   //se for atraso não considerar o rating
 Endif
 //Não envia emails para natureza de empresas públicas
 cQuery += " AND  CHARINDEX (RTRIM(SE1.E1_NATUREZ) ,'" + cNatOrgPub + "') = 0 " 
 	//cquery += "  AND SA1.A1_COD IN (  '000176' ) " //apagar
cQuery += "ORDER BY SA1.A1_COD,SA1.A1_NOME,SA1.A1_FEMAIL " + CRLF

MyQuery(cQuery,"TEMP")
DBSelectArea("TEMP")
TEMP->(DbGoTop())

//Contagem de registros à processar
nProc := Contar("TEMP","!Eof()")
ProcRegua(nProc)
TEMP->(DbGoTop())

nRegP := 0
nPerc := 0

While TEMP->(!EOF())

	nRegP ++
	nPerc := (nRegP/nProc)*100

	if !lViaSchedule
		IncProc("Enviando: "+Transform(nPerc, "@E 999.99")+"%")
	endif

	cCodAnt := TEMP->CODIGO
	cLojAnt := TEMP->LOJA

	AAdd(aCliente, {TEMP->CODIGO, TEMP->LOJA, TEMP->NOME, TEMP->EMAIL,TEMP->MAILVND})

	While TEMP->CODIGO == cCodAnt .and. TEMP->LOJA == cLojAnt
		AAdd(aTitulos, {TEMP->DUPLICATA, TEMP->PARCELA, STOD(TEMP->VENCIMENTO), TEMP->VALOR})
		TEMP->(DbSkip())
	EndDo

	 EnvEmail(aCliente,aTitulos,lAtraso,nDiffData) //Cliente,Títulos,Atraso,Diferenca
	 
	aTitulos := {}
	aCliente := {}

EndDo
TEMP->(DbCloseArea())

Return(Nil)

/////////////////////////////////////////////////////////////////////
Static Function EnvEmail(aCliente,aTitulos,lAtraso,nDiffData)
Local X_CLICOD 	:= 1 // Código Cliente
Local X_CLILOJA := 2 // Loja Cliente
Local X_CLINOME := 3 // Nome Cliente
Local X_CLIEMAIL:= 4 // Email Cliente
Local X_VENDMAIL:= 5 // Email Vendedor

Local X_TITDUP 	:= 1 // Duplicata
Local X_TITPARC := 2 // Parcela
Local X_TITVENC := 3 // Vencimento
Local X_TITVLR  := 4 // Vencimento
Local nI

Local lProducao := .F.

/*
Local cServer	:= GetMV("MV_RELSERV")//"smtp.gmail.com:587"//"smtp.office365.com:587"//
Local cUser		:= GetMV("MV_RELAUSR")//"cobranca@sullab.com.br"//GetMV("ES_COBUSR") //Login Específico para a Rotina
Local cFrom		:= "cobranca@sullab.com.br" //IIF(lAtraso,"cobranca@sullab.com.br","financeiro@sullab.com")
Local cPass		:=  GetMV("MV_RELAPSW")//"Tusa8udr"//GetMV("ES_COBPASS")//Senha Específica para a Rotina
Local lAuth		:= GetMV("MV_RELAUTH")
Local nI		:= 0
Local cHtml     := ""

*/



	
	Local _cProdAmb		:= SuperGetMV("MV_AMBPROD",,"PRODUCAO") // Ambientes para considerar como producao
	
	//verifica serviço é producao ou outroas ambientes
	lProducao := (UPPER(Alltrim(GetEnvServer())) $ UPPER(_cProdAmb ))
	
	If lProducao
		cTo 		:= "mauro.silva@solutio.inf.br" //aCliente[01,X_CLIEMAIL]
		cCopia 		:= "" //aCliente[01,X_VENDMAIL] //IIF(lAtraso,"cobranca@sullab.com.br","financeiro@sullab.com")
		cCopiaOc	:= "" //SuperGetMV("MV_YML01",," ") //copia email para teste
	Else
		cTo 		:= "mauro.silva@solutio.inf.br" //"larissa.arend@sullab.com.br" //aCliente[X_CLIEMAIL]// //IIF(lAtraso,"cobranca@sullab.com.br","financeiro@sullab.com") //GetMV("ES_COBMAIL") //Email da Cobranca
		cCopia 		:= "" //"marcio.borges@solutio.inf.br"//"larissa.arend@sullab.com.br"
		cCopiaOc	:= ""
	Endif	

	// ####################
	// Assunto do E-mail ##
	// ####################
	
	If  !lAtraso //Se não está atrasado envia aviso de títulos a vencer
		If nDiffData == 0
			cAssunto := "("+aCliente[01, X_CLICOD] + ")- AVISO SULLAB - Aviso - Título(s) Vencendo Hoje - Data Ref " + DTOC(dDatabase)
		Else
			cAssunto := "("+aCliente[01, X_CLICOD] + ")- AVISO SULLAB - Aviso de vencimento de título(s)  em " + cValtochar(nDiffData) + " dias."
		Endif 
	Else
		cAssunto := "("+aCliente[01, X_CLICOD] + ")- AVISO SULLAB - Título(s) Vencido(s) há " + cValtochar(nDiffData) + " dias."
	Endif
	
	// Se não for ambientes de producao, adiciona mensagem de teste no assunto
	If !lProducao
		cAssunto := "TESTE - FAVOR DESCONSIDERAR: " + cAssunto
	Endif
	
	
	// ####################################################################
	// Caminho e Arquivo HTML do Link de Formulario de Cotação de Preços ##
	// ####################################################################
	
	IF !lAtraso
		If nDiffData == 5 
			cArqHtml := "\workflow\html_inadimplentes\tit_a_venc_5d.html"
		Else
			cArqHtml := "\workflow\html_inadimplentes\tit_a_venc_hoje.html"
		Endif
	Else // Atrasados
		If nDiffData == 7
			cArqHtml := "\workflow\html_inadimplentes\tit_vencidos_7_dias.html"
		ElseIf nDiffData == 2
			cArqHtml := "\workflow\html_inadimplentes\tit_vencidos_2_dias.html"
		Else
			cArqHtml := "\workflow\html_inadimplentes\tit_vencidos_n_dias.html"
		Endif
	Endif
	
	
	// #########################
	// Obtem o Usuario Logado ##
	// #########################
	cUsrCorrente := SubStr(cUsuario, 7, 15)
	//cUsrCorrente := __cUserID

	// #####################################################
	// Inicia o Processo de WorkFlow de envio de emails   ##
	// #####################################################
	o2Process := TWFProcess():New( "FLWWFF", cAssunto )

	// #########################################################
	// Cria uma Nova Tarefa Informando o HTML do Link de Envio ##
	// ##########################################################
	o2Process:NewTask( "Retorno de Ordem de Compra", cArqHtml )
	CONOUT("SLBS010-FLWWFF - Inicio processo envio email")


	// ###################################################################################################
	// Informa o Codigo e Descricao do Status do Processo Correspondente ao Inicio do Start de WorkFlow ##
	// ###################################################################################################
	cCodigoStatus := "100100"
	cDescricao    := "Inicio do Processo"


	// ####################################################################
	// Ratreabilidade com o Codigo do Status, Descricao e Usuario Logado ##
	// ####################################################################
	o2Process:Track( cCodigoStatus, cDescricao, cUsrCorrente)	
	CONOUT("SLBS010-FLWWFF -" + cCodigoStatus + " - " + cDescricao  )
	
	
	// ################################################################
	// Cria Objeto HTML do Processo de WorkFlow                      ##
	// ################################################################
	oHtml := o2Process:oHTML


	// ####################################################
	// Carrega a Data de Referência para display no HTML ##
	// ####################################################
	o2Process:oHTML:ValByName("CCLIENTE", aCliente[01, X_CLINOME])

	If lAtraso .and. nDiffData <> 7
		cMsg1 := ""
		If nDiffData == 6
			cMsg1 := 'Hoje &eacute; o nosso 5&ordm; (quinto) contato atrav&eacute;s do e-mail e ainda n&atilde;o obtivemos retorno referente ao pagamento dos t&iacute;tulos abaixo.&nbsp;<u>Refor&ccedil;amos que estes encontram-se vencidos h&aacute; 6 dias.'
		ElseIf nDiffData == 5
			cMsg1 := 'Informamos novamente que ainda n&atilde;o identificamos em nosso sistema o pagamento dos t&iacute;tulos vencidos relacionados abaixo, sendo que est&atilde;o vencidos h&aacute; 5 dias.'
		ElseIf nDiffData == 4
			cMsg1 := 'Ainda n&atilde;o identificamos em nosso sistema o pagamento dos t&iacute;tulos vencidos relacionados abaixo. Estes encontram-se vencidos h&aacute; 4 dias.'
		ElseIf nDiffData == 3
			cMsg1 := 'N&atilde;o identificamos em nosso sistema o pagamento dos t&iacute;tulos vencidos relacionados abaixo.'
		ElseIf nDiffData == 2
			cMsg1 := 'Enviamos a listagem dos t&iacute;tulos vencidos abaixo.</p><br><p>Para assegurar que seu faturamento n&atilde;o permane&ccedil;a bloqueado, entre em contato conosco ou regularize o pagamento o mais breve poss&iacute;vel.'
		Endif
		o2Process:oHTML:ValByName("CMSG1",cMsg1 )
		o2Process:oHTML:ValByName("CDIAS",Transform(nDiffData, "@E 99" ) )
	Endif
	
	
	For nI := 1 To Len(aTitulos)

		aAdd( (oHtml:ValByName( "IT.DUPLICATA"  ))		, aTitulos[nI, X_TITDUP]   )
		aAdd( (oHtml:ValByName( "IT.PARCELA"  ))		, aTitulos[nI, X_TITPARC] )
		aAdd( (oHtml:ValByName( "IT.VENCIMENTO"  ))	, DTOC(aTitulos[nI, X_TITVENC])  )
		aAdd( (oHtml:ValByName( "IT.VALOR"  ))		, Transform(aTitulos[nI, X_TITVLR], "@E 999,999,999.99" ) )
	Next nI



	// #####################################################################################
	// E-mail que Ira Receber a Notificacao de Aprovacao/Rejeicao do Processo de WorkFlow ##
	// #####################################################################################
	o2Process:cTo      := cTo
	If !Empty(cCopia)
		o2Process:cCC  := cCopia
	Endif
	If !Empty(cCopiaOc)
		o2Process:cBCC  := cCopiaOc
	Endif

	// ################################################################################################
	// Assunto do E-mail que Ira Receber a Notificacao de Aprovacao/Rejeicao do Processo de WorkFlow ##
	// ################################################################################################
	o2Process:cSubject := cAssunto

	// #############################################################################
	// Cria e Inicia o Processo de Envio de E-mail do WorkFlow de Ordem de Compra ##
	// #############################################################################
	o2Process:Start()

	// #######################
	// Finaliza o Processo  ##
	// #######################
	o2Process:Finish()    

Return



//####################################
//## Consulta SQL ao banco de dados ##
//####################################
Static Function MyQuery( cQuery , cursor )

	IF SELECT( cursor ) <> 0
		dbSelectArea(cursor)
		DbCloseArea(cursor)
	Endif

	TCQUERY cQuery NEW ALIAS (cursor)

Return
