#INCLUDE "FINR130.CH"
#INCLUDE "rwmake.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FINR130	³ Autor ³ Paulo Boschetti		³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Posi‡„o dos Titulos a Receber							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR130(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Compatibilizado com a versão 8.11 em 25/07/2005 por Marcelo Colato. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Compatibilizado com a versão 10.1 em 15/05/08 por Marcelo Colato. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
USER FUNCTION FINR130C()
Local cDesc1	:= "Imprime a posi‡„o dos titulos a receber relativo a data ba-"
Local cDesc2	:= "se do sistema."
Local cDesc3	:= ""
Local wnrel		:= ""
Local cString	:= "SE1"
Local nRegEmp	:= SM0->(RecNo())
Local _aPerg	:= {}
Private titulo		:= ""
Private cabec1		:= ""
Private cabec2		:= ""
Private aLinha		:= {}
Private aReturn		:= {"Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private cPerg		:= "FIN13C"
Private nJuros		:= 0
Private nLastKey	:= 0
Private nomeprog	:= "FINR13C"
Private tamanho		:= "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := "Posicao dos Titulos a Receber"
cabec1 := "Codigo Nome do Cliente      Prf-Numero      TP  Natureza    Data de    Vencto     Vencto    Bco Vlr. Original |     Titulos " + ;
"Vencidos        | Titulos a Vencer | Num             Vlr.juros ou  Dias   Historico"
cabec2 := "                            Parcela                         Emissao    Titulo      Real                       |  Vlr Nominal   " + ;
"Vlr Corrig.  |   Valor Nominal  | Banco            permanencia  Atraso"

Aadd(_aPerg, {cPerg,"01","Do Cliente         ?","","","mv_ch1","C",6,0,0,"G","","mv_cli_de","","","","","","","","","","","","","","","","","",;
"","","","","","","","CLI","","001","","",""})
Aadd(_aPerg, {cPerg,"02","Ate o Cliente      ?","","","mv_ch2","C",6,0,0,"G","","mv_cli_ate","","","","","","","","","","","","","","","","","",;
"","","","","","","","CLI","","001","","",""})
Aadd(_aPerg, {cPerg,"03","Do Prefixo         ?","","","mv_ch3","C",3,0,0,"G","","mv_pre_de","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"04","Ate o Prefixo      ?","","","mv_ch4","C",3,0,0,"G","","mv_pre_ate","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"05","Do Titulo          ?","","","mv_ch5","C",9,0,0,"G","","mv_tit_de","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"06","Ate o Titulo       ?","","","mv_ch6","C",9,0,0,"G","","mv_tit_ate","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"07","Do Banco           ?","","","mv_ch7","C",3,0,0,"G","","mv_bco_de","","","","","","","","","","","","","","","","","",;
"","","","","","","","BCO","","007","","",""})
Aadd(_aPerg, {cPerg,"08","Ate o Banco        ?","","","mv_ch8","C",3,0,0,"G","","mv_bco_ate","","","","","","","","","","","","","","","","","",;
"","","","","","","","BCO","","007","","",""})
Aadd(_aPerg, {cPerg,"09","Do Vencimento      ?","","","mv_ch9","D",8,0,0,"G","","mv_ven_de","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"10","Ate o Vencimento   ?","","","mv_cha","D",8,0,0,"G","","mv_ven_ate","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"11","Da Natureza        ?","","","mv_chb","C",10,0,0,"G","","mv_nat_de","","","","","","","","","","","","","","","","","",;
"","","","","","","","SED","","","","",""})
Aadd(_aPerg, {cPerg,"12","Ate a Natureza     ?","","","mv_chc","C",10,0,0,"G","","mv_nat_ate","","","","","","","","","","","","","","","","","",;
"","","","","","","","SED","","","","",""})
Aadd(_aPerg, {cPerg,"13","Da Emissao         ?","","","mv_chd","D",8,0,0,"G","","mv_emisde","","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"14","Ate a Emissao      ?","","","mv_che","D",8,0,0,"G","","mv_emisate","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"15","Qual Moeda         ?","","","mv_chf","N",1,0,0,"C","","mv_par15","Moeda 1","","","","","Moeda 2","","","","","Moeda 3",;
"","","","","Moeda 4","","","","","Moeda 5","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"16","Imprime Provisorios?","","","mv_chg","N",1,0,0,"C","","","Sim","","","","","Nao","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"17","Converte Venci pela?","","","","N",1,0,0,"C","","mv_par17","Data Base","","","","","Data de Vencto","","","","","","",;
"","","","","","","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"18","Impr Tit em Descont?","","","mv_chh","N",1,0,0,"C","","","Sim","","","","","Nao","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"19","Imprime Relatorio  ?","","","mv_chi","N",1,0,0,"C","","mv_par19","Analitico","","","","","Sintetico","","","","","",;
"","","","","","","","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"20","Considera Data Base?","","","mv_chj","N",1,0,0,"C","","","Sim","","","","","Nao","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"21","Cons.Filiais abaixo?","","","mv_chx","N",1,0,0,"C","","","Sim","","","","","Nao","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"22","Da Filial","","","mv_chy","C",2,0,0,"G","","mv_par22","","","","","","","","","","","","","","","","","","","","","",;
"","","","","","","","",""})
Aadd(_aPerg, {cPerg,"23","Ate a Filial","","","mv_chz","C",2,0,0,"G","","mv_par23","","","","","","","","","","","","","","","","","","","","",;
"","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"24","Da Loja            ?","","","mv_cho","C",2,0,0,"G","","mv_par24","","","","","","","","","","","","","","","","","","",;
"","","","","","","","","002","","",""})
Aadd(_aPerg, {cPerg,"25","Ate a Loja         ?","","","mv_chp","C",2,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","",;
"","","","","","","","","002","","",""})
Aadd(_aPerg, {cPerg,"26","Considera Adiantam.?","","","mv_cho","1",1,0,0,"C","","mv_par26","Sim","","","","","Nao","","","","","","","","","","",;
"","","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"27","Da data contabil   ?","","","mv_chp","D",8,0,0,"G","","mv_par27","","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"28","Ate data contabil  ?","","","mv_chq","D",8,0,0,"G","","mv_par28","","","","","","","","","","","","","","","","","","",;
"","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"29","Imprime Nome       ?","","","mv_chm","N",1,0,0,"C","","mv_par29","Nome Reduzido","","","","","Razao Social","","","",;
"","","","","","","","","","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"30","Outras Moedas      ?","","","mv_chn","N",1,0,0,"C","","mv_par30","Converter","","","","","Nao Imprimir","","","","","",;
"","","","","","","","","","","","","","","","","","",""})
Aadd(_aPerg, {cPerg,"31","Do Vendedor        ?","","","mv_cho","C",6,0,0,"G","","MV_PAR31","","","","","","","","","","","","","","","","","","",;
"","","","","","","SA3","","","","",""})
Aadd(_aPerg, {cPerg,"32","Ate o Vendedor     ?","","","mv_chp","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","",;
"","","","SA3","","","","",""})

U_AjustaSx1(_aPerg)

IF !Pergunte(cPerg, .t.)
	RETURN
ENDIF

#IFDEF TOP
	IF TcSrvType() == "AS/400" .and. Select("__SE1") == 0
		ChkFile("SE1", .f., "__SE1")
	ENDIF
#ENDIF

wnrel	:= "FINR13C"				//Nome Default do relatorio em Disco
aOrd	:= {"Por Cliente", "Por Prefixo/Numero", "Por Banco", "Por Venc/Cli", "Por Natureza", "Por Emissao", "Por Ven\Bco", ;
"Por Cod.Cli.", "Banco/Situacao", "Por Numero/Tipo/Prefixo", "Por Vendedor" }

wnrel	:= SetPrint(cString, wnrel, cPerg, @titulo, cDesc1, cDesc2, cDesc3, .F., aOrd,, Tamanho)

IF nLastKey == 27
	RETURN
ENDIF

SetDefault(aReturn, cString)

IF nLastKey == 27
	RETURN
ENDIF

RptStatus({|lEnd| FA130Imp(@lEnd, wnRel, cString)}, titulo)  // Chamada do Relatorio

SM0->(DbGoTo(nRegEmp))
cFilAnt := SM0->M0_CODFIL

RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FA130Imp ³ Autor ³ Paulo Boschetti		³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime relat¢rio dos T¡tulos a Receber					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA130Imp(lEnd,WnRel,cString)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd	  - A‡Æo do Codeblock				    			  ³±±
±±³			 ³ wnRel   - T¡tulo do relat¢rio 							  ³±±
±±³			 ³ cString - Mensagem										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION FA130Imp(lEnd, WnRel, cString)
Local CbCont		:= 1
Local cbtxt			:= "* indica titulo provisorio, P Indica Saldo Parcial"
Local limite		:= 220
Local nOrdem		:= aReturn[8]
Local lContinua		:= .T.
Local cCond1		:= ""
Local cCond2		:= ""
Local cCarAnt		:= ""
Local nTit0		:= 0
Local nTit1		:= 0
Local nTit2		:= 0
Local nTit3		:= 0
Local nTit4		:= 0
Local nTit5		:= 0
Local nTotJ		:= 0
Local nTot0		:= 0
Local nTot1		:= 0
Local nTot2		:= 0
Local nTot3		:= 0
Local nTot4		:= 0
Local nTotTit		:= 0
Local nTotJur		:= 0
Local nTotFil0		:= 0
Local nTotFil1		:= 0
Local nTotFil2		:= 0
Local nTotFil3		:= 0
Local nTotFil4		:= 0
Local nTotFilTit	:= 0
Local nTotFilJ		:= 0
Local aCampos		:= {}
Local aTam			:= {}
Local nAtraso		:= 0
Local nTotAbat		:= 0
Local nSaldo		:= 0
Local dDataReaj		:= Ctod("")
Local dDataAnt		:= dDataBase
Local lQuebra		:= .f.
Local nMesTit0		:= 0
Local nMesTit1		:= 0
Local nMesTit2		:= 0
Local nMesTit3		:= 0
Local nMesTit4		:= 0
Local nMesTTit		:= 0
Local nMesTitj		:= 0
Local cIndexSe1		:= ""
Local cChaveSe1		:= ""
Local nIndexSE1		:= ""
Local dDtContab		:= Ctod("")
Local cTipos		:= ""
Local aStru			:= SE1->(DbStruct())
Local ni			:= 0
Local nTotsRec		:= SE1->(RecCount())
Local aTamCli		:= TAMSX3("E1_CLIENTE")

// variavel  abaixo criada p/pegar o nr de casas decimais da moeda

Local ndecs			:= Msdecimais(mv_par15)
Private nRegSM0		:= SM0->(Recno())
Private nAtuSM0		:= SM0->(Recno())
Private dBaixa		:= dDataBase
Private cFilDe		:= ""
Private cFilAte		:= ""
Private _cVendAnt	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para Filtrar os tipos sem entrar na tela do ³
//³ FINRTIPOS(), localizacao Argentina.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄJose Lucas, Localiza‡”es ArgentinaÄÙ

IF ExistBlock("F130FILT")
	cTipos	:= ExecBlock("F130FILT",.f.,.f.)
ENDIF

cMoeda	:= Str(mv_par15, 1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li		:= 80
m_pag	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ POR MAIS ESTRANHO QUE PARE€A, ESTA FUNCAO DEVE SER CHAMADA AQUI! ³
//³                                                                  ³
//³ A fun‡„o SomaAbat reabre o SE1 com outro nome pela ChkFile para  ³
//³ efeito de performance. Se o alias auxiliar para a SumAbat() n„o  ³
//³ estiver aberto antes da IndRegua, ocorre Erro de & na ChkFile,   ³
//³ pois o Filtro do SE1 uptrapassa 255 Caracteres.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SomaAbat("", "", "", "R")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores as variaveis ref a filiais                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par21 == 2
	cFilDe	:= cFilAnt
	cFilAte	:= cFilAnt
ELSE
	cFilDe	:= mv_par22	// Todas as filiais
	cFilAte	:= mv_par23
ENDIF

DbSelectArea("SM0")
DbSeek(cEmpAnt + cFilDe, .T.)

nRegSM0	:= SM0->(Recno())
nAtuSM0	:= SM0->(Recno())

WHILE !Eof() .AND. M0_CODIGO == cEmpAnt .AND. M0_CODFIL <= cFilAte
	DbSelectArea("SE1")
	cFilAnt := SM0->M0_CODFIL
	SET SOFTSEEK ON
	
	IF mv_par19 == 1
		titulo := titulo + " - Analitico"
	ELSE
		titulo := titulo + " - Sintetico"
		cabec1 := "                                                                                                           " + ;
		"    |        Titulos Vencidos          | Titulos a Vencer |            Vlr.juros ou             " + ;
		"(Vencidos+Vencer)"
		cabec2 := "                                                                                                           " + ;
		"    |  Valor Nominal   Valor Corrigido |   Valor Nominal  |             permanencia                      " + ;
		"        "
	ENDIF
	
	#IFDEF TOP
		IF TcSrvType() != "AS/400"
			cQuery := "SELECT * "
			cQuery += "FROM " + RetSqlName("SE1") + " "
			cQuery += "WHERE E1_FILIAL = '" + xFilial("SE1") + "' "
			cQuery += "AND D_E_L_E_T_ <> '*' "
		ENDIF
	#ENDIF
	
	IF nOrdem = 1
		cChaveSe1 := "E1_FILIAL + E1_NOMCLI + E1_CLIENTE + E1_LOJA + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO"
		#IFDEF TOP
			IF TcSrvType() == "AS/400"
				cIndexSe1	:= CriaTrab(nil, .f.)
				IndRegua("SE1", cIndexSe1, cChaveSe1,, Fr130IndR(), "Selecionando Registros...")
				nIndexSE1	:= RetIndex("SE1")
				DbSetOrder(nIndexSe1 + 1)
				DbSeek(xFilial("SE1"))
			ELSE
				cOrder		:= SqlOrder(cChaveSe1)
			ENDIF
		#ELSE
			cIndexSe1	:= CriaTrab(nil, .f.)
			IndRegua("SE1", cIndexSe1, cChaveSe1,, Fr130IndR(), "Selecionando Registros...")
			nIndexSE1	:= RetIndex("SE1")
			DbSetIndex(cIndexSe1 + OrdBagExt())
			DbSetOrder(nIndexSe1 + 1)
			DbSeek(xFilial("SE1"))
		#ENDIF
		cCond1	:= "E1_CLIENTE <= mv_par02"
		cCond2	:= "E1_CLIENTE + E1_LOJA"
		titulo	+= " - Por Cliente"
		
	ELSEIF nOrdem = 2
		SE1->(DbSetOrder(1))
		#IFNDEF TOP
			DbSeek(cFilial + mv_par03 + mv_par05)
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSeek(cFilial + mv_par03 + mv_par05)
			ELSE
				cOrder := SqlOrder(IndexKey())
			ENDIF
		#ENDIF
		cCond1	:= "E1_NUM <= mv_par06"
		cCond2	:= "E1_NUM"
		titulo	+= " - Por Numero"
	ELSEIF nOrdem = 3
		SE1->(DbSetOrder(4))
		#IFNDEF TOP
			DbSeek(cFilial + mv_par07)
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSeek(cFilial + mv_par07)
			ELSE
				cOrder := SqlOrder(IndexKey())
			ENDIF
		#ENDIF
		cCond1	:= "E1_PORTADO <= mv_par08"
		cCond2	:= "E1_PORTADO"
		titulo	+= " - Por Banco"
	ELSEIF nOrdem = 4
		SE1->(DbSetOrder(7))
		#IFNDEF TOP
			DbSeek(cFilial + Dtos(mv_par09))
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSeek(cFilial + DTOS(mv_par09))
			ELSE
				cOrder := SqlOrder(IndexKey())
			ENDIF
		#ENDIF
		cCond1	:= "E1_VENCREA <= mv_par10"
		cCond2	:= "E1_VENCREA"
		titulo	+= " - Por Data de Vencimento"
	ELSEIF nOrdem = 5
		SE1->(DbSetOrder(3))
		#IFNDEF TOP
			DbSeek(cFilial + mv_par11)
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSeek(cFilial+mv_par11)
			ELSE
				cOrder := SqlOrder(IndexKey())
			ENDIF
		#ENDIF
		cCond1	:= "E1_NATUREZ <= mv_par12"
		cCond2	:= "E1_NATUREZ"
		titulo	+= " - Por Natureza"
	ELSEIF nOrdem = 6
		SE1->(DbSetOrder(6))
		#IFNDEF TOP
			DbSeek(cFilial + DTOS(mv_par13))
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSeek(cFilial + Dtos(mv_par13))
			ELSE
				cOrder := SqlOrder(IndexKey())
			ENDIF
		#ENDIF
		cCond1	:= "E1_EMISSAO <= mv_par14"
		cCond2	:= "E1_EMISSAO"
		titulo	+= " - Por Emissao"
	ELSEIF nOrdem == 7
		cChaveSe1 := "E1_FILIAL + Dtos(E1_VENCREA) + E1_PORTADO + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO"
		#IFNDEF TOP
			cIndexSe1	:= CriaTrab(nil, .f.)
			IndRegua("SE1", cIndexSe1, cChaveSe1,, Fr130Ind7(), OemToAnsi(STR0022))
			nIndexSE1	:= RetIndex("SE1")
			DbSetIndex(cIndexSe1 + OrdBagExt())
			DbSetOrder(nIndexSe1 + 1)
			DbSeek(xFilial("SE1"))
		#ELSE
			IF TcSrvType() == "AS/400"
				cIndexSe1	:= CriaTrab(nil, .f.)
				IndRegua("SE1", cIndexSe1, cChaveSe1,, Fr130Ind7(), OemToAnsi(STR0022))
				nIndexSE1	:= RetIndex("SE1")
				DbSetOrder(nIndexSe1 + 1)
				DbSeek(xFilial("SE1"))
			ELSE
				cOrder	:= SqlOrder(cChaveSe1)
			ENDIF
		#ENDIF
		cCond1	:= "E1_VENCREA <= mv_par10"
		cCond2	:= "Dtos(E1_VENCREA)+E1_PORTADO"
		titulo	:= titulo + OemToAnsi(STR0023)  //" - Por Vencto/Banco"
	ELSEIF nOrdem = 8
		SE1->(DbSetOrder(2))
		#IFNDEF TOP
			DbSeek(cFilial + mv_par01, .T.)
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSeek(cFilial+mv_par01,.T.)
			ELSE
				cOrder := SqlOrder(IndexKey())
			ENDIF
		#ENDIF
		cCond1	:= "E1_CLIENTE <= mv_par02"
		cCond2	:= "E1_CLIENTE"
		titulo	:= titulo + OemToAnsi(STR0024)  //" - Por Cod.Cliente"
	ELSEIF nOrdem = 9
		cChave	:= "E1_FILIAL+E1_PORTADO+E1_SITUACA+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
		#IFNDEF TOP
			DbSelectArea("SE1")
			cIndex	:= CriaTrab(nil,.f.)
			IndRegua("SE1", cIndex, cChave,, fr130cheq(), "Selecionando Registros...")
			nIndex	:= RetIndex("SE1")
			DbSetIndex(cIndex + OrdBagExt())
			DbSetOrder(nIndex + 1)
			DbSeek(xFilial("SE1"))
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSelectArea("SE1")
				cIndex	:= CriaTrab(nil, .f.)
				IndRegua("SE1", cIndex, cChave,, fr130cheq(), "Selecionando Registros...")
				nIndex	:= RetIndex("SE1")
				DbSetOrder(nIndex + 1)
				DbSeek(xFilial("SE1"))
			ELSE
				cOrder	:= SqlOrder(cChave)
			ENDIF
		#ENDIF
		cCond1	:= "E1_PORTADO <= mv_par08"
		cCond2	:= "E1_PORTADO+E1_SITUACA"
		titulo	+= " - Por Banco e Situacao"
	ELSEIF nOrdem == 10
		cChave := "E1_FILIAL + E1_NUM + E1_TIPO + E1_PREFIXO + E1_PARCELA"
		#IFNDEF TOP
			DbSelectArea("SE1")
			cIndex	:= CriaTrab(nil,.f.)
			IndRegua("SE1", cIndex, cChave,,, "Selecionando Registros...")
			nIndex	:= RetIndex("SE1")
			DbSetIndex(cIndex + OrdBagExt())
			DbSetOrder(nIndex + 1)
			DbSeek(xFilial("SE1") + mv_par05)
		#ELSE
			IF TcSrvType() == "AS/400"
				DbSelectArea("SE1")
				cIndex	:= CriaTrab(nil, .f.)
				IndRegua("SE1", cIndex, cChave,,, "Selecionando Registros...")
				nIndex	:= RetIndex("SE1")
				DbSetOrder(nIndex + 1)
				DbSeek(xFilial("SE1") + mv_par05)
			ELSE
				cOrder	:= SqlOrder(cChave)
			ENDIF
		#ENDIF
		cCond1	:= "E1_NUM <= mv_par06"
		cCond2	:= "E1_NUM"
		titulo	+= " - Numero/Prefixo"
	ELSEIF nOrdem == 11
		cChaveSe1 := "E1_FILIAL + E1_VEND1 + E1_NOMCLI + E1_CLIENTE + E1_LOJA + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO"
		#IFDEF TOP
			IF TcSrvType() == "AS/400"
				cIndexSe1	:= CriaTrab(nil, .f.)
				IndRegua("SE1", cIndexSe1, cChaveSe1,, Fr130IndR(), "Selecionando Registros...")
				nIndexSE1	:= RetIndex("SE1")
				DbSetOrder(nIndexSe1 + 1)
				DbSeek(xFilial("SE1"))
			ELSE
				cOrder := "E1_FILIAL, E1_VEND1, E1_NOMCLI, E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO"
			ENDIF
		#ELSE
			cIndexSe1	:= CriaTrab(nil, .f.)
			IndRegua("SE1", cIndexSe1, cChaveSe1,, Fr130IndR(), "Selecionando Registros...")
			nIndexSE1	:= RetIndex("SE1")
			DbSetIndex(cIndexSe1 + OrdBagExt())
			DbSetOrder(nIndexSe1 + 1)
			DbSeek(xFilial("SE1"))
		#ENDIF
		cCond1	:= "E1_VEND1 <= mv_par32"
		cCond2	:= "E1_VEND1"
		titulo	+= " - Por Vendedor"
	ENDIF
	
	IF mv_par19 == 1
		titulo += " - Analitico"
	ELSE
		titulo += " - Sintetico"
		cabec1 := "Nome do Cliente      |        Titulos Vencidos          | Titulos a Vencer |            Vlr.juros ou" + ;
		"             (Vencidos+Vencer)"
		cabec2 := "|  Valor Nominal   Valor Corrigido |   Valor Nominal  |             permanencia                              "
	ENDIF
	
	cFilterUser := aReturn[7]
	SET SOFTSEEK OFF
	
	#IFDEF TOP
		IF TcSrvType() != "AS/400"
			cQuery += "AND E1_VEND1 BETWEEN '" + mv_par31 + "' AND '" + mv_par32 + "' "
			cQuery += "AND E1_CLIENTE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
			cQuery += "AND E1_PREFIXO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
			cQuery += "AND E1_NUM BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
			cQuery += "AND E1_PORTADO BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
			cQuery += "AND E1_VENCREA BETWEEN '" + Dtos(mv_par09)  + "' AND '" + Dtos(mv_par10) + "' "
			cQuery += "AND (E1_MULTNAT = '1' OR (E1_NATUREZ BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "') "
			cQuery += "AND E1_NATUREZ <> '" + Space(Len(E1_NATUREZ)) + "')"
			cQuery += "AND E1_EMISSAO BETWEEN '" + Dtos(mv_par13) + "' AND '" + Dtos(mv_par14) + "' "
			cQuery += "AND E1_LOJA BETWEEN '" + mv_par24 + "' AND '" + mv_par25 + "' "
			cQuery += "AND E1_EMISSAO <= '" + Dtos(dDataBase) + "' "
			
			IF mv_par20 == 2
				cQuery += 'AND E1_SALDO <> 0 '
			ENDIF
			cQuery += "ORDER BY " + cOrder
			
			cQuery := ChangeQuery(cQuery)
			
			DbSelectArea("SE1")
			DbCloseArea()
			DbSelectArea("SA1")
			
			DbUseArea(.T., "TOPCONN", TCGenQry(,, cQuery), 'SE1', .F., .T.)
			
			FOR ni := 1 TO Len(aStru)
				IF aStru[ni,2] != 'C'
					TCSetField('SE1', aStru[ni, 1], aStru[ni, 2], aStru[ni, 3], aStru[ni, 4])
				ENDIF
			NEXT
		ENDIF
	#ENDIF
	SetRegua(nTotsRec)
	
	IF MV_MULNATR .AND. nOrdem == 5
		Finr135(cTipos, lEnd, @nTot0, @nTot1, @nTot2, @nTot3, @nTotTit, @nTotJ)
		DbSelectArea("SM0")
		DbSkip()
		LOOP
	ENDIF
	
	WHILE &(cCond1) .AND. !Eof() .and. lContinua .and. E1_FILIAL == xFilial("SE1")
		IF	lEnd
			@ Prow() + 1, 001 PSAY "CANCELADO PELO OPERADOR"
			EXIT
		ENDIF
		
		IncRegua()
		
		nTit1	:= 0
		nTit2	:= 0
		nTit3	:= 0
		nTit4	:= 0
		nTit5	:= 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega data do registro para permitir ³
		//³ posterior analise de quebra por mes.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dDataAnt	:= Iif(nOrdem == 6, SE1->E1_EMISSAO, SE1->E1_VENCREA)
		
		cCarAnt		:= &(cCond2)
		
		WHILE &(cCond2) == cCarAnt .AND. !Eof() .AND. lContinua .AND. E1_FILIAL == xFilial("SE1")
			IF lEnd
				@ Prow() + 1, 001 PSAY "CANCELADO PELO OPERADOR"
				lContinua := .F.
				EXIT
			ENDIF
			
			IncRegua()
			
			DbSelectArea("SE1")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtrar com base no Pto de entrada do Usuario...             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄJose Lucas, Localiza‡”es ArgentinaÄÙ
			IF !Empty(cTipos)
				IF !SE1->E1_TIPO $ cTipos
					DbSkip()
					LOOP
				ENDIF
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Considera filtro do usuario                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF !Empty(cFilterUser) .AND. !(&(cFilterUser))
				DbSkip()
				LOOP
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se titulo, apesar do E1_SALDO = 0, deve aparecer ou ³
			//³ nÆo no relat¢rio quando se considera database (mv_par20 = 1) ³
			//³ ou caso nÆo se considere a database, se o titulo foi totalmen³
			//³ te baixado.																  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SE1")
			IF !Empty(SE1->E1_BAIXA) .AND. Iif(mv_par20 == 2, SE1->E1_SALDO == 0 , (SE1->E1_SALDO == 0 .AND. ;
				SE1->E1_BAIXA <= dDataBase))
				DbSkip()
				LOOP
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se trata-se de abatimento ou somente titulos³
			//³ at‚ a data base. 									         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SE1->E1_TIPO $ MVABATIM .OR. SE1->E1_EMISSAO > dDataBase
				DbSkip()
				LOOP
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ser  impresso titulos provis¢rios		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF E1_TIPO $ MVPROVIS .AND. mv_par16 == 2
				DbSkip()
				LOOP
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ser  impresso titulos de Adiantamento	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SE1->E1_TIPO $ MVRECANT + "/" + MV_CRNEG .AND. mv_par26 == 2
				DbSkip()
				LOOP
			ENDIF
			
			// dDtContab para casos em que o campo E1_EMIS1 esteja vazio
			dDtContab := Iif(Empty(SE1->E1_EMIS1), SE1->E1_EMISSAO, SE1->E1_EMIS1)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se esta dentro dos parametros ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SE1")
			IF SE1->E1_CLIENTE < mv_par01 .OR. SE1->E1_CLIENTE > mv_par02 .OR. SE1->E1_PREFIXO < mv_par03 .OR. ;
				SE1->E1_PREFIXO > mv_par04 .OR. SE1->E1_NUM < mv_par05 .OR. SE1->E1_NUM > mv_par06 .OR. ;
				SE1->E1_PORTADO < mv_par07 .OR. SE1->E1_PORTADO > mv_par08 .OR. SE1->E1_VENCREA < mv_par09 .OR. ;
				SE1->E1_VENCREA > mv_par10 .OR. SE1->E1_NATUREZ < mv_par11 .OR. SE1->E1_NATUREZ > mv_par12 .OR. ;
				SE1->E1_EMISSAO < mv_par13 .OR. SE1->E1_EMISSAO > mv_par14 .OR. SE1->E1_LOJA < mv_par24 .OR. ;
				SE1->E1_LOJA > mv_par25 .OR. dDtContab < mv_par27 .OR. dDtContab > mv_par28 .OR. SE1->E1_EMISSAO > dDataBase
				DbSkip()
				LOOP
			ENDIF
			
			IF mv_par18 == 2 .AND. E1_SITUACA $ "27"
				DbSkip()
				LOOP
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se deve imprimir outras moedas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF mv_par30 == 2 // nao imprime
				IF SE1->E1_MOEDA != mv_par15
					DbSkip()
					LOOP
				ENDIF
			ENDIF
			
			dDataReaj := Iif(SE1->E1_VENCREA < dDataBase, Iif(mv_par17 = 1, dDataBase, E1_VENCREA), dDataBase)
			
			IF mv_par20 == 1	// Considera Data Base
				nSaldo := SaldoTit(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, "R", ;
				SE1->E1_CLIENTE, mv_par15, dDataReaj,, SE1->E1_LOJA)
			ELSE
				nSaldo := xMoeda(SE1->(E1_SALDO + E1_SDACRES - E1_SDDECRE), SE1->E1_MOEDA, mv_par15, dDataReaj, ndecs + 1)
			ENDIF
			
			IF !(SE1->E1_TIPO $ MVRECANT + "/" + MV_CRNEG) .AND. !(MV_PAR20 == 2 .AND. nSaldo == 0)
				nSaldo -= SomaAbat(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, "R", mv_par15, dDataReaj, SE1->E1_CLIENTE, ;
				SE1->E1_LOJA)
			ENDIF
			nSaldo := Round(NoRound(nSaldo, 3), 2)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desconsidera caso saldo seja menor ou igual a zero   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF nSaldo <= 0
				DbSkip()
				LOOP
			ENDIF
			
			DbSelectArea("SA1")
			MSSeek(cFilial + SE1->(E1_CLIENTE + E1_LOJA))
			DbSelectArea("SA6")
			MSSeek(cFilial + SE1->E1_PORTADO)
			DbSelectArea("SE1")
			
			IF li > 58
				nAtuSM0 := SM0->(Recno())
				SM0->(DbGoto(nRegSM0))
				cabec(titulo, cabec1, cabec2, nomeprog, tamanho, GetMv("MV_COMP"))
				SM0->(DbGoTo(nAtuSM0))
			ENDIF
			
			IF mv_par19 == 1
				IF nOrdem == 11
					IF SE1->E1_VEND1 <> _cVendAnt
						li++
						@ li, 001 PSAY "Titulos para o vendedor: " + SE1->E1_VEND1 + " - " + ;
						Posicione("SA3", 1, xFilial("SA3") + SE1->E1_VEND1, "A3_NOME")
						_cVendAnt := SE1->E1_VEND1
						li += 2
					ENDIF
				ENDIF
				
				@ li, 000 PSAY SE1->E1_CLIENTE + "-" + Left(SE1->E1_NOMCLI, 20)
				//				li += Iif(aTamCli[1] > 6, 1, 0)
				@ li, 028 PSAY SE1->E1_PREFIXO + "-" + SE1->E1_NUM + "-" + SE1->E1_PARCELA
				@ li, 044 PSAY SE1->E1_TIPO
				@ li, 048 PSAY SE1->E1_NATUREZ
				@ li, 059 PSAY SE1->E1_EMISSAO
				@ li, 070 PSAY SE1->E1_VENCTO
				@ li, 081 PSAY SE1->E1_VENCREA
				@ li, 092 PSAY SE1->E1_PORTADO	//+ " " + SE1->E1_SITUACA
				@ li, 096 PSAY xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1) PICTURE "@E 99,999,999.99"
			ELSE
				IF nOrdem == 11
					IF SE1->E1_VEND1 <> _cVendAnt
						_cVendAnt := SE1->E1_VEND1
					ENDIF
				ENDIF
			ENDIF
			
			IF dDataBase > E1_VENCREA
				IF mv_par19 == 1
					@ li, 112 PSAY nSaldo PICTURE "@E 99,999,999.99"
				ENDIF
				nJuros := 0
				fa070Juros(mv_par15)
				DbSelectArea("SE1")
				
				IF mv_par19 == 1
					@ li, 126 PSAY nSaldo + nJuros PICTURE "@E 99,999,999.99"
				ENDIF
				IF SE1->E1_TIPO $ MVRECANT + "/" + MV_CRNEG
					nTit0		-= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nTit1		-= nSaldo
					nTit2		-= nSaldo + nJuros
					nMesTit0	-= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nMesTit1	-= nSaldo
					nMesTit2	-= nSaldo + nJuros
				ELSE
					nTit0		+= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nTit1		+= nSaldo
					nTit2		+= nSaldo + nJuros
					nMesTit0	+= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nMesTit1	+= nSaldo
					nMesTit2	+= nSaldo + nJuros
				ENDIF
				nTotJur		+= nJuros
				nMesTitj	+= nJuros
				nTotFilJ	+= nJuros
			ELSE						//a vencer
				IF mv_par19 == 1
					@ li, 144 PSAY nSaldo PICTURE "@E 99,999,999.99"
				ENDIF
				IF !SE1->E1_TIPO $ MVRECANT + "/" + MV_CRNEG
					nTit0		+= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nTit3		+= nSaldo - nTotAbat
					nTit4		+= nSaldo - nTotAbat
					nMesTit0	+= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nMesTit3	+= nSaldo - nTotAbat
					nMesTit4	+= nSaldo - nTotAbat
				ELSE
					nTit0		-= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nTit3		-= nSaldo - nTotAbat
					nTit4		-= nSaldo - nTotAbat
					nMesTit0	-= xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA, mv_par15, SE1->E1_EMISSAO, ndecs + 1)
					nMesTit3	-= nSaldo - nTotAbat
					nMesTit4	-= nSaldo - nTotAbat
				ENDIF
			ENDIF
			
			IF mv_par19 == 1
				@ li, 161 PSAY SE1->E1_NUMBCO
			ENDIF
			IF nJuros > 0
				IF mv_par19 == 1
					@ li, 177 PSAY nJuros PICTURE "@E 99,999,999.99"
				ENDIF
				nJuros := 0
			ENDIF
			
			IF dDataBase > SE1->E1_VENCREA
				nAtraso := dDataBase - SE1->E1_VENCTO
				IF Dow(SE1->E1_VENCTO) == 1 .OR. Dow(SE1->E1_VENCTO) == 7
					IF Dow(dBaixa) == 2 .AND. nAtraso <= 2
						nAtraso := 0
					ENDIF
				ENDIF
				nAtraso := Iif(nAtraso < 0, 0, nAtraso)
				IF nAtraso > 0
					IF mv_par19 == 1
						@ li, 191 PSAY nAtraso PICTURE "@E 9,999"
					ENDIF
				ENDIF
			ENDIF
			
			IF mv_par19 == 1
				@ li, 198 PSAY Left(SE1->E1_HIST, 20) + Iif(E1_TIPO $ MVPROVIS, "*", " ") + ;
				Iif(nSaldo == xMoeda(E1_VALOR, E1_MOEDA, mv_par15, dDataReaj, ndecs + 1), " ", "P")
			ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega data do registro para permitir ³
			//³ posterior an lise de quebra por mes.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dDataAnt	:= Iif(nOrdem == 6, SE1->E1_EMISSAO, SE1->E1_VENCREA)
			DbSkip()
			nTotTit++
			nMesTTit++
			nTotFiltit++
			nTit5++
			
			IF mv_par19 == 1
				li++
			ENDIF
		ENDDO
		
		IF nTit5 > 0 .AND. nOrdem != 2 .AND. nOrdem != 10
			SubTot130(nTit0, nTit1, nTit2, nTit3, nTit4, nOrdem, cCarAnt, nTotJur)
			IF mv_par19 == 1
				li++
			ENDIF
		ENDIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quebra por mˆs	  			   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lQuebra := .F.
		IF nOrdem == 4 .AND. (Month(SE1->E1_VENCREA) # Month(dDataAnt) .OR. SE1->E1_VENCREA > mv_par10)
			lQuebra := .T.
		ELSEIF nOrdem == 6 .AND. (Month(SE1->E1_EMISSAO) # Month(dDataAnt) .OR. SE1->E1_EMISSAO > mv_par14)
			lQuebra := .T.
		ENDIF
		IF lQuebra .AND. nMesTTit # 0
			ImpMes130(nMesTit0, nMesTit1, nMesTit2, nMesTit3, nMesTit4, nMesTTit, nMesTitJ)
			nMesTit0 := 0
			nMesTit1 := 0
			nMesTit2 := 0
			nMesTit3 := 0
			nMesTit4 := 0
			nMesTTit := 0
			nMesTitj := 0
		ENDIF
		
		nTot0		+= nTit0
		nTot1		+= nTit1
		nTot2		+= nTit2
		nTot3		+= nTit3
		nTot4		+= nTit4
		nTotJ		+= nTotJur
		
		nTotFil0	+= nTit0
		nTotFil1	+= nTit1
		nTotFil2	+= nTit2
		nTotFil3	+= nTit3
		nTotFil4	+= nTit4
		
		nTit0		:= 0
		nTit1		:= 0
		nTit2		:= 0
		nTit3		:= 0
		nTit4		:= 0
		nTit5		:= 0
		nTotJur		:= 0
		nTotAbat	:= 0
	ENDDO
	
	DbSelectArea("SE1")		// voltar para alias existente, se nao, nao funciona
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprimir TOTAL por filial somente quan-³
	//³ do houver mais do que 1 filial.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF mv_par21 == 1 .AND. SM0->(RecCount()) > 1
		ImpFil130(nTotFil0, nTotFil1, nTotFil2, nTotFil3, nTotFil4, nTotFiltit, nTotFilJ)
	ENDIF
	nTotFil0	:= 0
	nTotFil1	:= 0
	nTotFil2	:= 0
	nTotFil3	:= 0
	nTotFil4	:= 0
	nTotFilTit	:= 0
	nTotFilJ	:= 0
	
	IF Empty(xFilial("SE1"))
		EXIT
	ENDIF
	
	#IFDEF TOP
		IF TcSrvType() != "AS/400"
			DbSelectArea("SE1")
			DbCloseArea()
			ChKFile("SE1")
			DbSelectArea("SE1")
			DbSetOrder(1)
		ENDIF
	#ENDIF
	
	DbSelectArea("SM0")
	DbSkip()
ENDDO

SM0->(DbGoTo(nRegSM0))
cFilAnt := SM0->M0_CODFIL
IF li != 80
	IF li > 58
		Cabec(titulo, cabec1, cabec2, nomeprog, tamanho, GetMv("MV_COMP"))
	ENDIF
	TotGer130(nTot0, nTot1, nTot2, nTot3, nTot4, nTotTit, nTotJ)
	Roda(cbcont, cbtxt, "G")
ENDIF

SET DEVICE TO SCREEN

#IFNDEF TOP
	DbSelectArea("SE1")
	DbClearFil(nil)
	RetIndex("SE1")
	IF !Empty(cIndexSE1)
		FErase(cIndexSE1 + OrdBagExt())
	ENDIF
	DbSetOrder(1)
#ELSE
	IF TcSrvType() != "AS/400"
		DbSelectArea("SE1")
		DbCloseArea()
		ChKFile("SE1")
		DbSelectArea("SE1")
		DbSetOrder(1)
	ELSE
		DbSelectArea("SE1")
		DbClearFil(NIL)
		RetIndex( "SE1" )
		IF !Empty(cIndexSE1)
			FErase(cIndexSE1 + OrdBagExt())
		ENDIF
		DbSetOrder(1)
	ENDIF
#ENDIF

IF aReturn[5] = 1
	SET PRINTER TO
	DbCommitAll()
	OurSpool(wnrel)
ENDIF
MS_FLUSH()

RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SubTot130 ³ Autor ³ Paulo Boschetti 		³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprimir SubTotal do Relatorio							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ SubTot130()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Generico												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION SubTot130(nTit0, nTit1, nTit2, nTit3, nTit4, nOrdem, cCarAnt, nTotJur)
Local aSituaca	:= {"Carteira", "Simples", "Descontada", "Caucionada", "Vinculada", "Advogado", "Judicial", "Cauc Desc"}
IF mv_par19 == 1
	li++
ENDIF
IF li > 58
	nAtuSM0 := SM0->(Recno())
	SM0->(DbGoto(nRegSM0))
	cabec(titulo, cabec1, cabec2, nomeprog, tamanho, GetMv("MV_COMP"))
	SM0->(DbGoTo(nAtuSM0))
ENDIF

IF nOrdem == 1
	@ li, 000 PSAY Left(Alltrim(Iif(mv_par29 == 1, SA1->A1_NREDUZ, SA1->A1_NOME)) + " " + Alltrim(SA1->A1_TEL) + " " + ;
	Iif(mv_par21 == 1, cFilAnt, ""), 94)
ELSEIF nOrdem == 2 .OR. nOrdem == 4 .OR. nOrdem == 6
	@ li, 000 PSAY "S U B - T O T A L ----> "
	@ li, 028 PSAY cCarAnt
	@ li, Pcol() + 2 SAY Iif(mv_par21 == 1, cFilAnt, "")
ELSEIF nOrdem == 3
	@ li, 000 PSAY "S U B - T O T A L ----> "
	@ li, 028 PSAY Iif(Empty(SA6->A6_NREDUZ), "Carteira", SA6->A6_NREDUZ) + " " + Iif(mv_par21 == 1, cFilAnt, "")
ELSEIF nOrdem == 5
	DbSelectArea("SED")
	DbSeek(cFilial + cCarAnt)
	@ li, 000 PSAY "S U B - T O T A L ----> "
	@ li, 028 PSAY cCarAnt + " " + ED_DESCRIC + " " + Iif(mv_par21 == 1, cFilAnt, "")
	DbSelectArea("SE1")
ELSEIF nOrdem == 7
	@ li, 000 PSAY "S U B - T O T A L ----> "
	@ li, 028 PSAY Substr(cCarAnt, 7, 2) + "/" + Substr(cCarAnt, 5, 2) + "/" + Substr(cCarAnt, 3, 2) + " - " + ;
	Substr(cCarAnt, 9, 3) + " " + Iif(mv_par21 == 1, cFilAnt, "")
ELSEIF nOrdem == 8
	@ li, 000 PSAY SA1->A1_COD + " " + SA1->A1_NOME + " " + SA1->A1_TEL + " " + Iif(mv_par21 == 1, cFilAnt, "")
ELSEIF nOrdem == 9
	@ li, 000 PSAY Substr(cCarant, 1, 3) + " " + SA6->A6_NREDUZ + Substr(cCarant, 4, 1) + " " + ;
	aSituaca[Val(Substr(cCarant, 4, 1)) + 1] + " " + Iif(mv_par21 == 1, cFilAnt, "")
ELSEIF nOrdem == 11
	@ li, 000 PSAY "S U B - T O T A L   V E N D E D O R : " + _cVendAnt + " - " + Posicione("SA3", 1, xFilial("SA3") + _cVendAnt, "A3_NOME") + ;
	" ---->"
ENDIF

IF mv_par19 == 1
	@ li, 096 PSAY nTit0 PICTURE "@E 99,999,999.99"
ENDIF

@ li, 112 PSAY nTit1 PICTURE "@E 99,999,999.99"
@ li, 126 PSAY nTit2 PICTURE "@E 99,999,999.99"
@ li, 144 PSAY nTit3 PICTURE "@E 99,999,999.99"
IF nTotJur > 0
	@ li, 177 PSAY nTotJur PICTURE "@E 99,999,999.99"
ENDIF
@ li, 204 PSAY nTit2 + nTit3 PICTURE "@E 99,999,999.99"
li++
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ TotGer130³ Autor ³ Paulo Boschetti       ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprimir total do relatorio										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ TotGer130()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³																				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION TotGer130(nTot0, nTot1, nTot2, nTot3, nTot4, nTotTit, nTotJ)
li++
@ li, 000 PSAY "T O T A L   G E R A L ---->  " + Iif(mv_par21 == 1, cFilAnt, "")
@ li, 033 PSAY "(" + Alltrim(Str(nTotTit)) + " " + Iif(nTotTit > 1, "TITULOS", "TITULO") + ")"
IF mv_par19 == 1
	@ li, 096 PSAY nTot0 PICTURE "@E 99,999,999.99"
ENDIF
@ li, 112 PSAY nTot1 PICTURE "@E 99,999,999.99"
@ li, 126 PSAY nTot2 PICTURE "@E 99,999,999.99"
@ li, 144 PSAY nTot3 PICTURE "@E 99,999,999.99"
@ li, 177 PSAY nTotJ PICTURE "@E 99,999,999.99"
@ li, 204 PSAY nTot2 + nTot3 PICTURE "@E 99,999,999.99"
li++
li++
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ImpMes130 ³ Autor ³ Vinicius Barreira	  ³ Data ³ 12.12.94   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³IMPRIMIR TOTAL DO RELATORIO - QUEBRA POR MES				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ImpMes130() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ImpMes130(nMesTot0, nMesTot1, nMesTot2, nMesTot3, nMesTot4, nMesTTit, nMesTotJ)
li++
IF li > 58
	nAtuSM0 := SM0->(Recno())
	SM0->(DbGoto(nRegSM0))
	Cabec(titulo, cabec1, cabec2, nomeprog, tamanho, GetMv("MV_COMP"))
	SM0->(DbGoTo(nAtuSM0))
ENDIF
@ li, 000 PSAY "T O T A L   D O   M E S --->"
@ li, 028 PSAY "(" + Alltrim(Str(nMesTTit)) + " " + Iif(nMesTTit > 1, "TITULOS", "TITULO") + ")"
IF mv_par19 == 1
	@ li, 096 PSAY nMesTot0 PICTURE "@E 99,999,999.99"
ENDIF
@ li, 112 PSAY nMesTot1	PICTURE "@E 99,999,999.99"
@ li, 126 PSAY nMesTot2	PICTURE "@E 99,999,999.99"
@ li, 144 PSAY nMesTot3	PICTURE "@E 99,999,999.99"
@ li, 177 PSAY nMesTotJ	PICTURE "@E 99,999,999.99"
@ li, 204 PSAY nMesTot2 + nMesTot3 PICTURE "@E 99,999,999.99"
li += 2
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fr130Cheq ³ Autor ³ Vinicius Barreira	  ³ Data ³ 12.12.94   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION fr130cheq()
Local cString	:= 'E1_PORTADO>="' + mv_par07 + '" .AND. E1_PORTADO<="' + mv_par08 + '"'
Return(cString)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ImpFil130³ Autor ³ Paulo Boschetti  	  ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprimir total do relatorio								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ImpFil130()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Generico												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ImpFil130(nTotFil0, nTotFil1, nTotFil2, nTotFil3, nTotFil4, nTotFilTit, nTotFilJ)
li++
IF li > 58
	nAtuSM0 := SM0->(Recno())
	SM0->(DbGoto(nRegSM0))
	cabec(titulo, cabec1, cabec2, nomeprog, tamanho, GetMv("MV_COMP"))
	SM0->(DbGoTo(nAtuSM0))
ENDIF
@ li, 000 PSAY "T O T A L   F I L I A L ---->  " + Iif(mv_par21 == 1, cFilAnt, "")
IF mv_par19 == 1
	@ li, 096 PSAY nTotFil0 PICTURE "@E 99,999,999.99"
ENDIF
@ li, 112 PSAY nTotFil1 PICTURE "@E 99,999,999.99"
@ li, 126 PSAY nTotFil2 PICTURE "@E 99,999,999.99"
@ li, 144 PSAY nTotFil3 PICTURE "@E 99,999,999.99"
@ li, 177 PSAY nTotFilJ	PICTURE "@E 99,999,999.99"
@ li, 204 PSAY nTotFil2+nTotFil3 PICTURE "@E 99,999,999.99"
li += 2
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fr130Indr ³ Autor ³ Wagner           	  ³ Data ³ 12.12.94   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION fr130IndR()
Local cString	:= ""

cString := 'E1_FILIAL>="' + xFilial("SE1") + '".AND.'
cString += 'E1_FILIAL<="' + xFilial("SE1") + '".AND.'
cString += 'E1_CLIENTE>="' + mv_par01 + '".AND.E1_CLIENTE<="' + mv_par02 + '".AND.'
cString += 'Dtos(E1_VENCREA)>="' + Dtos(mv_par09) + '".AND.Dtos(E1_VENCREA)<="' + Dtos(mv_par10) + '".AND.'
cString += 'Dtos(E1_EMISSAO)>="' + Dtos(mv_par13) + '".AND.Dtos(E1_EMISSAO)<="' + Dtos(mv_par14) + '"'

Return(cString)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fr130Indr ³ Autor ³ Wagner           	  ³ Data ³ 12.12.94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION fr130Ind7()
Local cString
cString := 'E1_FILIAL>="' + xFilial("SE1") + '".AND.'
cString += 'E1_FILIAL<="' + xFilial("SE1") + '".AND.'
cString += 'E1_PORTADO>="' + mv_par07 + '".AND.E1_PORTADO<="' + mv_par08 + '".AND.'
cString += 'Dtos(E1_VENCREA)>="' + Dtos(mv_par09) + '".AND.Dtos(E1_VENCREA)<="' + Dtos(mv_par10) + '"'
Return(cString)
