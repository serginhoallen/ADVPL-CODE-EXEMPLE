#Include "Totvs.Ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOR020  ³ Autor ³ Gregory Araujo        ³ Data ³27/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de exibicao visual das pergutnas da rotina          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_ECOR020()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico E-CORE                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOR020()
	
	Local cAliasAKD	:= GetNextAlias()
	Local cPerg	 	:= PadR("ECOR020", Len(SX1->X1_GRUPO))
	Local cMoeda		:= ""
	Private aMonths	:= {}
	Private oReport	:= Nil
	Private oSecti1	:= Nil
	Private oBreak
	private oFunction

	//CriaSx1(cPerg)
	
	
	
	/*Sintaxe: TReport():New(cNome,cTitulo,cPerguntas,bBlocoCodigo,cDescricao)*/
	aMonths := {	{"JAN", "Jan"},{"FEV", "Fev"},{"MAR", "Mar"},{"ABR", "Abr"},;
					{"MAI", "Mai"},{"JUN", "Jun"},{"JUL", "Jul"},{"AGO", "Ago"},;
					{"SET", "Set"},{"OUT", "Out"},{"NOV", "Nov"},{"DEZ", "Dez"},;
					{"TOT", "Tot"}}
	
	If Pergunte(cPerg,.T.) //Se houve a confirmação da pergunta
		
		If MV_PAR17 = 1
			cMoeda := "Valores em (R$) Real"
		ElseIf MV_PAR17 = 2
			cMoeda := "Valores em ($) Dólar"
		ElseIf MV_PAR17 = 3
			cMoeda := "Valores em UFIR"
		ElseIf MV_PAR17 = 4
			cMoeda := "Valores em (€) Euro"
		ElseIf MV_PAR17 = 5
			cMoeda := "Valores em (¥) Iene"
		EndIf
	
		oReport := TReport():New('Relatorio',"Relatório PCO - Realizado Mensal.    " +" Ano: "+ MV_PAR01 + "     " +cMoeda ,cPerg,{|oReport| ReportPrint(oReport)},"Relatório PCO - Realizado Mensal.")
		
		oReport:SetLandScape()
		oReport:SetTotalInLine(.F.)	//define se totalizadores serão em linha ou colunas
		
		oReport:PrintDialog()
		
	EndIf
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R020EXEC ³ Autor ³Gregory Araujo         ³ Data ³28/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de filtro dos dados para relatorio PCO               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R020EXEC()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico E-CORE                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)

	local cAliasAKD := getNextAlias()
	local cAliasAK5 := getNextAlias()
	Local aEmpresas	:= {}
	Local aMonth		:= {}
	Local aYear		:= {}
	Local aLines		:= {}
	Local cConta		:= ""
	Local cDesc		:= ""
	Local cQuery		:= ""
	Local cOrcEorF	:= ""
	Local cAK5Alias	:= GetNextAlias()
	Local cAKDAlias	:= GetNextAlias()
	Local nI			:= 0
	Local nEmp		:= 0
	Local nOrc		:= 0
	Local nReal		:= 0
	Local nValVari	:= 0
	Local nPercVari	:= 0                 
	
	//Variaveis de tratamento Consolidado
	Local nAK5		:= 0
   	Local nAKD		:= 0
   	Local cAK5		:= ""
   	Local cAKD		:= ""  	
   	Local aAK5		:= {}
   	Local aAKD		:= {}
   	Local cEmpAtu	:= ""
   	Local cFilAtu	:= ""
   	
	If MV_PAR18 = 1

		DbSelectArea("SM0")
		DbGoTop()

		cEmpAtu := cEmpAnt //variável auxiliar de empresa
		cFilAtu := cFilAnt //variável auxiliar de filial

		While !Eof() //busca por todas as empresas

			If aScan(aEmpresas, SM0->M0_CODIGO ) = 0 //verifica se já não passou por esta empresa

				aAdd(aEmpresas, {SM0->M0_CODIGO,SM0->M0_FILIAL }) //guarda para verificação

				cEmpAnt	:= SM0->M0_CODIGO
				cFilAnt	:= SM0->M0_FILIAL

				cAK5 := RetSqlName("AK5")
				If aScan(aAK5, cAK5) = 0
					aAdd(aAK5, cAK5)
				EndIf

				cAKD := RetSqlName("AKD")
				If aScan(aAKD, cAKD) = 0
					aAdd(aAKD, cAKD)
				EndIf

			EndIf

			DbSelectArea("SM0")
			DbSkip()

		EndDo
		
		cEmpAnt := cEmpAtu //retorna empresa original
		cFilAnt := cFilAtu //retorna filial original

	Else

		aAdd( aAK5, RetSqlName( "AK5" ) )
		aAdd( aAKD, RetSqlName( "AKD" ) )
		
	EndIf

	cQuery := ""
	
	For nAk5 := 1 to Len(aAK5)

		cQuery += " SELECT AK5_CODIGO,"
		cQuery += "        AK5_DESCRI"
		cQuery += " FROM " + aAK5[nAK5]
		cQuery += " WHERE   AK5_CODIGO BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03+ "'"
		cQuery += " AND     D_E_L_E_T_ = ' '"

		If nAk5 < Len(aAK5)
			cQuery += " UNION "
		EndIf
		
		cQuery += " ORDER BY AK5_CODIGO "
		
	Next nAk5

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAK5Alias,.T.,.T. )
	dbSelectArea( cAK5Alias )
	
	Count to nRec
	oReport:SetMeter(nRec)
	oReport:SetMsgPrint("Buscando Registros de Contas ")
	
	( cAK5Alias )->( dbGoTop() )

	If ( cAK5Alias )->( !EoF() )

		While (cAK5Alias)->(!EoF())
			oReport:IncMeter(1)
			

			cConta	:=	( cAK5Alias )->AK5_CODIGO
			cDesc	:=	( cAK5Alias )->AK5_DESCRI

			cQuery := ""
			For nAKD := 1 to Len(aAKD)

				cQuery += " SELECT AKD.AKD_CO,"
	 			cQuery += "        MONTH(AKD.AKD_DATA) MONTH,"
	 			cQuery += "        AKD.AKD_TPSALD,"
	 			cQuery += "        AKD.AKD_CODPLA,"
	 			cQuery += "        AKD.AKD_VALOR1"
	 			cQuery += " FROM " + aAKD[nAKD] + " AKD "
	 			cQuery += " WHERE    AKD.AKD_FILIAL = '" + xFilial("AKD")  + "'"
				cQuery += " AND      YEAR(AKD.AKD_DATA) = '" + MV_PAR01 + "'"
				cQuery += " AND      AKD.AKD_CO = '" + cConta + "'"
				cQuery += " AND      AKD.AKD_CC    BETWEEN '"	+ MV_PAR04 + "' AND '" + MV_PAR05 + "'"
				cQuery += " AND      AKD.AKD_ITCTB BETWEEN '"	+ MV_PAR06 + "' AND '" + MV_PAR07 + "'"
				cQuery += " AND      AKD.AKD_ENT06 BETWEEN '"	+ MV_PAR08 + "' AND '" + MV_PAR09 + "'"
				cQuery += " AND      AKD.AKD_ENT07 BETWEEN '"	+ MV_PAR10 + "' AND '" + MV_PAR11 + "'"
				cQuery += " AND      AKD.AKD_ENT08 BETWEEN '"	+ MV_PAR12 + "' AND '" + MV_PAR13 + "'"
				cQuery += " AND      AKD.AKD_ENT09 BETWEEN '"	+ MV_PAR14 + "' AND '" + MV_PAR15 + "'"
				cQuery += " AND      AKD.D_E_L_E_T_ = ' '"

				If nAKD < Len(aAKD)
					cQuery += " UNION "
				EndIf

			Next nAKD

			cQuery += " ORDER BY MONTH(AKD.AKD_DATA) "

			cQuery		:= ChangeQuery( cQuery )
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAKDAlias,.T.,.T. )

			( cAKDAlias )->( dbGoTop() )
			If ( cAKDAlias )->( !EoF() )

				cMes := ( cAKDAlias )->MONTH

				While ( cAKDAlias )->( !EoF() )

					If MV_PAR16 = 1 //ECONÔMICO
						cOrcEorF := "OE"
					ElseIf MV_PAR16 = 2 //FINANCEIRO
						cOrcEorF := "OF"
					EndIf  //Mv_PAR16

					//Orçado
					If ( cAKDAlias )->AKD_TPSALD = cOrcEorF
						nOrc += ( cAKDAlias )->AKD_VALOR1
					EndIf

					//Realizado
					If( (cAKDAlias)->AKD_CODPLA = MV_PAR01+cOrcEorF ) .AND. ( (cAKDAlias)->AKD_TPSALD $ "RE/EM/PR" )
						nReal += ( cAKDAlias )->AKD_VALOR1
					EndIf

					(cAKDAlias)->(dbSkip())

					If cMes <> (cAKDAlias)->MONTH //Mudança de mês

						nValVari	:= nOrc - nReal 			// valor de variação
						nPercVari	:= nReal / (nOrc / 100)	// porcentagem de variação (gasto)

						//Conversão de moedas
						nOrc	:= xMoeda(nOrc	,1,MV_PAR17, dDataBase)
						nReal	:= xMoeda(nReal	,1,MV_PAR17, dDataBase)
						nValVari	:= xMoeda(nValVari		,1,MV_PAR17, dDataBase)
						nPercVari	:= xMoeda(nPercVari	,1,MV_PAR17, dDataBase)

						//Monta o ano
						aAdd(aYear, {cMes, nOrc, nReal, nValVari, nPercVari} )

						nOrc	:=	0
						nReal	:= 0
						cMes	:= (cAKDAlias)->MONTH

					EndIf

				EndDo // While para cada registro relacionado à conta

				//================================
				//|Monta totalizador para a conta|
				//================================
				For nI := 1 To Len(aYear)
					nOrc	+=	aYear[nI][2]
					nReal	+= aYear[nI][3]
				Next nI
				nValVari	:= nOrc - nReal 			// valor de variação
				nPercVari	:= nReal / (nOrc / 100)	// porcentagem de variação (gasto)

				//Conversão de moedas
				nOrc 	:= xMoeda(nOrc	,1,MV_PAR17, dDataBase)
				nReal	:= xMoeda(nReal	,1,MV_PAR17, dDataBase)
				nValVari	:= xMoeda(nValVari		,1,MV_PAR17, dDataBase)
				nPercVari	:= xMoeda(nPercVari	,1,MV_PAR17, dDataBase)

				//Montagem do Ano (total)
				aAdd(aYear, {13, nOrc, nReal, nValVari, nPercVari} )

				//===============================
				//|Monta linha referente à conta|
				//===============================
				aAdd(aLines, {cConta, cDesc, aYear} )

				aYear := {}
			   nOrc	:=	0
				nReal	:= 0
				nValVari	:= 0
				nPercVari	:= 0

			EndIf // Alias AKD

			(cAKDAlias)->(dbCloseArea())

			(cAK5Alias)->(dbSkip())

		EndDo //While para cada conta
		oReport:IncMeter(1)
		
		(cAK5Alias)->(dbCloseArea())

		If !Empty(aLines)
			//1- Arquivo; 2- Impressora; 3- email; 4- Planilha; 5- Html; 6- PDF;
			If oReport:nDevice == 4
				R020EXC(aLines) //Método de importação
			Else
				R020EXP(aLines)
			EndIf
			
		Else
			MsgInfo("Nenhum dado foi encontrado para os parâmetros selecionados.")
		EndIf

	EndIf //Encontrou uma conta especificada no range

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R020EXC   ³ Autor ³Gregory Araujo         ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Metodo para criacao do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R020EXC()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Grupo de perguntas                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R020EXP(aLines)

	Local aResult 		:= {}
	Local	nOrcado 		:= 0
	Local	nRealiz 		:= 0
	Local	nVariac 		:= 0
	Local	nPercVar		:= 0
	Local	nOrc 			:= 0
	Local	nReal	 		:= 0
	Local	nValVar 		:= 0
	Local	nPVar			:= 0
	Local nA				:= 0
	Local nI				:= 0
	Local nJ				:= 0
	Local nColMonth		:= 0
	Local nMesIni 		:= 0
	Local nMesFim 		:= 0
	Local lNew			:= .T.
	Local nTamCell		:= 0

	For nColMonth := 1 to 4
		
		If nColMonth = 1 //range de meses para cada folha
			nMesIni := 1
			nMesFim := 3
		ElseIf nColMonth = 2
			nMesIni := 4
			nMesFim := 6
		ElseIf nColMonth = 3
			nMesIni := 7
			nMesFim := 9
		ElseIf nColMonth = 4
			nMesIni := 10
			nMesFim := 13
		EndIf
		
		oSecti1:= TRSection():New(oReport, "Colunas", {"AKD"	, "AK5"}	, NIL, .F., .T.)
		
		oSecti1:SetAutoSize(.T.)
		
		TRCell():New(oSecti1,"CONTA"  		,"(cAliasAK5)"	,"Conta"		, ,TamSX3("AK5_CODIGO")[1])
		TRCell():New(oSecti1,"DESC"  		,"(cAliasAK5)"	,"Descrição Co	nta"	, ,)
		
		For nI := nMesIni  to nMesFim
			
			TRCell():New(oSecti1,"ORC_"+aMonths[nI][1]	,"(cAliasAKD)"	,"Orçado "	+aMonths[nI][2]	,"@E 99,999,999.99",16	)
			TRCell():New(oSecti1,"REAL_"+aMonths[nI][1]	,"(cAliasAKD)"	,"Realiz. "	+aMonths[nI][2]	,"@E 99,999,999.99",16	)
			TRCell():New(oSecti1,"VAR_"	+aMonths[nI][1]	,"(cAliasAKD)"	,"Variac. "	+aMonths[nI][2]	,"@E 99,999,999.99",16	)
			TRCell():New(oSecti1,"VARP_"+aMonths[nI][1]	,"(cAliasAKD)"	,"%Var "		+aMonths[nI][2]	,"@E 999.99"	,7				)
										
		Next nI
		
		oSecti1:SetPageBreak(.T.)
		oSecti1:SetCellBorder("ALL",1,,.T.)
		
		oReport:SetMeter( Len(aLines)*13 )
		oReport:SetMsgPrint("Gerando Relatório ")
		
		oSecti1:SetHeaderSection(.T.)
		oSecti1:Init()
		
		For nI := 1 To Len(aLines)

			oSecti1:Cell("CONTA"):SetBlock(	{ ||aLines[nI][1]}	)
			oSecti1:Cell("DESC"):SetBlock(	{ ||aLines[nI][2]}	)
						
			For nA := nMesIni to nMesFim //Registro para cada mes
				
				oReport:IncMeter(1)
			
				nMesPos := aScan(aLines[nI][3],{|x| x[1] = nA })
		
				If nMesPos > 0
					
					aAdd(aResult, {	aLines[nI][3][nMesPos][2],;
										aLines[nI][3][nMesPos][3],;
										aLines[nI][3][nMesPos][4],;
										aLines[nI][3][nMesPos][5]} )
				Else
					aAdd(aResult, {	0,	0, 0, 0} )
				EndIf 

			Next nA
				
			
			If 	nColMonth == 1				
				
				//Janeiro
				oSecti1:Cell("ORC_JAN"	):SetBlock({ || aResult[1][1] }	)
				oSecti1:Cell("REAL_JAN"	):SetBlock({ || aResult[1][2] }	)
				oSecti1:Cell("VAR_JAN"	):SetBlock({ || aResult[1][3] }	)
				oSecti1:Cell("VARP_JAN"	):SetBlock({ || aResult[1][4] }	)
				//Fevereiro
				oSecti1:Cell("ORC_FEV"	):SetBlock({ || aResult[2][1] }	)
				oSecti1:Cell("REAL_FEV"	):SetBlock({ || aResult[2][2] }	)
				oSecti1:Cell("VAR_FEV"	):SetBlock({ || aResult[2][3] }	)
				oSecti1:Cell("VARP_FEV"	):SetBlock({ || aResult[2][4] }	)
				//Março
				oSecti1:Cell("ORC_MAR"	):SetBlock({ || aResult[3][1] }	)
				oSecti1:Cell("REAL_MAR"	):SetBlock({ || aResult[3][2] }	)
				oSecti1:Cell("VAR_MAR"	):SetBlock({ || aResult[3][3] }	)
				oSecti1:Cell("VARP_MAR"	):SetBlock({ || aResult[3][4] }	)
				
			ElseIf nColMonth == 2
			
				//Abril
				oSecti1:Cell("ORC_ABR"	):SetBlock({ || aResult[1][1] }	)
				oSecti1:Cell("REAL_ABR"	):SetBlock({ || aResult[1][2] }	)
				oSecti1:Cell("VAR_ABR"	):SetBlock({ || aResult[1][3] }	)
				oSecti1:Cell("VARP_ABR"	):SetBlock({ || aResult[1][4] }	)
				//Maio
				oSecti1:Cell("ORC_MAI"	):SetBlock({ || aResult[2][1] }	)
				oSecti1:Cell("REAL_MAI"	):SetBlock({ || aResult[2][2] }	)
				oSecti1:Cell("VAR_MAI"	):SetBlock({ || aResult[2][3] }	)
				oSecti1:Cell("VARP_MAI"	):SetBlock({ || aResult[2][4] }	)
				//Junho
				oSecti1:Cell("ORC_JUN"	):SetBlock({ || aResult[3][1] }	)
				oSecti1:Cell("REAL_JUN"	):SetBlock({ || aResult[3][2] }	)
				oSecti1:Cell("VAR_JUN"	):SetBlock({ || aResult[3][3] }	)
				oSecti1:Cell("VARP_JUN"	):SetBlock({ || aResult[3][4] }	)
				
			ElseIf nColMonth == 3
			
				//Julho
				oSecti1:Cell("ORC_JUL"	):SetBlock({ || aResult[1][1] }	)
				oSecti1:Cell("REAL_JUL"	):SetBlock({ || aResult[1][2] }	)
				oSecti1:Cell("VAR_JUL"	):SetBlock({ || aResult[1][3] }	)
				oSecti1:Cell("VARP_JUL"	):SetBlock({ || aResult[1][4] }	)
				//Agosto
				oSecti1:Cell("ORC_AGO"	):SetBlock({ || aResult[2][1] }	)
				oSecti1:Cell("REAL_AGO"	):SetBlock({ || aResult[2][2] }	)
				oSecti1:Cell("VAR_AGO"	):SetBlock({ || aResult[2][3] }	)
				oSecti1:Cell("VARP_AGO"	):SetBlock({ || aResult[2][4] }	)
				//Setembro
				oSecti1:Cell("ORC_SET"	):SetBlock({ || aResult[3][1] }	)
				oSecti1:Cell("REAL_SET"	):SetBlock({ || aResult[3][2] }	)
				oSecti1:Cell("VAR_SET"	):SetBlock({ || aResult[3][3] }	)
				oSecti1:Cell("VARP_SET"	):SetBlock({ || aResult[3][4] }	)
				
			ElseIf nColMonth == 4
			
				//Outubro
				oSecti1:Cell("ORC_OUT"	):SetBlock({ || aResult[1][1] }	)
				oSecti1:Cell("REAL_OUT"	):SetBlock({ || aResult[1][2] }	)
				oSecti1:Cell("VAR_OUT"	):SetBlock({ || aResult[1][3] }	)
				oSecti1:Cell("VARP_OUT"	):SetBlock({ || aResult[1][4] }	)
				//Novembro
				oSecti1:Cell("ORC_NOV"	):SetBlock({ || aResult[2][1] }	)
				oSecti1:Cell("REAL_NOV"	):SetBlock({ || aResult[2][2] }	)
				oSecti1:Cell("VAR_NOV"	):SetBlock({ || aResult[2][3] }	)
				oSecti1:Cell("VARP_NOV"	):SetBlock({ || aResult[2][4] }	)
				//Dezembro
				oSecti1:Cell("ORC_DEZ"	):SetBlock({ || aResult[3][1] }	)
				oSecti1:Cell("REAL_DEZ"	):SetBlock({ || aResult[3][2] }	)
				oSecti1:Cell("VAR_DEZ"	):SetBlock({ || aResult[3][3] }	)
				oSecti1:Cell("VARP_DEZ"	):SetBlock({ || aResult[3][4] }	)
				//Total
				oSecti1:Cell("ORC_TOT"	):SetBlock({ || aResult[4][1] }	)
				oSecti1:Cell("REAL_TOT"	):SetBlock({ || aResult[4][2] }	)
				oSecti1:Cell("VAR_TOT"	):SetBlock({ || aResult[4][3] }	)
				oSecti1:Cell("VARP_TOT"	):SetBlock({ || aResult[4][4] }	)
			
			EndIf
			
			oSecti1:SetCellBorder( "ALL",1 )
			oSecti1:Printline()
			aResult:= {}
		Next nI

		oSecti1:Finish()
		oReport:EndPage()
		
	Next nColMonth

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R020EXC   ³ Autor ³Gregory Araujo         ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Metodo para criacao do relatorio em planilha excel          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R020EXC()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Grupo de perguntas                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R020EXC(aLines)

	Local aResult 		:= {}
	Local	nOrcado 		:= 0
	Local	nRealiz 		:= 0
	Local	nVariac 		:= 0
	Local	nPercVar		:= 0
	Local	nOrc 			:= 0
	Local	nReal	 		:= 0
	Local	nValVar 		:= 0
	Local	nPVar			:= 0
	Local nA				:= 0
	Local nI				:= 0
	Local nJ				:= 0
	Local nColMonth		:= 0
	Local nMesIni 		:= 0
	Local nMesFim 		:= 0
	Local lNew			:= .T.

	oSecti1:= TRSection():New(oReport, "Colunas", {"AKD"	, "AK5"}	, NIL, .F., .T.)
		
	TRCell():New(oSecti1,"CONTA"  		,"(cAliasAK5)"	,"Conta"				, ,TamSX3("AK5_CODIGO")[1])
	TRCell():New(oSecti1,"DESC"  		,"(cAliasAK5)"	,"Descrição Conta"	, ,TamSX3("AK5_DESCRI")[1])
		
	For nI := 1  to Len(aMonths) 
		
		TRCell():New(oSecti1,"ORC_"+aMonths[nI][1]	,"(cAliasAKD)"	,"Orçado "+aMonths[nI][2]+"."	,"@E 99,999,999.99"	)
		TRCell():New(oSecti1,"REAL_"+aMonths[nI][1]	,"(cAliasAKD)"	,"Real."+aMonths[nI][2]+"."		,"@E 99,999,999.99"	)
		TRCell():New(oSecti1,"VAR_"	+aMonths[nI][1]	,"(cAliasAKD)"	,"Var."+aMonths[nI][2]+"."		,"@E 99,999,999.99"	)
		TRCell():New(oSecti1,"VARP_"+aMonths[nI][1]	,"(cAliasAKD)"	,"%Var."+aMonths[nI][2]+"."		,"@E 999.99"				)
						
	Next nI
		
	oSecti1:SetPageBreak(.T.)
	oSecti1:SetCellBorder("ALL",1,,.T.)
	
	oReport:SetMeter( Len(aLines) )
	oReport:SetMsgPrint("Gerando Relatório ")
	
	oSecti1:SetHeaderSection(.T.)
	oSecti1:Init()
	
	For nI := 1 To Len(aLines) //Todas as contas
		
		oReport:IncMeter(1)
		
		oSecti1:Cell("CONTA"):SetBlock(	{ ||aLines[nI][1]}	)
		oSecti1:Cell("DESC"):SetBlock(	{ ||aLines[nI][2]}	)
		
		For nA := 1 to 13 //Meses + total
			
			nMesPos := aScan(aLines[nI][3],{|x| x[1] = nA })
			
			If nMesPos > 0
				
				aAdd(aResult, {	aLines[nI][3][nMesPos][2],;
									aLines[nI][3][nMesPos][3],;
									aLines[nI][3][nMesPos][4],;
									aLines[nI][3][nMesPos][5]} )
			Else
				aAdd(aResult, {	0,	0, 0, 0} )
			EndIf 

		Next nA
		
		//Janeiro
		oSecti1:Cell("ORC_JAN"	):SetBlock({ || aResult[1][1] }	)
		oSecti1:Cell("REAL_JAN"	):SetBlock({ || aResult[1][2] }	)
		oSecti1:Cell("VAR_JAN"	):SetBlock({ || aResult[1][3] }	)
		oSecti1:Cell("VARP_JAN"	):SetBlock({ || aResult[1][4] }	)
		//Fevereiro
		oSecti1:Cell("ORC_FEV"	):SetBlock({ || aResult[2][1] }	)
		oSecti1:Cell("REAL_FEV"	):SetBlock({ || aResult[2][2] }	)
		oSecti1:Cell("VAR_FEV"	):SetBlock({ || aResult[2][3] }	)
		oSecti1:Cell("VARP_FEV"	):SetBlock({ || aResult[2][4] }	)
		//Março
		oSecti1:Cell("ORC_MAR"	):SetBlock({ || aResult[3][1] }	)
		oSecti1:Cell("REAL_MAR"	):SetBlock({ || aResult[3][2] }	)
		oSecti1:Cell("VAR_MAR"	):SetBlock({ || aResult[3][3] }	)
		oSecti1:Cell("VARP_MAR"	):SetBlock({ || aResult[3][4] }	)
		//Abril
		oSecti1:Cell("ORC_ABR"	):SetBlock({ || aResult[4][1] }	)
		oSecti1:Cell("REAL_ABR"	):SetBlock({ || aResult[4][2] }	)
		oSecti1:Cell("VAR_ABR"	):SetBlock({ || aResult[4][3] }	)
		oSecti1:Cell("VARP_ABR"	):SetBlock({ || aResult[4][4] }	)
		//Maio
		oSecti1:Cell("ORC_MAI"	):SetBlock({ || aResult[5][1] }	)
		oSecti1:Cell("REAL_MAI"	):SetBlock({ || aResult[5][2] }	)
		oSecti1:Cell("VAR_MAI"	):SetBlock({ || aResult[5][3] }	)
		oSecti1:Cell("VARP_MAI"	):SetBlock({ || aResult[5][4] }	)
		//Junho
		oSecti1:Cell("ORC_JUN"	):SetBlock({ || aResult[6][1] }	)
		oSecti1:Cell("REAL_JUN"	):SetBlock({ || aResult[6][2] }	)
		oSecti1:Cell("VAR_JUN"	):SetBlock({ || aResult[6][3] }	)
		oSecti1:Cell("VARP_JUN"	):SetBlock({ || aResult[6][4] }	)
		//Julho
		oSecti1:Cell("ORC_JUL"	):SetBlock({ || aResult[7][1] }	)
		oSecti1:Cell("REAL_JUL"	):SetBlock({ || aResult[7][2] }	)
		oSecti1:Cell("VAR_JUL"	):SetBlock({ || aResult[7][3] }	)
		oSecti1:Cell("VARP_JUL"	):SetBlock({ || aResult[7][4] }	)
		//Agosto
		oSecti1:Cell("ORC_AGO"	):SetBlock({ || aResult[8][1] }	)
		oSecti1:Cell("REAL_AGO"	):SetBlock({ || aResult[8][2] }	)
		oSecti1:Cell("VAR_AGO"	):SetBlock({ || aResult[8][3] }	)
		oSecti1:Cell("VARP_AGO"	):SetBlock({ || aResult[8][4] }	)
		//Setembro
		oSecti1:Cell("ORC_SET"	):SetBlock({ || aResult[9][1] }	)
		oSecti1:Cell("REAL_SET"	):SetBlock({ || aResult[9][2] }	)
		oSecti1:Cell("VAR_SET"	):SetBlock({ || aResult[9][3] }	)
		oSecti1:Cell("VARP_SET"	):SetBlock({ || aResult[9][4] }	)
		//Outubro
		oSecti1:Cell("ORC_OUT"	):SetBlock({ || aResult[10][1]}	)
		oSecti1:Cell("REAL_OUT"	):SetBlock({ || aResult[10][2]}	)
		oSecti1:Cell("VAR_OUT"	):SetBlock({ || aResult[10][3]}	)
		oSecti1:Cell("VARP_OUT"	):SetBlock({ || aResult[10][4]}	)
		//Novembro
		oSecti1:Cell("ORC_NOV"	):SetBlock({ || aResult[11][1]}	)
		oSecti1:Cell("REAL_NOV"	):SetBlock({ || aResult[11][2]}	)
		oSecti1:Cell("VAR_NOV"	):SetBlock({ || aResult[11][3]}	)
		oSecti1:Cell("VARP_NOV"	):SetBlock({ || aResult[11][4]}	)
		//Dezembro
		oSecti1:Cell("ORC_DEZ"	):SetBlock({ || aResult[12][1]}	)
		oSecti1:Cell("REAL_DEZ"	):SetBlock({ || aResult[12][2]}	)
		oSecti1:Cell("VAR_DEZ"	):SetBlock({ || aResult[12][3]}	)
		oSecti1:Cell("VARP_DEZ"	):SetBlock({ || aResult[12][4]}	)
		//Total
		oSecti1:Cell("ORC_TOT"	):SetBlock({ || aResult[13][1]}	)
		oSecti1:Cell("REAL_TOT"	):SetBlock({ || aResult[13][2]}	)
		oSecti1:Cell("VAR_TOT"	):SetBlock({ || aResult[13][3]}	)
		oSecti1:Cell("VARP_TOT"	):SetBlock({ || aResult[13][4]}	)
		
		oSecti1:SetCellBorder( "ALL",1 )
		oSecti1:Printline()
		aResult:= {}		
			
	Next nI
			
	oSecti1:Finish()
	oReport:EndPage()
	oReport:IncMeter(1)
		
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CriaSx1   ³ Autor ³Gregory Araujo         ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Criacao do grupo de perguntas                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CriaSx1(ExpC1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Grupo de perguntas                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSx1( cPerg )

	Local aP      := {}
	Local aHelp   := {}
	Local nI      := 0
	Local cSeq    := ""
	Local cMvCh   := ""
	Local cMvPar  := ""

	//			Texto Pergunta	       					                 Tipo 					Tam 						Dec						G=get ou C=Choice  	Val		F3		Def01	Def02	Def03	Def04	Def05
	aAdd( aP,{	"Ano Referência:"				,								"C",							4,							  00,	"G",					"",		"",				"",		"",		"",		"",		""})
	aAdd( aP,{	"Conta Orçamentária de?"		,			TamSX3("AKD_CO")[3],		TamSX3("AKD_CO")[1]	,TamSX3("AKD_CO")[2],	"G",					"",		"AK5",			"",		"",		"",		"",		""})
	aAdd( aP,{	"Conta Orçamentária até?"	,			TamSX3("AKD_CO")[3],		TamSX3("AKD_CO")[1]	,TamSX3("AKD_CO")[2],	"G",					"",		"AK5",			"",		"",		"",		"",		""})
	aAdd( aP,{	"Centro de Custo de?"			, 			TamSX3("AKD_CC")[3],		TamSX3("AKD_CC")[1]	,TamSX3("AKD_CC")[2],	"G",					"",		"CTT",		   "",		 "",		"",		"",		""})
 	aAdd( aP,{	"Centro de Custo até?"		, 			TamSX3("AKD_CC")[3],		TamSX3("AKD_CC")[1]	,TamSX3("AKD_CC")[2],	"G",					"",		"CTT",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Item Contábil de?"			, 			TamSX3("AKD_ITCTB")[3],	TamSX3("AKD_ITCTB")[1],TamSX3("AKD_ITCTB")[2],	"G",				"",		"CTD",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Item Contábil até?"			, 			TamSX3("AKD_ITCTB")[3],	TamSX3("AKD_ITCTB")[1],TamSX3("AKD_ITCTB")[2],	"G",				"",		"CTD",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Region de?"						, 			TamSX3("AKD_ENT06")[3],	TamSX3("AKD_ENT06")[1]	,TamSX3("AKD_ENT06")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Region até?"					, 			TamSX3("AKD_ENT06")[3],	TamSX3("AKD_ENT06")[1]	,TamSX3("AKD_ENT06")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Role de?"						, 			TamSX3("AKD_ENT07")[3],	TamSX3("AKD_ENT07")[1]	,TamSX3("AKD_ENT07")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Role até?"						, 			TamSX3("AKD_ENT07")[3],	TamSX3("AKD_ENT07")[1]	,TamSX3("AKD_ENT07")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Employee de?"					, 			TamSX3("AKD_ENT08")[3],	TamSX3("AKD_ENT08")[1]	,TamSX3("AKD_ENT08")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Employee até?"					, 			TamSX3("AKD_ENT08")[3],	TamSX3("AKD_ENT08")[1]	,TamSX3("AKD_ENT08")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Account ID de?"				, 			TamSX3("AKD_ENT09")[3],	TamSX3("AKD_ENT09")[1]	,TamSX3("AKD_ENT09")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Account ID até?"				, 			TamSX3("AKD_ENT09")[3],	TamSX3("AKD_ENT09")[1]	,TamSX3("AKD_ENT09")[2],	"G",				"",		"CV0",		   "",		 "",		"",		"",		""})
	aAdd( aP,{	"Resultado financeiro?"		, 								"C",							1,								0,		"C",				"",		"",		   		"1=Econômico",	"2=Financeiro",		"",		"",		""})
	aAdd( aP,{	"Moeda?"							, 								"C",							1,								0,		"C",				"",		"",		   		"1="+MV_MOEDA1,	"2=DOLLAR", "3=UFIR",	"4=EURO",	"5=IENE"})
   	aAdd( aP,{	"Consolidado?"				, 			"N",						1,							0,							"C",				"",		"",		   		"1=Sim","2=Não",	"",		"",		""})

    //           012345678912345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
    //                    1         2         3         4         5         6         7         8         9        10        11        12
	aAdd( aHelp,{"Informe o Ano que o relatório deve ser impresso. Ex: 2016 "})  // MV_PAR01
	aAdd( aHelp,{"Conta Orçamentária de? "})											// MV_PAR02
	aAdd( aHelp,{"Conta Orçamentária até? "})  										// MV_PAR03
	aAdd( aHelp,{"Informe o código do centro de custo inicial? "})					// MV_PAR04
	aAdd( aHelp,{"Informe o código do centro de custo final? "}) 					// MV_PAR05
	aAdd( aHelp,{"Informe o item contábil inicial? "})			 					// MV_PAR06
	aAdd( aHelp,{"Informe o item contábil final? "})			 						// MV_PAR07
	aAdd( aHelp,{"Informe Region inicial? "})					 						// MV_PAR08
	aAdd( aHelp,{"Informe Region final? "})						 					// MV_PAR09
	aAdd( aHelp,{"Informe Role inicial? "})						 					// MV_PAR10
	aAdd( aHelp,{"Informe Role final? "})						 						// MV_PAR11
	aAdd( aHelp,{"Informe Employee inicial? "})					 					// MV_PAR12
	aAdd( aHelp,{"Informe Employee final? "})					 						// MV_PAR13
	aAdd( aHelp,{"Informe Account ID inicial? "})				 						// MV_PAR14
	aAdd( aHelp,{"Informe Account ID final? "})					 					// MV_PAR15
	aAdd( aHelp,{"Resultado?(Financeiro/Econômico) "})								// MV_PAR16
	aAdd( aHelp,{"Seleciona em qual moeda para a impressão do relatório. "})	// MV_PAR17
	aAdd( aHelp,{"Consolidado? ( Sim / Não )"})										// MV_PAR18

	For nI := 1 To Len( aP )

		cSeq	:= StrZero( nI,2,0 )
		cMvPar	:= "mv_par" + cSeq
		cMvCh	:= "mv_ch" + IiF( nI<=9,Chr(nI+48),Chr(nI+87) )

		PutSx1(cPerg,;
		cSeq,;
		aP[nI,1],aP[nI,1],aP[nI,1],;
		cMvCh,;
		aP[nI,2],;
		aP[nI,3],;
		aP[nI,4],;
		1,;
		aP[nI,5],;
		aP[nI,6],;
		aP[nI,7],;
		"",;
		"",;
		cMvPar,;
		aP[nI,8],aP[nI,8],aP[nI,8],;
		"",;
		aP[nI,9],aP[nI,9],aP[nI,9],;
		aP[nI,10],aP[nI,10],aP[nI,10],;
		aP[nI,11],aP[nI,11],aP[nI,11],;
		aP[nI,12],aP[nI,12],aP[nI,12],;
		aHelp[nI],;
		{},;
		{},;
		"")

	Next nI

Return