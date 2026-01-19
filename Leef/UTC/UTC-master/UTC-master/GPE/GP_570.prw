#INCLUDE "GPEM570.CH"
#INCLUDE "report.ch"

#DEFINE cPERG 'GPM570' 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM570  ³ Autor ³Pedro Eloy                          ³ Data ³ 10/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio da DIRF                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM570()                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Requisito         ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Bruno Nunes ³20/01/14³ M12RH01_001943_01 ³ Unificacao da DIRF da versao 11 com      ³±±
±±³            ³        ³                   ³ a fase 4                                 ³±±
±±³Christiane V³29/04/14³        TPJZJ8     ³ Réplicas P11 para P12                    ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function GP_570()
Local oReport		:= Nil 
Private cAlias		:= "SRL"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ mv_par01        //  Filial  De                                ³
//³ mv_par02        //  Filial  Ate                               ³
//³ mv_par03        //  C.G.C. De                                 ³
//³ mv_par04        //  C.G.C. Ate                                ³
//³ mv_par05        //  Matricula De                              ³
//³ mv_par06        //  Matricula Ate                             ³
//³ mv_par07        //  Apenas com I.R.                           ³
//³ mv_par08        //  Nome De                                   ³
//³ mv_par09        //  Nome Ate                                  ³
//³ mv_par10        //  Apenas Valores negativos                  ³
//³ mv_par11        //  Ano de Competencia                        ³
//³ mv_par12        //  Rendimentos acima de?                     ³
//³ mv_par13        //  Imprime Complementares?                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()
oReport:PrintDialog()	

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM570   ºAutor  ³Equipe - RH         º Data ³  10/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()
Local oReport 
Local oSection1,oSection2
Local cDesc		:= STR0008  //"RELA€O DA D.I.R.F. ANUAL "
Local aOrd      := {STR0004,STR0005,STR0028} //"Matricula"###"C.G.C"###"Nome"
Local oBreakCC

Pergunte(cPERG, .F.)

DEFINE REPORT oReport NAME "GPEM570" TITLE (OemToAnsi(STR0008) + " "+Strzero(MV_PAR11,4)) PARAMETER cPERG ACTION {|oReport| M570Imp(oReport)}   DESCRIPTION OemtoAnsi(STR0044) TOTAL IN COLUMN	
	DEFINE SECTION o1SRL OF oReport TITLE OemToAnsi(STR0045) ORDERS aOrd TABLE "SRL" 
		o1SRL:SetLineStyle()	// Impressao da descricao e conteudo do campo na mesma linha

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ oSection1 = usado para montar o cabeçalho do relatorio           ³
		//³ "Codigo de Retencao :"###"CPF : "###"Nome :"                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE CELL NAME "RL_CODRET" 	OF o1SRL TITLE STR0024 
		DEFINE CELL NAME "RL_CPFCGC" 	OF o1SRL TITLE STR0025
		DEFINE CELL NAME "RL_BENEFIC" 	OF o1SRL TITLE STR0026
		DEFINE CELL NAME "RL_MAT" 		OF o1SRL 
		DEFINE CELL NAME "RL_FILIAL"	OF o1SRL 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ oSection2 = usado para fazer a segunda quebra no relatorio, tabela SR4          ³
	//³ " Mes       Moeda    Rend. Tributavel             Deducoes       Imposto Retido"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE SECTION o2SRL OF oReport TITLE OemToAnsi(STR0046) ORDERS aOrd TABLE "SRL" TOTAL IN COLUMN
		DEFINE CELL NAME "MES" 		OF o2SRL 	TITLE STR0032       SIZE 10
		DEFINE CELL NAME "MOEDA" 	OF o2SRL 	TITLE STR0033		SIZE 10	BLOCK {|| STR0030 }
		DEFINE CELL NAME "RENDA" 	OF o2SRL 	TITLE STR0034		SIZE 12 ALIGN RIGHT PICTURE "@E 9,999,999.99"
		DEFINE CELL NAME "DEDUCAO" 	OF o2SRL 	TITLE STR0035		SIZE 12	ALIGN RIGHT PICTURE "@E 9,999,999.99"
		DEFINE CELL NAME "RETIDO" 	OF o2SRL 	TITLE STR0036		SIZE 12	ALIGN RIGHT PICTURE "@E 9,999,999.99"
		DEFINE CELL NAME "RATEIO" 	OF o2SRL 	TITLE STR0057       SIZE 100 ALIGN LEFT
		
		o2SRL:SetHeaderBreak(.T.)
		o2SRL:SetHeaderSection(.T.)		
		
	DEFINE SECTION o3SRL OF oReport TITLE "TESTE" ORDERS aOrd TABLE "SRL" TOTAL IN COLUMN
		DEFINE CELL NAME "IDCMPL"	OF o3SRL TITLE STR0053		 SIZE 10  											//"Complemento RRA"
		DEFINE CELL NAME "DESC"		OF o3SRL TITLE STR0052		 SIZE 30  											//"Descrição"
		DEFINE CELL NAME "RENDRRA"	OF o3SRL TITLE STR0034		 SIZE 11 ALIGN RIGHT   		PICTURE "@E 999,999.99" //"Rend. Tributavel"
		DEFINE CELL NAME "PREVRRA"	OF o3SRL TITLE STR0051		 SIZE 11 ALIGN RIGHT   		PICTURE "@E 999,999.99" //"Contrib. Previdencia"
		DEFINE CELL NAME "JUSRRA"	OF o3SRL TITLE STR0054	 	 SIZE 11 ALIGN RIGHT   		PICTURE "@E 999,999.99" //"Desp. Judiciais"
		DEFINE CELL NAME "PENSRRA"	OF o3SRL TITLE STR0055	   	 SIZE 11 ALIGN RIGHT   		PICTURE "@E 999,999.99" //"Pensão"
		DEFINE CELL NAME "IMPRRA"	OF o3SRL TITLE STR0036		 SIZE 11 ALIGN RIGHT   		PICTURE "@E 999,999.99" //"Imposto Retido"
		DEFINE CELL NAME "RENDISEN"	OF o3SRL TITLE STR0056		 SIZE 11 ALIGN RIGHT   		PICTURE "@E 999,999.99" //"Rendimentos Isentos"
		
		o3SRL:SetHeaderBreak(.T.)
		o3SRL:SetHeaderSection(.T.)		

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM570   ºAutor  ³Microsiga           º Data ³  11/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function M570Imp(oReport)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Declaracao de variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oSection1 	:= oReport:Section(1) //Objeto
Local oSection2 	:= oReport:Section(2) //Objeto
Local oSection3 	:= oReport:Section(3) //Objeto
Local oBreakCc		:= Nil				  //Objeto
Local aDirfv[13,3]
Local aArea 		:= GetArea()
Local lValorIR		:= .F.
Local lFirst		:= .T. 
Local M				:= 1
Local n				:= 1
Local nFunc 		:= 0
Local cInicio		:= '' 
Local cFim			:= ''
Local cIndCond		:= ''
Local cFor			:= ''
Local cArqNtx		:= ''
Local oMsnTitle		:= Nil
Local oBreakFil		:= Nil
Local nValRend 		:= 0
Local nRenda    	:= 0  
Local nDeducao  	:= 0 
Local nRetido   	:= 0
Local nI        	:= 0
Local nPos			:= 0	
Local lRateio   	:= IIF(mv_par13 == 1,.T.,.F.)
Local lImpLin		:= .F.
Local cRateio   	:= ""
Local cRateio1  	:= ""
Local aRateio   	:= {} 
Local aRatRRA		:= {}
Local aValRRA		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de Acesso do Usuario                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAcessaSRL	:= &( " { || " + ChkRH( "GPEM570" , "SRL" , "2" ) + " } " )
Local cAcessaSR4	:= &( " { || " + ChkRH( "GPEM570" , "SR4" , "2" ) + " } " )
Local nOrdem		:= oSection1:GetOrder()
Local cOrdem		:= ""
Local aMes   := { STR0010,STR0011,STR0012,STR0013,STR0014,STR0015,; 	//"Janeiro  "###"Fevereiro"###"Marco    "###"Abril    "###"Maio     "###"Junho    "
				  STR0016,STR0017,STR0018,STR0019,STR0020,STR0021,; 	//"Julho    "###"Agosto   "###"Setembro "###"Outubro  "###"Novembro "###"Dezembro "
				  STR0022}                               				//"13o.Sal. "

Private cAnox	:= Strzero(MV_PAR11,4)

dbSelectArea( "SRL" )
If nOrdem == 1
	oBreakCc 	:= TRBreak():New(oSection1,{|| (cAlias)->(RL_FILIAL + RL_MAT) },,.F.,,.f.) 				// quebra por Matricula 
ElseIf nOrdem == 2
	oBreakCc 	:= TRBreak():New(oSection1,{|| (cAlias)->(RL_FILIAL + RL_CPFCGC) },,.F.,,.f.)			// quebra por CPF/CNPJ  
ElseIf nOrdem == 3
	oBreakCc 	:= TRBreak():New(oSection1,{|| (cAlias)->(RL_FILIAL + RL_BENEFIC)},,.F.,,.f.) 			// quebra por Beneficiario 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ mv_par01        //  Filial  De                                ³
//³ mv_par02        //  Filial  Ate                               ³
//³ mv_par03        //  C.G.C. De                                 ³
//³ mv_par04        //  C.G.C. Ate                                ³
//³ mv_par05        //  Matricula De                              ³
//³ mv_par06        //  Matricula Ate                             ³
//³ mv_par07        //  Apenas com I.R.                           ³
//³ mv_par08        //  Nome De                                   ³
//³ mv_par09        //  Nome Ate                                  ³
//³ mv_par10        //  Apenas Valores negativos                  ³
//³ mv_par11        //  Ano de Competencia                        ³
//³ mv_par12        //  Rendimentos acima de?                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilDe 		:= MV_PAR01
cFilAte		:= MV_PAR02
cCGCDe 		:= MV_PAR03
cCGCAte		:= MV_PAR04
cMatDe		:= MV_PAR05
cMatAte		:= MV_PAR06
nApenasIr	:= MV_PAR07 
cNomeDe		:= MV_PAR08
cNomeAte	:= MV_PAR09
nApValNeg	:= MV_PAR10
nAnoComp	:= MV_PAR11  
nValAcima	:= MV_PAR12

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr("GPM570")
cAlias	:= GetNextAlias()

oSection1:BeginQuery()

If cMatDe < "888888"
	If __cUserId $ "000076*000072*000066"
       msgalert("Faixa de Matriculas Invalidas use De 900000 ate 999999")
       Return
    Endif   
Endif

If nOrdem == 1
	cOrdem += "%RL_FILIAL , RL_MAT%"
ElseIf nOrdem == 2
	cOrdem += "%RL_FILIAL , RL_CGCFONT , RL_CODRET , RL_TIPOFJ , RL_CPFCGC%"
ElseIf nOrdem == 3
	cOrdem += "%RL_FILIAL , RL_BENEFIC%"
Endif

BeginSql alias cAlias

SELECT SRL.*
FROM %table:SRL% SRL 
WHERE	SRL.RL_FILIAL 	>= %exp:cFilDe% AND SRL.RL_FILIAL		<= %exp:cFilAte% AND
		SRL.RL_CGCFONT 	>= %exp:cCGCDe% AND SRL.RL_CGCFONT	<= %exp:cCGCAte% AND
		SRL.RL_MAT		>= %exp:cMatDe% AND SRL.RL_MAT		<= %exp:cMatAte% AND
		SRL.RL_BENEFIC	>= %exp:cNomeDe% AND SRL.RL_BENEFIC	<= %exp:cNomeAte% AND	
	  	SRL.%notDel%   
		ORDER BY %exp:cOrdem%
EndSql
oSection1:EndQuery()

cFilAnterior := Replicate("!", FWGETTAMFILIAL)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o total da regua da tela de processamento do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAlias)->(dbSelectArea(cAlias))
oReport:SetMeter((cAlias)->(RecCount()))
(cAlias)->(dbGotop())  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Iniciando a oSection 1 com o Init()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Init()

While !EOF()
	lImpLin	:= .F. 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua Processamento                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incrementa a régua da tela de processamento do relatório     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	oReport:IncMeter()
                                 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuário cancelou a impressão do relatorio      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oReport:Cancel()
		Exit
	EndIf      

	If (cAlias)->RL_FILIAL # cFilAnterior
		cFilAnterior := (cAlias)->RL_FILIAL
	Endif

	dbSelectArea(cAlias)
	cChave := (cAlias)->(RL_FILIAL + RL_MAT)
	While !Eof() .And. (cAlias)->(RL_FILIAL + RL_MAT) = cChave
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca Informacoes de Rateio                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRateio
			aRateio := {}
			aRatRRA	:= {}
			aRatRRA := GM570Rat( (cAlias)->RL_FILIAL, cAnox, (cAlias)->RL_CPFCGC, "1889" )
	       	aRateio := GM570Rat( (cAlias)->RL_FILIAL, cAnox, (cAlias)->RL_CPFCGC, (cAlias)->RL_CODRET )
	  	EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste controle de acessos e filiais validas               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !((cAlias)->RL_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRL)
			dbSelectArea(cAlias)
			(cAlias)->( DbSkip() )
			Loop
		EndIf

		For M := 1 to 13
			For N:= 1 TO 3
				aDirfv[M,N] := 000000000000.00
			Next N
		Next M

		lValorIr 	:= .F.
		lNegativo   := .F.
		nTemVl		:= 0
		nValRend	:= 0
		aValRRA 	:= {}
		
		dbSelectArea("SR4")
		dbSeek( (cAlias)->(RL_FILIAL+RL_MAT+RL_CPFCGC+RL_CODRET) ) 		//+ cAnox )
		While !Eof() .And. (cAlias)->(RL_FILIAL+RL_MAT+RL_CPFCGC+RL_CODRET+RL_PAIS+RL_NIFEX) == ;
							    SR4->(R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_PAIS+R4_NIFEX) 
			If SR4->R4_ANO <> cAnox
				SR4->( dbSkip() )
				Loop	
			Endif

	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Consiste controle de acessos                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(SR4->R4_FILIAL $ fValidFil()) .Or. !Eval( cAcessaSR4 )
				dbSelectArea("SR4")
				SR4->( dbSkip() )
				Loop
			EndIf
			
		    If Len(Alltrim(SR4->R4_TIPOREN)) == 1
	        	If Alltrim(SR4->R4_TIPOREN) $ 'AxBxCxDxJxKxLxTxM'
					nMes   := Val(SR4->R4_MES)
					If Alltrim(SR4->R4_TIPOREN) $ 'AxJ'
						nElem  := 1
						nMes   := If (Alltrim(SR4->R4_TIPOREN) = "A",Val(SR4->R4_MES),13)
	                Elseif Alltrim(SR4->R4_TIPOREN) $ 'BxCxKxTxM'
						nElem  := 2
						nMes   := If (Alltrim(SR4->R4_tiporen) # "K",Val(SR4->R4_MES),13)
					Elseif Alltrim(SR4->R4_TIPOREN) $ 'DxL'
						nElem  := 3
						nMes   := If (Alltrim(SR4->R4_TIPOREN) # "L",Val(SR4->R4_MES),13)
	 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Seta Variavel que tem IR                                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Alltrim(SR4->R4_TIPOREN) == 'D'
							lValorIR := .T.						
						Endif	
					Endif
	
					nMesUf := Val(SR4->R4_MES)
					aDirfv[nMes,nElem] +=  SR4->R4_VALOR
					nTemVl	+=  SR4->R4_VALOR
	
					If nElem == 1
						nValRend += SR4->R4_VALOR
					EndIf		
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se Tem Valores Negativos                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SR4->R4_VALOR < 0.00
						lNegativo := .T.
					Endif
				EndIf			
			ElseIf Len(Alltrim(SR4->R4_TIPOREN)) == 2            
				nMes := 13
				If Alltrim(SR4->R4_TIPOREN) $ 'B1xC1xK1xT1xM1'
					nElem  := 2
			    EndIf
				nMesUf := 13
				If Alltrim(SR4->R4_TIPOREN) $ "O1*Q1*C3"
					nMes   := Val(SR4->R4_MES)
					nMesUf := Val(SR4->R4_MES)
					If Alltrim(SR4->R4_TIPOREN) == "O1"
						nElem  := 1
					ElseIf Alltrim(SR4->R4_TIPOREN) == "C3"
						nElem  := 2
					Else
						nElem  := 3
					EndIf
				EndIf
				aDirfv[nMes,nElem] +=  SR4->R4_VALOR
				nTemVl	+=  SR4->R4_VALOR
				If nElem == 1
					nValRend += SR4->R4_VALOR
				EndIf
				
				If ( nPos := aScan( aValRRA, { |x| x[1] == SR4->R4_IDCMPL } ) ) == 0
					aAdd(aValRRA,{SR4->R4_IDCMPL , fDesc("RF1", SR4->R4_IDCMPL     , "RF1_DESC"), 0 , 0 , 0 , 0 , 0 , 0 })
					nPos := Len(aValRRA)
				EndIf
				If AllTrim(SR4->R4_TIPOREN) == 'A1'
					aValRRA[nPos,03] += SR4->R4_VALOR
				ElseIf AllTrim(SR4->R4_TIPOREN) == 'B2'
					aValRRA[nPos,04] += SR4->R4_VALOR
				ElseIf AllTrim(SR4->R4_TIPOREN) == 'B3'
					aValRRA[nPos,05] += SR4->R4_VALOR
				ElseIf AllTrim(SR4->R4_TIPOREN) == 'C2'
					aValRRA[nPos,06] += SR4->R4_VALOR
				ElseIf AllTrim(SR4->R4_TIPOREN) == 'D2'
					aValRRA[nPos,07] += SR4->R4_VALOR
				ElseIf AllTrim(SR4->R4_TIPOREN) == 'I1'
					aValRRA[nPos,08] += SR4->R4_VALOR
				EndIf

			Endif
				
			dbSkip()
		Enddo

		If nValRend < nValAcima .and. nApValNeg # 1
			(cAlias)->( DbSkip() )
			Loop
		EndIf

		If nTemVl == 0   // se houver valor, dezpreza o funcionario
			dbSelectArea(cAlias)
			dbSkip()
			loop
		Endif

		If nApValNeg # 1 .or. (nApValNeg==1 .And. lNegativo )
			If nApenasIr # 1  .Or. (nApenasIr == 1  .And. lValorIr) 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao do Cabecalho do Funcionario                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cAlias)->RL_TIPOFJ == "1"
	 				oSection1:Cell("RL_CPFCGC"):SetTitle(STR0025)	// "CPF : " - Muda o nome do titulo da celula
				ElseIf  (cAlias)->RL_TipoFJ == "2"
					oSection1:Cell("RL_CPFCGC"):SetTitle(STR0027)	//  "CGC : " - Muda o nome do titulo da celula
				Endif

				oSection1:Cell("RL_CODRET"):SetBlock({|| (cAlias)->RL_CODRET 	})
				oSection1:Cell("RL_CPFCGC"):SetBlock({|| (cAlias)->RL_CPFCGC 	})
				oSection1:Cell("RL_BENEFIC"):SetBlock({||(cAlias)->RL_BENEFIC 	})
				oSection1:Cell("RL_MAT"):Disable()
				oSection1:Cell("RL_FILIAL"):Disable()
 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz a impressao da oSection1 ou seja do cabeçalho.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSection1:PrintLine()
				lImpLin	:= .T.
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao dos Valores                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSection2:Init()
				nRenda   := 0
				nDeducao := 0
				nRetido  := 0
				For M := 1 to 13
					oSection2:Cell("MES"):SetBlock({|| 		aMes[M] 	})	// Contem os Meses
					oSection2:Cell("RENDA"):SetBlock({||	aDirfv[M,1]	})	// Valor dos Rent.Tributavel
					oSection2:Cell("DEDUCAO"):SetBlock({|| 	aDirfv[M,2]	})	// Valores Deduçoes
					oSection2:Cell("RETIDO"):SetBlock({|| 	aDirfv[M,3]	})	// Valores Imposto Retido
					oSection2:Cell("RATEIO"):Disable()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Incrementa Totalizadores                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nRenda   += aDirfv[M,1]
					nDeducao += aDirfv[M,2]
					nRetido  += aDirfv[M,3]
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Impressao da oSection2 ou seja do corpo do relatorio.        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oSection2:PrintLine()
				Next M

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos totalizadores                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSection2:Cell("MES"):SetBlock({|| STR0043 })
				oSection2:Cell("RENDA"):SetBlock({|| nRenda })
				oSection2:Cell("DEDUCAO"):SetBlock({|| 	nDeducao })	
				oSection2:Cell("RETIDO"):SetBlock({|| nRetido })
	
				oSection2:PrintLine()
				oSection2:Finish()				
				oReport:SkipLine()
				
				If Len(aValRRA) > 0
					oSection3:Init()
					For nPos := 1 to Len(aValRRA)
						oSection3:Cell("IDCMPL"):SetBlock({|| aValRRA[nPos,01]})
						oSection3:Cell("DESC"):SetBlock({|| aValRRA[nPos,02]})
						oSection3:Cell("RENDRRA"):SetBlock({|| aValRRA[nPos,03]})
						oSection3:Cell("PREVRRA"):SetBlock({|| aValRRA[nPos,04]})
						oSection3:Cell("JUSRRA"):SetBlock({|| aValRRA[nPos,05]})
						oSection3:Cell("PENSRRA"):SetBlock({|| aValRRA[nPos,06]})
						oSection3:Cell("IMPRRA"):SetBlock({|| aValRRA[nPos,07]})
						oSection3:Cell("RENDISEN"):SetBlock({|| aValRRA[nPos,08]})
						
						oSection3:PrintLine()				
					Next nPos
					oSection3:Finish()
					oReport:SkipLine()
				EndIf				
			Endif
    	Endif
		dbSelectArea(cAlias)
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprimir detalhes do rateio Assistencia Medica e Odontologica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRateio .and. lImpLin
		
		oReport:SkipLine()
		oSection2:Init()
		oSection2:Cell("MES"):Disable()
		oSection2:Cell("MOEDA"):Disable()
		oSection2:Cell("RENDA"):Disable()
		oSection2:Cell("DEDUCAO"):Disable()
		oSection2:Cell("RETIDO"):Disable()				
		oSection2:Cell("RATEIO"):Enable()
		
		For nI := 1 To Len(aRateio)
			cRateio  := ""
			cRateio1 := ""
			cRateio  := PADR( SubStr( aRateio[nI][1],1,53 ) ,53 ) + Space(10) + "Valor: " + ;
							 AllTrim( aRateio[nI][2] )
			cRateio1 := Space(10) + SubStr(aRateio[nI][1],56,112)
			oSection2:Cell("RATEIO"):SetBlock({|| cRateio })
			oSection2:PrintLine()
			If !Empty(cRateio1)
				oSection2:Cell("RATEIO"):SetBlock({|| cRateio1 })
				oSection2:PrintLine()
			EndIf																									
		Next nI
		
		For nI := 1 to Len(aRatRRA)
			cRateio  := ""
			cRateio1 := ""
			cRateio  := PADR( SubStr( aRatRRA[nI][1],1,53 ) ,53 ) + Space(10) + "Valor: " + ;
							 AllTrim( aRatRRA[nI][2] )
			cRateio1 := Space(10) + SubStr(aRatRRA[nI][1],56,112)
			oSection2:Cell("RATEIO"):SetBlock({|| cRateio })
			oSection2:PrintLine()
			If !Empty(cRateio1)
				oSection2:Cell("RATEIO"):SetBlock({|| cRateio1 })
				oSection2:PrintLine()
			EndIf
		Next nI
				
		oSection2:Finish()	
		
		oSection2:Cell("MES"):Enable()
		oSection2:Cell("MOEDA"):Enable()	
		oSection2:Cell("RENDA"):Enable()
		oSection2:Cell("DEDUCAO"):Enable()
		oSection2:Cell("RETIDO"):Enable()	
	EndIf
	
	If lImpLin
		oReport:SkipLine()
		oReport:Thinline()
	EndIf		
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza impressao inicializada pelo metodo Init             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:Finish()
oSection1:Finish()

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GM570Rat  ºAutor  ³Alessandro Santos   º Data ³  18/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca as informacoes de Rateio Assistencia Medica e Odonto  º±±
±±º          ³logica do funcionario.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GM570Rat ( cFil, cAno, cCPFCGC, cCODRET )
Local aDados := {}
Local nCont	 := 0
Local nPos	 := 0
Local aAreaRCS := RCS->(GetArea())

dbSelectArea( "RCS" )
dbSetOrder( 3 )
dbSeek( cFil + cAno + cCPFCGC + cCodRet )
While RCS->( !Eof() ) .AND. RCS->RCS_ANO == cAno .AND. RCS->RCS_CPFBEN == cCPFCGC .AND.;
	RCS->RCS_CODRET == cCODRET 
 	
	If ( nPos := aScan( aDados, { |aDados| aDados[3] == RCS->RCS_OUTROS .And. aDados[4] == AllTrim(RCS->RCS_CPFCGC)  } ) ) == 0 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona Informacoes do rateio                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aDados,{IIF( AllTrim( RCS->RCS_DESCRI ) == "ASSISTENCIA MEDICA","ASSISTENCIA MEDICA TITULAR",;
					RCS->RCS_DESCRI ), RCS->RCS_VALOR, RCS->RCS_OUTROS, AllTrim(RCS->RCS_CPFCGC) })
	Else
		aDados[nPos, 2] += RCS->RCS_VALOR
	EndIf

    RCS->( dbSkip() )
EndDo

For nCont := 1 To Len(aDados)
	aDados[nCont, 2] := Transform( aDados[nCont, 2], "@R 999,999,999.99" )
Next nCont

RestArea(aAreaRCS)
Return(aDados)