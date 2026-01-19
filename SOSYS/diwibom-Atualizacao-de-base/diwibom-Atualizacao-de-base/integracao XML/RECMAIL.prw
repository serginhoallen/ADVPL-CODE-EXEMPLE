#include "rwmake.ch"
#include "tbiconn.ch"
#include "tbicode.ch"
#include "colors.ch"
#include "font.ch"
#include "ap5mail.ch"
#include "protheus.ch"
#INCLUDE "XMLXFUN.CH"
#define SUNDAY		1
#define MONDAY		2
#define TUESDAY	    3
#define WEDNESDAY	4
#define THURSDAY	5
#define FRIDAY		6

/* *******************************************************************************************
********************* FUNÇÃO PARA BAIXAR E-MAILS E IMPORTAR XML'S PARA ZZX *******************
****** DATA: 03/06/2015 **********************************************************************
********************************************************************************************** */

/* -------------------------------------------------------------------------------------------
PARA IMPLANTAÇÃO EM NOVOS CLIENTES CONFERIR : * SERVIDORES, CONTAS E SENHAS DE EMAILS
* CAMINHO DO SERVIDOR PARA CRIAÇÃO DE PASTAS
---------------------------------------------------------------------------------------------- */

/* Historico de Alteracoes:

*/



User Function RECMAIL()

Local oMessage
Local oPopServer
Local oImapServer
Local aAttInfo
Local nPopResult 	:= 0
Local nMessages 	:= 0
Local nMessage 		:= 0
Local nAtach 		:= 0
Local _cNome1 		:= ""
Local _cNome4  		:= ""
Local _cNomeArq 	:= ""
Local _cExt    		:= ""
Local _nPosIni 		:= 0
Local _nPosFim 		:= 0
Local _cRemet 		:= ""
Local _cTam    		:= 0
Local _cConta  		:= 0 
Local cPopServer 	:= "mail.diwibom.com.br"         			//SERVIDOR POP DO CLIENTE
Local nPortPop 		:= 143
//Local _diretorio	:= "\\192.168.7.3\siga\Protheus11\Protheus_Data\Imp_XML\IMPORTAR\"
Local cCNPJ			:= "87831020000192"
Local _diretorio	:= "\\172.16.1.249\files\XML\"+cCNPJ+"\"
Local _caminho		:= ""

RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"

cAccount 		:= "xml.nfe@diwibom.com.br" // alltrim( GETMV("AL_EMAIXML"))			//CONTA DE RECEBIMENTO DOS XMLS
cPwd 			:= "dixmlwi@" //alltrim(GETMV("AL_PASSXML")) 			//SENHA DA CONTA

oPopServer := TMailManager():New()
oPopServer:Init(cPopServer ,"" , cAccount, cPwd, nPortPop)    //ACESSO AO SERVIDOR

/*
ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
Ã Realiza a conexão com o servidor IMAP - Internet Message Access Protocol.  Ã
Ã IMAPConnect()																 Ã
ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
*/
If ( (nPopResult := oPopServer:IMAPConnect()) == 0)
	/*
	ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	Ã Total de mensagens no servidor	 Â
	Ã GetNumMsgs(@nMessages)			 Ã
	ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
	*/
	oPopServer:GetNumMsgs(@nMessages)
	
	If( nMessages > 0 )
		oMessage := TMailMessage():New()
		/*
		ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
		Ã Verifica mensagens no servidor	 Â
		Ã GetMsgHeader(numerico)			 Ã
		ÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂÂ
		*/
		For nMessage := 1 To 5
			aCab := oPopServer:GetMsgHeader( nMessage ) /* PEGA O CABECALHO DA MENSAGEM */
			oMessage:Clear() /*LIMPA O OBJETO*/
			nPopResult := oMessage:Receive(oPopServer, nMessage) /*Recebe uma nova mensagem do servidor populando o objeto da mensagem.*/
			
			If (nPopResult == 0 ) /*RETORNA ZERO SE BUSCOU COM SUCESSO*/
				sleep(1500)
				
				IF oMessage:getAttachCount() > 0
					For nAtach := 1 to oMessage:getAttachCount() /*NUMERO DE ANEXOS DA MENSAGEM*/
					
							_cNomeArq:= ""
							_cNome1  := ""
							_cNome4  := ""
							_cExt    := ""
							_nPosIni := 0
							_nPosFim := 0
							_cRemet  := ""
							_cTam    := 0
							
							_cRemet  := oMessage:cFrom
							_nPosIni := at ("<", _cRemet)
							_nPosFim := at (">", _cRemet)
							
							if _nPosIni > 0
								_cEnder := substr(_cRemet, (_nPosIni +1), (_nPosFim -(_nPosIni +1)))
							else
								_cEnder := _cRemet  /*EMAIL DO REMETENTE*/
							endif
											
							aAttInfo:= oMessage:getAttachInfo(nAtach) /*PEGA O ANEXO DA MENSAGEM*/
							
							_cNome1 := Substr(aAttInfo[1], 10 )  /*NOME REDUZIDO DO ARQUIVO*/
							_cNome4 := Substr(aAttInfo[4], 10 )  /*NOME COMPLETO DO ARQUIVO*/
							
							if !empty(_cNome1) .or. !empty(_cNome4)
								if !empty(_cNome1)
									_cNomeArq := _cNome1
									_cTam := len(alltrim(_cNome1))
									_cExt := substr(_cNome1, (_cTam - 2), 3)
									CONOUT(" AQUI 1 " + _cExt)
								else
									_cNomeArq := _cNome4
									_cTam := len(alltrim(_cNome4))
									_cExt := substr(_cNome4, (_cTam - 2), 3)
									CONOUT(" AQUI 2 " + _cExt)
								endif
							endif
							/*INFORMACOES DO ARQUIVO
								_cNomeArq  -> Nome do Arquivo
								_cTam	   -> Tamanho do arquivo
								_cExt	   -> Extensão
							*/
		
							if upper(_cExt) == "XML"  /*VERIFICA SE É UM XML*/
								_cAnexo := oMessage:getAttach(nAtach)  /*PEGA O CONTEUDO DO ANEXO*/
								
								if empty (_cAnexo)
									_cAnexo := "ARQUIVO SEM CONTEUDO"
								else
													
									//seleciona o CNPJ para armazenamento
									_posicao:= AT("<CNPJ>", _cAnexo)
									_posicao := _posicao +6
									_cnpj := SubStr (_cAnexo, _posicao , 14)
									
									//20150701 - CNPJ empresa
									_posemp:= AT("<dest><CNPJ>", _cAnexo)
									_posemp := _posemp + 12
									_cnpjEmp := SubStr (_cAnexo, _posemp , 14)
									
									//verifica se é NFE normal ou CTE - para localizar o CNPJ NFE e cte utilizam TAGS diferenciadas
									if _cnpjEmp $ ("87831020000192")
										_cnpjEmp:= ALLTRIM(_cnpjEmp)
									else
										_posemp:= AT("<rem><CNPJ>", _cAnexo)
										_posemp := _posemp + 11
										_cnpjEmp := ALLTRIM( SubStr (_cAnexo, _posemp , 14))
										
									endif
									
									CONOUT("EMPRESA -> " + _cnpjEmp )	
															
									//Localiza a empresa
									if _cnpjEmp == "87831020000192"	//Empresa 01 - 00 DIWIBOM - DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS LTDA
										_tabela := "01" 	//Empresa
										_filial := "00"
										_Emp  := _cnpjEmp
									
									else
										_tabela := "99"
										_filial := "99"
										_Emp  := "9999"
									endif
									
									
									//Diretório para salvar empresa+filial
									_Dir := _diretorio + _Emp + "\"
									lExit := EXISTDIR(_Dir )
									if lExit == .F.
										MakeDir(_Dir )
									Endif
									conout(_Emp)
									//Diretório para salvar empresa+filial+empresa+filial
									//esta pasta salvará todos XML's para futura importação
									_SaveDir := _Dir  
									lExit := EXISTDIR(_SaveDir )
									if lExit == .F.
										MakeDir(_SaveDir )
									Endif
									/*
									//Diretório para salvar empresa+filial+cnpj
									//_Dir := _Dir + _cnpj
									lExit := EXISTDIR(_Dir )
									if lExit == .F.
										MakeDir(_Dir )
									Endif*/
									
									_caminho := _Dir + _cNomeArq
									_SaveDir := _SaveDir +_cNomeArq
									
									
									
							    	//oMessage:SaveAttach( nAtach, _caminho) //cria arquivo no diretorio  cnpj
									lRet := oMessage:SaveAttach( nAtach, _SaveDir) //cria arquivo no diretorio  geral para importação
									IF lRet
										//TENTA SALVAR 3X
										FOR y:=1 TO 3
											lRet := oMessage:SaveAttach( nAtach, _SaveDir) //cria arquivo no diretorio  geral para importação
											
											IF lRet
												CONOUT("CONSEGUIU NA TENTATIVA : " + CVALTOCHAR(y) )
												Exit
											ELSE
												CONOUT("FALHA ->" + CVALTOCHAR(y))
											ENDIF
										NEXT
									ENDIF
									
									if lRet == .T.
								   		cLin:= "Empresa - "+_tabela +" Filial - "+_filial+ " CNPJ Cliente -"+_Emp+ " Caminho gerado-" + _caminho + " Data - "+ DTOC(Date())
								   		CONOUT( "SAVEDIR  -> " + _SaveDir)
								   		_Log(cLin)
								    else
								    	cLin:= "ARQUIVO " +_cNomeArq+ "NÃO BAIXADO DATA - "+ DTOC(Date())
								    	CONOUT( "FALHA -> ARQUIVO + " + _cNomeArq +" DATA :"+ DTOC(Date())+" HORA" + TIME())
								   		_Log(cLin)
									Endif
									//	U_ZZXIMP(_caminho,NIL,NIL,NIL,NIL,_tabela,_filial)
									
								endif
							ELSE
								CONOUT("ANEXO NAO E XML -> " + upper(_cExt) )	
							endif
						Next
				
				
					nCreate	:= oPopServer:CreateFolder("ImpXML")        //Cria pasta na conta
					nMove	:= oPopServer:MoveMsg( nMessage,"ImpXML")   //Move a Msg
					conout("Mover")
					conout(nMove)
					oMessage:SetConfirmRead(.T.)
					oPopServer:DeleteMsg(nMessage) 						//Deleta a Msg
				ELSE
					CONOUT("NAO HA ANEXOS")
					nCreate	:= oPopServer:CreateFolder("Sem_anexo")        //Cria pasta na conta
					nMove	:= oPopServer:MoveMsg( nMessage,"Sem_anexo")   //Move a Msg
					conout("Mover sem anexo")
					conout(nMove)
					sleep(1000)
					oMessage:SetConfirmRead(.T.)
					oPopServer:DeleteMsg(nMessage)
				ENDIF
			else
				CONOUT("FALHA AO CARREGAR MENSAGEM")			
			EndIf
		CONOUT("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")	
		Next
		
	
	ELSE
		CONOUT("NAO A MENSAGENS")	
	EndIf
	oPopServer:PopDisconnect()

ELSE 
	CONOUT("FALHA AO CONECTAR")	
EndIf
//RESET ENVIRONMENT
Return



//------------------ LOG
Static Function _Log(_sTexto)

Local _nHdl    := 0
//Local _sArqLog := "\\192.168.7.3\siga\Protheus11\Protheus_Data\Imp_XML\RecMailLog.LOG"
//Local _sArqLog := "\\172.16.1.249\totvs\ERP\Protheus11_teste\Protheus_Data\integracao\RecMailLog.LOG"
Local _sArqLog := "\\172.16.1.249\files\"

If file (_sArqLog)
	_nHdl = fOpen(_sArqLog, 1)
Else
	_nHdl = fCreate(_sArqLog, 0)
Endif

conout("log")
fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
fWrite(_nHdl, _sTexto + chr (13) + chr (10))
fClose(_nHdl)

Return
