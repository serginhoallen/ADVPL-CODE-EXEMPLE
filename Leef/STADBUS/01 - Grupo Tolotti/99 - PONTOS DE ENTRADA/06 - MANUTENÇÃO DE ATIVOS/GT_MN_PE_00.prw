#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³				ºAutor	³Dario Jr		º Data ³	15/06/14	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	GRUPO TOLOTTI-MANUTENÇÃO DE ATIVOS-PONTOS DE ENTRADA-00		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	PONTOS DE ENTRADA DO MÓDULO MANUTENÇÃO DE ATIVOS			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGAMNT - CONTROLE DE COMBUSTÍVEIS				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	³	P.E. MNTA6354 - Consistencia Abastecimentos Importados		º±±
±±º			³	P.E. MNTA7003 - Análise dos abastecimentos inconsistentes	º±±
±±º			³	P.E. MNTA130S - Schedule para importação de abastecimentos	º±±
±±º			³	P.E. MNTA1302 - Colunas Adicionais na importação de abast.	º±±
±±º			³	P.E. MNT41501												º±±
±±º			³	P.E. MNTA7161 (INC EM: 13/04/21)							º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	MNTA6354()
	//////////////////////////////////////////////////////////////////////////////////////
	////////////////	MNTA6354 - Consistência de Abastecimento	//////////////////////
	//////////////////////////////////////////////////////////////////////////////////////
	//	PONTO DE ENTRADA EXECUTADO NA CONSISTÊNCIA DE ABASTECIMENTO						//
	//	POSSIBILITANDO FILTRAR OS REGISTROS QUE DEVERÃO SER CONSIDERADOS.				//
	//																					//
	//	ESSE PONTO DE ENTRADA POSSUI UM RETORNO CARACTER,								//
	//	O QUAL CONTÉM A LÓGICA SQL PARA O FILTRO.										//
	//																					//
	//	AQUI ELE É UTILIZADO PARA VERIFICAR SE O VALOR DO COMBUSTÍVEL ESTÁ ZERADO,		//
	//	E ATUALIZAR ESSE VALOR COM O CUSTO MÉDIO DO PRODUTO,							//
	//	ATUALIZANDO TAMBÉM O VALOR TOTAL.												//
	//																					//
	//	AQUI ELE É TAMBÉM UTILIZADO PARA VERIFICAR SE O CPF DO MOTORISTA ESTÁ PREENCHIDO//
	//	E CASO ESTEJA VAZIO, ATUALIZAR ESSE CAMPO COM O CPF DO CADASTRO DE MOTORISTAS	//
	// (DA4), SE O CÓDIGO INFORMADO NO ARQUIVO FOR A MATRÍCULA DO MOTORISTA				//
	//////////////////////////////////////////////////////////////////////////////////////
		Private cQry	:=	""
		Private cRet	:=	""
		//		ATUALIZA CAMPO TR6_VLCOM (VALOR UNITÁRIO) E CAMPO TR6_VLTOT (VALOR TOTAL)
		//		ATUALIZA CAMPO TR6_POSTO (CÓDIGO DO POSTO) E CAMPO TR6_LOJA (LOJA DO POSTO)
		
		cQry	:=	"	UPDATE		" + RetSqlName("TR6") +				 "			"
		cQry	+=	"	SET			TR6_VLCOMB	=	B2_CM1,							"
		cQry	+=	"				TR6_VLTOT	=	ROUND(TR6_QTDCOM * B2_CM1,2),	"
		cQry	+=	"				TR6_POSTO	=	TQF_CODIGO,						"
		cQry	+=	"				TR6_LOJA	=	TQF_LOJA						"
		cQry	+=	"	FROM		" + RetSqlName("TR6") + "						"
		cQry	+=	"	INNER JOIN	" + RetSqlName("TQF") + "						"
		cQry	+=	"	ON			TQF_CNPJ			=	TR6_CNPJ				"
		cQry	+=	"	INNER JOIN	" + RetSqlName("TQI") + "						"
		cQry	+=	"	ON			TQI_FILIAL			=	TR6_FILIAL				"
		cQry	+=	"	AND			TQI_CODPOS			=	TQF_CODIGO				"
		cQry	+=	"	AND			TQI_LOJA			=	TQF_LOJA				"
		cQry	+=	"	AND			TQI_TANQUE			=	TR6_TANQUE				"
		cQry	+=	"	INNER JOIN	" + RetSqlName("SB2") + "						"
		cQry	+=	"	ON			B2_FILIAL			=	TR6_FILIAL				"
		cQry	+=	"	AND			B2_COD				=	TQI_PRODUT				"
		cQry	+=	"	AND			B2_LOCAL			=	TQI_TANQUE				"
		cQry	+=	"	WHERE		TR6_FILIAL			=	'" + xFilial("TR6") + "'"
		cQry	+=	"	AND			TR6_VLCOMB			=	0						"
		cQry	+=	"	AND			" + RetSqlName("TR6") + ".D_E_L_E_T_	=	''	"
		cQry	+=	"	AND			" + RetSqlName("TQF") + ".D_E_L_E_T_	=	''	"
		cQry	+=	"	AND			" + RetSqlName("TQI") + ".D_E_L_E_T_	=	''	"
		cQry	+=	"	AND			" + RetSqlName("SB2") + ".D_E_L_E_T_	=	''	"
		TCSQLExec(cQry)
		//		ATUALIZA CAMPO TR6_CPFMOT (CPF DO MOTORISTA)
		
		cQry	:=	"	UPDATE		" + RetSqlName("TR6") +				 "			"
		cQry	+=	"	SET			TR6_CPFMOT	=	DA4_CGC							"
		cQry	+=	"	FROM		" + RetSqlName("TR6") + "						"
		cQry	+=	"	INNER JOIN	" + RetSqlName("DA4") + "						"
		cQry	+=	"	ON			TR6_CPFMOT	=	DA4_COD							"
		cQry	+=	"	WHERE		DA4_BLQMOT	=	'2'								"
		cQry	+=	"	AND			DA4_STATUS	=	''								"
		cQry	+=	"	AND			" + RetSqlName("TR6") + ".D_E_L_E_T_	=	''	"
		cQry	+=	"	AND			" + RetSqlName("DA4") + ".D_E_L_E_T_	=	''	"
		TCSQLExec(cQry)
		
		//	DEFINE FILTRO DOS REGISTROS QUE SERÃO CONSIDERADOS (SOMENTE DA FILIAL CORRENTE)
		cRet	:=	" AND TR6_FILIAL = "	+	ValToSql(xFilial("TR6"))
RETURN(cRet)
//////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION	MNTA7003()
//////////////////////////////////////////////////////////////////////////////////////
////////////	MNTA7003 - ANÁLISE DE CONSISTÊNCIA DE ABASTECIMENTO	//////////////////
//////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA EXECUTADO NA ANÁLISE DE CONSISTÊNCIA DE ABASTECIMENTO			//
//POSSIBILITANDO FILTRAR OS REGISTROS QUE DEVERÃO SER ANALISADOS.					//
//																					//
//	ESSE PONTO DE ENTRADA POSSUI UM RETORNO LÓGICO	,								//
//	O QUAL IDENTIFICA SE O REGISTRO DA TABELA 'TQP' SERÁ ANALISADO.					//
//																					//
//	AQUI ELE É UTILIZADO PARA FILTRAR AS INCONSISTÊNCIAS POR FILIAL.				//
//																					//
//	APLICA-SE A TODAS AS EMPRESAS/FILIAIS DO GRUPO									//
//////////////////////////////////////////////////////////////////////////////////////
	Private lRet	:=	.F.
		lRet	:=	(xFilial("TQP") == TQP->TQP_FILIAL)	.And.	(xFilial("TQQ") == TQQ->TQQ_FILIAL)
RETURN(lRet)
//////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
//USER FUNCTION MNTA130S()
//////////////////////////////////////////////////////////////////////////////////////
//	MNTA130S - PERMITE SCHEDULLE NA ROTINA DE IMPORTAÇÃO DE ABASTECIMENTOS			//
//////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA EXECUTADO NA IMPORTAÇÃO DE ABASTECIMENTOS						//
//	POSSIBILITANDO A LEITURA E GRAVAÇÃO DE FORMA AUTOMÁTICA - VIA SCHEDULLE			//
//																					//
//	ESSE PONTO DE ENTRADA É CHAMADO PELO SCHEDULLE:	U_GTMNSC00("IMP_ARQ_GTF")		//
//																					//
//	AQUI ELE É UTILIZADO PARA IMPORTAÇÃO DOS ARQUIVOS DA GTF						//
//	O PROCESSO ATENDE A TODAS AS FILIAIS)											//
//////////////////////////////////////////////////////////////////////////////////////
/*
Private	aArea		:=	GetArea()
Private	lTanqBomba	:=	.f.
Private	lContador2	:=	.f.
Private cMascara	:=	'*.*'
Private cTitulo		:=	'Localização do arquivo'
/* ********************** FALTA PADRONIZAÇÃO DO LOCAL DO ARQUIVO **************************/
/*/ ***** DEFINIR SE SERÁ UM LOCAL PADRÃO NA MÁQUINA LOCAL DOS USUÁRIOS EXECUTANTES OU
// ***** SE SERÁ UM LOCAL PADRÃO NO SERVIDOR
Private	cArquivo	:=	''
cArquivo	:=	cGetFile(cMascara,cTitulo,1,,.T.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),.T.,.T.)	//'C:\080020141030.txt'
/* ********************** FALTA PADRONIZAÇÃO DO LOCAL DO ARQUIVO **************************/
/*
If	NGCADICBASE('TR6_TANQUE','D','TR6',.F.)	.AND.;
	NGCADICBASE('TR6_BOMBA','D','TR6',.F.)
	lTanqBomba		:=	.t.
Endif
If	NGCADICBASE('TR6_POSCO2','D','TR6',.F.)
	lContador2		:=	.t.
Endif
MNT130Pr()		//	Importacao Convenio CTF
MNTA635()		//	Consistencia de Abastecimento
RestArea(aArea)
 /*********************** FALTA RETIRAR O ARQUIVO DO LOCAL DE LEITURA ***************************/
 /*/************** FALTA COLOCAR O ARQUIVO NO LOCAL DE HISTÓRICO DE IMPORTAÇÃO ******************/
/*
Return	.T.
*/
//////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION MNTA4002()
//////////////////////////////////////////////////////////////////////////////////////
//	MNTA4002 - FINALIZAÇÃO DE O.S. (NGFINAL)										//
//////////////////////////////////////////////////////////////////////////////////////
//	PONTO DE ENTRADA EXECUTADO NA FUNÇÃO DE FINALIZAÇÃO DE ORDEM DE SERVIÇO			//
//																					//
//																					//
//	AQUI ELE É UTILIZADO PARA ACIONAR O WORKFLOW DE ENVIO DE E-MAIL INFORMATIVO		//
//	AOS RESPONSÁVEIS PELA EXECUÇÃO DAS ORDENS DE SERVIÇO							//
//////////////////////////////////////////////////////////////////////////////////////


RETURN
