#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ STMNRE01 							 º Data ³  26/08/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio da Media de Evolucao de Custos Gerais do Veículo º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Stadtbus                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ PROGRAMADOR  ³  DATA    ³ MOTIVO DA ALTERACAO					      ³±±
±±³              ³          ³                                             ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function STMNRE01

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	Private cString
	aOrd             := {"Ordem de Bem"}
	CbTxt            := ""
	cDesc1           := "Este programa tem como objetivo imprimir um relatorio dos totais da evolucao dos custos gerais do veículo de acordo com os parametros informados pelo usuario."
	cDesc2           := ""
	cDesc3           := ""
	cPict            := ""
	lEnd             := .F.
	lAbortPrint      := .F.
	limite           := 220
	tamanho          := "G"
	nomeprog         := "GTMNR01" // Coloque aqui o nome do programa para impressao no cabecalho
	nTipo            := 15
	aReturn          := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
	nLastKey         := 0
	cPerg            := "GTMNR01"
	titulo           := "Média de Custos Gerais do Veículo - Evolução"
	nLin             := 80
	lContinua        := .T.
	
	Cabec1           := ""
	Cabec2           := ""
	
	cbtxt            := Space(10)
	cbcont           := 00
	CONTFL           := 01
	m_pag            := 01
	imprime          := .T.
	wnrel            := "STMNRE01"
	
	cString := "SD1"
	
	dbSelectArea("SD1")
	
	ValidPerg()
	
	pergunte(cPerg,.F.)
	
	If	MV_PAR11	==	1
		titulo           :=	"Média de consumo Km/L por operação e Veículo - Evolução"
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a interface padrao com o usuario...                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,,.T.,Tamanho,,.T.)
	
	If nLastKey == 27
		Return
  	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
	
	// Validação de datas
	if Year(mv_par02) = Year(mv_par01) + 1 // Ex.: 12/2003 e mar/2004
		if ( 12 - Month(mv_par01) + Month(mv_par02) + 1 ) > 12 // Então nao é possivel imprimir
	      MsgAlert( "Intervalo de datas invalido. Você precisa escolher no máximo o periodo de um ano.")
	      return
	   endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	     
	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RUNREPORT º 							 º Data ³  26/08/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ STA1R005                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
	           
	Private cWhere		:=	""						//	Armazena condições adicionais para o comando select   
	Private cWhere1		:=	""						//	Armazena condições adicionais para o comando select   	
	Private cWhere2		:=	""						//	Armazena condições adicionais para o comando select   	
	Private cCodBem		:=	""
	PRivate cNomBem		:=	""
	Private cServRod	:=	GetMV("MV_NGRODIZ")		//	Parâmetro que define o código de Serviço para rodízio de Pneus
	Private cServMov	:=	GetMV("MV_NGSERPN")		//	Parâmetro que define o código de Serviço para Movimentações (Trocas) de Pneus	
	Private cCodFunc	:=	"" 						//	Armazena o Codigo do Funcionario que trabalhou na O.S. de Manutenção
	Private aMeses		:=	{"Jan","Fev","Mar","Abr","Mai","Jun","Jul","Ago","Set","Out","Nov","Dez"}
	Private nPrimMes	:=	0						//	Armazena o primeiro mes do periodo selecionado
	Private nMeses		:=	0						//	Quantidade total de meses do relatorio 
	Private nDist		:=	0						//	Distância percorrida pelo Bem, no período selecionado
	Private nVlrTtMn	:=	0						//	Armazena o Valor total com Manutenções no período selecionado
	Private nVlrTtPn	:=	0						//	Armazena o Valor total com Pneus no período selecionado
	Private nVlrHora	:=	0						//	Armazena o Valor Hora do cadastro do funcionário, para cálculo do custo da manutenção
	Private nQtdReg		:=	0						//	Armazena a quantidade de registros processados
	// Arrays usadas para impressão das linhas de Totais
	Private	aTot1		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private	aTot2		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private	aTot3		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private	aTot4		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private	aTot5		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTot6		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTot7		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTot8		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTot9		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTotA		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTotB		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
	Private aTotC		:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}

	Private	aMExcel		:=	{}
	Private	aM1Excel	:=	{"","","","","","","","","","","","",""}
	Private	aMExcel2	:=	{}
	Private	aCabPlan	:=	{}
	Private	aItemPlan	:=	{}

	Private Cabec1		:=	"CODIGO DESCRICAO                                                  "
	//aCabPlan	:=	{{"TITULO DO CAMPO","TIPO","NTAMANHO","NDECIMAIS"}}
	Aadd(aCabPlan,Cabec1)	//,{"CODIGO DESCRICAO","C",30,0})
	Aadd(aCabPlan,"")			//{""				 ,"C",10,0})
	
	If !Empty(mv_par01) .and. !Empty(mv_par02)
		cDataIni := cvaltochar(Year(mv_par01)) + StrZero(Month(mv_par01),2)
		cDataFin := cvaltochar(Year(mv_par02)) + StrZero(Month(mv_par02),2)
		
		nPrimMes := Month(mv_par01)
		
		While cDataIni <= cDataFin    
			nMes := val(right(cDataIni,2))
			nAno := val(left(cDataIni,4))
			Cabec1 += aMeses[nMes] + "/" + cvaltochar(nAno) + "     "
			
			If nMes == 12
				nMes := 1
				nAno++
			Else
				nMes++
			Endif

			nMeses++
			Aadd(aCabPlan,aMeses[nMes] + "/" + cvaltochar(nAno))	//{aMeses[nMes] + "/" + cvaltochar(nAno),"C",10,0})

			cDataIni := cvaltochar(nAno)+StrZero(nMes,2)
		End
	Endif
	
	Cabec1 += "   TOTAL"  

	titulo := "MÉDIA DE CUSTOS GERAIS DO VEÍCULO - EVOLUÇÃO DE " + dtoc(mv_par01) + " A " + dtoc(mv_par02)   

	// Bloco de código executado para inserir nova página
	bNewPage := {|| Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), nLin:=9}


	// Parametros: Centro de Custo inicial do bem e Centro de Custo final do bem
	//If /* !Empty(mv_par03) .and. */ !Empty(mv_par04)
	If Empty(MV_PAR04)
		MV_PAR04 := "ZZZZZZZZZ"
	Endif
	// Verifica se a Operação no Centro de Custos está dentro das operações definidas nos parâmetros
	/*
	//	Retirado em 14/07/2017, por Dario Jr, motivo: Tratamento de Operação por Centro de Custos
	//	Não se aplica na atual estrutura de centros de custos

	If !Empty(MV_PAR09) .Or. (MV_PAR10 > MV_PAR09)
		aCC		:=	{}			//	Array com os Centros de Custos que devem considerados no relatório
		cOperac	:=	MV_PAR09	//	Código da Operação
		If	Val(MV_PAR10) - Val(MV_PAR09) == 0
			nNumCC	:=	1
		Else
			nNumCC	:=	Val(MV_PAR10) - Val(MV_PAR09)
		Endif
		For nC = 1 To nNumCC
			If nC > 1
				If Soma1(cOperac) <= MV_PAR10
					cOperac := Soma1(cOperac)
				Endif
			Endif
			dbSelectArea("CTT")
			dbSetOrder(6)	//	{índice personalizado - CTT_FILIAL + CTT_OPERAC
			dbGoTop()
			If dbSeek(xFilial("CTT") + cOperac)
				While !EOF("CTT") .And. CTT->CTT_OPERAC == cOperac
					Aadd(aCC,CTT->CTT_CUSTO)
					dbSkip()
				Enddo
			Endif
		Next nC

		cWhere += "and T9_CCUSTO in("
		For nC = 1 To Len(aCC)
			cWhere += "'" + aCC[nC] + "'"
			If	nC < Len(aCC)
				cWhere += ","
			Else
				cWhere += ")"
			Endif
		Next nC
	Endif
	//	Término de: Retirado em 14/07/2017, por Dario Jr.
	*/
	//	Inserido em 14/07/2017, por Dario Jr, motivo: Tratamento de Operação por Centro de Custos
	cWhere += "and T9_CCUSTO	between	'"	+	MV_PAR09	+	"'	and	'"	+	MV_PAR10	+	"'	"
	//	Término de: Inserido em 14/07/2017, por Dario Jr.
	
	// Parametros: Bem inicial e Bem final
	//If /* !Empty(mv_par05) .and. */ !Empty(mv_par06)
	If Empty(MV_PAR06)
		MV_PAR06 := "ZZZZZZZZZ"
	Endif
	cWhere += "and T9_CODBEM between '" + mv_par05 + "' and '" + mv_par06 + "' "
	//Endif 
	
	// Parametros: Tipo Modelo inicial do bem e Tipo Modelo final do bem
	//If /* !Empty(mv_par07) .and. */ !Empty(mv_par08)
	If Empty(MV_PAR08)
		MV_PAR08 := "ZZZZZZZZZZ"
	Endif
	cWhere += "and T9_TIPMOD between '" + mv_par07 + "' and '" + mv_par08 + "' "
	//Endif
	
	// Parametros: Operação inicial do bem e Operação final do bem
	//If /* !Empty(mv_par09) .and. */ !Empty(mv_par10)
	If Empty(MV_PAR10)
		MV_PAR10 := "ZZZZZZ"
	Endif
	cWhere += "and T9_ZZOPERA between '" + mv_par09 + "' and '" + mv_par10 + "' "
	//Endif 
	
	//	Inserido em 14/07/2017, por Dario Jr, motivo: Define a Filial a ser considerada no relatório
	cWhere += "and T9_FILIAL = '" + cFilAnt + "' "	
	//	Término de: Inserido em 14/07/2017, por Dario Jr.
	
	IIF(nLin > 65, EVAL(bNewPage),) // Salto de Página

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// TRATAMENTO DOS CUSTOS

cQuery := " Select  TP_CODBEM, Count(TP_CODBEM) "
cQuery += " From "+RetSqlName("STP")+ "," +RetSqlName("ST9")
cQuery += " Where TP_DTLEITU Between '"+DtoS(MV_PAR01)+"' and '"+DtoS(MV_PAR02)+"' "
cQuery += " and TP_CODBEM = T9_CODBEM "		//cQuery += " and TP_CODBEM Between '"+MV_PAR05+"' and '"+MV_PAR06+"' "
cQuery += " and TP_TEMCONT = 'S' "
cQuery += + cWhere
cQuery += " Group By TP_CODBEM,T9_ZZOPERA "
cQuery += " Having Count(TP_CODBEM) > 0 "
cQuery += " Order By T9_ZZOPERA,TP_CODBEM "

TCQUERY cQuery NEW ALIAS "BEM"

cOperImp:= ""			//	Código da Operação que já foi impresso
nLoop	:=	0			//	Número de voltas válidas dentro do While
nTotC	:=	0
nBens	:=	0			//	Total de Bens processados
nBensOpe:=	0			//	Total dos Bens da Operação

dbSelectArea("BEM")
dbGoTop()
While !EOF("BEM")

	If cCodBem == BEM->TP_CODBEM
		dbSkip()
		Loop
	Endif
	
	nLoop ++
		
	cCodBem := BEM->TP_CODBEM
    cNomBem := ""

	cOperac	:= Posicione("ST9",1,xFilial("ST9") + cCodBem,"T9_ZZOPERA")
	cNomOper:= Posicione("TSZ",1,xFilial("TSZ") + cOperac,"TSZ_DESSER")


	// Array contendo:
	// [x,1] - Quant. L
	// [x,2] - Distancia
	// [x,3] - Media Km/L
	
	// [x,4] - Custo Abast
	// [x,5] - Custo Abast /L
	// [x,6] - Custo Abast /Km
	
	// [x,7] - Custo Manut
	// [x,8] - Custo Manut/Km
	
	// [x,9] - Custo Pneus					
	// [x,10] - Custo Pneus/Km
	
	nMes := Month(MV_PAR01) // Primeiro Mês que será apresentado no relatório, definido no parâmetro 01
	nAno := Year(MV_PAR01)  // Primeiro Ano que será apresentado no relatório, definido no parâmetro 01

	aResult := {}
	nPMes := nPrimMes
	
	aAdd(aResult, {0,0,0,0,0,0,0,0,0,0})     // Inicializa mes no array de resultados
						
    For Nm = 1 To nMeses

		If nMes > 12
			nMes := 1
			nAno++
		Endif

		While nMes <> nPMes
			aAdd(aResult, {0,0,0,0,0,0,0,0,0,0})
			If nPMes <> 12
				nPMes++
			Else
				nPMes := 1
			Endif
			Loop //dbSkip()
		Enddo    	
		
		// Parametros: Data de abastecimento inicial e Data de abastecimento final 
		cWhere3 := "and TQN_DTABAS between '" + StrZero(nAno,4) + StrZero(nMes,2) + "01" + "' and '" + StrZero(nAno,4) + StrZero(nMes,2) + "31" + "' "
			
		// Parametros: Data de Manutenção inicial e Data de Manutenção final 
		cWhere4 := "and TJ_DTORIGI between '" + StrZero(nAno,4) + StrZero(nMes,2) + "01" + "' and '" + StrZero(nAno,4) + StrZero(nMes,2) + "31" + "' "
		


		cont1Ini := 0
		cont1Fin := 0
		
		// Definição dos Valores de Contador Inicial e Final do Período
		cQuery4 := "Select "
		cQuery4 += "TP_CODBEM,TP_ACUMCON,TP_DTLEITU,TP_HORA "
		cQuery4 += "From "
		cQuery4 += RetSqlName("STP")
		cQuery4 += " Where "
		cQuery4 += " TP_CODBEM ='"+cCodBem+"' "
		cQuery4 += " and TP_DTLEITU >= (select max(TQN_DTABAS) from "+RetSqlName("TQN")+" where TQN_DTABAS < '"+(StrZero(nAno,4)+StrZero(nMes,2)+"01")+;
				   "'  and TQN_FROTA = '" + cCodBem + "')  and TP_DTLEITU <= '"+(StrZero(nAno,4)+StrZero(nMes,2)+"31")+"' and TP_TIPOLAN = 'A'" 								// between '"+(StrZero(nAno,4)+StrZero(nMes,2)+"01")+"' and '"+(StrZero(nAno,4)+StrZero(nMes,2)+"31")+"' "
		cQuery4 += " and "+RetSqlName("STP")+".D_E_L_E_T_ <> '*' "
		cQuery4 += " Order By TP_CODBEM,TP_DTLEITU,TP_HORA "
		
		TCQUERY cQuery4 New Alias "CONT"
		TCSetField("CONT","TP_ACUMCON","N",9,0)
		
		dbSelectArea("CONT")
		dbGoTop()
		If !EOF("CONT")
			cont1Ini := CONT->TP_ACUMCON
			If cont1Ini == 0
				cont1Ini := 1
			Endif
		Else
			If cont1Ini == 0
				cont1Ini := 1
			Endif
		Endif
		While !EOF("CONT")
			If CONT->TP_ACUMCON > 0
				Cont1Fin := CONT->TP_ACUMCON
			Endif
			If Cont1Fin == 0
				Cont1Fin := 1
			Endif
			dbSkip()
		Enddo
			
		If Cont1Fin == 0
			Cont1Fin := 1
		Endif
		
		dbSelectArea("CONT")
		dbCloseArea("CONT")
		msErase("CONT")
		
		// CUSTOS COM ABASTECIMENTO
		
		nQtdComb := 0 // Quantidade de combustível utilizado no mês  
		nCstComb := 0 // Valor total do combustível utilizano no mês
			
		cCodBem1 := ""

		// Seleciona os abastecimentos dos Bens no periodo...
		cQuery1 := "select T9_CODBEM, T9_NOME,T9_TPCONTA, TQN_DTABAS, TQN_HRABAS, TQN_QUANT, TQN_VALTOT,  " +;
					"TQN_HODOM, T9_TEMCONT from "+RetSqlName("TQN")+", "+RetSqlName("ST9")+", "+RetSqlName("ST6")+" " +;
					"where TQN_FROTA = T9_CODBEM " +;
					"and T9_CODFAMI = T6_CODFAMI " +;
					"and "+RetSqlName("TQN")+".D_E_L_E_T_ <> '*' and "+RetSqlName("ST9")+".D_E_L_E_T_ <> '*' and "+RetSqlName("ST6")+".D_E_L_E_T_ <> '*' " + ;
					"and T9_CODBEM = '"+ cCodBem +"' " + cWhere1 + cWhere3 +;
					"order by T9_CODBEM, TQN_DTABAS, TQN_HRABAS "
    
		// Cria tabela temporária que contém os abastecimentos do Bem
		TCQUERY cQuery1 NEW ALIAS "TRB"
		TCSetField("TRB","TQN_DTABAS","D")
		TCSetField("TRB","TQN_QUANT","N",9,3)
		TCSetField("TRB","TQN_VALTOT","N",9,3)	
		TCSetField("TRB","TQN_HODOM","N",9,0)

 		dbSelectArea("TRB")
  		dbGoTop()
		Do While !Eof("TRB")
    		
    		If cCodBem1 == cCodBem
    			dbSkip()
    			Loop
    		Endif
    		
    		If Year(TRB->TQN_DTABAS) <> nAno
    			dbSkip()
    			Loop
    		Endif
    		
			If Month(TRB->TQN_DTABAS) <> nMes
				dbSkip()
				Loop
			Endif

			If TRB->T9_CODBEM <> cCodBem
				dbSkip()
				Loop
			Endif
			
    		nRecTrb	:=	Recno()

        	cNomBem	 := TRB->T9_NOME 		

			Do Case
				Case TRB->T9_TEMCONT == "S" // Tem contador próprio 
					cTpCont1 := TRB->T9_TPCONTA
				Case TRB->T9_TEMCONT == "P" // Tipo do contador no Pai da estrutura
					cTpCont1 := contPai(TRB->T9_CODBEM,.T.,"")[1]
					cTpCont2 := contPai(TRB->T9_CODBEM,.T.,"")[2]
				Case TRB->T9_TEMCONT == "I" // Tipo do contador no Pai imediato
					cTpCont1 := contPai(TRB->T9_CODBEM,.F.,"")[1]
					cTpCont2 := contPai(TRB->T9_CODBEM,.F.,"")[2]
			Endcase
	
			dDtAbast := TRB->TQN_DTABAS
			cHrAbast := TRB->TQN_HRABAS
			nRec1Trb := RECNO()

	   		cCodBem2 := ""
    		dDtAbas2 := CtoD("00/00/00")
    		cHrAbas2 := ""
	
			dbSelectArea("TRB")
			dbGoTop()
			While !EOF("TRB")
				If  TRB->T9_CODBEM == cCodBem2 .And. TRB->TQN_DTABAS == dDtAbas2 .And. TRB->TQN_HRABAS == cHrAbas2
					dbSkip()
					Loop
				Endif
				If	(Month(TRB->TQN_DTABAS) == nMes) .and. (TRB->T9_CODBEM == cCodBem) 
					cCodBem1 := TRB->T9_CODBEM
					nQtdComb += TRB->TQN_QUANT  // Total de combustível abastecido no mês
					nCstComb += TRB->TQN_VALTOT // Valor Total de combustível abastecido no mês
	    		Endif
	    		cCodBem2 := TRB->T9_CODBEM
	    		dDtAbas2 := TRB->TQN_DTABAS
	    		cHrAbas2 := TRB->TQN_HRABAS
				dbSelectArea("TRB")
				dbSkip()
			Enddo
        	
			dbSelectArea("TRB")
    	    dbGoTo(nRec1Trb)
    	    dbSkip()
		Enddo
		// ALIMENTA O ARRAY 'aResult' COM OS DADOS DE CUSTOS COM ABASTECIMENTO
							
		aResult[len(aResult),1] += nQtdComb // Quant. L
		aResult[len(aResult),4] += nCstComb //Custo
		aResult[len(aResult),2] := cont1Fin - cont1Ini // Distancia
		nDist	:=	cont1Fin - cont1Ini // Distancia
		
		aResult[len(aResult),3] := aResult[len(aResult),2] / aResult[len(aResult),1] // Media Km/L 
		aResult[len(aResult),5] := aResult[len(aResult),4] / aResult[len(aResult),1] // Custo Médio /L
		aResult[len(aResult),6] := aResult[len(aResult),4] / aResult[len(aResult),2] // Custo Médio /KM
        				
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// CUSTOS COM MANUTENÇÃO
 		
		nCstInMM := 0 // Valor total do Insumo Tipo Mão de Obra para Serviço de Manutenção utilizado no mês			
		nCstInMP := 0 // Valor total do Insumo Tipo Produto para Serviço de Manutenção utilizado no mês
		nCstInMT := 0 // Valor total do Insumo Tipo Terceiro para Serviço de Manutenção utilizado no mês	
		nCstInMF := 0 // Valor total do Insumo Tipo Ferramenta para Serviço de Manutenção utilizado no mês			

		// Seleciona os Insumos das Ordens de Serviços dos Bens no Período...		
		cQuery2 := "select T9_CODBEM,T9_NOME,T9_TEMCONT,T9_TPCONTA,TJ_CODBEM,TJ_ORDEM,TJ_SERVICO,TJ_DTORIGI,TJ_TERMINO,TJ_SITUACA,TL_ORDEM," +;
					"TL_SEQRELA,TL_TIPOREG,TL_CODIGO,TL_QUANTID,TL_CUSTO,TL_NUMSEQ " +;
					"from "+RetSqlName("ST9")+", "+RetSqlName("STJ")+", "+RetSqlName("STL")+" " +;
					"where TJ_CODBEM = T9_CODBEM " +;             
					"and TJ_SERVICO <> '"+cServMov+"' " +;
					"and TJ_SERVICO <> '"+cServRod+"' " +;					
					"and TJ_ORDEM = TL_ORDEM " +;					
					"and TJ_TERMINO = 'S' " +;
					"and TJ_SITUACA = 'L' " +;					
					"and TL_SEQRELA > '0' " +;					
					"and "+RetSqlName("ST9")+".D_E_L_E_T_ <> '*'" +;
					"and "+RetSqlName("STJ")+".D_E_L_E_T_ <> '*' and "+RetSqlName("STL")+".D_E_L_E_T_ <> '*' " + ;
					"and T9_CODBEM = '"+ cCodBem +"' " + cWhere2 + cWhere4 +;
					"order by TJ_CODBEM, TJ_ORDEM, TL_TIPOREG, TL_CODIGO "

		         
		TCQUERY cQuery2 NEW ALIAS "ORD1"
		TCSetField("ORD1","TJ_DTORIGI","D")
		TCSetField("ORD1","TL_QUANTID","N",9,2)
		TCSetField("ORD1","TL_CUSTO","N",10,2)	

		dbSelectArea("ORD1")
		dbGoTop()
				
		Do While !Eof("ORD1")

			If ORD1->T9_CODBEM <> cCodBem
				dbSkip()
				Loop
			Endif

			nRecOrd1 := RECNO()

			Do While !Eof("ORD1")

				If Month(ORD1->TJ_DTORIGI) <> nMes 
					dbSkip()
					Loop
				Endif

				If ORD1->T9_CODBEM <> cCodBem
					dbSkip()
					Loop
				Endif
			
				If cNomBem	 == ""
					cNomBem	 := ORD1->T9_NOME
				Endif
				
				if ORD1->TL_TIPOREG == 'M'                                                            
					if ORD1->TJ_SERVICO <> cServMov .And. ORD1->TJ_SERVICO <> cServRod  
						// Busca o Valor Hora do Funcionário (M.O.), do cadastro de funcionários da Manutenção
						cCodFunc := ORD1->TL_CODIGO
						dbSelectArea("ST1")
						dbSetOrder(1)
						dbGoTop()
						if dbSeek(xFilial("ST1") + ORD1->TL_CODIGO,.T.)
							nVlrHora := ST1->T1_SALARIO
						else
							nVlrHora := 0
						endif
						nCstInMM += ORD1->TL_QUANTID * nVlrHora // Valor Total de Insumos Tipo Mão de Obra aplicados nas Manutenções no mês
						nVlrHora := 0
					endif
				endif
				if ORD1->TL_TIPOREG == 'P'
					if ORD1->TJ_SERVICO <> cServMov .And. ORD1->TJ_SERVICO <> cServRod
						nCstInMP += ORD1->TL_CUSTO // Valor Total de Insumos Tipo Produto aplicados nas Manutenções no mês
					endif  
				endif				                                                    
				if ORD1->TL_TIPOREG == 'T'
					if ORD1->TJ_SERVICO <> cServMov .And. ORD1->TJ_SERVICO <> cServRod
						nCstInMT += ORD1->TL_CUSTO // Valor Total de Insumos Tipo Terceiros aplicados nas Manutenções no mês
					endif  
				endif				
				if ORD1->TL_TIPOREG == 'F'
					if ORD1->TJ_SERVICO <> cServMov .And. ORD1->TJ_SERVICO <> cServRod
						nCstInMF += ORD1->TL_CUSTO // Valor Total de Insumos Tipo Ferramenta aplicados nas Manutenções no mês
					endif  
				endif 
				dbSelectArea("ORD1")
				dbSkip()					
			Enddo	                    					
			nVlrTtMn := nCstInMP + nCstInMM + nCstInMT + nCstInMF
		
			// ALIMENTA O ARRAY 'aResult' COM OS DADOS DE CUSTOS COM MANUTENÇÃO
			aResult[len(aResult),7] := nVlrTtMn			// Custo Total com Manutenção (Manut/KM)
			aResult[len(aResult),8] := nVlrTtMn / nDist // Média do Custo com Manutenção (Manut/KM)
			dbSelectArea("ORD1")
			dbGoTo(nRecOrd1)
			dbSkip()
		Enddo
		
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// CUSTO COM APLICAÇÃO DE PNEUS
  	
		nCstInPM := 0 // Valor total do Insumo Tipo Mão de Obra para Serviço de Troca ou rodízio de Pneus utilizado no mês
		nCstInPP := 0 // Valor total do Insumo Tipo Produto para Serviço de Troca ou rodízio de Pneus utilizado no mês				
		nCstInPT := 0 // Valor total do Insumo Tipo Terceiro para Serviço de Troca ou rodízio de Pneus utilizado no mês
		nCstInPF := 0 // Valor total do Insumo Tipo Ferramenta para Serviço de Troca ou rodízio de Pneus utilizano no mês

		cQuery3 := "select T9_CODBEM,T9_NOME,T9_TEMCONT,T9_TPCONTA,TJ_CODBEM,TJ_ORDEM,TJ_SERVICO,TJ_DTORIGI,TJ_TERMINO,TJ_SITUACA,TL_ORDEM," +;
					"TL_SEQRELA,TL_TIPOREG,TL_CODIGO,TL_QUANTID,TL_CUSTO,TL_NUMSEQ " +;
					"from "+RetSqlName("ST9")+", "+RetSqlName("STJ")+", "+RetSqlName("STL")+" " +;
					"where TJ_CODBEM = T9_CODBEM " +; 
					"and (TJ_SERVICO = '"+cServMov+"' " +;
					"or TJ_SERVICO = '"+cServRod+"') " +;
					"and TJ_ORDEM = TL_ORDEM " +;
					"and TJ_TERMINO = 'S' " +;
					"and TJ_SITUACA = 'L' " +;					
					"and TL_SEQRELA > '0' " +;					
					"and "+RetSqlName("ST9")+".D_E_L_E_T_ <> '*'" +;  
					"and "+RetSqlName("STJ")+".D_E_L_E_T_ <> '*' and "+RetSqlName("STL")+".D_E_L_E_T_ <> '*' " + ;
					"and T9_CODBEM = '" + cCodBem + "' " +cWhere2 + cWhere4 +;
					"order by TJ_CODBEM, TJ_ORDEM, TL_TIPOREG, TL_CODIGO "
		
		TCQUERY cQuery3 NEW ALIAS "ORD2"
		TCSetField("ORD2","TJ_DTORIGI","D")
		TCSetField("ORD2","TL_QUANTID","N",9,2)
		TCSetField("ORD2","TL_CUSTO","N",10,2)	
		
		dbSelectArea("ORD2")
		dbGoTop()
		Do While !Eof("ORD2")
			If ORD2->T9_CODBEM <> cCodBem
				dbSkip()
				Loop
			Endif
			
			nRecOrd2 := RECNO()
			
			Do While !EOF("ORD2")
				IF Month(ORD2->TJ_DTORIGI) <> nMes
					dbSkip()
					Loop
				Endif
				
				If ORD2->T9_CODBEM <> cCodBem
					dbSkip()
					Loop
				Endif
				
				If cNomBem	 == ""
					cNomBem	 := ORD2->T9_NOME
				Endif

				if ORD2->TL_TIPOREG == 'M'
					if ORD2->TJ_SERVICO == cServMov .Or. ORD2->TJ_SERVICO == cServRod
						// Busca o Valor Hora do Funcionário (M.O.), do cadastro de funcionários da Manutenção
						cCodFunc := ORD2->TL_CODIGO
						dbSelectArea("ST1")
						dbSetOrder(1)
						dbGoTop()
						if dbSeek(xFilial("ST1") + ORD2->TL_CODIGO,.T.)
							nVlrHora := ST1->T1_SALARIO
						else
							nVlrHora := 0
						endif
						nCstInMM += ORD2->TL_QUANTID * nVlrHora // Valor Total de Insumos Tipo Mão de Obra aplicados nas trocas ou rodízios de Pneus no mês
						nVlrHora := 0
					endif
				endif
				if ORD2->TL_TIPOREG == 'P'
					if ORD2->TJ_SERVICO == cServMov .Or. ORD2->TJ_SERVICO == cServRod
						nCstInPP += ORD2->TL_CUSTO // Valor Total de Insumos Tipo Produto aplicados nas trocas ou rodízios de Pneus no mês
					endif
				endif				                                                    
				if ORD2->TL_TIPOREG == 'T'
					if ORD2->TJ_SERVICO == cServMov .Or. ORD2->TJ_SERVICO == cServRod
						nCstInPT += ORD2->TL_CUSTO // Valor Total de Insumos Tipo Terceiros aplicados nas trocas ou rodízios de Pneus no mês
					endif
				endif				
				if ORD2->TL_TIPOREG == 'F'
					if ORD2->TJ_SERVICO == cServMov .Or. ORD2->TJ_SERVICO == cServRod
						nCstInPF += ORD2->TL_CUSTO // Valor Total de Insumos Tipo Ferramenta aplicados nas trocas ou rodízios de Pneus no mês
					endif
				endif 
				dbSelectArea("ORD2")
				dbSkip()					              
			Enddo	                    					
				
			nVlrTtPn := nCstInPP + nCstInPM + nCstInPT + nCstInPF
			
          		
			// ALIMENTA O ARRAY 'aResult' COM OS DADOS DE CUSTOS COM PNEUS
			aResult[len(aResult),9] := nVlrTtPn			 // Custo Total Pneus
			aResult[len(aResult),10] := nVlrTtPn / nDist  // Custo Médio /KM
			
			dbSelectArea("ORD2")
			dbGoTo(nRecOrd2)
			dbSkip()										
		Enddo

		dbSelectArea("TRB")
		dbCloseArea()
	
		dbSelectArea("ORD1")
		dbCloseArea()
	
		dbSelectArea("ORD2")
		dbCloseArea()
	
		nMes ++
	Next nM
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////	


	// Complementa com 0 os meses restantes do período em que não houve abastecimento, ou O.S. Manut ou O.S. Pneus
	For i := len(aResult) to (nMeses-1)
		aAdd(aResult, {0,0,0,0,0,0,0,0,0,0})	
	Next	

	nSoma1 := nSoma2 := nSoma3 := nSoma4 := nSoma5 := nSoma6 := nSomaA := nSomaB := nSomaC := nSomaD := 0 // Totalizadores do Bem

	For i := 1 to len(aResult)
		nSoma1 += aResult[i,1] // Totalizador Quant. L do bem
		nSoma2 += aResult[i,2] // Totalizador Distancia do bem
		nSoma3 += aResult[i,3] // Totalizador Media Km/L do bem
		nSoma4 += aResult[i,4] // Totalizador Custo Abast    
		nSomaA += aResult[i,7] // Totalizador Custo com Manutenção
		nSomaB += aResult[i,8] // Totalizador da Média do custo com Manutenção
		nSomaC += aResult[i,9] // Totalizador Custo com O.S. ref aplicação de Pneus
		nSomaD += aResult[i,10] // Totalizador da Média com O.S. ref aplicação de Pneus
	Next

	//Médias Totais
	nSoma3 = IIF(nSoma1 > 0, nSoma2/nSoma1, 0)	//	Média Total Km/L
	nSoma5 = IIF(nSoma1 > 0, nSoma4/nSoma1, 0)	//	Custo Médio/L  Total
	nSoma6 = IIF(nSoma2 > 0, nSoma4/nSoma2, 0)	//	Custo Médio/Km Total 
	nSomaB = IIF(nSoma2 > 0, nSomaA/nSoma2, 0)	//	Média de Custo com Manut/Km
	nSomaD = IIF(nSoma2 > 0, nSomaC/nSoma2, 0)	//	Média de Custo com Pneus/Km
		
	// Adiciona totalizadores ao array de resultados para serem impressos
	aAdd(aResult, {nSoma1,nSoma2,nSoma3,nSoma4,nSoma5,nSoma6,nSomaA,nSomaB,nSomaC,nSomaD})
	
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// IMPRIME OS DADOS
		
	nTot1 := nTot2 := nTot3 := nTot4 := nTot5 := nTot6 := nTot7 := nTot8 := nTot9 := nTotA := nTotB := 0
	nBens		++	
	nBensOpe	++	
	IF nBensOpe == 0
		nBensOpe := 1
	Endif
	// Se a operação mudar
	If	cOperImp <> cOperac
		nTotC	:=	0
		If 	nLoop	>	1
			@nLin,00 PSAY "TOTAL OPERAÇÃO: "
		   	For m := 1 to Len(aTotC)
		   		If	aTotC[m] = 0
		   			If	m <= nMeses
						Aadd(aMExcel2,0)
					Endif
		   			Loop
		   		Endif
				if m <> 13
			    	@nLin,50+(12.6*m) PSAY (aTotC[m]/nBensOpe) Picture "@E 999,999.9999"         
					Aadd(aMExcel2,(aTotC[m]/nBensOpe))
		   		else
		   			@nLin,50+(13*m) PSAY (aTotC[m]/nBensOpe) Picture "@E 999,999.9999"         
					Aadd(aMExcel2,(aTotC[m]/nBensOpe))
		   		endif
		   	Next m
			Aadd(aItemPlan,{"TOTAL OPERACAO",""})
			For _n = 1 To Len(aMExcel2)
				Aadd(aItemPlan[len(aItemPlan)],aMExcel2[_n])
			Next _n
			aTotC	:=	{0,0,0,0,0,0,0,0,0,0,0,0,0}
			aMExcel2:=	{}
			nTotC	:=	0
		Endif
		
		nLin++
		@nLin,00 PSAY replicate('-',220)  
		nLin++                          
		IIF((nLin+16) > 85, EVAL(bNewPage),)
		@nLin,00 PSAY "OPERAÇÃO: " +cOperac + " - " + cNomOper
		nLin++
		cOperImp := cOperac
		Aadd(aItemPlan,{"",""})
		For _n = 1 To Len(aM1Excel)
			Aadd(aItemPlan[len(aItemPlan)],aM1Excel[_n])
		Next _n
		Aadd(aItemPlan,{"OPERAÇÃO: " + alltrim(cOperac) + " - " + Alltrim(cNomOper),""})
		nBensOpe	:=	0
	Endif
	// Imprimindo o Nome do Bem		
	IIF((nLin+17) > 85, EVAL(bNewPage),) // Antes de imprimir, verifica se vai ser possível imprimir todos juntos.
	//@nLin,00 PSAY replicate('-',220)  
	//nLin++
   	@nLin,00 PSAY alltrim(cCodBem) + " " + Left(cNomBem,36)
   	
   	For n := 1 to 11   
   	// Abastecimentos         
   		Do case

			Case	n == 2
	   				For m := 1 to len(aResult)
		   					nTot2 := aTot2[m]
		   					nTot2 += aResult[m,n]   
		   					aTot2[m] := 0
		   					aTot2[m] := nTot2
	   				Next m
   			Case n == 3
   				If MV_PAR11	==	1
	   				//@nLin,35 PSAY "Media Km/L    :"
	   				For m := 1 to len(aResult)
	   					if m <> 13
	    					@nLin,50+(12.6*m) PSAY aResult[m,n] Picture "@E 999,999.9999"
	   						Aadd(aMExcel,aResult[m,n])
		   					//nTot3 := aTot3[m]
		   					nTot3 := aResult[m,n]   
		   					aTot3[m] := 0
		   					aTot3[m] := nTot3
		   					aTotB[m]	:= nTotB
		   					nTotC	 := nTot3	// Total da Operação
		   					aTotC[m] += nTotC
	    				else
	    					@nLin,50+(13  *m) PSAY aResult[m,n] Picture "@E 9,999,999.99"
	   						Aadd(aMExcel,aResult[m,n])
		   					//nTot3 := aTot3[m]
		   					nTot3 := aResult[m,n]   
		   					aTot3[m] := 0
		   					aTot3[m] := nTot3
		   					aTotB[m]	:= nTotB
		   					nTotC	 := nTot3	// Total da Operação
		   					aTotC[m] += nTotC
	    				endif
						If m = Len(aResult)
	   				   		nLin++
	   				   		nTotC	 := 0
	   					Endif              
	   				Next m
	   			Endif
   		
			Case	n == 4
	   				For m := 1 to len(aResult)
		   					nTot4 := aTot4[m]
		   					nTot4 += aResult[m,n]   
		   					aTot4[m] := 0
		   					aTot4[m] :=nTot4
	   				Next m
			Case	n == 7
	   				For m := 1 to len(aResult)
		   					nTot7 := aTot7[m]
		   					nTot7 += aResult[m,n]   
		   					aTot7[m] := 0
		   					aTot7[m] := nTot7
	   				Next m
			Case	n == 9
	   				For m := 1 to len(aResult)
		   					nTot9 := aTot9[m]
		   					nTot9 += aResult[m,n]   
		   					aTot9[m] := 0	
		   					aTot9[m] := nTot9
	   				Next m
   			Case n == 11
   				If MV_PAR11	==	2
	   				//@nLin,40 PSAY "Custo Total/Km:"
	   				For m := 1 to len(aResult)
	   					if m <> 13
	   						@nLin,50+(12.6*m) PSAY (aResult[m,6] + aResult[m,8] + aResult[m,10]) Picture "@E 999,999.9999"
	   						Aadd(aMExcel,(aResult[m,6] + aResult[m,8] + aResult[m,10]))
		   					//nTotB := aTotB[m]
		   					nTotB := (aResult[m,6] + aResult[m,8] + aResult[m,10])
		   					aTotB[m]	:= 0
		   					aTotB[m]	:= nTotB
		   					nTotC		:= (aResult[m,6] + aResult[m,8] + aResult[m,10])	// Total da Operação
	   						aTotC[m]	+= nTotC
							If m = Len(aResult)
		   				   		nLin++
		   				   		nTotC	 := 0
		   					Endif
	   					else
	   						@nLin,50+(13*m) PSAY (aResult[m,6] + aResult[m,8] + aResult[m,10]) Picture "@E 9,999,999.99"
	   						Aadd(aMExcel,(aResult[m,6] + aResult[m,8] + aResult[m,10]))
		   					//nTotB := aTotB[m]
		   					nTotB := (aResult[m,6] + aResult[m,8] + aResult[m,10])
		   					aTotB[m]	:= 0
		   					aTotB[m]	:= nTotB
		   					nTotC		:= (aResult[m,6] + aResult[m,8] + aResult[m,10])	// Total da Operação
		   					aTotC[m]	+= nTotC
							If m = Len(aResult)
		   				   		nLin++
		   				   		nTotC	 := 0
		   					Endif                                                          
		   					
	   					endif
	   				Next m
	   			Endif   			
			End Case

	   				For m := 1 to len(aResult)

					Next m
   		IIF(nLin > 85, EVAL(bNewPage),) // Salto de Página
	Next n
   	//nLin++                                
   	
	IIF(nLin > 85, EVAL(bNewPage),) // Salto de Página			
	nQtdReg += 1	// Adiciona uma unidade ao totalizador de registros

	If SubStr(aItemPlan[len(aItemPlan),1],1,8) == "OPERAÇÃO"
		For _n = 1 To Len(aMExcel)
			Aadd(aItemPlan[len(aItemPlan)]," ")
		Next _n
	Endif

	Aadd(aItemPlan,{alltrim(cCodBem) + " " + Left(cNomBem,36),""})
	For _n = 1 To Len(aMExcel)
		Aadd(aItemPlan[len(aItemPlan)],aMExcel[_n])
	Next _n

	aMExcel	:=	{}
	dbSelectArea("BEM")
	dbSkip()
Enddo

//nLin ++
@nLin,00 PSAY "TOTAL OPERAÇÃO: "
If nBensOpe == 0
	nBensOpe := 1
EndIf

For m := 1 to Len(aTotC)
	If	aTotC[m] = 0
		Loop
	Endif
	if m <> 13
		@nLin,50+(12.6*m) PSAY (aTotC[m]/nBensOpe) Picture "@E 999,999.9999"
		Aadd(aMExcel2,(aTotC[m]/nBensOpe))
	else
		@nLin,50+(13*m) PSAY (aTotC[m]/nBensOpe) Picture "@E 999,999.9999"
		Aadd(aMExcel2,(aTotC[m]/nBensOpe))
	endif
Next m
Aadd(aItemPlan,{"TOTAL OPERACAO",""})
For _n = 1 To Len(aMExcel2)
	Aadd(aItemPlan[len(aItemPlan)],aMExcel2[_n])
Next _n

// TOTALIZADOR
If nBens == 0
	nBens := 1
Endif

If nQtdReg > 1
	IIF((nLin+16) > 85, EVAL(bNewPage),)
	nLin++
	@nLin,00 PSAY replicate('-',220)
	nLin++
	@nLin,00 PSAY "TOTALIZADOR"

	If MV_PAR11	==	2
		@nLin,40 PSAY "Custo Total/Km :"
		For m := 1 to Len(aTotB)
			If	aTotB[m] = 0
				Loop
			Endif
			if m <> 13
				@nLin,50+(12.6*m) PSAY (aTotB[m]/nBens) Picture "@E 999,999.9999"
				Aadd(aMExcel,(aTotB[m]/nBens))
			else
				@nLin,50+(13*m) PSAY (aTotB[m]/nBens) Picture "@E 999,999.9999"
				Aadd(aMExcel,(aTotB[m]/nBens))
			endif
		Next m
	ElseIf MV_PAR11 == 1
		@nLin,40 PSAY "Media geral Km/L :"
		For m := 1 to Len(aTotC)
			If	aTotC[m] = 0
				Loop
			Endif
			if m <> 13
				@nLin,50+(12.6*m) PSAY (aTotC[m]/nBens) Picture "@E 999,999.9999"
				Aadd(aMExcel,(aTotC[m]/nBens))
			else
				@nLin,50+(13*m) PSAY (aTotC[m]/nBens) Picture "@E 999,999.9999"
				Aadd(aMExcel,(aTotC[m]/nBens))
			endif
		Next m
	Endif
		nLin++
		@nLin,00 PSAY replicate('-',220)
		// Adiciona uma linha em branco para o excel
		Aadd(aItemPlan,{"",""})
		For _n = 1 To Len(aM1Excel)
			Aadd(aItemPlan[len(aItemPlan)],aM1Excel[_n])
		Next _n
		// Linha de total geral do excel
	If MV_PAR11	==	2
		Aadd(aItemPlan,{"TOTALIZADOR","Custo Geral do Veículo:"})
	ElseIf MV_PAR11 == 1
		Aadd(aItemPlan,{"TOTALIZADOR","Média geral Km/L:"})
	Endif
		For _n = 1 To Len(aMExcel)
			Aadd(aItemPlan[len(aItemPlan)],aMExcel[_n])
		Next _n
		aMExcel	:=	{}
Endif
	
	
	

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()
/*
dbSelectArea("TRB")
dbCloseArea()

dbSelectArea("ORD1")
dbCloseArea()

dbSelectArea("ORD2")
dbCloseArea()
*/
dbSelectArea("BEM")
dbCloseArea("BEM")
msErase("BEM")

If MSGYESNO("Gera Planilha?")
	Aadd(aCabPlan,"Total")	//{"Total","N",14,2})
	dlgToExcel({{"ARRAY",Titulo,aCabPlan,aItemPlan}})
	//MsGetArray(A1,GetArray(aCabPlan,aItemPlan))
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Função	GetArray	

Cria um array para ser usado na integração com o Excel
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetArray(aCabPlan,aItemPlan)
Local	aArray	:=	{}

Aadd(aArray,aCabPlan)

For nAr = 1 To Len(aItemPlan)
	Aadd(aArray,aItemPlan[nAr])
Next nAr



Return(aArray)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ contPai  º Autor ³ Daniel Possamai    º Data ³  19/05/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao recursiva utilizada para retornar os tipos dos con- º±±
±±º          ³ tadores (KM ou HR) do pai do bem ou do pai da estrutura.   º±±
±±º          ³                                                            º±±
±±º          ³   Parametros:                                              º±±
±±º          ³ - cBem:          Codigo do bem                             º±±
±±º          ³ - lPaiEstrutura: Define se o tipo do contador deve ser pes-º±±
±±º          ³  					  quisado no pai da estrutura (.T.) ou no   º±±
±±º          ³                  pai imediato (.F.)                        º±±
±±º          ³   Retorno:                                                 º±±
±±º          ³ - aTpCont      : Array contendo o tipo do contador 1 e o   º±±
±±º          ³                  tipo do contador 2 respectivamente        º±±
±±º          ³                  {cTipoContador1,cTipoContador2}           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMR01                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function contPai(cBem,lPaiEstrutura)
	
	cQuery := "select ST9P.T9_CODBEM, ST9P.T9_TEMCONT " +;
					"from "+RetSqlName("STZ")+", "+RetSqlName("ST6")+", "+RetSqlName("ST9")+" ST9F, "+RetSqlName("ST9")+" ST9P " +;
					"where ST9F.T9_CODBEM = TZ_CODBEM and TZ_BEMPAI = ST9P.T9_CODBEM and ST9P.T9_CODFAMI = T6_CODFAMI " +;
					"and TZ_TIPOMOV = 'E' and ST9F.T9_CODBEM = '" + cBem + "' " 
					
	TCQUERY cQuery NEW ALIAS "BEMPAI"
  	dbSelectArea("BEMPAI")
  	dbGoTop()	
	
	If Eof()
		Return aTpCont
	Else
		cBem 	  := BEMPAI->T9_CODBEM
		aTpCont := {BEMPAI->T9_TPCONTA}//,BEMPAI->T6_TIPO2} 
		If !lPaiEstrutura .and. (BEMPAI->T9_TEMCONT == "S")
			Return aTpCont
		Endif
	Endif
	
	dbCloseArea("BEMPAI")
	aTpCont := contPai(cBem,lPaiEstrutura,@aTpCont)
	
Return aTpCont


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ VALIDPERGº Autor ³ Daniel Possamai    º Data ³ 18/05/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMR01                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg

	Local aHelp1  := {"Data inicial a ser considerada.         ","                                        ","                                        "}
	Local aHelp2  := {"Data final a ser considerada.           ","                                        ","                                        "}
	Local aHelp3  := {"Código do Centro de Custo inicial a ser ","considerado.                            ","                                        "}
	Local aHelp4  := {"Código do Centro de Custo final a ser   ","considerado.                            ","                                        "}
	Local aHelp5  := {"Código do Bem inicial a ser considerado.","                                        ","                                        "}
	Local aHelp6  := {"Código do Bem final a ser considerado.  ","                                        ","                                        "}
	Local aHelp7  := {"Código do Tipo Modelo inicial do Bem.   ","                                        ","                                        "}
	Local aHelp8  := {"Código do Tipo Modelo final do Bem.     ","                                        ","                                        "}
	Local aHelp9  := {"Código da Família inicial do Bem.       ","                                        ","                                        "}
	Local aHelp10 := {"Código da Família final do Bem.         ","                                        ","                                        "}

	PutSx1( cPerg, "01","Do Periodo (data) ? ","Do Periodo (data) ? ","Do Periodo (data) ? ","mv_ch1","D",8,0,0,"G","!Empty(mv_par01)","","","",;
						"mv_par01","","","","","","","","","","","","","","","","",aHelp1,aHelp1,aHelp1)
	PutSx1( cPerg, "02","Ate o Periodo(data)?","Ate o Periodo(data)?","Ate o Periodo(data)?","mv_ch2","D",8,0,0,"G","!Empty(mv_par02)","","","",;
						"mv_par02","","","","","","","","","","","","","","","","",aHelp2,aHelp2,aHelp2)
	PutSx1( cPerg, "03","Do Centro de Custo ?","Do Centro de Custo ?","Do Centro de Custo ?","mv_ch3","C",9,0,0,"G","","SI3","","",;
						"mv_par03","","","","","","","","","","","","","","","","",aHelp3,aHelp3,aHelp3)
	PutSx1( cPerg, "04","Ate Centro de Custo?","Ate Centro de Custo?","Ate Centro de Custo?","mv_ch4","C",9,0,0,"G","","SI3","","",;
						"mv_par04","","","","","","","","","","","","","","","","",aHelp4,aHelp4,aHelp4) 
	PutSx1( cPerg, "05","Do Bem ?            ","Do Bem ?            ","Do Bem ?            ","mv_ch5","C",16,0,0,"G","","ST9","","",;
						"mv_par05","","","","","","","","","","","","","","","","",aHelp5,aHelp5,aHelp5) 
	PutSx1( cPerg, "06","Ate Bem ?           ","Ate Bem ?           ","Ate Bem ?           ","mv_ch6","C",16,0,0,"G","","ST9","","",;
						"mv_par06","","","","","","","","","","","","","","","","",aHelp6,aHelp6,aHelp6)
	PutSx1( cPerg, "07","Do Tipo Modelo ?    ","Do Tipo Modelo ?    ","Do Tipo Modelo ?    ","mv_ch7","C",10,0,0,"G","","TQR","","",;
						"mv_par07","","","","","","","","","","","","","","","","",aHelp7,aHelp7,aHelp7)                                                                                                                                                         
	PutSx1( cPerg, "08","Ate Tipo Modelo ?   ","Ate Tipo Modelo ?   ","Ate Tipo Modelo ?   ","mv_ch8","C",10,0,0,"G","","TQR","","",;
						"mv_par08","","","","","","","","","","","","","","","","",aHelp8,aHelp8,aHelp8)                                                                                                                                                         
	PutSx1( cPerg, "09","Da Operação? ","Da Operação ? ","Da Operação ? ","mv_ch9","C",3,0,0,"G","","TSZ","","",;
						"mv_par09","","","","","","","","","","","","","","","","",aHelp9,aHelp9,aHelp9)
	PutSx1( cPerg, "10","Ate a Operação ?","Ate a Operação ?","Ate a Operação ?","mv_ch10","C",3,0,0,"G","","TSZ","","",;
						"mv_par10","","","","","","","","","","","","","","","","",aHelp10,aHelp10,aHelp10)
	PutSx1( cPerg, "11","Km/L ou Total Geral?","Km/L ou Total Geral?","Km/L ou Total Geral?","mv_ch11","C",1,0,1,"C","","","","",;
						"mv_par11","Km/L","Km/L","Km/L","","Tot Geral","Tot Geral","Tot Geral","","","","","","","","","",aHelp10,aHelp10,aHelp10)
Return

