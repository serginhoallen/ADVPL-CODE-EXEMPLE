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
	Local cServer    := substr(alltrim(getMv('MV_RELSERV')),1,at(':',alltrim(getMv('MV_RELSERV',,'smtp.com.br')))-1)
	Local cAccount   := alltrim(getMv('MV_RELACNT',,''))
	Local cPassword  := alltrim(getMv('MV_RELPSW',,''))
	Local nPorta     := getMv('MV_RELPORT',,587)
	Local lAuth      := getMv('MV_RELAUTH',.F.,.F.)
	Local lSSL       := getMv('MV_RELSSL',.F.,.F.)
	Local lTLS       := getMv('MV_RELTLS',.F.,.F.)
	Local cMailError := ''
	Local aRet       := {.T.,''}

	/******************************************************/
	/* Inicializo os parametros, pois algum pode vir nulo */
	/******************************************************/
	Default cCc      := ''
	Default cCco     := ''
	Default aAnexo   := {}
	Default cDe      := cAccount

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
	oServer:SetUseTLS(lTLS)

	/******************************************************************************************************/
	/* Define as configurações da classe TMailManager para realizar uma conexão com o servidor de e-mail. */
	/******************************************************************************************************/
	If !((nErro := oServer:INIT('',cServer,cAccount,cPassword,0,nPorta)) == 0)

		/**************************************************/
		/* Obtém a descrição do código de erro informado. */
		/**************************************************/
		cMailError := oServer:GetErrorString(nErro)
		cMailError := iIf(Type(cMailError) = Nil,'***UNKNOW***',cMailError)

		aRet[1] := .F.
		aRet[2] += 'Ocorreu o seguinte erro ao iniciar e-mail: ' + str(nErro,4) + Chr(13) + Chr(10)
		aRet[2] += cMailError + Chr(13) + Chr(10)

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

		Endif

		If aRet[1] .and. lAuth

			/******************************************************************************************************/
			/* Realiza a autenticação no servidor SMTP - Simple Mail Transfer Protocol - para envio de mensagens. */
			/* O uso deste método DEVE ser configurado no SIGACFG - Ambiente -> E-mail/Proxy -> Configurar        */
			/******************************************************************************************************/
			If !((nErro := oServer:SMTPAuth(alltrim(cAccount),alltrim(cPassword))) == 0)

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

				EndIf

			Endif

		Endif

	Endif

Return aRet
