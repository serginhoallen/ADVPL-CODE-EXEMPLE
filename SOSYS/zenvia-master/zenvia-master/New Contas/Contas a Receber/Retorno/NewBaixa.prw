#Include "PROTHEUS.CH"
#Include "AP5MAIL.CH"
#include "tbiconn.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"
#include "FINA205.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ NewBaixa  ³ Autor ³ Sosys³                  Data ³ 26/08/19 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorno bancario via Job(Contas Receber). Fonte base FinA205³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ BAIXAARQ()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Adicionado Banco ITAU ³ 25/03/2020³                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function NewBaixa()
	
	Private lExecJob   := .T.
	Private aMsgSch    := {}
	Private cCadastro  := "Retorno Bancario Automatico (Receber)"
	
	ConOut("== BAIXAARQ INICIO >> "+cCadastro+Dtoc(Date())+" "+Time())
	
	RPCSetType(3)
	RpcSetEnv('01', '01', 'Admin')
	BatchProcess(cCadastro, cCadastro , "FA205JOB" , { || FA205JOB() } , { || .F. } )
	RpcClearEnv()
Return Nil

Static Function FA205JOB()
	
	Local aVetPar  := {}
	Local nA, nB, nBanco := 0
	Local cNomeArq := ""
	Local cPerg	   := ""
	Local cArqCfg  := ""
	Local cBnc	   := ""
	Local cAg      := ""
	Local cCart    := ""
	Local cModCNAB := ""
	Local cDirArq  := AllTrim(GetMv("MV_LBAIXAS",, "")) // Diretorio de Entrada Itaú, Sant e Caixa C:\Skyline\inbox\
	Local cDirSys  := "D:\TOTVS\PROD\Protheus12\Protheus_data\system\" // Diretorio System

	Private cCon     := "" // Private para ser acessada do PE F200VAR

	For nBanco := 1 to 4
		Do Case // Pegando parametros para cada banco
			Case nBanco == 1
				ConOut("1-Banco Santander")
				cDirBk   := AllTrim(GetMv("MV_LDIRSAN",, "")) 					// Diretorio de BK C:\Skyline\Santander\Recebimento\Baixados\
				aArq     := Directory(cDirArq+"ZENVIA_CNAB240_SANTANDER_COBRET_*")
				cArqCfg  := "stdr.2rr"
				cBnc	 := "033"
				cAg      := "0079"
				cCon     := "29000507"
				cCart    := "001"
				cModCNAB := "2"
			Case nBanco == 2
				ConOut("1-Banco Itau")
				cDirBk   := AllTrim(GetMv("MV_LDIRITA",, "")) 					// Diretorio de BK C:\Skyline\Itau\Recebimento\Baixados\
				aArq     := Directory(cDirArq+"ZENVIA_CNAB240_ITAU_COBRET_*")	// Diretorio + nome do arquivo
				cArqCfg  := "ITAUzen.RET"
				cBnc	 := "341"
				cAg      := "0579"
				cCon     := "00829" // Conta Diferente da de envio (Laura - 10/06/20) Modificado F200VAR
				cCart    := "001"
				cModCNAB := "1"
			Case nBanco == 3
				ConOut("1-Banco Caixa")
				cDirBk   := AllTrim(GetMv("MV_LDIRCAI",, "")) 					// Diretorio de BK C:\Skyline\Caixa\Recebimento\Baixados\
				aArq     := Directory(cDirArq+"ZENVIA_CNAB400_CAIXA_COBRET_*")	// Diretorio + nome do arquivo
				cArqCfg  := "CAIXA.ret"
				cBnc	 := "104"
				cAg      := "2515"
				cCon     := "2034"
				cCart    := "001"
				cModCNAB := "1"
			Case nBanco == 4
				ConOut("1-Banco Brasil")
				cDirBk   := AllTrim(GetMv("MV_LDIRBB",, "")) 					// Diretorio de BK C:\Skyline\Caixa\Recebimento\Baixados\
				aArq     := Directory(cDirArq+"COB_001_400_00000000000000_*_00.RET")	// Diretorio + nome do arquivo // COB_001_400_00000000000000_3362294_210505_00.RET
				cArqCfg  := "BBRASIL.RET"
				cBnc	 := "001"
				cAg      := "4121"
				cCon     := "5269"
				cCart    := "001"
				cModCNAB := "1"
		EndCase
	
		// le os arquivos do diretorio configurado	
		For nA := 1 to Len(aArq)
			If nBanco == 4
				ConOut('Ajuste de idCnab')
				cNomeArq := AllTrim(aArq[nA,1])
				If File(cDirArq+cNomeArq)
					If __CopyFile(cDirArq+cNomeArq, cDirBk+cNomeArq) // Copia o arquivo direto para pasta de bkp
						Ferase(cDirArq+cNomeArq) 
					EndIf 
					If __CopyFile(cDirArq+SubStr(cNomeArq,0,42)+'000.RET', cDirBk+SubStr(cNomeArq,0,42)+'000.RET') // Copia o arquivo 2 do BB para pasta de bkp
						Ferase(cDirArq+SubStr(cNomeArq,0,42)+'000.RET') 
					EndIf 
				EndIf

				U_ACERTORET(.T.,cDirBk+cNomeArq)
				aArq[nA,1] := SubStr(aArq[nA,1],0,44) +  "_ajustado.ret"
				__CopyFile(cDirBk+aArq[nA,1], cDirArq+aArq[nA,1])
			EndIf 

			cNomeArq := AllTrim(aArq[nA,1])
			ConOut ("BAIXAARQ = Arquivo: "+cNomeArq)
	        If File(cDirArq+cNomeArq)
	        	If __CopyFile(cDirArq+cNomeArq, cDirSys+cNomeArq) // Copia o arquivo para System
		            // armazena o nome do arquivo nos parametros
		            cPerg := Padr("AFI200",Len(SX1->X1_GRUPO))
		
		            aVetPar := {{mv_par01	, '2'        },; // 01	Mostra Lanc Contab ?
		            			{mv_par02	, "2" 	   	 },; // 02	Aglut Lancamentos ?
		            			{mv_par03	, "1" 	   	 },; // 03	Atualiza Moedas por ?
		            			{mv_par04	, cNomeArq	 },; // 04	Arquivo de Entrada ?
		            			{mv_par05	, cArqCfg 	 },; // 05	Arquivo de Config ?
		            			{mv_par06	, cBnc	   	 },; // 06	Codigo do Banco ?
		            			{mv_par07	, cAg  	 	 },; // 07	Codigo da Agencia ?
		            			{mv_par08	, cCon 		 },; // 08	Codigo da Conta ?
		            			{mv_par09	, cCart	   	 },; // 09	Codigo da Sub-Conta ?
		            			{mv_par10	, "2"	   	 },; // 10	Abate Desc Comissao ?
		            			{mv_par11	, '1'	   	 },; // 11	Contabiliza On Line ?
		            			{mv_par12	, cModCNAB 	 },; // 12	Configuracao CNAB ?
		            			{mv_par13	, "2" 	   	 },; // 13	Processa Filial?
		            			{mv_par14	, "2"	   	 },; // 14	Contabiliza Transferencia ?
		            			{mv_par15	, "2"	   	 },; // 15	Considera Dias de Retencao ?
								{mv_par16	, "2"	   	 },; // 16  Cons.Juros Comissão ? 
								{mv_par17	, "2"	   	 }}  // 17  Retenção Bancária Despesas ?  
		            // atualiza as perguntas do FINA200 conforme os dados do arquivo de bancos
		            SX1->( dbSetORder(1))
		            For nB := 1 to Len(aVetPar)
		                If SX1->( DbSeek(PadR( cPerg, Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
		                    Reclock("SX1",.F.)
		                    	SX1->X1_CNT01 := aVetPar[nB,2]
		                    	if SX1->X1_GSC == "C"
		                    		SX1->X1_PRESEL := Val(aVetPar[nB,2])
		                    	Endif
		                    SX1->( DbUnlock() )
		                EndIf
		            Next
		
		            // atualiza o pergunte do FINR650
		            aVet650 := {	{mv_par01	, cNomeArq },; // 01 Arquivo de Entrada ?
                            		{mv_par02	, cArqCfg  },; // 02 Arquivo de Config ?
                            		{mv_par03	, cBnc	   },; // 03 Codigo do Banco ?
                            		{mv_par04	, cAg	   },; // 04 Codigo da Agencia ?
                            		{mv_par05	, cCon     },; // 05 Codigo da Conta ?
		                            {mv_par06	, cCart	   },; // 06 Codigo da SubConta ?
		                            {mv_par07	, "1"	   },; // 07 Carteira ?  1=Receber;2=Pagar
		                            {mv_par08	, cModCNAB }}  // 08 Configuracao CNAB ?
		
		            // atualiza as perguntas do FINR650 conforme os dados do arquivo de bancos
		            SX1->( dbSetORder(1))
		            
		            For nB := 1 to Len(aVet650)
		                If SX1->( DbSeek(PadR("FIN650", Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
		                    Reclock("SX1",.F.)
		                    SX1->X1_CNT01 := aVet650[nB,2]
		                    if SX1->X1_GSC == "C"
		                        SX1->X1_PRESEL := Val(aVet650[nB,2])
		                    Endif
		
		                    SX1->( DbUnlock() )
		                EndIf
		            Next
		
		            // controle de mensagens de erro
		            aMsgSch := {}
		            // controle de titulos baixados
		            aFA205R := {}
		
		            SaveInter()
		
		            // executa a consistencia antes de executar o recebimento
		            //FINR650()
		
		            // executa a rotina de recebimento
		            FINA200()
		            
		            RestInter()

		            if __CopyFile(cDirSys+cNomeArq, cDirBk+cNomeArq) // Copia para o destino e apaga o arquivo no inbox e na system
		                Ferase(cDirArq+aVetPar[04,2]) 
						Ferase(cDirSys+cNomeArq) 
		            Endif
					
					If Len(aMsgSch) == 0	
						FA205MAIL(cCadastro,cDirArq+aVetPar[04,2],aMsgSch) // "Retorno Bancario Automatico (Receber)" 
		        	EndIf
	        	EndIf
	            Sleep(3000)
	        EndIf
	    Next
		ConOut("BAIXAARQ FIM  >> "+cCadastro+Dtoc(Date())+" "+Time())
	Next nBanco
	
	U_Schedule_PIX()
	U_DataCT2()

	Reset ENVIRONMENT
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

Static Function FA205MAIL(cTitulo,cArq, aMsgSch, lEnvAtch)
	
	Local aArea			:= GetArea()
	Local lSendMail		:= .F.
	Local nAux			:= 0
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
