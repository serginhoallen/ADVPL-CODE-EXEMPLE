#Include 'Protheus.ch'

/*/{Protheus.doc} EnvMail
(Funcao padrao para envio de email)
@type function
@author jan.ravier
@param cPara, character, (Email do destinatario)
@param cAssunto, character, (Assunto do email)
@param cMsg, character, (Mensagem do email)
@param cCc, character, (Email para copia)
@param cCco, character, (Email para copia oculta)
@param aAnexo, array, (Array contendo os anexos do email, visualize exemplo para implementacao)
@param cDe, character, (Descrição do parâmetro)
@return aRet, array, (Array contendo informacoes de retorno do envio, 1° posicao: logico (enviado ou nao). 2° posicao: texto (Msg do retorno))
/*/                                                              
/*User Function fEnvmail
	If rpcSetEnv('02','01')
		aret := u_envmail('denise@leef.com.br;jan.ravier@me.com','teste123','test123')
		rpcClearEnv()
	Endif
Return */
User Function EnvMail(cPara,cAssunto,cMsg,cCc,cCco,aAnexo,cDe)

	Local oServer
	Local oMessage
	Local nAnexo     := 0
	Local cServer    := substr(alltrim(SuperGetMv("MV_RELSERV",.T.,'smtptls.cargotec.com')),1,at(':',alltrim(SuperGetMv("MV_RELSERV",.F.,'smtptls.cargotec.com')))-1)
	Local cAccount   := alltrim(SuperGetMv('MV_RELACNT',.F.,''))
	Local cPassword  := alltrim(SupergetMv('MV_RELPSW',.F.,''))
	Local lAuth      := SuperGetMv('MV_RELAUTH',.F.,.F.)
	Local lSSL       := .T. //SuperGetMv('MV_RELSSL',.F.,.F.)
	Local lTLS       := .T. // SuperGetMv('MV_RELTLS',.F.,.F.)
	Local cMailError := ''
	Local aRet       := {.T.,''}
	/******************************************************/
	/* Inicializo os parametros, pois algum pode vir nulo */
	/******************************************************/
	Default cCc      := ''
	Default cCco     := ''
	Default aAnexo   := {}
	Default cDe      := "protheus.br@cargotec.com" // chumbado assi. teste
	if !("cargotec.com"$cDe)
	   cDe      := "protheus.br@cargotec.com" 
	endif

    conout(" FONTE - ENVMAIL>PRW - ANTES DO Tmailmanager.")
	/*********************************************************************************************************************/
	/* Cria uma nova instância do objeto, da classe TMailManager, que representa as configurações do servidor de e-mail. */
	/*********************************************************************************************************************/
	oServer := TMailManager():New()

	/*****************************************************************************************************/
	/* Define o envio de e-mail utilizando uma comunicação segura através do SSL - Secure Sockets Layer. */
	/* O uso deste método DEVE ser configurado no SIGACFG - Ambiente -> E-mail/Proxy -> Configurar       */
	/*****************************************************************************************************/
	
	oServer:SetUseSSL(lSSL)

	/***********************************************************************************************/
	/* Define no envio de e-mail o uso de STARTTLS durante o protocolo de comunicação.             */
	/* O uso deste método DEVE ser configurado no SIGACFG - Ambiente -> E-mail/Proxy -> Configurar */
	/***********************************************************************************************/
	oServer:SetUseTLS(lTLS)   // lTLS
   
	/******************************************************************************************************/
	/* Define as configurações da classe TMailManager para realizar uma conexão com o servidor de e-mail. */
	/******************************************************************************************************/


   // Retirar após testes- Assis 12/05/20 09:30
    //  cServer:="outlook.office365.com"
   //  cAccount := "sys@leef.com.br"
   //  cPassword := "Duy62451""
   /*
	 Alert("server : "+ cServer + Chr(13) + Chr(10) +;
	"Conta : "+cAccount+ Chr(13) + Chr(10) +;
	"Senha : "+cPassword+ Chr(13) + Chr(10) +;
    "SSL : "+iif(lSSL,".T.",".F.") + Chr(13) + Chr(10) +;
	"Auth : "+iif(lAuth,".T.",".F.") + Chr(13) + Chr(10);      
		) 
	*/
	If !((nErro := oServer:Init( "", cServer, cAccount, cPassword,,587 )) == 0)
		/**************************************************/
		/* Obtém a descrição do código de erro informado. */
		/**************************************************/
		cMailError := oServer:GetErrorString(nErro)
		cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

		aRet[1] := .F.
		aRet[2] += 'Ocorreu o seguinte erro ao iniciar e-mail: ' + str(nErro,4) + Chr(13) + Chr(10)
		aRet[2] += cMailError + Chr(13) + Chr(10)
		
		// Retirar após testes- Assis 12/05/20 09:30
		//Alert(aRet[2])

	Else

		/***************************************************************************************************************/
		/* Define o tempo de espera para uma conexão estabelecida com o servidor SMTP - Simple Mail Transfer Protocol. */
		/* O uso deste método PODE ser configurado no SIGACFG - Ambiente -> E-mail/Proxy -> Configurar                 */
		/***************************************************************************************************************/
		If !((nErro := oServer:SetSmtpTimeOut(120)) == 0)

			/**************************************************/
			/* Obtém a descrição do código de erro informado. */
			/**************************************************/
			cMailError := oServer:GetErrorString(nErro)
			cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

			aRet[1] := .F.
			aRet[2] += 'Impossível setar time-out, ocorreu o seguinte erro: ' + str(nErro,4) + Chr(13) + Chr(10)
			aRet[2] += cMailError + Chr(13) + Chr(10)

		// Retirar após testes- Assis 12/05/20 09:30
		//Alert(aRet[2])

		Endif

		/****************************************************************/
		/* Conecta com o servidor SMTP - Simple Mail Transfer Protocol. */
		/****************************************************************/
		If !((nErro := oServer:SMTPConnect()) == 0)

			/**************************************************/
			/* Obtém a descrição do código de erro informado. */
			/**************************************************/
			cMailError := oServer:GetErrorString(nErro)
			cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

			aRet[1] := .F.
			aRet[2] += 'Ocorreu o seguinte erro na conexão: ' + str(nErro,4) + Chr(13) + Chr(10)
			aRet[2] += cMailError + Chr(13) + Chr(10)

		// Retirar após testes- Assis 12/05/20 09:30
		//Alert(aRet[2])
		
		Endif

		If aRet[1] .and. lAuth

			/******************************************************************************************************/
			/* Realiza a autenticação no servidor SMTP - Simple Mail Transfer Protocol - para envio de mensagens. */
			/* O uso deste método DEVE ser configurado no SIGACFG - Ambiente -> E-mail/Proxy -> Configurar        */
			/******************************************************************************************************/
			If !((nErro := oServer:SMTPAuth(alltrim(cAccount),alltrim(cPassword))) == 0)
                conout(" FONTE - ENVMAIL.PRW - !((nErro := oServer:SMTPAuth(alltrim(cAccount),alltrim(cPassword))) == 0)" )

				/*******************************************************************************************/
				/* Finaliza a conexão entre a aplicação e o servidor SMTP - Simple Mail Transfer Protocol. */
				/*******************************************************************************************/
				oServer:SmtpDisconnect()

				/**************************************************/
				/* Obtém a descrição do código de erro informado. */
				/**************************************************/
				cMailError := oServer:GetErrorString(nErro)
				cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

				aRet[1] := .F.
				aRet[2] += 'Ocorreu o seguinte erro na autenticação: ' + str(nErro,4) + Chr(13) + Chr(10)
				aRet[2] += cMailError + Chr(13) + Chr(10)

			EndIf

		Endif

		If aRet[1]
            conout(" FONTE - ENVMAIL.PRW - ANTES DO TMailMessage():New() - aRet[2] ->" + aRet[2])

			/***************************************************/
			/* Cria uma nova instância da classe TMailMessage. */
			/***************************************************/
			oMessage := TMailMessage():New()

			/***************************************************************************************************************************************/
			/* Limpa o conteúdo do objeto. Desta forma, é possível receber várias mensagens no mesmo objeto, apenas limpando o seu conteúdo antes. */
			/***************************************************************************************************************************************/
			oMessage:Clear()

			/****************************************************************************************/
			/* Indica o endereço de e-mail que será exibido na mensagem como tendo enviado a mesma. */
			/****************************************************************************************/
			oMessage:cFrom    := cDe

			/***************************************************************************************************************************/
			/* Indica os e-mails para o qual deseja enviar uma determinada mensagem. Os endereços estarão na seção 'Para' da mensagem. */
			/***************************************************************************************************************************/
			oMessage:cTo      := cPara

			/***********************************************************************************************************************************/
			/* Indica os e-mails para o qual se deseja enviar uma determinada mensagem. Os endereços estarão na seção 'Com Cópia' da mensagem. */
			/***********************************************************************************************************************************/
			oMessage:cCc      := cCc

			/*****************************************************************************************************************************************/
			/* ndica os e-mails para o qual se deseja enviar uma determinada mensagem. Os endereços estarão na seção 'Com Cópia Oculta' da mensagem. */
			/*****************************************************************************************************************************************/
			oMessage:cBcc     := cCco

			/**************************************************/
			/* Indica o assunto da mensagem que será enviada. */
			/**************************************************/
			oMessage:cSubject := cAssunto

			/************************************************************************************/
			/* Indica o conteúdo do e-mail para o qual se deseja enviar a determinada mensagem. */
			/************************************************************************************/
			oMessage:cBody    := Replace(cMsg,Chr(13) + Chr(10),'</br>')

			For nAnexo := 1 To Len(aAnexo)

				/*****************************************************************************************************/
				/* Exemplo de utilizacao do anexo:                                                                   */
				/*                                                                                                   */
				/* Local aAnexo  := {}                                                                               */
				/* Local cNomArq := 'arquivo_teste.pdf'                                                              */
				/* Local cArqLoc := 'c:/temp/' + cNomArq                                                             */
				/* Local cArqSrv := '\spool\' + cNomArq                                                              */
				/*                                                                                                   */
				/* Obs: Soh sao enviados arquivos que estao no servidor                                              */
				/* Monte seu arquivo, ou busque algum ja existente na pasta local e envie o arquivo para o servidor: */
				/* cpyT2S(cArqLoc,cSrvPdf,.T.)                                                                       */
				/*                                                                                                   */
				/* Adicione ao array:                                                                                */
				/* aAdd(aAnexo,{cArqSrv})                                                                            */
				/*                                                                                                   */
				/* Chame a funcao de envio de email:                                                                 */
				/* u_EnvMail(cPara,cSubj,cBody,cEmaTI,,aAnexo)                                                       */
				/*                                                                                                   */
				/* Apague o arquivo do servidor para nao ficar muita sujeira no servidor:                            */
				/* fErase(cArqSrv)                                                                                   */
				/*                                                                                                   */
				/*****************************************************************************************************/

				/*****************************************/
				/* Anexa um arquivo ao objeto de e-mail. */
				/*****************************************/
				oMessage:AttachFile(aAnexo[nAnexo][1])

			Next nAnexo

			/*********************************************************************************************************************/
			/* Envia um e-mail, de acordo com os dados passados pelo objeto da classe TMailManager por parâmetro, para a função. */
			/*********************************************************************************************************************/
			
			If !((nErro := oMessage:Send(oServer)) == 0)

				/*******************************************************************************************/
				/* Finaliza a conexão entre a aplicação e o servidor SMTP - Simple Mail Transfer Protocol. */
				/*******************************************************************************************/
				oServer:SMTPDisconnect()

				/**************************************************/
				/* Obtém a descrição do código de erro informado. */
				/**************************************************/
				cMailError := oServer:GetErrorString(nErro)
				cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

				aRet[1] := .F.
				aRet[2] += 'Ocorreu o seguinte erro no envio da mensagem: ' + str(nErro,4) + Chr(13) + Chr(10)
				aRet[2] += cMailError + Chr(13) + Chr(10)
				if nErro = 12 
                    aRet[2] += "Problema com o Destinatário : " + cPara  + Chr(13) + Chr(10)
				endif 

			EndIf

			If aRet[1]

				/*******************************************************************************************/
				/* Finaliza a conexão entre a aplicação e o servidor SMTP - Simple Mail Transfer Protocol. */
				/*******************************************************************************************/
				If !((nErro := oServer:SmtpDisconnect()) == 0)

					/**************************************************/
					/* Obtém a descrição do código de erro informado. */
					/**************************************************/
					cMailError := oServer:GetErrorString(nErro)
					cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

					aRet[1] := .F.
					aRet[2] += 'Ocorreu o seguinte erro no encerramento da conexão com o servidor SMTP: ' + str(nErro,4) + Chr(13) + Chr(10)
					aRet[2] += cMailError + Chr(13) + Chr(10)
				if nErro = 12 
                    aRet[2] += "Problema com o Destinatário : " + cPara  + Chr(13) + Chr(10)
				endif 

				Else
				//    MSGINFO("Email para "+cPara + chr(13)+chr(10) + "Assunto:  " +alltrim(cAssunto)+chr(13)+chr(10)+ "Enviado com Sucesso.","Envio de e-Mail ")	
				EndIf

			Endif

		Endif

	Endif

Return(aRet)

/*
User Function tstleef()
local _cPara 		:= 'assis@leef.com.br'
Local _cAssunto 	:= 'Testo do Assunto' 
Local _cMsg 		:= 'Corpo do Email '
Local _aAnexo 		:= {}
Local _aRet 		:= u_EnvMail(_cPara,_cAssunto,_cMsg, '',  '',_aAnexo)
if !_aRet[1]
	Alert("Erro ao enviar E-mail " +chr(13)+chr(10)+ _cPara + chr(13)+chr(10)+ _aRet[2]) 
else	
	Alert("Deu Certo !-> " +chr(13)+chr(10)+ _cPara + chr(13)+chr(10)+ _aRet[2]) 
endif
Alert("Segundo TESTE")
u_tstsmtp()
Return Nil 



User function tstsmtp()
  Local oServer := Nil
  Local oMessage  := Nil
  Local cPort:= "587"
  Local nTimeOut := 0
  Local cSMTPServer    := substr(alltrim(SuperGetMv("MV_RELSERV",.T.,'smtptls.cargotec.com')),1,at(':',alltrim(SuperGetMv("MV_RELSERV",.F.,'smtptls.cargotec.com')))-1)
  Local cAccount   := alltrim(SuperGetMv('MV_RELACNT',.F.,''))
  Local cUser := cAccount
  Local cPass  := alltrim(SupergetMv('MV_RELPSW',.F.,''))
  Local lAuth      := SuperGetMv('MV_RELAUTH',.F.,.F.)
  oServer := TMailManager():New()
  oServer:Init( "", cSMTPServer, cAccount, cPass, 0, val( cPort ) )
  If( nTimeout <= 0 )
    conout( "[TIMEOUT] DISABLE" )
  Else
    conout( "[TIMEOUT] ENABLE()" )
    nRet := oServer:SetSmtpTimeOut( 120 )
    If nRet != 0
      conout( "[TIMEOUT] Fail to set" )
      conout( "[TIMEOUT][ERROR] " + str( nRet, 6 ), oServer:GetErrorString( nRet ) )
      Return .F.
    EndIf
  Endif

	oServer:SetUseSSL(.F.)
	oServer:SetUseTLS(.T.)   // lTLS


  Conout( "[SMTPCONNECT] connecting ..." )
  nRet := oServer:SmtpConnect()
  If nRet != 0
    conout( "[SMTPCONNECT] Falha ao conectar" )
    conout( "[SMTPCONNECT][ERROR] " + str( nRet, 6 ), oServer:GetErrorString( nRet ) )
    Return .F.
  Else
    conout( "[SMTPCONNECT] Sucesso ao conectar" )
  EndIf
  If lAuth
    conout( "[AUTH] ENABLE" )
    conout( "[AUTH] TRY with ACCOUNT() and PASS()" )
    // try with account and pass
    //nRet := oServer:SMTPAuth( cAccount, cPass )
	nRet := oServer:SMTPAuth( cAccount, cPass )
    If nRet != 0
      conout( "[AUTH] FAIL TRY with ACCOUNT() and PASS()")
      conout( "[AUTH][ERROR] " + str(nRet,6) , oServer:GetErrorString( nRet ) )
      conout( "[AUTH] TRY with USER() and PASS()" )
      // try with user and pass
//      nRet := oServer:SMTPAuth( cUser, cPass )
      nRet := oServer:SMTPAuth( cUser,cPass )
      If nRet != 0
        conout( "[AUTH] FAIL TRY with USER() and PASS()" )
        conout( "[AUTH][ERROR] " + str( nRet, 6 ), oServer:GetErrorString( nRet ) )
        Return .F.
      Else
        conout( "[AUTH] SUCEEDED TRY with USER() and PASS()" )
      Endif
    Else
      conout( "[AUTH] SUCEEDED TRY with ACCOUNT and PASS" )
    Endif
  Else
    conout( "[AUTH] DISABLE" )
  Endif
  conout( "[MESSAGE] Criando mail message" )
  oMessage := TMailMessage():New()
  oMessage:Clear()
  oMessage:cDate := cValToChar( Date() )
  oMessage:cFrom          := "protheus.br@cargotec.com"
  oMessage:cTo            := "assis@leef.com.br"
  oMessage:cCc            := ""
  oMessage:cBcc           := ""
  oMessage:cSubject       := "Teste de Email " + dtoc( date() ) + " " + time()
  oMessage:cBody          := "Teste"
  conout( "[SEND] Sending ..." )
  nRet := oMessage:Send( oServer )
  If nRet != 0
    conout( "[SEND] Fail to send message" )
    conout( "[SEND][ERROR] " + str( nRet, 6 ), oServer:GetErrorString( nRet ) )
  Else
    conout( "[SEND] Success to send message" )
  EndIf
  conout( "[DISCONNECT] smtp disconnecting ... " )
  nRet := oServer:SmtpDisconnect()
  If nRet != 0
    conout( "[DISCONNECT] Fail smtp disconnecting ... " )
    conout( "[DISCONNECT][ERROR] " + str( nRet, 6 ), oServer:GetErrorString( nRet ) )
  Else
    conout( "[DISCONNECT] Success smtp disconnecting ... " )
  EndIf
return
*/
