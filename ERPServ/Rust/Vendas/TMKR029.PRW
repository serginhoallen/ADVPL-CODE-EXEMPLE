#INCLUDE "TMKR029.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
#DEFINE CRLF CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMKR029  ³ Autor ³ Rafael M. Quadrotti   ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Respostas de Scripts                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Call Center - Relatorios 			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andrea F. ³11/05/04³811   ³Revisao do Fonte e inclusao de novos campos ³±±
±±³          ³        ³      ³no cabecalho.                               ³±±
±±³Michel W. ³29/08/06³99199 ³Atualizacao relatorios release 4.           ³±±    
±±³Tatiana C.³06/10/06³109497³Chamada a variavel cAntPerg                 ³±±
±±³			 ³        ³		 ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function TMKR029()
Local oReport	//Objeto relatorio TReport (Release 4)

If !FindFunction("TRepInUse") .Or. !TRepInUse()
	TMKR029R3()	
Else               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("TMK029",.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                 			  ³
	//³ mv_par01            // Do Atendimento                             ³
	//³ mv_par02            // Ate o Atendimento                          ³
	//³ mv_par03            // Entidade                                   ³
	//³ mv_par04            // Da chave                                   ³
	//³ mv_par05            // Ate a chave                                ³
	//³ mv_par06            // Data Inicial                               ³
	//³ mv_par07            // Data Final                                 ³
	//³ mv_par08            // Operacao                                   ³
	//³ mv_par09            // Produto                                    ³
	//³ mv_par10 - Mv_par17 // Segmento 01 - 08                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := Tkr029RptDef()
	oReport:PrintDialog() 
EndIf
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMkr029R3 ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para criacao de relatorios de Emissao de respostas de³±±
±±³          ³Scripts  utilizando o release 3.	                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMkr029R3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMKR029R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel   	:= "TMKR029"  	 			// Nome do Arquivo utilizado no Spool
Local Titulo 	:= STR0001  				//"Emissão de Respostas de Scripts "
Local cDesc1 	:= STR0002 					//"Este programa ira emitir uma relacao dos Atendimentos "
Local cDesc2 	:= STR0003 					//"Call Center relacionados aos Scripts trabalhados e suas"
Local cDesc3 	:= STR0004 					//"respectivas respostas."
Local nomeprog	:= "TMKR029.PRW"			// nome do programa
Local cString 	:= "ACI"					// Alias utilizado na Filtragem
Local lDic    	:= .F. 						// Habilita/Desabilita Dicionario
Local lComp   	:= .F. 						// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro 	:= .T. 						// Habilita/Desabilita o Filtro

Private Tamanho := "G" 						// P/M/G
Private Limite  := 220 						// 80/132/220
Private aReturn := { 	STR0005	,;			// [1] Reservado para Formulario	 //"Zebrado"
						1		,;			// [2] Reservado para N§ de Vias
						STR0006	,;			// [3] Destinatario					 //"Administração"
						2		,;			// [4] Formato => 1-Comprimido 2-Normal
						2		,; 			// [5] Midia   => 1-Disco 2-Impressora
						1		,;			// [6] Porta ou Arquivo 1-LPT1... 4-COM1...
						""		,;			// [7] Expressao do Filtro
						1 } 				// [8] Ordem a ser selecionada
						// [9]..[10]..[n] Campos a Processar (se houver)
Private m_pag   := 1  				 		// Contador de Paginas
Private nLastKey:= 0  				 		// Controla o cancelamento da SetPrint e SetDefault
Private cPerg   := "TMK029"  		 		// Pergunta do Relatorio
Private aOrdem  := {}  				 		// Ordem do Relatorio


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                 			  ³
//³ mv_par01            // Do Atendimento                             ³
//³ mv_par02            // Ate o Atendimento                          ³
//³ mv_par03            // Entidade                                   ³
//³ mv_par04            // Da chave                                   ³
//³ mv_par05            // Ate a chave                                ³
//³ mv_par06            // Data Inicial                               ³
//³ mv_par07            // Data Final                                 ³
//³ mv_par08            // Operacao                                   ³
//³ mv_par09            // Produto                                    ³
//³ mv_par10 - Mv_par17 // Segmento 01 - 08                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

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

RptStatus({|lEnd| TK029Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TK029Imp ³ Autor ³ Rafael M. Quadrotti   ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao das Campanhas 								      ³±±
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
Static Function TK029Imp(lEnd,wnrel,cString,nomeprog,Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao Do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLi			:= 0			// Linha a ser impressa
Local nMax			:= 58			// Maximo de linhas suportada pelo relatorio
Local cbCont		:= 0			// Numero de Registros Processados
Local cbText		:= SPACE(10)	// Mensagem do Rodape
Local cCabec1		:= "" 			// Label dos itens
Local cCabec2		:= "" 			// Label dos itens

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis especificas para este relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nI			:= 0		// Contador
Local aLinhas		:= {}		// Recebe as linhas do memo
Local cACI			:= "ACI"	// Gerencia o alias entre top e dbf
Local lFirst   		:=.T.		// Variável de controle para impressao do cabecalho.
Local cAtend   		:= ""       // Codigo do atensdimento.
Local cEntChave		:= ""       // Chave da entidade.
Local cCampanha		:= ""       // Codigo da campanha.
Local cScript  		:= ""       // Codigo do Script
Local cPerg    		:= ""       // Codigo da pergunta
Local cResp    		:= ""       // Codigo da resposta
Local nScore   		:= 0        // Score das respostas
Local dAtend   		:= CTOD("//")// Data do atendimento
Local cAntPerg 		:= ""		// Pergunta anterior
Local cFolder  		:= ""       // Qual o atenimento (folder) trabalhado.

#IFDEF TOP
	Local aSetField		:= {}		// Parametros para SetField do alias principal
	Local cCampos		:= ""		// Campos do alias principal para select
	Local cQuery		:= ""		// Armazena a expressao da query para top
	Local cWhere 		:= ""		// Controle de segmentos.
#ENDIF

DbSelectArea(cACI)
DbSetOrder(2)
SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O indice utilizado é o índice por contato. Serao apresentadas as ³
//³ligações por Contato/Entidade em seguida os atendimentos e       ³
//³as respostas obtidas no Script.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


#IFDEF TOP
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chamo a funcao que monta a parte da query para validar os segmentos de negocios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Mv_Par03 == "SA1" .or. Mv_Par03 == "SUS"
		TKSegmento(	Mv_Par10,	Mv_Par11,	Mv_Par12,	Mv_Par13,;
					Mv_Par14,	Mv_Par15,	Mv_Par16,	Mv_Par17,;
					Mv_Par03,	"",			@cWhere)
	Endif



	TkSelect(cString, @cCampos, @aSetField)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Selecao dos Alias ACI - RESPOSTA DE SCRIPTS 		    		 	      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery :=	" SELECT	" + cCampos  +;
				" FROM " +  RetSqlName("ACI") + " ACI "
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementa na query a validacao dos segmentos de negocios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cWhere)
		cQuery += ", " + RetSqlName(Mv_Par11) + " " + Mv_Par11
	Endif

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Selecao do ACI³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery +=	" WHERE	ACI.ACI_FILIAL = '" + xFilial("ACI") + "' AND " +;
				" 		ACI.ACI_ATEND BETWEEN '" + Mv_Par01 + "' AND '" + Mv_Par02 + "' AND "
	
	Iif(!Empty(mv_par03),cQuery += "			ACI.ACI_ENTIDA = '" + ALLTRIM(Mv_Par03) + "' AND",)
	
	cQuery += "			ACI.ACI_CHAVE BETWEEN '" + Mv_Par04 + "' AND '" + Mv_Par05 + "' AND "
	cQuery += "			ACI.ACI_DATA BETWEEN '" + DTOS(Mv_Par06) + "' AND '" + DTOS(Mv_Par07) + "' AND "
	cQuery += "			ACI.D_E_L_E_T_ = ' ' "
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementa na query a validacao dos segmentos de negocios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cWhere)
		cQuery += " AND " + cWhere
	Endif


	cQuery +=	" ORDER BY " + SqlOrder(IndexKey())
	
	DbSelectArea(cACI)
	DbCloseArea()
	cQuery	:= ChangeQuery(cQuery)
	// MemoWrite("TMKR029.SQL", cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'ACI', .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos campos Data, Logico e Numerico.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(aSetField)
		TCSetField(cString, aSetField[nI][1], aSetField[nI][2], aSetField[nI][3], aSetField[nI][4])
	Next nI
	
	
#ELSE
	MsSeek(xFilial("ACI"))
#ENDIF

While	(!Eof()) 							.AND.;
		((cACI)->ACI_FILIAL == xFilial("ACI"))
	
	
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY STR0007 //"Cancelado pelo Operador." //
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(aReturn[7])) .AND. (!&(aReturn[7]))
		DbSelectArea(cACI)
		DbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacoes em CDX.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFNDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Avalia se o codigo do atendimento esta dentro do Range definido no pergunte.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (((cACI)->ACI_ATEND < Mv_Par01) .OR. ((cACI)->ACI_ATEND > Mv_Par02))
			DbSelectArea((cACI))
			DbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chamo a funcao que valida os segmentos de negocios³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Mv_Par03 == "SA1" .or. Mv_Par03 == "SUS"
			If !TKSegmento(	Mv_Par10,	Mv_Par11,	Mv_Par12,	Mv_Par13,;
							Mv_Par14,	Mv_Par15,	Mv_Par16,	Mv_Par17,;
							Mv_Par03,	(cACI)->ACI_CHAVE)
				DbSkip()
				Loop
			Endif
		Endif


	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se mudou o atendimento imprime o cabeçalho novamente.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAtend <> (cACI)->ACI_ATEND .or. cEntChave <> (cACI)->ACI_ENTIDA+(cACI)->ACI_CHAVE
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena os codigo do atendimento e dados do Script para impressao posterior³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAtend 		:= (cACI)->ACI_ATEND
		cEntChave 	:= (cACI)->ACI_ENTIDA+(cACI)->ACI_CHAVE
		
		cScript		:= (cACI)->ACI_CODSCR + " - " + Posicione("SUZ",1,xFilial("SUZ") + (cACI)->ACI_CODSCR,"UZ_DESC")
		cFormato 	:= IIf(Posicione("SUZ",1,xFilial("SUZ") + (cACI)->ACI_CODSCR,"UZ_FORMATO")=="1",STR0009,STR0010) // Atendimento // Pesquisa
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida se o atendimento selecionado pertence ao atendimento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Tk029ValAtend(cAtend,@cCampanha,@dAtend,cACI)
			DbSelectArea(cACI)
			DbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao for a primeira execucao imprime o totalizador        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lFirst
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,005 PSAY STR0011 + Transform(nScore,PesqPict("SUK","UK_SCORE"))	//"Score Total   : "
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,000 PSAY __PrtThinLine()
			TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados do cabecalho                   .³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nScore:= 0
		lFirst:= .F.
		TkIncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados do Contato .                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000 		PSAY PadR(STR0012,25)+ ":"
		@ nLi,PCol()+1 	PSAY ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,6)) //"Contato"
		@ nLi,Limite/2 	PSAY PadR(STR0013,25)+ ":"
		@ nLi,PCol()+1 	PSAY ALLTRIM(Posicione("SX2",1,(cACI)->ACI_ENTIDA,"X2NOME()")) //"Entidade"

		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000 		PSAY PadR(STR0027,25)+ ":"	//"Fone Com.1"
		@ nLi,PCol()+1 	PSAY ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,8)) + " - " + ;//DDD
							 ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,4)) //"Fone Com.1"
		@ nLi,Limite/2 	PSAY PadR(STR0014,25)+ ":"
		@ nLi,PCol()+1	PSAY ALLTRIM(TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,1))  //"Nome"

		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000 		PSAY PadR(STR0028,25)+ ":"			//"E-Mail"
		@ nLi,PCol()+1 	PSAY ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,10)) 
		@ nLi,Limite/2	PSAY PadR(STR0029,25)+ ":"			//"Telefone"
		@ nLi,Pcol()+1 	PSAY ALLTRIM(TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,9)) + " - " + ;//DDD
							 ALLTRIM(TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,6))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados do Atendimento .                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		IF (cACI)->ACI_ROTINA == "1"
			cFolder := STR0016 //" - TeleMarketing"
		ElseIf (cACI)->ACI_ROTINA == "2"
			cFolder := STR0017 //" - TeleVendas" 
		ElseIf (cACI)->ACI_ROTINA == "3"
			cFolder := STR0026 //" - TeleCobrança"			
		ElseIf Empty((cACI)->ACI_ROTINA) .AND. Empty((cACI)->ACI_ATEND)
			cFolder := STR0018 //"Executado pela agenda do operador..."
		Endif 
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
    	@ nLi,000  		PSAY PadR(STR0019,25)+ ":"   //"Atendimento"
		@ nLi,Pcol()+1 	PSAY AllTrim(cAtend) + cFolder 
		@ nLi,Limite/2	PSAY PadR(STR0030,25)+ ":" //"Município"
		@ nLi,Pcol()+1	PSAY TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,3)+ "/"+ TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,4)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000  		PSAY PadR(STR0020,25)+ ":"//"Data"
		@ nLi,Pcol()+1	PSAY Dtoc(dAtend)
		@ nLi,Limite/2 	PSAY PadR(STR0015,25)+ ":"//"Data da execução"
		@ nLi,PCol()+1 	PSAY DTOC((cACI)->ACI_DATA) 
		
		TkIncLine(@nLi,3,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000  		PSAY PadR(STR0022,25)+ ":"	//"Campanha"
		@ nLi,Pcol()+1	PSAY AllTrim(cCampanha)
		@ nLi,Limite/2	PSAY PadR(STR0023,25)+ ":"	//"Script"
		@ nLi,Pcol()+1	PSAY AllTrim(cScript) 
		@ nLi,Pcol()+5	PSAY PadR(STR0008,5) + ":"	// Formato
		@ nLi,Pcol()+1	PSAY AllTrim(cFormato) 
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida se o atendimento selecionado pertence ao atendimento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Tk029ValAtend(cAtend,@cCampanha,@dAtend,cACI)
			DbSelectArea(cACI)
			DbSkip()
			Loop
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o Script for diferente do Script Anterior imprime a identificacao do Script.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cScript		:= (cACI)->ACI_CODSCR + " - " + Posicione("SUZ",1,xFilial("SUZ") + (cACI)->ACI_CODSCR,"UZ_DESC")
		cFormato 	:= IIf(Posicione("SUZ",1,xFilial("SUZ") + (cACI)->ACI_CODSCR,"UZ_FORMATO")=="1",STR0009,STR0010) // Atendimento // Pesquisa
		
		If !lFirst
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,005 PSAY STR0011 + Transform(nScore,PesqPict("SUK","UK_SCORE"))//"Score Total   : "			
			TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			nScore:= 0
		EndIf
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000  		PSAY PadR(STR0022,25)+ ":"	//"Campanha"
		@ nLi,Pcol()+1	PSAY AllTrim(cCampanha)
		@ nLi,Limite/2	PSAY PadR(STR0023,25)+ ":"	//"Script"
		@ nLi,Pcol()+1	PSAY AllTrim(cScript) 
		@ nLi,Pcol()+5	PSAY PadR(STR0008,10)+ ":"	// Formato
		@ nLi,Pcol()+1	PSAY AllTrim(cFormato) 
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime as perguntas/respostas do script dinamico .                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSAY STR0024 //"Perguntas/Respostas                                                                                                                                                                               Score"
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSAY __PrtThinLine()
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	
	DbSelectArea("SUK")
	DbSetOrder(1)
	If MsSeek(xFilial("SUK") + (cACI)->ACI_CODIGO)
		While 	!Eof() 								.AND.;
			SUK->UK_FILIAL == xFilial("SUK")  		.AND.;
			SUK->UK_CODIGO == (cACI)->ACI_CODIGO
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso seja resposta do Tipo Multipla Escolha(checkbox) a pergunta não sera ³
			//³impressa mais de uma vez.                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF (Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODPERG,"UP_TIPOOBJ") == "2")
				If cAntPerg <> SUK->UK_CODPERG
					cPerg:= AllTrim(Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODPERG,"UP_DESC"))
					@nLi,006 PSAY cPerg
					cAntPerg := SUK->UK_CODPERG
					
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
				EndIf
			Else
				cPerg:= AllTrim(Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODPERG,"UP_DESC"))
				@nLi,006 PSAY cPerg
				cAntPerg := SUK->UK_CODPERG
				
				TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			EndIf	
			cResp:= AllTrim(Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODRESP,"UP_DESC")) + iif(Empty(SUK->UK_COMPRES),""," - ") +;
					AllTrim(SUK->UK_COMPRES) 
			
			If(!Empty(SUK->UK_CODMEMO)) 
				aLinhas := TkMemo(SUK->UK_CODMEMO, 170)
				For nI := 1 to Len(aLinhas)
					cResp+= aLinhas[nI]+CRLF+SPACE(10)
				Next nI           
				cResp+= CRLF
			EndIf	
				
			@nLi,010 PSAY "R: "+ cResp
				

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Respostas dissertativas nao imprimem a pontuacao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If Empty(SUK->UK_CODMEMO)
				@nLi,200 PSAY Alltrim(Transform(SUK->UK_SCORE,PesqPict("SUK","UK_SCORE")))
			EndIf
			nScore+= SUK->UK_SCORE
				
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
				
			
			DbSkip()
		End
		
	EndIf
	
	DbSelectArea(cACI)
	DbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime a pontuacao do último atendimento.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lFirst
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,005 PSAY STR0011 + Transform(nScore,PesqPict("SUK","UK_SCORE"))//"Score Total   : "
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSAY __PrtThinLine()
Else
	@ nLi:=1,005 PSAY STR0025//"Nao Existem dados a serem impressos para este relatorio com os parametros informados"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso nada tenha sido impresso, entao imprime uma menssagem de aviso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLi == 0
	TkIncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay STR0025 //"Nao Existem dados a serem impressos para este relatorio com os parametros informados"
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o rodape do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Roda(cbCont,cbText,Tamanho)

#IFDEF TOP
	DbSelectArea(cACI)
	DbCloseArea()
	ChkFile(cACI)
#ENDIF

Set Device To Screen
If ( aReturn[5] = 1 )
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Tk029ValAtend ³ Autor ³ Rafael M. Quadrotti³ Data ³21/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o atendimento (data, cliente...)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tk029ValAtend(cAtend,cCampanha,dAtend,cACI)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMKR029                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk029ValAtend(cAtend,cCampanha,dAtend,cACI)
Local lRet := .F.
Local nOper:= 0
Local aArea:= GetArea()
Local cAlias := ""

IF (cACI)->ACI_ROTINA=="1"
	cAlias := "SUC"                
ElseIf (cACI)->ACI_ROTINA=="2"
	cAlias := "SUA"              
ElseIf (cACI)->ACI_ROTINA=="3"
	cAlias := "ACF"         
ElseIf ( Empty((cACI)->ACI_ROTINA) .AND. Empty((cACI)->ACI_ATEND) ) .or. (cACI)->ACI_ROTINA=="4" // O Script foi executado pela agenda do Operador.
	cAlias := "ACI"       
EndIf

If cAlias <> "ACI"
	DbSelectArea(cAlias)
	DbSetOrder(1)
	MsSeek(xFilial(cAlias) + cAtend,.T.)
EndIf

If ((cACI)->ACI_DATA >= Mv_Par06) .AND. ((cACI)->ACI_DATA <= Mv_Par07)
	If cAlias == "SUC"
		nOper:= Val(SUC->UC_OPERACA)
		If (Mv_Par08 == 3) .Or. (nOper == Mv_Par08)
			
			If Tk029ValCli(cACI)
				If Tk029ValProd(cAtend,cAlias)
					dAtend   := (cACI)->ACI_DATA
					cCampanha:= (cACI)->ACI_CODCAM + " - " + Posicione("SUO",1,xFilial("SUO") + (cACI)->ACI_CODCAM,"UO_DESC")
					lRet:= .T.
				EndIf
			EndIf
		EndIf
	ELSEIF cAlias == "SUA"
		
		If Tk029ValCli(cACI)
			If Tk029ValProd(cAtend,cAlias)
				dAtend   := (cACI)->ACI_DATA
				cCampanha:= (cACI)->ACI_CODCAM + " - " + Posicione("SUO",1,xFilial("SUO") + (cACI)->ACI_CODCAM,"UO_DESC")
				lRet:= .T.
			EndIf
		EndIf
	ELSEIF cAlias == "ACF"
		If Tk029ValCli(cACI)
			dAtend   := (cACI)->ACI_DATA
			cCampanha:= (cACI)->ACI_CODCAM + " - " + Posicione("SUO",1,xFilial("SUO") + (cACI)->ACI_CODCAM,"UO_DESC")
			lRet:= .T.
		EndIf
		
	ELSEIF cAlias == "ACI"
		lRet:= .T.
		DbSelectarea("SUA")
		MsSeek("@#$%¨&")	// posiciona em eof()
		DbSelectarea("SUC")
		MsSeek("@#$%¨&")	// posiciona em eof()
		DbSelectArea((cACI)->ACI_ENTIDA)
		DbSetOrder(1)
		MsSeek((cACI)->ACI_CHAVE)
	EndIf
EndIf

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Tk029ValCli³ Autor ³ Rafael M. Quadrotti   ³ Data ³26/12/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o cliente ()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tk029ValCli(cACI)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMKR029                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk029ValCli(cACI)


Local lRet  := .T.
Local aArea := GetArea()

If (cACI)->ACI_CHAVE >= Mv_Par04 .and. (cACI)->ACI_CHAVE <= Mv_Par05
	IF Trim(Mv_Par03) = "SA1" .or. Trim(Mv_Par03) = "SUS"
		If !Empty(Mv_Par10+Mv_Par11+Mv_Par12+Mv_Par13+Mv_Par14+Mv_Par15+Mv_Par16+Mv_Par17)
			DbSelectArea(Trim(Mv_Par03))
			DbSetOrder(1)
			If MsSeek(xFilial(Trim(Mv_Par03)) + (cACI)->ACI_CHAVE)
				
				If AllTrim(Mv_Par03) == "SA1"
					
					If !Empty(Mv_Par10) .and. SA1->A1_SATIV1 <> Mv_Par10
						lRet:= .F.
					ElseIf !Empty(Mv_Par11) .and. SA1->A1_SATIV2 <> Mv_Par11
						lRet:= .F.
					ElseIf !Empty(Mv_Par12) .and. SA1->A1_SATIV3 <> Mv_Par12
						lRet:= .F.
					ElseIf !Empty(Mv_Par13) .and. SA1->A1_SATIV4 <> Mv_Par13
						lRet:= .F.
					ElseIf !Empty(Mv_Par14) .and. SA1->A1_SATIV5 <> Mv_Par14
						lRet:= .F.
					ElseIf !Empty(Mv_Par15) .and. SA1->A1_SATIV6 <> Mv_Par15
						lRet:= .F.
					ElseIf !Empty(Mv_Par16) .and. SA1->A1_SATIV7 <> Mv_Par16
						lRet:= .F.
					ElseIf !Empty(Mv_Par17) .and. SA1->A1_SATIV8 <> Mv_Par17
						lRet:= .F.
					EndIf
					
				Else
					
					If !Empty(Mv_Par10) .and. SUS->US_SATIV <> Mv_Par10
						lRet:= .F.
					ElseIf !Empty(Mv_Par11) .and. SUS->US_SATIV2 <> Mv_Par11
						lRet:= .F.
					ElseIf !Empty(Mv_Par12) .and. SUS->US_SATIV3 <> Mv_Par12
						lRet:= .F.
					ElseIf !Empty(Mv_Par13) .and. SUS->US_SATIV4 <> Mv_Par13
						lRet:= .F.
					ElseIf !Empty(Mv_Par14) .and. SUS->US_SATIV5 <> Mv_Par14
						lRet:= .F.
					ElseIf !Empty(Mv_Par15) .and. SUS->US_SATIV6 <> Mv_Par15
						lRet:= .F.
					ElseIf !Empty(Mv_Par16) .and. SUS->US_SATIV7 <> Mv_Par16
						lRet:= .F.
					ElseIf !Empty(Mv_Par17) .and. SUS->US_SATIV8 <> Mv_Par17
						lRet:= .F.
					EndIf
					
				EndIF
				
			Else
				lRet:= .F.
			EndIf
		EndIf
	EndIf
	
EndIf

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Tk029ValProd  ³ Autor ³ Rafael M. Quadrotti³ Data ³26/12/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o produto                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tk029ValProd(void)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMKR029                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk029ValProd(cAtend,cAlias)
Local lRet   := .F.
Local aArea  := GetArea()
Local cAli2  := ""
Local cCampo := ""
Local cCampo2:= ""
Local cCampo3:= ""


If cAlias == "SUC"
	cAli2 := "SUD"
ElseIf cAlias == "SUA"
	cAli2 := "SUB"
EndIf

If !Empty(Mv_Par09)
	DbSelectArea(cAli2)
	DbSetOrder(1)
	If MsSeek(xFilial(cAli2) + cAtend)
		cCampo := SubStr(cAli2,2,2)+ "_FILIAL"
		cCampo2:= SubStr(cAli2,2,2)+ "_CODIGO"
		cCampo3:= SubStr(cAli2,2,2)+ "_PRODUTO"
		
		Do While !Eof() .AND. (xFilial(cAli2) == (cAli2)->&cCampo) .AND. ((cAli2)->&cCampo2 == cAtend)
			If (cAli2)->&cCampo3 == Mv_Par09
				lRet:= .T.
				Exit
			EndIf
			DbSkip()
		EndDo
	EndIf
Else
	lRet:= .T.
EndIf

RestArea(aArea)

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TKR029RptDef ³ Autor ³Michel W. Mosca     ³ Data ³29/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina que define os itens que serao apresentados no relato-³±±
±±³          ³rio de Emissao de repostas de Script no release 4.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tkr029RptDef()                                             ³±±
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
Function Tkr029RptDef()
Local oReport 				//Objeto relatorio TReport (Release 4)
Local oSection1             //Objeto secao 1 do relatorio (Cabecalho, dados da meta atendimento)
Local oSection2             //Relaçãp de campanhas associadas a meta
Local cACI := "ACI"     	//Alias da consulta Embedded SQL

#IFDEF TOP
	cACI	:= GetNextAlias()						// Pega o proximo Alias Disponivel	
#ENDIF                   


//"Emissão de Respostas de Scripts " # //"Este programa ira emitir uma relacao dos Atendimentos "
//"Call Center relacionados aos Scripts trabalhados e suas" # //"respectivas respostas."
DEFINE REPORT oReport NAME "TMKR029" TITLE STR0001 PARAMETER "TMK029" ACTION {|oReport| Tkr029PrtRpt( oReport, cACI )} DESCRIPTION STR0002 + 	STR0003 + STR0004

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao1 do relatorio, informando que o arquivo principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection1 OF oReport TITLE STR0033 TABLES "ACI"		//Dados do Contato
DEFINE SECTION oSection2 OF oSection1 TITLE STR0034 TABLES "SUP"	//Itens do Script Dinamico	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os dados do Contato .                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,6))} TITLE STR0012 SIZE 50		 //"Contato"
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||ALLTRIM(Posicione("SX2",1,(cACI)->ACI_ENTIDA,"X2NOME()"))} TITLE STR0013 SIZE 40 //"Entidade"
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,8)) + " - " + ; //DDD
													 ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,4))} TITLE STR0027 SIZE 20 //"Fone Com.1"							 
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||ALLTRIM(TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,1))} TITLE STR0014 SIZE 50		//"Nome"
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||ALLTRIM(TkDadosContato((cACI)->ACI_CODCON,10))} TITLE STR0028  //"E-Mail"		
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||ALLTRIM(TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,9)) + " - " + ;//DDD
													 ALLTRIM(TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,6))} TITLE STR0029				//"Telefone"				 
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os dados do Atendimento .                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||AllTrim((cACI)->ACI_ATEND) + IF((cACI)->ACI_ROTINA == "1",STR0016,IF((cACI)->ACI_ROTINA == "2",STR0017,IF((cACI)->ACI_ROTINA == "3",STR0026,IF(Empty((cACI)->ACI_ROTINA) .AND. Empty((cACI)->ACI_ATEND),STR0018,""))))} TITLE STR0019 SIZE 30 		
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,3)+ "/"+ TkEntidade((cACI)->ACI_ENTIDA,(cACI)->ACI_CHAVE,4)} TITLE STR0030 SIZE 40	//"Município"	
DEFINE CELL NAME "S1DATEND" 			OF oSection1 Alias "ACI" TITLE STR0020 SIZE 10	//"Data"	
DEFINE CELL NAME "ACI_DATA" 	OF oSection1 Alias "ACI" //"Data da execução"		
DEFINE CELL NAME "S1CCAMP" 			OF oSection1 Alias "ACI" TITLE STR0022 SIZE 40 //"Campanha"		
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||AllTrim((cACI)->ACI_CODSCR + " - " + Posicione("SUZ",1,xFilial("SUZ") + (cACI)->ACI_CODSCR,"UZ_DESC"))} TITLE STR0023 SIZE 60			//"Script"
DEFINE CELL NAME "" 			OF oSection1 Alias "ACI" BLOCK{||IIf(Posicione("SUZ",1,xFilial("SUZ") + (cACI)->ACI_CODSCR,"UZ_FORMATO")=="1",STR0009,STR0010)} TITLE STR0008 SIZE 20		// Atendimento // Pesquisa

DEFINE CELL NAME "S2QUESTION"	OF oSection2 TITLE STR0031 SIZE 100 

DEFINE CELL NAME "S2SCORE"	OF oSection2 TITLE STR0032 SIZE 20  
	

Return(oReport)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Tkr029PrtRpt ³ Autor ³Michel W. Mosca     ³ Data ³29/08/2006³±±
±±³          ³             ³       ³                    ³      ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina responsavel pela impressao do relatorio de Emissao de³±±
±±³          ³Respostas de Scripts no release 4.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tkr029PrtRept(ExpO1,ExpC2)                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = objeto relatorio                                   ³±±
±±³          ³ ExpC2 = alias da query atual                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tkr029PrtRpt(	oReport, 	cACI,	cAntPerg)
Local oSection1 := oReport:Section(1)		//Objeto secao 1 do relatorio (Cabecalho, dados da meta atendimento)	
Local oSection2 := oSection1:Section(1) 	//Relaçãp de campanhas associadas a meta
Local dAtend   		:= CTOD("//")// Data do atendimento                                                                    
Local cAtend   		:= ""       // Codigo do atensdimento.
Local cCampanha		:= ""       // Codigo da campanha.       
Local nI			:= 0		// Contador
Local aLinhas		:= {}		// Recebe as linhas do memoLocal cPerg    		:= ""       // Codigo da pergunta
Local cResp    		:= ""       // Codigo da resposta
Local nScore   		:= 0        // Score das resposta
#IFDEF TOP
	Local cWhere	:= ""						//String contendo condicoes da clausula Where para pesquisa em TOP
	Local cTable	:= ""						//String para armazenar a tabela utilizada na verificação dos Segmentos de negócio
	Local cQuery    := ""						//String para armazenar parametros de busca adicionais
#ENDIF


#IFDEF TOP          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros do tipo Range em expressao SQL para ser utilizada na query ³
	//³Exemplo Word, nao intervalos pre definidos (mais utilizado pelo RH - Ferias)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr("TMK029") 
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chamo a funcao que monta a parte da query para validar os segmentos de negocios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Mv_Par03 == "SA1" .or. Mv_Par03 == "SUS"
		TKSegmento(	Mv_Par10,	Mv_Par11,	Mv_Par12,	Mv_Par13,;
					Mv_Par14,	Mv_Par15,	Mv_Par16,	Mv_Par17,;
					Mv_Par03,	"",			@cWhere)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementa na query a validacao dos segmentos de negocios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cWhere)
		cTable := "%, " + RetSqlName(Mv_Par11) + " " + Mv_Par11 + " %"
	Else
		cTable := "%%"
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementa na query a validacao dos segmentos de negocios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cWhere)
		cWhere =+ "% "
		cWhere += " AND "
	Else
		cWhere := "% "
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Selecao do ACI³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Iif(!Empty(mv_par03),cWhere += " ACI_ENTIDA = '" + ALLTRIM(Mv_Par03) + "' AND",)
	cWhere += " ACI_DATA 	BETWEEN 	'" + DTOS(Mv_Par06) + "' AND '" + DTOS(Mv_Par07) + "' 	AND "
	cWhere += " %"	
	    	
	BEGIN REPORT QUERY oSection1 
	 	BeginSQL alias cACI
	           SELECT	ACI_FILIAL,		ACI_ATEND,		ACI_CHAVE,		ACI_ENTIDA,
						ACI_CODIGO,		ACI_CODSCR,		ACI_CODCON,		ACI_ROTINA,
						ACI_DATA,		ACI_CODCAM	            	           			      			
	           FROM     %table:ACI% ACI %exp:cTable% 
	           WHERE  	ACI_FILIAL = %xfilial:ACI% 									AND
				 		ACI_ATEND 	BETWEEN		%exp:mv_par01% AND %exp:mv_par02% 	AND
				 		ACI_CHAVE 	BETWEEN 	%exp:Mv_Par04% AND %exp:Mv_Par05% 	AND			 			
						%exp:cWhere%
						ACI.%notDel% 	           							 			           
	           ORDER BY %order:ACI%
	    EndSql    
	END REPORT QUERY oSection1


#ELSE 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Utilizar a funcao MakeAdvlExpr, somente quando for utilizar o range de parametros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr("TMK029")       
	DbSelectArea("ACI")
	DbSetOrder(2)      
	MsSeek(xFilial("ACI"))
	oReport:SetMeter(RecCount())
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quebra a linha, caso existam muitas colunas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection1:SetLineStyle()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a impressao dos dados, de acordo com o filtro ou query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Init()
While	(!Eof()) 							.AND.;
		((cACI)->ACI_FILIAL == xFilial("ACI"))
	
	
	oReport:IncMeter()
	
	If oReport:Cancel()
		Exit
	EndIf
		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacoes em CDX.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFNDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Avalia se o codigo do atendimento esta dentro do Range definido no pergunte.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (((cACI)->ACI_ATEND < Mv_Par01) .OR. ((cACI)->ACI_ATEND > Mv_Par02))
			DbSelectArea((cACI))
			DbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chamo a funcao que valida os segmentos de negocios³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Mv_Par03 == "SA1" .or. Mv_Par03 == "SUS"
			If !TKSegmento(	Mv_Par10,	Mv_Par11,	Mv_Par12,	Mv_Par13,;
							Mv_Par14,	Mv_Par15,	Mv_Par16,	Mv_Par17,;
							Mv_Par03,	(cACI)->ACI_CHAVE)
				DbSkip()
				Loop
			Endif
		Endif


	#ENDIF		

	cAtend 		:= (cACI)->ACI_ATEND
	cEntChave 	:= (cACI)->ACI_ENTIDA+(cACI)->ACI_CHAVE

	If !Tk029ValAtend(cAtend,@cCampanha,@dAtend,cACI)
		DbSelectArea(cACI)
		DbSkip()
		Loop
	EndIf
    
	oSection1:Cell("S1DATEND"):SetValue(DTOC(dAtend))
	oSection1:Cell("S1CCAMP"):SetValue(cCampanha)	
	oSection1:SetPageBreak()
	oSection1:PrintLine()		
	oSection2:Init()	
	DbSelectArea("SUK")
	DbSetOrder(1)
	If MsSeek(xFilial("SUK") + (cACI)->ACI_CODIGO)
		While 	!Eof() 								.AND.;
			SUK->UK_FILIAL == xFilial("SUK")  		.AND.;
			SUK->UK_CODIGO == (cACI)->ACI_CODIGO
			                     
			oSection2:Cell("S2QUESTION"):SetValue("")
			oSection2:Cell("S2SCORE"):SetValue("")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso seja resposta do Tipo Multipla Escolha(checkbox) a pergunta não sera ³
			//³impressa mais de uma vez.                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF (Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODPERG,"UP_TIPOOBJ") == "2")
				If cAntPerg <> SUK->UK_CODPERG
					cPerg:= AllTrim(Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODPERG,"UP_DESC"))
					oSection2:Cell("S2QUESTION"):SetValue(cPerg)
					cAntPerg := SUK->UK_CODPERG
				EndIf
			Else
				cPerg:= AllTrim(Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODPERG,"UP_DESC"))
				oSection2:Cell("S2QUESTION"):SetValue(cPerg)
				cAntPerg := SUK->UK_CODPERG
			EndIf	 
			//IMPRIME A PERGUNTA
			oSection2:SetLeftMargin(2)
			oSection2:PrintLine()			
			cResp:= AllTrim(Posicione("SUP",2,xFilial("SUP") + (cACI)->ACI_CODSCR + SUK->UK_CODRESP,"UP_DESC")) + iif(Empty(SUK->UK_COMPRES),""," - ") +;
					AllTrim(SUK->UK_COMPRES) 
			
			If(!Empty(SUK->UK_CODMEMO)) 
				aLinhas := TkMemo(SUK->UK_CODMEMO, 170)
				For nI := 1 to Len(aLinhas)
					cResp+= aLinhas[nI]+CRLF+SPACE(10)
				Next nI           
				cResp+= CRLF
			EndIf	          
			oSection2:Cell("S2QUESTION"):SetValue("R: "+ cResp)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Respostas dissertativas nao imprimem a pontuacao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If Empty(SUK->UK_CODMEMO)
				oSection2:Cell("S2SCORE"):SetValue(Transform(SUK->UK_SCORE,PesqPict("SUK","UK_SCORE")))				
			EndIf
			nScore+= SUK->UK_SCORE				

			oSection2:SetLeftMargin(4)
			//IMPRIME A RESPOSTA
			oSection2:PrintLine()
				
			DbSelectArea("SUK")
			DbSkip()
		End
		
	EndIf	 
    oReport:SkipLine()                
    oSection2:SetLeftMargin(2) 
	oSection2:Cell("S2QUESTION"):SetValue(STR0011 + Transform(nScore,PesqPict("SUK","UK_SCORE")))//"Score Total   : "
	oSection2:Cell("S2SCORE"):SetValue("")	
	oSection2:PrintLine()
	nScore:= 0	
    oSection2:Finish()
    oReport:EndPage()
	DbSelectArea(cACI)
	DbSkip()
End		
oSection1:Finish()

Return(.T.)