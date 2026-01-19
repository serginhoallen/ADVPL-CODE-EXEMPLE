#include "rwmake.ch"    
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ	ST_LJ_LG_00	บAutor	ณDario Jr	บ Data ณ	13/10/14		บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	STADTBUS-CONTROLE DE LOJAS - CONFIGURADOR - 00				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES ACESSำRIAS AO CONFIGURADOR NOS PROCESSOS DO MำDULO	บฑฑ
ฑฑบ			ณ	CONTROLE DE LOJAS (SIGALOJA)								บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ PROTHEUS - SIGALOJA											บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs:      ณ PARยMETRO 'cCodigo', DEFINE A AวรO DESSA FUNวรO				บฑฑ
ฑฑบ          ณ           PARA CADA PROCESSO, INCREMENTAR O COMANDO 'DO CASE'บฑฑ
ฑฑบ          ณ           COM O ITEM A VERIFICAR PARA EXECUTAR O PROCESSO,	บฑฑ
ฑฑบ          ณ           E NA CHAMADA PARA EXECUวรO DESSA FUNวรO,			บฑฑ
ฑฑบ          ณ           INFORMAR O CONTEฺDO DO 'cCodigo'					บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบLISTA DE  ณ01 - LEGENDA VERDE (ATIVO)/VERMELHO (INATIVO)					บฑฑ
ฑฑบFUNวีES   ณ																บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ 01 -	MENU - CONTROLE DE LOJAS								บฑฑ
ฑฑบ			ณ		ATUALIZAวีES -> STADTBUS INTERMUNICIPAL ->  ECF ->		บฑฑ
ฑฑ           ณ		INF. CARGA DARUMA										บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบINF.		ณ 01 - ARQUIVO	: ATUALIZA INFORMAวีES PARA MAQUINAS ECF		บฑฑ
ฑฑบSOLICIT.	ณ	SOLICITAวรO	: STLJ001										บฑฑ
ฑฑบ			ณ	MำDULO		: CONTROLE DE LOJAS								บฑฑ
ฑฑบ			ณ	SOLICITANTE	: VANDERLEI										บฑฑ
ฑฑบ			ณ	DATA		: 12/06/2014									บฑฑ
ฑฑบ			ณ	GERAวรO DE ARQUIVO TXT PARA CARGA DAS MมQUINAS ECF DAS		บฑฑ
ฑฑบ			ณ	LINHAS INTERMUNICIPAIS										บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
////////////////////////////////////////////////////////////////////////////////////////////////
// DEFINIวรO DA COR DA 'FLAG' DA MBROWSE
USER FUNCTION STLJLG00(cCodigo)
Private aLegenda:=	{}

DO CASE
	CASE	cCodigo	=	'01'	//LEGENDA VERDE (ATIVO)/VERMELHO (INATIVO)	
		AADD(aLegenda,{"BR_VERDE"		,"Ativo"	})
		AADD(aLegenda,{"BR_VERMELHO"	,"Inativo"	})
END CASE
BrwLegenda(cCadastro, "Legenda", aLegenda)

RETURN()

////////////////////////////////////////////////////////////////////////////////////////////////