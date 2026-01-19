#INCLUDE "TMKR026.ch"
#INCLUDE "PROTHEUS.CH"  
#INCLUDE "REPORT.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMKR026  ³ Autor ³ Rafael M. Quadrotti   ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Metas - Gerencia de Campanhas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Call Center - Relatorios 			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Michel W. ³04/09/06³      ³Atualizacao relatorio release 4.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                
Function TMKR026()
Local oReport	//Objeto relatorio TReport (Release 4)

If !FindFunction("TRepInUse") .Or. !TRepInUse()
	TMKR026R3()	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("TMK026",.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                          ³
	//³ Mv_Par01           // Da Meta                                 ³
	//³ Mv_Par02           // Ate Meta                                ³
	//³ Mv_Par03           // Da Campanha                             ³
	//³ Mv_Par04           // Ate Campanha                            ³
	//³ Mv_Par05           // Data De                                 ³
	//³ Mv_Par06           // Data ate                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := Tkr026RptDef()
	oReport:PrintDialog() 
EndIf
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMkr026R3 ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para criacao de relatorios de Emissao de Metas de    ³±±
±±³          ³Campanha utilizando o release 3.	                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMkr026R3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMKR026R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel   	:= "TMKR026"  	 			// Nome do Arquivo utilizado no Spool
Local Titulo 	:= STR0001 					//"Emissão de Metas de Campanha. "
Local cDesc1 	:= STR0002 					//"Este programa ira emitir uma relacao das Metas relacionan-"
Local cDesc2 	:= STR0003 					//"do-as a suas respectivas Campanhas, Scripts e Eventos se "
Local cDesc3 	:= STR0004 					//"desejado. "
Local nomeprog	:= "TMKR026.PRW"			// nome do programa
Local cString 	:= "AC6"					// Alias utilizado na Filtragem
Local lDic    	:= .F. 						// Habilita/Desabilita Dicionario
Local lComp   	:= .F. 						// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro 	:= .T. 						// Habilita/Desabilita o Filtro

Private Tamanho := "G" 						// P/M/G
Private Limite  := 220 						// 80/132/220
Private aReturn := { 	STR0005	,;			// [1] Reservado para Formulario //"Zebrado"
							1		,;			// [2] Reservado para N§ de Vias
							STR0006	,;			// [3] Destinatario //"Administração"
							2		,;			// [4] Formato => 1-Comprimido 2-Normal
							2		,; 			// [5] Midia   => 1-Disco 2-Impressora
							1		,;			// [6] Porta ou Arquivo 1-LPT1... 4-COM1...
							""		,;			// [7] Expressao do Filtro
							1 } 				// [8] Ordem a ser selecionada
							// [9]..[10]..[n] Campos a Processar (se houver)
Private m_pag   := 1  				 		// Contador de Paginas
Private nLastKey:= 0  				 		// Controla o cancelamento da SetPrint e SetDefault
Private cPerg   := "TMK026"  		 		// Pergunta do Relatorio
Private aOrdem  := {}  				 		// Ordem do Relatorio

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ Mv_Par01           // Da Meta                                 ³
//³ Mv_Par02           // Ate Meta                                ³
//³ Mv_Par03           // Da Campanha                             ³
//³ Mv_Par04           // Ate Campanha                            ³
//³ Mv_Par05           // Data De                                 ³
//³ Mv_Par06           // Data ate                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If (nLastKey == 27)
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If (nLastKey == 27)
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| TK026Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TK026Imp ³ Autor ³ Rafael M. Quadrotti   ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao das Metas e seus respectivos relacionamentos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER Gerencia de Campanhas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TK026Imp(lEnd,wnrel,cString,nomeprog,Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao Do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLi		:= 0			// Linha a ser impressa
Local nMax		:= 58			// Maximo de linhas suportada pelo relatorio
Local cbCont	:= 0			// Numero de Registros Processados
Local cbText	:= SPACE(10)	// Mensagem do Rodape
Local cCabec1	:= "" 			// Label dos itens
Local cCabec2	:= "" 			// Label dos itens

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis especificas para este relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAC6			:= "AC6"	// Gerencia o alias entre top e dbf
Local cAC7			:= "AC7"	// Gerencia o alias entre top e dbf
Local cSUO			:= "SUO"	// Gerencia o alias entre top e dbf
Local cMetaAnt		:= ""		// Meta Anterior para controle de quebra.
Local cCampAnt		:= ""		// Campanha Anterior para controle de quebra.
Local cScriAnt      := ""		// Script Anterior para controle de quebra.
Local lTot			:= .F.		// Quebra para totalizador de Meta.
Local cTotMeta		:= "" 		// Total da Meta

#IFDEF TOP
	Local aSetField		:= {}					// Parametros para SetField do alias principal
	Local cCampos		:= ""					// Campos do alias principal para select
	Local cQuery		:= ""					// Armazena a expressao da query para top
	Local aAC7			:= AC7->(DbStruct())	// Array para execucao da funcao TcSetField
	Local aSUO			:= SUO->(DbStruct())	// Array para execucao da funcao TcSetField
	Local nI			:= 0					// Contador
#ENDIF

DbSelectArea(cAC6)
DbSetOrder(1)
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave de indice das tabelas principais.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//INDICE FILIAL+META 			AC6
//INDICE FILIAL+META+CODCAM 	AC7

#IFDEF TOP
	
	cAC7 := "AC6"
	cSUO := "AC6"
	
	
	TkSelect(cString, @cCampos, @aSetField)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Selecao dos Alias AC6 - Metas, AC7 - Itens de Metas  e SUO - Campanhas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery :=	" SELECT	" + cCampos + ",AC7.* ,SUO.* " +;
				" FROM " + 	RetSqlName("AC6") + " AC6, " +;
				RetSqlName("AC7") + " AC7,"  +;
				RetSqlName("SUO") + " SUO "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Selecao do AC6³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery +=	" WHERE	AC6.AC6_FILIAL = '" + xFilial("AC6") + "' AND " +;
				" 		AC6.AC6_META BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao sejam definidas as campanhas a data passa a ser ³
	//³a regra de validacao.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(MV_PAR01) .AND. (("ZZZ" $(MV_PAR02)) .OR. ("zzz" $(MV_PAR02)) .OR. (Empty(MV_PAR02)) )
		cQuery +=	" 		AC6.AC6_DTINI >= '" + DtoS(mv_par05) + "' AND " +;
					" 		AC6.AC6_DTFIM <= '" + DtoS(mv_par06) + "' AND "
	EndIf
	
	cQuery +=	"		AC6.D_E_L_E_T_ = ' ' AND "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o relacionamento  com o AC7.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery +=	" 		AC7.AC7_FILIAL = '" + xFilial("AC7") + "' AND " +;
				" 		AC7.AC7_META = AC6.AC6_META AND "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a validacao do AC7 referenciando os parametros de Campanha.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery +=	" 		AC7.AC7_CODCAM BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND " +;
				"		AC7.D_E_L_E_T_ = ' '  AND "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o relacionamento com o cadastro de campanhas.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery +=	" 		SUO.UO_FILIAL = '" + xFilial("SUO") + "' AND " +;
				"		SUO.UO_CODCAMP = AC7.AC7_CODCAM	AND "+;
				"		SUO.D_E_L_E_T_ = ' ' "
	
	
	cQuery +=	" ORDER BY " + SqlOrder(IndexKey()) 

	
	DbSelectArea(cAC6)
	DbCloseArea()
	cQuery	:= ChangeQuery(cQuery)
	// MemoWrite("TMKR026.SQL", cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'AC6', .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos campos Data, Logico e Numerico.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(aSetField)
		TCSetField(cString, aSetField[nI][1], aSetField[nI][2], aSetField[nI][3], aSetField[nI][4])
	Next nI
	
	For nI:= 1 To Len(aAC7)
		If aAC7[nI][2] $ ("N,D,L")		// Numerico, data ou logico
			TcSetField("AC6", aAC7[nI][1], aAC7[nI][2], aAC7[nI][3], aAC7[nI][4])
		EndIf
	Next nI
	
	For nI:= 1 To Len(aSUO)
		If aSUO[nI][2] $ ("N,D,L")		// Numerico, data ou logico
			TcSetField("AC6", aSUO[nI][1], aSUO[nI][2], aSUO[nI][3], aSUO[nI][4])
		EndIf
	Next nI
	
#ELSE
	MsSeek(xFilial("AC6")+(Mv_par01),.T.)		//Meta Inicial
#ENDIF

While	(!Eof())								.AND.;
		(cAC6)->AC6_FILIAL == xFilial(cAC6)	.AND.;
		(cAC6)->AC6_META   >= Mv_PAR01			.AND.;
		(cAC6)->AC6_META   <= Mv_PAR02
	
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSay STR0007 //"Cancelado pelo Operador."
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(aReturn[7])) .AND. (!&(aReturn[7]))
		DbSkip()
		Loop
	Endif
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacoes em CDX.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFNDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso nao sejam definidas as metas o codigo passa a validar tambem ³
		//³a data das metas para emissao.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(MV_PAR01) .AND. ("ZZZ" $(MV_PAR02) .OR. "zzz" $(MV_PAR02))
			If (((cAC6)->AC6_DTINI < Mv_PAR05) .AND. ((cAC6)->AC6_DTFIM > Mv_PAR06))
				DbSkip()
				Loop
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Validacao dos parametros de campanha.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !TkR026ValCamp((cAC6)->AC6_META)
			DbSkip()
			Loop
		EndIf
	#ENDIF
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressao da Meta.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	(cAC6)->AC6_META <> cMetaAnt
		cCampAnt		:= ""		// Campanha Anterior para controle de quebra.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle de quebra de metas. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMetaAnt := (cAC6)->AC6_META

		If lTot
			lTot := .F.
			TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,000 PSay __PrtThinLine()                                 
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@nLi,000 PSAY STR0008 + cTotMeta              //"Faturamento Previsto : "
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,000 PSay __PrtThinLine()                                 
			TkIncLine(@nLi,3,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		EndIf
		
		TkIncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@nLi,000 PSAY STR0009 + (cAC6)->AC6_META  // //"Meta: "
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@nLi,000 PSAY STR0010 + (cAC6)->AC6_TITULO  // //"Título       :"
		@nLi,100 PSAY STR0011 + PadR((cAC6)->AC6_OBJETI,110)          // //"Objetivo: "
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@nLi,000 PSAY STR0012 + DTOC((cAC6)->AC6_DTINI) // //"Data Inicial :"
		@nLi,100 PSAY STR0013 + DTOC((cAC6)->AC6_DTFIM) // //"Data Final   :"
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000 PSay __PrtThinLine()
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		cTotMeta:= AllTrim(Transform((cAC6)->AC6_TOTFAT   ,PesqPict("AC6","AC6_TOTFAT")))
		lTot := .T.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja CDX efetua laco nos itens.											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFNDEF TOP
	DbSelectArea(cAC7)
	DbSetOrder(1)
	If MsSeek(xFilial("AC7") + (cAC6)->AC6_META)
		
		While 	(!EOF()) 								.AND.;
				(xFilial("AC7")== (cAC7)->AC7_FILIAL) 	.AND.;
				((cAC6)->AC6_META == (cAC7)->AC7_META)
			
			DbSelectArea(cSUO)
			DbSetOrder(1)
			If MsSeek(xFilial("SUO") + (cAC7)->AC7_CODCAM)
				
				
	#ENDIF
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Impressao da Meta³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cAC7)->AC7_CODCAM <> cCampAnt
					cCampAnt := (cAC7)->AC7_CODCAM
					
					cScriAnt := ""
					
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					@ nLi,005	PSAY STR0014 + Alltrim((cSUO)->UO_CODCAMP) //"Campanha          : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0015	+ (cSUO)->UO_DESC //"Título            : "
					@ nLi,110	PSAY STR0016    + (cSUO)->UO_OBJETIV //"Objetivo          : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0017    + DTOC((cSUO)->UO_DTINI ) //"Data Inicial      : "
					@ nLi,110	PSAY STR0018    + DTOC((cSUO)->UO_DTFIM ) //"Data Final        : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0019    + (cSUO)->UO_TIPO + " - " + Iif((cSUO)->UO_TIPO == "2",STR0020,STR0021) //"Tipo              : "###"Ativo"###"Receptivo"
					Do Case
						Case ((cSUO)->UO_ATENDIM == "1" )
							@ nLi,110	PSAY STR0022    + (cSUO)->UO_ATENDIM  + " - " + STR0023 //"Atendimento       : "###"TeleMarketing"
							
						Case ((cSUO)->UO_ATENDIM == "2" )
							@ nLi,110	PSAY STR0022    + (cSUO)->UO_ATENDIM  + " - " + STR0024 //"Atendimento       : "###"TeleVendas"
							
						Case ((cSUO)->UO_ATENDIM == "3" )    //Telecobranca
							@ nLi,110	PSAY STR0022    + (cSUO)->UO_ATENDIM  + " - " + STR0025 //"Atendimento       : "###"TeleCobrança"
							
						Case ((cSUO)->UO_ATENDIM == "4" )    //Ambas
							@ nLi,110	PSAY STR0022    + (cSUO)->UO_ATENDIM  + " - " + STR0026 //"Atendimento       : "###"Todos"
					EndCase
					
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0027    + (cSUO)->UO_PUBALVO //"Publico Alvo      : "
					@ nLi,110	PSAY STR0028    + Alltrim(Posicione("SX5",1,xFilial("SX5") + "T6" + (cSUO)->UO_PUBALVO,"X5DESCRI()")) //"Descrição         : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0029    + (cSUO)->UO_RESP //"Responsável       : "
					@ nLi,110	PSAY STR0030    + (cSUO)->UO_COORDEN //"Coordenador       : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0031    + (cSUO)->UO_DEPTO //"Departamento      : "
					@ nLi,110	PSAY STR0032    + AllTrim(Transform((cSUO)->UO_META   ,PesqPict("SUO","UO_META"))) //"Meta de Contato   : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0033    + AllTrim(Transform((cSUO)->UO_METAOP   ,PesqPict("SUO","UO_METAOP"))) //"Meta por Operador : "
					@ nLi,110	PSAY STR0034    + AllTrim(Transform((cSUO)->UO_CUSTO   ,PesqPict("SUO","UO_CUSTO"))) //"Custo             : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0035    + AllTrim(Transform((cSUO)->UO_PREVEND   ,PesqPict("SUO","UO_PREVEND"))) //"ROI               : "
					@ nLi,110	PSAY STR0036    + AllTrim(Transform((cSUO)->UO_RETORNO   ,PesqPict("SUO","UO_RETORNO"))) //"%ROI              : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0037    + AllTrim(Transform((cSUO)->UO_PRELEAD   ,PesqPict("SUO","UO_PRELEAD"))) //"Novos Leads Prev. : "
					@ nLi,110	PSAY STR0038    + AllTrim(Transform((cSUO)->UO_TOTSUC   ,PesqPict("SUO","UO_TOTSUC"))) //"% Sucesso         : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,005	PSAY STR0039   + AllTrim(Transform((cSUO)->UO_TOTFRA   ,PesqPict("SUO","UO_TOTFRA"))) //"% Fracasso        : "
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nli,005 PSAY Replicate("-",220)
					//@ nli,000 PSAY  __PrtFATLine()
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
				EndIf
				
				
				If (Mv_Par07 = 1)  .OR.  (Mv_Par08 = 1)
					DbSelectArea("SUW")
					DbSetOrder(1)
					If MsSeek(xFilial("SUW") + (cSUO)->UO_CODCAMP)
						While 	(!EOF()) 									.AND.;
								(xFilial("SUW")== SUW->UW_FILIAL)	 		.AND.;
								(SUW->UW_CODCAMP == (cSUO)->UO_CODCAMP)
							
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Impressao dos Scripts Dinamicos.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If (MV_PAR07 = 1)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Se existir Script³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !Empty(SUW->UW_CODSCRI) .AND. !(SUW->UW_CODSCRI $ cScriAnt)
									cScriAnt += SUW->UW_CODSCRI+";"
									
									DbSelectArea("SUZ")
									DbSetOrder(1)
									If MsSeek(xFilial("SUZ") + SUW->UW_CODSCRI)
										
										@ nli,010 	PSAY STR0040 + SUZ->UZ_CODSCRI //"Script            : "
										@ nLi,110	PSAY STR0015 + SUZ->UZ_DESC //"Título            : "
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
										@ nli,010 	PSAY STR0041  + SUZ->UZ_TEMPO //"T.M.A             : "
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Verifica qual o tipo de atendimento.³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										Do Case
											Case (SUZ->UZ_TIPO == "1" )
												@ nLi,110	PSAY STR0042  + STR0023 //"Tipo de Atend     : "###"TeleMarketing"
											Case (SUZ->UZ_TIPO == "2" )
												@ nLi,110	PSAY STR0042  + STR0024 //"Tipo de Atend     : "###"TeleVendas"
											Case (SUZ->UZ_TIPO == "3" )
												@ nLi,110	PSAY STR0042  + STR0025 //"Tipo de Atend     : "###"TeleCobrança"
											Case (SUZ->UZ_TIPO == "4" )
												@ nLi,110	PSAY STR0042  + STR0026 //"Tipo de Atend     : "###"Todos"
										EndCase
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Verifica qual o formato do script.³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If (SUZ->UZ_TIPO == "1")
											@ nLi,010 	PSAY STR0043+ STR0044 //"Formato           : "###"Atendimento"
										Else
											@ nLi,010 	PSAY STR0043+ STR0045 //"Formato           : "###"Pesquisa"
										EndIf
										If (SUZ->UZ_ARMRESP == "1")
											@ nLi,110 	PSAY STR0046 + STR0047 //"Armazena resposta : "###"SIM"
										Else
											@ nLi,110 	PSAY STR0046 + STR0048 //"Armazena resposta : "###"NÃO"
										EndIf
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
										@ nli,010 	PSAY STR0049 + AllTrim(Transform( SUZ->UZ_SCORMIN  ,PesqPict("SUZ","UZ_SCORMIN"))) //"Score Minimo      : "
										@ nLi,110	PSAY STR0050 + SUZ->UZ_PROCMIN + " - " + SubStr(Posicione("SX5",1,xFilial("SX5") + "E3" + SUZ->UZ_PROCMIN,"X5DESCRI()"),1,40) //"Ação Minimo       : "
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
										@ nli,010 	PSAY STR0051 + AllTrim(Transform( SUZ->UZ_SCORMAX  ,PesqPict("SUZ","UZ_SCORMAX"))) //"Score Maximo      : "
										@ nLi,110	PSAY STR0052 + SUZ->UZ_PROCMAX + " - " + SubStr(Posicione("SX5",1,xFilial("SX5") + "E3" + SUZ->UZ_PROCMAX,"X5DESCRI()"),1,40) //"Ação Maximo       : "
										TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
										
										@ nli,010 PSAY Replicate("-",215)
										//@ nli,000 PSAY  __PrtFATLine()
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
									EndIf
								EndIf
								
								
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Impressao da Midia relacionada aos itens da campanha.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !Empty(SUW->UW_MIDIA)
									
									DbSelectArea("SUH")
									DbSetOrder(1)
									If MsSeek(xFilial("SUH") + SUW->UW_MIDIA)
										
										@ nli,010 	PSAY STR0053 + SUH->UH_MIDIA //"Midia             : "
										@ nli,110 	PSAY STR0028 + SUH->UH_DESC //"Descrição         : "
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
										@ nli,010 	PSAY STR0019 + Posicione("SX5",1,xFilial("SX5")+"T4"+SUH->UH_TIPO ,"X5_DESCRI") //"Tipo              : "
										If	SUH->UH_BOUND == "1"
											@ nli,110 	PSAY STR0054 + STR0055 //"Ligação           : "###"Receptiva"
										ElseIf SUH->UH_BOUND == "2"
											@ nli,110 	PSAY STR0054 + STR0056 //"Ligação           : "###"Ativa"
										Else
											@ nli,110 	PSAY STR0054 + STR0057 //"Ligação           : "###"Ambas"
										EndIf
										TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										@ nli,010 PSAY Replicate("-",215)
										//@ nli,000 PSAY  __PrtFATLine()
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										
									EndIf
								EndIf
								
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Impressao do Produto relacionada aos itens da campanha.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If !Empty(SUW->UW_PRODUTO)
									DbSelectArea("SB1")
									DbSetOrder(1)
									If MsSeek(xFilial("SB1") + SUW->UW_PRODUTO)
										@ nli,010 	PSAY STR0058 + SB1->B1_COD //"Produto           : "
										@ nli,110 	PSAY STR0028 + SB1->B1_DESC //"Descrição         : "
										TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
										@ nli,010 	PSAY STR0019 + Posicione("SX5",1,xFilial("SX5")+"02"+SB1->B1_TIPO ,"X5_DESCRI") //"Tipo              : "
										@ nli,110 	PSAY STR0059 + SB1->B1_UM //"Unidade           : "
										TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									EndIf
									@ nli,010 PSAY Replicate("-",215)
									//@ nli,000 PSAY  __PrtFATLine()
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
								EndIf
							Endif
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Impressao dos Eventos.          ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If (MV_PAR08 = 1) .AND. !Empty(SUW->UW_CODEVE)
								
								DbSelectArea("ACD")
								DbSetOrder(1)
								If MsSeek(xFilial("ACD") + SUW->UW_CODEVE)
									@ nLi,010  PSAY STR0060 + AllTrim(ACD->ACD_CODIGO) //"Evento            : "
									@ nLi,110  PSAY STR0028 + AllTrim(ACD->ACD_DESC)	   	PICTURE PesqPict("ACD","ACD_DESC") //"Descrição         : "
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									
									@ nLi,010  PSAY STR0061 + AllTrim(ACD->ACD_TEMA) 	PICTURE PesqPict("ACD","ACD_TEMA") //"Tema              : "
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Verifica qual o tipo de exposicao.  ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									Do Case
										Case (ACD->ACD_TIPEXP == "1" )
											@ nli,110 PSAY  STR0062 +STR0063 //"Exposição         : "###"Feira "
											
										Case (ACD->ACD_TIPEXP == "2" )
											@ nli,110 PSAY STR0062 +STR0064 //"Exposição         : "###"Palestra"
											
										Case (ACD->ACD_TIPEXP == "3" )
											@ nli,110 PSAY STR0062 +STR0065 //"Exposição         : "###"Seminário"
											
										Case (ACD->ACD_TIPEXP == "4" )
											@ nli,110 PSAY STR0062 +STR0066 //"Exposição         : "###"WorkShop"
											
										Case (ACD->ACD_TIPEXP == "5" )
											@ nli,110 PSAY STR0062 +STR0067 //"Exposição         : "###"Road Show"
											
										Case (ACD->ACD_TIPEXP == "6" )
											@ nli,110 PSAY STR0062 +STR0068 //"Exposição         : "###"Forum"
									EndCase
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									
									@ nLi,010 PSAY STR0069 + Alltrim(If(ACD->ACD_GRATUI = "1",STR0047,STR0048)) //"Gratuito          : "###"SIM"###"NÃO"
									@ nLi,110 PSAY STR0070 + TRANSFORM(ACD->ACD_PRECO, PesqPict("ACD","ACD_PRECO")) //"Preço             : "
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									
									@ nLi,010 PSAY STR0071 + Alltrim(ACD->ACD_LOCAL)  PICTURE PesqPict("ACD","ACD_LOCAL") //"Local             : "
									@ nLi,110 PSAY STR0072 + AllTrim(ACD->ACD_END)    PICTURE PesqPict("ACD","ACD_END") //"Endereço          : "
									
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									@ nli,010 PSAY STR0073 + Alltrim(ACD->ACD_MUN)    PICTURE PesqPict("ACD","ACD_MUN") //"Municipio         : "
									@ nli,110 PSAY STR0074 + AllTrim(ACD->ACD_EST)    PICTURE PesqPict("ACD","ACD_EST") //"Estado            : "
									
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									@ nli,010 PSAY STR0075 + AllTrim(ACD->ACD_PAIS)   PICTURE PesqPict("ACD","ACD_PAIS") //"País              : "
									@ nli,110 PSAY STR0076 + AllTrim(ACD->ACD_TEL) 	 PICTURE PesqPict("ACD","ACD_TEL") //"Telefone          : "
									
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									@ nli,010 PSAY STR0077 + AllTrim(ACD->ACD_HPAGE)  PICTURE PesqPict("ACD","ACD_HPAGE") //"Home Page         : "
									@ nli,110 PSAY STR0078 + AllTrim(ACD->ACD_EMAIL)  PICTURE PesqPict("ACD","ACD_EMAIL") //"E-mail            : "
									
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									@ nli,010 PSAY STR0079 + TRANSFORM(ACD->ACD_DTINI,PesqPict("ACD","ACD_DTINI")) //"Data  Inicio      : "
									@ nli,110 PSAY STR0080 + TRANSFORM(ACD->ACD_DTFIM,PesqPict("ACD","ACD_DTFIM")) //"Data Termino      : "
									
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									@ nli,010 PSAY STR0081 + TRANSFORM(ACD->ACD_HRINI,PesqPict("ACD","ACD_HRINI")) //"Hora Inicio       : "
									@ nli,110 PSAY STR0082 + TRANSFORM(ACD->ACD_HRFIM,PesqPict("ACD","ACD_HRFIM")) //"Hora Termino      : "
									
									TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									
									Do Case
										Case (ACD->ACD_ESTAC == "1" )
											@ nli,010 PSAY STR0083 + STR0084 //"Estacionamento    :"###" No local"
											
										Case (ACD->ACD_TIPEXP == "2" )
											@ nli,010 PSAY STR0083 + STR0085 //"Estacionamento    :"###" No local/Pago"
											
										Case (ACD->ACD_TIPEXP == "3" )
											@ nli,010 PSAY STR0083 + STR0086 //"Estacionamento    :"###" Convenio"
											
										Case (ACD->ACD_TIPEXP == "4" )
											@ nli,010 PSAY STR0083 + STR0087 //"Estacionamento    :"###" Gratuito"
											
										Case (ACD->ACD_TIPEXP == "5" )
											@ nli,010 PSAY STR0083 + STR0088 //"Estacionamento    :"###" Convenio/Manobrista"
											
										Case (ACD->ACD_TIPEXP == "6" )
											@ nli,010 PSAY STR0083 + STR0089 //"Estacionamento    :"###" Gratuito c/ Manobrista"
											
									EndCase
									
									@ nli,110 PSAY STR0072 + AllTrim(ACD->ACD_ENDEST)PICTURE PesqPict("ACD","ACD_ENDEST") //"Endereço          : "
									TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)

									@ nli,010 PSAY STR0090 //"Grade                      Tema                                      Hr.Ini Hr.Fim Data      Sala         Palestrante                     Empresa"
									TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									
									DbSelectArea("ACE")
									DbSetOrder(1)
									If MsSeek(xFilial("ACE") + ACD->ACD_CODIGO)
										While 	!Eof() 										.And. ;
													(ACE->ACE_FILIAL == xFilial("ACE")) 	.And. ;
													(ACE->ACE_CODIGO == ACD->ACD_CODIGO)
											
											
											
											@ nli,010 PSAY AllTrim(ACE->ACE_GRADE )PICTURE PesqPict("ACE","ACE_GRADE" )	//GRADE
											@ nli,037 PSAY AllTrim(ACE->ACE_TEMA  )PICTURE PesqPict("ACE","ACE_TEMA"  )	//TEMA
											@ nli,079 PSAY AllTrim(ACE->ACE_HRINI )PICTURE PesqPict("ACE","ACE_HRINI" )	//HORA INICIAL
											@ nli,086 PSAY AllTrim(ACE->ACE_HRFIM )PICTURE PesqPict("ACE","ACE_HRFIM" )	//HORA FINAL
											@ nli,094 PSAY TRANSFORM(ACE->ACE_DATA , PesqPict("ACE","ACE_DATA"  )) 	   	//DATA
											@ nli,105 PSAY AllTrim(ACE->ACE_SALA  )PICTURE PesqPict("ACE","ACE_SALA"  )	//SALA
											@ nli,116 PSAY AllTrim(ACE->ACE_PALEST)PICTURE PesqPict("ACE","ACE_PALEST")	//PALESTRANTE
											@ nli,149 PSAY AllTrim(ACE->ACE_EMP   )PICTURE PesqPict("ACE","ACE_EMP"   )	//EMPRESA
											
											TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
											
											
											DbSkip()
										End
									EndIf
									
									@ nli,010 PSAY  __PrtThinLine()
									TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
									
									
								Endif
							Endif
							
							
							
							DbSelectarea("SUW") // Laco do suw
							DbSkip()
						End
					EndIf
				Endif
	#IFNDEF TOP
			EndIf	// SUO
			DbSelectarea(cAC7) // Laco do AC7
			DbSkip()
		End
	Endif // seek do AC7
	#ENDIF
	
	DbSelectArea(cAC6)
	DbSkip()
End

If lTot
	lTot := .F.
	TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay __PrtThinLine()                                 
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@nLi,000 PSAY STR0008 + cTotMeta              //"Faturamento Previsto : "
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay __PrtThinLine()                                 
	TkIncLine(@nLi,3,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso nada tenha sido impresso, entao imprime uma menssagem de aviso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLi == 0
	TkIncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay STR0091 // //"Nao Existem dados a serem impressos para este relatorio com os parametros informados"
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o rodape do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Roda(cbCont,cbText,Tamanho)

#IFDEF TOP
	DbSelectArea(cAC6)
	DbCloseArea()
	ChkFile(cAC6)
#ENDIF

Set Device To Screen
If ( aReturn[5] = 1 )
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TKR026VALCAMP³Autor³Rafael M. Quadrotti   ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao dos parametros de campanha                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Call Center - Gerencia de Campanhas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function TkR026ValCamp(cMeta)
Local lRet  := .F.
Local cAlias:= Alias()

DbSelectArea("AC7")
DbSetOrder(1)
MsSeek(xFilial("AC7") + cMeta)

While !Eof() .And. (xFilial("AC7") == AC7->AC7_FILIAL) .And. (AC7->AC7_META == cMeta)
	
	If (AC7->AC7_CODCAM >= Mv_Par03) .And. (AC7->AC7_CODCAM <= Mv_Par04)
		lRet:= .T.
		Exit
	EndIf
	
	DbSkip()
End

DbSelectArea(cAlias)

Return(lRet)   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TKR026RptDef ³ Autor ³Michel W. Mosca     ³ Data ³18/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina que define os itens que serao apresentados no relato-³±±
±±³          ³rio de Emissao de Metas de Campanhas no release 4.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tkr026RptDef()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function Tkr026RptDef()
Local oReport 				//Objeto relatorio TReport (Release 4)
Local oSection1             //Objeto secao 1 do relatorio (Cabecalho, dados da meta atendimento)
Local oSection2             //Relaçãp de campanhas associadas a meta
Local oSection3             //Lista de Campanhas que participam da meta
Local oSection4             //Lista de Scripts que participam da meta
Local oSection5             //Lista de Scripts que participam da meta
Local oSection6             //Lista de Produtos que participam da meta
Local oSection7             //Lista de Produtos que participam da meta
Local oSection8				//Lista de eventos que participam da meta
Local oSection9				//Lista de grades do evento que participam da meta
Local cAC6 := "AC6"     	//Alias da consulta Embedded SQL
Local cAC7 := "AC7"     	//Alias da consulta Embedded SQL
Local cSUO := "SUO"      	//Alias da consulta Embedded SQL
Local cSUZ := "SUZ"     	//Alias da consulta Embedded SQL
Local cACD := "ACD"     	//Alias da consulta Embedded SQL
Local cSB1 := "SB1"     	//Alias da consulta Embedded SQL
Local cSUH := "SUH"     	//Alias da consulta Embedded SQL
Local cSUW := "SUW"     	//Alias da consulta Embedded SQL
Local cACE := "ACE"     	//Alias da consulta Embedded SQL
                                                                    

#IFDEF TOP
	cAC6	:= GetNextAlias()						// Pega o proximo Alias Disponivel	
	cSUO	:= cAC6	
	cAC7	:= cAC6
	cSUW	:= GetNextAlias()						// Pega o proximo Alias Disponivel		 
	cSUZ	:= GetNextAlias()						// Pega o proximo Alias Disponivel		 
	cSUH	:= GetNextAlias()						// Pega o proximo Alias Disponivel		 
	cSB1	:= GetNextAlias()						// Pega o proximo Alias Disponivel		 
	cACD	:= GetNextAlias()						// Pega o proximo Alias Disponivel		 
	cACE	:= GetNextAlias()						// Pega o proximo Alias Disponivel		 		
#ENDIF                   


//"Emissão de Metas de Campanha. " # //"Este programa ira emitir uma relacao das Metas relacionan-"
//"do-as a suas respectivas Campanhas, Scripts e Eventos se " # //"desejado. "ao considerados apenas os ORCAMENTOS e PEDIDOS."
DEFINE REPORT oReport NAME "TMKR026" TITLE STR0001 PARAMETER "TMK026" ACTION {|oReport| Tkr026PrtRpt( oReport, cAC6, cSUO, cAC7, cSUZ, cACD, cSB1, cSUH, cSUW, cACE )} DESCRIPTION STR0002 + 	STR0003 + STR0004

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao1 do relatorio, informando que o arquivo principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection1 OF oReport TITLE STR0092 TABLES "AC6"			//"Metas Vendas/Marketing"
DEFINE SECTION oSection2 OF oSection1 TITLE STR0093 TABLES "AC7"		//"Campanhas x Metas"
DEFINE SECTION oSection3 OF oSection2 TITLE STR0094 TABLES "SUO"   		//"Campanhas"
DEFINE SECTION oSection4 OF oSection3 TITLE STR0095 TABLES "SUW"   		//"Script Dinamico x Campanha"
DEFINE SECTION oSection5 OF oSection4 TITLE STR0096 TABLES "SUZ"   		//"Script Dinamico"
DEFINE SECTION oSection6 OF oSection4 TITLE STR0097 TABLES "SUZ"   		//"Midia relacionada aos itens da campanha"
DEFINE SECTION oSection7 OF oSection4 TITLE STR0098 TABLES "SB1"   		//"Produtos"
DEFINE SECTION oSection8 OF oSection4 TITLE STR0099 TABLES "ACD"   		//"Eventos"
DEFINE SECTION oSection9 OF oSection8 TITLE STR0100 TABLES "ACE"       	//"Grade de Eventos"


DEFINE CELL NAME "AC6_META" OF oSection1 Alias "AC6" // //"Meta: "
DEFINE CELL NAME "AC6_TITULO" OF oSection1 Alias "AC6"// //"Título 
DEFINE CELL NAME "AC6_OBJETI" OF oSection1 Alias "AC6"  // //"Objetivo: "
DEFINE CELL NAME "AC6_DTINI" OF oSection1 Alias "AC6"
DEFINE CELL NAME "AC6_DTFIM" OF oSection1 Alias "AC6"
DEFINE CELL NAME "AC6_TOTFAT" OF oSection1 Alias "AC6"  

DEFINE CELL NAME "AC7_CODCAM" OF oSection2 Alias "AC7"

DEFINE CELL NAME "UO_CODCAMP" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_DESC" 		OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_OBJETIV" 	OF oSection3 Alias "SUO" 												
DEFINE CELL NAME "UO_DTINI" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_DTFIM" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "" 			OF oSection3 Alias "SUO" BLOCK{||(cSUO)->UO_TIPO + " - " + IF((cSUO)->UO_TIPO == "2",STR0020,STR0021)} TITLE STR0019  //"Tipo              : "###"Ativo"###"Receptivo"										
DEFINE CELL NAME "" 			OF oSection3 Alias "SUO" BLOCK{||IF((cSUO)->UO_ATENDIM == "1",(cSUO)->UO_ATENDIM  + " - " + STR0023,IF((cSUO)->UO_ATENDIM == "2",(cSUO)->UO_ATENDIM  + " - " + STR0024,IF((cSUO)->UO_ATENDIM == "3",(cSUO)->UO_ATENDIM  + " - " + STR0025,IF((cSUO)->UO_ATENDIM == "4",(cSUO)->UO_ATENDIM  + " - " + STR0026,""))))} TITLE STR0022										
DEFINE CELL NAME "UO_PUBALVO" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "" 			OF oSection3 Alias "SUO" BLOCK{||Posicione("SX5",1,xFilial("SX5") + "T6" + (cSUO)->UO_PUBALVO,"X5DESCRI()")} TITLE STR0028	//"Descrição         : "									
DEFINE CELL NAME "UO_RESP" 		OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_COORDEN" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_DEPTO" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_META" 		OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_METAOP" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_CUSTO" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_PREVEND" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_RETORNO" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_PRELEAD" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_TOTSUC" 	OF oSection3 Alias "SUO"										
DEFINE CELL NAME "UO_TOTFRA" 	OF oSection3 Alias "SUO"										

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir Script³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "UW_CODSCRI" 	OF oSection4 Alias "SUW" 									
										
DEFINE CELL NAME "UZ_CODSCRI" 	OF oSection5 Alias "SUZ"										
DEFINE CELL NAME "UZ_DESC" 		OF oSection5 Alias "SUZ"	//"Título            : "											
DEFINE CELL NAME "UZ_TEMPO" 	OF oSection5 Alias "SUZ"											
DEFINE CELL NAME "" 			OF oSection5 Alias "SUZ" BLOCK{||IF((cSUZ)->UZ_TIPO == "1",STR0023,IF((cSUZ)->UZ_TIPO == "2",STR0024,IF((cSUZ)->UZ_TIPO == "3",STR0025,IF((cSUZ)->UZ_TIPO == "4",STR0026,""))))} TITLE STR0042 SIZE 10											
DEFINE CELL NAME "" 			OF oSection5 Alias "SUZ" BLOCK{||IF((cSUZ)->UZ_TIPO == "1",STR0044,STR0045)} TITLE STR0043 SIZE 10											
DEFINE CELL NAME "" 			OF oSection5 Alias "SUZ" BLOCK{||IF((cSUZ)->UZ_ARMRESP == "1",STR0047,STR0048)} TITLE STR0046 SIZE 10											
DEFINE CELL NAME "UZ_SCORMIN" 	OF oSection5 Alias "SUZ"											
DEFINE CELL NAME "" 			OF oSection5 Alias "SUZ" BLOCK{||(cSUZ)->UZ_PROCMIN + " - " + SubStr(Posicione("SX5",1,xFilial("SX5") + "E3" + (cSUZ)->UZ_PROCMIN,"X5DESCRI()"),1,40)} TITLE STR0050 SIZE 40											
DEFINE CELL NAME "" 			OF oSection5 Alias "SUZ" BLOCK{||Transform( (cSUZ)->UZ_SCORMAX  ,PesqPict("SUZ","UZ_SCORMAX"))} TITLE STR0051	 SIZE 10										
DEFINE CELL NAME "" 			OF oSection5 Alias "SUZ" BLOCK{||(cSUZ)->UZ_PROCMAX + " - " + SubStr(Posicione("SX5",1,xFilial("SX5") + "E3" + (cSUZ)->UZ_PROCMAX,"X5DESCRI()"),1,40)} TITLE STR0052 SIZE 40											

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao da Midia relacionada aos itens da campanha.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "UH_MIDIA"		OF oSection6 Alias "SUH"
DEFINE CELL NAME "UH_DESC" 		OF oSection6 Alias "SUH"
DEFINE CELL NAME ""				OF oSection6 Alias "SUH" BLOCK{||Posicione("SX5",1,xFilial("SX5")+"T4"+(cSUH)->UH_TIPO ,"X5_DESCRI")} TITLE STR0019 SIZE 40  //"Tipo              : "										
DEFINE CELL NAME ""				OF oSection6 Alias "SUH" BLOCK{||IF((cSUH)->UH_BOUND == "1",STR0055,IF((cSUH)->UH_BOUND == "2",STR0056,STR0057))} TITLE STR0054 SIZE 20 //"Ligação           :										

DEFINE CELL NAME "B1_COD" 		OF oSection7 Alias "SB1"										
DEFINE CELL NAME "B1_DESC" 		OF oSection7 Alias "SB1"										
DEFINE CELL NAME "" 			OF oSection7 Alias "SB1" BLOCK{||Posicione("SX5",1,xFilial("SX5")+"02"+(cSB1)->B1_TIPO ,"X5_DESCRI")} TITLE STR0019 SIZE 20		//"Tipo              : "								
DEFINE CELL NAME "B1_UM" 		OF oSection7 Alias "SB1"										

DEFINE CELL NAME "ACD_CODIGO" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_DESC" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_TEMA" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "" 			OF oSection8 Alias "ACD" BLOCK{||IF((cACD)->ACD_TIPEXP == "1",STR0063,IF((cACD)->ACD_TIPEXP == "2",STR0064,IF((cACD)->ACD_TIPEXP == "3",STR0065,IF((cACD)->ACD_TIPEXP == "4",STR0066,IF((cACD)->ACD_TIPEXP == "5",STR0067,IF((cACD)->ACD_TIPEXP == "6",STR0068,""))))))} TITLE STR0062 SIZE 50	//"Exposição         :				
DEFINE CELL NAME "" 			OF oSection8 Alias "ACD" BLOCK{||If((cACD)->ACD_GRATUI = "1",STR0047,STR0048)} TITLE STR0069 SIZE 5  //"Gratuito 					
DEFINE CELL NAME "ACD_PRECO" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_LOCAL" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_END" 		OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_MUN" 		OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_EST" 		OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_PAIS" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_TEL" 		OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_HPAGE" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_EMAIL" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_DTINI" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_DTFIM" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_HRINI" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "ACD_HRFIM" 	OF oSection8 Alias "ACD"					
DEFINE CELL NAME "" 			OF oSection8 Alias "ACD" BLOCK{||IF((cACD)->ACD_ESTAC == "1",STR0084,IF((cACD)->ACD_TIPEXP == "2",STR0085,IF((cACD)->ACD_TIPEXP == "3",STR0086,IF((cACD)->ACD_TIPEXP == "4",STR0087,IF((cACD)->ACD_TIPEXP == "5",STR0088,IF((cACD)->ACD_TIPEXP == "6",STR0089,""))))))} TITLE STR0083 SIZE 30	//"Estacionamento    :					
DEFINE CELL NAME "ACD_ENDEST" 	OF oSection8 Alias "ACD"					
											
DEFINE CELL NAME "ACE_GRADE" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_TEMA" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_HRINI" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_HRFIM" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_DATA" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_SALA" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_PALEST" 	OF oSection9 Alias "ACE"		
DEFINE CELL NAME "ACE_EMP" 		OF oSection9 Alias "ACE"		
		

Return(oReport)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Tkr026PrtRpt ³ Autor ³Michel W. Mosca     ³ Data ³21/08/2006³±±
±±³          ³             ³       ³                    ³      ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina responsavel pela impressao do relatorio de Emissao de³±±
±±³          ³Metas de campanhas no release 4.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tkr026PrtRept(ExpO1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,ExpC7    ³±±
±±³          ³               ,ExpC8,ExpC9,ExpC10)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = objeto relatorio                                   ³±±
±±³          ³ ExpC2 = alias da query atual                               ³±±
±±³          ³ ExpC3 = alias da query atual                               ³±±
±±³          ³ ExpC4 = alias da query atual                               ³±±
±±³          ³ ExpC5 = alias da query atual                               ³±±
±±³          ³ ExpC6 = alias da query atual                               ³±±
±±³          ³ ExpC7 = alias da query atual                               ³±±
±±³          ³ ExpC8 = alias da query atual                               ³±±
±±³          ³ ExpC9 = alias da query atual                               ³±±
±±³          ³ ExpC10 = alias da query atual                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tkr026PrtRpt(	oReport, 	cAC6, 		cSUO, 		cAC7,; 
								cSUZ, 		cACD, 		cSB1, 		cSUH,; 
								cSUW, 		cACE)
Local oSection1 := oReport:Section(1)		//Objeto secao 1 do relatorio (Cabecalho, dados da meta atendimento)	
Local oSection2 := oSection1:Section(1) 	//Relaçãp de campanhas associadas a meta
Local oSection3 := oSection2:Section(1) 	//Lista de Campanhas que participam da meta
Local oSection4 := oSection3:Section(1) 	//Lista de Scripts que participam da meta
Local oSection5 := oSection4:Section(1) 	//Lista de Scripts que participam da meta
Local oSection6 := oSection4:Section(2) 	//Lista de Produtos que participam da meta
Local oSection7 := oSection4:Section(3) 	//Lista de Produtos que participam da meta
Local oSection8 := oSection4:Section(4)		//Lista de eventos que participam da meta
Local oSection9 := oSection8:Section(1)		//Lista de grades do evento que participam da meta
Local cFiltro	:= ""      					//String contendo o filtro de busca a ser utilizado com DBF
#IFDEF TOP
	Local cWhere	:= ""						//String contendo condicoes da clausula Where para pesquisa em TOP
#ENDIF


#IFDEF TOP          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros do tipo Range em expressao SQL para ser utilizada na query ³
	//³Exemplo Word, nao intervalos pre definidos (mais utilizado pelo RH - Ferias)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr("TMK026")      


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao sejam definidas as campanhas a data passa a ser ³
	//³a regra de validacao.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere := "% "
	If Empty(MV_PAR01) .AND. (("ZZZ" $(MV_PAR02)) .OR. ("zzz" $(MV_PAR02)) .OR. (Empty(MV_PAR02)) )
		cWhere +=	" AC6.AC6_DTINI >= '" + DtoS(mv_par05) + "' AND " +;
					"  AC6.AC6_DTFIM <= '" + DtoS(mv_par06) + "' AND "
	EndIf     
	cWhere += " AC7_CODCAM BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "	
	cWhere += " %"	
	    	
	BEGIN REPORT QUERY oSection1 
	 	BeginSQL alias cAC6
	           SELECT 	AC6_META, 	AC6_TITULO, 	AC6_OBJETI, 	AC6_DTINI, 
	           			AC6_DTFIM, 	AC6_TOTFAT,	
						AC7_CODCAM,	AC7_META, AC7_FILIAL,
						UO_CODCAMP, UO_DESC, 	UO_OBJETIV, 	UO_DTINI, 
						UO_DTFIM, 	UO_TIPO, 	UO_ATENDIM, 	UO_PUBALVO, 	
						UO_RESP, 	UO_COORDEN, UO_DEPTO, 		UO_META,  
						UO_METAOP, 	UO_CUSTO, 	UO_PREVEND, 	UO_RETORNO, 
						UO_PRELEAD, UO_TOTSUC, 	UO_TOTFRA,		UO_FILIAL	           			         			

	           FROM     %table:AC6% AC6, %table:AC7% AC7, %table:SUO% SUO 
	           WHERE  	AC6_FILIAL = %xfilial:AC6% 							AND
				 		AC6_META BETWEEN %exp:mv_par01% AND %exp:mv_par02% AND
				 		AC7_FILIAL 	= %xfilial:AC7% 						AND
				 		AC7_META 	= AC6_META 								AND						
						UO_FILIAL 	= %xfilial:SUO% 						AND
						UO_CODCAMP 	= AC7_CODCAM							AND                     
						%exp:cWhere%
						AC7.%notDel% 	           							AND						
				 		AC6.%notDel% 	           							AND						
						SUO.%notDel% 										 			           
	           ORDER BY %order:AC6%
	    EndSql    
	END REPORT QUERY oSection1

	oSection2:SetParentQuery() 
	oSection2:SetParentFilter({|cParam| (cAC7)->AC7_META == cParam},{|| (cAC6)->AC6_META })	
                               
	oSection3:SetParentQuery() 
	oSection3:SetParentFilter({|cParam| (cSUO)->UO_CODCAMP == cParam},{|| (cAC7)->AC7_CODCAM })		
	oSection3:SetParentFilter({|cParam| (cAC7)->AC7_META == cParam},{|| (cAC6)->AC6_META })		
	
	BEGIN REPORT QUERY oSection4
		BeginSQL alias cSUW 
			SELECT UW_CODSCRI,	UW_MIDIA,	UW_PRODUTO,		UW_CODEVE 
			FROM %table:SUW% SUW
			WHERE	UW_FILIAL	=	%xFilial:SUW%	AND
					UW_CODCAMP	=	%report_param:(cSUO)->UO_CODCAMP%	AND
					SUW.%notDel%
			ORDER BY %order:SUW%
		EndSql	
	END REPORT QUERY oSection4

	BEGIN REPORT QUERY oSection5
		BeginSQL alias cSUZ 
			SELECT SUZ.* 
			FROM %table:SUZ% SUZ
			WHERE	UZ_FILIAL	=	%xFilial:SUZ%	AND
					UZ_CODSCRI	=	%report_param:(cSUW)->UW_CODSCRI%	AND
					SUZ.%notDel%
			ORDER BY %order:SUZ%
		EndSql	
	END REPORT QUERY oSection5	
	oSection5:SetLineCondition({||!Empty((cSUW)->UW_CODSCRI)})

	BEGIN REPORT QUERY oSection6
		BeginSQL alias cSUH 
			SELECT SUH.* 
			FROM %table:SUH% SUH
			WHERE	UH_FILIAL	=	%xFilial:SUH%	AND
					UH_MIDIA	=	%report_param:(cSUW)->UW_MIDIA% 	AND
					SUH.%notDel%
			ORDER BY %order:SUH%
		EndSql	
	END REPORT QUERY oSection6		
	oSection6:SetLineCondition({||!Empty((cSUW)->UW_MIDIA)})

	BEGIN REPORT QUERY oSection7
		BeginSQL alias cSB1
			SELECT SB1.* 
			FROM %table:SB1% SB1
			WHERE	B1_FILIAL	=	%xFilial:SB1%	AND
					B1_COD	=	%report_param:(cSUW)->UW_PRODUTO%	AND
					SB1.%notDel%
			ORDER BY %order:SB1%
		EndSql	
	END REPORT QUERY oSection7	
	oSection7:SetLineCondition({||!Empty((cSUW)->UW_PRODUTO)})	
    
	BEGIN REPORT QUERY oSection8
		BeginSQL alias cACD
			SELECT ACD.* 
			FROM %table:ACD% ACD
			WHERE	ACD_FILIAL	=	%xFilial:ACD%	AND
					ACD_CODIGO	=	%report_param:(cSUW)->UW_CODEVE% 	AND
					ACD.%notDel%
			ORDER BY %order:ACD%
		EndSql	
	END REPORT QUERY oSection8
	oSection8:SetLineCondition({||!Empty((cSUW)->UW_CODEVE)})	

	BEGIN REPORT QUERY oSection9
		BeginSQL alias cACE
			SELECT ACE.* 
			FROM %table:ACE% ACE
			WHERE	ACE_FILIAL	=	%xFilial:ACE%	AND
					ACE_CODIGO	=	%report_param:(cACD)->ACD_CODIGO%	AND
					ACE.%notDel%
			ORDER BY %order:ACE%
		EndSql	
	END REPORT QUERY oSection9
	oSection9:SetLineCondition({||ACE->ACE_CODIGO == ACD->ACD_CODIGO})		



#ELSE 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Utilizar a funcao MakeAdvlExpr, somente quando for utilizar o range de parametros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr("TMK026")       
	DbSelectArea("AC6")
	DbSetOrder(1)   
	oReport:SetMeter(RecCount())
	

	cFilro := "AC6_FILIAL = 	'" + xFilial("AC6") + "'	.AND. "
	cFilro += "AC6_META   >= 	'" + Mv_PAR01 		+ "' 	.AND. "
	cFilro += "AC6_META   <= 	'" + Mv_PAR02 		+ "' "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao sejam definidas as metas o codigo passa a validar tambem ³
	//³a data das metas para emissao.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(MV_PAR01) .AND. ("ZZZ" $(MV_PAR02) .OR. "zzz" $(MV_PAR02))
		cFiltro += ".AND. AC6_DTINI >= '" + Mv_PAR05 + "' .AND. "
		cFiltro += " AC6_DTFIM <= '" + Mv_PAR06 + "' "		
	EndIf	     
	
	oSection1:SetFilter( cFiltro ) 
	oSection1:SetLineCondition({||TkR026ValCamp(AC6->AC6_META)})              
	
	oSection2:SetRelation({||xFilial('AC7') + AC6->AC6_META},"AC7",1)
	oSection2:SetParentFilter({|cParam| AC7->AC7_FILIAL == cParam},{|| xFilial("AC7") })	
	oSection2:SetParentFilter({|cParam| AC7->AC7_META == cParam},{|| AC6->AC6_META })	
	

	oSection3:SetRelation({||xFilial('SUO') + AC7->AC7_CODCAM},"SUO",1)	
	oSection3:SetParentFilter({|cParam| SUO->UO_CODCAMP == cParam},{|| AC7->AC7_CODCAM })		
	

	oSection4:SetRelation({||xFilial('SUW') + SUO->UO_CODCAMP},"SUW",1)	
	oSection4:SetParentFilter({|cParam| SUW->UW_FILIAL == cParam},{|| xFilial("SUW") })
	oSection4:SetParentFilter({|cParam| SUW->UW_CODCAMP == cParam},{|| SUO->UO_CODCAMP })	
	
	oSection5:SetRelation({||xFilial("SUZ") + SUW->UW_CODSCRI},"SUZ",1)
	oSection5:SetParentFilter({|cParam|	SUZ->UZ_CODSCRI == cParam},{||SUW->UW_CODSCRI})
	oSection5:SetLineCondition({||!Empty(SUW->UW_CODSCRI)})
	
	oSection6:SetRelation({||xFilial("SUH") + SUW->UW_MIDIA},"SUH",1)	
	oSection6:SetParentFilter({|cParam| SUH->UH_MIDIA == cParam},{||SUW->UW_MIDIA})
	oSection6:SetLineCondition({||!Empty(SUW->UW_MIDIA)})

	
	oSection7:SetRelation({||xFilial("SB1") + SUW->UW_PRODUTO},"SB1",1)
	oSection7:SetParentFilter({|cParam| SB1->B1_COD == cParam},{||SUW->UW_PRODUTO})
	oSection7:SetLineCondition({||!Empty(SUW->UW_PRODUTO)})	

	oSection8:SetRelation({||xFilial("ACD") + SUW->UW_CODEVE},"ACD",1)
	oSection8:SetParentFilter({|cParam| ACD->ACD_CODIGO == cParam},{||SUW->UW_CODEVE})
	oSection8:SetLineCondition({||!Empty(SUW->UW_CODEVE)})	

	oSection9:SetRelation({||xFilial("ACE") + ACD->ACD_CODIGO},"ACE",1)
	oSection9:SetParentFilter({|cParam| ACE->ACE_CODIGO == cParam},{||ACD->ACD_CODIGO})
	oSection9:SetParentFilter({|cParam| ACE->ACE_FILIAL == xFilial("ACE")},{||})	
	oSection9:SetLineCondition({||ACE->ACE_CODIGO == ACD->ACD_CODIGO})		


#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quebra a linha, caso existam muitas colunas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection1:SetLineStyle()
oSection3:SetLineStyle()
oSection5:SetLineStyle()
oSection6:SetLineStyle()
oSection7:SetLineStyle()
oSection8:SetLineStyle()
oSection9:SetLineBreak()

oSection2:Cell("AC7_CODCAM"):Disable()   
oSection4:Cell("UW_CODSCRI"):Disable()

oSection2:SetLeftMargin(5)
oSection3:SetLeftMargin(5)
oSection4:SetLeftMargin(10)
oSection5:SetLeftMargin(10)    
oSection6:SetLeftMargin(10)
oSection7:SetLeftMargin(10)
oSection8:SetLeftMargin(10)
oSection9:SetLeftMargin(10)

//Habilita/Desabilita a exibicao de secoes conforme os parametros definidos
If (Mv_Par07 <> 1)  .OR.  (Mv_Par08 <> 1)
	If (MV_PAR07 <> 1)
		oSection4:Hide()
		oSection5:Hide()             
		oSection6:Hide()
		oSection7:Hide()
	EndIf                             	
	If (MV_PAR08 <> 1)
		oSection8:Hide()	
		oSection9:Hide()
	EndIf
EndIf

oSection1:SetPageBreak()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a impressao dos dados, de acordo com o filtro ou query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Print()



Return(.T.)

