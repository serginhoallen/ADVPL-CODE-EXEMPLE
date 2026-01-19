#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณGTESWF01		บAutor	ณ				บ Data ณ	27/06/15	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	STADTBUS-ESTOQUE-WORKFLOW-01								บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES DE WORKFLOW DO MำDULO ESTOQUE (SIGAEST)				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGAEST											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบObs:      ณ PARยMETRO 'cRotina', DEFINE A AวรO DESSA FUNวรO				บฑฑ
ฑฑบ          ณ           PARA CADA PROCESSO, INCREMENTAR O COMANDO 'DO CASE'บฑฑ
ฑฑบ          ณ           COM O ITEM A VERIFICAR PARA EXECUTAR O PROCESSO,	บฑฑ
ฑฑบ          ณ           E NA CHAMADA PARA EXECUวรO DESSA FUNวรO,			บฑฑ
ฑฑบ          ณ           INFORMAR O CONTEฺDO DO 'cRotina'					บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบLISTA DE  ณ01 - ALERTA_INVENT - ALERTA PARA EXECUวรO DE INVENTมRIO		บฑฑ
ฑฑบFUNวีES   ณ																บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ01 - CHAMADO ATRAVษS DE SCHEDULLE								บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบINF.		ณ01 -	ALERTA_INVENT - ALERTA PARA EXECUวรO DE INVENTมRIO		บฑฑ
ฑฑบSOLICIT.	ณ	SOLICITAวรO	: N/D											บฑฑ
ฑฑบ			ณ	MำDULO		: SIGAEST										บฑฑ
ฑฑบ			ณ	SOLICITANTE	: VAGNER DANIEL									บฑฑ
ฑฑบ			ณ	DATA		: 15/06/2015									บฑฑ
ฑฑบ			ณ	01 - VERIFICA SE EXISTEM PRODUTOS SEM CONTAGEM DE INVENTมRIOบฑฑ
ฑฑบ			ณ	02 - GERA RELATำRIO PARA CONTAGEM							บฑฑ
ฑฑบ			ณ	03 - E-MAIL PARA USUมRIO E RESPONSมVEL, COM RELATำRIO ANEXO	บฑฑ
ฑฑบ			ณ	04 - APRESENTA MENSAGEM PARA USUมRIO E PARA RESPONSมVEL		บฑฑ
ฑฑบ			ณ	05 - SE PROCESSO FOI EXECUTADO, ALTERA O STATUS DA MENSAGEM	บฑฑ
ฑฑบ			ณ	06 - EXCLUI MENSAGEM AO FINAL DO PERอODO MENSAL				บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/

USER FUNCTION	GTESWF01(cRotina)

DO CASE
	CASE	cRotina	=	"ALERTA_INVENT"

		//	PREPARAวรO DO WORKFLOW	-	DEFINIวรO DA ESTRUTURA DO WORKFLOW
		//	PREPARAวรO DO WORKFLOW	-	DEFINIวรO DOS USUมRIOS
		//	PREPARAวรO DO WORKFLOW	-	DEFINIวรO DA MENSAGEM
		
		//	CHAMADA DA FUNวรO	GTESWF0101()	-	VERIFICA SE EXISTEM PRODUTOS SEM CONTAGEM DE INVENTมRIO
		GTESWF0101()
		//	CHAMADA DA FUNวรO	GTESWF0102()	-	GERA RELATำRIO PARA CONTAGEM
		GTESWF0102()
		//	CHAMADA DA FUNวรO	GTESWF0103()	-	E-MAIL COM RELATำRIO ANEXO
		GTESWF0103()
		//	CHAMADA DA FUNวรO	GTESWF0104()	-	MENSAGEM PARA USUมRIO E PARA RESPONSมVEL
		GTESWF0104()
		//	CHAMADA DA FUNวรO	GTESWF0105()	-	ALTERA O STATUS DA MENSAGEM
		GTESWF0105()
		//	CHAMADA DA FUNวรO	GTESWF0106()	-	EXCLUI MENSAGEM AO FINAL DO PERอODO MENSAL
		GTESWF0106()

END CASE

RETURN

/////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION	GTESWF0101()
	//	FUNวรO GTESWF0101 - GERA LISTA DE PRODUTOS SEM CONTAGEM DE INVENTมRIO 
	//////////////////////////////////////////////////////////////////////////
	/////	PERCORRE CADASTRO DE PRODUTOS E INDICADOR DE PRODUTOS, 		//////
	/////	E PARA CADA PRODUTO QUE POSSUI CONTROLE DE ESTOQUE, 		//////
	/////	VERIFICA SE NO PERอODO ATUAL Jม FOI EFETUADA A CONTAGEM.	//////
	//////////////////////////////////////////////////////////////////////////
	//SUBFUNวรO EXECUTADA A PARTIR DA CHAMADA NA FUNวรO PRINCIPAL			//
	//																		//
	//////////////////////////////////////////////////////////////////////////




RETURN

/////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION	GTESWF0102()
	//	FUNวรO GTESWF0102	-	GERA RELATำRIO PARA CONTAGEM
	//////////////////////////////////////////////////////////////////////////
	//	01	-	QUERY SQL PARA IDENTIFICAR OS PRODUTOS						//
	//	02	-	QUERY SQL UTILIZADA NO CมLCULO DO SALDO ATUAL DOS PRODUTOS	//
	//////////////////////////////////////////////////////////////////////////
	//	SUBFUNวรO EXECUTADA A PARTIR DE CHAMADA NA FUNวรO PRINCIPAL			//
	//////////////////////////////////////////////////////////////////////////
	//	PARยMETRO 'cPar01' IDENTIFICA O 'CASE' DESSA FUNวรO					//
	//////////////////////////////////////////////////////////////////////////
	//	ESSA FUNวรO RETORNA UMA VARIมVEL STRING COM A SENTENวA SQL			//
	//																		//
	//////////////////////////////////////////////////////////////////////////

RETURN