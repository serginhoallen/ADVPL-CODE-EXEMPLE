#INCLUDE "TMKR043.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMKR043  ³ Autor ³ Armando M. Tessaroli  ³ Data ³ 07/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cenário de Telecobranca.	   	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMKR043(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMK                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ANALISTA     ³ DATA   ³ BOPS ³MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMKR043()

Local oReport
Local aArea := GetArea()

If !FindFunction("TRepInUse") .OR. !TRepInUse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa versao anterior do fonte³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMKR043R3()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ Mv_Par01           // Do Grupo de Atendimento                ³
	//³ Mv_Par02           // Ate o Grupo de Atendimento             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("TMK043",.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := Tkr043RptDef()
	oReport:PrintDialog()
EndIf

RestArea( aArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMKR043  ³ Autor ³ Armando M. Tessaroli  ³ Data ³ 07/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio do Cenário de Telecobranca.	   	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMKR043(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMK                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ANALISTA     ³ DATA   ³ BOPS ³MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMKR043R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel   	:= "TMKR043"  	 	// Nome do Arquivo utilizado no Spool
Local Titulo 	:= STR0001			// Cenario de Telecobranca 
Local cDesc1 	:= STR0002			// Este programa ira emitir uma relacao dos Grupos de Atendimento e as regras que cada Grupo possui. 
Local cDesc2 	:= ""
Local cDesc3 	:= STR0003			// A emissao ocorrera baseada nos parametros do relatario 
Local nomeprog	:= "TMKR043.PRX"	 // nome do programa
Local cString 	:= "SK0"			 // Alias utilizado na Filtragem
Local lDic    	:= .F. 				 // Habilita/Desabilita Dicionario
Local lComp   	:= .F. 				 // Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro 	:= .T. 				 // Habilita/Desabilita o Filtro

Private Tamanho := "M" 				 // P/M/G
Private Limite  := 132 				 // 80/132/220
Private aReturn := { STR0004,;		 //"Zebrado"				//[1] Reservado para Formulario
					 1,;										//[2] Reservado para N§ de Vias
					 STR0005,;		 //"Administração"			//[3] Destinatario
					 2,;										//[4] Formato => 1-Comprimido 2-Normal	
					 2,;	    								//[5] Midia   => 1-Disco 2-Impressora
					 1,;										//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
					 "",;										//[7] Expressao do Filtro
					 1 } 										//[8] Ordem a ser selecionada
					 											//[9]..[10]..[n] Campos a Processar (se houver)

Private m_pag   := 1  				 // Contador de Paginas
Private nLastKey:= 0  				 // Controla o cancelamento da SetPrint e SetDefault
Private cPerg   := "TMK043"  		 // Pergunta do Relatorio
Private aOrdem  := {}  				 // Ordem do Relatorio

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("TMK043",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ Mv_Par01           // Do Grupo de Atendimento                ³
//³ Mv_Par02           // Ate o Grupo de Atendimento             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

RptStatus({|lEnd| TR043Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TR043Imp ³ Autor ³ Armando M. Tessaroli  ³ Data ³ 07/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMKR043			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ANALISTA     ³ DATA   ³ BOPS ³MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andrea F.     ³03/05/04³      ³Ajuste na validacao do campo K0_SITUACA ³±±
±±³              ³        ³      ³ao imprimir.                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TR043Imp(lEnd,wnrel,cString,nomeprog,Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao Do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLi		:= 0			// Linha a ser impressa
Local nMax		:= 58			// Maximo de linhas suportada pelo relatorio
Local cbCont	:= 0			// Numero de Registros Processados
Local cbText	:= SPACE(10)	// Mensagem do Rodape
Local cCabec1	:= "" 			// Label dos itens
Local cCabec2	:= "" 			// Label dos itens
Local nPosSituaca:= 0			// Posicao do array 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis especificas para este relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aK0_Situaca	:= TkSx3Box("K0_SITUACA")	// Busca as opcoes do campo no dicionario
Local aK2_AltTit	:= TkSx3Box("K2_ALTTIT")	// Busca as opcoes do campo no dicionario
Local aK2_Credito	:= TkSx3Box("K2_CREDITO")	// Busca as opcoes do campo no dicionario
Local aK2_SelTit	:= TkSx3Box("K2_SELTIT")	// Busca as opcoes do campo no dicionario
Local aU7_TipoAte	:= TkSx3Box("U7_TIPOATE")	// Busca as opcoes do campo no dicionario
Local aU7_Valido	:= TkSx3Box("U7_VALIDO")	// Busca as opcoes do campo no dicionario
Local aU7_Tipo		:= TkSx3Box("U7_TIPO")		// Busca as opcoes do campo no dicionario

DbSelectArea("SU0")
DbSetOrder(1)
SetRegua(RecCount())		// Total de Elementos da regua
MsSeek(xFilial("SU0")+Mv_Par01, .T.)

While	!Eof()								.AND.;
		SU0->U0_FILIAL == xFilial("SU0")	.AND.;
		SU0->U0_CODIGO >= Mv_Par01			.AND.;
		SU0->U0_CODIGO <= Mv_Par02
	
	IncRegua()
	
	If lEnd
		@Prow()+1,000 PSay STR0006 // CANCELADO PELO OPERADOR
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(aReturn[7])) .AND. (!&(aReturn[7]))
		DbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao que incrementa a linha e verifica a quebra de pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TkIncLine(@nLi,3,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay __PrtFatLine()
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay PadR(STR0007,35) // GRUPO DE ATENDIMENTO 
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay PadR(STR0008,35) // Codigo do Grupo de Atendimento: 
	@ nLi,PCol()+1	PSay PadR(SU0->U0_CODIGO,30)
	@ nLi,Limite/2	PSay PadR(STR0009,35) // Descricao do Grupo de Atendimento: 
	@ nLi,PCol()+1	PSay PadR(SU0->U0_NOME,30)
	
	DbSelectArea("SK0")
	DbSetOrder(1)
	MsSeek(xFilial("SK0") + SU0->U0_REGSEL)
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay PadR(STR0010,35) // Codigo da regra de Selecao: 
	@ nLi,PCol()+1	PSay PadR(SU0->U0_REGSEL,30)
	@ nLi,Limite/2	PSay PadR(STR0011,35) // Descricao da Regra de Selecao: 
	@ nLi,PCol()+1	PSay PadR(SK0->K0_DESC,30)
	
	
	DbSelectArea("SK2")
	DbSetOrder(1)
	MsSeek(xFilial("SK2") + SU0->U0_REGNEG)
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay PadR(STR0012,35) // Codigo da Regra de Negociacao: 
	@ nLi,PCol()+1	PSay PadR(SU0->U0_REGNEG,30)
	@ nLi,Limite/2	PSay PadR(STR0013,35) // Descricao da Regra de Negociacao: 
	@ nLi,PCol()+1	PSay PadR(SK2->K2_DESC,30)
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay PadR(STR0014,35) // Tipo de Grupo Interno/Externo: 
	@ nLi,PCol()+1	PSay PadR(SU0->U0_TIPOIE,30)
	@ nLi,Limite/2	PSay PadR(STR0015,35) // Envia e-mail no Telecobranca: 
	@ nLi,PCol()+1	PSay PadR(SU0->U0_TLCMAIL,30)
	
	DbSelectArea("SK0")
	If Found()
		TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0016,35) // REGRA DE SELECAO 
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000			PSay PadR(STR0017,15) // Ordem: 
		@ nLi,PCol()+1		PSay PadR(SK0->K0_ORDEM,15)
		@ nLi,Limite/3		PSay PadR(STR0018,15) // Prazo: 
		@ nLi,PCol()+1		PSay PadR(SK0->K0_PRAZO,15)
		@ nLi,Limite/1.5	PSay PadR(STR0019,15) // Prefixo: 
		@ nLi,PCol()+1		PSay PadR(SK0->K0_PREFIXO,15)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000			PSay PadR(STR0020,15) // Natureza: 
		@ nLi,PCol()+1		PSay PadR(SK0->K0_NATUREZ,15)

		// Validacao para imprimir a SITUACAO
		@ nLi,Limite/3 PSay PadR(STR0021,15) // Situacao: 
		nPosSituaca:= aScan(aK0_Situaca,{|x| Substr(x,1,1) == SK0->K0_SITUACA})
		If nPosSituaca > 0
			@ nLi,PCol()+1 PSay PadR(aK0_Situaca[nPosSituaca],15)		
        Else
        	@ nLi,PCol()+1 PSay PadR("",15)		
        Endif
        
		@ nLi,Limite/1.5	PSay PadR(STR0022,15) // Portador: 
		@ nLi,PCol()+1		PSay PadR(SK0->K0_PORTADO,15)
	Endif
	
	DbSelectArea("SK2")
	If Found()
		TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay PadR(STR0023,35) // REGRA DE NEGOCIACAO 
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000			PSay PadR(STR0024,15) // Tituloi
		@ nLi,PCol()+1		PSay PadR(IIF(!Empty(SK2->K2_ALTTIT),aK2_AltTit[Val(SK2->K2_ALTTIT)],""),15)
		@ nLi,Limite/3		PSay PadR(STR0025,15) // Credito 
		@ nLi,PCol()+1		PSay PadR(IIF(!Empty(SK2->K2_CREDITO),aK2_Credito[Val(SK2->K2_CREDITO)],""),15)
		@ nLi,Limite/1.5	PSay PadR(STR0026,15) // Selecao 
		@ nLi,PCol()+1		PSay PadR(IIF(!Empty(SK2->K2_SELTIT),aK2_SelTit[Val(SK2->K2_SELTIT)],""),15)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000			PSay PadR(STR0027,15) // Reagendar 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_DIAREAG,15)
		@ nLi,Limite/3		PSay PadR(STR0028,15) // Prorrogação 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_DIAPROR,15)
		@ nLi,Limite/1.5	PSay PadR(STR0029,15) // Prz. Desconto 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_DIADESC,15)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000			PSay PadR(STR0030,15) // Desc. Nominal 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_DSCNOM,15)
		@ nLi,Limite/3		PSay PadR(STR0031,15) // Desc. Juros 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_DSCJUR,15)
		@ nLi,Limite/1.5	PSay PadR(STR0032,15) // Acrescimo 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_ACRESC,15)
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000			PSay PadR(STR0033,15) // Decrescimo 
		@ nLi,PCol()+1		PSay PadR(SK2->K2_DECRES,15)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Comeca a imprimir os items do atendimento            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay __PrtThinLine()
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay STR0034 // Operador  Nome Reduzido      Nome                                        Atendimento        Região   Valido   Tipo          Habilidade 
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay __PrtThinLine()
	
	DbSelectArea("SU7")
	DbSetOrder(1)
	MsSeek(xFilial("SU7"))
	While !eof()
		
		If SU7->U7_POSTO <> SU0->U0_CODIGO
			DbSelectArea("SU7")
			DbSkip()
			Loop
		Endif
		
		TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
		@ nLi,000		PSay SU7->U7_COD
		@ nLi,PCol()+4	PSay SU7->U7_NREDUZ
		@ nLi,PCol()+4	PSay SU7->U7_NOME
		@ nLi,PCol()+4	PSay PadR(IIF(!Empty(SU7->U7_TIPOATE),aU7_TipoAte[Val(SU7->U7_TIPOATE)],""),15)
		@ nLi,PCol()+4	PSay SU7->U7_REGIAO
		@ nLi,PCol()+7	PSay PadR(IIF(!Empty(SU7->U7_VALIDO),aU7_Valido[Val(SU7->U7_VALIDO)],""),5)
		@ nLi,PCol()+4	PSay PadR(IIF(!Empty(SU7->U7_TIPO),aU7_Tipo[Val(SU7->U7_TIPO)],""),10)
		@ nLi,PCol()+4	PSay SU7->U7_HABIL
		
		DbSelectArea("SU7")
		DbSkip()
	End
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000 PSay __PrtThinLine()
	
	DbSelectarea("SU0")
	DbSkip()
	
End

DbSelectArea("SK3")
DbSetOrder(1)
If MsSeek(xFilial("SK3"))
	// Imprime o label
	TkIncLine(@nLi,nMax+1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)	// Salta a pagina
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay STR0035 + GetMv("MV_TMKSK1") // Arquivo de Referencias atualizado em:
	
	TkIncLine(@nLi,2,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay __PrtThinLine()

	@ nLi,000		PSay STR0036 // PROMOCAO DE COBRANCA 
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay STR0037 // Codigo      Descricao                           Inicio        Fim           Vencto Ini    Vencto Fim    Prz Desc    Desc Nom.  Desc Jur
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000	PSay __PrtThinLine()
Endif

While !Eof()
	
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi,000		PSay SK3->K3_CODIGO
	@ nLi,PCol()+6	PSay SK3->K3_DESC
	@ nLi,PCol()+6	PSay SK3->K3_INICIO
	@ nLi,PCol()+6	PSay SK3->K3_FINAL
	@ nLi,PCol()+6	PSay SK3->K3_VCTINI
	@ nLi,PCol()+6	PSay SK3->K3_VCTFIM
	@ nLi,PCol()+6	PSay SK3->K3_DIADESC
	@ nLi,PCol()+10	PSay SK3->K3_DSCNOM
	@ nLi,PCol()+6	PSay SK3->K3_DSCJUR
	
	DbSelectArea("SK3")
	DbSkip()
End

If nLi == 0
	TkIncLine(@nLi,1,nMax,titulo,cCabec1,cCabec2,nomeprog,tamanho)
	@ nLi+1,000 PSay STR0038 // Nao ha informacoes a serem impressas neste relatorio com os parametros informados
Endif

Roda(cbCont,cbText,Tamanho)

Set Device To Screen
If ( aReturn[5] = 1 )
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tkr043RptDef ºAutor  ³Hanna               º Data ³  26/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para informar as celulas que serao utilizadas no rela-  º±±
±±º          ³latorio                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMKR043                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ºManutencao Efetuada                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³        º      º                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tkr043RptDef()
Local oReport			// Objeto do relatorio
Local oSection1			// Objeto da secao 1
Local oSection2			// Objeto da secao 2
Local oSection3			// Objeto da secao 3
Local oSection4			// Objeto da secao 4

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera a tela com os dados para a confirmação da geracao do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"Cenário de Telecobrança"
// "Este programa irá emitir uma relação dos Grupos de Atendimento e as regras que cada Grupo possui." # "A emissão ocorrerá baseada nos parâmetros do relatório"
DEFINE REPORT oReport NAME "TMKR043" TITLE STR0001 PARAMETER "TMK043" ACTION {|oReport| Tkr043PrtRpt(oReport)} DESCRIPTION STR0002 + STR0003

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao1 do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection1 OF oReport TITLE STR0039 TABLES "SU0","SK0","SK2" COLUMNS 2		// "Detalhes do Grupo de Atendimento"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as celulas que irao aparecer na secao1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE CELL NAME "GRPATEND"		OF oSection1 SIZE 20 PICTURE "@!" TITLE STR0007
DEFINE CELL NAME "U0_CODIGO"	OF oSection1 ALIAS "SU0" TITLE STR0008
DEFINE CELL NAME "U0_NOME" 		OF oSection1 ALIAS "SU0" TITLE STR0009
DEFINE CELL NAME "U0_REGSEL" 	OF oSection1 ALIAS "SU0" TITLE STR0010
DEFINE CELL NAME "K0_DESC" 		OF oSection1 ALIAS "SK0" TITLE STR0011
DEFINE CELL NAME "U0_REGNEG" 	OF oSection1 ALIAS "SU0" TITLE STR0012
DEFINE CELL NAME "K2_DESC" 		OF oSection1 ALIAS "SK2" TITLE STR0013
DEFINE CELL NAME "U0_TIPOIE" 	OF oSection1 ALIAS "SU0" TITLE STR0014
DEFINE CELL NAME "U0_TLCMAIL" 	OF oSection1 ALIAS "SU0" TITLE STR0015	
DEFINE CELL NAME "REGRASE"		OF oSection1 SIZE 20 PICTURE "@!" TITLE STR0016
DEFINE CELL NAME "K0_ORDEM" 	OF oSection1 ALIAS "SK0"
DEFINE CELL NAME "K0_PRAZO" 	OF oSection1 ALIAS "SK0"
DEFINE CELL NAME "K0_PREFIXO" 	OF oSection1 ALIAS "SK0"
DEFINE CELL NAME "K0_NATUREZ" 	OF oSection1 ALIAS "SK0"
DEFINE CELL NAME "K0_SITUACA" 	OF oSection1 ALIAS "SK0"
DEFINE CELL NAME "K0_PORTADO" 	OF oSection1 ALIAS "SK0"
DEFINE CELL NAME "REGRANE"		OF oSection1 SIZE 20 PICTURE "@!" TITLE STR0023
DEFINE CELL NAME "K2_ALTTIT" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_CREDITO" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_SELTIT" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_DIAREAG" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_DIAPROR" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_DIADESC" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_DSCNOM" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_DSCJUR" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_ACRESC" 	OF oSection1 ALIAS "SK2"
DEFINE CELL NAME "K2_DECRES" 	OF oSection1 ALIAS "SK2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao2 (que sera filha da secao1)  e o arquivo principal utilizado na secao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection2 OF oSection1 TITLE STR0040 TABLES "SU7"	// "Operadores"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define as celulas que irao aparecer na secao2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE CELL NAME "U7_COD"		OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_NREDUZ"	OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_NOME"		OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_TIPOATE"	OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_REGIAO"	OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_VALIDO"	OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_TIPO"		OF oSection2 ALIAS "SU7"
	DEFINE CELL NAME "U7_HABIL"		OF oSection2 ALIAS "SU7"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao3 (que sera filha do oReport  e o arquivo principal utilizado na secao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection3 OF oReport TITLE STR0041 TABLES "SX5"	// "Detalhes da promoção de cobrança"
	DEFINE CELL NAME "REFENCIA"		OF oSection3 SIZE 20 PICTURE "@!" TITLE STR0035
	DEFINE CELL NAME "PROMOCAO"		OF oSection3 SIZE 20 PICTURE "@!" TITLE STR0036

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a secao3 (que sera filha da secao2)  e o arquivo principal utilizado na secao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SECTION oSection4 OF oSection3 TITLE STR0042 TABLES "SK3"	// "Itens da promoçaõ de cobrança"
	DEFINE CELL NAME "K3_CODIGO"	OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_DESC"		OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_INICIO"	OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_FINAL"		OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_VCTINI"	OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_VCTFIM"	OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_DIADESC"	OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_DSCNOM"	OF oSection4 ALIAS "SK3"
	DEFINE CELL NAME "K3_DSCJUR"	OF oSection4 ALIAS "SK3"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pula pagina quando houver a quebra da secao e define a secao 1, com estilo enchoice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3:SetPageBreak(.T.) 
oSection1:SetLineStyle()
oSection3:SetLineStyle()
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKR043PrtRptºAutor  ³Hanna               º Data ³  27/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para impressao do relatorio personalizavel             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMKR043                                                      º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ANALISTA     ³ DATA   ³ BOPS ³MOTIVO DA ALTERACAO                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Conrado Q.   ³30/03/07³121875³-Faltava no SELECT o campo K3_FILIAL      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TKR043PrtRpt( oReport )
Local oSection1 := oReport:Section(1)				// Define a secao 1 do relatorio
Local oSection2 := oSection1:Section(1)				// Define que a secao 2 serah filha da secao 1
Local oSection3 := oReport:Section(2)				// Define que a secao 3 serah filha do objeto oReport
Local oSection4 := oSection3:Section(1)				// Define que a secao 4 serah filha do objeto oSection3
Local cAlias1	:= GetNextAlias()					// Pega o proximo Alias Disponivel
Local cAlias3	:= GetNextAlias()					// Pega o proximo Alias Disponivel
Local cAlias4	:= GetNextAlias()					// Pega o proximo Alias Disponivel
Local cFiltro	:= ""								// Variavel utilizada para o filtro
Local nCont		:= 0

oSection1:Cell("GRPATEND"):SetCellBreak()
oSection1:Cell("U0_TLCMAIL"):SetCellBreak()
oSection1:Cell("REGRASE"):SetCellBreak()
oSection1:Cell("K0_PORTADO"):SetCellBreak()
oSection1:Cell("REGRANE"):SetCellBreak()
oSection3:Cell("REFENCIA"):SetValue( SuperGetMv( "MV_TMKSK1" ) )
oSection3:Cell("REFENCIA"):SetCellBreak()
oSection3:Cell("PROMOCAO"):SetCellBreak()

#IFDEF TOP
	DbSelectArea("SU0")
	DbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros do tipo Range em expressao SQL para ser utilizada na query ³
	//³Exemplo Word, nao intervalos pre definidos (mais utilizado pelo RH - Ferias)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr("TMK043")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a secao 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BEGIN REPORT QUERY oSection1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias1
		SELECT	U0_CODIGO,	U0_NOME,	U0_REGSEL,	U0_REGNEG,	U0_TIPOIE,	U0_TLCMAIL,	K0_DESC,	
				K0_ORDEM,	K0_PRAZO,	K0_PREFIXO,	K0_NATUREZ,	K0_SITUACA,	K0_PORTADO,	K2_DESC,	
				K2_ALTTIT,	K2_CREDITO,	K2_SELTIT,	K2_DIAREAG,	K2_DIAPROR,	K2_DIADESC,	K2_DSCNOM,	
				K2_DSCJUR,	K2_ACRESC,	K2_DECRES,	U7_COD,		U7_NREDUZ,	U7_NOME,	U7_TIPOATE,	
				U7_REGIAO,	U7_VALIDO,	U7_TIPO,	U7_HABIL,	U7_POSTO

		FROM %table:SU0% SU0,	%table:SU7% SU7, %table:SK0% SK0, %table:SK2% SK2
		WHERE	U0_FILIAL	=	%xfilial:SU0%	AND
				U0_CODIGO	>=	%exp:MV_PAR01%	AND
				U0_CODIGO	<=	%exp:MV_PAR02%	AND
				U0_REGSEL	=	K0_REGSEL		AND
				U0_REGNEG	=	K2_REGNEG		AND
				U0_CODIGO	=	U7_POSTO		AND
				SU0.%notDel%					AND
				SU7.%notDel%					AND
				SK0.%notDel%					AND
				SK2.%notDel%
		ORDER BY %Order:SU0%
	EndSql
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica o fim da query, caso utilize range, deve-se informar como parametro ³
	//³{MV_?,MV_?} para que seja incluido no select automaticamente               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	END REPORT QUERY oSection1 //PARAM mv_par01,mv_par02

	oSection2:SetParentQuery()
	oSection2:SetParentFilter({|cParam| (cAlias1)->U7_POSTO == cParam},{|| (cAlias1)->U0_CODIGO } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a secao 4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BEGIN REPORT QUERY oSection3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias3
		SELECT	K3_FILIAL,	K3_CODIGO,	K3_DESC,	K3_INICIO,	K3_FINAL,	K3_VCTINI,
				K3_VCTFIM,	K3_DIADESC,	K3_DSCNOM,	K3_DSCJUR
		FROM %table:SK3% SK3
		WHERE	K3_FILIAL	=	%xfilial:SK3%	AND
				SK3.%notDel%
		ORDER BY %Order:SK3%
	EndSql
	END REPORT QUERY oSection3

	oSection4:SetParentQuery()
	oSection4:SetParentFilter({|cParam| (cAlias3)->K3_FILIAL == cParam},{|| (cAlias3)->K3_FILIAL } )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a impressao dos dados, de acordo com o filtro ou query³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1:Print()
	oSection3:Print()
#ELSE
	MakeAdvplExpr("TMK043")

	DbSelectArea("SU0")
	DbSetOrder(1)
	MsSeek( xFilial( "SU0" ) + MV_PAR01, .T.)

	While	!Eof()								.AND.;
			SU0->U0_FILIAL == xFilial("SU0")	.AND.;
			SU0->U0_CODIGO >= MV_PAR01			.AND.;
			SU0->U0_CODIGO <= MV_PAR02
	
		DbSelectArea("SK0")
		DbSetOrder(1)
		MsSeek( xFilial( "SK0" ) + SU0->U0_REGSEL )

		DbSelectArea("SK2")
		DbSetOrder(1)
		MsSeek( xFilial( "SK2" ) + SU0->U0_REGNEG )

		oSection1:Init()
		oSection1:PrintLine()
		oReport:IncMeter()

		DbSelectArea("SU7")
		DbSetOrder(1)
		MsSeek( xFilial( "SU7" ) )
	
		While !EOF()
			If SU7->U7_POSTO == SU0->U0_CODIGO
				nCont := nCont + 1
				If nCont == 1
					oSection2:Init()
				Endif
				oSection2:PrintLine()
			Endif
			DbSelectArea("SU7")
			SU7->( DbSkip() )
		End

		nCont := 0
		oSection2:Finish()
		oSection1:Finish()
		SU0->( DbSkip() )
	End
	oSection3:Init()
	oSection3:PrintLine()

	DbSelectArea("SK3")
	DbSetOrder(1)
	If MsSeek( xFilial( "SK3" ) )
		While !EOF() .AND. SK3->K3_FILIAL == xFilial( "SK3" )
			nCont := nCont + 1
			If nCont == 1
				oSection4:Init()
			Endif
			oSection4:PrintLine()
			SK3->( DbSkip() )
		End	
	Endif
	nCont := 0
	oSection4:Finish()	
	oSection3:Finish()

#ENDIF	
Return