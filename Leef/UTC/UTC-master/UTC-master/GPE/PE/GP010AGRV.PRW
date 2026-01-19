
#Include 'Protheus.ch'
#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#INCLUDE "TOPCONN.CH"
#include "tryexception.ch"

User Function GP010AGRV()
/*
	Local nOpc   :=Paramixb[1]
	Local lGrava :=Paramixb[2]
	Local aResult := {}
	Local cMAT:=M->RA_MAT
	Local _cSenha:="123456"
	Local cPis:=M->RA_PIS
	Local cNome:= M->RA_NOMECMP
	Local cIdCartao:=M->RA_CRACHA
	Local aMsg      :={}
	Local nRet:=1
	lOCAL cErro:=""
	Local cValMat :=1
	Local cRetCar:=1
	Local bError := { |oError| MyError( oError ) }
	Local cDir:=""
	Local cDirLoc:=""
	Local oError
	Private _cLogInt   := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)

	TRYEXCEPTION USING bError
	cDir:=U_CriarPasta(cDirLoc)

	If MsgYesNo( 'Você deseja sincronizar esta matrícula com o relógio ponto?', 'Atenção')
		_cLogInt +="RESPONDEU SIM NA PERGUNTA: Você deseja sincronizar esta matrícula com o relógio ponto. " +  _cCRLF 
		cMAT :=PADL(cMAT,20,"0")
		cValMat:=U_ValMat(cMAT)
		If EMPTY(cIdCartao)  
			If MsgYesNo( 'Esta matricula não tem nº de cracha cadastrado, para excluir a matricula dos relógios ponto clique em SIM!!!!!! ', 'Atenção')
				_cLogInt +="RESPONDEU SIM NA PERGUNTA Esta matricula não tem nº de cracha cadastrado, para excluir a matricula dos relógios ponto clique em SIM!!!!!! " +  _cCRLF 
				cValMat:=5
			Else
				_cLogInt +="RESPONDEU NÃO NA PERGUNTA Esta matricula não tem nº de cracha cadastrado, para excluir a matricula dos relógios ponto clique em SIM!!!!!! " +  _cCRLF 
			cValMat:=0
			EndIf
			DO Case
			Case cValMat==5 // EXCLUIR
					nRet:=U_ExPessoa(cMAT)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ExPessoa = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ExPessoa = 1 - ERRO " +  _cCRLF
					EndIf
			ENDCASE
		Else
			If EMPTY(cPis)
				_cLogInt +="PIS OU NUMERO DO CARTÃO EM BRANCO" +  _cCRLF 
				cValMat==1
			Else
				cIdCartao=ALLTRIM(cIdCartao)
				While LEN(cIdCartao) <= 20
		
					cIdCartao := "0"+cValToChar(cIdCartao)
				
				Enddo
    
				cRetCar:=U_ValCartao(cIdCartao,cMAT)// 0-OK 1-Erro
				_cLogInt +="#########################################"+  _cCRLF 
				_cLogInt +="*****************************************"+  _cCRLF 
				_cLogInt +="cValMat: " + cValToChar(cValMat) +  _cCRLF 
				_cLogInt +="nOpc:" +  cValToChar(nOpc) +  _cCRLF 
				_cLogInt +="cRetCar:" + cValToChar(cRetCar) +  _cCRLF 
				_cLogInt +="*****************************************"+  _cCRLF 
				_cLogInt +="#########################################"+  _cCRLF 
				DO Case
					Case cValMat==1 
					//					_cLogInt +="ERRO NO PROCESSO DE INCLUSÃO NO RELOGIO" +  _cCRLF 
					Alert("PROBLEMAS DURANTE O PROCESSO DE INCUSÃO NO RELGIO PONTO")
					
					//**********************************************************************************
					Case cValMat==0 .AND. nOpc!=5  .AND. cRetCar==0  // INCLUIR
					nRet:=U_ICartao(cMAT,cIdCartao)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ICartao = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ICartao = 1 - ERRO " +  _cCRLF
					EndIf
					nRet:= U_Atodos(cMAT)
					_cLogInt +="ATUALIZANDO RELÓGIOS CONCLÚIDO " +  _cCRLF
					If nRet=0
						Alert("Sincronização com relógio ponto conclida com sucesso")
					Endif
					//**********************************************************************************
					//**********************************************************************************
					Case cValMat==3 .AND. nOpc!=5  .AND. cRetCar==0  // INCLUIR
					_cLogInt +="INICIOANDO CADASTRO NO RELOGIO "+  _cCRLF 
					nRet:=U_IPessoa(cMAT,_cSenha,cPis,cNome)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_IPessoa = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_IPessoa = 1 - ERRO " +  _cCRLF
					EndIf
					nRet:=U_ICartao(cMAT,cIdCartao)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ICartao = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ICartao = 1 - ERRO " +  _cCRLF
					EndIf
					nRet:= U_Atodos(cMAT)
					_cLogInt +="ATUALIZANDO RELÓGIOS CONCLÚIDO " +  _cCRLF
					If nRet=0
						Alert("Sincronização com relógio ponto conclida com sucesso")
					Endif
					//**********************************************************************************
					Case cValMat==3 .AND. nOpc!=5  .AND. cRetCar==1  // INCLUIR
					Alert("JA EXISTE CADASTRO PARA O CRACHA "+ cIdCartao)

					//**********************************************************************************
					Case cValMat==4 .AND. nOpc!=5  .AND. cRetCar==0  // ALTERAR
					_cLogInt +="Matrícula encontrada" +  _cCRLF
					_cLogInt +="Executando U_AlPessoa" +  _cCRLF
					nRet:=U_AlPessoa(cMAT,_cSenha,cNome) // MAT ENCONTRADO , ALTERA
					If nRet=0
						_cLogInt +="Função  U_AlPessoa executada com sucesso" 
					Else
						_cLogInt +="Erro U_AlPessoa" 
					Endif
					nRet:=U_ICartao(cMAT,cIdCartao)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ICartao = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ICartao = 1 - ERRO " +  _cCRLF
					EndIf
					//**********************************************************************************
					Case cValMat==4 .AND. nOpc!=5  .AND. cRetCar==1  // ALTERAR
					_cLogInt +="Matrícula encontrada" +  _cCRLF
					_cLogInt +="Executando U_AlPessoa" +  _cCRLF
					nRet:=U_AlPessoa(cMAT,_cSenha,cNome) // MAT ENCONTRADO , ALTERA
					If nRet=0
						_cLogInt +="Função  U_AlPessoa executada com sucesso" 
					Else
						_cLogInt +="Erro U_AlPessoa" 
					Endif
					nRet:=U_ICartao(cMAT,cIdCartao)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ICartao = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ICartao = 1 - ERRO " +  _cCRLF
					EndIf
					nRet:=U_ExCartao(cMAT,cIdCartao)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ExCartao = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ExCartao = 1 - ERRO " +  _cCRLF
					EndIf
					//**********************************************************************************

					Case nOpc==5 // EXCLUIR
					nRet:=U_ExPessoa(cMAT)  // 0-OK 1-Erro
					If nRet=0
						_cLogInt +="RETORNO U_ExPessoa = 0 - OK " +  _cCRLF
					Else
						_cLogInt +="RETORNO U_ExPessoa = 1 - ERRO " +  _cCRLF
					EndIf

				ENDCASE

			EndIf
		EndIf
	Else
		_cLogInt +="RESPONDEU SIM NA PERGUNTA: Você deseja sincronizar esta matrícula com o relógio ponto. " +  _cCRLF 
	EndIf

	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO GP010AGRV " + _cCRLF

	ENDEXCEPTION
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  GP010AGRV  ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF


	Memowrite(cDir + cErro + AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "RELOGIO"+ "_" +cMAT+"_" + ".txt", _cLogInt)


Return
*/

User function Atodos(cMAT)
	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local _cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=0
	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  Atodos  #############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	_cLogInt +="Matrcula: " + cMAT
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		_cLogInt +="ERRO AO CONETAR U_BD_SERVCOM_NET()"
		nRet:=1
	ELSE
		_cLogInt +="CONEXÃO  U_BD_SERVCOM_NET() OK#"
		nRet:=0
	ENDIF 

	TCSETCONN(nHwnd) 
	_cQuery := "EXECUTE [UP_AssociaTodos] " + cMAT 

	nStatus :=TCSQLEXEC(_cQuery)    
	if (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt +="Erro ao executar " + _cQuery
		nRet:=1
	Else
		_cLogInt +="Comando executado com sucesso: " + _cQuery
		nRet:=0
	Endif

	TCUnLink(nHwnd) 

	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO Atodos" + _cCRLF

	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  Atodos  #############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "                                           " + _cCRLF
Return nRet
User Function IPESSOA(cMAT,_cSenha,cPis,cNome)

	Local nRet:=0
	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local _cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  IPESSOA  #############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		_cLogInt += "ERRO AO CONETAR NA BASE DE DADOS " + _cCRLF
		nRet:=1
	ELSE
		nRet:=0
		_cLogInt +=  "CONEXÃO COM A BASE DE DADOS OK. " + _cCRLF
	ENDIF 

	TCSETCONN(nHwnd) 
	_cQuery := "EXECUTE [Up_incluipessoa] " + cMAT + ","+ _cSenha+ "," +cPis + ",'" + cNome+ "'" 
	_cLogInt+=" EXECUTANDO COMANDO " + cValToChar(_cQuery) + _cCRLF
	nStatus :=TCSQLEXEC(_cQuery)    
	if (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt+="ERRO AO EXECUTAR COMANDO " + cValToChar(_cQuery) + _cCRLF
		nRet:=1
	Else
		_cLogInt+=" COMANDO EXECUTADO COM SUCESSO"  + _cCRLF
		nRet:=0
	Endif

	TCUnLink(nHwnd) 

	CATCHEXCEPTION USING oError
	nRet=1

	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO Atodos" + _cCRLF
	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  IPESSOA  #############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "                                           " + _cCRLF
Return nRet

User function AlPessoa(cMAT,_cSenha,cNome)
	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local _cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=0

	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  AlPessoa ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		_cLogInt += "ERRO AO CONETAR NA BASE DE DADOS " + _cCRLF
		nRet:=1
	Else
		_cLogInt += "CONEXÃO BASE COM BASE DE DADOS OK" + _cCRLF
		nRet:=0
	EndIf

	TCSETCONN(nHwnd) 
	// usar o normalmente.... aceita RecLock e etc... 
	_cQuery := "EXECUTE [Up_alterapessoa] " + cMAT + ","+ _cSenha+ ",'" + cNome + "'" 
	nStatus :=TCSQLEXEC(_cQuery)    
	if (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt += "ERRO DURANTE A EXECUÇÃO DA QUERY " +_cQuery + _cCRLF
		nRet=1
	else
		nRet=0
		_cLogInt += "QUERY EXECUTADA COM SCUESSO " +_cQuery  + _cCRLF
	endif
	TCUnLink(nHwnd) 
	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO IPessoa" + _cCRLF
	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  AlPessoa ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
Return  nRet

User function ExCartao(cMAT,cIdCartao)

	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local _cQuery :=""
	local nRet:=0
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""

	TRYEXCEPTION USING bError
	nHwnd := TCLink(cDB, cSrv, 7890)
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ExCartao ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		_cLogInt += "ERRO CONEXÃO BASE DE DADOS " + _cCRLF
		nRet:=1
	else
		_cLogInt += "CONEXÃO BASE DE DADOS OK" + _cCRLF
		nRet:=0
	EndIf 

	TCSETCONN(nHwnd) 
	// usar o normalmente.... aceita RecLock e etc... 
	_cQuery := "EXECUTE [Up_excluicartao] " + cMAT + ","+ cIdCartao
	_cLogInt += "EXECUTANDO QUERY: " +  _cQuery + _cCRLF
	nStatus :=TCSQLEXEC(_cQuery)    
	If (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt += "ERRO AO EXECUTAR QUERY" + _cCRLF
	Else
		_cLogInt += "CONEXÃO BASE DE DADOS OK" + _cCRLF
		nRet:=0
	Endif
	TCUnLink(nHwnd) 

	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ExCartao" + _cCRLF
	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  ExCartao ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
Return nRet



User function ExPessoa(cMAT)

	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local _cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=0
	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ExPessoa ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)

	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao servidor ERRO") 
		nRet :=1
	Else
		nRet:=0
	EndIf
	TCSETCONN(nHwnd) 
	_cQuery := "EXECUTE [UP_ExcluiPessoa] " + cMAT 
	_cLogInt += "EXECUTANDO QUERY: " + _cQuery+ _cCRLF 
	nStatus :=TCSQLEXEC(_cQuery)    
	If (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt += "ERRRO  EXECUTANDO QUERY: " + _cCRLF 
		nRet:=1
	Else
		_cLogInt += "QUERY EXECUTADA COM SUCESSO " + _cCRLF 
		nRet :=0
	Endif
	TCUnLink(nHwnd)

	CATCHEXCEPTION USING oError
	nRet=1

	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ExPessoa" + _cCRLF
	ENDEXCEPTION

	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM   ExPessoa ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF

Return nRet


User function ICartao(cMAT,cIdCartao)

	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local _cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=0
	TRYEXCEPTION USING bError
	nHwnd := TCLink(cDB, cSrv, 7890)
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ICartao ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF


	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		_cLogInt += "Não foi possivel conectar ao servidor ERROR" + _cCRLF
		nRet:=1
	Else
		_cLogInt += "CONEXÃO BANCO DE DADOS OK" + _cCRLF
		nRet:=0
	Endif 

	TCSETCONN(nHwnd) 
	// usar o normalmente.... aceita RecLock e etc... 
	_cQuery := "EXECUTE [Up_incluicartao] " + cMAT + ","+ cIdCartao + ","+ "3"
	_cLogInt += "EXECUTANDO QUERY: " + _cQuery + _cCRLF
	nStatus :=TCSQLEXEC(_cQuery)    
	If (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt += "ERRO NA EXECUÇÃO DA  QUERY: " + _cCRLF
		nRet:=1
	Else
		_cLogInt += "QUERY EXECUTADA COM SUCESSO. " + _cCRLF
		nRet:=0
	Endif
	TCUnLink(nHwnd) 

	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ICartao" + _cCRLF

	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  ICartao ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
Return nRet


User function ValMat(cMAT)

	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=1
	Local cQMat:=""
	Local rPis:=0
	Local rMat:=0
	Local cQPis:=""
	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ValMat ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		nRet:=1
	Else
		_cLogInt += "CONEXÃO BANCO DE DADOS OK" + _cCRLF
		nRet:=0
	EndIf 
	TCSETCONN(nHwnd)
	cQuery := "SELECT  MATRICULA FROM [dbo].[PESSOA] WHERE  ([MATRICULA]='"+ cMAT + "' AND [EXCLUIDO]=0)"
	_cLogInt += "ECXECUTANDO QUERY: " + cQuery + _cCRLF
	TcQuery cQuery New Alias "QRY"


	While !QRY->(EOF()) //Enquando não for fim de arquivo

		cQMat:=QRY->MATRICULA

		QRY->(dbSkip()) //Anda 1 registro pra frente
		EXIT
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho	
	If Empty(cQMat) 
		_cLogInt += "Empty(cQMat) -- MATRICULA NÃO CADASTRADA" + _cCRLF
		nRet=3  // INCLUIR
	ElseIf cQMat==cMAT 
		Alert("Matrícula já cadatrada no relógio ponto.")
		nRet=0 //- NÃO FAZ NADA 



	EndIf
	TCUnLink(nHwnd) 


	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ICartao" + _cCRLF
	ENDEXCEPTION

	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  ValMat ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
Return nRet


User function ValPis(cPis,cMAT)

	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=0
	Local cQPis:=""
	Local cQMat:=""
	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ValPis ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		nRet:=1
	Else
		_cLogInt += "CONEXÃO BANCO DE DADOS OK" + _cCRLF
		nRet:=0
	EndIf 

	TCSETCONN(nHwnd)
	cQuery := "SELECT  PIS, MATRICULA FROM [dbo].[PESSOA] WHERE  ([PIS]='"+ cPis + "' AND [EXCLUIDO]=0)"
	_cLogInt += "ECXECUTANDO QUERY: " + cQuery + _cCRLF
	TcQuery cQuery New Alias "QRY"


	While !QRY->(EOF()) //Enquando não for fim de arquivo

		cQPis:=QRY->PIS
		cQMat:=QRY->MATRICULA
		QRY->(dbSkip()) //Anda 1 registro pra frente

		EXIT
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho	

	If Empty(cQPis)
		_cLogInt += "PIS NÃO ENCONTRADO "+ _cCRLF
		nRet:=3 //INCLUIR	
	Else
		IF cQPis==cPis
			_cLogInt += "PIS IGUAIS "+ _cCRLF
			_cLogInt += "PIS cQMat : " + cQPis+ _cCRLF
			_cLogInt += "PIS cMAT : " + cPis+ _cCRLF
			If cQMat<>cMat
				Alert("O PIS "+ cQPis +"JA ESTA CADATRADO PARA A MATRICULA " + cQMat )
				nRet:=1 // ERRO 
			Else
				nRet:=0  //OK
			EndIf

		Else
			_cLogInt += "PIS DIFERENTES "+ _cCRLF
			_cLogInt += "PIS cQMat : " + cQPis+ _cCRLF
			_cLogInt += "PIS cMAT : " + cPis+ _cCRLF
			nRet:=4 //OK
		End If

	EndIf 
	TCUnLink(nHwnd) 

	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ICartao" + _cCRLF
	ENDEXCEPTION

	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  ValPis ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
Return nRet



User function ValCart(cIdCartao,cMAT)
	//VALIDA SE CARTÃO JA ESTA CADASTRADO PARA OUTRA MATRICULA
	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	Local cErro :=""
	Local nRet:=0
	Local rQMat:=""

	TRYEXCEPTION USING bError
	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ValCart ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR") 
		nRet:=1
	Else
		_cLogInt += "CONEXÃO BANCO DE DADOS OK" + _cCRLF
		nRet:=0
	EndIf 

	TCSETCONN(nHwnd)
	cQuery := cQuery := "SELECT PESSOA.MATRICULA AS MATRICULA FROM CARTAO INNER JOIN PESSOA ON PESSOA.IDPESSOA=CARTAO.IDPESSOA  WHERE  ([CODIGOCARTAO]='"+ cIdCartao + "' AND CARTAO.[EXCLUIDO]=0 AND PESSOA.MATRICULA<>" + cMAT + ")"
	TcQuery cQuery New Alias "QRY"


	While !QRY->(EOF()) //Enquando não for fim de arquivo

		rQMat:=QRY->MATRICULA

		QRY->(dbSkip()) //Anda 1 registro pra frente
		EXIT
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho	

	If Empty(rQMat)
		nRet=0 // INCLUIR
		_cLogInt += "Empty(rQMat) " + rQMat + _cCRLF
	ElseIf rQMat<>cMAT
		_cLogInt += "NUMERO DO CARTÃO JA CADATRADO PARA MATRICULA " + rQMat + _cCRLF
		Alert("ESTE CARTÃO JA ESTA CADASTRADO PARA A MATRICULA " + rQMat)
		nRet:=1
	Else
		nRet:=1 // Não faz nada 
	EndIf
	TCUnLink(nHwnd) 
	CATCHEXCEPTION USING oError
	nRet=1
	cErro:="ERRO_"
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ValCartao2" + _cCRLF
	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  ValCartao2 ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
Return nRet





User function ValCartao(cIdCartao,cMAT)

	Local cDB  := U_BD_SERVCOM_NET() 
	Local cSrv  := U_Server_DB()
	Local nRet:=0
	Local cQuery :=""
	Local bError := { |oError| MyError( oError ) }
	Local oError
	TRYEXCEPTION USING bError

	_cLogInt += "                                           " + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## INICIO  ValCartao ##############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF
	nHwnd := TCLink(cDB, cSrv, 7890)
	IF nHwnd < 0 
		CONOUT("Não foi possivel conectar ao ...","ERROR","ERROR")
		_cLogInt += "ERRO AO CONETAR NA BASE DE DADOS"  + _cCRLF 
		__EXCEPTION__->ERROR := "Não foi possivel conectar ao servidor ERROR"
		nRet:=1
	Else
		_cLogInt += "BASE DE DADOS OK"  + _cCRLF 
		nRet:=0
	EndIf 
	TCSETCONN(nHwnd)
	cQuery := "SELECT COUNT(*)  AS QT_CARTAO FROM CARTAO INNER JOIN PESSOA ON CARTAO.IDPESSOA =PESSOA.IDPESSOA  WHERE  ([CODIGOCARTAO]='"+ cIdCartao + "' AND CARTAO.[EXCLUIDO]=0 AND PESSOA.MATRICULA=" + cMAT + ")"
	_cLogInt += "Executando comando " + cQuery + _cCRLF 
	TcQuery cQuery New Alias "QRY"


	While !QRY->(EOF()) //Enquando não for fim de arquivo

		nRet:=QRY->QT_CARTAO

		QRY->(dbSkip()) //Anda 1 registro pra frente
		EXIT
	EndDo
	//If Empty(cQPis)
	QRY->(dbCloseArea()) //Fecha a área de trabalho	

	TCUnLink(nHwnd)
	If nRet=0

		nRet:=U_ValCart(cIdCartao,cMAT) 

		If nRet=0
			_cLogInt += "Cartão não cadastrdo -  Sera incluido" + _cCRLF
			nRet:=0
		ElseIf nRet=1
			_cLogInt += "Cartão Já cadastrdo" + _cCRLF
		EndIf

	Else
		_cLogInt += "Cartão não já cadastrdo" + _cCRLF
		nRet:=1
	EndIf

	CATCHEXCEPTION USING oError
	nRet=1
	_cLogInt += "ERRO DURANTE A EXECUÇÃO DESTA FUNÇÃO ValCartao" + _cCRLF
	ENDEXCEPTION
	_cLogInt += "###########################################" + _cCRLF
	_cLogInt += "########## FIM  ValCartao ###############" + _cCRLF
	_cLogInt += "###########################################" + _cCRLF

Return nRet

