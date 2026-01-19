#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ				บAutor	ณ					บ Data ณ15/06/14	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	GRUPO TOLOTTI-CONTABILIDADE GERENCIAL-PONTOS DE ENTRADA-00	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	PONTOS DE ENTRADA DO MำDULO CONTABILIDADE GERENCIAL			บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGACTB											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบLISTA DE	ณ01 - CTA030TOK : VALIDAวรO FINAL DO CADASTRO DE C. CUSTOS		บฑฑ
ฑฑบFUNวีES	ณ																บฑฑ
ฑฑ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ01 - CTA030TOK : VALIDAวรO FINAL DA ROTINA CTBA030				บฑฑ
ฑฑบ			ณ		CADASTRO DE CENTROS DE CUSTOS							บฑฑ
ฑฑบ			ณ		MENU :	ATUALIZAวีES->CADASTROS->CENTROS DE CUSTOS		บฑฑ
ฑฑบ			ณ				(TABELA CTT)									บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
//	01 - P.E. -	CTA030TOK 
//////////////////////////////////////////////////////////////////////////////////
///////	CTA030TOK - VALIDAวรO DE 'TUDOOK' - CENTROS DE CUSTOS	//////////////////
//////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA DO CADASTRO DE CENTROS DE CUSTOS							//
//	LOCALIZADO NA FUNวรO CTBA130 (TABELA CTT)									//
//	UTILIZADO PARA VALIDAวรO FINAL DO CADASTRO DE CENTROS DE CUSTOS				//
//																				//
//	ESSE PONTO DE ENTRADA POSSUI UM RETORNO LำGICO								//
//																				//
//	AQUI ELE ษ UTILIZADO PARA:													//
//	01 - TRATAMENTO NA FINALIZAวรO DE INCLUSรO/ALTERAวรO DO CADASTRO DO C.C.	//
//		 EXCLUSIVO DA EMPRESA CONESUL											//
//																				//
//	O PONTO DE ENTRADA APLICA-SE A TODAS AS EMPRESAS/FILIAIS DO GRUPO,			//
//////////////////////////////////////////////////////////////////////////////////

USER FUNCTION	CTA030TOK()
	local _aArea	:=	GetArea()
		//	01 - TRATAMENTO NA FINALIZAวรO DE INCLUSรO/ALTERAวรO DO CADASTRO DO C.C.
		//	EXCLUSIVO DA EMPRESA CONESUL 
		//U_CNGPCD01('ATU_CC_FUNC')
	RestArea(_aArea)
RETURN