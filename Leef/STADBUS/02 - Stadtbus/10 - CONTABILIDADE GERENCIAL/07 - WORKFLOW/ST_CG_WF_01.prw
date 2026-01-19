#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³	STCGWF01	ºAutor	³Dario Jr		º Data ³	18/12/14	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	STADTBUS-CONTABILIDADE GERENCIAL-WORKFLOW-01				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	FUNÇÕES DIVERSAS DE WORKFLOW DO MÓDULO CONTABILIDADE 		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGACTB											º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³	01 - FUNÇÃO: U_STCGCD01()									º±±
±±º			³																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	STCGWF01(cRotina)
	//	01 - AVISO PARA COMPLEMENTO DO CADASTRO DE REGRAS DE CONTAB. TXT  
	//////////////////////////////////////////////////////////////////////////
	/////	AVISO_CTB_TXT - AVISO DE COMPLEMENTO DE CADASTRO DE REGRAS	//////
	/////	SOLICITAÇÃO: STCT001 DATA: 04/09/2014 SOLICITANTE: JOVAINA 	//////
	//////////////////////////////////////////////////////////////////////////
	//FUNÇÃO EXECUTADA A PARTIR DA CHAMADA DA FUNÇÃO U_STCGCD01()			//
	//																		//
	//ESSA FUNÇÃO GERA E TRANSMITE UM E-MAIL PARA AVISO DA NECESSIDADE DE 	//
	//	COMPLEMENTAR O CADASTRO DE REGRAS DE CONTABILIZAÇÃO DE ARQUIVO TXT  //
	//																		//
	//FUNÇÃO RELACIONADA A:													//
	//U_STCGCD01() - FUNÇÃO PARA MANUTENÇÃO DA TABELA 'SZR'					//
	//																		//	
	//////////////////////////////////////////////////////////////////////////
DO CASE
	CASE	cRotina	==	'AVISO_CTB_TXT'
		Private	cEndMail	:=	""
		Private	cExecCom	:=	""
		Private cCodigo		:=	""

		// Define o código da regra
		cCodigo	:=	SZR->ZR_COGIGO
		// Define os endereços de e-mail (Parâmetro 'ZZ_CGWF001')
		cEndMail	:=	GETMV("ZZ_CGWF001")
		// Define os executantes previstos (Parâmetro 'ZZ_CGWF002')
		cExecCom	:=	GETMV("ZZ_CGWF002")
		/*	Inicia o processo de workflow	*/
		oProcess := TWFProcess():New("000002","AVISO_CTB_TXT")
		oProcess :NewTask("AVISO_CTB_TXT","\WORKFLOW\CONTABILIDADE\ST_CG_WF_01.HTM")
		oHtml    := oProcess:oHTML
		/*	Define corpo do e-Mail	*/
		oHtml:ValByName("cData"		, dToC(dDataBase))				//	DATA
		oHtml:ValByName("cCodigo"	, cCodigo)						//	CODIGO DA REGRA
		oHtml:ValByName("cUserInc"	, UsRetNAme(RetCodUsr()))		//	USUÁRIO CORRENTE
		oHtml:ValByName("cPrazo"	, dToC(dDataBase + 05))			//	PRAZO PARA CONCLUSÃO
		oHtml:ValByName("cExecCom"	, cExecCom)						//	EXECUTANTE
		/*** Envia e-mail ***/
		oProcess:cSubject := "AVISO DE COMPLEMENTO DE CADASTRO DE REGRAS"
		oProcess:cTo	:= cEndMail
		oProcess:Start()
		WFSendMail()

		/*** Finaliza o processo ***/
		oProcess:Finish()

END CASE


RETURN()