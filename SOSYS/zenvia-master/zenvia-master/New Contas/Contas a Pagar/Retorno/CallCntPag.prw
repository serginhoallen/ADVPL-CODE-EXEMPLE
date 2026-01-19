#Include "PROTHEUS.CH"
#Include "AP5MAIL.CH"
#include "tbiconn.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"
#include "FINA205.ch"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: CallCntPag.PRW                                                            ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight   						##
// Data......: 03/07/2020                                                           ##
// Objetivo..: Comanda a baixa automática do retorno Contas a Pagar     			##
//																					##
// ###################################################################################

User Function CallCntP()
	
	//RPCSetType(3)
	//RpcSetEnv('01', '01', 'Admin')
	BAIXAPAG()
	//RpcClearEnv()

Return 

Static Function BAIXAPAG()

	Local cDiretorio := 'C:\Skyline\inbox\'//AllTrim(GetMv("MV_LBAIXAS",, "")) // Diretorio de Entrada retirado de MV por inicialização do sistema C:\Skyline\inbox\
	Local cArquivo   := "ZENVIA_CNAB240_ITAU_PAGRET*"
	Local cDirBk     := "C:\Skyline\Itau\Pagamento\Baixados\"
	Local aArq       := {}
	Local aVet650    := {}
	Local nA,nB      := 0
	Local cEmpresa   := 0 // Recebe a empresa que será usada
	Local oFile
	
	Private cCadastro  := "Recebimento - Contas a Pagar"
	Private aMsgSch  := {}
	Private lExecJob   := .T.

	ConOut("== CallCntPag - Inicio == ")

	aArq := Directory(cDiretorio+cArquivo)

	For nA := 1 to Len(aArq)
		// Lê o cabeçalho do arquivo para saber qual filial e banco usar
		oFile := FWFileReader():New(cDiretorio+aArq[nA][1])
		if (oFile:Open())
		    cEmpresa := SubStr(oFile:GetLine(),73,6)
		   	oFile:Close()
		endif

		If cEmpresa <> 'ZENVIA'
			cEmpresa := 'TV'
			RPCSetType(3)
			RpcSetEnv('01', '06', 'Admin') // Inicia o ambiente TotalVoice
		Else 
			RPCSetType(3)
			RpcSetEnv('01', '01', 'Admin') // Inicia o ambiente Zenvia
		EndIf 
		
		// atualiza o pergunte do FINR650
		ConOut("Arquivo de Entrada: "+aArq[nA][1])
		aVet650 := {	{mv_par01	, cDiretorio+aArq[nA][1] },; // 01 Arquivo de Entrada ?
						{mv_par02	, "itau.2pr    "         },; // 02 Arquivo de Config ?
						{mv_par03	, "341"                  },; // 03 Codigo do Banco ?
						{mv_par04	, "0579 "                },; // 04 Codigo da Agencia ?
						{mv_par05	, "00829     "           },; // 05 Codigo da Conta ?
						{mv_par06	, "001"                  },; // 06 Codigo da SubConta ?
						{mv_par07	, "2"	                 },; // 07 Carteira ?  1=Receber;2=Pagar
						{mv_par08	, "2"                    }}  // 08 Configuracao CNAB ?
			
		SX1->( dbSetORder(1)) // atualiza as perguntas do FINR650 conforme os dados do arquivo de bancos	            
		
		For nB := 1 to Len(aVet650)
			If SX1->( DbSeek(PadR("FIN650", Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
				Reclock("SX1",.F.)
				SX1->X1_CNT01 := aVet650[nB,2]
				if SX1->X1_GSC == "C"
					SX1->X1_PRESEL := Val(aVet650[nB,2])
				Endif
				SX1->( DbUnlock() )
			EndIf
		Next nB

		aMsgSch := {} // controle de mensagens de erro
					
		aFa205R := {} // controle de titulos baixados

		SaveInter()

		//FINR650() // executa a consistencia antes de executar o recebimento

		//FINA430()				
		U_F430(cDiretorio+aArq[nA][1],cEmpresa) // executa a rotina de recebimento

		RestInter()

		If Len(aMsgSch) == 0
			FA205MAIL(cCadastro,cDiretorio+aArq[nA][1],aMsgSch) // "Retorno Bancario Automatico (Receber)" 
			if _CopyFile(cDiretorio+aArq[nA][1], cDirBk+aArq[nA][1]) // Copia para o destino e apaga o arquivo no inbox e na system
				Ferase(cDiretorio+aArq[nA][1])
			Endif			
		EndIf
		Sleep(3000)		
		RpcClearEnv()
	Next nA
	ConOut("2- Recebimento - FIM  >> "+cCadastro+Dtoc(Date())+" "+Time())
	RpcClearEnv()
		
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA205Mail ³ Autor ³ Aldo Barbosa dos Santos        ³08/06/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Prepara os dados para envio de email 						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function FA205MAIL(cTitulo,cArq, aMsgSch)
	
	Local aArea			:= GetArea()
	Local lSendMail		:= .F.
	Local nAux,nI		:= 0
	Local cSubject		:= ""
	Local cBody			:= ""
	Local cMsgErr     	:= ""
	Local aDestE	  	:= {}
	Local cDestE  		:= GetMv("MV_RETMAIL",, "") // destinatarios do email de retorno automatico via schedule
	Local lFA205MAIL	:= ExistBlock('FA205MAIL')  // ponto de entrada que permite ajustar envio de email
	Local aFA205MAIL	:= {}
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
			If Len(aFa205R) > 0 // Verifica se houveram erros nas baixas
				For nI := 1 to len(aFa205R)
					cBody += "<BR>&nbsp;&nbsp;-&nbsp;Título "+aFa205R[nI][1]+" "+aFa205R[nI][7]+" Valor: "+AllTrim(Str(aFa205R[nI][6]))
				Next nI 
			EndIf 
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
	if lFA205MAIL
		aFA205MAIL := ExecBlock('FA205MAIL',.F.,.F.,{cSubject,cBody,aDestE,aMsgSch})
		If ValType(aFA205MAIL ) == 'A'
			If ValType(aFA205MAIL[1]) == 'C'
				cSubject := aFA205MAIL[1]  			// assunto
			EndIf
			If ValType(aFA205MAIL[2]) == 'C'
				cBody  	:= aFA205MAIL[2]  			// corpo do email
			EndIf
			If ValType(aFA205MAIL[3]) == 'A'
				aDestE	:= aClone(aFA205MAIL[3])  // destinatarios
			EndIf
			If ValType(aFA205MAIL[4]) == 'A'
				aMsgSch := aClone(aFA205MAIL[4])		// mensagens de erro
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
		lSendMail 	:= FA205SENDMAIL( aDestE, cSubject, cBody, cAttach, cArq )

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
