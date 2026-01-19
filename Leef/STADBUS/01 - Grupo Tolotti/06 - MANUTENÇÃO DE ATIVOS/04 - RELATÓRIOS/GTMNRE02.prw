#INCLUDE "rwmake.CH" 
#INCLUDE "PROTHEUS.CH"             
#INCLUDE "topconn.ch"
#INCLUDE "totvs.ch"
#INCLUDE "MsGraphi.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GTMNRE02  ³   																		                           ³ Data ³ 29/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatório de Custos por Veículo - Sintético ou Analítico 																		 ³±±
±±³Descri‡…o ³ Apresenta os Custos com Manutenção,																								 ³±±
±±³Descri‡…o ³ Pneus e Abastecimento por veículo 																		                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico  																		                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function GTMNRE02


// ***************************************************************************************************************
// ***************************************************************************************************************
//Declaração de Variáveis
PRIVATE wNRel	:=	"GTMNRE02"
PRIVATE	cDesc1	:=	"Relatório de Custos do Bem, Sintético ou Analítico."
PRIVATE	cDesc2	:=	" Através dos Parâmetros é possível Selecionar Bens, Famílias, Modelos"
PRIVATE	cDesc3	:=	" bem como definir se o Relatório deve ser Sintético(resumido) ou Analítico(detalhado)"
PRIVATE	cDesc4	:=	" e ainda definir o tipo de Custo para apresentação dos valores (Médio, Standard ou Valor da NF de Compra"
PRIVATE aReturn	:=	{ "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }	
PRIVATE TAMANHO	:=	"M"
PRIVATE cTitulo	:=	"Relatório de Custos do Bem"
PRIVATE aCampos	:=	{}		//	Array que contém a estrutura dos campos para o arquivo temporário TRB
PRIVATE cPERG 	:=	"GTMNRE02"
PRIVATE cString :=	"TRB"
PRIVATE NOMEPROG:=	"GTMNRE02"
PRIVATE nTIPO	:=	0
PRIVATE m_Pag	:=	0
PRIVATE nLASTKEY:=	0
PRIVATE Li		:=	80
PRIVATE LIMITE	:=	132
PRIVATE CABEC1,CABEC2

PRIVATE cCodBem	 :=	" "
PRIVATE cIndTRB  := " "
PRIVATE cSindTr  := " "
PRIVATE cSindTra := " "
PRIVATE cIndTRB1 := " "
PRIVATE cSindTr1 := " "
PRIVATE cIndTRB2 := " "
PRIVATE cSindTr2 := " "
PRIVATE cIndTRB3 := " "
PRIVATE cSindTr3 := " "
PRIVATE cNomTrb  := " "
PRIVATE cNomTrb1 := " "
PRIVATE cNomTrb2 := " "
PRIVATE cNomTrb3 := " "
PRIVATE nTotLin	 :=	0
PRIVATE cNOrdemP :=	"" 		// Armazena o Número da Ordem de Serviço de Movimentação de Pneus

PRIVATE aCstMnt	:=	{}
PRIVATE aCstPne	:=	{}
PRIVATE aCstAba	:=	{}
PRIVATE aCstBem	:=	{}

PRIVATE nTotGer		:=	0		// Valor total Geral
PRIVATE nTotGMn		:=	0		// Valor total de Custos com Manutençõs 
PRIVATE nTotGPn		:=	0		// Valor total de Custos com Movimentações de Pneus
PRIVATE nTotGAb		:=	0		// Valor total de Custos com Abastecimentos
PRIVATE nTotFam		:=	0		// Valor total para a FAmília
PRIVATE nTotMod		:=	0		// valor total para o Modelo
PRIVATE nTotBem		:=	0		// Valor total para o Bem
PRIVATE nTotMan		:=	0		// Valor Total com Manutenções do Bem
PRIVATE nTotPne		:=	0		// Valor Total com Movimentações de Pneus do Bem
PRIVATE nTotAba		:=	0		// Valor Total com Abastecimentos do Bem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                        					    ³                  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                   						     ³
//³ mv_par01     // De Filial                                   					 ³
//³ mv_par02     // Até Filial                                  					 ³
//³ mv_par03     // De Data (Data de aplicação dos itens)       					 ³
//³ mv_par04     // Até Data (Data de aplicação dos itens)      					 ³
//³ mv_par05     // De Bem                                     						 ³
//³ mv_par06     // Até Bem                                    						 ³
//³ mv_par07     // Da Família //Alterado para "Da Operação" em 06/02/2012			 ³ 
//³ mv_par08     // Até a Família //Alterado para "Até Operação" em 06/02/2012		 ³ 
//³ mv_par09     // Do Modelo 														 ³ 
//³ mv_par10     // Até o Modelo													 ³ 
//³ mv_par11     // Tipo de Custo (Médio,Standard,Vlr Compra)   					 ³ 
//³ mv_par12     // Tipo de Relatório (Sintético ou Analítico)  					 ³ 
//³ mv_par13     // Agrupa/Totaliza por? (Família/Modelo/Bem ou Modelo/Famíli/Bem)   ³ 
//³ mv_par14     // Imprime Registro com Valor Zero?   								 ³ 
//³ mv_par15     // Do Centro de Custos                        						 ³
//³ mv_par16     // Até o Centro de Custos                    						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg()

Pergunte(cPERG,.F.)


aCampos :=	{}
// Define os Campos para a Tabela que armazena os Bens que tiveram O.S. de Manutenção, O.S. de Movimentação de Pneus ou Abastecimentos
/*1 */AADD(aCampos,{ "TRB_FILIAL", "C",TamSX3('T9_FILIAL' )[1], 0 })
/*2 */AADD(aCampos,{ "TRB_CODBEM", "C",TamSX3('T9_CODBEM' )[1], 0 })
/*3 */AADD(aCampos,{ "TRB_CODFAM", "C",TamSX3('T9_CODFAMI')[1], 0 })
/*4 */AADD(aCampos,{ "TRB_CODMOD", "C",TamSX3('T9_TIPMOD' )[1], 0 })

// Cria área de trabalho para Tabela de Bens que tiveram O.S. de Manutenção, O.S. de Movimentação de Pneus ou Abastecimentos
cNomTrb		:=	CriaTrab(aCampos,.T.)

dbUseArea(.T.,"DBFCDX",cNomTRB,"TRB",NIL, .F.)
// ***************************************************************************************************************
// ***************************************************************************************************************
// Janela de configurações da impressão


wnRel := SetPrint(cString,cTitulo,cPerg,cDesc1,cDesc2,cDesc3,cDesc4,.F.,,.F.,TAMANHO,,.T.,,,,.T.)

If nLastKey == 27
	Set Filter To
	dbCloseArea("TRB")
	fErase("TRB" + OrdBagExt() )
	msErase("TRB")
	Return
EndIf


// Validação de datas
if Year(mv_par04) - Year(mv_par03) > 1 // Ex.: 12/2003 e mar/2004
	MsgAlert( "Intervalo de datas invalido. Você precisa escolher no máximo o periodo de um ano.")
	dbSelectArea("TRB")
	dbCloseArea()
	fErase("TRB" + OrdBagExt() )
	MsErase("TRB")
	return
endif

if Month(mv_par04) - Month(mv_par03) > 12 // Então nao é possivel imprimir
	MsgAlert( "Intervalo de datas invalido. Você precisa escolher no máximo o periodo de um ano.")
	dbSelectArea("TRB")
	dbCloseArea()
	fErase("TRB" + OrdBagExt() )
	MsErase("TRB")
	return
endif


// ***************************************************************************************************************
// ***************************************************************************************************************
// Definição dos padrões de impressão (conforme tipo de relatório selecionado pelo usuário (sintético ou analítico)

// Defino o Objeto para impressão do Relatório
oPrint := TMSPrinter():New("Relatório de Custos do Bem")
oPrint:SetCurrentPrinterInUse()

	// Define o tamanho do Papel que será adotado pela impressora
	#define DMPAPER_A4 9									// A4 210 x 297 mm


	// Define Fonte
	oFont1 := TFont():New('Microsoft Sans Serif',,-10,,.F.)
	oPrint:SetFont(oFont1)
	oFont2 := TFont():New('Microsoft Sans Serif',,-10,,.T.)
	oFont3 := TFont():New('Microsoft Sans Serif',,-9,,.F.)
	oFont4 := TFont():New('Times New Roman',,-10,,.F.)
	oFont5 := TFont():New('Tahoma',,-18,,.T.)
	
	// Define padrão de Formato de Pagina
	
	If MV_PAR12 == 1											// Se Relatório Sintético
		nPageHeight	:=	297
		nPageWidth	:=	210
		//	Define a Orientação do Relatório		(Retrato)
		oPrint:SetPortrait()
		oPrint:GetOrientation()
		nHorzRes	:=	2338	//oPrint:nHorzRes()			//	Resolução Horizontal da Impressora
		nVertRes	:=	3407	//oPrint:nVertRes()			//	Resolução Vertical da Impressora
		nTotLin		:=	nVertRes
		TAMANHO	:=	"M"
		cType	:=	"132P"
		aReturn	:=	{ "Zebrado", 1,"Administracao", 1, 1,"Relatório de Custos do Bem",,1 }
	Else		
		nPageHeight	:=	210
		nPageWidth	:=	297
		//	Define a Orientação do Relatório		(Paisagem)
		oPrint:SetLandscape()									// Se Relatório Analítico
		oPrint:GetOrientation()
		nHorzRes	:=	3389	//oPrint:nHorzRes()			//	Resolução Horizontal da Impressora
		nVertRes	:=	2380	//oPrint:nVertRes()			//	Resolução Vertical da Impressora
		nTotLin		:=	nVertRes
		TAMANHO	:=	"G"
		cType	:=	"220"
		aReturn	:=	{ "Zebrado", 1,"Administracao", 2, 1,"Relatório de Custos do Bem",,1 }
	Endif

InitPrint(,"STMNR01",cType)

SetDefault(aReturn,"TRB")

if !oPrint:Setup() .or. !oPrint:isPrinterActive()
	return
endif


// ***************************************************************************************************************
// ***************************************************************************************************************
// Chamada para preparação dos Dados

Processa({|lEND| U_STMNR01a()},"Aguarde, Selecionando Registros...")


// ***************************************************************************************************************
// ***************************************************************************************************************
// Chamada para Impressão

//Processa Montagem do Relatório Gráfico

//Processa({|lEND| U_STMNR01b()},"Aguarde, Gerando Relatório...")
RptStatus(	{	|LEnd| U_STMNR01b(@LEnd,cString,cTitulo,wNRel,TAMANHO)	},	cTitulo)



// Fecha os Arquivos temporários

If ( Select ( "cNomTrb" ) <> 0 )
	dbSelectArea ( "cNomTrb" )
	dbCloseArea ()
Endif
dbSelectArea("TRB")
dbCloseArea()
fErase("TRB" + OrdBagExt() )
MsErase("TRB")

If ( Select ( "cNomTrb1" ) <> 0 )
	dbSelectArea ( "cNomTrb1" )
	dbCloseArea ()
Endif
dbSelectArea("TRB1")
dbCloseArea()
fErase("TRB1" + OrdBagExt() )
MsErase("TRB1")


If ( Select ( "cNomTrb2" ) <> 0 )
	dbSelectArea ( "cNomTrb2" )
	dbCloseArea ()
Endif
dbSelectArea("TRB2")
dbCloseArea()
fErase("TRB2" + OrdBagExt() )
MsErase("TRB2")


If ( Select ( "cNomTrb3" ) <> 0 )
	dbSelectArea ( "cNomTrb3" )
	dbCloseArea ()
Endif
dbSelectArea("TRB3")
dbCloseArea()
fErase("TRB3" + OrdBagExt() )
MsErase("TRB3")



Return()


// ***************************************************************************************************************
// ***************************************************************************************************************
// *******************************  Processa o Relatório - Praparação dos Dados  *********************************
// ***************************************************************************************************************
// ***************************************************************************************************************
User Function STMNR01a

// Declaração de Variáveis
PRIVATE aCampos1	:=	{}		//	Array que contém a estrutura dos campos para o arquivo temporário TRB1
PRIVATE aCampos2	:=	{}		//	Array que contém a estrutura dos campos para o arquivo temporário TRB2
PRIVATE aCampos3	:=	{}		//	Array que contém a estrutura dos campos para o arquivo temporário TRB3


PRIVATE nReg	:=	0

aCampos1 :=	{}
// Define os Campos para a Tabela que armazena os Dados das Ordens de Serviço de Manutenção do Bem
/*1 */AADD(aCampos1,{ "TRB1_TJFIL", "C",TamSX3('T9_FILIAL' )[1], 0 })
/*2 */AADD(aCampos1,{ "TRB1_TJBEM", "C",TamSX3('T9_CODBEM' )[1], 0 })
/*3 */AADD(aCampos1,{ "TRB1_ORDEM", "C",TamSX3('TJ_ORDEM ' )[1], 0 })
/*4 */AADD(aCampos1,{ "TRB1_CODSR", "C",TamSX3('TJ_SERVICO')[1], 0 })
/*5 */AADD(aCampos1,{ "TRB1_SEQSR", "C",TamSX3('TJ_SEQRELA')[1], 0 })
/*6 */AADD(aCampos1,{ "TRB1_DTORD", "D",TamSX3('TJ_DTMRFIM')[1], 0 })
// Dados dos Insumos das Ordens de Serviço do Bem
/*7 */AADD(aCampos1,{ "TRB1_TLFIL" , "C",TamSX3('T9_FILIAL')[1], 0 })
/*8 */AADD(aCampos1,{ "TRB1_TLORD" , "C",TamSX3('TJ_ORDEM ')[1], 0 })
/*9 */AADD(aCampos1,{ "TRB1_TAREF", "C",TamSX3('TL_TAREFA' )[1], 0 })
/*10*/AADD(aCampos1,{ "TRB1_SEQIN", "C",TamSX3('TL_SEQRELA')[1], 0 })
/*11*/AADD(aCampos1,{ "TRB1_TIPRE", "C",TamSX3('TL_TIPOREG')[1], 0 })
/*12*/AADD(aCampos1,{ "TRB1_CODIN", "C",TamSX3('TL_CODIGO' )[1], 0 })
/*13*/AADD(aCampos1,{ "TRB1_QTDIN", "N",TamSX3('TL_QUANTID')[1], 3 })
/*14*/AADD(aCampos1,{ "TRB1_VLRCM", "N",TamSX3('TL_CUSTO'  )[1], 2 })
/*15*/AADD(aCampos1,{ "TRB1_VLRST", "N",TamSX3('TL_VLSTD'  )[1], 2 })
/*16*/AADD(aCampos1,{ "TRB1_VLRCO", "N",TamSX3('TL_VLCOM'  )[1], 2 })
/*17*/AADD(aCampos1,{ "TRB1_NOTFI", "C",TamSX3('TL_NOTFIS' )[1], 0 })
/*18*/AADD(aCampos1,{ "TRB1_SERNF", "C",TamSX3('TL_SERIE'  )[1], 0 })
/*19*/AADD(aCampos1,{ "TRB1_NUMSQ", "C",TamSX3('TL_NUMSEQ' )[1], 0 })

aCampos2 :=	{}
// Define os Campos para a Tabela que armazena os Dados das Ordens de Serviço de Movimentação de Pneus do Bem
/*1 */AADD(aCampos2,{ "TRB2_TJFIL", "C",TamSX3('T9_FILIAL' )[1], 0 })
/*2 */AADD(aCampos2,{ "TRB2_TJBEM", "C",TamSX3('T9_CODBEM' )[1], 0 })
/*3 */AADD(aCampos2,{ "TRB2_ORDEM", "C",TamSX3('TJ_ORDEM ' )[1], 0 })
/*4 */AADD(aCampos2,{ "TRB2_CODSR", "C",TamSX3('TJ_SERVICO')[1], 0 })
/*5 */AADD(aCampos2,{ "TRB2_SEQSR", "C",TamSX3('TJ_SEQRELA')[1], 0 })
/*6 */AADD(aCampos2,{ "TRB2_DTORD", "D",TamSX3('TJ_DTMRFIM')[1], 0 })
// Dados dos Insumos das Ordens de Serviço do Bem
/*7 */AADD(aCampos2,{ "TRB2_TLFIL", "C",TamSX3('T9_FILIAL' )[1], 0 })
/*8 */AADD(aCampos2,{ "TRB2_TLORD", "C",TamSX3('TJ_ORDEM ' )[1], 0 })
/*9 */AADD(aCampos2,{ "TRB2_TAREF", "C",TamSX3('TL_TAREFA' )[1], 0 })
/*10*/AADD(aCampos2,{ "TRB2_SEQIN", "C",TamSX3('TL_SEQRELA')[1], 0 })
/*11*/AADD(aCampos2,{ "TRB2_TIPRE", "C",TamSX3('TL_TIPOREG')[1], 0 })
/*12*/AADD(aCampos2,{ "TRB2_CODIN", "C",TamSX3('TL_CODIGO' )[1], 0 })
/*13*/AADD(aCampos2,{ "TRB2_QTDIN", "N",TamSX3('TL_QUANTID')[1], 3 })
/*14*/AADD(aCampos2,{ "TRB2_VLRCM", "N",TamSX3('TL_CUSTO'  )[1], 2 })
/*15*/AADD(aCampos2,{ "TRB2_VLRST", "N",TamSX3('TL_VLSTD'  )[1], 2 })
/*16*/AADD(aCampos2,{ "TRB2_VLRCO", "N",TamSX3('TL_VLCOM'  )[1], 2 })
/*17*/AADD(aCampos2,{ "TRB2_NOTFI", "C",TamSX3('TL_NOTFIS' )[1], 0 })
/*18*/AADD(aCampos2,{ "TRB2_SERNF", "C",TamSX3('TL_SERIE'  )[1], 0 })
/*19*/AADD(aCampos2,{ "TRB2_NUMSQ", "C",TamSX3('TL_NUMSEQ' )[1], 0 })

aCampos3 :=	{}
// Define os Campos para a Tabela que armazena os Dados dos Abastecimentos do Bem
/*1 */AADD(aCampos3,{ "TRB3_TQNFI", "C",TamSX3('TQN_FILIAL')[1], 0 })
/*2 */AADD(aCampos3,{ "TRB3_TQNBM", "C",TamSX3('TQN_FROTA' )[1], 0 })
/*3 */AADD(aCampos3,{ "TRB3_NMABA", "C",TamSX3('TQN_NABAST')[1], 0 })
/*4 */AADD(aCampos3,{ "TRB3_DTABA", "D",TamSX3('TQN_DTABAS')[1], 0 })
/*5 */AADD(aCampos3,{ "TRB3_POSTO", "C",TamSX3('TQN_POSTO' )[1], 0 })
/*6 */AADD(aCampos3,{ "TRB3_LOJA" , "C",TamSX3('TQN_LOJA'  )[1], 0 })
/*7 */AADD(aCampos3,{ "TRB3_CDCMB", "C",TamSX3('TQM_CODCOM')[1], 0 })
/*8 */AADD(aCampos3,{ "TRB3_QTDAB", "N",TamSX3('TQN_QUANT' )[1], 3 })
/*9 */AADD(aCampos3,{ "TRB3_VALUN", "N",TamSX3('TQN_VALUNI')[1], 3 })
/*10*/AADD(aCampos3,{ "TRB3_VALTT", "N",TamSX3('TQN_VALTOT')[1], 2 })
/*11*/AADD(aCampos3,{ "TRB3_VALST", "N",TamSX3('TQN_VALTOT')[1], 2 })
/*12*/AADD(aCampos3,{ "TRB3_VALCM", "N",TamSX3('TQN_VALTOT')[1], 2 })
/*13*/AADD(aCampos3,{ "TRB3_ODOM ", "N",TamSX3('TQN_HODOM' )[1], 2 })
/*14*/AADD(aCampos3,{ "TRB3_MOTO ", "C",TamSX3('TQN_CODMOT')[1], 2 })
/*15*/AADD(aCampos3,{ "TRB3_TANQ ", "C",TamSX3('TQN_TANQUE')[1], 0 })
/*16*/AADD(aCampos3,{ "TRB3_BOMBA", "C",TamSX3('TQN_BOMBA' )[1], 0 })                                                                   


// Cria área de trabalho para Tabela de Manutenções do Bem
cNomTrb1	:=	CriaTrab(aCampos1,.T.)
// Cria área de trabalho para Tabela de Substituições de Pneus do Bem
cNomTrb2	:=	CriaTrab(aCampos2,.T.)
// Cria área de trabalho para Tabela de Abastecimentos do Bem
cNomTrb3	:=	CriaTrab(aCampos3,.T.)



// Define Ordenação dos índices dos Arquivos Temporários, conforme tipo de agrupamento definido no parâmetro MV_PAR13
Do Case
	Case MV_PAR13 == 1
		cIndTRB  := "TRB_FILIAL+TRB_CODBEM+TRB_CODFAM+TRB_CODMOD"
		cSindTr  := "TR1->T9_FILIAL + TR1->T9_CODBEM + TR1->T9_CODFAMI + TR1->T9_TIPMOD"
		cSindTra := "T9_FILIAL+T9_CODBEM+T9_CODFAMI+T9_TIPMOD"
		cIndTRB1 := "TRB1_TJFIL+TRB1_TJBEM+DTOS(TRB1_DTORD)+TRB1_ORDEM+TRB1_SEQSR+TRB1_TAREF+TRB1_TIPRE+TRB1_CODIN"
		cSindTr1 := "TJ_FILIAL,TJ_CODBEM,TJ_DTMRFIM,TJ_ORDEM,TJ_SEQRELA,TL_SEQRELA,TL_TAREFA,TL_TIPOREG,TL_CODIGO"
		cIndTRB2 := "TRB2_TJFIL+TRB2_TJBEM+DTOS(TRB2_DTORD)+TRB2_ORDEM+TRB2_SEQSR+TRB2_TAREF+TRB2_TIPRE+TRB2_CODIN"
		cSindTr2 := "TJ_FILIAL+TJ_CODBEM+TJ_DTMRFIM+TJ_ORDEM+TJ_SEQRELA+TL_SEQRELA+TL_TAREFA+TL_TIPOREG+TL_CODIGO"
		cIndTRB3 := "TRB3_TQNFI+TRB3_TQNBM+TRB3_NMABA+DTOS(TRB3_DTABA)+TRB3_POSTO+TRB3_LOJA"
		cSindTr3 := "TQN_FILIAL+TQN_FROTA+TQN_NABAST+TQN_DTABAS+TQN_POSTO+TQN_LOJA"
	Case MV_PAR13 == 2
		cIndTRB  := "TRB_FILIAL+TRB_CODFAM+TRB_CODMOD+TRB_CODBEM"
		cSindTr  := "TR1->T9_FILIAL + TR1->T9_CODFAMI + TR1->T9_TIPMOD + TR1->T9_CODBEM "
		cSindTra := "T9_FILIAL+T9_CODFAMI+T9_TIPMOD+T9_CODBEM"
		cIndTRB1 := "TRB1_TJFIL+TRB1_TJBEM+DTOS(TRB1_DTORD)+TRB1_ORDEM+TRB1_SEQSR+TRB1_TAREF+TRB1_TIPRE+TRB1_CODIN"
		cSindTr1 := "TJ_FILIAL,TJ_CODBEM,TJ_DTMRFIM,TJ_ORDEM,TJ_SEQRELA,TL_TAREFA,TL_TIPOREG,TL_CODIGO"
		cIndTRB2 := "TRB2_TJFIL+TRB2_TJBEM+DTOS(TRB2_DTORD)+TRB2_ORDEM+TRB2_SEQSR+TRB2_TAREF+TRB2_TIPRE+TRB2_CODIN"
		cSindTr2 := "TJ_FILIAL+TJ_CODBEM+TJ_DTMRFIM+TJ_ORDEM+TJ_SEQRELA+TL_TAREFA+TL_TIPOREG+TL_CODIGO"
		cIndTRB3 := "TRB3_TQNFI+TRB3_TQNBM+TRB3_NMABA+DTOS(TRB3_DTABA)+TRB3_POSTO+TRB3_LOJA"
		cSindTr3 := "TQN_FILIAL+TQN_FROTA+TQN_NABAST+TQN_DTABAS+TQN_POSTO+TQN_LOJA"
		
	Case MV_PAR13 == 3
		cIndTRB  := "TRB_FILIAL+TRB_CODMOD+TRB_CODFAM+TRB_CODBEM"
		cSindTr  := "TR1->T9_FILIAL  + TR1->T9_TIPMOD + TR1->T9_CODFAMI + TR1->T9_CODBEM"
		cSindTra := "T9_FILIAL+T9_TIPMOD+T9_CODFAMI+T9_CODBEM"
		cIndTRB1 := "TRB1_TJFIL+TRB1_TJBEM+DTOS(TRB1_DTORD)+TRB1_ORDEM+TRB1_SEQSR+TRB1_TAREF+TRB1_TIPRE+TRB1_CODIN"
		cSindTr1 := "TJ_FILIAL,TJ_CODBEM,TJ_DTMRFIM,TJ_ORDEM,TJ_SEQRELA,TL_TAREFA,TL_TIPOREG,TL_CODIGO"
		cIndTRB2 := "TRB2_TJFIL+TRB2_TJBEM+DTOS(TRB2_DTORD)+TRB2_ORDEM+TRB2_SEQSR+TRB2_TAREF+TRB2_TIPRE+TRB2_CODIN"
		cSindTr2 := "TJ_FILIAL+TJ_CODBEM+TJ_DTMRFIM+TJ_ORDEM+TJ_SEQRELA+TL_TAREFA+TL_TIPOREG+TL_CODIGO"
		cIndTRB3 := "TRB3_TQNFI+TRB3_TQNBM+TRB3_NMABA+DTOS(TRB3_DTABA)+TRB3_POSTO+TRB3_LOJA"
		cSindTr3 := "TQN_FILIAL+TQN_FROTA+TQN_NABAST+TQN_DTABAS+TQN_POSTO+TQN_LOJA"
EndCase


// ***************************************************************************************************************
// ***************************************************************************************************************
// Levantamento dos dados para o Relatório



//ProcRegua(09)
//SetRegua(LastRec("ST9"))

	//IncProc()
	//IncRegua()

// *************************************************************************************************************************************
// Query para selecionar os Bens que tiveram Manutenção ou Troca de Pneus nas condições do filtro definido no relatório
cQuerya := " SELECT T9_FILIAL,T9_CODBEM,T9_CODFAMI,T9_TIPMOD,COUNT(T9_CODBEM) AS QTD_BEM "
cQuerya += " FROM "+RetSqlName("ST9")+","+RetSqlName("STJ")+","+RetSqlName("STL")  "
cQuerya += " WHERE T9_FILIAL	>= '"+mv_par01+"' AND T9_FILIAL	<= '"+mv_par02+"' AND T9_CODBEM >= '"+mv_par05+"' AND T9_CODBEM <= '"+mv_par06+"' "
cQuerya	+= " AND TJ_CODBEM = T9_CODBEM AND TJ_SITUACA = 'L' AND TJ_TERMINO = 'S' AND TL_ORDEM = TJ_ORDEM AND TL_SEQRELA > '0' AND "
cQuerya += " TJ_DTMRFIM >= '"+DtoS(mv_par03)+"' AND TJ_DTMRFIM <= '"+dToS(mv_par04)+"' AND	"
cQuerya += " T9_ZZOPERA >= '"+mv_par07+"' AND T9_ZZOPERA <= '"+mv_par08+"' AND	"
cQuerya += " T9_CCUSTO >= '"+mv_par15+"' AND T9_CCUSTO <= '"+mv_par16+"' AND	"
cQuerya +=  RetSqlName("ST9")+".D_E_L_E_T_ <> '*' AND "+RetSqlName("STJ")+".D_E_L_E_T_ <> '*' AND "+RetSqlName("STL")+".D_E_L_E_T_ <> '*' "
cQuerya += " GROUP BY T9_FILIAL,T9_CODBEM,T9_CODFAMI,T9_TIPMOD "
cQuerya += " HAVING COUNT(T9_CODBEM) > 0 "
cQuerya += " ORDER BY " +cSindTra

// *************************************************************************************************************************************
// Query para selecionar os Bens que tiveram abastecimentos nas condições do filtro definido no relatório
cQueryb := "SELECT T9_FILIAL,T9_CODBEM,T9_CODFAMI,T9_TIPMOD,COUNT(T9_CODBEM) AS QTD_BEM	"
cQueryb += "FROM "+RetSqlName("ST9")+","+RetSqlName("TQN")+" "
cQueryb += "WHERE T9_FILIAL	>= '"+mv_par01+"' AND T9_FILIAL <= '"+mv_par02+"' AND T9_CODBEM >= '"+mv_par05+"' AND T9_CODBEM <= '"+mv_par06+"' AND "
cQueryb += "TQN_FROTA = T9_CODBEM AND TQN_DTABAS >= '"+DtoS(mv_par03)+"' AND TQN_DTABAS <= '"+DtoS(mv_par04)+"' AND "
cQueryb += " T9_ZZOPERA >= '"+mv_par07+"' AND T9_ZZOPERA <= '"+mv_par08+"' AND	"
cQueryb += " T9_CCUSTO >= '"+mv_par15+"' AND T9_CCUSTO <= '"+mv_par16+"' AND	"
cQueryb += RetSqlName("ST9")+".D_E_L_E_T_ <> '*' AND "+RetSqlName("TQN")+".D_E_L_E_T_	<>	'*' "
cQueryb += "GROUP BY T9_FILIAL,T9_CODBEM,T9_CODFAMI,T9_TIPMOD "
cQueryb += "HAVING COUNT(T9_CODBEM) > 0 "
cQueryb += "ORDER BY " +cSindTra

// *************************************************************************************************************************************
// Query para selecionar as Manutenções do Bem

cQuery1 := "SELECT COUNT(TJ_ORDEM) AS QTD_OS,COUNT(TL_SEQRELA) AS QTD_ITM,"
cQuery1 += "TJ_FILIAL AS TRB1_TJFIL ,TJ_CODBEM AS TRB1_TJBEM,TJ_ORDEM AS TRB1_ORDEM,TJ_SERVICO AS TRB1_CODSR,TJ_SEQRELA AS TRB1_SEQSR,"
cQuery1 += "TJ_DTMRFIM AS TRB1_DTORD,TL_FILIAL AS TRB1_TLFIL,TL_ORDEM AS TRB1_TLORD,TL_TAREFA AS TRB1_TAREF,TL_SEQRELA AS TRB1_SEQIN,"
cQuery1 += "TL_TIPOREG AS TRB1_TIPRE,TL_CODIGO AS TRB1_CODIN,TL_QUANTID AS TRB1_QTDIN,TL_CUSTO AS TRB1_VLRCM,TL_VLSTD AS TRB1_VLRST,"
cQuery1 += "TL_VLCOM AS TRB1_VLRCO,TL_NOTFIS AS TRB1_NOTFI,TL_SERIE AS TRB1_SERNF,TL_NUMSEQ AS TRB1_NUMSQ "
cQuery1 += "FROM "+RetSqlName("ST9")+","+RetSqlName("STJ")+","+RetSqlName("STL")+" "
cQuery1 += "WHERE TJ_FILIAL >= '"+mv_par01+"' AND TJ_FILIAL <= '"+mv_par02+"' AND TJ_CODBEM >= '"+mv_par05+"' AND TJ_CODBEM <= '"+mv_par06+"' AND "
cQuery1 += " T9_ZZOPERA >= '"+mv_par07+"' AND T9_ZZOPERA <= '"+mv_par08+"' AND TJ_CODBEM =	T9_CODBEM AND "
cQuery1 += "TL_ORDEM = TJ_ORDEM AND TL_SEQRELA > '0' AND TJ_DTMRFIM >= '"+DtoS(mv_par03)+"' AND TJ_DTMRFIM <= '"+dToS(mv_par04)+"' AND "
cQuery1 += "TL_FILIAL = TJ_FILIAL AND "
cQuery1 += "TJ_SITUACA = 'L' AND TJ_TERMINO = 'S' AND TJ_SERVICO <> '"+GETMV("MV_NGSERPN")+"' AND TJ_SERVICO <> '"+GETMV("MV_NGRODIZ")+"' AND "
cQuery1 += " TJ_CCUSTO >= '"+mv_par15+"' AND TJ_CCUSTO <= '"+mv_par16+"' AND	"
cQuery1 += RetSqlName("STJ")+".D_E_L_E_T_ <> '*' AND "+RetSqlName("STL")+".D_E_L_E_T_ <> '*' "
cQuery1 += "GROUP BY TJ_FILIAL,TJ_CODBEM,TJ_ORDEM,TJ_SERVICO,TJ_SEQRELA,TJ_DTMRFIM,TL_FILIAL,TL_ORDEM,TL_TAREFA,TL_SEQRELA,"
cQuery1 += "TL_TIPOREG,TL_CODIGO,TL_QUANTID,TL_CUSTO,TL_VLSTD,TL_VLCOM,TL_NOTFIS,TL_SERIE,TL_NUMSEQ "
cQuery1 += "ORDER BY "+cSIndTr1

// *************************************************************************************************************************************
// Query para selecionar as Substituições dos Pneus do Bem

cQuery2 := "SELECT TJ_FILIAL,TJ_CODBEM,TJ_ORDEM,TJ_SERVICO,TJ_SEQRELA,TJ_DTMRFIM,TL_FILIAL,TL_ORDEM,TL_TAREFA,TL_SEQRELA,TL_TIPOREG,TL_CODIGO,"
cQuery2 += "TL_QUANTID,TL_CUSTO,TL_VLSTD,TL_VLCOM,TL_NOTFIS,TL_SERIE,TL_NUMSEQ "
cQuery2 += "FROM "+RetSqlName("ST9")+","+RetSqlName("STJ")+","+RetSqlName("STL")+" "
cQuery2 += "WHERE TJ_FILIAL >= '"+mv_par01+"' AND TJ_FILIAL <= '"+mv_par02+"' AND TJ_CODBEM >= '"+mv_par05+"' AND TJ_CODBEM <= '"+mv_par06+"' AND "
cQuery2 += "TL_ORDEM = TJ_ORDEM AND TL_SEQRELA > '0' AND TJ_DTMRFIM >= '"+DtoS(mv_par03)+"' AND TJ_DTMRFIM <= '"+dToS(mv_par04)+"' AND "
cQuery2 += "TL_FILIAL = TJ_FILIAL AND "
cQuery2 += "TJ_SITUACA = 'L' AND	TJ_TERMINO = 'S' AND TJ_SERVICO = '"+GETMV("MV_NGSERPN")+"' AND "
cQuery2 += " T9_ZZOPERA >= '"+mv_par07+"' AND T9_ZZOPERA <= '"+mv_par08+"' AND TJ_CODBEM = T9_CODBEM AND	"
cQuery2 += " TJ_CCUSTO >= '"+mv_par15+"' AND TJ_CCUSTO <= '"+mv_par16+"' AND	"
cQuery2 += RetSqlName("STJ")+".D_E_L_E_T_ <> '*' AND "
cQuery2 += RetSqlName("STL")+".D_E_L_E_T_ <> '*' "
cQuery2 += "ORDER BY "+cSIndTr2

// *************************************************************************************************************************************
// Query para selecionar os Rodízios dos Pneus do Bem

cQuery4 := "SELECT TJ_FILIAL,TJ_CODBEM,TJ_ORDEM,TJ_SERVICO,TJ_SEQRELA,TJ_DTMRFIM,TL_FILIAL,TL_ORDEM,TL_TAREFA,TL_SEQRELA,TL_TIPOREG,TL_CODIGO,"
cQuery4 += "TL_QUANTID,TL_CUSTO,TL_VLSTD,TL_VLCOM,TL_NOTFIS,TL_SERIE,TL_NUMSEQ "
cQuery4 += "FROM "+RetSqlName("ST9")+","+RetSqlName("STJ")+","+RetSqlName("STL")+" "
cQuery4 += "WHERE TJ_FILIAL >= '"+mv_par01+"' AND TJ_FILIAL <= '"+mv_par02+"' AND TJ_CODBEM >= '"+mv_par05+"' AND TJ_CODBEM <= '"+mv_par06+"' AND "
cQuery4 += "TL_ORDEM = TJ_ORDEM AND TL_SEQRELA > '0' AND TJ_DTMRFIM >= '"+DtoS(mv_par03)+"' AND TJ_DTMRFIM <= '"+dToS(mv_par04)+"' AND "
cQuery4 += "TL_FILIAL = TJ_FILIAL AND "
cQuery4 += "TJ_SITUACA = 'L' AND	TJ_TERMINO = 'S' AND TJ_SERVICO = '"+GETMV("MV_NGRODIZ")+"' AND "
cQuery4 += " T9_ZZOPERA >= '"+mv_par07+"' AND T9_ZZOPERA <= '"+mv_par08+"' AND TJ_CODBEM = T9_CODBEM AND	"
cQuery4 += " TJ_CCUSTO >= '"+mv_par15+"' AND TJ_CCUSTO <= '"+mv_par16+"' AND	"
cQuery4 += RetSqlName("STJ")+".D_E_L_E_T_ <> '*' AND "
cQuery4 += RetSqlName("STL")+".D_E_L_E_T_ <> '*' "
cQuery4 += "ORDER BY "+cSIndTr2

// *************************************************************************************************************************************
// Query para Selecionar os Abastecimentos do Bem
cQuery3 := "SELECT TQN_FILIAL AS TRB3_TQNFI,TQN_FROTA AS TRB3_TQNBM,TQN_NABAST AS TRB3_NMABA,TQN_DTABAS AS TRB3_DTABA,TQN_POSTO AS TRB3_POSTO,"
cQuery3 += "TQN_LOJA AS TRB3_LOJA,TQN_CODCOM AS TRB3_CDCMB,TQN_QUANT AS TRB3_QTDAB,TQN_VALUNI AS TRB3_VALUN,TQN_VALTOT AS TRB3_VALTT,"
cQuery3 += "TQN_VALSTD AS TRB3_VALST,TQN_VALCOM AS TRB3_VALCM,TQN_HODOM AS TRB3_ODOM,TQN_CODMOT AS TRB3_MOTO,TQN_TANQUE AS TRB3_TANQ,"
cQuery3 += "TQN_BOMBA AS TRB3_BOMBA "
cQuery3 += "FROM "+RetSqlName("TQN")+", "+RetSqlName("ST9")+" "
cQuery3 += "WHERE TQN_FILIAL >= '"+mv_par01+"' AND TQN_FILIAL <= '"+mv_par02+"' AND TQN_FROTA >= '"+mv_par05+"' AND TQN_FROTA <= '"+mv_par06+"' AND "
cQuery3 += " TQN_FROTA =  T9_CODBEM AND	"
cQuery3 += " T9_ZZOPERA >= '"+mv_par07+"' AND T9_ZZOPERA <= '"+mv_par08+"' AND "
cQuery3 += " T9_CCUSTO >= '"+mv_par15+"' AND T9_CCUSTO <= '"+mv_par16+"' AND	"
cQuery3 += " TQN_DTABAS >= '"+DtoS(mv_par03)+"' AND TQN_DTABAS <= '"+dToS(mv_par04)+"' AND "+RetSqlName("TQN")+".D_E_L_E_T_ <> '*' "
cQuery3 += "ORDER BY "+cSIndTr3

// *************************************************************************************************************************************
// *************************************************************************************************************************************
// Abre a área de trabalho para a Tabela de Bens que tiveram O.S. de Manutenção ou O.S. de Movt. de Pneus e insere os dados da querya
//TCQUERY cQuery NEW ALIAS "TR1"
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuerya),"TR1",NIL,.F.)
	//IncProc()
	//IncRegua()

dbSelectArea("TRB")
IndRegua("TRB",cNomTRB,cIndTRB,,,"Preparando Registros (Bens que tiveram O.S. de Manutenção ou troca de Pneus)...")
dbClearIndex()
dbSetIndex(cNomTRB+OrdBagExt())
dbSetOrder(1)

dbSelectArea("TR1")
dbGoTop()
While !EOF("TR1")
    If TR1->T9_CODBEM	==	cCodBem
		dbSkip()
		Loop
   	Endif
	cCodBem	:=	TR1->T9_CODBEM
	dbSelectArea("TRB")
	dbSetOrder(1)
	If !dbSeek(cSindTr,.T.)
		If EOF("TRB")
			dbAppend()
		Endif
		REPLACE TRB_FILIAL WITH TR1->T9_FILIAL	,	TRB_CODFAM WITH TR1->T9_CODFAMI	,	TRB_CODMOD WITH TR1->T9_TIPMOD	,	TRB_CODBEM WITH cCodBem
		nReg += 1
	Endif
	dbSelectArea("TR1")
	dbSkip()
Enddo

//IncProc()
//IncRegua()

dbSelectArea("TR1")
dbCloseArea()
FErase("TR1"+OrdBagExt())

// Abre a área de trabalho para a Tabela de Bens que tiveram Abastecimentos e insere os dados da queryb

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQueryb),"TR1",NIL,.F.)

//IncProc()         
//IncRegua()

dbSelectArea("TR1")
dbGoTop()
While !EOF("TR1")
    If TR1->T9_CODBEM	==	cCodBem
		dbSkip()
		Loop
   	Endif
	cCodBem	:=	TR1->T9_CODBEM
	dbSelectArea("TRB")
	dbSetOrder(1)
	If !dbSeek(cSindTr,.T.)
		If EOF("TRB")
			dbAppend()
		Endif
		REPLACE TRB_FILIAL WITH TR1->T9_FILIAL	,	TRB_CODFAM WITH TR1->T9_CODFAMI	,	TRB_CODMOD WITH TR1->T9_TIPMOD	,	TRB_CODBEM WITH cCodBem
		nReg += 1
	Endif
	dbSelectArea("TR1")
	dbSkip()
Enddo

dbSelectArea("TR1")
dbCloseArea()
FErase("TR1"+OrdBagExt())

// Abre a área de trabalho para a Tabela de Manutenções do Bem, e insere os dados da query1
TCQUERY cQuery1 NEW ALIAS "TRB1"
            
//IndRegua("TRB1",cNomTRB1,cIndTRB1,,,"Preparando Registros (Ordens de Serviço de Manutenção dos Bens)...",)
                                                          
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery2),"TR1",NIL,.F.)
     
//IncProc()
//IncRegua()
            
dbUseArea(.T.,"DBFCDX",cNomTRB2,"TRB2",NIL, .F.)

IndRegua("TRB2",cNomTRB2,cIndTRB2,,,"Preparando Registros (Troca ou Rodízio de Pneus)...",)
dbClearIndex()
dbSetIndex(cNomTRB2+OrdBagExt())
dbSetOrder(1)

dbSelectArea("TR1")
dbGoTop()

While !EOF("TR1")

    If TR1->TJ_CODBEM	==	cCodBem .And. TR1->TJ_ORDEM == cNOrdemP	.And. TR1->TL_SEQRELA == cSeqRela
		dbSkip()
		Loop
   	Endif
	cCodBem		:=	TR1->TJ_CODBEM
	cNOrdemP 	:=	TR1->TJ_ORDEM 
	cSeqRela	:=	TR1->TL_SEQRELA
	dbSelectArea("TRB2")
	dbSetOrder(1)
	If !dbSeek(cIndTRB2,.T.)
		If EOF("TRB")
			dbAppend()
		Endif           
		REPLACE TRB2->TRB2_TJFIL  WITH TR1->TJ_FILIAL  , TRB2->TRB2_TJBEM WITH TR1->TJ_CODBEM  , TRB2->TRB2_ORDEM WITH TR1->TJ_ORDEM   ,;
				TRB2->TRB2_CODSR  WITH TR1->TJ_SERVICO , TRB2->TRB2_SEQSR WITH TR1->TJ_SEQRELA ,;
				TRB2->TRB2_DTORD  WITH STOD(TR1->TJ_DTMRFIM) ,;
				TRB2->TRB2_TLFIL  WITH TR1->TL_FILIAL  , TRB2->TRB2_TLORD WITH TR1->TL_ORDEM   , TRB2->TRB2_TAREF WITH TR1->TL_TAREFA  ,;
				TRB2->TRB2_SEQIN  WITH TR1->TL_SEQRELA , TRB2->TRB2_TIPRE WITH TR1->TL_TIPOREG , TRB2->TRB2_CODIN WITH TR1->TL_CODIGO  ,;
				TRB2->TRB2_QTDIN  WITH TR1->TL_QUANTID , TRB2->TRB2_VLRCM WITH TR1->TL_CUSTO   , TRB2->TRB2_VLRST WITH TR1->TL_VLSTD   ,;
				TRB2->TRB2_VLRCO  WITH TR1->TL_VLCOM   , TRB2->TRB2_NOTFI WITH TR1->TL_NOTFIS  , TRB2->TRB2_SERNF WITH TR1->TL_SERIE   ,;
				TRB2->TRB2_NUMSQ  WITH TR1->TL_NUMSEQ
	Endif
	dbSelectArea("TR1")
	dbSkip()
Enddo

//IncProc()
//IncRegua()

dbSelectArea("TR1")
dbCloseArea()
FErase("TR1"+OrdBagExt())
cNOrdemP	:=	""

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery4),"TR1",NIL,.F.)

	//IncProc()
	//IncRegua()

dbSelectArea("TR1")
dbGoTop()
While !EOF("TR1")
    If TR1->TJ_CODBEM	==	cCodBem .And. TR1->TJ_ORDEM == cNOrdemP	.And. TR1->TL_SEQRELA == cSeqRela
		dbSkip()
		Loop
   	Endif
	cCodBem		:=	TR1->TJ_CODBEM
	cNOrdemP 	:=	TR1->TJ_ORDEM 
	cSeqRela	:=	TR1->TL_SEQRELA
	dbSelectArea("TRB2")
	dbSetOrder(1)
	If !dbSeek(cIndTRB2,.T.)
		If EOF("TRB2")
			dbAppend()
		Endif
		REPLACE TRB2->TRB2_TJFIL  WITH TR1->TJ_FILIAL  , TRB2->TRB2_TJBEM WITH TR1->TJ_CODBEM  , TRB2->TRB2_ORDEM WITH TR1->TJ_ORDEM   ,;
				TRB2->TRB2_CODSR  WITH TR1->TJ_SERVICO , TRB2->TRB2_SEQSR WITH TR1->TJ_SEQRELA ,;
				TRB2->TRB2_DTORD  WITH STOD(TR1->TJ_DTMRFIM) ,;
				TRB2->TRB2_TLFIL  WITH TR1->TL_FILIAL  , TRB2->TRB2_TLORD WITH TR1->TL_ORDEM   , TRB2->TRB2_TAREF WITH TR1->TL_TAREFA  ,;
				TRB2->TRB2_SEQIN  WITH TR1->TL_SEQRELA , TRB2->TRB2_TIPRE WITH TR1->TL_TIPOREG , TRB2->TRB2_CODIN WITH TR1->TL_CODIGO  ,;
				TRB2->TRB2_QTDIN  WITH TR1->TL_QUANTID , TRB2->TRB2_VLRCM WITH TR1->TL_CUSTO   , TRB2->TRB2_VLRST WITH TR1->TL_VLSTD   ,;
				TRB2->TRB2_VLRCO  WITH TR1->TL_VLCOM   , TRB2->TRB2_NOTFI WITH TR1->TL_NOTFIS  , TRB2->TRB2_SERNF WITH TR1->TL_SERIE   ,;
				TRB2->TRB2_NUMSQ  WITH TR1->TL_NUMSEQ
	Endif
	dbSelectArea("TR1")
	dbSkip()
Enddo

//IncProc()
//IncRegua()
dbSelectArea("TR1")
dbCloseArea()
FErase("TR1"+OrdBagExt())

cNOrdemP	:=	""

// Abre a área de trabalho para a Tabela de Abastecimentos do Bem, e insere os dados da query3

//dbUseArea(.T.,"local",TCGenQry(,,cQuery3),"TRB3",NIL,.F.)
TCQUERY cQuery3 NEW ALIAS "TRB3"

	//IncProc()
	//IncRegua()

cCodBem	:=	""

Return



// ***************************************************************************************************************
// ***************************************************************************************************************
// ********************************************  Processa o Relatório    *****************************************
// ***************************************************************************************************************
// ***************************************************************************************************************
User Function STMNR01b

// Declaração de VAriáveis

PRIVATE cEmpresa	:=	SM0->M0_CODIGO
PRIVATE cNomeEmp	:=	SM0->M0_NOME
PRIVATE	cXFil		:=	SM0->M0_CODFIL
PRIVATE dData		:=	Date()
PRIVATE cHora		:=	Time()

PRIVATE cNomeBem	:=	""		// Armazena o nome do Bem
PRIVATE cCodBem1	:=	""		// Armazena o código do bem Anterior
PRIVATE cNomBem1	:=	""		// Armazena o nome do Bem
PRIVATE cCodFami	:=	"" 		// Armazena a Família à qual o Bem pertence
PRIVATE cNomeFam	:=	""		// Armazena o nome da Família do Bem
PRIVATE cTipMod		:=	""		// Armazena o Modelo ao qual o Bem pertence
PRIVATE cNomeMod	:=	""		// Armazena o nome do Modelo do Bem
PRIVATE cNOrdemM	:=	"" 		// Armazena o número da Ordem de Serviço de Manutenção
PRIVATE cNAbaste	:=	"" 		// Armazena o Número do Abastecimento
PRIVATE cNomServ	:=	"" 		// Armazena o nome do Serviço
PRIVATE cNomeMan	:=	"" 		// Armazena o Nome da Manutenção
PRIVATE cCodTar		:=	""		// Armazena o Código da Tarefa
PRIVATE cNomeTar	:=	"" 		// Armazena o Nome da Tarefa
PRIVATE cTipoIns	:=	"" 		// Armazena a Descrição do Tipo de Insumo
PRIVATE cNomeFor	:=	"" 		// Armazena o Nome do Fornecedor
PRIVATE cNomeMot	:=	"" 		// Armazena o Nome do Motorista
PRIVATE cDescCom	:=	"" 		// Armazena a Descriçao do Combustível

PRIVATE nTotOSMn	:=	0		// valor total para a O.S. de Manutenção
PRIVATE nTotOSPn	:=	0		// valor total para a O.S. de Movimentação de Pneus
PRIVATE nKmPerTt	:=	0		// Km Percorrido por todos os Bens no Período

PRIVATE nVlItOsM	:=	0		// Valor Unitario do Item da O.S. de Manutenção
PRIVATE nVlTtOsM	:=	0		// Valor Total do Item da O.S. de Manutenção
PRIVATE nVlItOsP	:=	0		// Valor Unitario do Item da O.S. de Movimentação de Pneus
PRIVATE nVlTtOsP	:=	0		// Valor Total do Item da O.S. de Movimentação de Pneus
PRIVATE nVlItAba	:=	0		// Valor Unitário do Abastecimento
PRIVATE nVlTtAba	:=	0		// Valor Total do Abastecimento
                            	
PRIVATE nRegGer		:=	0		// Número do Registro da Família
PRIVATE nRegFam		:=	0		// Número do Registro da Família
PRIVATE nRegFamM	:=	0		// Número do Registro da Família (para Manutenções)
PRIVATE nRegFamP	:=	0		// Número do Registro da Família (Para Pneus)
PRIVATE nRegFamA	:=	0		// Número do Registro da Família (Para Abastecimentos)

PRIVATE nRegMod		:=	0		// Número do Registro do Modelo
PRIVATE nRegModM	:=	0		// Número do Registro do Modelo (para Manutenções)
PRIVATE nRegModP	:=	0		// Número do Registro do Modelo (Para Pneus)
PRIVATE nRegModA	:=	0		// Número do Registro do Modelo (Para Abastecimentos)

PRIVATE nRegBem		:=	0		// Número do Registro de Bem (sequencial)
PRIVATE nRegBemM	:=	0		// Número do Registro de Bem (sequencial) (para Manutenções)
PRIVATE nRegBemP	:=	0		// Número do Registro de Bem (sequencial) (Para Pneus)
PRIVATE nRegBemA	:=	0		// Número do Registro de Bem (sequencial) (Para Abastecimentos)

PRIVATE nNRegAba	:=	0		// Número do Registro de Abastecimento (sequencial)
PRIVATE nNRegPne	:=	0		// Número do Registro de Movimentação de Pneus (sequencial)
PRIVATE nNRegMnt	:=	0		// Número do Registro de Manutenção (sequencial)

PRIVATE nReg		:=	0		// Quantidade de Regstros no arquivo temporário 'TRB'
PRIVATE nLinha		:=	0		// Contém o Número da Linha em Pixels para posicionamento da cabeça de impressão (itens)
PRIVATE m_Pag		:=	0		// Contador de Páginas

PRIVATE lOutrBem	:=	.F.		// Define se Trata-se de Mesmo Bem ou Bem diferente
PRIVATE lOutrOrd	:=	.F.		// Define se Trata-se de Mesma O.S ou O.S diferente
PRIVATE lSCabBem	:=	.F.		// Define se o Cabeçalho do Bem já foi impresso
PRIVATE	lSRodBem	:=	.F.		// Define se o Rodapé do Bem já foi impresso
PRIVATE lSgItmMn	:=	.F.		// Define se Imprime ou pula o Item da O.S. de Manutenção com valor Zero
PRIVATE lSgTtOsM	:=	.F.		// Define se Imprime ou pula a O.S. de Manutenção com valor Zero
PRIVATE lSgTotMn	:=	.F.		// Define se Imprime ou pula a Manutenção do Bem com valor Zero
PRIVATE lSgItmPn	:=	.F.		// Define se Imprime ou pula o Item da O.S. de Movimentação de Pneus com valor Zero
PRIVATE lSgTtOsP	:=	.F.		// Define se Imprime ou pula a O.S. de Movimentação de Pneus com valor Zero
PRIVATE lSgTotPn	:=	.F.		// Define se Imprime ou pula a Movimentações de Pneus do Bem com valor Zero
PRIVATE lSgItAba	:=	.F.		// Define se Imprime ou pula o Abastecimento com valor Zero
PRIVATE lSgTotAb	:=	.F.		// Define se Imprime ou pula o Total de Abastecimentos com valor Zero
PRIVATE lSgTotBm	:=	.F.		// Define se Imprime ou pula o Bem com valor Zero
PRIVATE lSgTotFm	:=	.F.		// Define se Imprime ou pula a Família com valor Zero
PRIVATE lSgTotMd	:=	.F.		// Define se Imprime ou pula o Modelo com valor Zero
PRIVATE lSgTotGr	:=	.F.		// Define se Imprime ou pula o Relatório com Valor Zero
PRIVATE	lPrimReg	:=	.F.		// Define se é o primeiro registro a ser impresso no relatório
PRIVATE	lPrimMnt	:=	.F.		// Define se é a primeira O.S. de manutenção para o Bem a ser impressa no relatório
PRIVATE	lPrimPne	:=	.T.		// Define se é a primeira O.S. de Movimentação de Pneus para o Bem a ser impressa no relatório
PRIVATE	lPrimAba	:=	.T.		// Define se é o primeiro registro de Abastecimento para o Bem, a ser impresso no relatório




// ***************************************************************************************************************
// ***************************************************************************************************************
// ***************************************  Geração do Ranking e Gráfico    **************************************
// ***************************************************************************************************************
// ***************************************************************************************************************

//DEFINE DIALOG oDlg TITLE "Gráficos para Relatório de Despesas" FROM 090,090 TO 850,1200 PIXEL 

If MV_PAR12 == 1
	// Cria os Gráficos
	oGraf01 :=	TMSGRaphic():New(10,10,,oFont1,,,200,150)
	oGraf01:SetTitle('Custos Manutenção (10 +)',,CLR_BLACK,A_CENTER,.T.)
	oGraf01:SetLegenProp(GRP_SCRLEFT,CLR_LIGHTGRAY,GRP_AUTO,.T.)
	oGraf01:SetMargins(2,6,6,6)
	
	oGraf02 :=	TMSGRaphic():New(10,300,,oFont1,,,200,150)
	oGraf02:SetTitle('Custos com Movto Pneus (10 +)',,CLR_BLACK,A_CENTER,.T.)
	oGraf02:SetLegenProp(GRP_SCRRIGHT,CLR_LIGHTGRAY,GRP_AUTO,.T.)
	oGraf02:SetMargins(2,6,6,6)
	
	oGraf03 :=	TMSGRaphic():New(180,10,,oFont1,,,200,150)
	oGraf03:SetTitle('Custos com Abast.(Vlr/Km) (10 +)',,CLR_BLACK,A_CENTER,.T.)
	oGraf03:SetLegenProp(GRP_SCRLEFT,CLR_LIGHTGRAY,GRP_AUTO,.T.)
	oGraf03:SetMargins(2,6,6,6)
	
	oGraf04 :=	TMSGRaphic():New(180,300,,oFont1,,,200,150)
	oGraf04:SetTitle('10 Bens com Maior Custo Geral',,CLR_BLACK,A_CENTER,.T.)
	oGraf04:SetLegenProp(GRP_SCRRIGHT,CLR_LIGHTGRAY,GRP_AUTO,.T.)
	oGraf04:SetMargins(2,6,6,6)
	
	dbSelectArea("TRB")
	dbSetOrder(1)
	dbGoTop()
	
	ProcRegua(RecCount())
	//SetRegua(RecCount())
	
	While !Eof("TRB")
		cCodBem	:=	TRB->TRB_CODBEM
		
		If Alltrim(cCodBem1) = Alltrim(cCodBem)
			dbSkip()
			Loop
		Endif
		
		IncProc()
		
		// ***********************************************************************************************************
		// ***********************************************************************************************************
		// Informações das Ordens de Serviço de Manutenção	do Bem
		
		dbSelectArea("TRB1")
		cChave	:= cIndTRB1
		IndRegua("TRB1",cNomTRB1,cChave,,,"Selecionando Registros de Manutenção...")
		While !EOF("TRB1")
			
			If cCodBem == TRB1->TRB1_TJBEM
				// ***********************************************************************************************
				// Cálculo dos Totais das Ordens de Serviço de Manutenção
				
				Do Case
					Case MV_PAR11	==	1									// Se Tipo de Custo Médio
						nVlTtOsM	:=	TRB1->TRB1_VLRCM
					Case MV_PAR11	==	2									// Se Tipo de Custo Standard
						nVlTtOsM	:=	TRB1->TRB1_VLRST
					Case MV_PAR11	==	3									// Se Tipo de Custo Valor da NF de Compra
						nVlTtOsM	:=	TRB1->TRB1_VLRCO
				EndCase
				
				// Soma o Valor da O.S. às Variáveis de Totalização
				nTotMan	+=	nVlTtOsM
				nTotBem	+=	nVlTtOsM
				nTotGMn +=	nVlTtOsM
				nTotGer	+=	nVlTtOsM
				
			Endif
			dbSelectArea("TRB1")
			dbSkip()
		Enddo
		
		// Adiciona no Array o Custo com Manutenção
		Aadd(aCstMnt,{cCodBem,nTotMan})
		nTotMan	:=	0
		
		// *********************************************************************************************************************************
		// *********************************************************************************************************************************
		// Informações das Ordens de Serviço de Movimentação de Pneus do Bem
		
		dbSelectArea("TRB2")
		dbSetOrder(1)
		dbGoTop()
		//cChave	:=cIndTRB2
		//cFiltro	:=	"TRB2->TRB2_TJBEM = '"+cCodBem+'"
		//IndRegua("TRB2",cNomTRB2,cChave,,,"Selecionando Registros de Movimentação de Pneus...")
		While !EOF("TRB2")
			
			If cCodBem == TRB2->TRB2_TJBEM
				
				// *********************************************************************************************************************************
				// Cálculo dos Totais das Ordens de Serviço de Movimentação de Pneus
				
				Do Case
					Case MV_PAR11	==	1									// Se Tipo de Custo Médio
						nVlTtOsP	:=	TRB2->TRB2_VLRCM
					Case MV_PAR11	==	2									// Se Tipo de Custo Standard
						nVlTtOsP	:=	TRB2->TRB2_VLRST
					Case MV_PAR11	==	3									// Se Tipo de Custo Valor da NF de Compra
						nVlTtOsP	:=	TRB2->TRB2_VLRCO
				EndCase
				
				// Soma o Valor da O.S. às Variáveis de Totalização
				nTotPne	+=	nVlTtOsP
				nTotBem	+=	nVlTtOsP
				nTotGPn +=	nVlTtOsP
				nTotGer	+=	nVlTtOsP
			Endif
			
			dbSelectArea("TRB2")
			dbSkip()
		Enddo
		
		// Adiciona no Array o Custo com Pneus
		Aadd(aCstPne,{cCodBem,nTotPne})
		nTotPne	:=	0
		
		// *********************************************************************************************************************************
		// *********************************************************************************************************************************
		// Informações dos Abastecimentos do Bem
		
		// Busca Valores de Hodometro e de custo de Abastecimento
		nCont1Ini := 1									// Posição inicial do contador 1 do bem no período
		
		dbSelectArea("TRB3")
		cChave	:=cIndTRB3
		IndRegua("TRB3",cNomTRB3,cChave,,,"Selecionando Registros de Abastecimentos...")
		While !EOF("TRB3")
			
			If cCodBem == TRB3->TRB3_TQNBM
				If Alltrim(cNAbaste) == Alltrim(TRB3->TRB3_NMABA)
					dbSkip()
					Loop
				Endif
				// *********************************************************************************************************************************
				// Cálculo dos Totais dos Abastecimentos
				
				Do Case
					Case MV_PAR11	==	1									// Se Tipo de Custo Médio
						nVlTtAba	:=	TRB3->TRB3_VALTT
					Case MV_PAR11	==	2									// Se Tipo de Custo Standard
						nVlTtAba	:=	TRB3->TRB3_VALST
					Case MV_PAR11	==	3									// Se Tipo de Custo Valor da NF de Compra
						nVlTtAba	:=	TRB3->TRB3_VALCM
				EndCase
				
				// Soma o Valor da O.S. às Variáveis de Totalização
				nTotAba	+=	nVlTtAba
				nTotBem	+=	nVlTtAba
				nTotGAb	+=	nVlTtAba
				nTotGer	+=	nVlTtAba
				
				// Alimenta variável nCont1Fin
				if nCont1Ini	==	1
					nCont1Ini	:=	TRB3->TRB3_ODOM
				Endif
				nCont1Fin	:=	TRB3->TRB3_ODOM			// Posição final do contador 1 do bem no período
			Endif
			dbSelectArea("TRB3")
			dbSkip()
		Enddo
		/*
		// Se o contador inicial for igual ao contador final, busca última posição de contador de abastecimento antes
		// do primeiro abastecimento da lista
		
		If nCont1Ini == nCont1Fin
		
		// *********************************************************************************************************
		// Cálculo do Total de Km Rodado (para cálculo do ValorCusto por Km de Abast.)
		
		// Seleciona o último abastecimento do bem antes do inicio do período
		cQuery := "select TQN_HODOM,TQN_FROTA,TQN_DTABAS from "+RetSqlName("TQN")+" " +;
		"where TQN_DTABAS = (select max(TQN_DTABAS) from ";
		+RetSqlName("TQN")+" where TQN_DTABAS < '" + dtos(MV_PAR03)+;
		"' and TQN_FROTA = '" + cCodBem + "') " +;
		"  and "+RetSqlName("TQN")+".D_E_L_E_T_ <> '*' "+;
		"order by TQN_FROTA,TQN_DTABAS,TQN_HRABAS "
		
		TCQUERY cQuery NEW ALIAS "CONT"
		TCSetField("CONT","TQN_HODOM","N",9,0)
		dbSelectArea("CONT")
		dbGoBottom()
		
		nCont1Ini := IIF(!Eof("CONT"),CONT->TQN_HODOM,1)
		
		dbCloseArea("CONT")
		// *********************************************************************************************************
		Endif
		
		// Calcula o Custo por Km Rodado
		nKmPerc	:=	nCont1Fin - nCont1Ini
		If nKmPerc	<= 0
		nKmPerc := 1
		Endif
		nKmPerTt += nKmPerc
		*/
		nVlAbPkm := nTotAba		//	nTotAba / nKmPerc
		
		// Adiciona no Array o Custo com Abatecimentos
		Aadd(aCstAba,{cCodBem,nVlAbPkm})
		nVlAbPkm :=	0
		nTotAba	 :=	0
		// Adiciona no Array o Custo do Bem
		Aadd(aCstBem,{cCodBem,nTotBem})
		nTotBem	:=	0
		
		cCodBem1	:=	cCodBem
		
		dbSelectArea("TRB")
		dbSkip()
	Enddo
	
	While Len(aCstMnt) < 10
		aAdd(aCstMnt,{'N/D',0})
		dbSkip()
	Enddo
	While Len(aCstPne) < 10
		aAdd(aCstPne,{'N/D',0})
		dbSkip()
	Enddo
	While Len(aCstAba) < 10
		aAdd(aCstAba,{'N/D',0})
		dbSkip()
	Enddo
	While Len(aCstBem) < 10
		aAdd(aCstBem,{'N/D',0})
		dbSkip()
	Enddo
	
	bOrdem := {|X,Y| X[2] > Y[2]}
	aSort(aCstMnt,,,bOrdem)
	aSort(aCstPne,,,bOrdem)
	aSort(aCstAba,,,bOrdem)
	aSort(aCstBem,,,bOrdem)
	
	
	nSerie1	:=	oGraf01:CreateSerie(GRP_PIE,,,.F.)
	oGraf01:Add(nSerie1,aCstMnt[1,2],'Bem: ' + aCstMnt[1,1] + Transform(aCstMnt[1,2],'@E 999,999,999.99'),CLR_HGREEN)
	oGraf01:Add(nSerie1,aCstMnt[2,2],'Bem: ' + aCstMnt[2,1] + Transform(aCstMnt[2,2],'@E 999,999,999.99'),CLR_YELLOW)
	oGraf01:Add(nSerie1,aCstMnt[3,2],'Bem: ' + aCstMnt[3,1] + Transform(aCstMnt[3,2],'@E 999,999,999.99'),CLR_HRED)
	oGraf01:Add(nSerie1,aCstMnt[4,2],'Bem: ' + aCstMnt[4,1] + Transform(aCstMnt[4,2],'@E 999,999,999.99'),CLR_MAGENTA)
	oGraf01:Add(nSerie1,aCstMnt[5,2],'Bem: ' + aCstMnt[5,1] + Transform(aCstMnt[5,2],'@E 999,999,999.99'),CLR_GREEN)
	oGraf01:Add(nSerie1,aCstMnt[6,2],'Bem: ' + aCstMnt[6,1] + Transform(aCstMnt[6,2],'@E 999,999,999.99'),CLR_CYAN)
	oGraf01:Add(nSerie1,aCstMnt[7,2],'Bem: ' + aCstMnt[7,1] + Transform(aCstMnt[7,2],'@E 999,999,999.99'),CLR_BROWN)
	oGraf01:Add(nSerie1,aCstMnt[8,2],'Bem: ' + aCstMnt[8,1] + Transform(aCstMnt[8,2],'@E 999,999,999.99'),CLR_RED)
	oGraf01:Add(nSerie1,aCstMnt[9,2],'Bem: ' + aCstMnt[9,1] + Transform(aCstMnt[9,2],'@E 999,999,999.99'),CLR_BLUE)
	oGraf01:Add(nSerie1,aCstMnt[10,2],'Bem: ' + aCstMnt[10,1] + Transform(aCstMnt[10,2],'@E 999,999,999.99'),CLR_HMAGENTA)
	/*
	nVlDifer	:=	aCstMnt[1,2] + aCstMnt[2,2] + aCstMnt[3,2] + aCstMnt[4,2] + aCstMnt[5,2];
	+	aCstMnt[6,2] + aCstMnt[7,2] + aCstMnt[8,2] + aCstMnt[9,2] + aCstMnt[10,2]
	nVlDifer	:=	nTotGMn - nVlDifer
	oGraf01:Add(nSerie1,nVlDifer,'Demais Bens' + Transform(nVlDifer,'@E 999,999,999.99'),CLR_HBLUE)
	*/
	aCstMnt	:=	{}
	
	nSerie2	:=	oGraf02:CreateSerie(GRP_PIE,,,.F.)
	oGraf02:Add(nSerie2,aCstPne[1,2],'Bem: '+aCstPne[1,1] + Transform(aCstPne[1,2],'@E 999,999,999.99'),CLR_HGREEN)
	oGraf02:Add(nSerie2,aCstPne[2,2],'Bem: '+aCstPne[2,1] + Transform(aCstPne[2,2],'@E 999,999,999.99'),CLR_YELLOW)
	oGraf02:Add(nSerie2,aCstPne[3,2],'Bem: '+aCstPne[3,1] + Transform(aCstPne[3,2],'@E 999,999,999.99'),CLR_HRED)
	oGraf02:Add(nSerie2,aCstPne[4,2],'Bem: '+aCstPne[4,1] + Transform(aCstPne[4,2],'@E 999,999,999.99'),CLR_MAGENTA)
	oGraf02:Add(nSerie2,aCstPne[5,2],'Bem: '+aCstPne[5,1] + Transform(aCstPne[5,2],'@E 999,999,999.99'),CLR_GREEN)
	oGraf02:Add(nSerie2,aCstPne[6,2],'Bem: '+aCstPne[6,1] + Transform(aCstPne[6,2],'@E 999,999,999.99'),CLR_CYAN)
	oGraf02:Add(nSerie2,aCstPne[7,2],'Bem: '+aCstPne[7,1] + Transform(aCstPne[7,2],'@E 999,999,999.99'),CLR_BROWN)
	oGraf02:Add(nSerie2,aCstPne[8,2],'Bem: '+aCstPne[8,1] + Transform(aCstPne[8,2],'@E 999,999,999.99'),CLR_RED)
	oGraf02:Add(nSerie2,aCstPne[9,2],'Bem: '+aCstPne[9,1] + Transform(aCstPne[9,2],'@E 999,999,999.99'),CLR_BLUE)
	oGraf02:Add(nSerie2,aCstPne[10,2],'Bem: '+aCstPne[10,1] + Transform(aCstPne[10,2],'@E 999,999,999.99'),CLR_HMAGENTA)
	/*
	nVlDifer	:=	aCstPne[1,2] + aCstPne[2,2] + aCstPne[3,2] + aCstPne[4,2] + aCstPne[5,2];
	+	aCstPne[6,2] + aCstPne[7,2] + aCstPne[8,2] + aCstPne[9,2] + aCstPne[10,2]
	nVlDifer	:=	nTotGPn - nVlDifer
	oGraf02:Add(nSerie2,nVlDifer,'Demais Bens' + Transform(nVlDifer,'@E 999,999,999.99'),CLR_HBLUE)
	*/
	aCstPne	:=	{}
	
	nSerie3	:=	oGraf03:CreateSerie(GRP_PIE,,,.F.)
	oGraf03:Add(nSerie3,aCstAba[1,2],'Bem: '+aCstAba[1,1] + Transform(aCstAba[1,2],'@E 999,999,999.99'),CLR_HGREEN)
	oGraf03:Add(nSerie3,aCstAba[2,2],'Bem: '+aCstAba[2,1] + Transform(aCstAba[2,2],'@E 999,999,999.99'),CLR_YELLOW)
	oGraf03:Add(nSerie3,aCstAba[3,2],'Bem: '+aCstAba[3,1] + Transform(aCstAba[3,2],'@E 999,999,999.99'),CLR_HRED)
	oGraf03:Add(nSerie3,aCstAba[4,2],'Bem: '+aCstAba[4,1] + Transform(aCstAba[4,2],'@E 999,999,999.99'),CLR_MAGENTA)
	oGraf03:Add(nSerie3,aCstAba[5,2],'Bem: '+aCstAba[5,1] + Transform(aCstAba[5,2],'@E 999,999,999.99'),CLR_GREEN)
	oGraf03:Add(nSerie3,aCstAba[6,2],'Bem: '+aCstAba[6,1] + Transform(aCstAba[6,2],'@E 999,999,999.99'),CLR_CYAN)
	oGraf03:Add(nSerie3,aCstAba[7,2],'Bem: '+aCstAba[7,1] + Transform(aCstAba[7,2],'@E 999,999,999.99'),CLR_BROWN)
	oGraf03:Add(nSerie3,aCstAba[8,2],'Bem: '+aCstAba[8,1] + Transform(aCstAba[8,2],'@E 999,999,999.99'),CLR_RED)
	oGraf03:Add(nSerie3,aCstAba[9,2],'Bem: '+aCstAba[9,1] + Transform(aCstAba[9,2],'@E 999,999,999.99'),CLR_BLUE)
	oGraf03:Add(nSerie3,aCstAba[10,2],'Bem: '+aCstAba[10,1] + Transform(aCstAba[10,2],'@E 999,999,999.99'),CLR_HMAGENTA)
	/*
	nVlDifer	:=	aCstAba[1,2] + aCstAba[2,2] + aCstAba[3,2] + aCstAba[4,2] + aCstAba[5,2];
	+	aCstAba[6,2] + aCstAba[7,2] + aCstAba[8,2] + aCstAba[9,2] + aCstAba[10,2]
	nVlDifer	:=	(nTotGAb/nKmPerTt) - nVlDifer
	oGraf03:Add(nSerie3,nVlDifer,'Demais Bens' + Transform(nVlDifer,'@E 999,999,999.99'),CLR_HBLUE)
	*/
	aCstAba	:=	{}
	
	nSerie4	:=	oGraf04:CreateSerie(GRP_PIE,,,.F.)
	oGraf04:Add(nSerie4,aCstBem[1,2],'Bem: '+aCstBem[1,1] + Transform(aCstBem[1,2],'@E 999,999,999.99'),CLR_HGREEN)
	oGraf04:Add(nSerie4,aCstBem[2,2],'Bem: '+aCstBem[2,1] + Transform(aCstBem[2,2],'@E 999,999,999.99'),CLR_YELLOW)
	oGraf04:Add(nSerie4,aCstBem[3,2],'Bem: '+aCstBem[3,1] + Transform(aCstBem[3,2],'@E 999,999,999.99'),CLR_HRED)
	oGraf04:Add(nSerie4,aCstBem[4,2],'Bem: '+aCstBem[4,1] + Transform(aCstBem[4,2],'@E 999,999,999.99'),CLR_MAGENTA)
	oGraf04:Add(nSerie4,aCstBem[5,2],'Bem: '+aCstBem[5,1] + Transform(aCstBem[5,2],'@E 999,999,999.99'),CLR_GREEN)
	oGraf04:Add(nSerie4,aCstBem[6,2],'Bem: '+aCstBem[6,1] + Transform(aCstBem[6,2],'@E 999,999,999.99'),CLR_CYAN)
	oGraf04:Add(nSerie4,aCstBem[7,2],'Bem: '+aCstBem[7,1] + Transform(aCstBem[7,2],'@E 999,999,999.99'),CLR_BROWN)
	oGraf04:Add(nSerie4,aCstBem[8,2],'Bem: '+aCstBem[8,1] + Transform(aCstBem[8,2],'@E 999,999,999.99'),CLR_RED)
	oGraf04:Add(nSerie4,aCstBem[9,2],'Bem: '+aCstBem[9,1] + Transform(aCstBem[9,2],'@E 999,999,999.99'),CLR_BLUE)
	oGraf04:Add(nSerie4,aCstBem[10,2],'Bem: '+aCstBem[10,1] + Transform(aCstBem[10,2],'@E 999,999,999.99'),CLR_HMAGENTA)
	/*
	nVlDifer	:=	aCstBem[1,2] + aCstBem[2,2] + aCstBem[3,2] + aCstBem[4,2] + aCstBem[5,2];
	+	aCstBem[6,2] + aCstBem[7,2] + aCstBem[8,2] + aCstBem[9,2] + aCstBem[10,2]
	nVlDifer	:=	nTotGer - nVlDifer
	oGraf04:Add(nSerie4,nVlDifer,'Demais Bens' + Transform(nVlDifer,'@E 999,999,999.99'),CLR_HBLUE)
	*/
	aCstBem	:=	{}
	
	oGraf01:SaveToImage('oGraf01.Bmp','\cProva\','BMP')
	oGraf02:SaveToImage('oGraf02.Bmp','\cProva\','BMP')
	oGraf03:SaveToImage('oGraf03.Bmp','\cProva\','BMP')
	oGraf04:SaveToImage('oGraf04.Bmp','\cProva\','BMP')
	
	nVlDifer	:=	0
	
Endif
//ACTIVATE DIALOG oDlg CENTERED
// ***************************************************************************************************************
// ***************************************************************************************************************
// ********************************************    Efetua a Impressão    *****************************************
// ***************************************************************************************************************
// ***************************************************************************************************************

cCodBem		:=	""
cCodBem1	:=	""
nTotMan	:=	0
nTotPne	:=	0
nTotAba	:=	0
nTotBem	:=	0
nTotGMn	:=	0
nTotGPn	:=	0
nTotGAb	:=	0
nTotGer	:=	0


//Inicia a Página
oPrint:StartPage()
m_Pag	:=	1
nLinha	:=	10
nColuna	:=	80
nLinFim	:=	nVertRes - 10
nColFim	:=	nHorzRes - 10	

// Cabeçalho padrão

oPrint:Line(nLinha + 10,nColuna,nLinha + 10,nColFim - 10) //Linha Hizontal

If File("\System\LGRL"+cEmpresa+cXFil+".BMP")
	oPrint:SayBitMap(nLinha + 20,nColuna + 10,"\System\LGRL"+cEmpresa+cXFil+".BMP",242,070)
ElseIf File("\System\LGRL"+cEmpresa+".BMP")
	oPrint:SayBitMap(nLinha + 20,nColuna + 10,"\System\LGRL"+cEmpresa+".BMP",242,070)
EndIf  

oPrint:Say(nLinha + 20,nColFim - 180,"FOLHA :       "+TransForm(m_pag,"@E 999"),oFont4)
oPrint:Say(nLinha + 70,nColFim - 180,"DATA : "+DtoC(dData),oFont4)
oPrint:Say(nLinha + 120,nColFim - 180,"HORA :    "+SubStr(cHora,1,5),oFont4)
oPrint:Say(nLinha + 090,nColuna + 10,"PROTHEUS/U_STMNR01",oFont4)
oPrint:Say(nLinha + 080,nColuna + ((nColFim/2) - 300),cTitulo,oFont5,2000,CLR_HGRAY)
u_nLinha(nLinha + 080)

oPrint:Say(nLinha,nColuna + 10,"EMPRESA: " + cNomeEmp,oFont4)
//oPrint:Say(nLinha,nColuna + 220," / " + "FILIAL: " + cXFil,oFont4)
oPrint:Line(nLinha + 40,nColuna,nLinha + 40,nColFim - 10) //Linha Hizontal
u_nLinha(nLinha+80)

nLinha	:=	nLinha
                    
// Inicia a Impressão dos Dados  
If MV_PAR12 == 1											// Se Relatório Sintético
	oPrint:Box(nLinha,nColuna,nLinFim,nColFim - 10)							//	Moldura da Página
	oPrint:SayBitmap(nLinha + 10,nColuna + 10,'\cprova\oGraf01.bmp',1100,900)
	oPrint:SayBitmap(nLinha + 10,nColFim - 1120,'\cprova\oGraf02.bmp',1100,900)
	oPrint:SayBitmap(nLinha + 900,nColuna + 10,'\cprova\oGraf03.bmp',1100,900)
	oPrint:SayBitmap(nLinha + 900,nColFim - 1120,'\cprova\oGraf04.bmp',1100,900)

	U_nLinha(nTotlin + 150)			
// Impressão do Cabeçalho para Relatório Sintético
Else														// Se Relatório Analítico
	oPrint:Box(nLinha,nColuna,nLinFim,nColFim - 10)							//	Moldura da Página
Endif

// ****************************************************************************************************************
// ****************************************************************************************************************
// Imprime os Dados

Private lImpTot := .F.

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()

//ProcRegua(RecCount())
SetRegua(RecCount())
If Recno("TRB") == 1
	cCodBem		:=	TRB->TRB_CODBEM  
	cCodBem1	:=	TRB->TRB_CODBEM  
	limpTot		:= .F.
Else
	cCodBem		:=	""//TRB->TRB_CODBEM
Endif
cTipMod		:=	TRB->TRB_CODMOD
cCodFami	:=	TRB->TRB_CODFAM
lPrimReg	:=	.T.

While !Eof()
    
	If cCodBem	<>	TRB->TRB_CODBEM
		lImDdBem	:=	.F.
	Endif
	
	If lSgTotBm
		lImDdBem	:=	.T.
	Endif
	
	lSRodBem	:=	.F.
	Do Case
		Case Alltrim(cCodBem) <> Alltrim(TRB->TRB_CODBEM)	// Se o Código do Bem atual é diferente do código anterior
			cCodBem1	:=	cCodBem
			cNomBem1	:=	cNomeBem
			cCodBem		:=	TRB->TRB_CODBEM
			nXPage		:=	m_Pag
			If lSgTotBm
				lSRodBem	:=	.T.
			Endif
			lSCabBem	:=	.T.
			lOutrBem := .T.
			lImpTot := .T.
		Case lPrimReg	==	.T.
			//cCodBem1	:=	cCodBem
			cNomBem1	:=	cNomeBem
			cCodBem		:=	TRB->TRB_CODBEM
			nXPage		:=	m_Pag
			If lSgTotBm
				lSRodBem	:=	.T.
			Endif
			lSCabBem	:=	.T.
			lOutrBem := .T.
		OtherWise
			dbSkip()						//cCodBem		:=	TRB->TRB_CODBEM
			Loop
	EndCase

	//IncProc()
	IncRegua()
	
	// ***********************************************************************************************************
	// Começa a impressão Bem a Bem
	
	If lOutrBem .And. ! Empty(cCodBem1)										// Se o Bem atual é diferente do anterior
		
		dbSelectArea("ST9")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(TRB->TRB_FILIAL + cCodBem)
		cNomeBem	:=	ST9->T9_NOME
			If MV_PAR12 == 1								// Se Relatório Sintético
				If lSgTotBm .And. lImDdBem .And. lImpTot
					Oprint:Say(nLinha,nColuna + 20,cCodBem1,oFont1,900)
					Oprint:Say(nLinha,nColFim - 2050,cNomBem1,oFont3,900)
					Oprint:Say(nLinha,nColFim - 1320,TransForm(nTotMan,"@E 9,999,999,999.99"),oFont1,900)
					Oprint:Say(nLinha,nColFim - 990,TransForm(nTotPne,"@E 9,999,999,999.99"),oFont1,900)
					Oprint:Say(nLinha,nColFim - 610,TransForm(nTotAba,"@E 9,999,999,999.99"),oFont1,900)
					Oprint:Say(nLinha,nColFim - 280,TransForm(nTotBem,"@E 9,999,999,999.99"),oFont1,900)
					nLinha := U_nLinha(nLinha)
					nTotMan	:=	0
					nTotPne	:=	0
					nTotAba	:=	0
					nTotBem	:=	0
					lSgTotBm	:=	.F.
					If lPrimReg
						lPrimReg := .F.
					Endif
				Endif
			Else											// Se Relatório Analítico
		
				// ***************************************************************************************************
				//	Informações do Bem
				
				//	Impressão do Rodapé para o Bem anterior
				If lSgTotBm								// Se Segue imprimindo Bem, mesmo com valor Total do Custo igual a Zero
					If MV_PAR12 == 2
						if lSRodBem
							U_Rodap("Bem")
							nLinha := U_nLinha(nLinha)
							nRegBem	:=	0
							lSgTotBem	:=	.F.
							lSRodBem	:=	.F.
							nTotBem		:=	0
						endif
					Endif
					// Impressão do Cabeçalho e Rodapé para Família e Modelo
					If MV_PAR13 == 2 .Or. MV_PAR13 == 3				// Se Totaliza por Família ou por Modelo
						
						If MV_PAR13 == 2							// Se totaliza por Família + Modelo + Bem
							If ST9->T9_CODFAMI <> cCodFami			// Se o Registro pertence a outra família

								If lSgTotMd		// Se Segue imprimindo Modelo anterior, mesmo com valor Zero
									U_Rodap("Mod")
									nLinha := U_nLinha(nLinha)
									cTipMod		:=	ST9->T9_TIPMOD
									lSgTotMd	:=	.F.
									nTotMod		:=	0
								Endif
								If lSgTotFm	 		// Se Segue imprimindo Família anterior, mesmo com valor Zero

									U_Rodap("Fam")
									nLinha := U_nLinha(nLinha)
									cCodFami	:=	ST9->T9_CODFAMI
									lSgTotFm	:=	.F.
									nTotFam		:=	0
								Endif

								U_Cabec("Fam")
								U_Cabec("Mod")
									
								nRegFam	:=	0
								nRegMod	:=	0
								
							Endif
							
							If ST9->T9_TIPMOD <> cTipMod			// Se o Registro pertence só a outro Modelo

								If lSgTotMd		// Se Segue imprimindo Modelo anterior, mesmo com valor Total Zero
									U_Rodap("Mod")
									nLinha := U_nLinha(nLinha)
									cTipMod		:=	ST9->T9_TIPMOD
									lSgTotMd	:=	.F.
									nTotMod		:=	0
								Endif
								
								U_Cabec("Mod")
																								
								nRegMod	:=	0

							Endif
							
						Else 							// Se totaliza por Modelo + Família +  Bem (MV_PAR13 == 3)
							
							If ST9->T9_TIPMOD <> cTipMod			// Se o Registro pertence a outro Modelo

								If ST9->T9_CODFAMI <> cCodFami		// Se o Registro pertence a outra família

									If lSgTotFm		// Se Segue imprimindo Família antual, mesmo com valor  Zero
										U_Rodap("Fam")
										nLinha := U_nLinha(nLinha)
										cCodFami	:=	ST9->T9_CODFAMI
										lSgTotFm	:=	.F.
										nTotFam		:=	0
									Endif
									If lSgTotMd						// Se Segue imprimindo Modelo atual, mesmo com valor Total Zero
										U_Rodap("Mod")
										nLinha := U_nLinha(nLinha)
										cTipMod		:=	ST9->T9_TIPMOD
										lSgTotMd	:=	.F.
										nTotMod		:=	0
									Endif
								Endif
								U_Cabec("Mod")
								U_Cabec("Fam")
								
								nRegMod	:=	0
								nRegFam	:=	0
								
							Endif
							
							If ST9->T9_CODFAMI <> cCodFami			// Se o Registro pertence só a outra família

								If lSgTotFm			// Se Segue imprimindo Família antual, mesmo com valor Zero
									U_Rodap("Fam")
									nLinha := U_nLinha(nLinha)
									cCodFami	:=	ST9->T9_CODFAMI
									lSgTotFm	:=	.F.
									nTotFam		:=	0
								Endif
								
								U_Cabec("Fam")
								
								nRegFam	:=	0
								
							Endif
						Endif
					Endif
				Endif
			lSgTotBm	:=	.F.
			Endif
		Endif
	Endif
	If Empty(cNomeBem)
		dbSelectArea("ST9")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(TRB->TRB_FILIAL + cCodBem)
			cNomeBem	:=	ST9->T9_NOME
		Endif
	Endif

	// ***********************************************************************************************************
	// ***********************************************************************************************************
	// Informações das Ordens de Serviço de Manutenção	do Bem
	
	dbSelectArea("TRB1")
	dbGoTop()
	cChave	:= cIndTRB1
	IndRegua("TRB1",cNomTRB1,cChave,,,"Selecionando Registros de Manutenção...")
	If nTotMan == 0
		lPrimMnt	:=	.T.
	Else 
		lPrimMnt	:=	.F.
	Endif

	cNOrdemM 	:=	TRB1->TRB1_ORDEM
	cSeqIns		:=	TRB1->TRB1_SEQIN

	If !lPrimMnt .And. cCodBem == TRB1->TRB1_TJBEM .And. cNOrdemM == TRB1->TRB1_ORDEM .And. cSeqIns	== TRB1->TRB1_SEQIN
		dbSelectArea("TRB")
		dbSkip()
		Loop
	Endif

	While !EOF("TRB1")

		If cCodBem == TRB1->TRB1_TJBEM
			
			If cNOrdemM <> TRB1->TRB1_ORDEM
				lOutrOrd	:=	.T. 
				lOutrItm	:=	.T. 
				cSeqIns		:=	TRB1->TRB1_SEQIN
				// ***********************************************************************************************
				// Impressão do Rodapé para a O.S. anterior
				If MV_PAR12 == 2
					If lSgTtOsM .And. cNOrdemM <> ""		//	Se Pode imprimir as informações da O.S. de Manutenção
						// Define Rodapé para O.S. anterior
						U_Rodap("OSM")					  				// Rodapé para O.S.
						cNOrdemM	:=	TRB1->TRB1_ORDEM
						ntotOsMn	:=	0
						lSgTtOsM	:=	.F.
						nLinha := U_nLinha(nLinha)
					Else
						cNOrdemM	:=	TRB1->TRB1_ORDEM
					Endif
				Else
					cNOrdemM	:=	TRB1->TRB1_ORDEM
				Endif
				lSgTtOsM	:=	.F.
			Else
				If cSeqIns	<>	TRB1->TRB1_SEQIN
					lOutrItm	:=	.T.
					cSeqIns	:=	TRB1->TRB1_SEQIN
				Endif
			Endif
				// ***********************************************************************************************
			// Cálculo dos Totais das Ordens de Serviço de Manutenção
			
			lSgItmMn	:=	.F.
			
			If lPrimMnt .Or. lOutrItm
			
				Do Case
					Case MV_PAR11	==	1									// Se Tipo de Custo Médio
						nVlItOsM	:=	TRB1->TRB1_VLRCM / TRB1->TRB1_QTDIN
						nVlTtOsM	:=	TRB1->TRB1_VLRCM
						nTotOsMn	+=	TRB1->TRB1_VLRCM
					Case MV_PAR11	==	2									// Se Tipo de Custo Standard
						nVlItOsM	:=	TRB1->TRB1_VLRST / TRB1->TRB1_QTDIN
						nVlTtOsM	:=	TRB1->TRB1_VLRST
						nTotOsMn	+=	TRB1->TRB1_VLRST
					Case MV_PAR11	==	3									// Se Tipo de Custo Valor da NF de Compra
						nVlItOsM	:=	TRB1->TRB1_VLRCO / TRB1->TRB1_QTDIN
						nVlTtOsM	:=	TRB1->TRB1_VLRCO
						nTotOsMn	+=	TRB1->TRB1_VLRCO
				EndCase
				
				// Soma o Valor da O.S. às Variáveis de Totalização
				nTotMan	+=	nVlTtOsM
				nTotBem	+=	nVlTtOsM
				nTotMod	+=	nVlTtOsM
				nTotFam	+=	nVlTtOsM
				nTotGer	+=	nVlTtOsM
				nTotGMn	+=	nVlTtOsM
	    	Endif

			lOutrItm	:=	.F.

	    	If MV_PAR12 == 1
	    		lPrimMnt := .F.
	    	Endif
			//	Define Variáveis que identificam se imprime ou pula registro com valor Zero
			If MV_PAR14 == 2
				If nVlItOsM > 0
					lSgItmMn	:=	lSgTtOsM	:=	lSgTotMn	:=	lSgTotBm	:=	lSgTotFm	:=	lSgTotMd	:=	lSgTotGr	:=	.T.
				Endif
			Else
				lSgItmMn	:=	lSgTtOsM	:=	lSgTotMn	:=	lSgTotBm	:=	lSgTotFm	:=	lSgTotMd	:=	lSgTotGr	:=	.T.
			Endif
			// *********************************************************************************************************************************
			If lSgItmMn
				nRegGer		+=	1
				nRegFamM	+=	1
				nRegModM	+=	1
				nRegBemM	+=	1
				nNRegMnt	+=	1
	
				If MV_PAR12 == 2												// Se Relatório Analítico
					
					// *********************************************************************************************************************************
					If lOutrOrd													// Se a O.S. de Manutenção atual é diferente da anterior
						cCodTar	:=	TRB1->TRB1_TAREF
						//	Define Variáveis e Campos sobre a O.S. que não constam no Arquivo
						//	Nome do Serviço
						dbSelectArea("ST4")
						dbSetOrder(1)
						dbGoTop()
						If dbSeek(xFilial("ST4") + TRB1->TRB1_CODSR)
							
							cNomServ	:=	ST4->T4_NOME
							
							dbSelectArea("STE")
							dbSetorder(1)
							dbGoTop()
							If dbSeek(xFilial("STE") + ST4->T4_TIPOMAN)
								If TE_CARACTE == "P"			//	Se a Característica do Serviço for Preventiva
									
									//	Nome da Manutenção (para Manutenções Preventivas)
									dbSelectArea("STF")
									dbSetOrder(1)
									dbGoTop()
									If dbSeek(xFilial("STF") + cCodBEm + TRB1->TRB1_CODSR + TRB1->TRB1_SEQSR)
										
										cNomeMan	:=	" " + STF->TF_NOMEMAN
										
									Endif
									
									//	Nome da Tarefa (para Manutenções Preventivas)
									dbSelectArea("ST5")
									dbSetOrder(1)
									dbGoTop()
									If dbSeek(xFilial("ST5") + TRB1->TRB1_TJBEM + TRB1->TRB1_CODSR + TRB1->TRB1_SEQSR + TRB1->TRB1_TAREF)
										
										cNomeTar :=	" " + ST5->T5_DESCRIC
										
									Endif
								Else
									
									//	Nome da Manutenção (para Manutenções Corretivas)
									cNomeMan	:=	" MANUTENÇÃO CORRETIVA "
									
									//	Nome da Tarefa (para Manutenções Corretivas)
									cNomeTar	:=	" SEM ESPECIFICAÇÃO DE TAREFA "
									
								EndIf
							Endif
						Endif
						lOutrOrd	:=	.F.
					Endif
					
					If cCodTar <> TRB1->TRB1_TAREF
						cCodTar	:=	TRB1->TRB1_TAREF
						//	Nome da Tarefa (para Manutenções Preventivas)
						dbSelectArea("ST5")
						dbSetOrder(1)
						dbGoTop()
						If dbSeek(xFilial("ST5") + TRB1->TRB1_TJBEM + TRB1->TRB1_CODSR + TRB1->TRB1_SEQSR + cCodTar)
							
							cNomeTar :=	ST5->T5_DESCRIC
							
						Else
							
							cNomeTar	:=	" SEM ESPECIFICAÇÃO DE TAREFA "
							
						Endif
					Endif
					
					//	Define Variáveis e Campos sobre o Insumo que não constam no Array
					Do Case
						Case Alltrim(TRB1->TRB1_TIPRE)	==	"P"
							
							cTipoIns	:=	" Produto     "
							
							//	Descrição do Insumo (Produto)
							dbSelectArea("SB1")
							dbSetOrder(1)
							dbGoTop()
							If dbSeek(xFilial("SB1") + TRB1->TRB1_CODIN,.T.)
								cDescIns	:=	SB1->B1_DESC
							Endif
							
						Case Alltrim(TRB1->TRB1_TIPRE)	==	"T"
							
							cTipoIns	:=	" Terceiro    "
							
							//	Descrição do Insumo (Terceiro)
							dbSelectArea("SD1")
							dbSetOrder(4)
							dbGoTop()
							If dbSeek(TRB1->TRB1_TJFIL + TRB1->TRB1_NUMSQ,.T.)
								
								If SD1->D1_DOC == TRB1->TRB1_NOTFI .And. SD1->D1_SERIE == TRB1->TRB1_SERNF
									
									dbSelectArea("SA2")
									dbSetOrder(1)
									dbGoTop()
									If dbSeek(xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA,.T.)
										
										cDescIns	:=	SA2->A2_NOME
										
									Endif
								Endif
							Endif
						Case Alltrim(TRB1->TRB1_TIPRE)	==	"F"
							
							cTipoIns	:=	" Ferramenta  "
							
							//	Descrição do Insumo (Ferramenta)
							dbSelectArea("SH4")
							dbSetOrder(1)
							dbGoTop()
							If dbSeek(xFilial("SH4") + TRB1->TRB1_CODIN,.T.)
								
								cDescIns	:=	SH4->H4_DESCRI
								
							Endif
							
						Case Alltrim(TRB1->TRB1_TIPRE)	==	"M"
							
							cTipoIns	:=	" Mão de Obra "
							
							//	Descrição do Insumo (Mão de Obra)
							dbSelectArea("ST1")
							dbSetOrder(1)
							dbGoTop()
							If dbSeek(xFilial("ST1") + TRB1->TRB1_CODIN,.T.)
								
								cDescIns	:=	ST1->T1_NOME
								
							Endif
							
					EndCase
					
					
					// *********************************************************************************************************************************
					//	Impressão dos dados das Ordens de Serviço de Manutenção
					// Se novo Bem, sem O.S. ainda, Imprime o Cabeçalho da O.S.
  					If MV_PAR13 == 2
						If lPrimReg	==	.T.
							If lSgTotFm
								U_Cabec("Fam")
								lPrimReg	:=	.F.
							Endif
							If lSgTotMd
								U_Cabec("Mod")
								lPrimReg	:=	.F.
							Endif
							
						Endif
					Endif
					If MV_PAR13 == 3
						If lPrimReg	==	.T.
							If lSgTotMd
								U_Cabec("Mod")
								lPrimReg	:=	.F.
							Endif
							If lSgTotFm
								U_Cabec("Fam")
								lPrimReg	:=	.F.
							Endif
						Endif
					Endif
					If lSCabBem		// Se o Bem não teve impresso o cabeçalho
						If lSgTotBm	.And. lSRodBem						// Se Segue imprimindo Bem, mesmo com valor Total do Custo igual a Zero
							If lOutrBem
								If MV_PAR12 == 2
									U_Rodap("Bem")
									nLinha := U_nLinha(nLinha)
									nRegBem	:=	0
									nTotBem		:=	0
									lSRodBem	:=	.F.
									lSgTotBm	:=	.F.
									lOutrBem	:=	.F.
								Endif
							Endif
						Endif
						nLinha := U_nLinha(nLinha)
						If MV_PAR12 == 2
							u_cabec("Bem")
							lSCabBem	:=	.F.
						Endif
					Endif
					If lPrimMnt	==	.T.
						nLinha := U_nLinha(nLinha)
						u_cabec("O.S")
						lPrimMnt	:=	.F.
					Endif
					
						oPrint:Line(nLinha,nColuna + 145,nLinha + 48,nColuna + 145)
						oPrint:Line(nLinha,nColuna + 280,nLinha + 48,nColuna + 280)
						oPrint:Line(nLinha,nColuna + 680,nLinha + 48,nColuna + 680)
						oPrint:Line(nLinha,nColuna + 770,nLinha + 48,nColuna + 770)
						oPrint:Line(nLinha,nColuna + 1270,nLinha + 48,nColuna + 1270)
						oPrint:Line(nLinha,nColuna + 1770,nLinha + 48,nColuna + 1770)
						oPrint:Line(nLinha,nColuna + 1990,nLinha + 48,nColuna + 1990)
						oPrint:Line(nLinha,nColuna + 2130,nLinha + 48,nColuna + 2130)
						oPrint:Line(nLinha,nColFim - 700,nLinha + 48,nColFim - 700)
						oPrint:Line(nLinha,nColFim - 510,nLinha + 48,nColFim - 510)
						oPrint:Line(nLinha,nColFim - 280,nLinha + 48,nColFim - 280)
						oPrint:Say(nLinha,nColuna + 20,cNOrdemM,oFont1,100)
						oPrint:Say(nLinha,nColuna + 150,DtoC(StoD(TRB1->TRB1_DTORD)),oFont1,100)
						oPrint:Say(nLinha,nColuna + 300,SubStr(cNomServ,1,20),oFont1,100)
						oPrint:Say(nLinha,nColuna + 700,TRB1->TRB1_SEQSR,oFont1,100)
						oPrint:Say(nLinha,nColuna + 800,SubStr(cNomeMan,1,25),oFont1,100)
						oPrint:Say(nLinha,nColuna + 1275,SubStr(cNomeTar,1,25),oFont1,100)
						oPrint:Say(nLinha,nColuna + 1800,cTipoIns,oFont1,100)
						oPrint:Say(nLinha,nColuna + 2000,TRB1->TRB1_CODIN,oFont1,100)
						oPrint:Say(nLinha,nColuna + 2150,SubStr(cDescIns,1,20),oFont1,100)
						oPrint:Say(nLinha,nColFim - 700,TransForm(TRB1->TRB1_QTDIN,"@E 999,999.999"),oFont1,100)
						oPrint:Say(nLinha,nColFim - 450,TransForm(nVlItOsM,"@E 999,999,999.99"),oFont1,100)
						oPrint:Say(nLinha,nColFim - 200,TransForm(nVlTtOsM,"@E 999,999,999.99"),oFont1,100)
						nLinha := U_nLinha(nLinha)
								    										
				Endif
				lSgItmMn	:=	.F.
			Endif
		Endif
		dbSelectArea("TRB1")
		dbSkip()
	Enddo
	
	// *********************************************************************************************************************************
	// *********************************************************************************************************************************
	// Informações das Ordens de Serviço de Movimentação de Pneus do Bem
	
	dbSelectArea("TRB2")
	dbSetOrder(1)
	dbGoTop()
	//cChave	:=cIndTRB2
	//cFiltro	:=	"TRB2->TRB2_TJBEM = '"+cCodBem+'"
	//IndRegua("TRB2",cNomTRB2,cChave,,,"Selecionando Registros de Movimentação de Pneus...")
	lPrimPne	:=	.T.
	cSeqIns		:=	TRB2->TRB2_SEQIN
	While !EOF("TRB2")
		
		
		If cCodBem == TRB2->TRB2_TJBEM
					
			If cNOrdemP <> TRB2->TRB2_ORDEM
				lOutrOrd	:=	.T.
				lOutrItm	:=	.T.
				cSeqIns		:=	TRB2->TRB2_SEQIN
				// *****************************************************************************************************************************
				// *****************************************************************************************************************************
				// Impressão do Rodapé para a última O.S. de Manutenção
				If MV_PAR12 == 2
					If lSgTtOsM .And. cNOrdemM <> ""					  			//	Se Pode imprimir as informações da O.S. de Manutenção
						// Define Rodapé para O.S. anterior
						U_Rodap("OSM")					  				// Rodapé para O.S.
						cNOrdemM	:=	""
						ntotOsMn	:=	0
						nTotMan		:=	0
						lSgTtOsM	:=	.F.
						nLinha := U_nLinha(nLinha)
					Endif
				Endif				
				// *****************************************************************************************************************************			
				// *****************************************************************************************************************************
				// Impressão do Rodapé para a O.S. anterior
				If MV_PAR12 == 2
					If lSgTtOsP .And. cNOrdemP <> ""					  			//	Se Pode imprimir as informações da O.S. de Movimentação de Pneus
						// Define Rodapé para O.S. anterior
						U_Rodap("OSP")					  				// Rodapé para O.S.
						cNOrdemP	:=	TRB2->TRB2_ORDEM
						nTotOsPn	:=	0
						nLinha := U_nLinha(nLinha)
					Else
						cNOrdemP	:=	TRB2->TRB2_ORDEM
					Endif
				Endif
			Else
				lOutrOrd	:=	.F.
				If cSeqIns	<>	TRB2->TRB2_SEQIN
					lOutrItm	:=	.T.
					cSeqIns	:=	TRB2->TRB2_SEQIN
				Endif
			Endif
		
		// *********************************************************************************************************************************
		// Cálculo dos Totais das Ordens de Serviço de Movimentação de Pneus
			
			lSgItmPn	:=	.F.
			
			If lPrimPne .Or. lOutrItm
				Do Case
					Case MV_PAR11	==	1									// Se Tipo de Custo Médio
						nVlItOsP	:=	TRB2->TRB2_VLRCM / TRB2->TRB2_QTDIN
						nVlTtOsP	:=	TRB2->TRB2_VLRCM
						nTotOsPn	+=	TRB2->TRB2_VLRCM
					Case MV_PAR11	==	2									// Se Tipo de Custo Standard
						nVlItOsP	:=	TRB2->TRB2_VLRST / TRB2->TRB2_QTDIN
						nVlTtOsP	:=	TRB2->TRB2_VLRST
						nTotOsPn	+=	TRB2->TRB2_VLRST
					Case MV_PAR11	==	3									// Se Tipo de Custo Valor da NF de Compra
						nVlItOsP	:=	TRB2->TRB2_VLRCO / TRB2->TRB2_QTDIN
						nVlTtOsP	:=	TRB2->TRB2_VLRCO
						nTotOsPn	+=	TRB2->TRB2_VLRCO
				EndCase
			Endif

			lOutrItm	:=	.F.
			
			If MV_PAR12 == 1
				lPrimPne	:=	.F.
			Endif
			// Soma o Valor da O.S. às Variáveis de Totalização
			nTotPne	+=	nVlTtOsP
			nTotBem	+=	nVlTtOsP
			nTotMod	+=	nVlTtOsP
			nTotFam	+=	nVlTtOsP
			nTotGer	+=	nVlTtOsP
			nTotGPn	+=	nVlTtOsP
			
			//	Define Variáveis que identificam se imprime ou pula registro com valor Zero
			If MV_PAR14 == 2
				If nVlItOsP > 0
					lSgItmPn	:=	lSgTtOsP	:=	lSgTotPn	:=	lSgTotBm	:=	lSgTotFm	:=	lSgTotMd	:=	lSgTotGr	:=	.T.
				Endif
			Else
				lSgItmPn	:=	lSgTtOsP	:=	lSgTotPn	:=	lSgTotBm	:=	lSgTotFm	:=	lSgTotMd	:=	lSgTotGr	:=	.T.
			Endif
			// *********************************************************************************************************************************
			If lSgItmPn
			
				nRegGer		+=	1
				nRegFamP	+=	1
				nRegModP	+=	1
				nRegBemP	+=	1
				
				nNRegPne	+= 1
				
				If MV_PAR12 == 2										// Se Relatório Analítico
					
				// *********************************************************************************************************************************
					If lOutrOrd											// Se a O.S. de Movimentação de Pneus atual é diferente da anterior
						cCodTar	:=	TRB2->TRB2_TAREF
						//	Define Variáveis e Campos sobre a O.S. que não constam no Arquivo
						//	Nome do Serviço
						dbSelectArea("ST4")
						dbSetOrder(1)
						dbGoTop()
						If dbSeek(xFilial("ST4") + TRB2->TRB2_CODSR)
							
							cNomServ	:=	ST4->T4_NOME
							
							dbSelectArea("STE")
							dbSetorder(1)
							dbGoTop()
							If dbSeek(xFilial("STE") + ST4->T4_TIPOMAN)
								If TE_CARACTE == "P"			//	Se a Característica do Serviço for Preventiva
									
									//	Nome da Manutenção (para Manutenções Preventivas)
									dbSelectArea("STF")
									dbSetOrder(1)
									dbGoTop()
									If dbSeek(xFilial("STF") + cCodBEm + TRB2->TRB2_CODSR + TRB2->TRB2_SEQSR)
										
										cNomeMan	:=	STF->TF_NOMEMAN
										
									Endif
									
									//	Nome da Tarefa (para Manutenções Preventivas)
									dbSelectArea("ST5")
									dbSetOrder(1)
									dbGoTop()
									If dbSeek(xFilial("ST5") + TRB2->TRB2_TJBEM + TRB2->TRB2_CODSR + TRB2->TRB2_SEQSR + TRB2->TRB2_TAREF)
										
										cNomeTar :=	ST5->T5_DESCRIC
										
									Endif
								Else
									
									//	Nome da Manutenção (para Manutenções Corretivas)
									cNomeMan	:=	" MOVIMENTAÇÃO DE PNEUS "
									
									//	Nome da Tarefa (para Manutenções Corretivas)
									cNomeTar	:=	" SEM ESPECIFICAÇÃO DE TAREFA "
									
								EndIf
							Endif
						Endif
					Endif
					
					If cCodTar <> TRB2->TRB2_TAREF
						cCodTar	:=	TRB2->TRB2_TAREF
						//	Nome da Tarefa (para Manutenções Preventivas)
						dbSelectArea("ST5")
						dbSetOrder(1)
						dbGoTop()
						If dbSeek(xFilial("ST5") + TRB2->TRB2_TJBEM + TRB2->TRB2_CODSR + TRB2->TRB2_SEQSR + cCodTar)
							
							cNomeTar :=	ST5->T5_DESCRIC
							
						Else
							
							cNomeTar	:=	" SEM ESPECIFICAÇÃO DE TAREFA "
							
						Endif
					Endif
					
					//	Define Variáveis e Campos sobre o Insumo que não constam no Array
					Do Case
						Case Alltrim(TRB2->TRB2_TIPRE)	==	"P"
							
							cTipoIns	:=	" Produto     "
							
							//	Descrição do Insumo (Produto)
							dbSelectArea("SB1")
							dbSetOrder(1)
							dbGoTop()
							If dbSeek(xFilial("SB1") + TRB2->TRB2_CODIN,.T.)
								cDescIns	:=	SB1->B1_DESC
							Endif
							
						Case Alltrim(TRB2->TRB2_TIPRE)	==	"T"
							
							cTipoIns	:=	" Terceiro    "
							
							//	Descrição do Insumo (Terceiro)
							dbSelectArea("SD1")
							dbSetOrder(4)
							dbGoTop()
							If dbSeek(TRB2->TRB2_TJFIL + TRB2->TRB2_NUMSQ,.T.)
								
								If SD1->D1_DOC == TRB2->TRB2_NOTFI .And. SD1->D1_SERIE == TRB2->TRB2_SERNF
									
									dbSelectArea("SA2")
									dbSetOrder(1)
									dbGoTop()
									If dbSeek(xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA,.T.)
										
										cDescIns	:=	SA2->A2_NOME
										
									Endif
								Endif
							Endif
						Case Alltrim(TRB2->TRB2_TIPRE)	==	"F"
							
							cTipoIns	:=	" Ferramenta  "
							
							//	Descrição do Insumo (Ferramenta)
							dbSelectArea("SH4")
							dbSetOrder(1)
							dbGoTop()
							If dbSeek(xFilial("SH4") + TRB2->TRB2_CODIN,.T.)
								
								cDescIns	:=	SH4->H4_DESCRI
								
							Endif
							
						Case Alltrim(TRB2->TRB2_TIPRE)	==	"M"
							
							cTipoIns	:=	" Mão de Obra "
							
							//	Descrição do Insumo (Mão de Obra)
							dbSelectArea("ST1")
							dbSetOrder(1)
							dbGoTop()
							If dbSeek(xFilial("ST1") + TRB2->TRB2_CODIN,.T.)
								
								cDescIns	:=	ST1->T1_NOME
								
							Endif
							
					EndCase
					
					
					// *********************************************************************************************************************************
					//	Impressão dos dados das Ordens de Serviço de Movimentação de Pneus
					
					If MV_PAR12 == 2
					
						// Se novo Bem, Sem O.S. de Pneus, imprime o cabeçalho de pneus
						If MV_PAR13 == 2
							If lPrimReg	==	.T.
								If lSgTotFm
									U_Cabec("Fam")
									lPrimReg	:=	.F.
								Endif
								If lSgTotMd
									U_Cabec("Mod")
									lPrimReg	:=	.F.
								Endif
							Endif
						Endif
						If MV_PAR13 == 3
							If lPrimReg	==	.T.
								If lSgTotMd
									U_Cabec("Mod")
									lPrimReg	:=	.F.
								Endif
								If lSgTotFm
									U_Cabec("Fam")
									lPrimReg	:=	.F.
								Endif
							Endif
						Endif
						If lSCabBem		// Se o Bem não teve impresso o cabeçalho
							If lSgTotBm	.And. lSRodBem						// Se Segue imprimindo Bem, mesmo com valor Total do Custo igual a Zero
								If lOutrBem
									If MV_PAR12	==	2
										U_Rodap("Bem")
										nLinha := U_nLinha(nLinha)
										nRegBem	:=	0
										nTotBem		:=	0
										lSRodBem	:=	.F.
										lSgTotBm	:=	.F.
										lOutrBem	:=	.F.
									Endif
								Endif
							Endif
							nLinha := U_nLinha(nLinha)
							If MV_PAR12 == 2
								u_cabec("Bem")
								lSCabBem	:=	.F.
							Endif
						Endif
						//nLinha := U_nLinha(nLinha)
						If 	lPrimPne	==	.T.
							nLinha := U_nLinha(nLinha)
							u_cabec("O.S")
							lPrimPne	:=	.F.
						Endif
						
							oPrint:Line(nLinha,nColuna + 145,nLinha + 48,nColuna + 145)
							oPrint:Line(nLinha,nColuna + 280,nLinha + 48,nColuna + 280)
							oPrint:Line(nLinha,nColuna + 680,nLinha + 48,nColuna + 680)
							oPrint:Line(nLinha,nColuna + 770,nLinha + 48,nColuna + 770)
							oPrint:Line(nLinha,nColuna + 1270,nLinha + 48,nColuna + 1270)
							oPrint:Line(nLinha,nColuna + 1770,nLinha + 48,nColuna + 1770)
							oPrint:Line(nLinha,nColuna + 1990,nLinha + 48,nColuna + 1990)
							oPrint:Line(nLinha,nColuna + 2130,nLinha + 48,nColuna + 2130)
							oPrint:Line(nLinha,nColFim - 700,nLinha + 48,nColFim - 700)
							oPrint:Line(nLinha,nColFim - 510,nLinha + 48,nColFim - 510)
							oPrint:Line(nLinha,nColFim - 280,nLinha + 48,nColFim - 280)
							oPrint:Say(nLinha,nColuna + 20,cNOrdemP,oFont1,100)
							oPrint:Say(nLinha,nColuna + 150,DtoC(TRB2->TRB2_DTORD),oFont1,100)
							oPrint:Say(nLinha,nColuna + 300,SubStr(cNomServ,1,20),oFont1,100)
							oPrint:Say(nLinha,nColuna + 700,TRB2->TRB2_SEQSR,oFont1,100)
							oPrint:Say(nLinha,nColuna + 800,SubStr(cNomeMan,1,25),oFont1,100)
							oPrint:Say(nLinha,nColuna + 1275,SubStr(cNomeTar,1,25),oFont1,100)
							oPrint:Say(nLinha,nColuna + 1800,cTipoIns,oFont1,100)
							oPrint:Say(nLinha,nColuna + 2000,TRB2->TRB2_CODIN,oFont1,100)
							oPrint:Say(nLinha,nColuna + 2150,SubStr(cDescIns,1,20),oFont1,100)
							oPrint:Say(nLinha,nColFim - 700,TransForm(TRB2->TRB2_QTDIN,"@E 999,999.999"),oFont1,100)
							oPrint:Say(nLinha,nColFim - 450,TransForm(nVlItOsP,"@E 999,999,999.99"),oFont1,100)
							oPrint:Say(nLinha,nColFim - 200,TransForm(nVlTtOsP,"@E 999,999,999.99"),oFont1,100)
							U_nLinha()
						
					Endif
				Endif
			Endif
		Endif

		dbSelectArea("TRB2")
		dbSkip()
	Enddo

	// *********************************************************************************************************************************
	// *********************************************************************************************************************************
	// Informações dos Abastecimentos do Bem 
	
	dbSelectArea("TRB3")
	dbGoTop()
	cChave	:=cIndTRB3
	IndRegua("TRB3",cNomTRB3,cChave,,,"Selecionando Registros de Abastecimentos...")
	lPrimAba	:=	.T.
	While !EOF("TRB3")
		
		If cCodBem == TRB3->TRB3_TQNBM
			
			If Alltrim(cNAbaste) == Alltrim(TRB3->TRB3_NMABA)
				
				dbSkip()
				Loop
			Else
		// *********************************************************************************************************************************
				// Impressão do Rodapé para a O.S. de MAnutençãoanterior
				If MV_PAR12 == 2
					If lSgTtOsM .And. cNOrdemM <> ""		//	Se Pode imprimir as informações da O.S. de Manutenção
						// Define Rodapé para O.S. anterior
						U_Rodap("OSM")					  				// Rodapé para O.S.
						ntotOsMn	:=	0
						ntotMnt		:=	0
						lSgTtOsM	:=	.F.
						nLinha := U_nLinha(nLinha)
					EndIf
				Endif

		// *********************************************************************************************************************************
		// Impressão do Rodapé para a última O.S. de Movimentação de Pneus
				If MV_PAR12 == 2
					If lSgTtOsP .And. cNOrdemP <> ""					  			//	Se Pode imprimir as informações da O.S. de Manutenção
						// Imprime Rodapé para O.S. anterior
						U_Rodap("OSP")					  				// Rodapé para O.S.
						cNOrdemP	:=	""
						ntotOsPn	:=	0
						nTotPne		:=	0
						lSgTtOsP	:=	.F.
						nLinha := U_nLinha(nLinha)
					Endif
				Endif
		// *********************************************************************************************************************************			
            	cNAbaste	:=	TRB3->TRB3_NMABA
			Endif
		
		// *********************************************************************************************************************************
		// Cálculo dos Totais dos Abastecimentos
			
			lSgItAba	:=	.F.
			
			Do Case
				Case MV_PAR11	==	1									// Se Tipo de Custo Médio
					nVlItAba	:=	TRB3->TRB3_VALUN
					nVlTtAba	:=	TRB3->TRB3_VALTT

				Case MV_PAR11	==	2									// Se Tipo de Custo Standard
					nVlItAba	:=	TRB3->TRB3_VALST / TRB3->TRB3_QTDAB
					nVlTtAba	:=	TRB3->TRB3_VALST

				Case MV_PAR11	==	3									// Se Tipo de Custo Valor da NF de Compra
					nVlItAba	:=	TRB3->TRB3_VALCM / TRB3->TRB3_QTDAB
					nVlTtAba	:=	TRB3->TRB3_VALCM

			EndCase
			
			// Soma o Valor da O.S. às Variáveis de Totalização
			nTotAba	+=	nVlTtAba
			nTotBem	+=	nVlTtAba
			nTotMod	+=	nVlTtAba
			nTotFam	+=	nVlTtAba
			nTotGer	+=	nVlTtAba
			nTotGAb	+=	nVlTtAba
			
		//	Define Variáveis que identificam se imprime ou pula registro com valor Zero
			If MV_PAR14 == 2
				If nVlItAba > 0
					lSgItAba	:=	lSgTotAb	:=	lSgTotBm	:=	lSgTotFm	:=	lSgTotMd	:=	lSgTotGr	:=	.T.
				Endif
			Else
				lSgItAba	:=	lSgTotAb	:=	lSgTotBm	:=	lSgTotFm	:=	lSgTotMd	:=	lSgTotGr	:=	.T.
			Endif
		// *********************************************************************************************************************************
			If lSgItAba
				
				nRegGer		+=	1
				nRegFamA	+=	1
				nRegModA	+=	1
				nRegBemA	+=	1
				
				nNRegAba	+=	1
				
				If MV_PAR12 ==	2										// Se Relatório Analítico
					
		// *********************************************************************************************************************************
		//	Define Variáveis e Campos sobre o Abastecimento que não constam no Array
					
					
					// Nome do Posto
					dbSelectArea("SA2")
					dbSetOrder(1)
					dbGoTop()
					If dbSeek(xFilial("SA2") + TRB3->TRB3_POSTO + TRB3->TRB3_LOJA,.T.)
						
						cNomeFor	:=	SA2->A2_NOME
						
					Endif
                    
                    
					// Nome do Motorista
					dbSelectArea("DA4")
					dbSetOrder(1)
					dbGoTop()
					If dbSeek(xFilial("DA4") + TRB3->TRB3_MOTO,.T.)
						
						cNomeMot	:=	DA4->DA4_NOME
						
					Endif
                    
                    
					// Descrição do Combustível
					dbSelectArea("TQM")
					dbSetOrder(1)
					dbGoTop()
					If dbSeek(xFilial("TQM") + TRB3->TRB3_CDCMB,.T.)
								
						cDescCom	:=	SubStr(TQM->TQM_NOMCOM,1,3)
							
					Endif
							
				
		// ****************************************************************************************************
		//	Impressão dos dados dos Abastecimentos
					
					If MV_PAR12 == 2
                        
					// Se Novo bem, sem Abastecimentos, imprime o cabeçalho de abastecimentos
					If MV_PAR13 == 2
						If lPrimReg	==	.T.
							If lSgTotFm
								U_Cabec("Fam")
								lPrimReg	:=	.F.
							Endif
							If lSgTotMd
								U_Cabec("Mod")
								lPrimReg	:=	.F.
							Endif
						Endif
					Endif
					If MV_PAR13 == 3
						If lPrimReg	==	.T.
							If lSgTotMd
								U_Cabec("Mod")
								lPrimReg	:=	.F.
							Endif
							If lSgTotFm
								U_Cabec("Fam")
								lPrimReg	:=	.F.
							Endif
						Endif
					Endif
						If lSCabBem		// Se o Bem não teve impresso o cabeçalho
							If lSgTotBm	.And. lSRodBem						// Se Segue imprimindo Bem, mesmo com valor Total do Custo igual a Zero
								If lOutrBem
									If MV_PAR12	==	2
										U_Rodap("Bem")
										nLinha := U_nLinha(nLinha)
										nRegBem	:=	0
										nTotBem		:=	0
										lSRodBem	:=	.F.
										lSgTotBm	:=	.F.
										lOutrBem	:=	.F.
									Endif
								Endif
							Endif
							nLinha := U_nLinha(nLinha)
							If MV_PAR12 == 2
								u_cabec("Bem")
								lSCabBem	:=	.F.
							Endif
						Endif
						If lPrimAba == .T.
							nLinha := U_nLinha(nLinha)
							u_Cabec("Abs")
							lPrimAba := .F.
						Endif
						
							oPrint:Line(nLinha,nColuna + 290,nLinha + 48,nColuna + 290)
							oPrint:Line(nLinha,nColuna + 480,nLinha + 48,nColuna + 480)
							oPrint:Line(nLinha,nColuna + 620,nLinha + 48,nColuna + 620)
							oPrint:Line(nLinha,nColuna + 760,nLinha + 48,nColuna + 760)
							oPrint:Line(nLinha,nColuna + 880,nLinha + 48,nColuna + 880)
							oPrint:Line(nLinha,nColuna + 1040,nLinha + 48,nColuna + 1040)
							oPrint:Line(nLinha,nColuna + 1640,nLinha + 48,nColuna + 1640)
							oPrint:Line(nLinha,nColuna + 1770,nLinha + 48,nColuna + 1770)
							oPrint:Line(nLinha,nColuna + 1880,nLinha + 48,nColuna + 1880)
							oPrint:Line(nLinha,nColuna + 2650,nLinha + 48,nColuna + 2650)
							oPrint:Line(nLinha,nColuna + 2750,nLinha + 48,nColuna + 2750)
							oPrint:Line(nLinha,nColFim - 510,nLinha + 48,nColFim - 510)
							oPrint:Line(nLinha,nColFim - 280,nLinha + 48,nColFim - 280)
							oPrint:Say(nLinha,nColuna + 20,cNAbaste,oFont1,100)
							oPrint:Say(nLinha,nColuna + 320,DtoC(StoD(TRB3->TRB3_DTABA)),oFont1,100)
							oPrint:Say(nLinha,nColuna + 430,TransForm(TRB3->TRB3_QTDAB,"@E 999,999,999.99"),oFont1,100)
							oPrint:Say(nLinha,nColuna + 600,TransForm(TRB3->TRB3_ODOM,"@E 999,999,999"),oFont1,100)
							oPrint:Say(nLinha,nColuna + 780,cDescCom,oFont1,100)
							oPrint:Say(nLinha,nColuna + 900,TRB3->TRB3_MOTO,oFont1,100)
							oPrint:Say(nLinha,nColuna + 1060,cNomeMot,oFont1,100)
							oPrint:Say(nLinha,nColuna + 1660,TRB3->TRB3_POSTO,oFont1,100)
							oPrint:Say(nLinha,nColuna + 1810,TRB3->TRB3_LOJA,oFont1,100)
							oPrint:Say(nLinha,nColuna + 1900,SubStr(cNomeFor,1,40),oFont1,100)
							oPrint:Say(nLinha,nColuna + 2670,TRB3->TRB3_TANQ,oFont1,100)
							oPrint:Say(nLinha,nColuna + 2770,TRB3->TRB3_BOMBA,oFont1,100)
							oPrint:Say(nLinha,nColFim - 450,TransForm(nVlItAba,"@E 999,999,999.999"),oFont1,100)
							oPrint:Say(nLinha,nColFim - 200,TransForm(nVlTtAba,"@E 999,999,999.99"),oFont1,100)
							nLinha := U_nLinha(nLinha)
						
					Endif
				Endif
			Endif
		Endif
		
		dbSelectArea("TRB3")
		dbSkip()
	Enddo

	// ***********************************************************************************************************
	// ***********************************************************************************************************
	// Impressão do Rodapé para abastecimentos do Bem
	If MV_PAR12 == 2
		If lSgItAba .And. cNAbaste <> ""												//Se Pode imprimir valor Zero
			// Define Rodapé para O.S. anterior
			U_Rodap("Aba")											  				// Rodapé para Abastecimento
			cNAbaste	:=	""
			nTotAba		:=	0
			nNRegAba	:=	0
			nLinha := U_nLinha(nLinha)
		Else
			cNAbaste	:=	""
		Endif
	Endif
	// ***********************************************************************************************************
	// ***********************************************************************************************************

	
	If nRegFamM		>	0	.Or.	nRegFamP	>	0	.Or.	nRegFamA	>	0
		IF MV_PAR12	==	2
			nRegFam		:=	1
		Endif
		nRegFamM	:=	nRegFamP	:=	nRegFamA	:=	0
	Endif
		
	If nRegModM		>	0	.Or.	nRegModP	>	0	.Or.	nRegModA	>	0	
		If MV_PAR12	==	2
			nRegMod	:=	1
		Endif
		RegModM		:=	nRegModP	:=	nRegModA	:=	0	
	Endif
		
	If nRegBemM		>	0	.Or.	nRegBemP	>	0	.Or.	nRegBemA	>	0
		If MV_PAR12	== 2
			nRegBem		:=	1
		Endif
		nRegBemM	:=	nRegBemP	:=	nRegBemA	:=	0
	EndIf
	
	If nTotBem > 0 .And. MV_PAR12 == 2	.And. nRegBem == 1
		lSgTotBm	:=	.T.
	Endif
	If nTotMod > 0 .And. MV_PAR12 == 2 .And. nRegMod == 1
		lSgTotMd	:=	.T.
	Endif
	If nTotFam > 0 .And. MV_PAR12 == 2 .And. nRegFam == 1
		lSgTotFm	:=	.T.
	Endif

	nNRegMnt	:=	0
	nNRegPne	:=	0
	
	dbSelectArea("TRB")
	dbSkip()
Enddo

If cCodBem1 <> cCodBem	.And. !lPrimReg//.And. ! Empty(cCodBem1)
	cCodBem1	:=	cCodBem
	cNomBem1	:=	cNOmeBem
	lOutrBem	:=	.T.
Endif

// ***************************************************************************************************************
// ***************************************************************************************************************
// ***************************************************************************************************************
// Impressão dos dados do último Bem do Relatório Sintético


If MV_PAR12 == 1
	If MV_PAR14	==	2
		if lOutrBem .And. ! Empty(cCodBem1)
			cCodBem1	:=	cCodBem
			cNomBem1	:=	cNOmeBem
			if nTotBem	>	0
			
					Oprint:Say(nLinha,nColuna + 20,cCodBem1,oFont1,900)
					Oprint:Say(nLinha,nColFim - 2150,cNomBem1,oFont3,900)
					Oprint:Say(nLinha,nColFim - 1320,TransForm(nTotMan,"@E 9,999,999,999.99"),oFont1,900)
					Oprint:Say(nLinha,nColFim - 990,TransForm(nTotPne,"@E 9,999,999,999.99"),oFont1,900)
					Oprint:Say(nLinha,nColFim - 610,TransForm(nTotAba,"@E 9,999,999,999.99"),oFont1,900)
					Oprint:Say(nLinha,nColFim - 280,TransForm(nTotBem,"@E 9,999,999,999.99"),oFont1,900)
					nLinha := U_nLinha(nLinha)
			
				nTotMan	:=	0
				nTotPne	:=	0
				nTotAba	:=	0
				nTotBem	:=	0
			Endif
		Endif
	Else
		if lOutrBem .And. ! Empty(cCodBem1)
			cCodBem1	:=	cCodBem
			cNomBem1	:=	cNomeBem

				Oprint:Say(nLinha,nColuna + 20,cCodBem1,oFont1,900)
				Oprint:Say(nLinha,nColFim - 2050,cNomBem1,oFont3,900)
				Oprint:Say(nLinha,nColFim - 1320,TransForm(nTotMan,"@E 9,999,999,999.99"),oFont1,900)
				Oprint:Say(nLinha,nColFim - 990,TransForm(nTotPne,"@E 9,999,999,999.99"),oFont1,900)
				Oprint:Say(nLinha,nColFim - 610,TransForm(nTotAba,"@E 9,999,999,999.99"),oFont1,900)
				Oprint:Say(nLinha,nColFim - 280,TransForm(nTotBem,"@E 9,999,999,999.99"),oFont1,900)
				nLinha := U_nLinha(nLinha)

			nTotMan	:=	0
			nTotPne	:=	0
			nTotAba	:=	0
			nTotBem	:=	0
		Endif
	Endif
Endif
// ***************************************************************************************************************
// ***************************************************************************************************************
// ***************************************************************************************************************

// Impressão do Rodapé para o último Bem do Relatório analítico
If lSgTotBm								// Se Segue imprimindo Bem, mesmo com valor Total do Custo igual a Zero
	U_Rodap("Bem")
	nLinha := U_nLinha(nLinha)
	nRegBem	:=	0
Endif

// ***************************************************************************************************************
// ***************************************************************************************************************
If MV_PAR13 == 2
// Impressão do Rodapé para o Modelo
	If lSgTotMd						// Se Segue imprimindo Modelo anterior, mesmo com valor Total Zero
	U_Rodap("Mod")
		nLinha := U_nLinha(nLinha)
		nRegMod	:=	0
	Endif

// ***************************************************************************************************************
// ***************************************************************************************************************
// Impressão do Rodapé para a Família
	If lSgTotFm					  		// Se Segue imprimindo Família anterior, mesmo com valor Total Zero
									
		nLinha := U_nLinha(nLinha)
		U_Rodap("Fam")
		nLinha := U_nLinha(nLinha)
		nLinha := U_nLinha(nLinha)
		nRegFam	:=	0
	Endif
Endif

If MV_PAR13 == 3
// ***************************************************************************************************************
// ***************************************************************************************************************
// Impressão do Rodapé para a Família
	If lSgTotFm					  		// Se Segue imprimindo Família anterior, mesmo com valor Total Zero
									
		nLinha := U_nLinha(nLinha)
		U_Rodap("Fam")
		nLinha := U_nLinha(nLinha)
		nLinha := U_nLinha(nLinha) 
		nRegFam	:=	0
	Endif

// ***************************************************************************************************************
// ***************************************************************************************************************
// Impressão do Rodapé para o Modelo
	If lSgTotMd						// Se Segue imprimindo Modelo anterior, mesmo com valor Total Zero
		U_Rodap("Mod")
		nLinha := U_nLinha(nLinha)
		nRegMod	:=	0
	Endif
Endif



// ***************************************************************************************************************
// ***************************************************************************************************************
// Impressão do Rodapé do Relatório
If MV_PAR12	==	1				   		//	Se é Relatório Sintético
	If lSgTotGr					  		// Se Segue imprimindo o Final do Relatório, mesmo com valor Total Zero
		nLinha	:=	nLinFim - 150
		nLinha := nLinha + 50

			oPrint:Line(nLinha + 10,ncoluna,nLinha + 10,nColFim - 10)
			nLinha := nLinha + 50
			oPrint:Say(nLinha - 10,nColFim - 1360,TransForm(nTotGMn,"@E 99,999,999,999.99"),oFont1,1400)
			oPrint:Say(nLinha - 10,nColFim - 1030,TransForm(nTotGPn,"@E 99,999,999,999.99"),oFont1,1400)
			oPrint:Say(nLinha - 10,nColFim - 640,TransForm(nTotGAb,"@E 99,999,999,999.99"),oFont1,1400)
			oPrint:Say(nLinha - 10,nColFim - 300,TransForm(nTotGer,"@E 99,999,999,999.99"),oFont1,1400)
			nLinha := nLinha + 50     	
			oPrint:Line(nLinha,ncoluna,nLinha,nColFim - 10)

	Endif
Else									//	Se é Relatório Analítico
	If lSgTotGr					  		// Se Segue imprimindo o Final do Relatório, mesmo com valor Total Zero
		nLinha	:=	nLinFim - 150
		nLinha := nLinha + 50

			oPrint:Line(nLinha + 10,ncoluna,nLinha + 10,nColFim)
			nLinha := nLinha + 50     	
			oPrint:Say(nLinha - 10,nColFim - 2700,"Total Mnt : ",oFont2,1400)
			oPrint:Say(nLinha - 10,nColFim - 2500,TransForm(nTotGMn,"@E 99,999,999,999.99"),oFont1,1400)
			oPrint:Say(nLinha - 10,nColFim - 2000,"Total Pne : ",oFont2,1400)
			oPrint:Say(nLinha - 10,nColFim - 1800,TransForm(nTotGPn,"@E 99,999,999,999.99"),oFont1,1400)
			oPrint:Say(nLinha - 10,nColFim - 1300,"Total Aba : ",oFont2,1400)
			oPrint:Say(nLinha - 10,nColFim - 1100,TransForm(nTotGAb,"@E 99,999,999,999.99"),oFont1,1400)		
			oPrint:Say(nLinha - 10,nColFim - 500,"Total Geral : ",oFont2,1400)
			oPrint:Say(nLinha - 10,nColFim - 300,TransForm(nTotGer,"@E 99,999,999,999.99"),oFont1,1400)
			nLinha := nLinha + 50     	
			oPrint:Line(nLinha,ncoluna,nLinha,nColFim) 

	Endif
Endif




// Apresenta o Relatório para o usuário ou imprime
	oPrint:EndPage()   
	Set Filter To
	//Set device to Screen
	If aReturn[5] == 1
		SET PRINTER TO
		oPrint:Preview()
	Else
		oPrint:Print() 
	Endif



MS_FLUSH()

oPrint:ResetPrinter()

Return           

// ***************************************************************************************************************
// ***************************************************************************************************************
// **********************************  Função para Incrementar a Linha *******************************************
// ***************************************************************************************************************
// ***************************************************************************************************************
User Function nLinha(_nLinha)//,cTpCb_Rd)
local	_nLinha		:=	_nLinha
local	cTpCb_Rd	:=	""//cTpCb_Rd
If _nLinha == Nil
	_nLinha	:=	nLinha
Endif

nLinha	:=	_nLinha + 50
If nLinha > (nTotlin - 150)
	m_Pag	+= 1
	
		oPrint:EndPage()
		oPrint:StartPage()
		

		nLinha	:=	10
			
		// Cabeçalho padrão
		
		oPrint:Line(nLinha + 10,nColuna,nLinha + 10,nColFim - 10) //Linha Hizontal
		
		If File("\System\LGRL"+cEmpresa+cXFil+".BMP")
			oPrint:SayBitMap(nLinha + 20,nColuna + 10,"\System\LGRL"+cEmpresa+cXFil+".BMP",242,070)
		ElseIf File("\System\LGRL"+cEmpresa+".BMP")	
			oPrint:SayBitMap(nLinha + 20,nColuna + 10,"\System\LGRL"+cEmpresa+".BMP",242,070)
		EndIf  
	
		oPrint:Say(nLinha + 20,nColFim - 220,"FOLHA :       "+TransForm(m_pag,"@E 999"),oFont4)
		oPrint:Say(nLinha + 70,nColFim - 220,"DATA : "+DtoC(dData),oFont4)
		oPrint:Say(nLinha + 120,nColFim - 220,"HORA :    "+SubStr(cHora,1,5),oFont4)
		oPrint:Say(nLinha + 090,nColuna + 10,"PROTHEUS/U_STMNR01",oFont4)
		oPrint:Say(nLinha + 080,nColuna + ((nColFim/2) - 300),cTitulo,oFont5,2000,CLR_HGRAY)
  		nLinha := nLinha+130
		
		oPrint:Say(nLinha,nColuna + 10,"EMPRESA: " + cNomeEmp,oFont4)
//		oPrint:Say(nLinha,nColuna + 220," / " + "FILIAL: " + cXFil,oFont4)
		oPrint:Line(nLinha + 40,nColuna,nLinha + 40,nColFim - 10) //Linha Hizontal
		nLinha := nLinha+130
		
	   	oPrint:Box(nLinha,nColuna,nLinFim,nColFim - 10)							//	Moldura da Página
		
		U_Cabec("NPg")
		
	
Endif

return(nLinha)

// ***************************************************************************************************************
// ***************************************************************************************************************
// **********************************  Função para Imprimir o Cabeçalho*******************************************
// ******
// *********************************************************************************************************
// ***************************************************************************************************************
User Function Cabec(cCab)

Local _cCab	:=	cCab

If MV_PAR12 == 1
	
	   	oPrint:Line(nLinha,nColFim - 2100,nLinFim - 10,nColFim - 2100)
	   	oPrint:Line(nLinha,nColFim - 1350,nLinFim - 10,nColFim - 1350)
	   	oPrint:Line(nLinha,nColFim - 1040,nLinFim - 10,nColFim - 1040)
	   	oPrint:Line(nLinha,nColFim - 660,nLinFim - 10,nColFim - 660)
	   	oPrint:Line(nLinha,nColFim - 330,nLinFim - 10,nColFim - 330)
	   	oPrint:Line(nLinha,nColuna + 20,nLinha,nColFim - 10)
	   	nLinha := U_nLinha(nLinha - 20)//,"Ger")
		oPrint:Say(nLinha,nColuna + 20,"BEM",oFont2)
		oPrint:Say(nLinha,nColFim - 2000,"NOME DO BEM",oFont2)
		oPrint:Say(nLinha,nColFim - 1320,"CUSTO MNT",oFont2)
		oPrint:Say(nLinha,nColFim - 990,"CUSTO PNEUS",oFont2)
		oPrint:Say(nLinha,nColFim - 610,"CUSTO ABAST",oFont2)
		oPrint:Say(nLinha,nColFim - 280,"CUSTO TOTAL",oFont2)
	   	nLinha := U_nLinha(nLinha + 10)//,"Ger")
	   	oPrint:Line(nLinha,nColuna + 20,nLinha,nColFim - 10)
	   	nLinha := U_nLinha(nLinha)//,"Ger")
	
Else
	Do Case
		Case _cCab == "NPg"

		Case _cCab == "Bem"
	
				oPrint:Line(nLinha,nColuna + 20,nLinha,nColFim - 10)
			   	oPrint:Say(nLinha,nColuna + 20,"BEM",oFont2)
			   	oPrint:Say(nLinha,nColuna + 100,cCodBem,oFont2)
			   	oPrint:Say(nLinha,nColuna + 500,cNomeBem,oFont2)
			   	U_nLinha()
	
		Case _cCab == "Fam"
			dbSelectArea("ST6")
			dbSetOrder(1)
			If dbSeek(xFilial("ST6") + cCodFami,.T.)
				cNomeFam	:=	ST6->T6_NOME
			Else
				cNomeFam	:=	"FAMÍLIA NÃO CADASTRADA"
			Endif
	
				oPrint:Line(nLinha - 02,nColuna + 10,nLinha - 02,nColFim - 10)
				oPrint:Line(nLinha,nColuna + 10,nLinha,nColFim - 10)
				oPrint:Say(nLinha,nColuna + 20,"FAMÍLIA",oFont2)
			   	oPrint:Say(nLinha,nColuna + 200,cCodFami,oFont2)
			   	oPrint:Say(nLinha,nColuna + 500,cNomeFam,oFont2)
			   	u_nLinha()
	
		Case _cCab == "Mod"
			dbSelectArea("TQR")
			dbSetOrder(1)
			dbGoTop()
			If dbSeek(xFilial("TQR") + cTipMod,.T.)
				cNomeMod	:=	TQR->TQR_DESMOD
			Else
				cNomeMod	:=	"MODELO NÃO CADASTRADO"
			Endif
	
				oPrint:Line(nLinha - 02,nColuna + 10,nLinha - 02,nColFim - 10)
				oPrint:Line(nLinha,nColuna + 10,nLinha,nColFim - 10)
				oPrint:Say(nLinha,nColuna + 20,"MODELO",oFont2)
			   	oPrint:Say(nLinha,nColuna + 200,cTipMod,oFont2)
			   	oPrint:Say(nLinha,nColuna + 500,cNomeMod,oFont2)
			   	u_nLinha()
	
		Case _cCab == "O.S"
	
				oPrint:Line(nLinha - 10,nColuna + 10,nLinha - 10,nColFim - 10)
				oPrint:Say(nLinha,((nColFim - (nColuna + 190))/2) ,"ORDENS DE SERVIÇO",oFont2)
				u_nLinha()
				oPrint:Say(nLinha,nColuna + 10,"ORDEM",oFont1)
				oPrint:Line(nLinha,nColuna + 145,nLinha + 48,nColuna + 145)
				oPrint:Say(nLinha,nColuna + 180,"DATA",oFont1)
				oPrint:Line(nLinha,nColuna + 280,nLinha + 48,nColuna + 280)
				oPrint:Say(nLinha,nColuna + 400,"SERVIÇO",oFont1)
				oPrint:Line(nLinha,nColuna + 680,nLinha + 48,nColuna + 680)
				oPrint:Say(nLinha,nColuna + 700,"SEQ",oFont1)
				oPrint:Line(nLinha,nColuna + 770,nLinha + 48,nColuna + 770)
				oPrint:Say(nLinha,nColuna + 900,"NOME MANUTENÇÃO",oFont1)
				oPrint:Line(nLinha,nColuna + 1270,nLinha + 48,nColuna + 1270)
				oPrint:Say(nLinha,nColuna + 1400,"TAREFA",oFont1)
				oPrint:Line(nLinha,nColuna + 1770,nLinha + 48,nColuna + 1770)
				oPrint:Say(nLinha,nColuna + 1790,"TP. INSUMO",oFont1)
				oPrint:Line(nLinha,nColuna + 1990,nLinha + 48,nColuna + 1990)
				oPrint:Say(nLinha,nColuna + 2000,"CODIGO",oFont1)
				oPrint:Line(nLinha,nColuna + 2130,nLinha + 48,nColuna + 2130)
				oPrint:Say(nLinha,nColuna + 2300,"DESCRIÇÃO",oFont1)
				oPrint:Line(nLinha,nColFim - 700,nLinha + 48,nColFim - 700)
				oPrint:Say(nLinha,nColFim - 680,"QUANT.",oFont1)
				oPrint:Line(nLinha,nColFim - 510,nLinha + 48,nColFim - 510)
				oPrint:Say(nLinha,nColFim - 480,"VLR. UNIT.",oFont1)
				oPrint:Line(nLinha,nColFim - 280,nLinha + 48,nColFim - 280)
				oPrint:Say(nLinha,nColFim - 240,"VLR. TOTAL",oFont1)
				u_nLinha()
	
		Case _cCab == "Abs"

				oPrint:Line(nLinha - 10,nColuna + 10,nLinha - 10,nColFim - 10)
				oPrint:Say(nLinha,((nColFim - (nColuna + 140))/2) ,"ABASTECIMENTOS",oFont2)
				u_nLinha()
				oPrint:Say(nLinha,nColuna + 20,"NUM. ABAST.",oFont1)
				oPrint:Line(nLinha,nColuna + 290,nLinha + 48,nColuna + 290)
				oPrint:Say(nLinha,nColuna + 350,"DATA",oFont1)
				oPrint:Line(nLinha,nColuna + 480,nLinha + 48,nColuna + 480)
				oPrint:Say(nLinha,nColuna + 500,"QUANT.",oFont1)
				oPrint:Line(nLinha,nColuna + 620,nLinha + 48,nColuna + 620)
				oPrint:Say(nLinha,nColuna + 650,"KM",oFont1)
				oPrint:Line(nLinha,nColuna + 760,nLinha + 48,nColuna + 760)
				oPrint:Say(nLinha,nColuna + 770,"COMB.",oFont1)
				oPrint:Line(nLinha,nColuna + 880,nLinha + 48,nColuna + 880)
				oPrint:Say(nLinha,nColuna + 900,"MOT.",oFont1)
				oPrint:Line(nLinha,nColuna + 1040,nLinha + 48,nColuna + 1040)
				oPrint:Say(nLinha,nColuna + 1240,"NOME",oFont1)
				oPrint:Line(nLinha,nColuna + 1640,nLinha + 48,nColuna + 1640)
				oPrint:Say(nLinha,nColuna + 1660,"POSTO",oFont1)
				oPrint:Line(nLinha,nColuna + 1770,nLinha + 48,nColuna + 1770)
				oPrint:Say(nLinha,nColuna + 1790,"LOJA",oFont1)
				oPrint:Line(nLinha,nColuna + 1880,nLinha + 48,nColuna + 1880)
				oPrint:Say(nLinha,nColuna + 2200,"NOME",oFont1)
				oPrint:Line(nLinha,nColuna + 2650,nLinha + 48,nColuna + 2650)
				oPrint:Say(nLinha,nColuna + 2670,"TNQ",oFont1)
				oPrint:Line(nLinha,nColuna + 2750,nLinha + 48,nColuna + 2750)
				oPrint:Say(nLinha,nColuna + 2770,"BMB",oFont1)
				oPrint:Line(nLinha,nColFim - 510,nLinha + 48,nColFim - 510)
				oPrint:Say(nLinha,nColFim - 480,"VLR. UNIT.",oFont1)
				oPrint:Line(nLinha,nColFim - 280,nLinha + 48,nColFim - 280)
				oPrint:Say(nLinha,nColFim - 240,"VLR. TOTAL",oFont1)
				u_nLinha()
	
	End Case
Endif

return

// ***************************************************************************************************************
// ***************************************************************************************************************
// **********************************  Função para Imprimir o Rodapé**********************************************
// ***************************************************************************************************************
// ***************************************************************************************************************
User Function Rodap(cRod)

Local _cRod := cRod

If MV_PAR12 == 1
	Do Case
		Case MV_PAR13 == 1
		
		Case MV_PAR13 == 2
		
		Case MV_PAR13 == 3
		
	End Case
Else
	Do Case
		Case cRod == "OSM"
			
				U_nLinha()
				oPrint:Say(nLinha,nColuna + 20,"Total O.S.",oFont2)
				oPrint:Say(nLinha,nColuna + 250,Replicate("-",300),oFont1)
				oPrint:Say(nLinha,nColFim - 200,TransForm(nTotOsMn,"@E 999,999,999.99"),oFont1)
			
		Case cRod == "OSP"
			
				U_nLinha()
				oPrint:Say(nLinha,nColuna + 20,"Total O.S.",oFont2)
				oPrint:Say(nLinha,nColuna + 250,Replicate("-",300),oFont1)
				oPrint:Say(nLinha,nColFim - 200,TransForm(nTotOsPn,"@E 999,999,999.99"),oFont1)
			
		Case cRod == "Aba"
			
				U_nLinha()
				oPrint:Say(nLinha,nColuna + 20,"Total Abast",oFont2)
				oPrint:Say(nLinha,nColuna + 250,Replicate("-",300),oFont1)
				oPrint:Say(nLinha,nColFim - 200,TransForm(nTotAba,"@E 999,999,999.99"),oFont1)
			
		Case cRod == "Bem"
			
				U_nLinha()
				oPrint:Say(nLinha,nColuna + 20,"Total Bem",oFont2)
				oPrint:Say(nLinha,nColuna + 250,cCodBem1,oFont2)
				oPrint:Say(nLinha,nColuna + 400,Replicate("-",300),oFont1)
				oPrint:Say(nLinha,nColFim - 200,TransForm(nTotBem,"@E 999,999,999.99"),oFont1)
				u_nLinha()
				oPrint:Line(nLinha,nColuna + 10,nLinha,nColfim - 10)
				u_nLinha()
			
		Case cRod == "Fam"
			
				oPrint:Say(nLinha,nColuna + 20,"Total Família",oFont2)
				oPrint:Say(nLinha,nColuna + 250,cCodFami,oFont2)
				oPrint:Say(nLinha,nColuna + 400,Replicate("-",300),oFont1)
				oPrint:Say(nLinha,nColFim - 200,TransForm(nTotFam,"@E 999,999,999.99"),oFont1)
				u_nLinha()
				oPrint:Line(nLinha - 02,nColuna + 10,nLinha - 02,nColFim - 10)
				oPrint:Line(nLinha,nColuna + 10,nLinha,nColfim - 10)
				u_nLinha()
			
		Case cRod == "Mod"
			
				oPrint:Say(nLinha,nColuna + 20,"Total Modelo.",oFont2)
				oPrint:Say(nLinha,nColuna + 250,cTipMod,oFont2)
				oPrint:Say(nLinha,nColuna + 400,Replicate("-",300),oFont1)
				oPrint:Say(nLinha,nColFim - 200,TransForm(nTotMod,"@E 999,999,999.99"),oFont1)
				u_nLinha()
				oPrint:Line(nLinha - 02,nColuna + 10,nLinha - 02,nColFim - 10)
				oPrint:Line(nLinha,nColuna + 10,nLinha,nColfim - 10)
				u_nLinha()
			
	End Case
Endif

return

// ***************************************************************************************************************
// ***************************************************************************************************************
// ***************************************  Valida Perguntas no SX1 *********************************************
// ***************************************************************************************************************
// ***************************************************************************************************************

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j
Local nTmARegs := 0
If nTmARegs == 0
	AADD(aRegs,{cPerg,"01"})
	AADD(aRegs,{cPerg,"02"})
	AADD(aRegs,{cPerg,"03"})
	AADD(aRegs,{cPerg,"04"})
	AADD(aRegs,{cPerg,"05"})
	AADD(aRegs,{cPerg,"06"})
	AADD(aRegs,{cPerg,"07"})  
	AADD(aRegs,{cPerg,"08"})
	AADD(aRegs,{cPerg,"09"})  
	AADD(aRegs,{cPerg,"10"})  
	AADD(aRegs,{cPerg,"11"})  
	AADD(aRegs,{cPerg,"12"})  
	AADD(aRegs,{cPerg,"13"})  
	AADD(aRegs,{cPerg,"14"})  
	AADD(aRegs,{cPerg,"15"})  
	AADD(aRegs,{cPerg,"16"})  
	nTmARegs ++
Endif

For i:=1 to Len(aRegs)
	dbSelectArea("SX1")
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek(cPerg+aRegs[i,2])   
		RecLock("SX1",.T.)	
		cIdMv:= aRegs[i,1]+aRegs[i,2] 
		U_FPutSx1(cIdMv)    
		MsUnlock()		
		cIdMv:=""
	Endif
Next

dbSelectArea(_sAlias)

Return  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Inclui Perguntas no SX1                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

User Function FPutSx1(cIdMv)
Local aHelpPor 	:= {}
Local aHelpEsp 	:= {}              
Local aHelpIng 	:= {}
Local _cPerg		:= SubStr(cIdMv,1,8)
Local cStringP   := ""  // texto em portugues
Local cStringE   := ""	// texto em espanhol
Local cStringI   := ""  // texto em ingles


Do Case
	Case Substr(cIdMv,9,2) == "01"
		// incluindo Perguntas De/Até Filial
		Aadd( aHelpPor, "Informe a Filial inicial para filtro " )
		Aadd( aHelpPor, "das movimentações.                       " )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Da Filial"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"01",cStringP,cStringE,cStringI,"mv_ch1","C",6,0,0,"G","","SM0","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
		
	Case Substr(cIdMv,9,2) == "02"
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe a Filial final para filtro " )
		Aadd( aHelpPor, "das movimentações.                       " )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Até a Filial"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"02",cStringP,cStringE,cStringI,"mv_ch2","C",6,0,0,"G","","SM0","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
		
	Case Substr(cIdMv,9,2) == "03"
		// incluindo Perguntas De/Até Data
		
		Aadd( aHelpPor, "Informe a data inicial para filtro das " )
		Aadd( aHelpPor, "movimentações.            			" )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Da a Data"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"03",cStringP,cStringE,cStringI,"mv_ch3","D",8,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)


	Case Substr(cIdMv,9,2) == "04"
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe a data final para filtro das " )
		Aadd( aHelpPor, "movimentações.            			" )
		aHelpIng := aHelpEsp := aHelpPor

		
		cStringP := "Até a Data"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"04",cStringP,cStringE,cStringI,"mv_ch4","D",8,0,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
		
		

	Case Substr(cIdMv,9,2) == "05"
		// incluindo Perguntas De/Até Bem
		
		Aadd( aHelpPor, "Informe o Bem inicial para filtro " )
		Aadd( aHelpPor, "das movimentações.         " )
		aHelpIng := aHelpEsp := aHelpPor

		
		cStringP := "Do Bem"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"05",cStringP,cStringE,cStringI,"mv_ch5","C",15,0,0,"G","","ST9","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
		
	Case Substr(cIdMv,9,2) == "06"

		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Bem final para filtro " )
		Aadd( aHelpPor, "das movimentações.         " )
		aHelpIng := aHelpEsp := aHelpPor

		cStringP := "Até o Bem"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"06",cStringP,cStringE,cStringI,"mv_ch6","C",15,0,0,"G","","ST9","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)

	Case Substr(cIdMv,9,2) == "07"
		// incluindo pergunta Da Família
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Código da Família ")
		Aadd( aHelpPor, "inicial para Filtro das " )
		Aadd( aHelpPor, "movimentações" )		
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Da Operação"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"07",cStringP,cStringE,cStringI,"mv_ch7","C",3,0,0,"G","","TSZ","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)

	Case Substr(cIdMv,9,2) == "08"
		// incluindo pergunta Até a Família
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Código da Família ")
		Aadd( aHelpPor, "final para Filtro das " )
		Aadd( aHelpPor, "movimentações" )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Até a Operação"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"08",cStringP,cStringE,cStringI,"mv_ch8","C",3,0,0,"G","","TSZ","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
	
	Case Substr(cIdMv,9,2) == "09"
		// incluindo pergunta Do Modelo
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Código do Modelo ")
		Aadd( aHelpPor, "inicial para Filtro das " )
		Aadd( aHelpPor, "movimentações" )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Do Modelo"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"09",cStringP,cStringE,cStringI,"mv_ch9","C",10,0,0,"G","","TQR","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
	
	Case Substr(cIdMv,9,2) == "10"
		// incluindo pergunta Até o Modelo
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Código do Modelo ")
		Aadd( aHelpPor, "Final para Filtro das " )
		Aadd( aHelpPor, "movimentações" )
		
		cStringP := "Até o Modelo"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"10",cStringP,cStringE,cStringI,"mv_cha","C",10,0,0,"G","","TQR","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
	
	Case Substr(cIdMv,9,2) == "11"
		// incluindo pergunta Tipo de Custo
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o tipo de custo ")
		Aadd( aHelpPor, "a ser considerado." )
		Aadd( aHelpPor, "Médio, Standard ou Valor da NF de Compra." )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Tipo Custo"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"11",cStringP,cStringE,cStringI,"mv_chb","C",1,0,0,"C","","","","","mv_par11","Medio","Medio","Medio","1","Standard","Standard","Standard","Valor Compra","Valor Compra","Valor Compra","","","","","","",aHelpPor,aHelpIng,aHelpEsp)

	Case Substr(cIdMv,9,2) == "12"	
	// incluindo pergunta Tipo Relatório: Sintético ou Analítico
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o tipo de Relatório ")
		Aadd( aHelpPor, "Sintético (resumido) " )
		Aadd( aHelpPor, "ou Analítico (detalhado)." )		
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Tipo Relatórios"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"12",cStringP,cStringE,cStringI,"mv_chc","C",1,0,0,"C","","","","","mv_par12","Sintético","Sintético","Sintético","1","Analítico","Analítico","Analítico","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)

	Case Substr(cIdMv,9,2) == "13"
		// incluindo pergunta Tipo de Agrupamento / Totalização
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o tipo de Agrupamento ")
		Aadd( aHelpPor, "e Totalização desejados: Bem, " )
		Aadd( aHelpPor, "Família/Modelo/Bem ou Modelo/Família/Bem." )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Agrupa/Totaliza Por?"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"13",cStringP,cStringE,cStringI,"mv_chd","C",1,0,0,"C","","","","","mv_par13","Bem","Bem","Bem","1","Fami,Mod,Bem","Fami,Mod,Bem","Fami,Mod,Bem","Mod,Fami,Bem","Mod,Fami,Bem","Mod,Fami,Bem","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
	
	Case Substr(cIdMv,9,2) == "14"
		// incluindo pergunta Mostra Valor Zero ? Sim ou Não
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe 'Sim' para Apresentar ")
		Aadd( aHelpPor, "registro com valor zero " )
		Aadd( aHelpPor, "ou 'Não' para não apresentar zeros." )		
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Mostra Valor Zero?"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"14",cStringP,cStringE,cStringI,"mv_che","C",1,0,0,"C","","","","","mv_par14","Sim","Sim","Sim","2","Não","Não","Não","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)



	Case Substr(cIdMv,9,2) == "15"
		// incluindo pergunta Do Centro de Custos
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Centro de Custos")
		Aadd( aHelpPor, "inicial para Filtro das " )
		Aadd( aHelpPor, "movimentações" )
		aHelpIng := aHelpEsp := aHelpPor
		
		cStringP := "Do Centro de Custos"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"15",cStringP,cStringE,cStringI,"mv_chf","C",09,0,0,"G","","CTT","","","mv_par15","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
	
	Case Substr(cIdMv,9,2) == "16"
		// incluindo pergunta Até o Centro de Custos
		aHelpPor :={}
		aHelpIng :={}
		aHelpEsp :={}
		Aadd( aHelpPor, "Informe o Centro de Custos ")
		Aadd( aHelpPor, "Final para Filtro das " )
		Aadd( aHelpPor, "movimentações" )
		
		cStringP := "Até o Centro de Custos"
		cStringE := cStringP + " - ESP"
		cStringI := cStringP + " - ING"
		
		PutSx1(_cPerg,"16",cStringP,cStringE,cStringI,"mv_chg","C",09,0,0,"G","","CTT","","","mv_par16","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp)
	



End Case
		
Return
