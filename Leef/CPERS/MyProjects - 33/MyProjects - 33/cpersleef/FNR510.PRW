// ----------------------------------------------------
// Leef Tecnologia - Paulo Machado - 18/07/19
// FINR510.PRW Personalizado para CPERS
// Baseado no fonte de 24/10/18
// Chamado 42012
// ----------------------------------------------------
#Include "PROTHEUS.Ch"
#DEFINE CRLF CHR(13)+CHR(10)

#DEFINE DT			1
#DEFINE PREFI		2
#DEFINE TIT			3
#DEFINE PARCELA		4
#DEFINE COD_CLI		5
#DEFINE NOM_CLI		6
#DEFINE DT_EMIS		7
#DEFINE DT_VENC		8
#DEFINE HIST		9
#DEFINE DEBITO		10
#DEFINE CREDITO		11
#DEFINE FILIALORIG	12		/* GESTAO */

Static lFWCodFil := FindFunction("FWCodFil")
Static _oFINR5101
Static _oFINR5102

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR510  ³ Autor ³ Daniel Tadashi Batori ³ Data ³ 01.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Auxiliar Clientes / Fornecedores					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR510(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FNR510

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Daniel Batori         ³ Data ³ 01.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do layout do Relatorio							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef(void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local oReport
Local oSection1
Local oSecFil	:= Nil		/* GESTAO */

pergunte("FIN510",.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01			// A partir de 							 ³
//³ mv_par02			// Ate a data							 ³
//³ mv_par03			// Cliente / Fornecedor 				 ³
//³ mv_par04			// Do Codigo							 ³
//³ mv_par05			// Ate o Codigo							 ³
//³ mv_par06			// Pagina Inicial 						 ³
//³ mv_par07			// Pagina Final							 ³
//³ mv_par08			// Abertura/Encerramento/Nenhum			 ³
//³ mv_par09			// So o termo							 ³
//³ mv_par10			// Imprime valores financeiros?			 ³
//³ mv_par11			// Imprime (Todos / Normais / Adiant.) 	 ³
//³ mv_par12			// Prefixo de							 ³
//³ mv_par13			// Prefixo ate 							 ³
//³ mv_par14			// Lista Por 1 - Filial 	 2 -Empresa  ³
//³ mv_par15			// Seleciona Tipos?						 ³
//³ mv_par16			// Natureza de  ?                        ³
//³ mv_par17			// Natureza ate ?                        ³
//³ mv_par18			// Converte por ?                        ³
//³ mv_par19			// Lista Bx Estornadas ?                 ³
//³ mv_par20			// Linhas por Página ?                   ³
//³ mv_par21			// Historico 		                     ³
//³ mv_par22			// Filtra Contas Contab ? 	             ³
//³ mv_par23			// Conta Inicial ?		                 ³
//³ mv_par24			// Conta Final ?	                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("FINR510","Diario Aux de Clie/Forn-PERSONALIZADO","FIN510", {|oReport| ReportPrint(oReport)},"Imprime somente BOL/DP /FT /NF /RC /TF /RC /RPA/REP/")

oReport:SetPortrait(.T.)
oReport:lParamReadOnly := .T.

oSection1 := TRSection():New(oReport,"Movimentacoes - BOL/DP /FT /NF /RC /TF /RC /RPA/REP/") //Movimentacoes
TRCell():New(oSection1,"E1_EMISSAO","SE1","DATA",,TamSX3("E1_EMISSAO")[1]+8,.F.,) 		//"DATA"
TRCell():New(oSection1,"E1_FILORIG","SE1",SX3->(RetTitle("E1_FILORIG")),,TamSX3("E1_FILORIG")[1]+5,.F.,)
If cPaisloc $ "MEX"
	TRCell():New(oSection1,"E1_PREFIXO","SE1","PRF",,TamSX3("E1_PREFIXO")[1],.F.,)	//"PRF"
	TRCell():New(oSection1,"E1_NUM","SE1","NUM",,TamSX3("E1_NUM")[1]+10,.F.,) 		//"NUM"
	TRCell():New(oSection1,"E1_PARCELA",,"PRC",,TamSX3("E1_PARCELA")[1],.F.,) 		//"PRC"
ELSE
	TRCell():New(oSection1,"E1_PREFIXO","SE1","PRF",,TamSX3("E1_PREFIXO")[1]+2,.F.,)  //"PRF"
	TRCell():New(oSection1,"E1_NUM","SE1","NUM",,TamSX3("E1_NUM")[1]+7,.F.,) 			//"NUM"
	TRCell():New(oSection1,"E1_PARCELA",,"PRC",,TamSX3("E1_PARCELA")[1]+4,.F.,) 		//"PRC"
ENDIF
TRCell():New(oSection1,"E1_CLIENTE","SE1","CODIGO"+CRLF+"CLIENT",,TamSX3("E1_CLIENTE")[1]+4,.F.,) //"CODIGO""CLIENT"
TRCell():New(oSection1,"A1_NOME","SA1",AllTrim("NOME DO CLIENTE     "),,,.F.,)							//"NOME DO CLIENTE     "
TRCell():New(oSection1,"E2_DTFATUR"	,"SE2","DT EMIS",,TamSX3("E1_VENCREA")[1]+8,.F.,) 	//"DT EMIS"
TRCell():New(oSection1,"E1_VENCREA","SE1","VENCTO",,TamSX3("E1_VENCREA")[1]+8,.F.,)  	//"VENCTO"
TRCell():New(oSection1,"E1_HIST","SE1","HISTORICO",,TamSX3("E1_HIST")[1]+10,.F.,,,.T.)		//"HISTORICO"
TRCell():New(oSection1,"E1_VLCRUZ","SE1","DEBITO",,TamSX3("E1_VLCRUZ")[1]+16,.F.,) 		//"DEBITO"
TRCell():New(oSection1,"E2_VLCRUZ","SE2","CREDITO",,TamSX3("E2_VLCRUZ")[1]+16,.F.,) 		//"CREDITO"
/*
GESTAO - inicio */
/* Relacao das filiais selecionadas para compor o relatorio */
If mv_par03 == 1
	oSecFil := TRSection():New(oReport,"SECFIL",{"SE1","SED"})
Else
	oSecFil := TRSection():New(oReport,"SECFIL",{"SE2","SED"})
EndIf
TRCell():New(oSecFil,"CODFIL",,"Código",/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)			//"Código"
TRCell():New(oSecFil,"EMPRESA",,"Empresa",/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)			//"Empresa"
TRCell():New(oSecFil,"UNIDNEG",,"Unidade de negócio",/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)			//"Unidade de negócio"
TRCell():New(oSecFil,"NOMEFIL",,"Filial",/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)			//"Filial"
/* GESTAO - fim
*/
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Daniel Batori          ³ Data ³01.09.06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSection1		:= oReport:Section(1)
Local oBreak
Local aReg[12]
Local aTam
Local cString		:= "SE1"
Local aCampos		:= {}
Local cNomeArq
Local nC
Local nQuebra		:= 0
Local nTotTit		:= 0
Local nGerTit		:= 0
Local dEmissao
Local dVencto
Local nValliq
Local nIndex
Local aInd			:= {}
Local cCondE1		:= ""
Local cCondE2		:= ""
Local cCondE5		:= ""
Local cIndE1		:= ""
Local cIndE2		:= ""
Local cIndE5		:= ""
Local nTamNro		:= TamSx3("E1_NUM")[1]
Local aStru			:= SE1->(dbStruct()), ni
Local aVariaveis	:= {}
Local aSavSet		:= {}
Local nMoedaT		:=	1
Local cAliasTmp
Local aDados		:= Array(10)
Local nVlFin		:= 0
Local dDataConv
Local nX
Local cSimb			:= ""
Local cSimbolo		:= ""
Local lTemBxCan		:= .F.
Local n				:= 0
Local i				:= 0
Local x				:= 0
Local nTamSalto		:= 0
Local cCampos		:= ""
Local cTotDia
Local lSA1FilE		:= FWModeAccess("SA1",3) == "E" // Verifica se o compartilhamento de filiais da tabela SA1 é exclusivo.
Local lSA2FilE		:= FWModeAccess("SA2",3) == "E" // Verifica se o compartilhamento de filiais da tabela SA2 é exclusivo.
Local lFilOrig		:= (!Empty(mv_par25) .And. !Empty(mv_par26)) .Or. (Empty(mv_par25) .And. Upper(mv_par26) $ Replicate("Z",Len(mv_par26)))
Local lDesdobr		:=  GetNewPar("MV_NRASDSD",.F.)
Local nVa			:= 0 
//Controla o Pis Cofins e Csll na RA (1 = Controla retenção de impostos no RA; ou 2 = Não controla retenção de impostos no RA(default))
Local lRaRtImp		:= FRaRtImp()
//GESTAO - inicio
Local aSelFil		:= {}
Local aTmpFil		:= {}
Local aSM0			:= {}
Local cTmpFil		:= {}
Local nRegSM0		:= 0
Local nTamEmp		:= 0
Local nTamUnNeg		:= 0
Local nTamTit		:= 0
Local cFiLSel		:= ""
Local cTitulo		:= ""
Local oSecFil		:= oReport:Section("SECFIL")
Local lGestao		:= Iif( lFWCodFil, ( "E" $ FWSM0Layout() .And. "U" $ FWSM0Layout() ), .F. )	// Indica se usa Gestao Corporativa
//GESTAO - fim
Local lFxLoadFK6	:= ExistFunc('FxLoadFK6')
Private nDecs     	:= GetMv("MV_CENT")
Private cTipos		:= ""
Private JaImpDsPCC 	:= .F. // Flag que indica se jah imprimiu os descontos de PIS, COFFINS e CSLL ref ao titulo em questao
Private lSomaTot	:= .T.

//GESTAO - inicio
aSelFil := {}
If MV_PAR09 == 2
	If MV_PAR27 == 1
		nRegSM0 := SM0->(Recno())
		If !IsBlind()
			If lGestao
				If MV_PAR14 == 1	//filial
					aSelFil := FwSelectGC(.T.)
				Else
					aSelFil := FwSelectGC()
				Endif
			Else
				aSelFil := AdmGetFil(.F.,(MV_PAR14 == 1),"SE1")
			EndIf
		Else
			If FindFunction("GetParAuto")
					aRetAuto := GetParAuto("FINR510TestCase")
					If Valtype(aRetAuto) == "A"
						aSelFil  := aRetAuto
					EndIf
			EndIf			
		EndIf
		SM0->(DbGoTo(nRegSM0))
	EndIf
EndIf

If Empty(aSelFil)
	Aadd(aSelFil,cFilAnt)
EndIf

// Imprime a lista de filiais selecionadas para o relatorio

ssm0:=""

If Len(aSelFil) > 1
	aSM0 := FWLoadSM0()
	nTamEmp := Len(FWSM0LayOut(,1))
	nTamUnNeg := Len(FWSM0LayOut(,2))
	cTitulo := oReport:Title()
	oReport:SetTitle(cTitulo + " (" + "Filiais selecionadas para o relatorio" + ")")		// Filiais selecionadas para o relatorio
	nTamTit := Len(oReport:Title())
	oSecFil:Init()
	oSecFil:Cell("CODFIL"):SetBlock({||cFilSel})
	oSecFil:Cell("EMPRESA"):SetBlock({||aSM0[nLinha,6  /*SM0_DESCEMP*/]})
	oSecFil:Cell("UNIDNEG"):SetBlock({||aSM0[nLinha,7  /*SM0_DESCUN*/]})
	oSecFil:Cell("NOMEFIL"):SetBlock({||aSM0[nLinha,7  /*SM0_NOMRED*/]})
	For nX := 1 To Len(aSelFil)             
		nLinha := Ascan(aSM0,{|sm0|,sm0[2  /*SM0_CODFIL*/] == aSelFil[nX]})
		If nLinha > 0
			cFilSel := Substr(aSM0[nLinha,2  /*SM0_CODFIL*/],1,nTamEmp)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,2  /*SM0_CODFIL*/],nTamEmp + 1,nTamUnNeg)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,2  /*SM0_CODFIL*/],nTamEmp + nTamUnNeg + 1)
			oSecFil:PrintLine()
		Endif
	Next nX
	oReport:SetTitle(cTitulo)
	oSecFil:Finish()
	oReport:EndPage()
	oReport:SetPageNumber(1)
Endif
//GESTAO - fim

oSection1:Cell("E1_EMISSAO"):SetBlock({|| aReg[DT] })
oSection1:Cell("E1_FILORIG"):SetBlock({|| aReg[FILIALORIG] }) // GESTAO
oSection1:Cell("E1_PREFIXO"):SetBlock({|| aReg[PREFI] })
oSection1:Cell("E1_NUM"):SetBlock({|| aReg[TIT] })
oSection1:Cell("E1_PARCELA"):SetBlock({|| aReg[PARCELA] })
oSection1:Cell("E1_CLIENTE"):SetBlock({|| aReg[COD_CLI] })
oSection1:Cell("A1_NOME"):SetBlock({|| aReg[NOM_CLI] })
oSection1:Cell("E2_DTFATUR"):SetBlock({|| aReg[DT_EMIS] })
oSection1:Cell("E1_VENCREA"):SetBlock({|| aReg[DT_VENC] })
oSection1:Cell("E1_HIST"):SetBlock({|| aReg[HIST] })
oSection1:Cell("E1_VLCRUZ"):SetBlock({|| aReg[DEBITO] })
oSection1:Cell("E2_VLCRUZ"):SetBlock({|| aReg[CREDITO] })

If mv_par03 == 2 // Referente a? Cliente / Fornecedor
	oSection1:Cell("E1_CLIENTE"):SetTitle("CODIGO"+CRLF+AllTrim("FORNEC ")) //"CODIGO""FORNEC "
	oSection1:Cell("A1_NOME"):SetTitle(AllTrim("NOME DO FORNECEDOR  ")) //"NOME DO FORNECEDOR  "
EndIf

oReport:OnPageBreak({||	If ( oReport:Page() > mv_par07, oReport:SetPageNumber(MV_PAR06), "") })

If ExistBlock("FR510TIP")
   cTipos   := ExecBlock("FR510TIP")
Endif

If cPaisLoc != "BRA"
	For nX := 1 to MoedFin()
		cSimbolo := GetMv("MV_SIMB"+Str(nX,1))
		If !Empty(cSimbolo)
			cSimb += PadR(cSimbolo,3)+","
		EndIf
		cSimbolo := ""
	Next nX
	cSimb  := Substr(cSimb,1,len(cSimb)-1)  //Contem os simbolos das moedas utilizadas pelo sistema
EndIf                                        //para realizar o filtro


//----------------------------------------------------------------
// Impress„o dos Termos (Abertura / Encerramento)            
//----------------------------------------------------------------
If mv_par08 != 3
	lImprimiu	:= .F.
	cArqAbert	:= SubStr(cArqRel,1,7)+"A.TRM"
	cArqEncer	:= SubStr(cArqRel,1,7)+"E.TRM"
	aVariaveis	:= {}
	dbSelectArea("SM0")

	For i := 1 to FCount()
		If FieldName(i) == "M0_CGC"
			AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
		Else
			If FieldName(i) == "M0_NOME"
				Loop
			Endif
			AADD(aVariaveis,{FieldName(i),FieldGet(i)})
		EndIf
	Next i

	SX1->(dbSeek( Padr( "FIN510" , Len(SX1->X1_GRUPO ) , ' ' ) + "01" ))

	While SX1->X1_GRUPO == Padr( "FIN510" , Len(SX1->X1_GRUPO ) , ' ' )
		If !empty(SX1->X1_VAR01)
			AADD(aVariaveis,{Rtrim(Upper(SX1->X1_VAR01)),&("MV_PAR"+SX1->X1_ORDEM)})
		EndIf
		SX1->(dbSkip())
	EndDo

	If mv_par08 == 1	// Termo de Abertura
		aSavSet := __SetSets()
		cArqAbert := CFGX024(cArqAbert,"Diario Auxiliar de Clientes/Fornecedores - SOMENTE BOL/DP /FT /NF /RC /TF /RC /RPA/REP")
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
		lImprimiu := ImpTerm2(cArqAbert,aVariaveis,,,,oReport)
		oReport:EndPage()
	ElseIf mv_par08 == 2	// Termo de Encerramento
		aSavSet := __SetSets()
		cArqEncer := CFGX024(cArqEncer,"Diario Auxiliar de Clientes/Fornecedores - SOMENTE BOL/DP /FT /NF /RC /TF /RC /RPA/REP")
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
		lImprimiu := ImpTerm2(cArqEncer,aVariaveis,,,,oReport)
		oReport:EndPage()
	Endif

	If mv_par09 == 1	// Impress„o apenas dos termos? SIN/NAO
		Return
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se seleciona tipos											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If mv_par15 == 1
//	finRTipos()
//Endif
cTipos += "BOL/DP /FT /NF /RC /TF /RC /RPA/REP/"   //  Leef - Pre seleção cfe chamado 42012 - Machado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ For‡a ser por filial quando exista somente 1 filial,indepen- ³
//³ dente da resposta                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mv_par14 := If(SM0->(Reccount()) == 1,1,mv_par14)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos												  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo := "DIARIO AUXILIAR DE C/C " + If(mv_par03 == 1,"CLIENTES","FORNECEDORES")+" - BOL/DP /FT /NF /RC /TF /RC /RPA/REP/"
oReport:SetTitle(cTitulo)

oReport:SetPageNumber(mv_par06) // Pagina Inicial

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho												  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam := TamSX3("E1_CLIENTE")
AADD(aCampos,{"CODIGO"  ,"C",aTam[1],aTam[2]})
aTam := TamSX3("E1_LOJA")
AADD(aCampos,{"LOJA"    ,"C",aTam[1],aTam[2]})
aTam := TamSX3("E1_EMISSAO")
AADD(aCampos,{"DATAX"   ,"D",aTam[1],aTam[2]})

If cPaisLoc $ "MEX"
	AADD(aCampos,{"NUMERO"  ,"C",26,0})
Else
	AADD(aCampos,{"NUMERO"  ,"C",16,0})
EndIf

aTam := TamSX3("E1_EMISSAO")
AADD(aCampos,{"EMISSAO" ,"D",aTam[1],aTam[2]})
aTam := TamSX3("E1_VENCREA")
AADD(aCampos,{"VENCREA","D",aTam[1],aTam[2]})
aTam := TamSX3("E1_VLCRUZ")
AADD(aCampos,{"VALOR"   ,"N",aTam[1],aTam[2]})
AADD(aCampos,{"HISTOR"  ,"C",40,0})
AADD(aCampos,{"DC"      ,"C",1,0})

//GESTAO - inicio
aTam := TamSX3("E1_FILORIG")
AADD(aCampos,{"FILORIG","C",aTam[1],aTam[2]})
//GESTAO - fim

If _oFINR5101 <> Nil
	_oFINR5101:Delete()
	_oFINR5101 := Nil
Endif

_oFINR5101 := FWTemporaryTable():New( "cNomeArq" )  
_oFINR5101:SetFields(aCampos) 	
_oFINR5101:AddIndex("1", {"DATAX","NUMERO","CODIGO","DC"}) 

//---------------------------------
//Criação da tabela temporaria
//---------------------------------
_oFINR5101:Create()	

//-----------------------------------------------------------------
// Localiza e grava titulos a receber dentro dos parametros
//-----------------------------------------------------------------
If mv_par03 == 1 // Referente a? Cliente / Fornecedor
	dbSelectArea("SE1")
	dbSetOrder(6)
	cCondE1 := ".T."
	cCampos := 	"E1_FILIAL,	E1_PREFIXO, E1_NUM,     E1_PARCELA, E1_TIPO,  	E1_NATUREZ, E1_CLIENTE,"+;
				"E1_LOJA,	E1_NOMCLI, 	E1_EMISSAO, E1_VENCTO,  E1_VENCREA, E1_VALOR, 	E1_BAIXA,  "+;
				"E1_HIST,   E1_SITUACA, E1_SALDO, 	E1_VALLIQ, 	E1_MOEDA,   E1_VLCRUZ , E1_DTFATUR,"+;
				"E1_ACRESC, E1_DECRESC, E1_NUMNOTA, E1_SERIE,   E1_STATUS, 	E1_TXMOEDA, E1_DESDOBR,"+;
				"E1_FILORIG "		/* GESTAO */

	cQuery := "SELECT " + cCampos + "FROM " + RetSqlName("SE1") + " WHERE"
	cIndE1 := IndexKey()
	
	//GESTAO - inicio
	cQuery += "E1_FILIAL " + GetRngFil( aSelFil, "SE1", .T., @cTmpFil) + " AND "
	Aadd(aTmpFil,cTmpFil)
	//GESTAO - fim
	cIndE1 := SqlOrder(cIndE1)

	dbSelectArea("SE1")
	dbCloseArea()
	dbSelectArea("SA1")

	If lFilOrig
		cQuery += " E1_FILORIG BETWEEN '" + mv_par25 + "' AND '" + mv_par26 + "' AND "
	EndIf

	cQuery += " E1_EMISSAO BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
	cQuery += " AND E1_CLIENTE BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
	cQuery += " AND E1_EMISSAO <= '" + DTOS(dDataBase) + "'"
	cQuery += " AND E1_TIPO NOT LIKE 'PR%'"
	If cPaisLoc <> "BRA"
		cQuery += " AND E1_TIPO NOT IN ('"+cSimb+"')"
	Endif
	cQuery += " AND E1_PREFIXO BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
	cQuery += " AND E1_NATUREZ BETWEEN '" + mv_par16 + "' AND '" + mv_par17 + "'"
	cQuery += " AND D_E_L_E_T_ = ' '"
	If !Empty(oSecFil:getSqlExp())
		cQuery += " AND " + oSecFil:getSqlExp() + " "
	EndIf
	cQuery += " ORDER BY " + cIndE1

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE1', .F., .T.)

	For ni := 1 to Len(aStru)
		If (aStru[ni,2] != 'C') .and. ( aStru[ni,1] $ cCampos)
			TCSetField('SE1', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
		Endif
	Next nI
	cCampos := ""

	dbSelectArea("SE1")

	While !Eof() .and. &(cCondE1)

		IF SE1->E1_CLIENTE < mv_par04 .or. SE1->E1_CLIENTE > mv_par05 .or. SE1->E1_EMISSAO > dDataBase
			SE1->(dbSkip())
			Loop
		Endif
		IF SE1->E1_TIPO $ MVPROVIS
			SE1->(dbSkip())
			Loop
		Endif

		//Seleciona clientes por Conta Contabil
		If mv_par22 == 1
			dbSelectArea("SA1")
			MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
			If SA1->A1_CONTA < mv_par23 .or. SA1->A1_CONTA > mv_par24
				dbSelectArea("SE1")
				SE1->(dbSkip())
				Loop
			EndIf
		EndIf

		If mv_par11 == 2 .and. SE1->E1_TIPO $ MVRECANT
			SE1->(dbSkip())
			Loop
		Endif

		If mv_par11 == 3 .and. !(SE1->E1_TIPO $ MVRECANT)
			SE1->(dbSkip())
			Loop
		Endif
        
        If cPaisLoc <> "BRA" .And. IsMoney(SE1->E1_TIPO)
			SE1->(dbSkip())
			Loop
		Endif
        
        If !Empty( mv_par12 )
			If SE1->E1_PREFIXO < mv_par12
				SE1->(dbSkip())
				Loop
			Endif
		Endif

		If !Empty( mv_par13 )
			If SE1->E1_PREFIXO > mv_par13
				SE1->(dbSkip())
				Loop
			Endif
		Endif

      If ( SE1->E1_NATUREZ < MV_PAR16 .Or. SE1->E1_NATUREZ > MV_PAR17 )
			SE1->(dbSkip())
			Loop
		Endif

		If ! Inside(SE1->E1_TIPO)
			SE1->(dbSkip())
			Loop
		Endif

		dbSelectArea("FI7")
		dbSetOrder(2)
	  	If !(FI7->(MsSeek(xFilial("FI7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))) .And. SE1->E1_DESDOBR $ "1#S"
			dbSelectArea("SE1")
		  	SE1->(dbSkip())
			Loop
		EndIf

		If mv_par18 == 1
			dDataConv := SE1->E1_EMISSAO
		Elseif mv_par18 == 2
			dDataConv := dDataBase
		Elseif mv_par18 == 3
			dDataConv := SE1->E1_VENCREA
		Else
			dDataConv := mv_par02
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava debito no arquivo de trabalho - Emiss„o					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("cNomeArq",.T.)
		Replace CODIGO 	With SE1->E1_CLIENTE
		Replace LOJA	With SE1->E1_LOJA
		Replace DATAX	With SE1->E1_EMISSAO
		Replace NUMERO 	With SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
		Replace EMISSAO	With SE1->E1_EMISSAO
		Replace VALOR	With If(MV_PAR18==1,SE1->E1_VLCRUZ,xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)))
		Replace HISTOR 	With Iif(Empty(SE1->E1_HIST),"STR0031",SE1->E1_HIST)
		Replace VENCREA	With SE1->E1_VENCREA
		Replace FILORIG	With SE1->E1_FILORIG	/* GESTAO */

		IF !SE1->E1_TIPO $ MVABATIM+"/"+MVRECANT+"/"+MV_CRNEG+"/PIS#COF#CSL" //PIS/COF/CSL = PCC Baixa CR
			Replace DC	With "D"
		Else
			Replace DC	With "C"    //Abatimentos/RA/NCC e PIS/COF/CSLL na Baixa CR
		Endif
		MsUnlock()
		//acrescimo
		If SE1->E1_ACRESC > 0 .And. SE1->E1_SALDO == SE1->E1_VALOR //Se não houver baixa, componho com o acréscimo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava debito no arquivo de trabalho - Emiss„o				 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("cNomeArq",.T.)
			Replace CODIGO 	With SE1->E1_CLIENTE
			Replace LOJA	With SE1->E1_LOJA
			Replace DATAX	With SE1->E1_EMISSAO
			Replace NUMERO 	With SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
			Replace EMISSAO	With SE1->E1_EMISSAO
			Replace VALOR	With If(MV_PAR18==1,SE1->E1_ACRESC,xMoeda(SE1->E1_ACRESC,SE1->E1_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)))
			Replace HISTOR 	With "ACRESC.S/EM.TITULO"  //"ACRESC.S/EM.TITULO"
			Replace VENCREA	With SE1->E1_VENCREA
			Replace FILORIG	With SE1->E1_FILORIG	/* GESTAO */

			IF !SE1->E1_TIPO $ MVABATIM .and. ! ( SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG )
				Replace DC	With "D"
			Else
				Replace DC	With "C"    //Abatimentos/RA/NCC
			Endif
			MsUnlock()
		EndIf
        //Decrescimo
		If SE1->E1_DECRESC > 0 .And. SE1->E1_SALDO == SE1->E1_VALOR //Se não houver baixa, componho com o decréscimo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava debito no arquivo de trabalho - Emiss„o				 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("cNomeArq",.T.)
			Replace CODIGO 	With SE1->E1_CLIENTE
			Replace LOJA	With SE1->E1_LOJA
			Replace DATAX	With SE1->E1_EMISSAO
			Replace NUMERO 	With SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
			Replace EMISSAO	With SE1->E1_EMISSAO
			Replace VALOR	With If(MV_PAR18==1,SE1->E1_DECRESC,xMoeda(SE1->E1_DECRESC,SE1->E1_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)))
			Replace HISTOR 	With "DECRESC.S/EM.TITULO" // "DECRESC.S/EM.TITULO"
			Replace VENCREA	With SE1->E1_VENCREA
			Replace FILORIG	With SE1->E1_FILORIG	/* GESTAO */

			IF !SE1->E1_TIPO $ MVABATIM .and. ! ( SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG )
				Replace DC	With "C" //"D"
			Else
				Replace DC	With "D" //"C"    //Abatimentos/RA/NCC
			Endif
			MsUnlock()
		EndIf
		dbSelectArea("SE1")
		dbSkip()
	Enddo

	DBSelectArea("SE1")
	DbCloseArea()
	ChkFile("SE1")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza e grava titulos a pagar dentro dos parametros		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par03 == 2 // Referente a? Cliente / Fornecedor
	aStru := SE2->(dbStruct())
	dbSelectArea("SE2")
	cCondE2:=".T."
	cCampos := 	"E2_FILIAL, E2_PREFIXO, E2_NUM,		E2_PARCELA, E2_TIPO, 	E2_NATUREZ, E2_FORNECE, "+;
				"E2_LOJA, 	E2_NOMFOR, 	E2_EMISSAO, E2_VENCTO, 	E2_VENCREA, E2_VALOR, 	E2_BAIXA,"+;
				"E2_EMIS1, 	E2_HIST, 	E2_SALDO, 	E2_VALLIQ, 	E2_MOEDA, 	E2_FATURA, 	E2_VLCRUZ,"+;
				"E2_ACRESC, E2_DECRESC, E2_DTFATUR, E2_TXMOEDA,E2_DESDOBR, E2_FILORIG "		/* GESTAO */

	cQuery := "SELECT " + cCampos + "FROM " + RetSqlName("SE2") + " WHERE"
	cIndE2	:=IndexKey()
	/*
	GESTAO - inicio */
	cQuery += "E2_FILIAL " + GetRngFil( aSelFil, "SE2", .T., @cTmpFil) + " AND "
	Aadd(aTmpFil,cTmpFil)
	/* GESTAO - fim
	*/
	cIndE2 := SqlOrder(cIndE2)

	dbSelectArea("SE2")
	dbCloseArea()
	dbSelectArea("SA1")

	If lFilOrig
		cQuery += " E2_FILORIG BETWEEN '" + mv_par25 + "' AND '" + mv_par26 + "' AND "
	EndIf

	cQuery += " E2_EMIS1 BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
	cQuery += " AND E2_FORNECE BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
	cQuery += " AND E2_EMIS1 <= '" + DTOS(dDataBase) + "'"
	cQuery += " AND E2_PREFIXO BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
	cQuery += " AND E2_NATUREZ BETWEEN '" + mv_par16 + "' AND '" + mv_par17 + "'"
	cQuery += " AND D_E_L_E_T_ = ' '"
	If !Empty(oSecFil:getSqlExp())
		cQuery += " AND " + oSecFil:getSqlExp() + " "
	EndIf
	cQuery += " ORDER BY " + cIndE2

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE2', .F., .T.)

	For ni := 1 to Len(aStru)
		If (aStru[ni,2] != 'C') .and. (aStru[ni,1] $ cCampos)
			TCSetField('SE2', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
		Endif
	Next
	cCampos := ""

	While !Eof() .and. &(cCondE2)

		IF SE2->E2_FORNECE < mv_par04 .or. SE2->E2_FORNECE > mv_par05 .or. SE2->E2_EMIS1 > dDataBase
			dbskip()
			Loop
		Endif

		If mv_par03 == 1 .or. SE2->E2_TIPO $ MVPROVIS
			SE2->(dbSkip())
			Loop
		Endif

		//Seleciona clientes por Conta Contabil
		If mv_par22 == 1
			dbSelectArea("SA2")
			MsSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
			If SA2->A2_CONTA < mv_par23 .or. SA2->A2_CONTA > mv_par24
				dbSelectArea("SE2")
				SE2->(dbSkip())
				Loop
			EndIf
		EndIf

		If mv_par11 == 2 .and. (SE2->E2_TIPO $ MVPAGANT)
			SE2->(dbSkip())
			Loop
		Endif

		If mv_par11 == 3 .and. ! ( SE2->E2_TIPO $ MVPAGANT)
			SE2->(dbSkip())
			Loop
		Endif

		If !Empty( mv_par12 )
			If SE2->E2_PREFIXO < mv_par12
				SE2->(dbSkip())
				Loop
			Endif
		Endif

		If !Empty( mv_par13 )
			If SE2->E2_PREFIXO > mv_par13
				SE2->(dbSkip())
				Loop
			Endif
		Endif

		If ( SE2->E2_NATUREZ < MV_PAR16 .Or. SE2->E2_NATUREZ > MV_PAR17 )
			SE2->(dbSkip())
			Loop
		Endif

		If !Inside(SE2->E2_TIPO)
			SE2->(dbSkip())
			Loop
		Endif

		If !lDesdobr
			dbSelectArea("FI8")
			dbSetOrder(2)
		  	If !(FI8->(MsSeek(xFilial("FI8")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))) .And. SE2->E2_DESDOBR $ "1#S"
				dbSelectArea("SE2")
			  	SE2->(dbSkip())
			Loop
			EndIf

		EndIf

		If mv_par18 == 1
			dDataConv := SE2->E2_EMIS1			// emissao da contabilizacao
		Elseif mv_par18 == 2
			dDataConv := dDataBase
		Elseif mv_par18 == 3
			dDataConv := SE2->E2_VENCREA
		Else
			dDataConv := mv_par02
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava credito no arquivo de trabalho	- Emiss„o              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("cNomeArq",.T.)
		Replace CODIGO  With SE2->E2_FORNECE
		Replace LOJA	With SE2->E2_LOJA
		Replace DATAX	With SE2->E2_EMIS1
		Replace NUMERO  With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
		Replace EMISSAO With SE2->E2_EMISSAO
		Replace VALOR	With If(MV_PAR18==1,SE2->E2_VLCRUZ,xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0)))
		Replace HISTOR  With Iif(Empty(SE2->E2_HIST),"STR0031",SE2->E2_HIST)
		Replace VENCREA With SE2->E2_VENCREA
		Replace FILORIG	With SE2->E2_FILORIG		/* GESTAO */

		If !(SE2->E2_TIPO $ MVABATIM) .and. ! ( SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG)
			Replace DC		With "C"
		Else
			Replace DC		With "D"    //Abatimentos
		Endif
		MsUnlock()
		//Abatimentos que fizeram parte da fatura
		IF SE2->E2_TIPO $ MVABATIM .and. !Empty(SE2->E2_FATURA) .and. ;
				SE2->E2_FATURA != "NOTFAT" .and. SE2->E2_DTFATUR <= mv_par02

			Reclock("cNomeArq",.T.)
			Replace CODIGO 	With SE2->E2_FORNECE
			Replace LOJA	With SE2->E2_LOJA
			Replace DATAX	With SE2->E2_DTFATUR
			Replace NUMERO 	With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
			Replace EMISSAO	With SE2->E2_DTFATUR
			Replace VALOR	With If(MV_PAR18==1,SE2->E2_VLCRUZ,xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,dDataConv))
			Replace HISTOR 	With "BX EMIS FAT " + SE2->E2_FATURA  //"BX EMIS FAT "
			Replace VENCREA	With SE2->E2_VENCREA
			Replace DC		With "C"
			Replace FILORIG	With SE2->E2_FILORIG		/* GESTAO */
			MsUnlock()
   		Endif
		//Acrescimo
		If SE2->E2_ACRESC > 0  .And. SE2->E2_SALDO > 0  .and. Empty (SE2->E2_BAIXA)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava credito no arquivo de trabalho	- Emiss„o              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("cNomeArq",.T.)
			Replace CODIGO  With SE2->E2_FORNECE
			Replace LOJA	With SE2->E2_LOJA
			Replace DATAX	With SE2->E2_EMIS1
			Replace NUMERO  With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
			Replace EMISSAO With SE2->E2_EMISSAO
			Replace VALOR	With If(MV_PAR18==1,SE2->E2_ACRESC,xMoeda(SE2->E2_ACRESC,SE2->E2_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0)))
			Replace HISTOR  With "ACRESC.S/EM.TITULO"  //"ACRESC.S/EM.TITULO"
			Replace VENCREA With SE2->E2_VENCREA
			Replace FILORIG	With SE2->E2_FILORIG		/* GESTAO */

			If !(SE2->E2_TIPO $ MVABATIM) .and. ! ( SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG)
				Replace DC	With "C"
			Else
				Replace DC	With "D"    //Abatimentos
			Endif
			MsUnlock()
		EndIf
		//Decrescimo
		If SE2->E2_DECRESC > 0 .And. SE2->E2_SALDO > 0 .and. Empty (SE2->E2_BAIXA)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava credito no arquivo de trabalho	- Emiss„o              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("cNomeArq",.T.)
			Replace CODIGO  With SE2->E2_FORNECE
			Replace LOJA	With SE2->E2_LOJA
			Replace DATAX	With SE2->E2_EMIS1
			Replace NUMERO  With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
			Replace EMISSAO With SE2->E2_EMISSAO
			Replace VALOR	With If(MV_PAR18==1,SE2->E2_DECRESC,xMoeda(SE2->E2_DECRESC,SE2->E2_MOEDA,1,dDataConv,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0)))
			Replace HISTOR  With "DECRESC.S/EM.TITULO" // "DECRESC.S/EM.TITULO"
			Replace VENCREA With SE2->E2_VENCREA
			Replace FILORIG	With SE2->E2_FILORIG		/* GESTAO */

			If !(SE2->E2_TIPO $ MVABATIM) .and. ! ( SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG)
				Replace DC		With "D" //"C"
			Else
				Replace DC		With "C" //"D"    //Abatimentos
			Endif
			MsUnlock()
		EndIf
		dbSelectArea("SE2")
		dbSkip()
	Enddo

	DBSelectArea("SE2")
	DbCloseArea()
	ChkFile("SE2")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza na movimenta‡„o banc ria, os titulos do periodo	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")
dbSetOrder(4)

cAliasTmp := "NEWSE5"
aStru := SE5->(dbStruct())
cCondE5:=".T."
cCampos := 	"E5_FILIAL, E5_DATA, E5_TIPO, E5_MOEDA, E5_VALOR, E5_NATUREZ, E5_BANCO,"+;
			"E5_AGENCIA, E5_CONTA, E5_NUMCHEQ, E5_VENCTO, E5_RECPAG, E5_HISTOR, "+;
			"E5_TIPODOC, E5_VLMOED2, E5_SITUACA, E5_PREFIXO, E5_NUMERO, E5_PARCELA,"+;
			"E5_CLIFOR, E5_LOJA, E5_DTDIGIT, E5_MOTBX, E5_SEQ, E5_ORDREC, E5_VLJUROS,"+;
			"E5_VLMULTA, E5_VLCORRE, E5_VLDESCO, E5_FATURA, E5_TXMOEDA, E5_CLIENTE, "+;
			"E5_FORNECE, E5_VRETPIS, E5_VRETCOF, E5_VRETCSL, E5_PRETPIS, E5_PRETCOF,"+;
			"E5_PRETCSL, E5_FILORIG, E5_TABORI, E5_IDORIG "		/* GESTAO */

cQuery := "SELECT " + cCampos + " FROM " + RetSqlName("SE5") + " WHERE"
cIndE5	:=IndexKey()
	/*
	GESTAO - inicio */
	cQuery += " E5_FILIAL " + GetRngFil( aSelFil, "SE5", .T., @cTmpFil) + " AND "
	Aadd(aTmpFil,cTmpFil)
	/* GESTAO - fim
	*/
cIndE5 := SqlOrder(cIndE5)
dbSelectArea("SA1")

If lFilOrig
	cQuery += " E5_FILORIG BETWEEN '" + mv_par25 + "' AND '" + mv_par26 + "' AND "
EndIf

cQuery += " E5_DTDIGIT BETWEEN '" + DTOS(mv_par01) + "' AND '" + DTOS(mv_par02) + "'"
cQuery += " AND E5_NUMERO <> '" +space(TamSX3("E5_NUMERO")[1])+"'"
cQuery += " AND E5_SITUACA <> 'C'"
cQuery += " AND (E5_VALOR <> 0 OR (E5_VLDESCO > 0 AND E5_VALOR = 0))"
cQuery += " AND E5_DTDIGIT <= '"+DTOS(dDataBase)+ "'"
cQuery += " AND E5_CLIFOR BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
cQuery += " AND E5_PREFIXO BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
cQuery += " AND E5_NATUREZ BETWEEN '" + mv_par16 + "' AND '" + mv_par17 + "'"
cQuery += " AND E5_TIPODOC IN ('VL','VM','BA','CP','LJ','V2','ES','PA','RA','VA')"
cQuery += " AND D_E_L_E_T_ = ' '"
If cPaisLoc <> "BRA"
	cQuery += " AND (E5_TIPO NOT IN ('"+cSimb+"') AND E5_TIPODOC <> 'LJ' ) "
Endif
If mv_par03 == 1
	cQuery += " AND ((E5_RECPAG = 'R')"
	cQuery += " OR (E5_TIPODOC = 'ES' AND E5_RECPAG = 'P')"
	cQuery += " OR (E5_TIPO IN "+FormatIn(MV_CRNEG+"|"+MVRECANT,If("|"$MV_CRNEG+"|"+MVRECANT,"|",","))+" AND E5_RECPAG = 'P'))"
Endif
If mv_par03 == 2
	cQuery += " AND ((E5_RECPAG = 'P')"
	cQuery += " OR  (E5_TIPODOC = 'ES' AND E5_RECPAG = 'R')"
	cQuery += " OR  (E5_TIPO IN "+FormatIn(MV_CPNEG+"|"+MVPAGANT,If("|"$MV_CPNEG+"|"+MVPAGANT,"|",","))+" AND E5_RECPAG = 'R'))"
Endif

cQuery += " ORDER BY " + cIndE5

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTmp, .F., .T.)

For ni := 1 to Len(aStru)
	If (aStru[ni,2] != 'C') .and. (aStru[ni,1] $ cCampos)
		TCSetField(cAliasTmp, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
	Endif
Next
cCampos := ""

dbSelectArea(cAliasTmp)

While (cAliasTmp)->(!Eof()) .and. &(cCondE5)

	// Se for um recebimento de Titulo pago em dinheiro originado pelo SIGALOJA, nao imprime o mov.
	If (cAliasTmp)->E5_TIPODOC == "BA" .AND. (cAliasTmp)->E5_MOTBX == "LOJ" .AND. IsMoney((cAliasTmp)->E5_MOEDA)
		(cAliasTmp)->(dbSkip())
		Loop
	EndIf

	IF (Empty(E5_NUMERO)) .or. (E5_SITUACA = "C") .or. (E5_DTDIGIT > dDataBase)
		(cAliasTmp)->(dbskip())
		Loop
	Endif
	If	!(cAliasTmp)->E5_TIPODOC $ "VL/VM/BA/CP/V2/LJ/ES/PA/RA"
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	If (cAliasTmp)->E5_MOTBX == "DSD"
		(cAliasTmp)->(dbSkip())
		Loop
	EndIf
    //Ignorar baixas do Loja de titulos a vista
	If cPaisLoc <> "BRA" .And. E5_RECPAG=='R' .And. IsMoney((cAliasTmp)->E5_TIPO) .And. E5_TIPODOC == "LJ"
		(cAliasTmp)->(dbSkip())
		Loop
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe estorno para esta baixa                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lTemBxCan := .F.
	dbSelectArea(cAliasTmp)
	If Fr510BxCanc((cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
			If mv_par19 == 2
			(cAliasTmp)->( dbSkip())
			Loop
		Else
			lTemBxCan := .T.
		EndIf
	Endif

	//Movimentacao de Adiantamentos (PA/RA)
	If	((cAliasTmp)->E5_TIPO $ MVRECANT .and. (cAliasTmp)->E5_TIPODOC == "RA" .and. !lRaRtImp ) .or. ((cAliasTmp)->E5_TIPO $ MVPAGANT .and. (cAliasTmp)->E5_TIPODOC == "PA")
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	If	((cAliasTmp)->E5_TIPO $ MVRECANT) .and. (cAliasTmp)->E5_TIPODOC == "ES" .and. mv_par03 == 1
		dbSelectArea("SE1")
		/*
		GESTAO - inicio */
		SE1->(dbSetOrder(1))
		SE1->(dbSeek(xFilial("SE1",(cAliasTmp)->E5_FILORIG)+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))
		/* GESTAO - fim
		*/
		If !(Found())
			dbSelectArea(cAliasTmp)
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif

	If	((cAliasTmp)->E5_TIPO $ MVPAGANT) .and. (cAliasTmp)->E5_TIPODOC == "ES"  .and. mv_par03 == 2
		dbSelectArea("SE2")
		/*
		GESTAO - iniciio */
		SE2->(dbSetOrder(1))
		SE2->(dbSeek(xFilial("SE2",(cAliasTmp)->E5_FILORIG)+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
		/* GESTAO - fim
		*/
		If !(Found())
			dbSelectArea(cAliasTmp)
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif
	dbSelectArea(cAliasTmp)

	IF E5_DTDIGIT < mv_par01 .or. E5_DTDIGIT > mv_par02
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	IF E5_CLIFOR < mv_par04  .or. E5_CLIFOR > mv_par05
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	If !Empty( mv_par12 )
		If (cAliasTmp)->E5_PREFIXO < mv_par12
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif

	If !Empty( mv_par13 )
		If (cAliasTmp)->E5_PREFIXO > mv_par13
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif
	If ( (cAliasTmp)->E5_NATUREZ < MV_PAR16 .Or. (cAliasTmp)->E5_NATUREZ > MV_PAR17 )
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	If (cAliasTmp)->E5_RECPAG == "R" .and. mv_par03 == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par11 == 2 .and. (E5_TIPO $ MVRECANT) // So'Normais
			(cAliasTmp)->(dbSkip())
			Loop
		Endif

		If mv_par11 == 3 .and. !(E5_TIPO $ MVRECANT)  //So'Adiantamentos
			(cAliasTmp)->(dbSkip())
			Loop
		Endif

	ElseIf (cAliasTmp)->E5_RECPAG == "P" .and. mv_par03 == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par11 == 2 .and. (E5_TIPO $ MVPAGANT) // So'Normais
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
		If mv_par11 == 3 .and. !(E5_TIPO $ MVPAGANT) //So'Adiantamentos
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ignora PA's pagos com Junta de Cheque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (E5_TIPO $ MVPAGANT) .and. E5_TIPODOC == "BA" .And. !E5_MOTBX $ "CMP"
			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif

	If mv_par03 == 1 .and. (cAliasTmp)->E5_RECPAG == "R" .and. (cAliasTmp)->E5_TIPODOC =="ES" .and. !((cAliasTmp)->E5_TIPO $ MVRECANT+"/"+MV_CRNEG)
		(cAliasTmp)->(dbSkip())
		loop
	Elseif mv_par03 == 2 .and. (cAliasTmp)->E5_RECPAG == "P" .and. (cAliasTmp)->E5_TIPODOC =="ES"  .and. !((cAliasTmp)->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG)
		(cAliasTmp)->(dbSkip())
		loop
	Endif

	IF mv_par03 == 1 .and. (cAliasTmp)->E5_RECPAG != "R"
		If (!((cAliasTmp)->E5_TIPO $ MVRECANT+"/"+MV_CRNEG ) .AND. (cAliasTmp)->E5_TIPODOC !="ES") .or. ; //Baixa de RA
			((cAliasTmp)->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .AND. (cAliasTmp)->E5_TIPODOC =="ES") .or. ; //Estorno da Baixa de PA
			(( (cAliasTmp)->E5_TIPO $ MVRECANT) .AND. mv_par11 == 2).or. ;
			(!((cAliasTmp)->E5_TIPO $ MVRECANT) .AND. mv_par11 == 3)

			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif
	IF mv_par03 == 2 .and. (cAliasTmp)->E5_RECPAG != "P"
		If (!( (cAliasTmp)->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG ) .AND. (cAliasTmp)->E5_TIPODOC !="ES") .or.;   //Baixa de PA
			((cAliasTmp)->E5_TIPO $ MVRECANT+"/"+MV_CRNEG .AND. (cAliasTmp)->E5_TIPODOC =="ES") .or. ; //Estorno da Baixa de RA
			(( (cAliasTmp)->E5_TIPO $ MVPAGANT) .AND. mv_par11 == 2).or. ;
			(!((cAliasTmp)->E5_TIPO $ MVPAGANT) .AND. mv_par11 == 3)

			(cAliasTmp)->(dbSkip())
			Loop
		Endif
	Endif

	If mv_par03 == 1 		 // Se for baixa de adiantamentos
		If (cAliasTmp)->E5_RECPAG == "R" .and. E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .AND. (cAliasTmp)->E5_TIPODOC $ "VL/BA/DC/D2/MT/JR/J2/M2/CM/C2/CX/VA"
			(cAliasTmp)->(dbSkip())
			LOOP
		Endif
	Endif

	If mv_par03 == 2			// Se for baixa de adiantamentos
		If (cAliasTmp)->E5_RECPAG == "P" .and. E5_TIPO $ MVRECANT+"/"+MV_CRNEG .AND. (cAliasTmp)->E5_TIPODOC $ "VL/BA/DC/D2/MT/JR/J2/M2/CM/C2/CX/VA"
			(cAliasTmp)->(dbSkip())
			LOOP
		Endif
	Endif

	If cPaisLoc<>"BRA" .and. E5_TIPO=="EF |TF" .and. !Empty(E5_ORDREC)
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	If ! Inside((cAliasTmp)->E5_TIPO)
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	IF Empty(E5_NUMERO) .or. E5_SITUACA = "C"
		(cAliasTmp)->(dbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza o cliente ou fornecedor								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCarteira := E5_RECPAG
	If E5_RECPAG == "R"
		If ( E5_TIPO$ MVPAGANT+"/"+MV_CPNEG).and.E5_TIPODOC $ "BAüVL" ;
				.OR. E5_TIPODOC =="ES"
			cCarteira := "P"        //Baixa de adiantamento (inverte)
		Endif
		IF	(E5_TIPO$ MVRECANT+"/"+MV_CRNEG)
			cCarteira := "R"		  //Cancelamento da Baixa Adiantamento
		Endif
	Endif

	If E5_RECPAG == "P"
		If (E5_TIPO$MVRECANT+"/"+MV_CRNEG).and.E5_TIPODOC $ "BAüVL" ;
				.OR. E5_TIPODOC =="ES"
			cCarteira := "R"        //Baixa de adiantamento (inverte)
		Endif
		IF	(E5_TIPO$ MVPAGANT+"/"+MV_CPNEG)
			cCarteira := "P"		  //Cancelamento da Baixa Adiantamento
		Endif
	Endif

	dbSelectArea(cAliasTmp)
	IF cCarteira == "R"
		/*
		GESTAO - inicio */
		SE1->(dbSetOrder(1))
		SE1->(dbSeek(xFilial("SE1",(cAliasTmp)->E5_FILORIG)+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)))
		/* GESTAO - fim
		*/
		If SE1->(!Found())
			dbSelectArea(cAliasTmp)
			DbSkip()
			Loop
		Else
			//Seleciona clientes por Conta Contabil
			If mv_par22 == 1
				dbSelectArea("SA1")
				MsSeek(xFilial("SA1",SE1->E1_FILORIG)+SE1->E1_CLIENTE+SE1->E1_LOJA)
				If SA1->A1_CONTA < mv_par23 .or. SA1->A1_CONTA > mv_par24
					dbSelectArea(cAliasTmp)
					dbSkip()
					Loop
				Endif
			Endif
		Endif
	Else
		/*
		GESTAO - inicio */
		SE2->(dbSetOrder(1))
		SE2->(dbSeek(xFilial("SE2",(cAliasTmp)->E5_FILORIG)+(cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
		/* GESTAO - fim
		*/
		If SE2->(!Found())
			dbSelectArea(cAliasTmp)
			DbSkip()
			Loop
		Else
			//Seleciona clientes por Conta Contabil
			If mv_par22 == 1
				dbSelectArea("SA2")
				MsSeek(xFilial("SA2",SE2->E2_FILORIG)+SE2->E2_FORNECE+SE2->E2_LOJA)
				If SA2->A2_CONTA < mv_par23 .or. SA2->A2_CONTA > mv_par24
					dbSelectArea(cAliasTmp)
					dbSkip()
					Loop
				Endif
			Endif
		Endif
	Endif
	IF cCarteira == "R"
		dEmissao:=SE1->E1_EMISSAO
		dVencto :=SE1->E1_VENCREA
		nMoedaT	:=	SE1->E1_MOEDA
		If mv_par18 == 1
			dDataConv := SE1->E1_EMISSAO
		Elseif mv_par18 == 2
			dDataConv := dDataBase
		Elseif mv_par18 == 3
			dDataConv := SE1->E1_VENCREA
		Else
			dDataConv := mv_par02
		Endif
	Else
		dEmissao:=SE2->E2_EMISSAO
		dVencto :=SE2->E2_VENCREA
		nMoedaT	:=	SE2->E2_MOEDA
		If mv_par18 == 1
			dDataConv := SE2->E2_EMIS1
		Elseif mv_par18 == 2
			dDataConv := dDataBase
		Elseif mv_par18 == 3
			dDataConv := SE2->E2_VENCREA
		Else
			dDataConv := mv_par02
		Endif
	Endif
	aDados[1] := (cAliasTmp)->E5_CLIFOR
	aDados[2] := (cAliasTmp)->E5_LOJA
	aDados[3] := (cAliasTmp)->E5_DTDIGIT
	aDados[4] := (cAliasTmp)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA)
	aDados[5] := (cAliasTmp)->E5_DATA
	aDados[6] := (cAliasTmp)->E5_HISTOR
	aDados[7] := (cAliasTmp)->E5_RECPAG
	aDados[8] := (cAliasTmp)->E5_TIPO
	aDados[9] := (cAliasTmp)->E5_TIPODOC
	aDados[10] := (cAliasTmp)->E5_FILORIG
	JaImpDsPCC := .F.

	nValliq := xMoeda((cAliasTmp)->E5_VALOR,nMoedaT,1,IIf(MV_PAR18!=1,dDataConv,(cAliasTmp)->E5_DATA),,(cAliasTMP)->E5_TXMOEDA) 

	If mv_par10 == 2  //  Nao Imprime valor Financeiro
		If cPaisLoc == "BRA"
			nValliq -=	(cAliasTmp)->(E5_VLJUROS + E5_VLMULTA + E5_VLCORRE - E5_VLDESCO)
		Else
			nVlFin := (cAliasTmp)->(E5_VLJUROS + E5_VLMULTA + E5_VLCORRE - E5_VLDESCO)

			//Converto titulos em moeda forte para data limite do relat[orio
			If MV_PAR18!=1
				//Acho valor em dolar do dia da baixa
				nVlFin := Round(NoRound(xMoeda(nVlFin,1,nMoedaT,(cAliasTmp)->E5_DATA,3),3),2)

				//Acho valor em dolar do dia da data conforme mv_par18
				nVlFin := Round(NoRound(xMoeda(nVlFin,nMoedaT,1,dDataConv,3),3),2)
			Endif
			nValliq -=	nVlFin
		Endif
	Endif
	If (cAliasTmp)->E5_TIPODOC == "VM" // Correcao Monetaria
		GravaTrab("C",dEmissao,dVencto,nValliq,aDados,dDataConv,cAliasTmp)  // Registro principal
	ElseIf nValliq > 0
		GravaTrab("B",dEmissao,dVencto,nValliq,aDados,dDataConv,cAliasTmp)  // Registro principal
	Endif
	dbSelectArea(cAliasTmp)
	If mv_par10 == 1 .and. !lTemBxCan  // Imprime valor financeiro
		For n := 1 to 5
			Do Case
				Case n == 1
					cCampo := "E5_VLJUROS"
					cTipo  := "J"
					aDados[6] := "Juros s/ Baixa" //"Juros s/ Baixa"
				Case n == 2
					cCampo := "E5_VLMULTA"
					cTipo  := "M"
					aDados[6] := "Multa s/ Baixa" //"Multa s/ Baixa"
				Case n == 3
					cCampo := "E5_VLDESCO"
					cTipo  := "D"
					aDados[6] := "Desconto s/ Baixa" //"Desconto s/ Baixa"
				Case n == 4
					cCampo := "E5_VLCORRE"
					cTipo  := "C"
					aDados[6] := "C.Monetaria s/ Baixa" //"C.Monetaria s/ Baixa"
				Case n == 5
					nVa	:= IIf( lFxLoadFK6, FxLoadFK6((cAliasTmp)->E5_TABORI,(cAliasTmp)->E5_IDORIG,"VA")[1][2], 0 ) 
					cTipo  := "V"
					aDados[6] :=  "Valor acessório s/ Baixa" //"Valor acessório s/ Baixa"
			EndCase
			
			If n < 5 
				If &(cCampo) != 0 .and. cPaisLoc == "BRA"
					GravaTrab(cTipo,dEmissao,dVencto,&(cCampo),aDados,dDataConv,cAliasTmp)  // Registro principal

				ElseIf &(cCampo) != 0 .and. cPaisLoc != "BRA"
					nVlFin := &(cCampo)

					//Converto titulos em moeda forte para data limite do relat[orio
					If MV_PAR18!=1
						//Acho valor em dolar do dia da baixa
						nVlFin := Round(NoRound(xMoeda(nVlFin,1,nMoedaT,(cAliasTmp)->E5_DATA,3),3),2)	

						//Acho valor em dolar do dia limite do relat[orio	
						nVlFin := Round(NoRound(xMoeda(nVlFin,nMoedaT,1,dDataConv,3),3),2)
					Endif	
				Endif
			ElseIf n == 5  .And. nVa <> 0 
				If cPaisLoc == "BRA"	
					GravaTrab(cTipo,dEmissao,dVencto,nVa,aDados,dDataConv,cAliasTmp)  // Registro principal
				Else
					nVlFin := nVa

					//Converto titulos em moeda forte para data limite do relat[orio
					If MV_PAR18!=1
						//Acho valor em dolar do dia da baixa
						nVlFin := Round(NoRound(xMoeda(nVlFin,1,nMoedaT,(cAliasTmp)->E5_DATA,3),3),2)	

						//Acho valor em dolar do dia limite do relat[orio	
						nVlFin := Round(NoRound(xMoeda(nVlFin,nMoedaT,1,dDataConv,3),3),2)
					Endif					
				EndIf
			EndIf	
		Next
	Endif
	dbSelectArea(cAliasTmp)
	dbSkip()
Enddo

/*
GESTAO - inicio */
If !Empty(aTmpFil)
	For nX := 1 To Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])
	Next
Endif
/* GESTAO - fim
*/
DBSelectArea(cAliasTmp)
DbCloseArea()
ChkFile("SE5")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia rotina de impressao											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cNomeArq")
dbGoTop()

oReport:SetMeter(cNomeArq->(RecCount()))

oBreak := TRBreak():New(oSection1,oSection1:Cell("E1_EMISSAO"),"TOTAL DO DIA " + DtoC(cNomeArq->DATAX),.F.) //"TOTAL DO DIA "

oBreak:SetTotalInLine(.F.)
oBreak:OnBreak({|x,y|cTotDia:=OemToAnsi("TOTAL DO DIA ")+DtoC(x)})   //"TOTAL DO DIA "
oBreak:SetTotalText({||cTotDia})

If mv_par09 == 2	// Impress„o apenas dos termos? SIN/NAO
	oTotDia:=TRFunction():New(oSection1:Cell("E1_VLCRUZ"),"T_DEBITO","SUM",oBreak,,,,.F.,.T.)
	oTotDia:SetCondition({ || lSomaTot})
	oTotDia:=TRFunction():New(oSection1:Cell("E2_VLCRUZ"),"T_CREDITO","SUM",oBreak,,,,.F.,.T.)
	oTotDia:SetCondition({ || lSomaTot})
	oSection1:SetTotalInLine(.F.)
	oReport:SetTotalInLine(.F.)
EndIf

oSection1:Init()

While !Eof()

	IF nQuebra == 0
		dData := DATAX
		nTotTit := 0
		nQuebra := 1
	Endif

	IF dData != DATAX
		nGerTit += nTotTit
		nQuebra := 0
		Loop
	Endif

	oReport:IncMeter()

	aReg[DT]			:= DATAX
	aReg[FILIALORIG]	:= FILORIG		/* GESTAO */
	aReg[PREFI]			:= Substr(NUMERO,1,3)
	If cPaisLoc $ "MEX"
		aReg[TIT]		:= Substr(NUMERO,4,nTamNro+3)
	ELSE
		aReg[TIT]		:= Substr(NUMERO,4,nTamNro)
	EndIf
	aReg[PARCELA]		:= Substr(NUMERO,nTamNro+4,3)
	aReg[COD_CLI]		:= CODIGO
	/*
	GESTAO - inicio */
	IF mv_par03 == 1
		dbSelectArea("SA1")
		dbSeek(xFilial("SA1",cNomeArq->FILORIG)+cNomeArq->CODIGO+cNomeArq->LOJA)
	Else
		dbSelectArea("SA2")
		dbSeek(xFilial("SA2",cNomeArq->FILORIG)+cNomeArq->CODIGO+cNomeArq->LOJA)
	Endif
	/* GESTAO - fim
	*/
	aReg[NOM_CLI] := If(mv_par03==1,Substr(SA1->A1_NOME,1,35),Substr(SA2->A2_NOME,1,35))
	Select cNomeArq
	aReg[DT_EMIS]	:= EMISSAO
	aReg[DT_VENC]	:= VENCREA
	aReg[HIST]		:= HISTOR

   If DC = "D"
		aReg[DEBITO]	:= VALOR
	Else
		aReg[CREDITO]	:= VALOR
	EndIf

	oSection1:PrintLine()		/* GESTAO */
	aFill(aReg,nil)

	nTotTit ++

	dbSkip()
Enddo

nGerTit += nTotTit

oReport:SetTotalText("T O T A L  G E R A L ->" + Transform(nGerTit,"99999") + " " + "Movimentacoes") //"T O T A L  G E R A L ->" #### "Movimentacoes"

oSection1:Finish()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga arquivo e indice temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cNomeArq")
dbCloseArea()

//Deleta tabela temporária no banco de dados
If _oFINR5101 <> Nil
	_oFINR5101:Delete()
	_oFINR5101 := Nil
Endif

dbSelectArea("SE1")
dbCloseArea()
ChKFile("SE1")
dbSelectArea("SE1")
dbSetOrder(1)

dbSelectArea("SE2")
dbCloseArea()
ChKFile("SE2")
dbSelectArea("SE2")
dbSetOrder(1)

dbSelectArea("SE5")
dbSetOrder(1)

For nI:=1 to Len(aInd)
	If File(aInd[nI]+OrdBagExt())
		Ferase(aInd[nI]+OrdBagExt())
	Endif
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GravaTrab³ Autor ³ Wagner Xavier 		  ³Data ³25.11.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registro de trabalho.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GravaTrab() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaTrab(cTipo,dEmissao,dVencto,nValor,aDados,dDataConv,cAliasTmp)
LOCAL cDCR,cDCP,cAlias:=Alias()
Local nMoedaBco	:=	1
Local aImp10925 := {}
Local nX := 0
Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"

//Controla o Pis Cofins e Csll na RA (1 = Controla retenção de impostos no RA; ou 2 = Não controla retenção de impostos no RA(default))
Local lRaRtImp  := FRaRtImp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta vetor com os impostos que devem gerar movimentos de historico ³
//³Apenas movimentos a pagar ou estorno de pagamentos                	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aDados[7] == 'P' .and. aDados[9] != 'ES') .or. (aDados[7] == 'R' .and. aDados[9] = 'ES') .Or. (lRaRtImp .and. aDados[9] == 'RA')
	aadd(aImp10925,{cAliasTmp+"->E5_VRETPIS","Pis"})
	aadd(aImp10925,{cAliasTmp+"->E5_VRETCOF","Cofins"})
	aadd(aImp10925,{cAliasTmp+"->E5_VRETCSL","Csll"})
Endif

If cPaisLoc	# "BRA"
	If !Empty((cAliasTmp)->E5_BANCO+(cAliasTmp)->E5_AGENCIA+(cAliasTmp)->E5_CONTA)
		SA6->(DbSetOrder(1))
		SA6->(DbSeek(xFilial()+(cAliasTmp)->E5_BANCO+(cAliasTmp)->E5_AGENCIA+(cAliasTmp)->E5_CONTA))
		nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
	EnDif
	nValor	:=	Iif( nValor=Nil,Round(xMoeda((cAliasTmp)->E5_VALOR,nMoedaBco,1,IIf(MV_PAR18!=1,dDataConv,(cAliasTmp)->E5_DATA),nDecs+1),nDecs),nValor )
Endif

If cTipo $ "B#D"
	cDCR="C"
	cDCP="D"
ElseIf cTipo $ "C"
	If nValor < 0   //Variacao monetaria negativa
		cDCR="C"
		cDCP="D"
		nValor := ABS(nValor)
	Else
		cDCR="D"
		cDCP="C"
	Endif
Else
	cDCR="D"
	cDCP="C"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registro no arquivo de trabalho 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reclock("cNomeArq",.t.)
Replace CODIGO	With aDados[1]	// SE5->E5_CLIFOR
Replace LOJA	With aDados[2]	// SE5->E5_LOJA
Replace DATAX	With aDados[3]	// SE5->E5_DTDIGIT
Replace NUMERO	With aDados[4]	// SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA
Replace VALOR	With nValor
Replace EMISSAO	With dEmissao
Replace HISTOR	With Iif(Empty(aDados[6]) .Or.;
                         Upper(aDados[6]) = Upper(OemToAnsi("Valor recebido s/ Titulo")),;  // "Valor recebido s/ Titulo"
                         OemtoAnsi("Baixa de Titulo"), aDados[6]) // "Baixa de Titulo"
Replace VENCREA	With dVencto

IF aDados[7] = "R" 					//SE5->E5_RECPAG
	Replace DC With Iif((!(aDados[8] $ MVRECANT+"/"+MV_CRNEG) .or.;      //TIPO
		aDados[9]=="ES" ) .and. (!(aDados[8] $ MVPAGANT+"/"+MV_CPNEG .and. (cAliasTmp)->E5_MOTBX = "CMP" .and. aDados[9]=="ES")) ;  //Estorno de compensacao do adiantamento
		,cDCR,cDCP)      //TIPODOC  VALOR
Else
	Replace DC With Iif((!( aDados[8] $ MVPAGANT+"/"+MV_CPNEG) .or. ;
		aDados[9]=="ES" ) .and. (!( aDados[8] $ MVRECANT+"/"+MV_CRNEG .and. (cAliasTmp)->E5_MOTBX = "CMP" .and. aDados[9]=="ES")) ;   //Estorno de compensacao do adiantamento
		,cDCP,cDCR)
Endif
/*
GESTAO - inicio */
If FieldPos("FILORIG") > 0 .And. Len(aDados) >= 10
	Replace FILORIG With aDados[10]
Endif
/* GESTAO - fim
*/
//Gera movimentos de histórico em casos de retenção de pis, cofins e csll
For nX:= 1 To Len(aImp10925)
	If &(aImp10925[nX][1]) > 0 .And. ( lPccBaixa .OR. lRaRtImp ) .And. Empty((cAliasTmp)->(E5_PRETPIS+E5_PRETCOF+E5_PRETCSL)) .And. !JaImpDsPCC
		Reclock("cNomeArq",.T.)
		Replace CODIGO		With (cAliasTmp)->E5_CLIFOR
		Replace LOJA		With (cAliasTmp)->E5_LOJA
		Replace DATAX		With (cAliasTmp)->E5_DATA
		Replace NUMERO		With (cAliasTmp)->E5_PREFIXO+(cAliasTmp)->E5_NUMERO+(cAliasTmp)->E5_PARCELA
		Replace EMISSAO		With (cAliasTmp)->E5_DATA
		Replace VALOR		With &(aImp10925[nX][1])
		Replace HISTOR		With "Desc.Imposto" + " - " + aImp10925[nX][2]  //Desc.Imposto
		Replace VENCREA		With (cAliasTmp)->E5_DATA
		//Se for estorno de baixa, imposto passa a ser como Credito
		Replace DC			With Iif( aDados[7] == 'R' .and. aDados[9] = 'ES', "C", "D" )
		/*
		GESTAO - inicio */
		If FieldPos("FILORIG") > 0 .And. Len(aDados) >= 10
			Replace FILORIG	With aDados[10]
		Endif
		/* GESTAO - fim
		*/
		MsUnlock()
	Endif
Next

JaImpDsPCC := .T.

MsUnlock()
dbSelectArea(cAlias)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Inside 	³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³         																	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function InSide(cTp)
IF mv_par15 != 1 .And. Empty(cTipos)
	Return .t.
Else
	Return (cTp$cTipos)
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR510   ºAutor  ³Microsiga           º Data ³  09/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fr510BxCanc(cChave)
Local cSavFil	:= cFilAnt
Local aAreaSm0	:= SM0->(GetArea())
Local lRet		:= .F.

dbSelectArea("SM0")
dbSeek(cEmpAnt,.T.)

While !Eof() .and. M0_CODIGO == cEmpAnt
	cFilAnt := SM0->M0_CODFIL

	DbSelectArea("SE5")
	MsSeek( xFilial("SE5") )

	IF TemBxCanc(cChave)
		lRet := (mv_par19 == 2)
	EndIf

	dbSelectArea("SM0")
	dbSkip()

EndDo

cFilAnt := cSavFil
SM0->(RestArea(aAreaSM0))

Return lRet

