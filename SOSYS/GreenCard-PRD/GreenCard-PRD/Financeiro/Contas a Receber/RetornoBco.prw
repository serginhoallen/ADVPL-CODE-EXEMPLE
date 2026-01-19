#Include "PROTHEUS.CH"
#Include "AP5MAIL.CH"
#include "tbiconn.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"
#include "FINA205.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RetornoBco.PRW                                                            ##
// Tipo......: ( ) Programa  ( ) Gatilho  ( ) Ponto de Entrada (x) Schedule         ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight							##
// Data......: 31/07/2023                                                           ##
// Objetivo..: Processa os arquivos de cobrança CNAB.                               ##
// 																					##
// ###################################################################################

User Function RetornoBco()
	
	Local aVetPar     := {}
	Local aArqLocal   := {}
	Local nB, nC      := 0
	Local cNomeArq    := ''
	Local cQuery      := ''
	Local cArqCfg     := ''
	Local cBnc	      := ''
	Local cAg         := ''
	Local cCart       := ''
	Local cModCNAB    := ''
	Local cDirArq     := ''
	Local cNomesNoDir := ''
	Local cAtuMoed    := ''
	Local aNomeArq    := ''

	Private cCon     := "" // Private para ser acessada do PE F200VAR
	Private lExecJob   := .T.
	Private aMsgSch    := {}
	Private aFA205R    := {}
	Private cCadastro  := "Retorno Bancario Automatico (Receber) - "
	
	ConOut("== BAIXAARQ INICIO >> "+cCadastro+Dtoc(Date())+" "+Time())
	RPCSetType(3)
	RpcSetEnv('01', '01', 'Admin')

	// Deve ser criado os diretórios pelo fonte na primeira execução de forma manual pois o acesso não é permitido se for criado pelo FTP.
	//FERASE('/nexxera/BK/gcard_bradesco-cobranca-92559830000171/cob_237_400_7896771_230304_00000.ret')
	//FERASE('/nexxera/BK/gcard_bradesco-cobranca-92559830000171/cob_237_400_4290681_230318_000000.ret')
	//FERASE('/nexxera/BK/gcard_bradesco-cobranca-92559830000171/cob_237_400_7896771_230303_00000.ret')
	//FERASE('/nexxera/BK/gcard_bradesco-cobranca-92559830000171/cob_237_400_4290681_230319_000000.ret')
	
	/*
	MakeDir('\nexxera\BK\')
	MakeDir('\nexxera\BK\gcard_abc-extrato-92559830000171')
	MakeDir('\nexxera\BK\gcard_banrisul-pagamento-92559830000171')
	MakeDir('\nexxera\BK\gcard_bb-pagamento-92559830000171')
	MakeDir('\nexxera\BK\gcard_brad_auto')
	MakeDir('\nexxera\BK\gcard_bradesco-cobranca-92559830000171')
	MakeDir('\nexxera\BK\gcard_bradesco-extrato-92559830000171')
	MakeDir('\nexxera\BK\gcard_bradesco-pagamento-92559830000171')
	MakeDir('\nexxera\BK\gcard_cef-pagamento-92559830000171')
	MakeDir('\nexxera\BK\gcard_itau-cobranca-92559830000171')
	MakeDir('\nexxera\BK\gcard_itau-extrato-92559830000171')
	MakeDir('\nexxera\BK\gcard_itau-pagamento-92559830000171')
	MakeDir('\nexxera\BK\gcard_santander-pagamento-92559830000171')
	MakeDir('\nexxera\BK\greencard_redecard')
	MakeDir('\nexxera\BK\0-gcard_gcard_old')
	MakeDir('\nexxera\BK\erro_processo')

	MsgAlert('Rodou')
Return
	//*/
	
	// Busco os bancos que fazem a baixa
	IIF( Select('T_SEE') !=0, T_SEE->(DbCLoseArea()),)
    cQuery := "SELECT EE_CODIGO, EE_AGENCIA, EE_CONTA, EE_SUBCTA, EE_DIRREC, EE_CFGREC, EE_BKPREC, EE_CNABRC, EE_ATUMOE, EE_OPER, EE_EXCFGRC, EE_NOMEARQ "
    cQuery += "FROM " + RetSqlName('SEE') + " WHERE D_E_L_E_T_ = '' AND "
    cQuery += "EE_DIRREC <> '' AND EE_CFGREC <> '' AND EE_BKPREC <> '' AND EE_CNABRC <> '' AND EE_RETAUT in ('1' ,'3') AND EE_ATUMOE <> '' "
    cQuery += "ORDER BY EE_CODIGO"
    cQuery := ChangeQuery(cQuery)
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SEE",.T.,.T.)
	
	nB := 1
	While T_SEE->(!Eof())
		ConOut("Processando banco " + T_SEE->EE_OPER)
		if nB == 1
			cArqCfg  := AllTrim(T_SEE->EE_CFGREC)
		elseif nB == 2 
			cArqCfg  := AllTrim(T_SEE->EE_EXCFGRC)
		endif 

		cDirBk   := AllTrim(T_SEE->EE_BKPREC)
		cBnc	 := T_SEE->EE_CODIGO
		cAg      := T_SEE->EE_AGENCIA
		cCon     := T_SEE->EE_CONTA
		cCart    := T_SEE->EE_SUBCTA
		cModCNAB := AllTrim(T_SEE->EE_CNABRC)
		cAtuMoed := AllTrim(T_SEE->EE_ATUMOE)
		cDirArq  := AllTrim(T_SEE->EE_DIRREC)
	
		aNomeArq := STRTOKARR2(AllTrim(T_SEE->EE_NOMEARQ), ';')
		cNomesNoDir := cDirArq + aNomeArq[nB]
		aArqLocal := Directory(cNomesNoDir)

		For nC := 1 to Len(aArqLocal)
			cNomeArq := AllTrim(aArqLocal[nC,1])
			if __CopyFile(cDirArq + cNomeArq, 'system/' + cNomeArq) 
				ConOut("BAIXAARQ = Arquivo: "+cNomeArq)

				aVetPar := {{"mv_par01"	, 2                   },; // 01 Mostra Lanc Contab ?
							{"mv_par02"	, 2   	   	          },; // 02 Aglut Lancamentos ?
							{"mv_par03"	, Val(cAtuMoed)       },; // 03 Atualiza Moedas por ?
							{"mv_par04"	, 'system/' + cNomeArq},; // 04 Arquivo de Entrada ?
							{"mv_par05"	, cArqCfg 	          },; // 05 Arquivo de Config ?
							{"mv_par06"	, cBnc	   	          },; // 06 Codigo do Banco ?
							{"mv_par07"	, cAg  	 	          },; // 07 Codigo da Agencia ?
							{"mv_par08"	, cCon 		          },; // 08 Codigo da Conta ?
							{"mv_par09"	, cCart	   	          },; // 09 Codigo da Sub-Conta ?
							{"mv_par10"	, 2  	   	          },; // 10 Abate Desc Comissao ?
							{"mv_par11"	, 2 	   	          },; // 11 Contabiliza On Line ?
							{"mv_par12"	, Val(cModCNAB)       },; // 12 Configuracao CNAB ?
							{"mv_par13"	, 2                   },; // 13 Processa Filial?
							{"mv_par14"	, 2                   },; // 14 Contabiliza Transferencia ?
							{"mv_par15"	, 2                   },; // 15 Considera Dias de Retencao ?
							{"mv_par16"	, 2                   },; // 16 Cons.Juros Comissão ? 
							{"mv_par17"	, 2                   }}  // 17 Retenção Bancária Despesas ?  

				aMsgSch := {} // controle de mensagens de erro
				aFA205R := {} // controle de titulos baixados // E1_NUM / E1_CLIENTE / E1_LOJA / dDataCred / E1_VALOR / nValRec / cStProc
				SaveInter()
				FINA200(Nil, aVetPar) // executa a rotina de recebimento
				RestInter()

				// Copia para o destino e apaga o arquivo no inbox e na system
				// ajustar para copiar para bkp ou erro, por enquanto só para bkp
				if __CopyFile(cDirArq + cNomeArq, cDirBk + cNomeArq) 
					Ferase(cDirArq + cNomeArq) 
					Ferase('system/' + cNomeArq) 
				Endif

				if Len(aMsgSch) > 0
					EnvMail(cCadastro, cDirArq+aVetPar[04,2], aMsgSch) // "Retorno Bancario Automatico (Receber)" 
				endif 
			else 
				Loop
			endif
		next nC 

		ConOut("Arquivo baixado >> "+cCadastro+Dtoc(Date())+" "+Time())
		if !Empty(T_SEE->EE_EXCFGRC) .AND. Len(aNomeArq) > 1 .AND. nB < 2
			nB++
		else 
			nB := 1
			T_SEE->(DbSkip())
		endif 
	EndDo 
	ConOut("Processo Finalizado")
	RpcClearEnv()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EnvMail ³ Autor ³ Aldo Barbosa dos Santos        ³08/06/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Prepara os dados para envio de email 						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function EnvMail(cTitulo,cArq, aMsgSch, lEnvAtch)
	
	Local aArea			:= GetArea()
	Local lSendMail		:= .F.
	Local nAux			:= 0
	Local cSubject		:= ""
	Local cBody			:= ""
	Local cMsgErr     	:= ""
	Local aDestE	  	:= {}
	Local cDestE  		:= GetMv("MV_RETMAIL",, "") // destinatarios do email de retorno automatico via schedule
	Local lEnvMail	    := ExistBlock('EnvMail')  // ponto de entrada que permite ajustar envio de email
	Local aEnvMail	    := {}
	Local cAttach     	:= ""

	Default cTitulo := "Retorno Bancario Automatico"
	Default cArq    := "ARQ.NAO.INFORMADO"
	Default lEnvAtch:= .T.  // envia ou nao o arquivo como attach

	// se o parametro de destinatarios de envio de email estiver vazio ignora o envio
	If ValType(cDestE) <> "C" .or. Empty(cDestE)
		Return Nil
	EndIf

	aDestE := StrTokArr(cDestE,";")
	If Len(aDestE) == 0
		Return Nil
	EndIf

	cSubject	:= cTitulo + ' - Arquivo: '+cArq + '  Processamento: ' +Dtoc(dDataBase) + ' - ' + Time()

	// corpo principal do email com o resumo do emvio
	cBody	:= '<HTML>'
	cBody	+= ' <HEAD>'
	cBody	+= '  <TITLE>'+cTitulo+' - Arquivo: '+cArq+'</TITLE>'
	cBody	+= ' </HEAD>'
	cBody	+= ' <BODY>'
	cBody	+= '  <H1>'
	cBody	+= '   <FONT SIZE="4" COLOR="#000099">'
	cBody	+= '    <B>'+cTitulo+'</B>'
	cBody	+= '   </FONT>'
	cBody	+= '  </H1>'
	cBody += '  <BR>
	cBody	+= '   <FONT SIZE="3" COLOR="#000099">'
	cBody	+= '    <B>Arquivo: '+cArq+'</B>'
	cBody	+= '   </FONT>'
	cBody	+= '  <H1><HR></H1>'

	// adiciona as mensagens contidas no vetor
	If Len(aMsgSch) >= 0
		cBody	+= '  <H1>'
		cBody	+= '   <FONT SIZE="3" COLOR="#000000">'
		cBody	+= '    Mensagens do Processamento : '
		cBody	+= '   </FONT>'
		cBody	+= '  </H1>'

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³MONTAGEM DO E-MAIL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Len(aMsgSch) == 0
			cBody += '<BR>&nbsp;&nbsp;-&nbsp;Processamento sem inconsistencias'
		Else
			For nAux := 1 To Len(aMsgSch)
				cBody += '<BR>&nbsp;&nbsp;-&nbsp;' + aMsgSch[nAux]
			Next
		Endif	
		cBody	+= '  <H1><HR></H1>'
	EndIf

	cBody	+= '  <H1>'
	cBody	+= '   <FONT SIZE="2" COLOR="#FF0000">'
	cBody	+= '    '+cSubject
	cBody	+= '   </FONT>'
	cBody	+= '  </H1>'
	cBody	+= ' </BODY>'
	cBody	+= '</HTML>'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PONTO DE ENTRADA PARA MANIPULAR A MENSAGEM         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lEnvMail 
		aEnvMail := ExecBlock('EnvMail',.F.,.F.,{cSubject,cBody,aDestE,aMsgSch})
		
		If ValType(aEnvMail ) == 'A'
			If ValType(aEnvMail[1]) == 'C'
				cSubject := aEnvMail[1]  			// assunto
			EndIf
			If ValType(aEnvMail[2]) == 'C'
				cBody  	:= aEnvMail[2]  			// corpo do email
			EndIf
			If ValType(aEnvMail[3]) == 'A'
				aDestE	:= aClone(aEnvMail[3])  // destinatarios
			EndIf
			If ValType(aEnvMail[4]) == 'A'
				aMsgSch := aClone(aEnvMail[4])		// mensagens de erro
			EndIf
		EndIf
	Endif

	// processa o relatorio de processamento e grava fisicamente no disco retornando o nome com o caminho
	if lEnvAtch
		cPath		:=ALLTRIM(GETMV('MV_RELT'))
		wnrel 	:= Substr(cArq,rat("\",cArq)+1,len(cArq))           //Nome Default do relatorio em Disco
		wnrel		:= Substr(wnrel,1, rat(".",wnrel)-1)
		if File(cPath+wnrel+".##R")
			cAttach := cPath+wnrel+".##R"
		Endif	
	Endif

	// se nao tem assunto, ou corpo, ou destinatario - nao envia email para nao dar erro
	If ! Empty(cSubject) .and. !Empty(cBody) .and. !Empty(aDestE)
		lSendMail 	:= FA205SENDMAIL( aDestE, cSubject, cBody, cAttach )

		If !lSendMail .And. !Empty(cMsgErr)
			ConOut(cMsgErr)  //-- Ocorreu um problema no envio do e-mail:
		EndIf
	EndIf

	RestArea(aArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA205SENDMAIL ºAutor  ³ Aldo Barbosa dos Santos  º Data ³ 10/06/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de envio de e-mail                                             º±±
±±º          ³                                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA205                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FA205SendMail( aDest, cAssunto, cMensagem, cAttach )
	Local aArea     := GetArea()
	Local cEmailTo  := ""								// E-mail de destino
	Local cEmailBcc := ""								// E-mail de copia
	Local lResult   := .F.								// Se a conexao com o SMPT esta ok
	Local cError    := ""								// String de erro
	Local lRelauth  := SuperGetMv("MV_RELAUTH",, .F.)	// Parametro que indica se existe autenticacao no e-mail
	Local lRet	    := .F.								// Se tem autorizacao para o envio de e-mail
	Local cCtaAut   := Trim(GetMV('MV_RELAUSR')) 		// usuario para Autenticacao Ex.: fuladetal
	Local cConta    := Trim(GetMV('MV_RELACNT')) 		// Conta Autenticacao Ex.: fuladetal@fulano.com.br
	Local cPsw      := Trim(GetMV('MV_RELAPSW')) 		// Senha de acesso Ex.: 123abc
	Local cServer   := Trim(GetMV('MV_RELSERV')) 		// Ex.: smtp.ig.com.br ou 200.181.100.51
	Local cFrom	    := Trim(GetMV('MV_RELFROM')) 		// e-mail utilizado no campo From'MV_RELACNT' ou 'MV_RELFROM' e 'MV_RELPSW'
	Local nCntFor

	Default cAttach := ""  

	// remonta os destinatarios utilizando o vetor
	cEmail := ""
	For nCntFor := 1 To Len(aDest)
		If !Empty(cEmail)
			cEmail += ';'
		EndIf
		cEmail += aDest[nCntFor]
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia o mail para a lista selecionada. Envia como BCC para que a pessoa pense³
	//³que somente ela recebeu aquele email, tornando o email mais personalizado.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cEmailTo := cEmail
	//If At( ";", cEmail ) > 0 // existe um segundo e-mail.
	//	cEmailBcc := SubStr( cEmail, At( ";", cEmail ) + 1, Len( cEmail ) )
	//Endif

	CONNECT SMTP SERVER cServer ACCOUNT cConta PASSWORD cPsw RESULT lResult

	// Se a conexao com o SMPT esta ok
	If lResult
		
		// Se existe autenticacao para envio valida pela funcao MAILAUTH
		If lRelauth
			lRet := Mailauth( cCtaAut, cPsw )
		Else
			lRet := .T.
		Endif
		
		If lRet
			SEND MAIL; 
			FROM 		cFrom;
			TO      	cEmailTo;
			BCC     	cEmailBcc;
			SUBJECT 	cAssunto;
			BODY    	cMensagem;
			ATTACHMENT  cAttach  ;
			RESULT 		lResult
			
			If !lResult
				//Erro no envio do email
				GET MAIL ERROR cError
				If !IsBlind()
					Help( " ", 1, "01 - " + "ATENCAO", , cError + " " + cEmailTo, 4, 5 )
				Else
					ApMsgInfo( "01 - " + "ATENCAO" + " " + cError + " " + cEmailTo )
				EndIf
			Endif
			
		Else
			GET MAIL ERROR cError
			If !IsBlind()
				Help( " ", 1, "02 - " + STR0015, , cError, 4, 5 ) // "Autenticacao"
			Else
				ApMsgInfo("02 - " + STR0016+" "+STR0017 )
			EndIf
		Endif
		
		DISCONNECT SMTP SERVER
	Else
		//Erro na conexao com o SMTP Server
		GET MAIL ERROR cError
		If !IsBlind()
			Help( " ", 1, "03 - " + "ATENCAO", , cError, 4, 5 )
		Else
			ApMsgInfo( "03 - " + "ATENCAO" + " " + cError )
		EndIf
	Endif
	
	RestArea( aArea )
Return( lResult )
