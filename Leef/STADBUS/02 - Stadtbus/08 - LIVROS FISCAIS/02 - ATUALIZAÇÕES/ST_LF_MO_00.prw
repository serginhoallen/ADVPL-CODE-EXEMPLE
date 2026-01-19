#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณSTLFMO00		บAutor	ณ				บ Data ณ	11/03/15	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	STADTBUS-LIVROS FISCAIS-MOVIMENTOS-01						บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES PARA MANUTENวรO DOS MOVIMENTOS	 					บฑฑ
ฑฑบ			ณ	DO MำDULO LIVROS FISCAIS (SIGAFIS)							บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGAFIS											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบObs:      ณ PARยMETRO 'cRotina', DEFINE A AวรO DESSA FUNวรO				บฑฑ
ฑฑบ          ณ           PARA CADA PROCESSO, INCREMENTAR O COMANDO 'DO CASE'บฑฑ
ฑฑบ          ณ           COM O ITEM A VERIFICAR PARA EXECUTAR O PROCESSO,	บฑฑ
ฑฑบ          ณ           E NA CHAMADA PARA EXECUวรO DESSA FUNวรO,			บฑฑ
ฑฑบ          ณ           INFORMAR O CONTEฺDO DO 'cRotina'					บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบLISTA DE  ณ01 - MOD_ESP_BPR - DEFINE O MODELO PARA A ESPECIE 'BPR'		บฑฑ
ฑฑบFUNวีES   ณ																บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ01 - CHAMADO PELA FUNวรO aModNot								บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบINF.		ณ01 -	MOD_ESP_BPR - DEFINE O MODELO PARA A ESPECIE 'BPR'		บฑฑ
ฑฑบSOLICIT.	ณ	SOLICITAวรO	: N/D											บฑฑ
ฑฑบ			ณ	MำDULO		: SIGAFIS										บฑฑ
ฑฑบ			ณ	SOLICITANTE	: N/D											บฑฑ
ฑฑบ			ณ	DATA		: N/D											บฑฑ
ฑฑบ			ณ	INCLUSรO DOS BILHETES DE PASSAGENS RODOVIมRIOS NOS ARQUIVOS	บฑฑ
ฑฑบ			ณ	DO SPED FISCAL												บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
USER FUNCTION STLFMO00(cRotina,XPAR01)

//	VALIDA EMPRESA
If	cEmpAnt	<>	"01"	//	EMPRESA 01 - STADTBUS
	Return
EndIf

DO CASE

CASE	cRotina	==	'MOD_ESP_BPR'
	//	01 - MOD_ESP_BPR 
	//////////////////////////////////////////////////////////////////////////
	/////	MOD_ESP_BPR - INSERE BPR NO SPED FISCAL					//////////
	/////	SOLICITAวรO: _____ DATA: 11/03/2015 SOLICITANTE: _____	//////////
	//////////////////////////////////////////////////////////////////////////
	//FUNวรO CHAMADA PELO PONTO DE ENTRADA MTMODNOT(), O QUAL ษ ACIONADO	//
	//NA FUNวรO aModNot()													//
	//																		//
	//FUNวรO DEPENDENTE DA EXISTสNCIA DE:									//
	//GT_LF_PE_00.PRW														//
	//-	PONTO DE ENTRADA U_MTMODNOT() - CำDIGO DO MODELO DO DOCUMENTO FISCAL//
	//																		//
	//APLICA-SE NA DEFINIวรO DOS REGISTROS DE BILHETE DE PASSAGEM RODOVIมRIO//
	//NO SPED FISCAL (MODELO DE DOCUMENTO: 13)								//
	//																		//
	//FUNวรO RELACIONADA A:													//
	//GT_LF_PE_00.PRW-U_MTMODNOT()	- CำDIGO DO MODELO DO DOCUMENTO FISCAL	//
	//////////////////////////////////////////////////////////////////////////
	If 'BPR'	$	XPAR01
		Return("13")
	EndIF
	
END CASE	

RETURN()	