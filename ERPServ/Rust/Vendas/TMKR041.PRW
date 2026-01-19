#INCLUDE "TMKR041.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TMKR041  ³ Autor ³ Marcos Daniel         ³ Data ³ 29/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cobrancas pendentes que estao na carteira de cobrancas     ³±±
±±³          ³ de um Operador.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AP8                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMKR041()

Local oReport
Local aArea := GetArea()

If !FindFunction("TRepInUse") .OR. !TRepInUse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa versao anterior do fonte³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMKR041R3()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                          ³
	//³ Mv_Par01           // Da Filial                               ³
	//³ Mv_Par02           // Ate a Filial                            ³
	//³ Mv_Par03           // Do Grupo                                ³
	//³ Mv_Par04           // Ate o Grupo                             ³
	//³ Mv_Par05           // Do Operador                             ³
	//³ Mv_Par06           // Ate o Operador                          ³
	//³ Mv_Par07           // Tipo: 1-Interno; 2-Externo; 3-Ambos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("TMK041",.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := Tkr041RptDef()
	oReport:PrintDialog()
EndIf

RestArea( aArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TMKR041  ³ Autor ³ Marcos Daniel         ³ Data ³ 29/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cobrancas pendentes que estao na carteira de cobrancas     ³±±
±±³          ³ de um Operador.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AP8                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Armando   ³20/10/03³811   ³ Reisao do fonte do relatorio criado pela   ³±±
±±³          ³        ³      ³ equipe da fabrica de software.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago G. ³03/08/04³811   ³Corrigido a IndRegua para que apos o seu 	  ³±±
±±³          ³        ³      ³processamento os indices do SU7 voltem a    ³±±
±±³          ³        ³      ³ser os originais.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMKR041R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel   	:= "TMKR041"  	 		// Nome do Arquivo utilizado no Spool
Local Titulo 	:= STR0001				// "Pendencias agendadas para o Operador"
Local cDesc1 	:= STR0002				// "Este programa ira emitir uma relacao das"
Local cDesc2 	:= STR0003				// "cobranças pendentes que estão na carteira"
Local cDesc3 	:= STR0004				// "de cobrança de um Operador."
Local nomeprog	:= "TMKR041.PRX"		// nome do programa
Local cString 	:= "SU7"		  		// Alias utilizado na Filtragem
Local lDic    	:= .F. 					// Habilita/Desabilita Dicionario
Local lComp   	:= .F. 					// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro 	:= .T. 					// Habilita/Desabilita o Filtro


Private Tamanho := "G" 					// P/M/G
Private Limite  := 220 					// 80/132/220
Private aReturn := { STR0005,;			// [1] Reservado para Formulario	//"Zebrado"
					 1,;			  	// [2] Reservado para N§ de Vias
					 STR0006,;			// [3] Destinatario					//"Administracao"
					 2,;				// [4] Formato => 1-Comprimido 2-Normal
					 2,;	    		// [5] Midia   => 1-Disco 2-Impressora
					 1,;				// [6] Porta ou Arquivo 1-LPT1... 4-COM1...
					 "",;				// [7] Expressao do Filtro
					 1 } 				// [8] Ordem a ser selecionada
										// [9]..[10]..[n] Campos a Processar (se houver)
Private m_pag   := 1  				 	// Contador de Paginas
Private nLastKey:= 0  				 	// Controla o cancelamento da SetPrint e SetDefault
Private cPerg   := "TMK041"  		 	// Pergunta do Relatorio
Private aOrdem  := {}  				 	// Ordem do Relatorio

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ Mv_Par01           // Da Filial                               ³
//³ Mv_Par02           // Ate a Filial                            ³
//³ Mv_Par03           // Do Grupo                                ³
//³ Mv_Par04           // Ate o Grupo                             ³
//³ Mv_Par05           // Do Operador                             ³
//³ Mv_Par06           // Ate o Operador                          ³
//³ Mv_Par07           // Tipo: 1-Interno; 2-Externo; 3-Ambos     ³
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

RptStatus({|lEnd| TK041Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TK041Imp  ³ Autor ³ Marcos Daniel         ³ Data ³ 29/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cobrancas pendentes que estao na carteira de cobrancas     ³±±
±±³          ³ de um Operador.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AP8                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andrea F. ³23/09/05³811   ³Adaptacao do relatorio para tratar tabelas  ³±±
±±³          ³        ³      ³da cobranca compartilhadas.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function TK041Imp(lEnd,wnrel,cString,nomeprog,Titulo)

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
Local cSimb1   	:= Alltrim(GetMv("MV_SIMB1")) 	// Simbolo da moeda 1
Local aFilial	:= {}							// Array com as filiais válidas para o relatorio
Local nTotalDiv	:= 0							// Totaliza o valor da divida
Local nTotFil	:= 0							// Totalizador por filial
Local nTotOpe	:= 0							// Totalizador po Operador
Local nTotGer	:= 0							// Total Geral
Local nContOpe 	:= 0							// Total de Operadores a ser impresso
Local lExtACF  	:= .F.							// Informa se o dado existe no ACF
Local lCabOpe 	:= .T.							// Informa se esse é um novo Operador
Local lTotOpe  	:= .F.							// Informa se e necessario imprimir o totalizador
Local lTotGer	:= .F.							// Verifica se e fim de arquivo(SU7)
Local nX		:= 0 							// Contador
Local nPosFil	:= 0							// Posicao da filial

#IFDEF TOP
	cQuery := ""
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Encontra as Filiais validas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SM0")
DbGotop()
While !Eof()

	If M0_CODIGO <> cEmpAnt .OR. FWGETCODFILIAL < Mv_Par01 .OR. FWGETCODFILIAL > Mv_Par02
		DbSkip()
		Loop
	Endif

	Aadd(aFilial,{M0_CODIGO, FWGETCODFILIAL, M0_FILIAL})

	DbSkip()
End

DbSelectArea("SU7")
DbSetOrder(1)
SetRegua(RecCount())

#IFDEF TOP

	cQuery := "SELECT SU7.U7_FILIAL, SU7.U7_POSTO, SU7.U7_COD, SU7.U7_NOME, SU7.D_E_L_E_T_  "
	cQuery += "FROM " + RetSQLName("SU7") + " SU7 "
	cQuery += "WHERE "
	
	cQuery += "SU7.U7_POSTO >= '" 	+ Mv_Par03 + "' AND SU7.U7_POSTO 	<= '" + Mv_Par04 + "' AND "
	cQuery += "SU7.U7_COD 	>= '" 	+ Mv_Par05 + "' AND SU7.U7_COD 		<= '" + Mv_Par06 + "' AND "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So acrescenta o filtro a query se for selecionada uma Ocorrencia.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cQuery += "SU7.D_E_L_E_T_ = ' ' "
	
	cQuery += "ORDER BY SU7.U7_FILIAL, SU7.U7_COD"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o tratamento/compatibilidade com o Top Connect    		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cQuery := ChangeQuery(cQuery)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega uma sequencia de alias para o temporario.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cAliasTrb := GetNextAlias()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria o ALIAS do arquivo temporario                     	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cAliasTrb, .F., .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deixa selecionado o arquivo filtrado                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea(cAliasTrb)
	DbGoTop()
	
#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ variaveis para aconfiguracao do IndRegua. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cArqTrb 	:= CriaTrab( Nil, .F. )				// Nome do arquivo temporario
	cAliasTrb 	:= "SU7"							// Tabela filtrada
	cIndex	 	:= "U7_FILIAL + U7_COD"				// Indice

	cQuery := "SU7->U7_POSTO	>= '" + Mv_Par03 + "' .AND. SU7->U7_POSTO 	<= '" + Mv_Par04 + "' .AND."
	cQuery += "SU7->U7_COD 		>= '" + Mv_Par05 + "' .AND. SU7->U7_COD 	<= '" + Mv_Par06 + "'"

	DbSelectArea(cAliasTrb)
	IndRegua(cAliasTrb, cArqTrb, cIndex,, cQuery, STR0011) // "Selecionando as ocorrencias ..."
	nIndex := RetIndex("SU7")
	DbSetIndex(cArqTrb+OrdBagExt())
	DbSetOrder(nIndex+1)
    DbSeek(xFilial(cAliasTrb))

	SetRegua(RecCount())

#ENDIF

lTotGer := Eof()

While !Eof()
	
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If (!Empty(aReturn[7])) .AND. (!&(aReturn[7]))
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("SU0")
	DbSetOrder(1)
	DbSeek(xFilial("SU0") + (cAliasTrb)->U7_POSTO)
	
	If Mv_Par07 <> 3 .AND. Alltrim(Str(Mv_Par07)) <> SU0->U0_TIPOIE
		DbSelectArea(cAliasTrb)
		DbSkip()
		Loop
	Endif
	
	If lEnd
		@Prow()+1,001 PSay STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta os registros do relatorio.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("SU4")
	DbSetOrder(5)
	MsSeek(xFilial("SU4"))
	
	If MsSeek(xFilial("SU4") + (cAliasTrb)->U7_COD)
	
		While !Eof() .AND. (cAliasTrb)->U7_COD == SU4->U4_OPERAD
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime apenas as pendencias de Cobranca que estao ativas e que sejam originadas por Pendencias³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(SU4->U4_STATUS == "1" .AND. SU4->U4_TIPO == "2" .AND. SU4->U4_FORMA == "5")
				Dbskip()
				Loop
			Endif	
				
			DbSelectArea("SU6")
			DbSetOrder(1)
			MsSeek(xFilial("SU6") + SU4->U4_LISTA)
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			If MsSeek(xFilial("SA1") + Alltrim(SU6->U6_CODENT))
			
			lTotOpe := .F.

    		nPosFil := Ascan(aFilial, {|x| x[2] == xFilial("ACF") })

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a tabela ACF estiver exclusiva, a impressao tera quebra de pendencias por filial³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nPosFil > 0
				For nX := 1 to Len(aFilial)
									
					DbSelectArea("ACF")
					DbSetOrder(1)
					If lExtACF := (MsSeek(aFilial[nX][2] + SU6->U6_CODLIG))
						
						If lExtACF .AND. lCabOpe
							TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
							@ nLi,000 PSay __PrtFatLine()
							
							TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
							@ nLi,000		PSay STR0008 + (cAliasTrb)->U7_COD + "-" + (cAliasTrb)->U7_NOME // "Operador: "
							
							TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
							@ nLi,000 PSay __PrtThinLine()
							lCabOpe := .F.
						Endif
						
						DbSelectArea("SU5")
						DbSetOrder(1)
						MsSeek(xFilial("SU5") + ACF->ACF_CODCON)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Calcula o total da divida.         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						DbSelectArea("ACG")
						DbSetOrder(1)
						MsSeek(xFilial("ACG") + ACF->ACF_CODIGO)
						
						nTotalDiv := 0
						
						While !EOF()	.AND. ACG->ACG_FILIAL == ACF->ACF_FILIAL;
									 	.AND. ACG->ACG_CODIGO == ACF->ACF_CODIGO
							nTotalDiv += ACG->ACG_VALOR
							DbSkip()
						End
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						@ nLi,000		PSay STR0010 // "Cliente  Loja  Razão Social                              CPF-CNPJ            Total Divida    Enviado   Retorno   Hora  Nome Completo                        Atendimento  Data      Ativo/Receptivo"
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						
						@ nLi,000 PSay SubStr(SU6->U6_CODENT,1,6)									// Cliente
						@ nLi,009 PSay SubStr(SU6->U6_CODENT,7,2) 									// Loja
						@ nLi,015 PSay Padr(SA1->A1_NOME, 40) 										// Razao Social
						If RetPessoa(SA1->A1_CGC) == "J"
							@ nLi,057 PSay SA1->A1_CGC	Picture "@R 99.999.999/9999-99"				// CPF/CNPJ
						Else
							@ nLi,057 PSay SA1->A1_CGC	Picture "@R 999.999.999-99"					// CPF/CNPJ
						EndIf
						@ nLi,077 PSay nTotalDiv	Picture "@E 999,999,999.99" 					// Total Divida
						@ nLi,093 PSay SU4->U4_DATA													// Enviado
						@ nLi,103 PSay ACF->ACF_PENDEN												// Retorno
						@ nLi,113 PSay ACF->ACF_HRPEND												// Hora
						@ nLi,119 PSay SU5->U5_CONTAT												// Nome Contato
						@ nLi,156 PSay SU6->U6_CODLIG												// Atendimento
						@ nLi,169 PSay ACF->ACF_DATA												// Data
						
						@ nLi,179 PSay If(ACF->ACF_OPERA == "1", STR0014, STR0015)					// Ativ/Recp
						
						lTotOpe := .T.
						nContOpe++
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						nTotFil += nTotalDiv
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						@ nLi,000 PSay __PrtThinLine()
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						
						@ nLi,000		PSay STR0011 + aFilial[nX][2] + "-" + aFilial[nX][3]// "Total da Filial: "
						@ nLi,074		PSay cSimb1 // "R$: "
						@ nLi,077		PSay nTotFil		Picture "@E 999,999,999.99" // Total da Filial
						
						nTotOpe += nTotFil
						nTotFil := 0
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						@ nLi,000 PSay __PrtThinLine()
						
					Endif
					
				Next nX
			
			Else
			
				DbSelectArea("ACF")
				DbSetOrder(1)
				If MsSeek(xFilial("ACF") + SU6->U6_CODLIG)
					
					If lCabOpe
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						@ nLi,000 PSay __PrtFatLine()
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						@ nLi,000		PSay STR0008 + (cAliasTrb)->U7_COD + "-" + (cAliasTrb)->U7_NOME // "Operador: "
						
						TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
						@ nLi,000 PSay __PrtThinLine()
						lCabOpe := .F.
					Endif
					
					DbSelectArea("SU5")
					DbSetOrder(1)
					MsSeek(xFilial("SU5") + ACF->ACF_CODCON)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula o total da divida.         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					DbSelectArea("ACG")
					DbSetOrder(1)
					MsSeek(xFilial("ACG") + ACF->ACF_CODIGO)
					
					nTotalDiv := 0
					
					While !EOF() 	.AND. ACG->ACG_FILIAL == ACF->ACF_FILIAL ;
								  	.AND. ACG->ACG_CODIGO == ACF->ACF_CODIGO 
						nTotalDiv += ACG->ACG_VALOR
						DbSkip()
					End
					
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					@ nLi,000		PSay STR0010 // "Cliente  Loja  Razão Social                              CPF-CNPJ            Total Divida    Enviado   Retorno   Hora  Nome Completo                        Atendimento  Data      Ativo/Receptivo"
					
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					@ nLi,000 PSay SubStr(SU6->U6_CODENT,1,6)									// Cliente
					@ nLi,009 PSay SubStr(SU6->U6_CODENT,7,2) 									// Loja
					@ nLi,015 PSay Padr(SA1->A1_NOME, 40) 										// Razao Social		
					If RetPessoa(SA1->A1_CGC) == "J"
						@ nLi,057 PSay SA1->A1_CGC	Picture "@R 99.999.999/9999-99"				// CPF/CNPJ
					Else
						@ nLi,057 PSay SA1->A1_CGC	Picture "@R 999.999.999-99"					// CPF/CNPJ
					EndIf
					@ nLi,077 PSay nTotalDiv	Picture "@E 999,999,999.99" 					// Total Divida
					@ nLi,093 PSay SU4->U4_DATA													// Enviado
					@ nLi,103 PSay ACF->ACF_PENDEN												// Retorno
					@ nLi,113 PSay ACF->ACF_HRPEND												// Hora
					@ nLi,119 PSay SU5->U5_CONTAT												// Nome Contato
					@ nLi,156 PSay SU6->U6_CODLIG												// Atendimento
					@ nLi,169 PSay ACF->ACF_DATA												// Data
					
					@ nLi,179 PSay If(ACF->ACF_OPERA == "1", STR0014, STR0015)					// Ativ/Recp
					
					TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
					
					nContOpe++
					nTotFil += nTotalDiv
					nTotOpe += nTotFil
					nTotFil := 0
					lTotOpe := .T.

				Endif
			Endif  
            EndIf
			
			Dbselectarea("SU4")
			Dbskip()
		End		
		
		If lTotOpe
			
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,000 		PSay __PrtThinLine()
			
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			
			@ nLi,000		PSay STR0013 // "Total do Operador: "
			@ nLi,020      	PSay (cAliasTrb)->U7_COD + "-" + (cAliasTrb)->U7_NOME
			@ nLi,074		PSay cSimb1 // "R$: "
			@ nLi,077		PSay nTotOpe		Picture "@E 999,999,999.99" // Total do Operador
			
			TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
			@ nLi,000 		PSay __PrtFatLine()
			
			nTotGer += nTotOpe
			nTotOpe := 0
			
		Endif
	Endif

	lCabOpe := .T.

	DbSelectArea(cAliasTrb)
	DbSkip()
	
End

If !lTotGer .AND. nContOpe > 0
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 		PSay __PrtFatLine()
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	
	@ nLi,000		PSay STR0016 // "Total Geral: "
	@ nLi,074		PSay cSimb1 // "R$: "
	@ nLi,077		PSay nTotGer		Picture "@E 999,999,999.99" // Total do Operador
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 		PSay __PrtFatLine()
Else
	@Prow()+1,001 PSay STR0017 // "Não ha informações para imprimir este relatório"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o rodape do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Roda(cbCont,cbText,Tamanho)

Set Device To Screen
If ( aReturn[5] = 1 )
	Set Printer To
	DbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tkr041RptDef ºAutor  ³Hanna               º Data ³  30/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para informar as celulas que serao utilizadas no rela-  º±±
±±º          ³latorio                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMKR041                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tkr041RptDef()
Local oReport				// Objeto do relatorio
Local oSection1				// Objeto da secao 1
Local oSection2				// Objeto da secao 2
Local oSection3				// Objeto da secao 2
Local oBreak				// Objeto da secao 2
Local cAlias1	:= "ACG"	// Pega o proximo Alias Disponivel

#IFDEF TOP
	cAlias1		:= GetNextAlias()						// Pega o proximo Alias Disponivel
#ENDIF	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera a tela com os dados para a confirmação da geracao do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"Pendências agendadas para o Operador"
// "Este programa irá emitir uma relação das " # "cobranças pendentes que estão na carteira " # "de cobrança de um Operador."
DEFINE REPORT oReport NAME "TMKR041" TITLE STR0001 PARAMETER "TMK041" ACTION {|oReport| Tkr041PrtRpt( oReport, cAlias1 )} DESCRIPTION STR0002 + STR0003 + STR0003

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao1 do relatorio, com quebra por filial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection1 OF oReport TITLE STR0022 TABLES "SM0" 	//"Quebra por Filial"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as celulas que irao aparecer na secao1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "M0_CODFIL"	OF oSection1 TITLE STR0019 SIZE 2	BLOCK {|| TKR041RetEmp( cAlias1, "M0_CODFIL" ) }
DEFINE CELL NAME "M0_FILIAL"	OF oSection1 TITLE STR0020 SIZE 15	BLOCK {|| TKR041RetEmp( cAlias1, "M0_FILIAL" ) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao2 do relatorio, informando que o arquivo principal utlizado eh o SL3 e o complementar o SB1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection2 OF oSection1 TITLE STR0023 TABLES "SU7" 	//"Operadores"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as celulas que irao aparecer na secao2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "U7_COD"	OF oSection2 ALIAS "SU7"
DEFINE CELL NAME "U7_NOME"	OF oSection2 ALIAS "SU7"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao2 (que sera filha da secao1)  e o arquivo principal utilizado na secao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection3 OF oSection2 TITLE STR0024 TABLES "ACF","SA1","SU4","SU5","SU6","ACG"		//"Itens x Pendencia"

DEFINE CELL NAME "A1_COD"		OF oSection3 ALIAS "SA1"
DEFINE CELL NAME "A1_LOJA"		OF oSection3 ALIAS "SA1"
DEFINE CELL NAME "A1_NOME"		OF oSection3 ALIAS "SA1"
DEFINE CELL NAME "A1_CGC"		OF oSection3 ALIAS "SA1"
DEFINE CELL NAME "ACG_VALOR"	OF oSection3 ALIAS "ACG"
DEFINE CELL NAME "U4_DATA"		OF oSection3 ALIAS "SU4"
DEFINE CELL NAME "ACF_PENDEN"	OF oSection3 ALIAS "ACF"
DEFINE CELL NAME "ACF_HRPEND"	OF oSection3 ALIAS "ACF"
DEFINE CELL NAME "U5_CONTAT"	OF oSection3 ALIAS "SU5"
DEFINE CELL NAME "U6_CODLIG"	OF oSection3 ALIAS "SU6"
DEFINE CELL NAME "ACF_DATA"		OF oSection3 ALIAS "ACF"
DEFINE CELL NAME "ACF_OPERA"	OF oSection3 ALIAS "ACF"

oSection3:SetTotalText("")
DEFINE FUNCTION FROM oSection3:Cell("ACG_VALOR") FUNCTION SUM TITLE STR0013 NO END SECTION

DEFINE BREAK oBreak OF oSection1 WHEN oSection3:Cell("ACG_VALOR")
oBreak:SetTotalInLine(.T.)		// Imprime total em linha ou coluna (default .T. - linha )
DEFINE FUNCTION FROM oSection3:Cell("ACG_VALOR") FUNCTION SUM BREAK oBreak NO END SECTION NO END REPORT TITLE STR0018

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKR041PrtRptºAutor  ³Hanna               º Data ³  30/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para impressao do relatorio personalizavel             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMKR041                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TKR041PrtRpt( oReport, cAlias1 )
Local oSection1 := oReport:Section(1)				// Define a secao 1 do relatorio
Local oSection2 := oSection1:Section(1)				// Define que a secao 2 serah filha da secao 1
Local oSection3 := oSection2:Section(1)				// Define que a secao 3 serah filha da secao 2
Local cFiltro	:= ""								// Variavel utilizada para o filtro
Local cQuery	:= "%%"								// Variavel da cQuery
Local cQuery1	:= "%%"								// Variavel da cQuery1
Local nTotSec3	:= 0								// Total da Secao 3
Local aFilial	:= {}								// Vetor com todas as filiais selecionadas no SX1
Local nPosFil	:= 1								// Posicao da filial no vetor
Local lExclu	:= !Empty( xFilial( "ACF" ) )		// Verifica se eh exclusivo o ACF
Local cAlias2	:= ""								// Quando for Codebase, utiliza arquivo temporario
Local aTam		:= {}								// Estrutura do arquivo temporario
Local nAuxFor	:= 0								// Contador para o For... Next
Local cFilACF	:= ""								// Filial do ACF
Local aCampos	:= {}								// Vetor com os campos do arquivo de trabalho
Local cDbMs		:= ""								//Nome do BD              
Local cSelect	:= ""								//Campos a adicionar na query

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre o arquivo de telecobranca pelo indice do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SU7")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida as filiais de acordo com os parametros do SX1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SM0")
DbGotop()
While !Eof()
	If M0_CODIGO <> cEmpAnt .OR. FWGETCODFILIAL < MV_PAR01 .OR. FWGETCODFILIAL > MV_PAR02
		DbSkip()
		Loop
	Endif
	Aadd(aFilial,{M0_CODIGO, FWGETCODFILIAL, M0_FILIAL})
	DbSkip()
End

#IFDEF TOP
	MakeSqlExpr("TMK041")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o tipo de atendimento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR07 <> 3
		cQuery	:= "%U0_TIPOIE		=	'"	+ Alltrim(Str(Mv_Par07)) + "' AND %"
	Endif
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime apenas as pendencias de Cobranca que estao ativas e que sejam originadas por Pendencias³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	cDbMs	:= UPPER(TcGetDb())  //define o tipo de banco para diferenciar o operador de soma
    
	If cDbMs $ "MSSQL"
		cSelect := "%	A1_COD+A1_LOJA	%"
	Else
		cSelect := "%	A1_COD||A1_LOJA	%"
	EndIf		

	cQuery1	:= "% (U4_STATUS = '1' AND U4_TIPO = '2' AND U4_FORMA = '5') %"  	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a secao 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BEGIN REPORT QUERY oSection1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query utilizada para filtrar todos os dados necessarios ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias1
		SELECT	A1_FILIAL,	A1_NOME,	A1_CGC,	
				U4_FILIAL,	U4_DATA,	U4_LISTA,
				U5_FILIAL,	U5_CODCONT,	U5_CONTAT,
				U6_FILIAL,	U6_CODENT,	U6_CODLIG, 	
				U7_FILIAL,	U7_POSTO,	U7_COD,		U7_NOME,
				ACG_FILIAL,	ACG_VALOR,
				ACF_FILIAL,	ACF_PENDEN,	ACF_HRPEND,	ACF_DATA,	ACF_OPERA,	ACF_CODIGO

		FROM %table:SU7% SU7, %table:SU0% SU0, %table:SU4% SU4, %table:SU6% SU6, %table:SA1% SA1, %table:ACF% ACF, %table:SU5% SU5, %table:ACG% ACG
		WHERE	U7_FILIAL	=	%xfilial:SU7%			AND
				%exp:cQuery%
				U7_POSTO	=	U0_CODIGO				AND
				%exp:cQuery1%							AND
				U7_COD		=	U4_OPERAD				AND
				U4_LISTA	=	U6_LISTA				AND
				ACF_CODIGO	=	U6_CODLIG				AND
				ACF_CODCON	=	U5_CODCONT				AND
				ACF_CODIGO	=	ACG_CODIGO				AND
				ACF_FILIAL	=	ACG_FILIAL				AND
				U7_POSTO	>=	%exp:mv_par03%			AND
				U7_POSTO	<=	%exp:mv_par04%			AND
				U7_COD		>=	%exp:mv_par05%			AND
				U7_COD		<=	%exp:mv_par06%			AND
				U6_CODENT	=	%exp:cSelect%	        AND
				ACF.%notDel%							AND
				ACG.%notDel%							AND
				SU7.%notDel%							AND
				SU0.%notDel%							AND
				SU4.%notDel%							AND
				SU6.%notDel%							AND
				SU5.%notDel%							AND
				SA1.%notDel%

		ORDER BY ACF_FILIAL, U6_CODLIG
	EndSql                     

	END REPORT QUERY oSection1


          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controla a impressao do arquivo gerado pelo SELECT ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAlias1)->( DbGotop() )
	While (cAlias1)->( !EOF() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se nao for compartilhado o ACF, quebra por filial³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lExclu .OR. !Empty( (cAlias1)->ACF_FILIAL )
			nPosFil	:= Ascan(aFilial, {|x| x[2] == (cAlias1)->ACF_FILIAL })
			If nPosFil == 0
				(cAlias1)->( DbSkip() )
				Loop
			Else
				DbSelectArea("SM0")
				DbSetOrder(1)
				MsSeek( aFilial[nPosFil][1] + aFilial[nPosFil][2] )
			Endif
		Endif

		If Len( aFilial ) == 0
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia e imprime o conteudo da Secao1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSection1:Init()
		oSection1:PrintLine()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Varre o ACF enquanto for da mesma filial³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cAlias1)->( !EOF() ) .AND. ;
			  ( ( aFilial[nPosFil][2] == (cAlias1)->ACF_FILIAL ) .OR. Empty( (cAlias1)->ACF_FILIAL ) )
				  
			cCodLig	:= (cAlias1)->U6_CODLIG

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona nas tabelas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SU7->( DbSetOrder(1) )
			SU7->( MsSeek( (cAlias1)->U7_FILIAL + (cAlias1)->U7_COD ))
	
			SU4->( DbSetOrder(5) )
			SU4->( MsSeek( (cAlias1)->U4_FILIAL + (cAlias1)->U4_LISTA ))
	
			SU5->( DbSetOrder(1) )
			SU5->( MsSeek( (cAlias1)->U5_FILIAL + (cAlias1)->U5_CODCONT ))
	
			SU6->( DbSetOrder(1) )
			SU6->( MsSeek( (cAlias1)->U6_FILIAL + (cAlias1)->U4_LISTA ))
	
			SA1->( DbSetOrder(1) )
			SA1->( MsSeek( (cAlias1)->A1_FILIAL + (cAlias1)->U6_CODENT ))
	
			ACF->( DbSetOrder(1) )
			ACF->( MsSeek( (cAlias1)->ACF_FILIAL + (cAlias1)->ACF_CODIGO ))
	
			ACG->( DbSetOrder(1) )
			ACG->( MsSeek( (cAlias1)->ACG_FILIAL + (cAlias1)->ACF_CODIGO ))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera a barra de processamento. Inicia a Secao 2 e 3³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oReport:IncMeter()

			oSection2:Init()
			oSection2:PrintLine()
		
			oSection3:Init()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma os valores do ACG, pois na celula eh somente apresentado o total³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While (cAlias1)->( !EOF() ) .AND. cCodLig	== (cAlias1)->U6_CODLIG
					nTotSec3	:= nTotSec3 + (cAlias1)->ACG_VALOR
				(cAlias1)->( DbSkip() )
			End

			oSection3:Cell("A1_CGC"):SetPicture(IIf(RetPessoa(SA1->A1_CGC) == "J","@R 99.999.999/9999-99","@R 999.999.999-99"))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Coloca o valor total do ACG na celula e finaliza as secoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSection3:Cell("ACG_VALOR"):SetValue( nTotSec3 )
			nTotSec3 := 0
			oSection3:PrintLine()

			oSection3:Finish()
			oSection2:Finish()
		End
		oSection1:Finish()		
	End

#ELSE
	cAlias2	:= GetNextAlias()
	MakeAdvplExpr("TMK041")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria tabela temporaria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD( aCampos,{"ACFFIL"	, TamSX3( "ACF_FILIAL" )[3]	,TamSX3( "ACF_FILIAL" )[1]	,TamSX3( "ACF_FILIAL" )[2] } )
	AADD( aCampos,{"COD"	, TamSX3( "U7_COD" )[3]		,TamSX3( "U7_FILIAL" )[1] + TamSX3( "U7_COD" )[1],TamSX3( "U7_COD" )[2] } )
	AADD( aCampos,{"VALOR"	, TamSX3( "ACG_VALOR" )[3]	,TamSX3( "ACG_VALOR" )[1]	,TamSX3( "ACG_VALOR" )[2] } )
	AADD( aCampos,{"CODLIG"	, TamSX3( "U6_CODLIG" )[3]	,TamSX3( "U6_CODLIG" )[1]	,TamSX3( "U6_CODLIG" )[2] } )
	AADD( aCampos,{"SU0REG"	,"N"						,10							,0 } )
	AADD( aCampos,{"SU4REG"	,"N"						,10							,0 } )
	AADD( aCampos,{"SU5REG"	,"N"						,10							,0 } )
	AADD( aCampos,{"SU6REG"	,"N"						,10							,0 } )
	AADD( aCampos,{"ACFREG"	,"N"						,10							,0 } )

	cArqTrb := CriaTrab( aCampos,.T. )
	dbUseArea( .T.,, cArqTrb,cAlias2, .T. , .F. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura o operador, de acordo com os parametros informados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SU7")
	DbSetOrder( 1 )
	SU7->( MsSeek( xFilial( "SU7" ) + MV_PAR05, .T. ) )
	
	While SU7->( !Eof() ) .AND. SU7->U7_COD >= MV_PAR05 .AND. SU7->U7_COD <= MV_PAR06

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Procura a lista de contatos, do operador posicionado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SU4->( DbSetOrder( 5 ) )
		If !SU4->( MsSeek( xFilial( "SU4" ) + SU7->U7_COD ) )
			SU7->( DbSkip() )
			Loop
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida todas as listas deste operador³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SU4->( !Eof() ) .AND. SU4->U4_OPERAD == SU7->U7_COD
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime apenas as pendencias de Cobranca que estao ativas e que sejam originadas por Pendencias³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(SU4->U4_STATUS == "1" .AND. SU4->U4_TIPO == "2" .AND. SU4->U4_FORMA == "5")
				SU4->( Dbskip() )
				Loop
			Endif	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o grupo de atendimento estah dentro dos parametros³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SU0->( DbSetOrder( 1 ) )
			If SU0->( MsSeek( xFilial( "SU0" ) + SU7->U7_POSTO ) )			
				If MV_PAR07 <> 3 .AND. SU0->U0_TIPOIE <> Alltrim( Str( MV_PAR07 ) )
					Exit
				Endif
			Else
				Exit
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma todos os itens da lista³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SU6->( DbSetOrder( 1 ) )
			If !SU6->( MsSeek( xFilial( "SU6" ) + SU4->U4_LISTA ) )
				SU4->( DbSkip() )
				Loop
			Endif

    		nPosFil := Ascan( aFilial, {|x| x[2] == xFilial( "ACF" ) } )
    		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a tabela ACF estiver exclusiva. Grava os dados na tabela temporaria³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nPosFil > 0
				For nAuxFor := 1 to Len( aFilial )
					ACF->( DbSetOrder( 1 ) )
					If ACF->( MsSeek( aFilial[nAuxFor][2] + SU6->U6_CODLIG ) )
						ACG->( DbSetOrder(1) )
						ACG->( MsSeek( aFilial[nAuxFor][2] + ACF->ACF_CODIGO ) )

						While	ACG->( !EOF()	) .AND. ACG->ACG_FILIAL == ACF->ACF_FILIAL	.AND. ;
								ACG->ACG_CODIGO == ACF->ACF_CODIGO
							nTotSec3	:= nTotSec3 + ACG->ACG_VALOR
							ACG->( DbSkip() )
						End
					Endif
					If nTotSec3 > 0
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Chama a funcao para gravacao do TRB³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						TKR041GrvTRB( nTotSec3, cAlias2 )
					Endif
					nTotSec3 := 0
				Next nAuxFor

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a tabela for compartilhada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				ACF->( DbSetOrder( 1 ) )
				If ACF->( MsSeek( xFilial( "ACF" ) + SU6->U6_CODLIG ) )
					ACG->( DbSetOrder(1) )
					ACG->( MsSeek( xFilial( "ACG" ) + ACF->ACF_CODIGO ) )

					While	ACG->( !EOF()	) .AND. ACG->ACG_FILIAL == ACF->ACF_FILIAL	.AND. ;
							ACG->ACG_CODIGO == ACF->ACF_CODIGO
						nTotSec3	:= nTotSec3 + ACG->ACG_VALOR
						ACG->( DbSkip() )
					End
				Endif
				If nTotSec3 > 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Chama a funcao para gravacao do TRB³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TKR041GrvTRB( nTotSec3, cAlias2 )
				Endif
				nTotSec3 := 0
			Endif

			SU4->( DbSkip() )
		End

		SU7->( DbSkip() )
	End

	IndRegua( cAlias2,cArqTrb,"ACFFIL+COD",,,STR0021) //Classificando
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varre o TRB criado para impressao do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAlias2)->( DbGotop() )
	While (cAlias2)->( !Eof() )
		cFilACF	:= (cAlias2)->ACFFIL

		ACF->( DbSetOrder( 1 ) )
		ACF->( DbGoto( (cAlias2)->ACFREG ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime a secao 1 - Filial ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSection1:Init()
		oSection1:PrintLine()

		While (cAlias2)->( !Eof() ) .AND. (cAlias2)->ACFFIL == cFilACF

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona nas tabelas para exibir o conteudo correto³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SU7->( DbSetOrder( 1 ) )
			SU7->( MsSeek( xFilial( "SU7" ) + (cAlias2)->COD ) )

			SU0->( DbSetOrder( 1 ) )
			SU0->( DbGoto( (cAlias2)->SU0REG ) )

			SU4->( DbSetOrder( 5 ) )
			SU4->( DbGoto( (cAlias2)->SU4REG ) )
			
			SU5->( DbSetOrder( 1 ) )
			SU5->( DbGoto( (cAlias2)->SU5REG ) )

			SU6->( DbSetOrder( 1 ) )
			SU6->( DbGoto( (cAlias2)->SU6REG ) )

			ACF->( DbSetOrder( 1 ) )
			ACF->( DbGoto( (cAlias2)->ACFREG ) )

			ACG->( DbSetOrder( 1 ) )
			ACG->( MsSeek( xFilial( "ACG" ) + ACF->ACF_CODIGO ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O valor total do ACG de cada item eh somado de acordo com a quebra e colocado na celula³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSection3:Cell("ACG_VALOR"):SetValue( (cAlias2)->VALOR )
			oReport:IncMeter()
			
			oSection2:Init()
			oSection2:PrintLine()
			
			oSection3:Init()
			oSection3:PrintLine()
			
			oSection3:Finish()
			oSection2:Finish()

			(cAlias2)->( DbSkip() )
		End
		oSection1:Finish()		
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha o arquivo de trabalho e o índice³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias1)
	DbCloseArea()

	cDelArq := cArqTrb + GetDBExtension()
	Ferase( cDelArq )

#ENDIF	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKR041RetEmpºAutor  ³Hanna Caroline    º Data ³  10/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para retornar a empresa que esta sendo processada    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMKR041                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TKR041RetEmp( cAlias1, cCampo )
Local cCmpFil	:= ""

DbSelectArea("SM0")
DbSetOrder(1)

#IFDEF TOP
	cCmpFil	:= (cAlias1)->ACF_FILIAL
#ELSE
	cCmpFil	:= ACF->ACF_FILIAL
#ENDIF	
If !MsSeek( cEmpAnt + cCmpFil )
	If cCampo == M0_FILIAL .AND. Empty( cCmpFil )
		cCampo := "M0_NOME"
	Endif
Endif

Return &(cCampo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKR041GrvTRBºAutor  ³Hanna Caroline    º Data ³  12/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para gravar o arquivo temporario, com os registros   º±±
±±º          ³para serem impressos no relatorio                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMKR041                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TKR041GrvTRB( nTotSec3, cAlias2 )
Default nTotSec3 := 0

RecLock( cAlias2, .T. )
	(cAlias2)->ACFFIL	:= ACF->ACF_FILIAL
	(cAlias2)->COD		:= SU7->U7_COD
	(cAlias2)->VALOR	:= nTotSec3
	(cAlias2)->CODLIG	:= SU6->U6_CODLIG
	(cAlias2)->SU0REG	:= SU0->( Recno() )
	(cAlias2)->SU4REG	:= SU4->( Recno() )
	(cAlias2)->SU5REG	:= SU5->( Recno() )
	(cAlias2)->SU6REG	:= SU6->( Recno() )
	(cAlias2)->ACFREG	:= ACF->( Recno() )
MsUnlock()
Return