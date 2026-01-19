#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM036.CH"

Static cVersEnvio:= "2.4"

Static __oSt01_1		//Query para filtrar os roteiros que foram pagos por semana
Static __oSt01_2		//Query para filtrar os roteiros que foram pagos por data de pagamento
Static __oSt01_3		//Query para filtrar os roteiros que foram pagos quando houver pagamento complementar
Static __oSt02_1	 	//Query para filtrar as verbas de folha que foram pagas por semana
Static __oSt02_2	 	//Query para filtrar as verbas de folha que foram pagas por data de pagamento
Static __oSt02_3	 	//Query para filtrar os roteiros que foram pagos quando houver pagamento complementar
Static __oSt03		 	//Query para filtrar roteiro 132 anterior a dezembro
Static __oSt04		 	//Query para filtrar o cálculo de plano de saúde
Static __oSt07		 	//Query para verificar os dias trabalhados do contrato intermitente
Static __oSt08		 	//Query para verificar as convocações do contrato intermitente
Static __oSt09		 	//Query para filtrar as verbas calculadas no dissídio
Static __oSt10		 	//Query para verificar os lançamentos de múltiplos vínculos
Static __oSt13		 	//Query para filtrar os registros da C9V do CPF que está em processamento
Static __oSt14		 	//Query para filtrar os registros da SRA do CPF que está em processamento
Static __oSt15		 	//Query para verificar se houve retificação de afastamento no período
Static __oSt16		 	//Query para verificar auxílio doença (Verba ID 1420) pago em determinado intervalo
Static __oSt17		 	//Query para verificar quais períodos foram calculados no dissídio
Static aTabS037		:= {}	//Tabela S037
Static lR8DatAlt	:= SR8->(ColumnPos('R8_DATALT')) > 0
Static lParcial		:= .F.
Static lGeraRat  	:= SuperGetMv("MV_RATESOC",, .T.)
Static lVerRJ5		:= FindFunction("fVldObraRJ") .And. (fVldObraRJ(@lParcial, .T.) .And. !lParcial .And. lGeraRat)
Static lMiddleware	:= If( cPaisLoc == 'BRA' .AND. Findfunction("fVerMW"), fVerMW(), .F. )
Static oHash

/*/{Protheus.doc} GPEM036A
@Author   Alessandro Santos
@Since    18/03/2019
@Version  1.0
@Obs      Migrado do GPEM036 em 15/04/2019 para gerar o evento S-1200
/*/
Function GPEM036A()
Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fNew1200()     ³Autor³  Marcia Moura     ³ Data ³10/07/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de Folha                             ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM034                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */

Function fNew1200(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13, aLogsOk, cOpcTab, aCheck, cCPFDe, cCPFAte, lExcLote, cExpFiltro, lRelat, aLogsErr, aLogsPrc)

Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario
Local cCCAnt		:= ""

Local nOpc			:= 3
Local aFilInTaf 	:= {}
Local aIncons		:= {}
Local lVerdDmDev	:= .T.
Local cFilFun		:= ""
Local nPosLot 		:= 0
Local cFilEnv 		:= ""
Local nX
Local nI			:= 0
Local aFilInativ	:= {}
Local cFilInativ	:= ""

Private cSRDRot	  	:= GetNextAlias()
Private cSRDAlias 	:= GetNextAlias()
Private cSRDAut		:= GetNextAlias()
Private cSRDTabRJ	:= GetNextAlias()
Private cSRDTabRH	:= GetNextAlias()
Private cSRAAlias 	:= GetNextAlias()
Private cSRAAliasC 	:= GetNextAlias()
Private cSRAAliasMV := GetNextAlias()
Private cSRACPF 	:= "QRYSRACPF"
Private cSRAEmp 	:= "QRYSRAEMP"
Private oTmpCPF		:= Nil
Private oTmpEmp		:= Nil
Private oTmpTable	:= Nil
Private oTmpTabl2	:= Nil
Private oTmpTabRJ	:= Nil
Private oTmpTabRH	:= Nil
Private cOldCic 	:= ''

Private aEvtRemun 	:= {}
Private aIdeEven 	:= {}
Private aIdeTrabal 	:= {}
Private aProcJud 	:= {}
Private aInfMV	 	:= {}
Private aRemOutEmp 	:= {}
Private aInfCompl 	:= {}
Private aInfInter 	:= {}
Private aDmDev	 	:= {}
Private aInfPerApur	:= {}
Private aEstLotApur	:= {}
Private aRemPerApur	:= {}
Private aItRemApur 	:= {}
Private aInfSauCole	:= {}
Private aDetOper 	:= {}
Private aDetPlano 	:= {}
Private aInfAgNoc 	:= {}
Private aInfTrabInt	:= {}
Private aInfPerAnt 	:= {}
Private aIdeADCAnt 	:= {}
Private aIdePer 	:= {}
Private aEstLotAnt 	:= {}
Private aRemPerAnt 	:= {}
Private aItRemAnt 	:= {}
Private aAgNocAnt 	:= {}
Private aComplCont 	:= {}
Private aRelIncons 	:= {}
Private aFornPLA	:= {}
Private aFuncDem  	:= {}
Private lFornPLA	:= .T.
Private lTemRJJ		:= ChkFile("RJJ")

Private cXml      := ""
Private lUnicaTag := .T.
Private cCabPart1 := ""
Private cCabRAZ   := ""
Private cCabPart2 := ""

Private aCC      := {}
Private aEstb    := {}
Private aSM0     := FWLoadSM0(.T.)

Private cFilLocCTT 	:= ''
Private cQrySt	   	:= ""
Private lRobo		:= IsBlind()

Private nDecHor		:= TamSX3("RD_HORAS")[2]
Private nDecVal		:= TamSX3("RD_VALOR")[2]
Private nTamCC		:= TamSX3("RD_CC")[1]
Private nTamHor		:= TamSX3("RD_HORAS")[1]
Private nTamMat		:= TamSX3("RD_MAT")[1]
Private nTamRot		:= TamSX3("RD_ROTEIR")[1]
Private nTamVal		:= TamSX3("RD_VALOR")[1]
Private nTamVb		:= TamSX3("RD_PD")[1]
Private nTamConvc	:= TamSX3("V7_CONVC")[1]

Private cLayoutGC	:= ""
Private lTemEmp		:= .F.
Private lTemGC		:= .F.
Private nIniEmp 	:= 0
Private nTamEmp		:= 0

If !lMiddleware
	cLayoutGC	:= FWSM0Layout(cEmpAnt)
	lTemEmp		:= !Empty(FWSM0Layout(cEmpAnt, 1))
	lTemGC		:= fIsCorpManage( FWGrpCompany() )
	nIniEmp 	:= At("E", cLayoutGC)
	nTamEmp		:= Len(FWSM0Layout(cEmpAnt, 1))
	fGp23Cons(aFilInTaf, aArrayFil,@cFilEnv, @aFilInativ)

	If Empty(cFilEnv)
		cFilEnv:= cFilAnt
	EndIf

	If Empty(aFilInTaf)
		MsgAlert( STR0065 + CRLF + STR0066 )//"Não foi encontrada a filial de referência do TAF para a importação das informações."##"É necessário que seja incluído no cadastro de complemento de empresa a filial de destino para a importação das informações."
		Return .F.
	EndIf

	If LEN(aFilInativ) > 0

		FOR nI := 1 TO LEN(aFilInativ)
			cFilInativ += aFilInativ[nI] + ", "
		NEXT nI

		MsgAlert("A(s) filial(is) " + cFilInativ + STR0072)
		Return .F.
	EndIf
EndIf

If lRobo
	Processa({|lEnd| Faz1200(cCompete, cTpFolha, aArrayFil, aFilInTaf, cFilEnv, aIncons, aLogsOk, cOpcTab, aCheck, cCPFDe, cCPFAte, lExcLote, cExpFiltro, lRelat, .F., aLogsErr, aLogsPrc)})
Else
	Proc2BarGauge( {|lEnd| Faz1200(cCompete, cTpFolha, aArrayFil, aFilInTaf, cFilEnv, aIncons, aLogsOk, cOpcTab, aCheck, cCPFDe, cCPFAte, lExcLote, cExpFiltro, lRelat, .T., aLogsErr, aLogsPrc)}, "Evento S-1200", NIL , NIL , .T. , .T. , .F. , .F. )
EndIf

__oSt01_1 	:= Nil
__oSt01_2 	:= Nil
__oSt01_3 	:= Nil
__oSt02_1 	:= Nil
__oSt02_2 	:= Nil
__oSt02_3 	:= Nil
__oSt03 	:= Nil
__oSt04 	:= Nil
__oSt07 	:= Nil
__oSt08 	:= Nil
__oSt09 	:= Nil
__oSt10 	:= Nil
__oSt13 	:= Nil
__oSt14 	:= Nil
__oSt15 	:= Nil
__oSt16 	:= Nil
__oSt17 	:= Nil
aTabS037	:= Nil

If ValType(oHash) == "O"
	HMClean(oHash)
	FreeObj(oHash)
	oHash := Nil
EndIf
RestArea(aArea)
RestArea(aAreaSM0)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Faz1200       ºAutor ³Oswaldo Leite    ³ Data ³  01/06/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria layout 1200 do e-social                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Faz1200(cCompete, cTpFolha, aArrayFil, aFilInTaf, cFilEnv, aIncons, aLogsOk, cOpcTab, aCheck, cCPFDe, cCPFAte, lExcLote, cExpFiltro, lRelat, lNewProgres, aLogsErr, aLogsPrc)
Local cQuery        := ''
Local cQueryCont    := ''
Local cQueryMV      := ''
Local nI            := 0
Local nJ            := 0
Local nX            := 0
Local cOldCic       := ''
Local cOldNome      := ''
Local cOldProces	:= ""
Local cCPF			:= ""
Local cStatus       := " "
Local cStatC91      := "-1"
Local cRecibo       := ""
Local cPerApur		:= ""
Local lAbriuXml     := .F.
Local cBkpFil       := cFilAnt
Local nOpc          := 3
Local cMsgErro      := ""
Local cTrabSemVinc  := "201|202|305|308|401|410|701|711|712|721|722|723|731|734|738|741|751|761|771|781|901|902|903"
Local cContrib      := '701|711|712|721|722|723|731|734|738|741|751|761|771|781'
Local lTrabSemVinc  := .F.
Local cBkpFilEnv	:= ""
Local cVersaoEnv	:= ""
Local cFilQry		:= ""
Local cFilRes		:= ""
Local cMatRes		:= ""
Local cOldFil		:= ""
Local cOldFilEnv	:= ""
Local cArqTemp		:= ""
Local cIndTemp		:= ""
Local cCatTSV		:= SuperGetMv( "MV_NTSV", .F., "701|711|712|741|" )
Local cTpRes		:= ""
Local cPerResCmp	:= ""
Local lComplTSV		:= .F.
Local lGeraRes		:= .F.
Local aResCompl		:= {}
Local aAreaC9V		:= {}
Local aLogDiss		:= {}
Local aContdmDev	:= {}
Local aStatC91      := {}
Local cOldOcorr     := ""
Local cUltCic     	:= ""
Local aEmp_1200		:= {0, 0, 0, 0} //1 - Integrados TCV; 2 - Nao Integrados TCV; 3 - Integrados TSV; 4 - Nao Integrados TSV
Local lPagAuto		:= SuperGetMV("MV_PERAUT", Nil, .F.)
Local nVldOpcoes	:= 0
Local lTem132		:= .F.
Local cDtIni 		:= SubStr(cCompete,3,4)+"01"
Local cDtFim 		:= SubStr(cCompete,3,4)+"12"
Local cJoinRCxRY	:= FWJoinFilial( "SRC", "SRY" )
Local cJoinRDxRY	:= FWJoinFilial( "SRD", "SRY" )
Local nCont			:= 0
Local l2300MV  		:= .F.
Local lOut2300 		:= .F.
Local lExiste2300	:= .F.
Local lComplCont	:= .F.
Local lCPFDepOk		:= .T.
Local lRAZOk		:= .T.
Local lRJ5Ok		:= .T.
Local aDepAgreg		:= {}
Local aRJ5CC		:= {}
Local cOptSimp		:= ""
Local aTabInss		:= {}
Local cEmp			:= ""
Local cEmpOld		:= ""
Local cTafKey		:= ""
Local cNomeTCPF		:= ""
Local cNomeTEmp		:= ""
Local lAfastado		:= .F.
Local nPosEmp		:= 0
Local aCpfDesp		:= {}
Local aFilInAux 	:= {}
Local lFilAux		:= .F.
Local lDissMV  		:= .F.
Local cPer1200		:= SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2)
Local lRetXml  		:= .F.

Local nHrInicio
Local nHrFim

Local nAuxTot		:= 0
Local lGera1200		:= .T.

Local lPgtCompl		:= .F.
Local aPeriodo		:= {}
Local nContData		:= 0
Local aCodHash		:= {}

Local lAdmPubl	 	:= .F.
Local aInfoC	 	:= {}
Local aDados	 	:= {}
Local aErros	 	:= {}
Local cTpInsc		:= ""
Local cNrInsc		:= ""
Local cChaveMid	 	:= ""
Local cStatMid   	:= "-1"
Local cStatNew		:= ""
Local cOperNew		:= ""
Local cRetfNew		:= ""
Local cRecibAnt		:= ""
Local cKeyMid		:= ""
Local cIdXml		:= ""
Local lNovoRJE		:= .T.
Local nRecEvt		:= 0
Local cVersMw		:= ""
Local cGpeAmbe		:= ""
Local cTimeIni		:= Time()
Local nTotRec		:= 0
Local aLogPeric		:= {}
Local nRegPeric		:= 0

Private lDtPgto		:= .F.
Private aDadosRAZ   := {}
Private lVerRHH		:= SuperGetMV("MV_ESOCDIS", Nil, .T. )
Private nOrdC91		:= 0
Private nQtdeFol	:= 1
Private aCodFol		:= {}
Private aCodDmDev	:= {}
Private lMsgDiss	:= .F.

Default aCheck		:= {.F., .F., .F., .F., .F., .F., .F., .F., .F., .F., .F., .T., .T.}
Default cOpcTab		:= "0"
Default cCPFDe		:= ""
Default cCPFAte		:= ""
Default cExpFiltro	:= ""
Default lNewProgres	:= .F.

lAfastado := aCheck[12]

cArqTemp := CriaTrab(NIL,.F.)
cIndTemp := "RV_FILIAL+RV_CODCOM_"
IndRegua( "SRV", cArqTemp, cIndTemp )

If FindFunction("fVersEsoc")
	fVersEsoc( "S2300", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersaoEnv, Nil, @cVersMw, , @cGpeAmbe )
Else
	cVersaoEnv := '2.2'
EndIf

aCC		:= fGM23CTT()//extrai lista de c.custo da filial conectada "xfilial(CTT)" ...
aEstb	:= fGM23SM0(,.T.) //extrai lista de filiais da SM0

If !lMiddleware
	nOrdC91		:= RetOrder( "C91", "C91_FILIAL+C91_INDAPU+C91_PERAPU+C91_CPF+C91_NIS+C91_NOMEVE+C91_ATIVO", .T. )
EndIf

//Hora Inicial
nHrInicio := Seconds()

If lAglut
	If !lMiddleware
		For nI := 1 To Len(aFilInTaf)
			For nX := 1 To Len(aFilInTaf[nI, 3])
				cFilQry += aFilInTaf[nI, 3, nX]
			Next nX
		Next nI
	Else
		For nI := 1 To Len(aArrayFil)
			cFilQry += aArrayFil[nI]
		Next nI
	EndIf
	cFilQry := fSqlIn(cFilQry, FwSizeFilial())
EndIf

If !Fp_CodFol(@aCodFol, xFilial('SRV'))
	Return(.F.)
EndIf
oHash := HMNew()
HMSet( oHash,xFilial('SRV'),aClone(aCodFol) )

For nI := 1 To Len(aArrayFil)
	//Quando aglutina, somente executa o For uma vez pois processa todas as filiais de uma vez
	If lAglut .And. nI > 1
		Exit
	EndIf

	//Query para filtrar os CPFs de acordo com o filtro da rotina
	fQryCPF(cFilQry, aFilInTaf, nI, cCPFDe, cCPFAte, cExpFiltro, .T., cPer1200, aArrayFil)
	cNomeTCPF := oTmpCPF:GetRealName()

	If lAglut
		//Query para filtrar os CNPJs de acordo com o filtro da rotina
		fQryEmp()
		cNomeTEmp := oTmpEmp:GetRealName()
	EndIf

	//Query para filtrar as matriculas que possuem cálculo da folha de acordo com os CPFs filtrados
	cQuery := "SELECT SRA.RA_CIC, SRA.RA_NOME, SRA.RA_FILIAL, SRA.RA_PROCES, SRA.RA_MAT, SRA.RA_CATFUNC, SRA.RA_DEMISSA "
	If lAglut
		cQuery += ", EMP.CNPJ as CNPJ "
	EndIf
	cQuery += "FROM " + RetSqlName('SRA') + " SRA "
	If lAglut
		cQuery += "INNER JOIN " + cNomeTEmp + " EMP ON SRA.RA_FILIAL = EMP.FILIAL "
		cQuery += "WHERE EXISTS (SELECT RA_CIC FROM " + cNomeTCPF + " SRA2 WHERE SRA2.RA_CIC = SRA.RA_CIC) "
	Else
		If !lMiddleware
			cQuery += "WHERE SRA.RA_FILIAL IN (" + StrTran(fGM23Fil(aFilInTaf, nI)[1], "%", "") + ")"
		Else
			cQuery += "WHERE SRA.RA_FILIAL IN ('" + aArrayFil[nI] + "')"
		EndIf
		cQuery += "AND EXISTS (SELECT RA_CIC FROM " + cNomeTCPF + " SRA2 WHERE SRA2.RA_CIC = SRA.RA_CIC) "
	EndIf
	cQuery += "AND ( SRA.RA_PIS <> ' ' OR SRA.RA_CATEFD IN ('901','903','904') ) AND SRA.RA_CC <> ' ' "
	If !lExcLote
		cQuery += "AND EXISTS ("
		If cOpcTab == "1"
			cQuery += "SELECT DISTINCT SRC.RC_FILIAL RC_FILIAL, SRC.RC_MAT RC_MAT "
			cQuery += "FROM " + RetSqlName('SRC') + " SRC "
			cQuery += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRCxRY + " AND SRC.RC_ROTEIR = SRY.RY_CALCULO "
			cQuery += "WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND "
			cQuery += 	"SRC.RC_MAT = SRA.RA_MAT AND "
			If cTpFolha == "1"
				cQuery += 	"SRC.RC_PERIODO = '" + cPer1200 + "' AND "
			Else
				cQuery += 	"SRC.RC_PERIODO >= '" + cDtIni + "' AND "
				cQuery += 	"SRC.RC_PERIODO <= '" + cDtFim + "' AND "
				cQuery += 	"SRY.RY_TIPO = '6' AND "
			EndIf
			cQuery += 	"SRC.D_E_L_E_T_ = ' ' AND "
			cQuery += 	"SRY.RY_TIPO != 'K' "
			cQuery += "GROUP BY SRC.RC_FILIAL,SRC.RC_MAT "
			cQuery += "UNION "
		EndIf
		cQuery += "SELECT DISTINCT SRD.RD_FILIAL RC_FILIAL, SRD.RD_MAT RC_MAT "
		cQuery += "FROM " + RetSqlName('SRD') + " SRD "
		cQuery += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRDxRY + " AND SRD.RD_ROTEIR = SRY.RY_CALCULO "
		cQuery += "WHERE SRD.RD_FILIAL = SRA.RA_FILIAL AND "
		cQuery += 	"SRD.RD_MAT = SRA.RA_MAT AND "
		If cTpFolha == "1"
			cQuery += 	"SRD.RD_PERIODO = '" + cPer1200 + "' AND "
		Else
			cQuery += 	"SRD.RD_PERIODO >= '" + cDtIni + "' AND "
			cQuery += 	"SRD.RD_PERIODO <= '" + cDtFim + "' AND "
			cQuery += 	"SRY.RY_TIPO = '6' AND "
		EndIf
		cQuery += 	"SRD.RD_EMPRESA = '  ' AND "
		cQuery += 	"SRD.D_E_L_E_T_ = ' ' AND "
		cQuery += 	"SRY.RY_TIPO != 'K' "
		cQuery += "GROUP BY SRD.RD_FILIAL, SRD.RD_MAT) "
	EndIf
	cQuery += "AND SRA.D_E_L_E_T_ <> '*' "
	If !lAglut
		cQuery += "ORDER BY SRA.RA_CIC, SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME"
	Else
		cQuery += "ORDER BY SRA.RA_CIC, CNPJ"
	EndIf
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cSRAAlias,.T.,.T.)

	If !lRobo
		//Query para filtrar as matriculas que possuem cálculo da folha de acordo com os CPFs filtrados
		cQueryCont := "SELECT COUNT(*) as TOTAL "
		cQueryCont += "FROM " + RetSqlName('SRA') + " SRA "
		If lAglut
			cQueryCont += "INNER JOIN " + cNomeTEmp + " EMP ON SRA.RA_FILIAL = EMP.FILIAL "
			cQueryCont += "WHERE EXISTS (SELECT RA_CIC FROM " + cNomeTCPF + " SRA2 WHERE SRA2.RA_CIC = SRA.RA_CIC) "
		Else
			If !lMiddleware
				cQueryCont += "WHERE SRA.RA_FILIAL IN (" + StrTran(fGM23Fil(aFilInTaf, nI)[1], "%", "") + ")"
			Else
				cQueryCont += "WHERE SRA.RA_FILIAL IN ('" + aArrayFil[nI] + "')"
			EndIf
			cQueryCont += "AND EXISTS (SELECT RA_CIC FROM " + cNomeTCPF + " SRA2 WHERE SRA2.RA_CIC = SRA.RA_CIC) "
		EndIf
		cQueryCont += "AND ( SRA.RA_PIS <> ' ' OR SRA.RA_CATEFD IN ('901','903','904') ) AND SRA.RA_CC <> ' ' "
		If !lExcLote
			cQueryCont += "AND EXISTS ("
			If cOpcTab == "1"
				cQueryCont += "SELECT DISTINCT SRC.RC_FILIAL RC_FILIAL, SRC.RC_MAT RC_MAT "
				cQueryCont += "FROM " + RetSqlName('SRC') + " SRC "
				cQueryCont += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRCxRY + " AND SRC.RC_ROTEIR = SRY.RY_CALCULO "
				cQueryCont += "WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND "
				cQueryCont += 	"SRC.RC_MAT = SRA.RA_MAT AND "
				If cTpFolha == "1"
					cQueryCont += 	"SRC.RC_PERIODO = '" + cPer1200 + "' AND "
				Else
					cQueryCont += 	"SRC.RC_PERIODO >= '" + cDtIni + "' AND "
					cQueryCont += 	"SRC.RC_PERIODO <= '" + cDtFim + "' AND "
					cQueryCont += 	"SRY.RY_TIPO = '6' AND "
				EndIf
				cQueryCont += 	"SRC.D_E_L_E_T_ = ' ' AND "
				cQueryCont += 	"SRY.RY_TIPO != 'K' "
				cQueryCont += "GROUP BY SRC.RC_FILIAL,SRC.RC_MAT "
				cQueryCont += "UNION "
			EndIf
			cQueryCont += "SELECT DISTINCT SRD.RD_FILIAL RC_FILIAL, SRD.RD_MAT RC_MAT "
			cQueryCont += "FROM " + RetSqlName('SRD') + " SRD "
			cQueryCont += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRDxRY + " AND SRD.RD_ROTEIR = SRY.RY_CALCULO "
			cQueryCont += "WHERE SRD.RD_FILIAL = SRA.RA_FILIAL AND "
			cQueryCont += 	"SRD.RD_MAT = SRA.RA_MAT AND "
			If cTpFolha == "1"
				cQueryCont += 	"SRD.RD_PERIODO = '" + cPer1200 + "' AND "
			Else
				cQueryCont += 	"SRD.RD_PERIODO >= '" + cDtIni + "' AND "
				cQueryCont += 	"SRD.RD_PERIODO <= '" + cDtFim + "' AND "
				cQueryCont += 	"SRY.RY_TIPO = '6' AND "
			EndIf
			cQueryCont += 	"SRD.RD_EMPRESA = '  ' AND "
			cQueryCont += 	"SRD.D_E_L_E_T_ = ' ' AND "
			cQueryCont += 	"SRY.RY_TIPO != 'K' "
			cQueryCont += "GROUP BY SRD.RD_FILIAL, SRD.RD_MAT) "
		EndIf
		cQueryCont += "AND SRA.D_E_L_E_T_ <> '*' "
		cQueryCont := ChangeQuery(cQueryCont)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryCont),	cSRAAliasC,.T.,.T.)
		
		If (cSRAAliasC)->( !EoF() )
			nTotRec := (cSRAAliasC)->TOTAL
			If !lNewProgres
				GPProcRegua(nTotRec)
			Else
				BarGauge1Set(nTotRec)
			EndIf
		EndIf
		(cSRAAliasC)->( dbCloseArea() )
	EndIf

	If lAglut
		//Query para verificar quantas matriculas de um mesmo CPF possuem cálculo da folha de acordo com os CPFs filtrados
		cQueryMV := "SELECT SRA.RA_CIC, "
		cQueryMV += "EMP.CNPJ as CNPJ, "
		cQueryMV += " COUNT(*) AS CONT FROM " + RetSqlName('SRA') + " SRA "
		cQueryMV += "INNER JOIN " + cNomeTEmp + " EMP ON SRA.RA_FILIAL = EMP.FILIAL "
		cQueryMV += "WHERE EXISTS (SELECT RA_CIC FROM " + cNomeTCPF + " SRA2 WHERE SRA2.RA_CIC = SRA.RA_CIC) "
		cQueryMV += "AND ( SRA.RA_PIS <> ' ' OR SRA.RA_CATEFD IN ('901','903','904') ) AND SRA.RA_CC <> ' ' "
		If !lExcLote
			cQueryMV += "AND EXISTS ("
			If cOpcTab == "1"
				cQueryMV += "SELECT DISTINCT SRC.RC_FILIAL RC_FILIAL, SRC.RC_MAT RC_MAT "
				cQueryMV += "FROM " + RetSqlName('SRC') + " SRC "
				cQueryMV += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRCxRY + " AND SRC.RC_ROTEIR = SRY.RY_CALCULO "
				cQueryMV += "WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND "
				cQueryMV += 	"SRC.RC_MAT = SRA.RA_MAT AND "
				If cTpFolha == "1"
					cQueryMV += 	"SRC.RC_PERIODO = '" + cPer1200 + "' AND "
				Else
					cQueryMV += 	"SRC.RC_PERIODO >= '" + cDtIni + "' AND "
					cQueryMV += 	"SRC.RC_PERIODO <= '" + cDtFim + "' AND "
					cQueryMV += 	"SRY.RY_TIPO = '6' AND "
				EndIf
				cQueryMV += 	"SRC.D_E_L_E_T_ = ' ' AND "
				cQueryMV += 	"SRY.RY_TIPO != 'K'
				cQueryMV += "GROUP BY SRC.RC_FILIAL,SRC.RC_MAT "
				cQueryMV += "UNION "
			EndIf
			cQueryMV += "SELECT DISTINCT SRD.RD_FILIAL RC_FILIAL, SRD.RD_MAT RC_MAT "
			cQueryMV += "FROM " + RetSqlName('SRD') + " SRD "
			cQueryMV += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRDxRY + " AND SRD.RD_ROTEIR = SRY.RY_CALCULO "
			cQueryMV += "WHERE SRD.RD_FILIAL = SRA.RA_FILIAL AND "
			cQueryMV += 	"SRD.RD_MAT = SRA.RA_MAT AND "
			If cTpFolha == "1"
				cQueryMV += 	"SRD.RD_PERIODO = '" + cPer1200 + "' AND "
			Else
				cQueryMV += 	"SRD.RD_PERIODO >= '" + cDtIni + "' AND "
				cQueryMV += 	"SRD.RD_PERIODO <= '" + cDtFim + "' AND "
				cQueryMV += 	"SRY.RY_TIPO = '6' AND "
			EndIf
			cQueryMV += 	"SRD.RD_EMPRESA = '  ' AND "
			cQueryMV += 	"SRD.D_E_L_E_T_ = ' ' AND "
			cQueryMV += 	"SRY.RY_TIPO != 'K' "
			cQueryMV += "GROUP BY SRD.RD_FILIAL, SRD.RD_MAT) "
		EndIf
		cQueryMV += "AND SRA.D_E_L_E_T_ <> '*' "
		cQueryMV += "GROUP BY SRA.RA_CIC, CNPJ "
		cQueryMV += "ORDER BY SRA.RA_CIC, CNPJ"
		cQueryMV := ChangeQuery(cQueryMV)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryMV),cSRAAliasMV,.T.,.T.)
		nQtdeFol := (cSRAAliasMV)->CONT
	EndIf

	While (cSRAAlias)->(!Eof())

		lMsgDiss 	:= .F.
		nContData 	:= 0
		lPgtCompl 	:= .F.
		IF !(cSRAAlias)->RA_PROCES == cOldProces
			cOldProces := (cSRAAlias)->RA_PROCES
			aPeriodo := {}
		ENDIF

		//Realiza pesquisa no cadastro de períodos para verificar se há período com pagamento complementar
		IF EMPTY(aPeriodo) .OR.  aScan(aPeriodo, {|x| x[7] == (cSRAAlias)->RA_PROCES}) == 0
			fRetPerComp(SubStr(cCompete, 1, 2), SubStr(cCompete, 3, 4), xFilial(("RCH"), (cSRAAlias)->RA_FILIAL), (cSRAAlias)->RA_PROCES, If((cSRAAlias)->RA_CATFUNC $ "P*A", fGetCalcRot("9"), fGetRotOrdinar()), NIL, NIL, @aPeriodo)
		ENDIF
		//Defina se será eliminada a quebra de semana ou por data de pagamento ao montar a query das verbas
		IF !EMPTY(aPeriodo)
			FOR nJ := 1 TO LEN(aPeriodo)
				nContData := 0
				FOR nX := 1 TO LEN(aPeriodo)
					IF aPeriodo[nJ, 9] == aPeriodo[nX, 9]
						nContData++
					ENDIF
				NEXT nX
				IF nContData > 1
					Exit
				ENDIF
			NEXT nJ
			lPgtCompl := (aScan(aPeriodo, {|x| x[12] == "1" }) > 0 .AND. nContData > 1)
		ENDIF

		dbSelectArea( "SRA" )
		SRA->(dbSetOrder(1))
		SRA->( Dbseek( (cSRAAlias)->(RA_FILIAL) + (cSRAAlias)->(RA_MAT) ) )

		If Empty(cEmp)
			If ( nPosEmp := aScan( aSM0, { |x| x[1] + x[2] == cEmpAnt + (cSRAAlias)->RA_FILIAL } ) ) > 0
				cEmp 	:= SubStr(aSM0[nPosEmp, 18], 1, 8)
				cEmpOld := cEmp
			EndIf
		EndIf

		If lAglut .And. ((cSRAAlias)->RA_CIC != (cSRAAliasMV)->RA_CIC .Or.;
			((cSRAAlias)->RA_CIC == (cSRAAliasMV)->RA_CIC .And. cEmp != cEmpOld)) //Se o CPF for o mesmo, porém, a empresa é diferente
			(cSRAAliasMV)->( dbSkip() )
			nQtdeFol := (cSRAAliasMV)->CONT
		EndIf

		cFilAnt := (cSRAAlias)->RA_FILIAL
		If lMiddleware
			fPosFil( cEmpAnt, cFilAnt )
		EndIf
		If Val(SuperGetMv("MV_FASESOC",,' ')) < 2 .Or. !(SuperGetMv("MV_RHTAF",, .F.)) .Or. (lMiddleware .And. Empty(fXMLInfos()))
			(cSRAAlias)->( dbSkip() )
			If ( nPosEmp := aScan( aSM0, { |x| x[1] + x[2] == cEmpAnt + (cSRAAlias)->RA_FILIAL } ) ) > 0
				cEmp 	:= SubStr(aSM0[nPosEmp, 18], 1, 8)
			EndIf
			Loop
		EndIf

		//Verifica filial centralizadora do envio
		If cOldFilEnv != cFilAnt
			aTabInss   := {}
			cOldFilEnv := cFilAnt
			RstaCodFol()
			aCodHash := {}
			If HMGet(oHash,xFilial('SRV', (cSRAAlias)->RA_FILIAL),@aCodHash)
				aCodFol := aCodHash
			Else
				If !Fp_CodFol(@aCodFol, xFilial('SRV', (cSRAAlias)->RA_FILIAL))
					Return(.F.)
				EndIf
				HMSet( oHash,xFilial('SRV', (cSRAAlias)->RA_FILIAL),aClone(aCodFol) )
			EndIf

			cOptSimp := fOptSimp((cSRAAlias)->RA_FILIAL, cCompete)
			If cOptSimp == "1"
				fInssEmp( (cSRAAlias)->RA_FILIAL, @aTabInss, Nil, cPer1200 )
			EndIf
			If !lMiddleware
				lFilAux := .F.
				For nX := 1 To Len(aFilInTaf)
					If aScan( aFilInTaf[nX, 3], { |x| x == cFilAnt } ) > 0
						cFilEnv := aFilInTaf[nX, 2]
						lFilAux	:= .T.
						Exit
					EndIf
				Next nX
				If !lFilAux
					fGp23Cons(aFilInAux, {cFilAnt})
					For nX := 1 To Len(aFilInAux)
						If aScan( aFilInAux[nX, 3], { |x| x == cFilAnt } ) > 0
							cFilEnv := aFilInAux[nX, 2]
							Exit
						EndIf
					Next nX
				EndIf
			Else
				cFilEnv := cFilAnt
			EndIf
		EndIf
		cCPF := AllTrim((cSRAAlias)->(RA_CIC)) + ";" + ALLTRIM(SRA->RA_CODUNIC)

		//Tratamento para não gerar valores dos demitidos no mês.
		cFilRes  	:= (cSRAAlias)->(RA_FILIAL)
		cMatRes  	:= (cSRAAlias)->(RA_MAT)
		cTpRes	 	:= ""
		lGeraRes 	:= .F.
		lTem132	 	:= .F.
		l2300MV  	:= .F.
		lOut2300 	:= .F.
		lExiste2300	:= .F.
		lComplCont	:= .F.
		aResCompl	:= {}
		lDissMV  	:= .F.

		If !lExcLote .And. cTpFolha == "1"
			//cTpRes - tipo de rescisão
			//0 = Não é complementar ou é uma complementar no mesmo mes não deve ser levada no S-1200 (DBSkip)
			//1 = Complementar com pgto de PLR ou outras verbas levar no S-1200, <tpAcConv> == "F"
			//2 = Complementar com pgto de Dissídio levar no S-1200, <tpAcConv> == "A"
			fGetRes( cFilRes, cMatRes, cCompete, Nil, .T., Nil, Nil, @aResCompl )

			If aScan(aResCompl, { |x| x[1] $ "0|3" } ) > 0
				aAdd( aFuncDem, { SRA->RA_FILIAL, SRA->RA_CIC, SRA->RA_NOME } )
				(cSRAAlias)->(DBSkip())
				Loop
			ElseIf aScan(aResCompl, { |x| x[1] $ "1|2" } ) > 0
				lGeraRes := SRA->RA_CATEFD $ "101|102|103|104|105|107|108|111|201|202|301|302|303|305|306|307|308|309|"
			Endif

			//Define se o S-1200 será "Quebrado" pela semana ou pela data de pagamento
			lDtPgto := (lPagAuto .And. SRA->RA_CATEFD $ cContrib .And. !lGeraRes)
		ElseIf !lExcLote .And. cTpFolha == "2"
			If !Empty(SRA->RA_DEMISSA) .And. !(SRA->RA_RESCRAI $ "30/31")
				aAdd( aFuncDem, { SRA->RA_FILIAL, SRA->RA_CIC, SRA->RA_NOME } )
				(cSRAAlias)->(DBSkip())
				Loop
			EndIf
		EndIf

		//é considerado TRABALHADOR SEM VINCULO(TSV) funcionarios que atendem a faixa abaixo.
		//TSV nunca deverão ter duas ou mais matriculas. Sempre deverão ter uma unica matricula em uma unica filial. Ou seja, a query inicial da SRA agrupada teria sempre 1 unico registro
		//para este tipo de funcionario. Sendo assim, tratamos:
		If SRA->RA_CATEFD $ cTrabSemVinc
			lTrabSemVinc := .T.
			If !lMiddleware
				cCPF := AllTrim( SRA->RA_CIC ) + ";" + AllTrim( SRA->RA_CATEFD ) + ";" + DTOS( SRA->RA_ADMISSA )
				cStat2  := TAFGetStat( "S-2300", cCPF, Nil, Nil, Nil, cPer1200, .T.)
			Else
				cCPF 	:= AllTrim( SRA->RA_CIC ) + AllTrim( SRA->RA_CATEFD ) + DTOS( SRA->RA_ADMISSA )
				If lMiddleware
					fPosFil( cEmpAnt, SRA->RA_FILIAL )
				EndIf
				aInfoC   := fXMLInfos()
				If Len(aInfoC) >= 4
					cTpInsc  := aInfoC[1]
					lAdmPubl := aInfoC[4]
					cNrInsc  := aInfoC[2]
					cIdXml   := aInfoC[3]
				Else
					cTpInsc  := ""
					lAdmPubl := .F.
					cNrInsc  := "0"
				EndIf
				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2300" + Padr(cCPF, 40, " ")
				cStat2 	:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStat2 )

				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2399" + Padr(cCPF, 40, " ")
				cStatMid 	:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStatMid )
				If cStatMid == "4" .And. !Empty(SRA->RA_DEMISSA) .And. cPer1200 > AnoMes(SRA->RA_DEMISSA)
					cStat2 := "-2"
				EndIf
			EndIf
			lComplTSV := .F.
			If cStat2 == "-1" .Or. (!lMiddleware .And. cStat2 != "-1" .And. C9V->C9V_NOMEVE == "TAUTO") .Or. cStat2 == "-2"
				If (AllTrim( SRA->RA_CATEFD ) $ cCatTSV) .Or. (!lMiddleware .And. cStat2 != "-1" .And. C9V->C9V_NOMEVE == "TAUTO") 
					If Empty(fGM26Fun(SRA->RA_CODFUNC, SRA->RA_FILIAL)[2]) .Or. Empty(SRA->RA_NASC) .Or. Empty(SRA->RA_NOME) .Or. Empty(SRA->RA_CATEFD)
						If !lExcLote
							aAdd(aLogsErr, OemToAnsi(STR0046) + OemToAnsi(STR0021) + (cSRAAlias)->(RA_CIC) + " - " + ALLTRIM((cSRAAlias)->(RA_NOME)) + OemToAnsi(STR0034) ) //"[FALHA] "##"Registro S-1200 do Funcionário: "##" (TSV) Verifique o preenchimento dos campos: RJ_CODCBO, RA_NOME, RA_NASC e RA_CATEFD"
							aAdd(aLogsErr, "" )
							aEmp_1200[4]++ //Inclui TSV nao integrado
						EndIf
						If lRelat
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0034) } )//" (TSV) Verifique o preenchimento dos campos: RJ_CODCBO, RA_NOME, RA_NASC e RA_CATEFD"
						EndIf
						(cSRAAlias)->(DBSkip())
						Loop
					EndIf

					//Tratamento para verificar se envia informações complementares quando existe múltiplo vínculo
					lComplTSV := fVrfTrbVnc(SRA->RA_CIC, cTrabSemVinc, CToD("01/" + Substr(cCompete, 1, 2) + "/" + Substr(cCompete, 3, 4)), @lOut2300, (cSRAAlias)->RA_FILIAL, aFilInTaf, @lComplCont, @lExiste2300, lAdmPubl, cTpInsc, cNrInsc)
					//Se não achou C9V nessa filial, somente há o pagamento de folha de um vínculo mas achou C9V de outra filial, trata como MV
					If nQtdeFol == 1 .And. !lComplTSV .And. lOut2300
						l2300MV := .T.
					EndIf

				Else
					If !lMiddleware
						aAdd(aLogsErr, OemToAnsi(STR0045) +"("+ (cSRAAlias)->RA_CIC +")-" + Alltrim((cSRAAlias)->RA_NOME) + " no TAF.") //##" "[FALHA] Não foi possivel encontrar o registro do Funcionário
					Else
						aAdd(aLogsErr, OemToAnsi(STR0045) +"("+ (cSRAAlias)->RA_CIC +")-" + Alltrim((cSRAAlias)->RA_NOME) + " no Middleware.") //##" "[FALHA] Não foi possivel encontrar o registro do Funcionário
					EndIf
					aAdd(aLogsErr, "" )
					aEmp_1200[4]++ //Inclui TSV nao integrado
					If lRelat
						If !lMiddleware
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0045) + " no TAF"} )//"Não foi possivel encontrar o registro do Funcionário"
						Else
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0045) + " no Middleware"} )//"Não foi possivel encontrar o registro do Funcionário"
						EndIf
					EndIf
					(cSRAAlias)->(DBSkip())
					Loop
				Endif
			EndIf
		Else
			lTrabSemVinc := .F.
			If !lMiddleware
				cStatus := TAFGetStat( "S-2100", cCPF )
				cStat1  := TAFGetStat( "S-2200", cCPF )
			Else
				If lMiddleware
					fPosFil( cEmpAnt, SRA->RA_FILIAL )
				EndIf
				aInfoC   := fXMLInfos()
				If Len(aInfoC) >= 4
					cTpInsc  := aInfoC[1]
					lAdmPubl := aInfoC[4]
					cNrInsc  := aInfoC[2]
					cIdXml   := aInfoC[3]
				Else
					cTpInsc  := ""
					lAdmPubl := .F.
					cNrInsc  := "0"
				EndIf
				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2200" + Padr(SRA->RA_CODUNIC, 40, " ")
				cStatus		:= "-1"
				cStat1 		:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStat1 )
			EndIf

			If cStatus  == "-1"	.and. cStat1 == "-1"
				If !lMiddleware
					aAdd(aLogsErr, OemToAnsi(STR0045) +"("+ (cSRAAlias)->RA_CIC +")-" + Alltrim((cSRAAlias)->RA_NOME) + " no TAF.") //##" "[FALHA] Não foi possivel encontrar o registro do Funcionário
				Else
					aAdd(aLogsErr, OemToAnsi(STR0045) +"("+ (cSRAAlias)->RA_CIC +")-" + Alltrim((cSRAAlias)->RA_NOME) + " no Middleware.") //##" "[FALHA] Não foi possivel encontrar o registro do Funcionário
				EndIf
				aAdd(aLogsErr, "" )
				aEmp_1200[2]++ //Inclui TCV nao integrado
				If lRelat
					If !lMiddleware
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0045) + " no TAF"} )//"Não foi possivel encontrar o registro do Funcionário"
					Else
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0045) + " no Middleware"} )//"Não foi possivel encontrar o registro do Funcionário"
					EndIf
				EndIf
				(cSRAAlias)->(DBSkip())
				Loop
			EndIf
		EndIf

		If !lRobo
			If !lNewProgres
				GPIncProc("CPF: " + Transform(SRA->RA_CIC, "@R 999.999.999-99") + " | Funcionário: " + SRA->RA_FILIAL + SRA->RA_MAT )		
			Else
				IncPrcG1Time("CPF: " + Transform(SRA->RA_CIC, "@R 999.999.999-99") + " | Funcionário: " + SRA->RA_FILIAL + SRA->RA_MAT, nTotRec, cTimeIni, .T., 1, 1, .T.)
			EndIf
		EndIf

		If !lAglut .Or. nQtdeFol == 1 .Or. SRA->RA_CIC != cOldCic .Or. cEmp != cEmpOld
			cStatNew := ""
			cOperNew := ""
			cRetfNew := ""
			cRecibAnt:= ""
			cKeyMid	 := ""
			nRecEvt	 := 0
			lNovoRJE := .T.
			aStatC91 := fVerStat( 1, @cFilEnv, Iif(cTpFolha == "1", cPer1200, SubStr(cPer1200, 1, 4)), aClone(aFilInTaf), cTpFolha, @cStatNew, @cOperNew, @cRetfNew, @nRecEvt, @cRecibAnt, @lNovoRJE, @cKeyMid, lAdmPubl, cTpInsc, cNrInsc )
			cStatC91 := aStatC91[1]
			cRecibo  := aStatC91[2]
		EndIf

		/*
		±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
		±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
		±±³ Exclusao em lote dos registros            ³±±
		±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
		±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
		If lExcLote
			cPerApur := SubStr(cCompete, 3, 4) + If(cTpFolha == "1", "-" + Substr(cCompete, 1, 2), "" ) // No 13º enviar apenas o ano
			cXml	 := ""
			If cStatC91 $ "4"
				cStatNew := ""
				cOperNew := ""
				cRetfNew := ""
				cRecibAnt:= ""
				cKeyMid	 := ""
				nRecEvt	 := 0
				lNovoRJE := .T.
				aDados	 := {}
				InExc3000(@cXml, 'S-1200', cRecibo, SRA->RA_CIC, SRA->RA_PIS, .T., cTpFolha, cPerApur, Nil, cFilEnv, lAdmPubl, cTpInsc, cNrInsc, cIdXml, @cStatNew, @cOperNew, @cRetfNew, @nRecEvt, @lNovoRJE, @cKeyMid, @aErros)
				GrvTxtArq(alltrim(cXml), "S3000", SRA->RA_CIC)
				If !lMiddleware
					aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S3000")
				ElseIf Empty(aErros)
					aAdd( aDados, { xFilial("RJE", cFilEnv), cFilEnv, cTpInsc, Iif( cTpInsc == "1" .And. !lAdmPubl, SubStr(cNrInsc, 1, 8), cNrInsc ), "S3000", Space(6), cRecibo, cIdXml, cRetfNew, "12", cStatNew, Date(), Time(), cOperNew, NIL, NIL } )
					If !(fGravaRJE( aDados, cXML, lNovoRJE, nRecEvt ))
						aAdd( aErros, OemToAnsi(STR0155) )//"Ocorreu um erro na gravação do registro na tabela RJE"
					Else
						fExcRJO( cFilEnv, cTpFolha, StrTran(cPerApur, "-", ""), SRA->RA_CIC, "S-1200" )
					EndIf
				EndIf
				If Len( aErros ) > 0
					cMsgErro := ''
					FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
					FormText(@cMsgErro)
					aErros[1] := cMsgErro
					aAdd(aLogsErr, OemToAnsi(STR0046) + OemToAnsi(STR0047) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0029) ) //"[FALHA] "##"Registro de exclusao S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
					aAdd(aLogsErr, "" )
					aAdd(aLogsErr, aErros[1] )
					If lTrabSemVinc
						aEmp_1200[4]++ //Inclui TSV nao integrado
					Else
						aEmp_1200[2]++ //Inclui TCV nao integrado
					EndIf
				Else
					If !lMiddleware
						aAdd(aLogsOk, OemToAnsi(STR0047) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0049) ) //##"Registro de exclusao S-1200 do Funcionário: "##" Integrado com TAF."
					Else
						aAdd(aLogsOk, OemToAnsi(STR0047) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0165) ) //##"Registro de exclusao S-1200 do Funcionário: "##" Integrado com Middleware."
					EndIf
					aAdd(aLogsOk, "" )
					If lTrabSemVinc
						aEmp_1200[3]++ //Inclui TSV integrado
					Else
						aEmp_1200[1]++ //Inclui TCV integrado
					EndIf
				Endif
			ElseIf cStatC91 $ "2/6"
				aAdd(aLogsErr, OemToAnsi(STR0046) + OemToAnsi(STR0047) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0028) ) //"[FALHA] "##"Registro de exclusao S-1200 do Funcionário: "##" desprezado pois está aguardando retorno do governo."
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			ElseIf cStatC91 == "99"
				aAdd(aLogsErr, OemToAnsi(STR0148) + OemToAnsi(STR0047) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0166) ) //"[AVISO] "##"Registro de exclusao S-1200 do Funcionário: "##" desprezado pois há evento de exclusão pendente para transmissão."
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			ElseIf cStatC91 != "-1"
				aAdd(aLogsErr, OemToAnsi(STR0148) + OemToAnsi(STR0047) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0150) ) //"[AVISO] "##"Registro de exclusao S-1200 do Funcionário: "##" desprezado pois não foi transmitido."
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			Else
				aAdd(aLogsErr, OemToAnsi(STR0148) + OemToAnsi(STR0021) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0151) ) //"[AVISO] "##"Registro S-1200 do Funcionário: "##" não foi encontrado. A exclusão não poderá ser realizada."
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			EndIf
			(cSRAAlias)->(DBSkip())
			Loop
		EndIf

		If !lRelat
			nVldOpcoes := fVldOpcoes(aCheck, cStatC91)

			If nVldOpcoes == 1
				If aScan( aCpfDesp, { |x| x == SRA->RA_CIC } ) == 0
					aAdd(aCpfDesp, SRA->RA_CIC)
					aAdd(aLogsErr, OemToAnsi(STR0021) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0026) ) //##"Registro S-1200 do Funcionário: "##"  não foi sobrescrito."
					aAdd(aLogsErr, "" )
					If lTrabSemVinc
						aEmp_1200[4]++ //Inclui TSV nao integrado
					Else
						aEmp_1200[2]++ //Inclui TCV nao integrado
					EndIf
				EndIf
				(cSRAAlias)->(DBSkip())
				Loop
			ElseIf nVldOpcoes == 2
				If aScan( aCpfDesp, { |x| x == SRA->RA_CIC } ) == 0
					aAdd(aCpfDesp, SRA->RA_CIC)
					aAdd(aLogsErr, OemToAnsi(STR0021) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0027) ) //##"Registro S-1200 do Funcionário: "##" não foi retificado."
					aAdd(aLogsErr, "" )
					If lTrabSemVinc
						aEmp_1200[4]++ //Inclui TSV nao integrado
					Else
						aEmp_1200[2]++ //Inclui TCV nao integrado
					EndIf
				EndIf
				(cSRAAlias)->(DBSkip())
				Loop
			ElseIf nVldOpcoes == 3
				If aScan( aCpfDesp, { |x| x == SRA->RA_CIC } ) == 0
					aAdd(aCpfDesp, SRA->RA_CIC)
					aAdd(aLogsErr, OemToAnsi(STR0021) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0028) ) //##"Registro S-1200 do Funcionário: "##" desprezado pois está aguardando retorno do governo."
					aAdd(aLogsErr, "" )
					If lTrabSemVinc
						aEmp_1200[4]++ //Inclui TSV nao integrado
					Else
						aEmp_1200[2]++ //Inclui TCV nao integrado
					EndIf
				EndIf
				(cSRAAlias)->(DBSkip())
				Loop
			ElseIf cStatC91 == "99"
				aAdd(aLogsErr, OemToAnsi(STR0021) + SRA->RA_CIC + " - " + AllTrim(SRA->RA_NOME) + OemToAnsi(STR0166) ) //##"Registro S-1200 do Funcionário: "##" desprezado pois há evento de exclusão pendente para transmissão."
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
				(cSRAAlias)->(DBSkip())
				Loop
			Endif
		EndIf

		//refaz variaveis abaixo com base na filial posicionada
		cFilLocCTT := FWxFilial("CTT")

		If (!lDtPgto .And. __oSt01_1 == Nil) .Or. (lDtPgto .And. __oSt01_2 == Nil) .OR. (lPgtCompl .AND. __oSt01_3 == Nil)
			IF lPgtCompl
				__oSt01_3 := FWPreparedStatement():New()
				cQrySt 	  := "SELECT SRD.RD_ROTEIR "
			ElseIf !lDtPgto
				__oSt01_1 := FWPreparedStatement():New()
				cQrySt 	  := "SELECT SRD.RD_ROTEIR, SRD.RD_SEMANA "
			Else
				__oSt01_2 := FWPreparedStatement():New()
				cQrySt	  := "SELECT SRD.RD_ROTEIR, SRD.RD_DATPGT "
			EndIf
			cQrySt += "FROM " + RetSqlName('SRD') + " SRD "
			cQrySt += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRDxRY + " AND SRD.RD_ROTEIR = SRY.RY_CALCULO "
			cQrySt += "WHERE SRD.RD_FILIAL = ? AND "
			cQrySt += 		"SRD.RD_MAT = ? AND "
			cQrySt += 		"SRD.RD_PERIODO = '" + cPer1200 + "' AND "
			cQrySt += 		"SRD.RD_EMPRESA = '  ' AND "
			cQrySt += 		"SRD.D_E_L_E_T_ = ' ' AND "
			cQrySt += 		"SRY.RY_TIPO != 'K' AND "
			cQrySt += 		"SRY.D_E_L_E_T_ = ' ' "
			If cOpcTab == "1"
				cQrySt += "UNION "
				IF lPgtCompl
					cQrySt += "SELECT SRC.RC_ROTEIR "
				ElseIf !lDtPgto
					cQrySt += "SELECT SRC.RC_ROTEIR, SRC.RC_SEMANA "
				Else
					cQrySt += "SELECT SRC.RC_ROTEIR, SRC.RC_DATA "
				EndIf
				cQrySt += "FROM " + RetSqlName('SRC') + " SRC "
				cQrySt += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRCxRY + " AND SRC.RC_ROTEIR = SRY.RY_CALCULO "
				cQrySt += "WHERE SRC.RC_FILIAL = ? AND "
				cQrySt += 		"SRC.RC_MAT = ? AND "
				cQrySt += 		"SRC.RC_PERIODO = '" + cPer1200 + "' AND "
				cQrySt += 		"SRC.D_E_L_E_T_ = ' ' AND "
				cQrySt += 		"SRY.RY_TIPO != 'K' AND "
				cQrySt += 		"SRY.D_E_L_E_T_ = ' ' "
			Else
				If lPgtCompl
					cQrySt += "GROUP BY SRD.RD_ROTEIR "
				ElseIf !lDtPgto
					cQrySt += "GROUP BY SRD.RD_ROTEIR, SRD.RD_SEMANA "
				Else
					cQrySt += "GROUP BY SRD.RD_ROTEIR, SRD.RD_DATPGT "
				EndIf
			EndIf
			cQrySt := ChangeQuery(cQrySt)
			If lPgtCompl
				__oSt01_3:SetQuery(cQrySt)
			ElseIf !lDtPgto
				__oSt01_1:SetQuery(cQrySt)
			Else
				__oSt01_2:SetQuery(cQrySt)
			EndIf
		EndIf

		IF lPgtCompl
			__oSt01_3:SetString(1, (cSRAAlias)->RA_FILIAL)
			__oSt01_3:SetString(2, (cSRAAlias)->RA_MAT)
			If cOpcTab == "1"
				__oSt01_3:SetString(3, (cSRAAlias)->RA_FILIAL)
				__oSt01_3:SetString(4, (cSRAAlias)->RA_MAT)
			EndIf
		ELSE
			If !lDtPgto
				__oSt01_1:SetString(1, (cSRAAlias)->RA_FILIAL)
				__oSt01_1:SetString(2, (cSRAAlias)->RA_MAT)
				If cOpcTab == "1"
					__oSt01_1:SetString(3, (cSRAAlias)->RA_FILIAL)
					__oSt01_1:SetString(4, (cSRAAlias)->RA_MAT)
				EndIf
			Else
				__oSt01_2:SetString(1, (cSRAAlias)->RA_FILIAL)
				__oSt01_2:SetString(2, (cSRAAlias)->RA_MAT)
				If cOpcTab == "1"
					__oSt01_2:SetString(3, (cSRAAlias)->RA_FILIAL)
					__oSt01_2:SetString(4, (cSRAAlias)->RA_MAT)
				EndIf
			EndIf
		ENDIF
		If lPgtCompl
			cQrySt := __oSt01_3:getFixQuery()
		ElseIf !lDtPgto
			cQrySt := __oSt01_1:getFixQuery()
		Else
			cQrySt := __oSt01_2:getFixQuery()
		EndIf
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cSRDRot,.T.,.T.)

		If ((cSRDRot)->(!Eof()) .Or. (SubStr(cCompete, 1, 2) == "12" .And. cTpFolha == "2" .And. !lTem132 )) .And.;
		 	( !lAglut .Or. nQtdeFol == 1 .Or. (cSRAAlias)->(RA_CIC) != cOldCic .Or. cEmp != cEmpOld )
			cOldCic		:= (cSRAAlias)->RA_CIC
			cEmpOld		:= cEmp
			cOldNome 	:= SRA->RA_NOME
			cOldFil 	:= SRA->RA_FILIAL
			cOldOcorr 	:= SRA->RA_OCORREN
			lAbriuXml 	:= .T.
			aLogDiss	:= {}
			aContdmDev	:= {}
			lCPFDepOk	:= .T.
			lRAZOk		:= .T.
			lRJ5Ok		:= .T.
			lFornPLA	:= .T.
			aFornPLA	:= {}
			aDepAgreg	:= {}
			aRJ5CC		:= {}
			aCodDmDev	:= {}
			aDados		:= {}
			aErros		:= {}

			If !lRelat
				aEvtRemun 	:= {}
				aIdeEven 	:= {}
				aIdeTrabal 	:= {}
				aProcJud 	:= {}
				aInfMV	 	:= {}
				aRemOutEmp 	:= {}
				aInfCompl 	:= {}
				aInfInter 	:= {}
				aDmDev	 	:= {}
				aInfPerApur	:= {}
				aEstLotApur	:= {}
				aRemPerApur	:= {}
				aItRemApur 	:= {}
				aInfSauCole	:= {}
				aDetOper 	:= {}
				aDetPlano 	:= {}
				aInfAgNoc 	:= {}
				aInfTrabInt	:= {}
				aInfPerAnt 	:= {}
				aIdeADCAnt 	:= {}
				aIdePer 	:= {}
				aEstLotAnt 	:= {}
				aRemPerAnt 	:= {}
				aItRemAnt 	:= {}
				aAgNocAnt 	:= {}
				aComplCont	:= {}
			EndIf
			AbreXML(cCompete, cTpFolha, lTrabSemVinc, lComplTSV, aEstb, cOpcTab, cTrabSemVinc, nQtdeFol)
		EndIf

		If (cSRDRot)->(!Eof())
			IncProc("Filial: " + SRA->RA_FILIAL + " Matricula: " + SRA->RA_MAT )
			If aScan( aContdmDev, { |x| x[1] == cFilEnv + ";" + SRA->RA_FILIAL+SRA->RA_MAT  } ) == 0
				aAdd( aContdmDev, { cFilEnv + ";" + SRA->RA_FILIAL+SRA->RA_MAT} )
			EndIf
			nAuxTot 	:= 0

			While (cSRDRot)->(!Eof())

				lGera1200 	:= .T.

				If SubStr(cCompete, 1, 2) == "12" .And. ((cTpFolha == "2" .And. ((cSRDRot)->RD_ROTEIR != "132" .Or. fGetTipoRot( (cSRDRot)->RD_ROTEIR ) != "6")) .Or. cTpFolha != "2" .And. ((cSRDRot)->RD_ROTEIR == "132" .Or. fGetTipoRot( (cSRDRot)->RD_ROTEIR ) == "6"))
					(cSRDRot)->( dbSkip() )
					LOOP
				EndIf

				If SubStr(cCompete, 1, 2) == "12" .And. cTpFolha == "2" .And. ((cSRDRot)->RD_ROTEIR == "132" .Or. fGetTipoRot( (cSRDRot)->RD_ROTEIR ) == "6")
					lTem132	:= .T.
				EndIf

				IF !lAfastado .And. !lGeraRes .And. cTpFolha == "1" .And. ( (cSRDRot)->RD_ROTEIR == "FOL" .Or. fGetTipoRot( (cSRDRot)->RD_ROTEIR ) $ "1|5" )
					SRD->( dbSetOrder(1) )//RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
					IF SRD->( dbSeek( (cSRAAlias)->RA_FILIAL + SRA->RA_MAT + cPer1200 ) )
						While SRD->( !EoF() ) .And. SRD->RD_FILIAL + SRD->RD_MAT + SRD->RD_PERIODO == (cSRAAlias)->RA_FILIAL + SRA->RA_MAT + cPer1200
							If SRD->RD_ROTEIR == (cSRDRot)->RD_ROTEIR .And. SRD->RD_PD $ (aCodFol[13,1]+"/"+aCodFol[14,1]+"/"+aCodFol[17,1]+"/"+aCodFol[108,1]+"/"+aCodFol[219,1]+"/"+aCodFol[337,1]+"/"+aCodFol[338,1])
								nAuxTot += SRD->RD_VALOR
								Exit
							EndIf
							SRD->( dbSkip() )
						EndDo
					EndIf
					If nAuxTot == 0 .And. cOpcTab == "1"
						SRC->( dbSetOrder(4) )//RC_FILIAL+RC_MAT+RC_PERIODO+RC_ROTEIR+RC_SEMANA+RC_PD
						IF SRC->( dbSeek( (cSRAAlias)->RA_FILIAL + SRA->RA_MAT + cPer1200 ) )
							While SRC->( !EoF() ) .And. SRC->RC_FILIAL + SRC->RC_MAT + SRC->RC_PERIODO == (cSRAAlias)->RA_FILIAL + SRA->RA_MAT + cPer1200
								If SRC->RC_ROTEIR == (cSRDRot)->RD_ROTEIR .And. SRC->RC_PD $ (aCodFol[13,1]+"/"+aCodFol[14,1]+"/"+aCodFol[17,1]+"/"+aCodFol[108,1]+"/"+aCodFol[219,1]+"/"+aCodFol[337,1]+"/"+aCodFol[338,1])
									nAuxTot += SRC->RC_VALOR
									Exit
								EndIf
								SRC->( dbSkip() )
							EndDo
						EndIf
					EndIf
					If nAuxTot == 0
						lGera1200 := .F.
						If lRelat
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0075) } )//"Funcionário foi desprezado pois está sem movimento"
						EndIf
						(cSRDRot)->( dbSkip() )
						Loop
					EndIf
				EndIf

				If Select( cSRDAlias ) > 0
					(cSRDAlias)->( dbCloseArea() )
				EndIf

				If Select( cSRDAut ) > 0
					(cSRDAut)->( dbCloseArea() )
				EndIf

				If Select( cSRDTabRJ ) > 0
					(cSRDTabRJ)->( dbCloseArea() )
				EndIf

				If Select( cSRDTabRH ) > 0
					(cSRDTabRH)->( dbCloseArea() )
				EndIf

				If (!lDtPgto .And. __oSt02_1 == Nil) .Or. (lDtPgto .And. __oSt02_2 == Nil) .OR. (lPgtCompl .AND. __oSt02_3 == Nil)
					IF lPgtCompl
						__oSt02_3 := FWPreparedStatement():New()
					ElseIf !lDtPgto
						__oSt02_1 := FWPreparedStatement():New()
					Else
						__oSt02_2 := FWPreparedStatement():New()
					EndIf
					cQrySt := "SELECT SRD.RD_FILIAL,SRD.RD_MAT,SRD.RD_DATARQ,SRD.RD_CC,SRD.RD_PD,SRD.RD_PERIODO,SRD.RD_ROTEIR,SUM(SRD.RD_HORAS) RD_HORAS,SUM(SRD.RD_VALOR) RD_VALOR,MAX(SRD.RD_DATPGT) RD_DATPGT, MAX(SRD.R_E_C_N_O_) RECNO,'SRD' AS TAB, SRD.RD_SEMANA "
					cQrySt += "FROM " + RetSqlName('SRD') + " SRD "
					cQrySt += "WHERE SRD.RD_FILIAL = ? AND "
					cQrySt += 		"SRD.RD_MAT = ? AND "
					cQrySt += 		"SRD.RD_PERIODO = '" + cPer1200 +  "' AND "
					cQrySt += 		"SRD.RD_ROTEIR = ? AND "
					IF !lPgtCompl
						If !lDtPgto
							cQrySt += 	"SRD.RD_SEMANA = ? AND "
						Else
							cQrySt += 	"SRD.RD_DATPGT = ? AND "
						EndIf
					ENDIF
					cQrySt += 		"SRD.RD_EMPRESA = '  ' AND "
					cQrySt += 		"SRD.D_E_L_E_T_ = ' ' "
					cQrySt += "GROUP BY RD_FILIAL, RD_MAT, RD_DATARQ, RD_CC, RD_PD, RD_PERIODO, RD_ROTEIR, RD_SEMANA "
					If cOpcTab == "1"
						cQrySt += "UNION ALL "
						cQrySt += "SELECT SRC.RC_FILIAL,SRC.RC_MAT,SRC.RC_PERIODO,SRC.RC_CC,SRC.RC_PD,SRC.RC_PERIODO,SRC.RC_ROTEIR,SUM(SRC.RC_HORAS) RD_HORAS,SUM(SRC.RC_VALOR) RD_VALOR,MAX(SRC.RC_DATA) RD_DATPGT, MAX(SRC.R_E_C_N_O_) RECNO,'SRC' AS TAB, SRC.RC_SEMANA "
						cQrySt += "FROM " + RetSqlName('SRC') + " SRC "
						cQrySt += "WHERE SRC.RC_FILIAL = ? AND "
						cQrySt += 		"SRC.RC_MAT = ? AND "
						cQrySt += 		"SRC.RC_PERIODO = '" + cPer1200 +  "' AND "
						cQrySt += 		"SRC.RC_ROTEIR = ? AND "
						IF !lPgtCompl
							If !lDtPgto
								cQrySt += 	"SRC.RC_SEMANA = ? AND "
							Else
								cQrySt += 	"SRC.RC_DATA = ? AND "
							EndIf
						ENDIF
						cQrySt += 		"SRC.D_E_L_E_T_ = ' ' "
						cQrySt += "GROUP BY RC_FILIAL, RC_MAT, RC_PERIODO, RC_CC, RC_PD, RC_PERIODO, RC_ROTEIR, RC_SEMANA "
					EndIf
					cQrySt += "ORDER BY 1, 2, 3, 4, 5 "
					cQrySt := ChangeQuery(cQrySt)
					IF lPgtCompl
						__oSt02_3:SetQuery(cQrySt)
					ElseIf !lDtPgto
						__oSt02_1:SetQuery(cQrySt)
					Else
						__oSt02_2:SetQuery(cQrySt)
					EndIf
				EndIf

				IF lPgtCompl
					__oSt02_3:SetString(1, (cSRAAlias)->RA_FILIAL)
					__oSt02_3:SetString(2, (cSRAAlias)->RA_MAT)
					__oSt02_3:SetString(3, (cSRDRot)->RD_ROTEIR)

					If cOpcTab == "1"
						__oSt02_3:SetString(4, (cSRAAlias)->RA_FILIAL)
						__oSt02_3:SetString(5, (cSRAAlias)->RA_MAT)
						__oSt02_3:SetString(6, (cSRDRot)->RD_ROTEIR)
					EndIf
				ELSE
					If !lDtPgto
						__oSt02_1:SetString(1, (cSRAAlias)->RA_FILIAL)
						__oSt02_1:SetString(2, (cSRAAlias)->RA_MAT)
						__oSt02_1:SetString(3, (cSRDRot)->RD_ROTEIR)
						__oSt02_1:SetString(4, (cSRDRot)->RD_SEMANA)

						If cOpcTab == "1"
							__oSt02_1:SetString(5, (cSRAAlias)->RA_FILIAL)
							__oSt02_1:SetString(6, (cSRAAlias)->RA_MAT)
							__oSt02_1:SetString(7, (cSRDRot)->RD_ROTEIR)
							__oSt02_1:SetString(8, (cSRDRot)->RD_SEMANA)
						EndIf
					Else
						__oSt02_2:SetString(1, (cSRAAlias)->RA_FILIAL)
						__oSt02_2:SetString(2, (cSRAAlias)->RA_MAT)
						__oSt02_2:SetString(3, (cSRDRot)->RD_ROTEIR)
						__oSt02_2:SetString(4, (cSRDRot)->RD_DATPGT)
						If cOpcTab == "1"
							__oSt02_2:SetString(5, (cSRAAlias)->RA_FILIAL)
							__oSt02_2:SetString(6, (cSRAAlias)->RA_MAT)
							__oSt02_2:SetString(7, (cSRDRot)->RD_ROTEIR)
							__oSt02_2:SetString(8, (cSRDRot)->RD_DATPGT)
						EndIf
					EndIf
				ENDIF
				IF lPgtCompl
					cQrySt := __oSt02_3:getFixQuery()
				ElseIf !lDtPgto
					cQrySt := __oSt02_1:getFixQuery()
				Else
					cQrySt := __oSt02_2:getFixQuery()
				EndIf
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),If(!lPagAuto, cSRDAlias, cSRDAut),.T.,.T.)

				If lPagAuto
					fCriaTmp(cSRDAlias, cSRDAut)
				EndIf

				If lVerRJ5
					fVerRJ5A(cSRDAlias, cSRDTabRJ, cPer1200, @lRJ5Ok, @aRJ5CC)
				EndIf

				If !lGeraRat
					fGerRatA(cSRDAlias, cSRDTabRJ, cPer1200)
				EndIf

				If !lVerRJ5 .Or. (lVerRJ5 .And. lRJ5Ok)
					CorpoXML(cOpcTab, cCompete, lGeraRes, aResCompl, @aLogDiss, aEstb, lComplTSV, cTpFolha, Nil, @lCPFDepOk, @aDepAgreg, cOptSimp, aTabInss, @lRJ5Ok, @aRJ5CC, @lRAZOk, lRelat, lComplCont, lExiste2300, @lDissMV, @aErros, @aLogPeric)
				EndIf

				If !lPagAuto .And. lGeraRat
					(cSRDAlias)->(dbCloseArea())
				Else
					oTmpTable:Delete()
					oTmpTable := Nil
					__oSt02_1 := Nil
					__oSt02_2 := Nil
					__oSt02_3 := Nil
				EndIf

				If lVerRJ5 .Or. !lGeraRat
					oTmpTabRJ:Delete()
					oTmpTabRJ := Nil
				EndIf

				IF lPgtCompl .And. ( (cSRDRot)->RD_ROTEIR $ "FOL/AUT" .Or. fGetTipoRot( (cSRDRot)->RD_ROTEIR ) $ "1/9" )
					Exit
				ENDIF
				(cSRDRot)->(dbSkip())
				Loop
			EndDo
		EndIf

		(cSRDRot)->(DbCloseArea())

		If SubStr(cCompete, 1, 2) == "12" .And. cTpFolha == "2" .And. !lTem132
			cOldCic		:= (cSRAAlias)->RA_CIC
			cOldNome 	:= SRA->RA_NOME
			If Select( cSRDAlias ) > 0
				(cSRDAlias)->( dbCloseArea() )
			EndIf
			If Select( cSRDTabRJ ) > 0
				(cSRDTabRJ)->( dbCloseArea() )
			EndIf

			If __oSt03 == Nil
				__oSt03 := FWPreparedStatement():New()
				cQrySt := "SELECT SRD.RD_FILIAL,SRD.RD_MAT,SRD.RD_DATARQ,SRD.RD_CC,SRD.RD_PD,SRD.RD_PERIODO,SRD.RD_ROTEIR,SUM(SRD.RD_HORAS) RD_HORAS,SUM(SRD.RD_VALOR) RD_VALOR,MAX(SRD.RD_DATPGT) RD_DATPGT, MAX(SRD.R_E_C_N_O_) RECNO,'SRD' AS TAB, SRD.RD_SEMANA "
				cQrySt += "FROM " + RetSqlName('SRD') + " SRD "
				cQrySt += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRDxRY + " AND SRD.RD_ROTEIR = SRY.RY_CALCULO "
				cQrySt += "WHERE SRD.RD_FILIAL = ? AND "
				cQrySt += 		"SRD.RD_MAT = ? AND "
				cQrySt += 		"SRD.RD_PERIODO >= '" + cDtIni + "' AND "
				cQrySt += 		"SRD.RD_PERIODO <= '" + cDtFim + "' AND "
				cQrySt += 		"SRD.RD_EMPRESA = '  ' AND "
				cQrySt += 		"SRY.RY_TIPO = '6' AND "
				cQrySt += 		"SRD.D_E_L_E_T_ = ' ' AND "
				cQrySt += 		"SRY.D_E_L_E_T_ = ' ' "
				cQrySt += "GROUP BY RD_FILIAL, RD_MAT, RD_DATARQ, RD_CC, RD_PD, RD_PERIODO, RD_ROTEIR, RD_SEMANA "
				If cOpcTab == "1"
					cQrySt += "UNION ALL "
					cQrySt += "SELECT SRC.RC_FILIAL,SRC.RC_MAT,SRC.RC_PERIODO,SRC.RC_CC,SRC.RC_PD,SRC.RC_PERIODO,SRC.RC_ROTEIR,SUM(SRC.RC_HORAS) RD_HORAS,SUM(SRC.RC_VALOR) RD_VALOR,MAX(SRC.RC_DATA) RD_DATPGT, MAX(SRC.R_E_C_N_O_) RECNO,'SRC' AS TAB, SRC.RC_SEMANA "
					cQrySt += "FROM " + RetSqlName('SRC') + " SRC "
					cQrySt += "INNER JOIN " + RetSqlName('SRY') + " SRY ON " + cJoinRCxRY + " AND SRC.RC_ROTEIR = SRY.RY_CALCULO "
					cQrySt += "WHERE SRC.RC_FILIAL = ? AND "
					cQrySt += 		"SRC.RC_MAT = ? AND "
					cQrySt += 		"SRC.RC_PERIODO >= '" + cDtIni + "' AND "
					cQrySt += 		"SRC.RC_PERIODO <= '" + cDtFim + "' AND "
					cQrySt += 		"SRY.RY_TIPO = '6' AND "
					cQrySt += 		"SRC.D_E_L_E_T_ = ' ' AND "
					cQrySt += 		"SRY.D_E_L_E_T_ = ' ' "
					cQrySt += "GROUP BY RC_FILIAL, RC_MAT, RC_PERIODO, RC_CC, RC_PD, RC_PERIODO, RC_ROTEIR, RC_SEMANA "
				EndIf
				cQrySt += "ORDER BY 1, 2, 3, 4, 5 "
				cQrySt := ChangeQuery(cQrySt)
				__oSt03:SetQuery(cQrySt)
			EndIf
			__oSt03:SetString(1, (cSRAAlias)->RA_FILIAL)
			__oSt03:SetString(2, (cSRAAlias)->RA_MAT)
			If cOpcTab == "1"
				__oSt03:SetString(3, (cSRAAlias)->RA_FILIAL)
				__oSt03:SetString(4, (cSRAAlias)->RA_MAT)
			EndIf
			cQrySt := __oSt03:getFixQuery()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cSRDAlias,.T.,.T.)

			If lVerRJ5 .And. lRJ5Ok
				fVerRJ5A(cSRDAlias, cSRDTabRJ, cPer1200, @lRJ5Ok, @aRJ5CC)
			EndIf

			If !lGeraRat
				fGerRatA(cSRDAlias, cSRDTabRJ, cPer1200)
			EndIf

			If (cSRDAlias)->( !EoF() )
				If !lAbriuXml
					lAbriuXml := .T.
					AbreXML(cCompete, cTpFolha, lTrabSemVinc, lComplTSV, aEstb, cOpcTab, cTrabSemVinc,nQtdeFol)
				EndIf
				If !lVerRJ5 .Or. (lVerRJ5 .And. lRJ5Ok)
					CorpoXML(cOpcTab, cCompete, lGeraRes, aResCompl, @aLogDiss, aEstb, lComplTSV, cTpFolha, lTem132, Nil, Nil, cOptSimp, aTabInss, @lRJ5Ok, @aRJ5CC, Nil, lRelat, lComplCont, lExiste2300, Nil, @aErros)
				EndIf
			EndIf
			(cSRDAlias)->(dbCloseArea())
		EndIf

		(cSRAAlias)->(DBSkip())
		lVerdDmDev := !lTrabSemVinc .Or. ( lTrabSemVinc .And. aScan( aCodDmDev, { |x| x[2] != 1 } ) == 0 )

		If ( nPosEmp := aScan( aSM0, { |x| x[1] + x[2] == cEmpAnt + (cSRAAlias)->RA_FILIAL } ) ) > 0
			cEmp 	:= SubStr(aSM0[nPosEmp, 18], 1, 8)
		EndIf

		If lAbriuXml .And. (cSRAAlias)->(!Eof())
			If !lRelat .And. lGera1200 .And. lRAZOk .And. lVerdDmDev .And. (!lVerRJ5 .Or. (lVerRJ5 .And. lRJ5Ok)) .And. ( !lAglut .Or. nQtdeFol == 1 .Or. (cSRAAlias)->(RA_CIC) != cOldCic .Or. (cEmp != cEmpOld) ) .And. (IIF(cVersaoEnv >= "2.6.00", lCPFDepOk, .T. ))
				cBkpFilEnv	:= cFilEnv
				//Para multiplo vinculo, envia o XML para a matriz
				If lAglut
					If Len(aContdmDev) > 1
						cFilEnv := cFilAnt := fVldMatriz(cFilEnv, cPer1200)
					ElseIf !Empty(aContdmDev)
						cFilEnv := cFilAnt := SubStr( aContdmDev[1,1], 1, FwSizeFilial() )
					EndIf
				EndIf
				Begin Transaction
					lRetXml := fXml1200( @cXml, cRetfNew, cRecibo, cTpFolha, (SubStr(cCompete, 3, 4) + If(cTpFolha == "1", "-" + Substr(cCompete, 1, 2), "" )), cIdXml, cVersMw, @aErros, cPer1200, cFilEnv, lAdmPubl, cTpInsc, cNrInsc )
					lAbriuXml := .F.
					If lRetXml
						If !lMiddleware .And. cStatC91 $ "4"
							cXml := StrTran(cXml, "<indRetif>1</indRetif>", "<indRetif>2</indRetif>")
						EndIf
						cXml := FwNoAccent(cXml)
						GrvTxtArq(alltrim(cXml), "S1200", cOldCic)
						If !lMiddleware
							cTafKey := "S1200" + cPer1200 + cTpFolha + cOldCic
							SM0->(dbSeek( cEmpAnt + cFilEnv ))
							aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, cTafKey , "3", "S1200", , "", , , , "GPE", , "", If(nQtdeFol > 1 .Or. l2300MV .Or. lDissMV, "MV", "") )
						Else
							aAdd( aDados, { xFilial("RJE", cFilEnv), cFilEnv, cTpInsc, Iif( cTpInsc == "1" .And. !lAdmPubl, SubStr(cNrInsc, 1, 8), cNrInsc ), "S1200", (SubStr(cCompete, 3, 4) + Iif(cTpFolha == "1", Substr(cCompete, 1, 2), "" )), cKeyMid, cIdXml, cRetfNew, "12", cStatNew, Date(), Time(), cOperNew, NIL, cRecibo } )
							If !(fGravaRJE( aDados, cXML, lNovoRJE, nRecEvt ))
								aAdd( aErros, OemToAnsi(STR0155) )//"Ocorreu um erro na gravação do registro na tabela RJE"
								DisarmTransaction()
							EndIf
						EndIf
					ElseIf lMiddleware
						DisarmTransaction()
					EndIf
				End Transaction
				If Len( aErros ) > 0
					cMsgErro := ''
					If !lMiddleware
						FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
						FormText(@cMsgErro)
					Else
						For nCont := 1 To Len(aErros)
							cMsgErro += aErros[nCont] + Chr(13) + Chr(10)
						Next nCont
					EndIf
					aErros[1] := cMsgErro
					aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
					aAdd(aLogsErr, "" )
					aAdd(aLogsErr, aErros[1] )
					If lTrabSemVinc
						aEmp_1200[4]++ //Inclui TSV nao integrado
					Else
						aEmp_1200[2]++ //Inclui TCV nao integrado
					EndIf
				Else
					If !lMiddleware
						aAdd(aLogsOk, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0049) ) //##"Registro S-1200 do Funcionário: "##" Integrado com TAF."
					Else
						aAdd(aLogsOk, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0165) ) //##"Registro S-1200 do Funcionário: "##" Integrado com Middleware."
					EndIf
					If lMsgDiss
						aAdd(aLogsOk, OemToAnsi(STR0177) + OemToAnsi(STR0178) ) //##""Valores de dissídio anteriores ao período selecionado foram integrados."
						aAdd(aLogsOk, OemToAnsi(STR0179) ) //##"Caso a integração seja indevida consulte orientação em https://centraldeatendimento.totvs.com/hc/pt-br/articles/360018603231"
					EndIf
					aAdd(aLogsOk, "" )
					If lTrabSemVinc
						aEmp_1200[3]++ //Inclui TSV integrado
					Else
						aEmp_1200[1]++ //Inclui TCV integrado
					EndIf
				Endif
				If !Empty(aLogDiss)
					For nCont := 1 To Len(aLogDiss)
						aAdd(aLogsOk, aLogDiss[nCont] )
					Next nCont
					aAdd(aLogsOk, "" )
				EndIf
				cFilEnv	:= cBkpFilEnv
				If !lCPFDepOk
					For nCont := 1 To Len(aDepAgreg)
						aAdd(aLogsOk, aDepAgreg[nCont] )
					Next nCont
					aAdd(aLogsOk, "" )
				EndIf
			ElseIf cVersaoEnv >= "2.6.00" .AND. !lCPFDepOk
				For nCont := 1 To Len(aDepAgreg)
					aAdd(aLogsErr, aDepAgreg[nCont] )
				Next nCont
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			ElseIf !lVerdDmDev
				aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
				aAdd(aLogsErr, OemToAnsi(STR0057) )//"Trabalhador sem vínculo possui mais de um recibo de pagamento com o mesmo identificador"
				aAdd(aLogsErr, OemToAnsi(STR0058) )//"Será necessário efetuar a ativação do parâmetro MV_PERAUT através do módulo Configurador"
				aAdd(aLogsErr, OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=415710563" )//"Para mais informações, consulte a documentação disponível em: "
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			ElseIf lVerRJ5 .And. !lRJ5Ok
				aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
				aAdd(aLogsErr, OemToAnsi(STR0068) )//"O(s) centro(s) de custo abaixo não possuem relacionamento na tabela RJ5 - Relacionamentos CTT:"
				For nCont := 1 To Len(aRJ5CC)
					aAdd(aLogsErr, aRJ5CC[nCont] )
				Next nCont
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			ElseIf !lRAZOk
				aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
				aAdd(aLogsErr, OemToAnsi(STR0073) )//"Existem registros duplicados encontrados nas tabelas RAW/RAZ, por favor acesse a "
				aAdd(aLogsErr, OemToAnsi(STR0074) )//rotina de Múltiplos vínculos e realize as devidas correções. Mais informações em: http://tdn.totvs.com/x/cUClGw.
				aAdd(aLogsErr, "" )
			ElseIf lRelat .And. !lVerdDmDev
				aAdd( aRelIncons, { cOldFil, cOldCic, OemToAnsi(STR0057) + " " + OemToAnsi(STR0058) + " " + OemToAnsi(STR0053) + "http://tdn.totvs.com/x/Yz3HG"} )//"Trabalhador sem vínculo possui mais de um recibo de pagamento com o mesmo identificador"##"Será necessário efetuar a ativação do parâmetro MV_PERAUT através do módulo Configurador"##"Para mais informações, consulte a documentação disponível em: "
			ElseIf lRelat .And. lVerRJ5 .And. !lRJ5Ok
				aAdd( aRelIncons, { cOldFil, cOldCic, OemToAnsi(STR0068)} )//"O(s) centro(s) de custo abaixo não possuem relacionamento na tabela RJ5 - Relacionamentos CTT:"
				For nCont := 1 To Len(aRJ5CC)
					aAdd(aLogsErr, aRJ5CC[nCont] )
					aAdd( aRelIncons, { cOldFil, cOldCic, aRJ5CC[nCont]} )
				Next nCont
			ElseIf lRelat .And. !lRAZOk
				aAdd( aRelIncons, { cOldFil, cOldCic, OemToAnsi(STR0073) + OemToAnsi(STR0074)} )//"Existem registros duplicados encontrados nas tabelas RAW/RAZ, por favor acesse a "##"rotina de Múltiplos vínculos e realize as devidas correções. Mais informações em: http://tdn.totvs.com/x/cUClGw."
			EndIf
		EndIf
	End

	If lAbriuXml .And. !lExcLote
		If !lRelat .And. lGera1200 .And. lVerdDmDev .And. (!lVerRJ5 .Or. (lVerRJ5 .And. lRJ5Ok)) .And. (IIF(cVersaoEnv >= "2.6.00", lCPFDepOk, .T. )) .AND. lFornPLA
			lAbriuXml := .F.
			//Para multiplo vinculo, envia o XML para a matriz
			If lAglut
				If Len(aContdmDev) > 1
					cFilEnv := cFilAnt := fVldMatriz(cFilEnv, cPer1200)
				ElseIf !Empty(aContdmDev)
					cFilEnv := cFilAnt := SubStr( aContdmDev[1,1], 1, FwSizeFilial() )
				EndIf
			EndIf
			Begin Transaction
				lRetXml := fXml1200( @cXml, cRetfNew, cRecibo, cTpFolha, (SubStr(cCompete, 3, 4) + If(cTpFolha == "1", "-" + Substr(cCompete, 1, 2), "" )), cIdXml, cVersMw, @aErros, cPer1200, cFilEnv, lAdmPubl, cTpInsc, cNrInsc, cGpeAmbe )
				If lRetXml
					If !lMiddleware .And. cStatC91 $ "4"
						cXml := StrTran(cXml, "<indRetif>1</indRetif>", "<indRetif>2</indRetif>")
					EndIf
					cXml := FwNoAccent(cXml)
					GrvTxtArq(alltrim(cXml), "S1200", cOldCic)
					If !lMiddleware
						cTafKey := "S1200" + cPer1200 + cTpFolha + cOldCic
						SM0->(dbSeek( cEmpAnt + cFilEnv ))
						aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, cTafKey , "3", "S1200", , "", , , , "GPE", , "", If(nQtdeFol > 1 .Or. l2300MV .Or. lDissMV, "MV", "") )
					Else
						aAdd( aDados, { xFilial("RJE", cFilEnv), cFilEnv, cTpInsc, Iif( cTpInsc == "1" .And. !lAdmPubl, SubStr(cNrInsc, 1, 8), cNrInsc ), "S1200", (SubStr(cCompete, 3, 4) + Iif(cTpFolha == "1", Substr(cCompete, 1, 2), "" )), cKeyMid, cIdXml, cRetfNew, "12", cStatNew, Date(), Time(), cOperNew, Nil, cRecibo } )
						If !(fGravaRJE( aDados, cXML, lNovoRJE, nRecEvt ))
							aAdd( aErros, OemToAnsi(STR0155) )//"Ocorreu um erro na gravação do registro na tabela RJE"
							DisarmTransaction()
						EndIf
					EndIf
				ElseIf lMiddleware
					DisarmTransaction()				
				EndIf
			End Transaction
			If Len( aErros ) > 0
				cMsgErro := ''
				If !lMiddleware
					FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
					FormText(@cMsgErro)
				Else
					For nCont := 1 To Len(aErros)
						cMsgErro += aErros[nCont] + Chr(13) + Chr(10)
					Next nCont
				EndIf
				aErros[1] := cMsgErro
				aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
				aAdd(aLogsErr, "" )
				aAdd(aLogsErr, aErros[1] )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			Else
				If !lMiddleware
					aAdd(aLogsOk, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0049) ) //##"Registro S-1200 do Funcionário: "##" Integrado com TAF."
				Else
					aAdd(aLogsOk, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0165) ) //##"Registro S-1200 do Funcionário: "##" Integrado com Middleware."
				EndIf
				
				If lMsgDiss
					aAdd(aLogsOk, OemToAnsi(STR0177) + OemToAnsi(STR0178) ) //##""Valores de dissídio anteriores ao período selecionado foram integrados."
					aAdd(aLogsOk, OemToAnsi(STR0179) ) //##"Caso a integração seja indevida consulte orientação em https://centraldeatendimento.totvs.com/hc/pt-br/articles/360018603231"
				EndIf

				aAdd(aLogsOk, "" )
				If lTrabSemVinc
					aEmp_1200[3]++ //Inclui TSV integrado
				Else
					aEmp_1200[1]++ //Inclui TCV integrado
				EndIf
			Endif
			If !Empty(aLogDiss)
				For nCont := 1 To Len(aLogDiss)
					aAdd(aLogsOk, aLogDiss[nCont] )
				Next nCont
				aAdd(aLogsOk, "" )
			EndIf
			If !lCPFDepOk
				For nCont := 1 To Len(aDepAgreg)
					aAdd(aLogsOk, aDepAgreg[nCont] )
				Next nCont
				aAdd(aLogsOk, "" )
			EndIf

			If Len(aLogPeric) > 0
				For nRegPeric := 1 To Len(aLogPeric)
					aAdd(aLogsOk, aLogPeric[nRegPeric] )
				Next nRegPeric
				aAdd(aLogsOk, "" )
			EndIf

		ELSEIF cVersaoEnv >= "2.6.00" .AND. !lCPFDepOk
			For nCont := 1 To Len(aDepAgreg)
				aAdd(aLogsErr, aDepAgreg[nCont] )
			Next nCont
			aAdd(aLogsErr, "" )
			If lTrabSemVinc
				aEmp_1200[4]++ //Inclui TSV nao integrado
			Else
				aEmp_1200[2]++ //Inclui TCV nao integrado
			EndIf
		ElseIf !lVerdDmDev
			aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
			aAdd(aLogsErr, OemToAnsi(STR0057) )//"Trabalhador sem vínculo possui mais de um recibo de pagamento com o mesmo identificador"
			aAdd(aLogsErr, OemToAnsi(STR0058) )//"Será necessário efetuar a ativação do parâmetro MV_PERAUT através do módulo Configurador"
			aAdd(aLogsErr, OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=415710563" )//"Para mais informações, consulte a documentação disponível em: "
			aAdd(aLogsErr, "" )
			If lTrabSemVinc
				aEmp_1200[4]++ //Inclui TSV nao integrado
			Else
				aEmp_1200[2]++ //Inclui TCV nao integrado
			EndIf
		ElseIf lVerRJ5 .And. !lRJ5Ok
			aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
			aAdd(aLogsErr, OemToAnsi(STR0068) )//"O(s) centro(s) de custo abaixo não possuem relacionamento na tabela RJ5 - Relacionamentos CTT:"
			For nCont := 1 To Len(aRJ5CC)
				aAdd(aLogsErr, aRJ5CC[nCont] )
			Next nCont
			aAdd(aLogsErr, "" )
			If lTrabSemVinc
				aEmp_1200[4]++ //Inclui TSV nao integrado
			Else
				aEmp_1200[2]++ //Inclui TCV nao integrado
			EndIf
		ElseIf !lRAZOk
			aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) ) //##"Registro S-1200 do Funcionário: "##" não foi integrado devido ao(s) erro(s) abaixo: "
			aAdd(aLogsErr, OemToAnsi(STR0073) )//"Existem registros duplicados encontrados nas tabelas RAW/RAZ, por favor acesse a "
			aAdd(aLogsErr, OemToAnsi(STR0074) )//rotina de Múltiplos vínculos e realize as devidas correções. Mais informações em: http://tdn.totvs.com/x/cUClGw.
			aAdd(aLogsErr, "" )
		ElseIf lRelat .And. !lVerdDmDev
			aAdd( aRelIncons, { cOldFil, cOldCic, OemToAnsi(STR0057) + " " + OemToAnsi(STR0058) + " " + OemToAnsi(STR0053) + "http://tdn.totvs.com/x/Yz3HG"} )//"Trabalhador sem vínculo possui mais de um recibo de pagamento com o mesmo identificador"##"Será necessário efetuar a ativação do parâmetro MV_PERAUT através do módulo Configurador"##"Para mais informações, consulte a documentação disponível em: "
		ElseIf lRelat .And. lVerRJ5 .And. !lRJ5Ok
			aAdd( aRelIncons, { cOldFil, cOldCic, OemToAnsi(STR0068)} )//"O(s) centro(s) de custo abaixo não possuem relacionamento na tabela RJ5 - Relacionamentos CTT:"
			For nCont := 1 To Len(aRJ5CC)
				aAdd(aLogsErr, aRJ5CC[nCont] )
				aAdd( aRelIncons, { cOldFil, cOldCic, aRJ5CC[nCont]} )
			Next nCont
		ElseIf lRelat .And. !lRAZOk
			aAdd( aRelIncons, { cOldFil, cOldCic, OemToAnsi(STR0073) + OemToAnsi(STR0074)} )//"Existem registros duplicados encontrados nas tabelas RAW/RAZ, por favor acesse a "##rotina de Múltiplos vínculos e realize as devidas correções. Mais informações em: http://tdn.totvs.com/x/cUClGw.
		ElseIf !lFornPLA
			If Len(aFornPLA)> 0
				aAdd(aLogsErr, OemToAnsi(STR0021) + cOldCic + " - " + AllTrim(cOldNome) + OemToAnsi(STR0029) )
				For nCont := 1 To Len(aFornPLA)
					aAdd(aLogsErr, " - " + aFornPLA[nCont,4] )
					aAdd(aLogsErr, " - " + aFornPLA[nCont,5] )
				Next nCont
				aAdd(aLogsErr, "" )
				If lTrabSemVinc
					aEmp_1200[4]++ //Inclui TSV nao integrado
				Else
					aEmp_1200[2]++ //Inclui TCV nao integrado
				EndIf
			EndIf
		EndIf
	EndIf

	(cSRAAlias)->(DBCloseArea())
	If lAglut
		(cSRAAliasMV)->(DBCloseArea())
	EndIf
	IF oTmpCPF <> NIL
		oTmpCPF:Delete()
		oTmpCPF := Nil
	ENDIF
	If oTmpEmp <> NIL
		oTmpEmp:Delete()
		oTmpEmp := Nil
	EndIf
Next nI

cFilAnt := cBkpFil // Mantem cFilAnt conectado no sistema

dbSelectArea('SRV')
dbClearFilter()
RetIndex("SRV")
FErase(cArqTemp+OrdBagExt())

If !lRelat
	aAdd(aLogsPrc, OemToAnsi(STR0039) + cValToChar(aEmp_1200[1]) ) 	//"Trabalhadores com vínculo integrados: "
	aAdd(aLogsPrc, OemToAnsi(STR0040) + cValToChar(aEmp_1200[2]) )	//"Trabalhadores com vínculo não Integrados: "
	aAdd(aLogsPrc, OemToAnsi(STR0041) + cValToChar(aEmp_1200[3]) )	//"Trabalhadores sem vínculo integrados: "
	aAdd(aLogsPrc, OemToAnsi(STR0042) + cValToChar(aEmp_1200[4]) )	//"Trabalhadores sem vínculo não Integrados: "
	aAdd(aLogsPrc, OemToAnsi(STR0043) + cValToChar( aEmp_1200[1] + aEmp_1200[3] ) )	//"Total de registros integrados: "
	aAdd(aLogsPrc, OemToAnsi(STR0044) + cValToChar(aEmp_1200[2] + aEmp_1200[4]) )	//"Total de registros não integrados: "

	aAdd(aLogsPrc,"")
	aAdd(aLogsPrc, Replicate("-",132) )
	aAdd(aLogsPrc, OemToAnsi(STR0069)+": " +  SecsToTime(nHrInicio))				//Inicio Processamento:
	nHrFim 	:= SecsToTime(Seconds())
	aAdd(aLogsPrc,+OemToAnsi(STR0070)+":    " + nHrFim)							//Fim Processamento:
	aAdd(aLogsPrc,"")
	aAdd(aLogsPrc,OemToAnsi(STR0071+": " + SecsToTime(Seconds() - nHrInicio)))		//Duracao do Processamento
Else
	fGeraRelat( cCompete )
EndIf

aEvtRemun 	:= {}
aIdeEven 	:= {}
aIdeTrabal 	:= {}
aProcJud 	:= {}
aInfMV	 	:= {}
aRemOutEmp 	:= {}
aInfCompl 	:= {}
aInfInter 	:= {}
aDmDev	 	:= {}
aInfPerApur	:= {}
aEstLotApur	:= {}
aRemPerApur	:= {}
aItRemApur 	:= {}
aInfSauCole	:= {}
aDetOper 	:= {}
aDetPlano 	:= {}
aInfAgNoc 	:= {}
aInfTrabInt	:= {}
aInfPerAnt 	:= {}
aIdeADCAnt 	:= {}
aIdePer 	:= {}
aEstLotAnt 	:= {}
aRemPerAnt 	:= {}
aItRemAnt 	:= {}
aAgNocAnt 	:= {}
aComplCont	:= {}
aRelIncons	:= {}
aFuncDem 	:= {}

return

/*/{Protheus.doc} AbreXML
Cria tags de abertura do layout 1200 e-social
@author Oswaldo Leite
@since 01/06/2017
@return NIL,
@param cCompete, characters, Competência
@param cTpFolha, characters, Tipo de folha: Folha ou 13º
@param lTrabSemVinc, logical, Indica se é trabalhador com vínculo ou não
@param lComplTSV, logical,
@param aEstb, array, Informações do estabelecimento
@param aCompTSV, array,
@param cTrabSemVinc, characters, Categorias sem vínculo
@param nQtdeFol, integer, Quantidade de folhas
@example
(examples)
@see (links_or_references)
/*/
Static Function AbreXML(cCompete, cTpFolha, lTrabSemVinc, lComplTSV, aEstb, cOpcTab, cTrabSemVinc,nQtdeFol)

	Local cNomTrab	:= ""
	Local cNomAux	:= ""
	Local cPerApur	:= ""
	Local nDiasInt	:= 0
	Local aProcRJJ	:= {}

	DEFAULT lComplTSV 	:= .F.
	DEFAULT aEstb		:= {}
	DEFAULT cOpcTab		:= "01"
	DEFAULT nQtdeFol	:= 1

	aDadosRAZ := {}
	lUnicaTag := .T.

	cXml := ''

	//Para localizarmos os dados da RAZ(que são listados no cabeçalho do XML aonde nao tenho SRD ainda) seria necessario re-fazer a mesma pesquisa duas vezes,
	//entao aproveitamos a unica pesquisa efetuada para verificar se há dados da Raz
	//mantendo o cabeçalho quebrado em variaveis ...e no final do programa concatenamos tudo. Desta forma evitramso duplicar a pesquisa que já era lenta
	cCabPart1 := ""
	cCabRAZ   := ""
	cCabPart2 := ""

	cPerApur := SubStr(cCompete, 3, 4) + If(cTpFolha == "1", "-" + Substr(cCompete, 1, 2), "" ) // No 13º enviar apenas o ano

	aAdd( aEvtRemun, { (cSRAAlias)->RA_CIC, SRA->RA_NOME } )//<evtRemun>
	aAdd( aIdeEven, { "1", Nil, cTpFolha, cPerApur, Nil, Nil, Nil, (cSRAAlias)->RA_CIC } )//<ideEvento> -> <indRetif>, <nrRecibo>, <indApuracao>, <perApur>, <tpAmb>, <procEmi>, <verProc>
	aAdd( aIdeTrabal, { (cSRAAlias)->RA_CIC, AllTrim(SRA->RA_PIS) } )//<ideTrabalhador> -> <cpfTrab>, <nisTrab>
	
	If lTemRJJ
		aProcRJJ := fBuscaRJJ( (cSRAAlias)->RA_CIC, SubStr(cCompete, 3, 4)+SubStr(cCompete, 1, 2) )
		If !Empty(aProcRJJ)
			aAdd( aProcJud, { aClone(aProcRJJ), (cSRAAlias)->RA_CIC } )//<procJudTrab> -> <cpfTrab>
		EndIf
	EndIf

	If !lTrabSemVinc
		If SRA->RA_CATEFD == '111'
			nDiasInt := fDiasInter(SRA->RA_FILIAL,SRA->RA_MAT,cCompete, cOpcTab)
			If nDiasInt > 0
				aAdd( aInfInter, { nDiasInt, (cSRAAlias)->RA_CIC } )//<infoInterm> -> <qtdDiasInterm>
			Endif
		Endif
	Else
		If lComplTSV
			cNomAux := Iif(!Empty(AllTrim(SRA->RA_NOMECMP)), SubStr(SRA->RA_NOMECMP, 1, 60), AllTrim(SRA->RA_NOME) )
			cNomTrab := FSubst(cNomAux)
			aAdd( aInfCompl, { cNomTrab, SRA->RA_NASC, (cSRAAlias)->RA_CIC } )//<infoComplem> -> <nmTrab>, <dtNascto>
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³CorpoXml       ºAutor ³Oswaldo Leite    ³ Data ³  01/06/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria tags das diversas filiais aonde achamos cpf do funcion.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CorpoXML(cOpcTab, cCompete, lGeraRes, aResCompl, aLogDiss, aEstb, lComplTSV, cTpFolha, lTem132, lCPFDepOk, aDepAgreg, cOptSimp, aTabInss, lRJ5Ok, aErrosRJ5, lRAZOk, lRelat, lComplCont, lExiste2300, lDissMV , aErros, aLogPeric)

	Local cVerIndSimples := ''
	Local cCCAnt        := ''
	Local nPosLot       := 0
	Local lAbriuTagLote := .F.
	Local cTpInscr      := ''
	Local cInscr        := ''
	Local cIdTbRub      := ''
	Local adadosRHS     := {}
	Local nW            := 0
	Local nC            := 0
	Local aLstDeps      := {}
	Local cOcorren		:= ""
	Local cBolsistas    := '901|902|903|904|905|'
	Local cContrib      := '701|711|712|721|722|723|731|734|738|741|751|761|771|781'
	Local cCatTSV		:= SuperGetMv( "MV_NTSV", .F., "701|711|712|741|" )
	Local cVersaoEnv   	:= ""
	Local cBusca		:= ""
	Local lCarrDep		:= .F.
	Local lGeraCod      := .F.
	Local nPercRub		:= 0
	Local dDatEfeito	:= CTOD("//")
	Local lAbriu21		:= .F.
	Local lFechou21		:= .F.
	Local lAbriu20		:= .F.
	Local lAbriu19		:= .F.
	Local cTpRotBkp		:= fGetTipoRot( (cSRDAlias)->RD_ROTEIR )
	Local cPerAnt		:= ""
	Local cRHHAlias		:= GetNextAlias()
	Local cRHHFilAnt	:= ""
	Local cDataCor		:= ""
	Local cDataRHH		:= ""
	Local cDscAc		:= ""
	Local cTpAco		:= ""
	Local cPerRef		:= ""
	Local aIdeAdc		:= {}
	Local lFirstAnt		:= .T.
	Local lGeraPer 		:= .F.
	Local lGerouAnt		:= .F.
	Local lFechPer		:= .F.
	Local lGeraEstLot	:= .F.
	Local lFechEstLot 	:= .F.
	Local lTemVerbas	:= .F.
	Local cMatricula	:= Iif( SRA->RA_CATEFD $ (cBolsistas + cContrib), "", SRA->RA_CODUNIC )//Nao envia matricula para essas categorias
	Local aVbDiss		:= {}
	Local cDissNumId	:= ""
	Local cPerDiss		:= ""
	Local cPerIni		:= ""
	Local cPerFim		:= ""
	Local lTemDiss		:= .F.
	Local nParDiss		:= 1
	Local cDtPgto		:= ""
	Local aConvocs		:= {}
	Local lVerDINSS		:= .T.
	Local lGerDINSS		:= .F.
	Local cVerbBus		:= ""
	Local aAreaSRV		:= {}
	Local aCompTSV		:= {}
	Local lGeraVbDis	:= .F.
	Local lPagPost		:= .F.
	Local cCodigoVb		:= ""
	Local nHorasVb		:= 0
	Local nValorVb		:= 0
	Local aRetifAfas	:= {}
	Local aAuxDoenca	:= {}
	Local cPdCod0021	:= aCodFol[21,1]
	Local cPdCod0022	:= aCodFol[22,1]
	Local cPdCod1655	:= If( Len(aCodFol) >= 1655, aCodFol[1655,1], "   " )
	Local aNomes		:= {}
	Local aTabInss2		:= {}
	Local cPerDoeAnt	:= ""
	Local cDmDev		:= ""
	Local cBkpDmDev		:= ""
	Local nPosDmDev		:= 0
	Local nContRes		:= 0
	Local nTotVezes		:= 0
	Local nFilRHH		:= 0
	Local cCodFol
	Local cCodFil
	Local cCodNat
	Local cCodINCCP
	Local cCodINCIRF
	Local cCodINCFGT
	Local cIncINS
	Local cIncIRF
	Local cIncFGT
	Local cTpCod
	Local cCodPerc
	Local aRegRaz		:= {}
	Local nPosItRem		:= 0
	Local nPosDetOper	:= 0
	Local nPosDetPla	:= 0
	Local aTransfFun 	:= {}
	Local nContTrf		:= 0
	Local lPrimIdT		:= .T.
	Local cIdeRubr		:= ""
	Local cChaveS1005	:= ""
	Local lMesAnt		:= .F.
	Local cNumId		:= ""
	Local cMatAnt		:= ""
	Local cIdsPerIns	:= ""

	DEFAULT cOpcTab		:= "0"
	DEFAULT lGeraRes	:= .F.
	DEFAULT aResCompl	:= {}
	DEFAULT aLogDiss	:= {}
	DEFAULT lComplTSV	:= .F.
	DEFAULT aEstb		:= {}
	DEFAULT cTpFolha	:= "1"
	DEFAULT lTem132		:= .T.
	DEFAULT lCPFDepOk	:= .T.
	DEFAULT aDepAgreg	:= {}
	DEFAULT cOptSimp	:= "2"
	DEFAULT aTabInss	:= {}
	DEFAULT lRJ5Ok		:= .T.
	DEFAULT aErrosRJ5	:= {}
	DEFAULT lDissMV		:= .F.
	DEFAULT aErros		:= {}
	Default aLogPeric	:= {}

	If FindFunction("fVersEsoc")
		fVersEsoc( "S1200", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersaoEnv )
	Else
		cVersaoEnv := '2.2'
	EndIf

	lPagPost := ( !lGeraRes .And. !Empty(SRA->RA_DEMISSA) .And. (SubStr(cCompete,3,4) + SubStr(cCompete,1,2)) > AnoMes(SRA->RA_DEMISSA) )

	If !lDtPgto
		cDtPgto := fVerDtPgto( (cSRDAlias)->RD_DATPGT, (cSRDAlias)->TAB, (cSRDAlias)->RECNO )
	Else
		cDtPgto := (cSRDAlias)->RD_DATPGT
	EndIf

	IF SRA->RA_CATEFD $ cCatTSV .And. ( lComplTSV .Or. (!lExiste2300 .And. lComplCont) )
		nPos := aScan(aEstb, {|x| AllTrim(x[1]) == AllTrim(SRA->RA_FILIAL)})
		IF nPos > 0 .And. Len(aEstb[nPos]) >= 6 .And. aEstb[nPos][6]
			aCompTSV := {fGM26Fun(SRA->RA_CODFUNC, SRA->RA_FILIAL)[2], '2' }
		ELSE
			aCompTSV := {fGM26Fun(SRA->RA_CODFUNC, SRA->RA_FILIAL)[2], NIL } //infoComplCont {"codCBO", "natAtividade" }
		ENDIF
	ENDIF

	//[ PODEM SER N REGISTROS ]
	If lAglut .And. (SRA->RA_OCORREN $ "05/06/07/08" .Or. nQtdeFol > 1)//MultV
		cDmDev := (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + SubStr( cDtPgto, 3 ) + SubStr( (cSRDAlias)->RD_PERIODO, 3 ) + (cSRDAlias)->RD_ROTEIR
		If Len(cDmDev) > 30
			cDmDev := (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + SubStr( cDtPgto, 7 ) + fGetTipoRot( (cSRDRot)->RD_ROTEIR )
		EndIf
	Else
		cDmDev := (cSRDAlias)->RD_FILIAL + cDtPgto + (cSRDAlias)->RD_PERIODO + (cSRDAlias)->RD_ROTEIR
		If (nPosDmDev := aScan(aCodDmDev, { |x| x[1] == cDmDev }) ) == 0
			aAdd(aCodDmDev, { cDmDev, 1 })
		Else
			aCodDmDev[nPosDmDev, 2] += 1
		EndIf
	EndIf

	If aScan(aDmDev, { |x| x[1]+x[2]+x[3] == cDmDev+SRA->RA_CATEFD+SRA->RA_CIC } ) == 0
		aAdd( aDmDev, { cDmDev, SRA->RA_CATEFD, SRA->RA_CIC, SRA->RA_MAT } )//<dmDev>
	EndIf

	If !lGeraRes
		nTotVezes := 1
	Else
		nTotVezes := Len(aResCompl)
	EndIf

	For nContRes := 1 To nTotVezes
		If !lGeraRes
			If !lPagPost
				If aScan(aInfPerApur, { |x| x[1]+x[2] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
					aAdd( aInfPerApur, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<infoPerApur>
				EndIf
			Else
				cPerRef	:= SubStr(cCompete,3,4) + "-" + SubStr(cCompete,1,2)
				cTpAco	:= "F"
				If aScan(aInfPerAnt, { |x| x[1]+x[2] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
					aAdd( aInfPerAnt, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<infoPerAnt>
				EndIf
				If aScan(aIdeADCAnt, { |x| x[2]+x[5]+x[6]+x[7]+x[8] == cTpAco+OemToAnsi(STR0035)+"N"+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
					aAdd( aIdeADCAnt, { Nil, cTpAco, Nil, Nil, OemToAnsi(STR0035), "N", SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<ideADC> //STR0035 = "Pagamento PLR / Outras verbas devidas"
				EndIf
				If aScan(aIdePer, { |x| x[1]+x[2]+x[3] == cPerRef+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco }) == 0
					aAdd( aIdePer, { cPerRef, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco } )//<idePeriodo>
				EndIf
			EndIf
		Else
			cCCAnt	:= ""
			cPerAnt	:= ""
			If aResCompl[nContRes, 1] == "1"
				If !lAbriu19
					If aScan(aInfPerAnt, { |x| x[1]+x[2] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
						aAdd( aInfPerAnt, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<infoPerAnt>
					EndIf
				EndIf
				cPerRef	:= aResCompl[nContRes, 2]
				cTpAco 	:= "F"
				If aScan(aIdeADCAnt, { |x| x[2]+x[5]+x[6]+x[7]+x[8] == cTpAco+OemToAnsi(STR0035)+"N"+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
					aAdd( aIdeADCAnt, { Nil, cTpAco, Nil, Nil, OemToAnsi(STR0035), "N", SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<ideADC> //STR0035 = "Pagamento PLR / Outras verbas devidas"
				EndIf
				If aScan(aIdePer, { |x| x[1]+x[2]+x[3] == cPerRef+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco }) == 0
					aAdd( aIdePer, { cPerRef, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco } )//<idePeriodo>
				EndIf
				lAbriu21 := .T.
				lAbriu20 := .T.
				lAbriu19 := .T.
				lTemDiss := .F.
			ElseIf aResCompl[nContRes, 1] == "2"
				cDscAc := fGetDscAc(.T., cTpRotBkp, cCompete, @dDatEfeito)
				cTpAco := fGetTpAc(.T., cTpRotBkp, cCompete, @cDataCor, @cDataRHH)
				If !Empty(cDscAc) .And. !Empty(cTpAco)
					cPerRef	:= aResCompl[nContRes, 2]
					If !lAbriu19
						If aScan(aInfPerAnt, { |x| x[1]+x[2] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
							aAdd( aInfPerAnt, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<infoPerAnt>
						EndIf
					EndIf
					If aScan(aIdeADCAnt, { |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == cDataCor+cTpAco+SubStr(cCompete,3,4) + "-" + SubStr(cCompete,1,2)+dToS(dDatEfeito)+cDscAc+"N"+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
						aAdd( aIdeADCAnt, { cDataCor, cTpAco, SubStr(cCompete,3,4) + "-" + SubStr(cCompete,1,2), dToS(dDatEfeito), cDscAc, "N", SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<ideADC>
					EndIf
					If aScan(aIdePer, { |x| x[1]+x[2]+x[3] == cPerRef+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco }) == 0
						aAdd( aIdePer, { cPerRef, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco } )//<idePeriodo>
					EndIf
					lAbriu21 := .T.
					lAbriu20 := .T.
					lAbriu19 := .T.
				Endif
				lTemDiss := .T.
			Endif
		Endif

		If lGeraRes
			If Select( cSRDAlias ) > 0
				(cSRDAlias)->( dbCloseArea() )
			EndIf
			fGerRes(cSRDAlias, aResCompl[nContRes, 3], (SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2)), @lRJ5Ok, @aErrosRJ5)
		EndIf

		SRV->(DbSetOrder(0))
		While (cSRDAlias)->(!Eof())
			//Para competencia anterior a Dezembro, despreza todas as verbas do roteiro 132 que não seja a do líquido (Id 0021)
			If !lGeraRes .And. ( SubStr(cCompete, 1, 2) != "12" .And. ( (cSRDAlias)->RD_ROTEIR == "132" .Or. fGetTipoRot( (cSRDAlias)->RD_ROTEIR ) == "6" ) ) .And. (cSRDAlias)->RD_PD != cPdCod0021
				(cSRDAlias)->( dbSkip() )
				Loop
			EndIf

			cCodigoVb := (cSRDAlias)->RD_PD
			nHorasVb  := (cSRDAlias)->RD_HORAS
			nValorVb  := (cSRDAlias)->RD_VALOR

			//Com o indice "RV_FILIAL+RV_CODCOM_", efetua pesquisa com o código do RD_PD no cadastro de verbas
			//para verificar se essa verba foi configurada onde a diferença do dissídio será gerada de outra verba.
			//Ex: processamento da verba 900, cujo cadastro da verba 001 na SRV possui o campo RV_CODCOM_ com 900.
			//	  Isso significa que a diferença de dissídio da verba 001 será gerada na verba 900.
			//	  A verba 001 será gerada normalmente, mas a verba 900 NÃO por se tratar de uma verba de dissídio e não será
			//    gerada no <remunPerApur> pois será gerado no <remunPerAnt>, onde os valores de dissídio são exibidos.
			If lVerRHH .And. cTpFolha == "1" .And. SRV->( dbSeek( xFilial("SRV", (cSRDAlias)->RD_FILIAL) + (cSRDAlias)->RD_PD ) )
				lTemDiss 	:= .T.
				lGeraVbDis	:= .F.
				If !lGeraRes
					If (cSRDAlias)->TAB == "SRC"
						SRC->( dbGoTo( (cSRDAlias)->RECNO ) )
						cDissNumId	:= SRC->RC_NUMID
					Else
						SRD->( dbGoTo( (cSRDAlias)->RECNO ) )
						cDissNumId	:= SRD->RD_NUMID
					EndIf
					If !Empty(cDissNumId)
						aAdd( aVbDiss, { (cSRDAlias)->RD_PD, cDissNumId } )
					EndIf
				EndIf

				//Quando for rescisão complementar por dissídio, considera verba de diferença de dissídio se o numid estiver em branco
				//que significa que a verba é referente a diferença de dissídio do cálculo da rescisão; verba com numid preenchido
				//são verbas originadas do cálculo do dissídio referente períodos anteriores e serão desprezadas nesse trecho
				If lGeraRes .And. aResCompl[nContRes, 1] == "2"
					nHorasVb	:= 0
					nValorVb	:= 0
					SRR->( dbSetOrder(5) )//RR_FILIAL+RR_MAT+DTOS(RR_DATAPAG)+RR_PD
					If SRR->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_DATPGT + (cSRDAlias)->RD_PD ) )
						While SRR->( !EoF() .And. SRR->RR_FILIAL + SRR->RR_MAT + dToS(SRR->RR_DATAPAG) + SRR->RR_PD == (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_DATPGT + (cSRDAlias)->RD_PD )
							If SRR->RR_TIPO3 == "R" .And. Empty(SRR->RR_NUMID)
								//Caso o Número de Id esteja em branco e a verba tenha origem G pesquisa na tabela SRK para validar se trata-se de dissídio.
								If SRR->RR_TIPO2 == "G"
									cNumId := fNumId(SRR->RR_FILIAL + SRR->RR_MAT + SRR->RR_PD)
									If !Empty(cNumId)
										aAdd( aVbDiss, { SRR->RR_PD, cNumId } )
									Else
										nHorasVb	+= SRR->RR_HORAS
										nValorVb	+= SRR->RR_VALOR
										lGeraVbDis	:= .T.
									EndIf
								Else
									nHorasVb	+= SRR->RR_HORAS
									nValorVb	+= SRR->RR_VALOR
									lGeraVbDis	:= .T.
								EndIf
							EndIf
							If !Empty(SRR->RR_NUMID)
								aAdd( aVbDiss, { SRR->RR_PD, SRR->RR_NUMID } )
							EndIf
							SRR->( dbSkip() )
						EndDo
					EndIf
				EndIf

				If !lGeraVbDis
					If lRelat
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0076) + (cSRDAlias)->RD_PD + OemToAnsi(STR0077) + SRV->RV_COD + OemToAnsi(STR0078) } )//"Verba "##" desprezada do grupo infoPerApur (Remuneração no período de apuração) pois está cadastrada no campo Verba P.Diss (RV_CODCOM) da verba "##". Dessa forma, a diferença de dissídio será gerada no grupo infoPerAnt (Remuneração em Períodos Anteriores)"
					EndIf
					(cSRDAlias)->( dbSkip() )
					Loop
				EndIf
			EndIf

			If cCCAnt <> (cSRDAlias)->RD_CC
				cTpInscr	:= ""
				cInscr		:= ""
				cCCAnt 		:= (cSRDAlias)->RD_CC
				aNomes		:= {}

				fEstabELot((cSRDAlias)->RD_FILIAL, (cSRDAlias)->RD_CC, @cTpInscr, @cInscr, @cBusca, Iif(lVerRJ5, (cSRDAlias)->RD_CCBKP, ""), cCompete, @cChaveS1005)

				//apesar de manual indicar Loop, para Protheus sempre 1 unico registro!!!
				If lGeraRes .Or. lPagPost
					If aScan(aEstLotAnt, { |x| x[1]+x[2]+x[3]+x[5]+x[6] == cTpInscr+cInscr+cBusca+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef }) == 0
						aAdd( aEstLotAnt, { cTpInscr, cInscr, cBusca, Nil, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef, cChaveS1005 } )//<ideEstabLot>
					EndIf
				Else
					If aScan(aEstLotApur, { |x| x[1]+x[2]+x[3]+x[5]+x[6] == cTpInscr+cInscr+cBusca+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
						aAdd( aEstLotApur, { cTpInscr, cInscr, cBusca, Nil, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD, cChaveS1005 } )//<ideEstabLot>
					EndIf
				EndIf

				dbselectarea('CTT')
				DbsetOrder(1)
				CTT->(DBSeek( xFilial("CTT",(cSRDAlias)->(RD_FILIAL)) + (cSRDAlias)->RD_CC )  )

				cVerIndSimples := ''
				If cOptSimp == "1"
					cVerIndSimples := aTabInss[31, 1]
				EndIf

				// [ PODEM SER N REGISTROS ]
				If lGeraRes .Or. lPagPost
					If aScan(aRemPerAnt, { |x| x[1]+x[2]+x[3]+x[4] == cMatricula+cVerIndSimples+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca }) == 0
						aAdd( aRemPerAnt, { cMatricula, cVerIndSimples, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca } )//<remunPerAnt>
					EndIf
				Else
					If aScan(aRemPerApur, { |x| x[1]+x[2]+x[3]+x[4] == cMatricula+cVerIndSimples+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca }) == 0
						aAdd( aRemPerApur, { cMatricula, cVerIndSimples, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca  } )//<remunPerApur>
					EndIf
				EndIf
				lAbriuTagLote := .T.
				lCarrDep := .F.
				If SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/")
					cOcorren := fGrauExp()
					If lGeraRes .Or. lPagPost
						If aScan( aAgNocAnt, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
							aAdd( aAgNocAnt, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
						EndIf
					Else
						If aScan( aInfAgNoc, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
							aAdd( aInfAgNoc, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
						EndIf
					EndIf
				EndIf
			endif

			//Para competencia anterior a Dezembro com a opção de geração de Ref. 13º com "Sim", troca a verba do líquido do roteiro 132 pela verba da 1ª parcela (Id 0022)
			If !lGeraRes .And. ( SubStr(cCompete, 1, 2) != "12" .And. ( (cSRDAlias)->RD_ROTEIR == "132" .Or. fGetTipoRot( (cSRDAlias)->RD_ROTEIR ) == "6" ) )
				cCodigoVb := cPdCod0022
			EndIf
			// Posiciona na verba em trabalho
			cCodFol 	:= ""
			cCodFil 	:= ""
			cCodNat 	:= ""
			cCodINCCP 	:= ""
			cCodINCIRF 	:= ""
			cCodINCFGT 	:= ""
			cIncINS		:= ""
			cIncIRF		:= ""
			cIncFGT		:= ""
			cCodPerc 	:= 0
			cTpCod 		:= ""
			cIdsPerIns	:= "0036/1281/1282/1290/1685/1684/1632/1440/1643/1291/1633/1441/1644/1316/1318/1317/1683/1680/1300/1319/0673/0672/1697/1696/1292/1634/1442/1645/1293/1646/1320/1322/1321/1323/1695/1692/1304/1306/1305/1307/1693/1694/1423/1339/0039"

			cCodFol 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_CODFOL' )
			cCodFil 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_FILIAL' )
			cCodNat 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_NATUREZ' )
			cCodINCCP 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_INCCP' )
			cCodINCIRF 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_INCIRF' )
			cCodINCFGT 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_INCFGTS' )
			cIncINS 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_INSS' )
			cIncIRF 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_IR' )
			cIncFGT 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_FGTS' )
			cCodPerc 	:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_PERC' )
			cTpCod 		:= RetValSrv( cCodigoVb, (cSRDAlias)->(RD_FILIAL), 'RV_TIPOCOD' )

			//Tratamento específico para Semanalistas
			If SRA->RA_TIPOPGT == "S"
				//Tratamento específico para as verbas de Base/Desconto IR Mês Anterior para considerar o valor gerado na primeira semana,
				//pois a verba era gerada em todas as semanas de pagamento, mesmo se não houvesse pagamento
				If cCodFol $ "0106/0107"
					SRD->( dbSetOrder(2) )//RD_FILIAL+RD_CC+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ
					If SRD->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_CC + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_DATARQ + (cSRDAlias)->RD_PD + "01" ) )
						nHorasVb  := SRD->RD_HORAS
						nValorVb  := SRD->RD_VALOR
					Else
						SRC->( dbSetOrder(1) )//RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ
						If SRC->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_PD + (cSRDAlias)->RD_CC + "01" ) )
							nHorasVb  := SRC->RC_HORAS
							nValorVb  := SRC->RC_VALOR
						EndIf
					EndIf
				//Tratamento específico para verba de Base IR Mês para considerar o valor gerado na última semana,
				//pois a verba é gerada com valor acumulado a cada semana
				ElseIf cCodFol == "0015"
					SRD->( dbSetOrder(2) )//RD_FILIAL+RD_CC+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ
					If SRD->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_CC + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_DATARQ + (cSRDAlias)->RD_PD + (cSRDAlias)->RD_SEMANA ) )
						While SRD->( !EoF() .And. SRD->RD_FILIAL + SRD->RD_CC + SRD->RD_MAT + SRD->RD_DATARQ + SRD->RD_PD + SRD->RD_SEMANA == (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_CC + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_DATARQ + (cSRDAlias)->RD_PD + (cSRDAlias)->RD_SEMANA)
							nHorasVb  := SRD->RD_HORAS
							nValorVb  := SRD->RD_VALOR
							SRD->( dbSkip() )
						EndDo
					EndIf
					SRC->( dbSetOrder(1) )//RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ
					If SRC->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_PD + (cSRDAlias)->RD_CC + (cSRDAlias)->RD_SEMANA ) )
						While SRC->( !EoF() .And. SRC->RC_FILIAL + SRC->RC_MAT + SRC->RC_PD + SRC->RC_CC == (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_PD + (cSRDAlias)->RD_CC + (cSRDAlias)->RD_SEMANA .And. SRC->RC_PERIODO == (SubStr(cCompete,3,4) + SubStr(cCompete,1,2)) )
							nHorasVb  := SRC->RC_HORAS
							nValorVb  := SRC->RC_VALOR
							SRC->( dbSkip() )
						EndDo
					EndIf
				EndIf
			EndIf

			If SRA->RA_OCORREN $ ' |01|05' .And. cCodFol $ cIdsPerIns .And. SRA->RA_MAT <> cMatAnt
				aAdd(aLogPeric, OemToAnsi(STR0208) + SRA->RA_MAT + '-' + Alltrim(SRA->RA_NOME) + OemToAnsi(STR0209) )//"Funcionário : "##" possui valores referentes a periculosidade mas não esta exposto a agentes nocivos conforme o campo Ocorrência (RA_OCORREN)."
				cMatAnt := SRA->RA_MAT
			EndIf

			If !Empty(xFilial("SRV",(cSRDAlias)->(RD_FILIAL)))
				lGeraCod := .T.
			EndIf
			If lGeraCod
				cIdTbRub := cCodFil
			Else
				If cVersEnvio >= "2.3"
					cIdTbRub := cEmpAnt
				Else
					cIdTbRub := ""
				EndIf
			EndIf

			If lMiddleware
				If lPrimIdT
					lPrimIdT  := .F.
					cIdeRubr := fGetIdRJF( cCodFil, cIdTbRub )
					If Empty(cIdeRubr)
						aAdd( aErros, OemToAnsi(STR0156) + cIdTbRub + OemToAnsi(STR0157) )//"Atenção"##"Não será possível efetuar a integração. O identificador de tabela de rubrica do código: "##" não está cadastrado."
						Return .F.
					EndIf
				EndIf
				cIdTbRub := cIdeRubr
			EndIf

			//------------------------
			//| Entra no fluxo caso:
			//| Seja versão 2.2, Trabalhador com Vinculo ou
			//| Trabalhador sem Vinculo seja Bolsitas ou Contribuinte Individual com Inc CP iguais aos valores
			//-------------------------------------------------------------------------------------------------
			If ( cVersaoEnv == '2.2' ) .OR.;
				( cVersaoEnv == '2.3' .AND. !((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (cCodNat $ '1409|4050|4051|1009'))) .OR.;
				( cVersaoEnv >= '2.4' .AND. !((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (cCodINCCP  $ '25|26|51')))

				if cCodNat <> "9213" .and. (VAL(cCodINCCP ) <> 23 .AND. VAL(cCodINCCP ) <> 24 .AND. VAL(cCodINCCP ) <> 61) .AND.;
				(( cVersaoEnv < "2.6.00" .And. !(SubStr(cCodINCIRF, 1, 2) $ '31|32|33|34|35|51|52|53|54|55|81|82|83') ) .OR. ;
				( cVersaoEnv >= "2.6.00" .And. !(fRetTpIRF( cCodINCIRF ) $ "D|I|J") )) .AND. cCodFol != "0126"
					SRR->( dbSetOrder(5) )//RR_FILIAL+RR_MAT+DTOS(RR_DATAPAG)+RR_PD
					If cCodINCIRF != "46" .Or. cCodINCIRF == "46" .And. !SRR->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + (cSRDAlias)->RD_DATPGT + cCodigoVb ) )
						//[ PODEM SER N REGISTROS ]  itensRemun
						nPercRub := (cCodPerc - 100)
						If lDtPgto .And. cCodFol == "0044"
							cBkpDmDev 	:= cDmDev
							cDtPgto 	:= fVerDtPgto( (cSRDAlias)->RD_DATPGT, (cSRDAlias)->TAB, (cSRDAlias)->RECNO )
							If lAglut .And. (SRA->RA_OCORREN $ "05/06/07/08" .Or. nQtdeFol > 1)//MultV
								cDmDev := (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + SubStr( cDtPgto, 3 ) + SubStr( (cSRDAlias)->RD_PERIODO, 3 ) + (cSRDAlias)->RD_ROTEIR
								If Len(cDmDev) > 30
									cDmDev := (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT + SubStr( cDtPgto, 7 ) + fGetTipoRot( (cSRDRot)->RD_ROTEIR )
								EndIf
							Else
								cDmDev := (cSRDAlias)->RD_FILIAL + cDtPgto + (cSRDAlias)->RD_PERIODO + (cSRDAlias)->RD_ROTEIR
							EndIf
						EndIf
						If lGeraRes .Or. lPagPost
							If (nPosItRem := aScan(aItRemAnt, { |x| x[1]+x[2]+x[7]+x[8] == cCodigoVb+cIdTbRub+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula })) == 0
								aAdd( aItRemAnt, { cCodigoVb, cIdTbRub, Str(nHorasVb), Iif((cCodPerc - 100) < 0, 0, Transform(nPercRub,"@E 999.99")), Nil ,Str(nValorVb), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula, cCodNat, cCodINCCP, cCodINCIRF, cCodINCFGT, cIncINS, cIncIRF, cIncFGT, cTpCod, (cCodFil+cCodigoVb) } )//<itensRemun>
							Else
								aItRemAnt[nPosItRem, 3] := Str( Val(aItRemAnt[nPosItRem, 3]) + nHorasVb )
								aItRemAnt[nPosItRem, 6] := Str( Val(aItRemAnt[nPosItRem, 6]) + nValorVb )
							EndIf
						Else
							If (nPosItRem := aScan(aItRemApur, { |x| x[1]+x[2]+x[7]+x[8] == cCodigoVb+cIdTbRub+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula })) == 0
								aAdd( aItRemApur, { cCodigoVb, cIdTbRub, Str(nHorasVb), Iif((cCodPerc - 100) < 0, 0, Transform(nPercRub,"@E 999.99")), Nil ,Str(nValorVb), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula, cCodNat, cCodINCCP, cCodINCIRF, cCodINCFGT, cIncINS, cIncIRF, cIncFGT, cTpCod, (cCodFil+cCodigoVb) } )//<itensRemun>
							Else
								aItRemApur[nPosItRem, 3] := Str( Val(aItRemApur[nPosItRem, 3]) + nHorasVb )
								aItRemApur[nPosItRem, 6] := Str( Val(aItRemApur[nPosItRem, 6]) + nValorVb )
							EndIf
						EndIf
						If lDtPgto .And. cCodFol == "0044"
							cDmDev := cBkpDmDev
						EndIf
					EndIf
				ElseIf lRelat .And. ( cCodNat == "9213" .Or. Val(cCodINCCP ) == 23 .Or. Val(cCodINCCP ) == 24 .Or. Val(cCodINCCP ) == 61 )
					aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, STR0076 + cCodigoVb + OemToAnsi(STR0080) } )//"Verba "##" desprezada devido incidência CP ser 23, 24 ou 61 ou devido natureza ser 9213"
				ElseIf lRelat .And. SubStr(cCodINCIRF, 1, 2) $ '31|32|33|34|35|51|52|53|54|55|81|82|83'
					aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, STR0076 + cCodigoVb + OemToAnsi(STR0081) } )//"Verba "##" desprezada do evento S-1200 devido incidência eSocial para IRRF (campo cd. Inc.IRRF) ser 31, 32, 33, 34, 35, 51, 52, 53, 54, 55, 81, 82 ou 83. Dessa forma, a rubrica somente será gerada no evento S-1210"
				EndIf
			ElseIf lRelat .And. cVersaoEnv >= '2.4' .AND. ((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (cCodINCCP  $ '25|26|51'))
				aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, STR0076 + cCodigoVb + OemToAnsi(STR0082) } )//"Verba "##" desprezada devido código de incidência CP ser 25, 26 ou 51"
			EndIf

			//Para competencia de Dezembro com a opção de geração de Ref. 13º com "Sim" e funcionário com pagamento integral da 2ª parcela anterior a Dezembro, duplica a geração da rubrica do liquido do roteiro 132 (Id 0021) para a rubrica do Id 1655
			If ( SubStr(cCompete, 1, 2) == "12" .And. cTpFolha == "2" .And. !lTem132 .And. ( (cSRDAlias)->RD_ROTEIR == "132" .Or. fGetTipoRot( (cSRDAlias)->RD_ROTEIR ) == "6" ) ) .And. (cSRDAlias)->RD_PD == cPdCod0021
				If !Empty(cPdCod1655)
					nPercRub := (cCodPerc - 100)
					If lGeraRes .Or. lPagPost
						If (nPosItRem := aScan(aItRemAnt, { |x| x[1]+x[2]+x[7]+x[8] == cPdCod1655+cIdTbRub+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula })) == 0
							aAdd( aItRemAnt, { cPdCod1655, cIdTbRub, Str(nHorasVb), Iif((cCodPerc - 100) < 0, 0, Transform(nPercRub,"@E 999.99")), Nil ,Str(nValorVb), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula, cCodNat, cCodINCCP, cCodINCIRF, cCodINCFGT, cIncINS, cIncIRF, cIncFGT, cTpCod, (cCodFil+cPdCod1655) } )//<itensRemun>
						Else
							aItRemAnt[nPosItRem, 3] := Str( Val(aItRemAnt[nPosItRem, 3]) + nHorasVb )
							aItRemAnt[nPosItRem, 6] := Str( Val(aItRemAnt[nPosItRem, 6]) + nValorVb )
						EndIf
					Else
						If (nPosItRem := aScan(aItRemApur, { |x| x[1]+x[2]+x[7]+x[8] == cPdCod1655+cIdTbRub+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula })) == 0
							aAdd( aItRemApur, { cPdCod1655, cIdTbRub, Str(nHorasVb), Iif((cCodPerc - 100) < 0, 0, Transform(nPercRub,"@E 999.99")), Nil ,Str(nValorVb), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula, cCodNat, cCodINCCP, cCodINCIRF, cCodINCFGT, cIncINS, cIncIRF, cIncFGT, cTpCod, (cCodFil+cPdCod1655) } )//<itensRemun>
						Else
							aItRemApur[nPosItRem, 3] := Str( Val(aItRemApur[nPosItRem, 3]) + nHorasVb )
							aItRemApur[nPosItRem, 6] := Str( Val(aItRemApur[nPosItRem, 6]) + nValorVb )
						EndIf
					EndIf
				Else
					aAdd( aLogDiss, OemToAnsi(STR0046) + OemToAnsi(STR0052) )//"[FALHA] "##"Necessário possuir verba para o Id de cálculo 1655 - 13º integral pago antes de Dezembro"
					aAdd( aLogDiss, OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=435110991" )//"Para mais informações, consulte a documentação disponível em: "
					If lRelat
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0052) + OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=435110991" } )//"Necessário possuir verba para o Id de cálculo 1655 - 13º integral pago antes de Dezembro"##"Para mais informações, consulte a documentação disponível em: "
					EndIf
				EndIf
			EndIf

			If (cVersaoEnv >= "2.6.00" .Or. cCodNat == "9219" .Or. lRelat) .And. !lCarrDep

				//-----------------
				//| Plano de Saude
				//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude ou a versão do eSocial for maior ou igual que a 2.6
				//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
				//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
				//---------------------------------------------------------------------------
				adadosRHS := fGetAssMed( (cSRDAlias)->RD_FILIAL, (cSRDAlias)->RD_MAT ,cVersaoEnv,(cSRDAlias)->RD_PERIODO, cOpcTab, @lCPFDepOk, @aNomes)
				If !lCPFDepOk
					aAdd(aDepAgreg, OemToAnsi(STR0067) + OemToAnsi(STR0021) + (cSRAAlias)->RA_CIC  + " - " + Alltrim((cSRAAlias)->RA_NOME) )//"[Atenção] Registro S-1200 do Funcionário: "##"

					aAdd(aDepAgreg, OemToAnsi(STR0055))//"O(s) dependente(s)/agregado(s) de plano de saúde abaixo não tem CPF cadastrado:"
					If lRelat
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0055) } )//"O(s) dependente(s)/agregado(s) de plano de saúde abaixo não tem CPF cadastrado:"
					EndIf
					For nC := 1 To Len(aNomes)
						aAdd(aDepAgreg, aNomes[nC])
						If lRelat
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, aNomes[nC] } )
						EndIf
					Next nC
					aAdd(aDepAgreg, OemToAnsi(STR0056))//"Verifique as tabelas SRB - Dependentes e RHM - Agregados"
					If lRelat
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0056) } )//"Verifique as tabelas SRB - Dependentes e RHM - Agregados"
					EndIf
				EndIf
				lCarrDep := .T.
			EndIf

			//------------------------------
			//| Verba de Multiplos Vinculos
			//| Se a verba corrente, tiver seu ID de Calculo igual a 0288 ou 0289
			//| realizará a procura dos multiplos vínculos do funcionário
			//------------------------------------------------------------

			//acha a partir de um unico registro da SRD mesmo
			//teoricamente a ARZ estará em uma unica combinacao cic\matricula\filial ...assim que houver em uma pegams os daods pois nao havera em outra cic\matricula\filial
			If AllTrim( cCodFol ) $ "0288|0289|0290|0291"  .And. Len(aDadosRAZ) == 0
				DBSelectArea("RAZ")
				RAZ->(DbSetOrder(1))
				If  ( RAZ->( dbSeek( (cSRDAlias)->RD_FILIAL + (cSRDAlias)->RD_MAT ) ) )
					aDadosRAZ := GetMulVin((cSRDAlias)->RD_FILIAL , (cSRDAlias)->RD_MAT, SubStr(cCompete,3,4) + SubStr(cCompete,1,2), If( AllTrim( cCodFol ) $ "0288|0289", "1", "2" ) )

					If Len(aDadosRAZ) > 0  .And. lUnicaTag
						lUnicaTag := .F.

						aAdd( aInfMV, { aDadosRAZ[1,5], SRA->RA_CIC } )//<infoMV>

						For nC := 1 to Len(aDadosRAZ)

							IF aScan(aRegRaz, {|x| x ==  aDadosRAZ[nC,10] + aDadosRAZ[nC,12]}) == 0
								aAdd(aRegRaz, aDadosRAZ[nC,10] + aDadosRAZ[nC,12])
							ELSE
								lRAZOk := .F.
							ENDIF
							//loop de ate 10 registros
							aAdd( aRemOutEmp, { aDadosRAZ[nC,9], aDadosRAZ[nC,10], IIF(!EMPTY(aDadosRAZ[nC,12]), aDadosRAZ[nC,12], SRA->RA_CATEFD), AllTrim( Transform(aDadosRAZ[nC,11], "@E 999999999.99") ), SRA->RA_CIC } )//<remunOutrEmpr>
						Next

					EndIf

				EndIf
			EndIf

			(cSRDAlias)->(DbSkip())

			If (cSRDAlias)->(!Eof())  .And. cCCAnt <> (cSRDAlias)->RD_CC
				If Len(aDadosRHS) > 0 .And. !lGeraRes
					//[ PODEM SER N REGISTROS ]
					If aScan( aInfSauCole, { |x| x[1]+x[2] == cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
						aAdd( aInfSauCole, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoSaudeColet>
					EndIf

					For nW := 1 To Len(aDadosRHS)		//regra do GPEM026C

						//[ PODEM SER N REGISTROS ]
						If (nPosDetOper := aScan( aDetOper, { |x| x[1]+x[2]+x[4]+x[5] == aDadosRHS[nW,6]+aDadosRHS[nW,7]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )) == 0
							aAdd( aDetOper, { aDadosRHS[nW,6], aDadosRHS[nW,7], Iif(!lMiddleware, AllTrim( Transform(aDadosRHS[nW,8],"@E 999999999.99") ), Str(aDadosRHS[nW,8])), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula, aDadosRHS[nW,3] } )//<detOper>
						Else
							If !lMiddleware
								aDetOper[nPosDetOper, 3] := AllTrim( Transform(Val(aDetOper[nPosDetOper, 3]) + aDadosRHS[nW,8],"@E 999999999.99") )
							Else
								aDetOper[nPosDetOper, 3] := Str( Val(aDetOper[nPosDetOper, 3]) + aDadosRHS[nW,8] )
							EndIf
						EndIf

						If Len(aDadosRHS[nW,9]) > 0

							aLstDeps := aDadosRHS[nW,9]

							For nc := 1 to Len(aLstDeps)
								If cVersaoEnv >= '2.4'
									If (nPosDetPla := aScan( aDetPlano, { |x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == aLstDeps[nc][5]+aLstDeps[nc][1]+aLstDeps[nc][2]+aLstDeps[nc][3]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6] } )) == 0
										aAdd( aDetPlano, { aLstDeps[nc][5], aLstDeps[nc][1], aLstDeps[nc][2], aLstDeps[nc][3], Iif(!lMiddleware, AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ), Str(aLstDeps[nc][4])), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6], aLstDeps[nc][6] } )//<detPlano>
									Else
										If !lMiddleware
											aDetPlano[nPosDetPla, 5] := AllTrim( Transform(Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4],"@E 999999999.99") )
										Else
											aDetPlano[nPosDetPla, 5] := Str( Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4] )
										EndIf
									EndIf
								Else
									If (nPosDetPla := aScan( aDetPlano, { |x| x[2]+x[3]+x[4]+x[6]+x[7] == aLstDeps[nc][1]+aLstDeps[nc][2]+aLstDeps[nc][3]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6] } )) == 0
										aAdd( aDetPlano, { Nil, aLstDeps[nc][1], aLstDeps[nc][2], aLstDeps[nc][3], Iif(!lMiddleware, AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ), Str(aLstDeps[nc][4])), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6], aLstDeps[nc][6] } )//<detPlano>
									Else
										If !lMiddleware
											aDetPlano[nPosDetPla, 5] := AllTrim( Transform(Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4],"@E 999999999.99") )
										Else
											aDetPlano[nPosDetPla, 5] := Str( Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4] )
										EndIf
									EndIf
								EndIf
							Next
						EndIf

					Next

					adadosRHS := {}
				EndIf

				If SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/")
					cOcorren := fGrauExp()
					If lGeraRes .Or. lPagPost
						If aScan( aAgNocAnt, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
							aAdd( aAgNocAnt, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
						EndIf
					Else
						If aScan( aInfAgNoc, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
							aAdd( aInfAgNoc, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
						EndIf
					EndIf
				EndIf

				If SRA->RA_CATEFD == '111'
					aConvocs := fBuscaConv(SRA->RA_FILIAL,SRA->RA_MAT, cCompete, cCCAnt, cOpcTab)
					If !Empty(aConvocs)
						If aScan( aInfTrabInt, { |x| x[2]+x[3] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
							aAdd( aInfTrabInt, { aConvocs, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoTrabInterm>
						EndIf
					EndIf
				Endif

				lAbriuTagLote := .F.
			Endif

		EndDo

		If lAbriuTagLote
			If Len(aDadosRHS) > 0
				//[ PODEM SER N REGISTROS ]
				If aScan( aInfSauCole, { |x| x[1]+x[2] == cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
					aAdd( aInfSauCole, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoSaudeColet>
				EndIf

				For nW := 1 To Len(aDadosRHS)		//regra do GPEM026C

					//[ PODEM SER N REGISTROS ]
					If (nPosDetOper := aScan( aDetOper, { |x| x[1]+x[2]+x[4]+x[5] == aDadosRHS[nW,6]+aDadosRHS[nW,7]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )) == 0
						aAdd( aDetOper, { aDadosRHS[nW,6],aDadosRHS[nW,7], Iif(!lMiddleware, AllTrim( Transform(aDadosRHS[nW,8],"@E 999999999.99") ), Str(aDadosRHS[nW,8])), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula, aDadosRHS[nW,3] } )//<detOper>
					Else
						If !lMiddleware
							aDetOper[nPosDetOper, 3] := AllTrim( Transform(Val(aDetOper[nPosDetOper, 3]) + aDadosRHS[nW,8],"@E 999999999.99") )
						Else
							aDetOper[nPosDetOper, 3] := Str( Val(aDetOper[nPosDetOper, 3]) + aDadosRHS[nW,8] )
						EndIf
					EndIf

					If Len(aDadosRHS[nW,9]) > 0

						aLstDeps := aDadosRHS[nW,9]

						For nc := 1 to Len(aLstDeps)
							If cVersaoEnv >= '2.4'
								If (nPosDetPla := aScan( aDetPlano, { |x| x[1]+x[2]+x[3]+x[4]+x[6]+x[7] == aLstDeps[nc][5]+aLstDeps[nc][1]+aLstDeps[nc][2]+aLstDeps[nc][3]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6] } )) == 0
									aAdd( aDetPlano, { aLstDeps[nc][5],aLstDeps[nc][1],aLstDeps[nc][2],aLstDeps[nc][3], Iif(!lMiddleware, AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ), Str(aLstDeps[nc][4])), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6], aLstDeps[nc][6] } )//<detPlano>
								Else
									If !lMiddleware
										aDetPlano[nPosDetPla, 5] := AllTrim( Transform(Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4],"@E 999999999.99") )
									Else
										aDetPlano[nPosDetPla, 5] := Str( Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4] )
									EndIf
								EndIf
							Else
								If (nPosDetPla := aScan( aDetPlano, { |x| x[2]+x[3]+x[4]+x[6]+x[7] == aLstDeps[nc][1]+aLstDeps[nc][2]+aLstDeps[nc][3]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6] } )) == 0
									aAdd( aDetPlano, { Nil, aLstDeps[nc][1], aLstDeps[nc][2], aLstDeps[nc][3], Iif(!lMiddleware, AllTrim( Transform(aLstDeps[nc][4],"@E 999999999.99") ), Str(aLstDeps[nc][4])), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula+aDadosRHS[nW,6], aLstDeps[nc][6] } )//<detPlano>
								Else
									If !lMiddleware
										aDetPlano[nPosDetPla, 5] := AllTrim( Transform(Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4],"@E 999999999.99") )
									Else
										aDetPlano[nPosDetPla, 5] := Str( Val(aDetPlano[nPosDetPla, 5]) + aLstDeps[nc][4] )
									EndIf
								EndIf
							EndIf
						Next
					EndIf

				Next

				adadosRHS := {}
			EndIf

			If SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/")
				cOcorren := fGrauExp()
				If lGeraRes .And. lAbriu21
					If aScan( aAgNocAnt, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
						aAdd( aAgNocAnt, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
					EndIf
				Else
					If aScan( aInfAgNoc, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
						aAdd( aInfAgNoc, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
					EndIf
				EndIf
			EndIf

			If SRA->RA_CATEFD == '111'
				aConvocs := fBuscaConv(SRA->RA_FILIAL,SRA->RA_MAT, cCompete, cCCAnt, cOpcTab)
				If !Empty(aConvocs)
					If aScan( aInfTrabInt, { |x| x[2]+x[3] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } ) == 0
						aAdd( aInfTrabInt, { aConvocs, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpInscr+cInscr+cBusca+cMatricula } )//<infoTrabInterm>
					EndIf
				EndIf
			Endif

			lAbriuTagLote := .F.
		EndIf

		If lGeraRes .And. lAbriu21
			lFechou21 := .T.
		Endif

		//Realiza busca por conversão de afastamento do tipo licensa saúde para acidente de trabalho, quando existe, envia valores retroativos referente aos valores pagos a título de licensa saúde (ID 1420) / OBS: Processado apenas no roteiro de folha
		If !lGeraRes .And. lR8DatAlt .And. cTpRotBkp == "1"
			aRetifAfas := fRetifAfas(SRA->RA_FILIAL, SRA->RA_MAT, cCompete)
			If !Empty(aRetifAfas)
				aAuxDoenca := fBusAuxDoe( SRA->RA_FILIAL, SRA->RA_MAT, aRetifAfas[1], aRetifAfas[2], cCompete )
				If !Empty(aAuxDoenca)
					cTpAco := "E"
					If aScan(aInfPerAnt, { |x| x[1]+x[2] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
						aAdd( aInfPerAnt, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<infoPerAnt>
					EndIf
					If aScan(aIdeADCAnt, { |x| x[1]+x[2]+x[4]+x[5]+x[6]+x[7]+x[8] == aRetifAfas[3]+cTpAco+aRetifAfas[4]+aRetifAfas[5]+"N"+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
						aAdd( aIdeADCAnt, { aRetifAfas[3], cTpAco, Nil, aRetifAfas[4], aRetifAfas[5], "N", SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<ideADC>
					EndIf
					fEstabELot(SRA->RA_FILIAL, aAuxDoenca[1][3], @cTpInscr, @cInscr, @cBusca, Iif(lVerRJ5, aAuxDoenca[1][5], ""), cCompete, @cChaveS1005)
					For nC := 1 to Len(aAuxDoenca)
						cPerRef	:= SUBSTR(aAuxDoenca[nC][4],1,4) + "-" + SUBSTR(aAuxDoenca[nC][4],5,2)
						If aScan(aIdePer, { |x| x[1]+x[2]+x[3] == cPerRef+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco }) == 0
							aAdd( aIdePer, { cPerRef, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco } )//<idePeriodo>
						EndIf
						If aScan(aEstLotAnt, { |x| x[1]+x[2]+x[3]+x[5]+x[6] == cTpInscr+cInscr+cBusca+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef }) == 0
							aAdd( aEstLotAnt, { cTpInscr, cInscr, cBusca, Nil, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef, cChaveS1005 } )//<ideEstabLot>
						EndIf

						If cOptSimp == "1"
							If cPerDoeAnt != aAuxDoenca[nC][4] .And. fInssEmp( SRA->RA_FILIAL, @aTabInss2, Nil, aAuxDoenca[nC][4] )
								cPerDoeAnt 	   := aAuxDoenca[nC][4]
								cVerIndSimples := aTabInss2[31, 1]
							EndIf
						EndIf

						If aScan(aRemPerAnt, { |x| x[1]+x[2]+x[3]+x[4] == cMatricula+cVerIndSimples+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca }) == 0
							aAdd( aRemPerAnt, { cMatricula, cVerIndSimples, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca } )//<remunPerAnt>
						EndIf
						If (nPosItRem := aScan(aItRemAnt, { |x| x[1]+x[2]+x[7]+x[8] == RetValSrv( '1432', SRA->RA_FILIAL, 'RV_COD', 2 )+cIdTbRub+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula })) == 0
							aAdd( aItRemAnt, { RetValSrv( '1432', SRA->RA_FILIAL, 'RV_COD', 2 ), cIdTbRub, aAuxDoenca[nC][2], Nil, Nil, Str( aAuxDoenca[nC][1] ), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula, cCodNat, cCodINCCP, cCodINCIRF, cCodINCFGT, cIncINS, cIncIRF, cIncFGT, cTpCod, (xFilial("SRV", SRA->RA_FILIAL)+RetValSrv( '1432', SRA->RA_FILIAL, 'RV_COD', 2 )) } )//<itensRemun>
						Else
							aItRemAnt[nPosItRem, 3] := Str( Val(aItRemAnt[nPosItRem, 3] + aAuxDoenca[nC][2] ) )
							aItRemAnt[nPosItRem, 6] := Str( Val(aItRemAnt[nPosItRem, 6]) + aAuxDoenca[nC][1] )
						EndIf
					Next
				Endif
			Endif
		Endif

		//Informacoes complementares exclusiva para as categorias TSV desobrigadas do vinculo inicial
		If SRA->RA_CATEFD $ cCatTSV .And. ( Len(aCompTSV) > 0 .Or. (!lExiste2300 .And. lComplCont) )
			If aScan( aComplCont, { |x| x[4]+x[5] == SRA->RA_CIC+cdmDev+SRA->RA_CATEFD } ) == 0
				aAdd( aComplCont, { aCompTSV[1], aCompTSV[2], Nil, SRA->RA_CIC, cdmDev+SRA->RA_CATEFD } )//<infoComplCont>
			EndIf
		Endif

		If !lGeraRes .Or. (lGeraRes .And. aResCompl[nContRes, 1] == "2")
			RHH->( dbSetOrder(1) )//RHH_FILIAL+RHH_MAT+RHH_MESANO+RHH_DATA+RHH_VB+RHH_CC+RHH_ITEM+RHH_CLVL+RHH_SEMANA+RHH_SEQ+RHH_ROTEIR
			If lVerRHH .And. ((!lGeraRes .And. cTpRotBkp == "1" .And. lTemDiss) .Or. (lGeraRes .And. lTemDiss))
				If Len(aVbDiss) > 0
					For nC := 1 To Len(aVbDiss)
						SRK->( dbSetOrder(1) )
						If SRK->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT ) )
							While SRK->( !EoF() .And. SRK->RK_FILIAL+SRK->RK_MAT == SRA->RA_FILIAL+SRA->RA_MAT  )
								If ( (Empty(SRK->RK_NUMID) .And. SRK->RK_MESDISS == SubStr(aVbDiss[nC, 2], 5, 2 ) + SubStr(aVbDiss[nC, 2], 1, 4 )) .Or. (!Empty(SRK->RK_NUMID) .And. AllTrim(SRK->RK_NUMID) == AllTrim(aVbDiss[nC, 2])) )
									cPerDiss := SRK->RK_PERINI
									nParDiss := SRK->RK_PARCELA
									Exit
								EndIf
								SRK->( dbSkip() )
							EndDo
						EndIf
						If !Empty(cPerDiss)
							Exit
						EndIf
					Next nC
				Else
					cPerDiss := substr(cCompete,3,4)+substr(cCompete,1,2)
				EndIf

				If !Empty(cPerDiss) .And. fPesqRHH( SRA->RA_FILIAL, SRA->RA_MAT, @cPerDiss, @cPerIni, @cPerFim, @lMesAnt)
					If Empty(cDscAc)
						cDscAc 		:= fGetDscAc(,,,@dDatEfeito)
						cTpAco 		:= fGetTpAc()
					EndIf
					cCCAnt 		:= ""
					If !Empty(cDscAc) .And. !Empty(cTpAco)
						aAdd( aIdeAdc, { dToS(RHH->RHH_DTACOR), cTpAco, SubStr(cCompete,3,4) + "-" + SubStr(cCompete,1,2), dToS(dDatEfeito), cDscAc, "N" } )
						fTransfAll( @aTransfFun,,,.T.)
						If Empty(aTransfFun) .Or. aScan(aTransfFun, { |x| x[12] >= cPerIni .And. x[12] <= cPerFim .And. (x[1] != x[4] .Or. x[8] != x[10]) }) == 0//Periodo, Empresa, Filial
							If __oSt09 == Nil
								__oSt09 := FWPreparedStatement():New()
								cQrySt := "SELECT RHH.RHH_FILIAL,RHH.RHH_MAT,RHH.RHH_MESANO,RHH.RHH_DATA,RHH.RHH_VB,RHH.RHH_CC,SUM(RHH.RHH_VALOR) AS RHH_VALOR "
								cQrySt += "FROM " + RetSqlName('RHH') + " RHH "
								cQrySt += "WHERE RHH.RHH_FILIAL = ? AND "
								cQrySt += 		"RHH.RHH_MAT = ? AND "
								cQrySt += 		"RHH.RHH_MESANO = ? AND "
								cQrySt += 		"RHH.RHH_COMPL_ = 'S' AND "
								cQrySt += 		"RHH.D_E_L_E_T_ = ' ' "
								cQrySt += "GROUP BY RHH_FILIAL, RHH_MAT, RHH_MESANO, RHH_DATA, RHH_VB, RHH_CC "
								cQrySt += "ORDER BY 1, 2, 3, 4, 6, 5"
								cQrySt := ChangeQuery(cQrySt)
								__oSt09:SetQuery(cQrySt)
							EndIf
							__oSt09:SetString(1, SRA->RA_FILIAL)
							__oSt09:SetString(2, SRA->RA_MAT)
							__oSt09:SetString(3, cPerDiss)
							cQrySt := __oSt09:getFixQuery()
						Else
							cQrySt := "SELECT RHH.RHH_FILIAL,RHH.RHH_MAT,RHH.RHH_MESANO,RHH.RHH_DATA,RHH.RHH_VB,RHH.RHH_CC,SUM(RHH.RHH_VALOR) AS RHH_VALOR "
							cQrySt += "FROM " + RetSqlName('RHH') + " RHH "
							cQrySt += "WHERE ("
							cQrySt += 			"(RHH.RHH_FILIAL = '" + SRA->RA_FILIAL + "' AND "
							cQrySt += 			"RHH.RHH_MAT = '" + SRA->RA_MAT + "') OR "
							For nContTrf := 1 To Len(aTransfFun)
								cQrySt += 		"(RHH.RHH_FILIAL = '" + aTransfFun[nContTrf, 8] + "' AND "
								cQrySt += 		"RHH.RHH_MAT = '" + aTransfFun[nContTrf, 9] + "')"
								If nContTrf < Len(aTransfFun)
									cQrySt += 	" OR "
								EndIf
							Next nContTrf
							cQrySt += 		") AND RHH.RHH_MESANO = '" + cPerDiss + "' AND "
							cQrySt += 		"RHH.RHH_COMPL_ = 'S' AND "
							cQrySt += 		"RHH.D_E_L_E_T_ = ' ' "
							cQrySt += "GROUP BY RHH_FILIAL, RHH_MAT, RHH_MESANO, RHH_DATA, RHH_VB, RHH_CC "
							cQrySt += "ORDER BY 1, 2, 3, 4, 6, 5"
							cQrySt := ChangeQuery(cQrySt)
						EndIf
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cRHHAlias,.T.,.T.)

						If lVerRJ5
							fVerRJ5B(cRHHAlias, cSRDTabRH, (SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2)), @lRJ5Ok, @aErrosRJ5)
						EndIf

						If !lGeraRat
							fGerRatB(cRHHAlias, cSRDTabRH, (SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2)))
						EndIf

						While (cRHHAlias)->(!Eof())
							If cPerAnt <> (cRHHAlias)->RHH_DATA
								cPerAnt 	:= (cRHHAlias)->RHH_DATA
								cCCAnt		:= ""
								If lFechPer
									lFechPer 	:= .F.
								EndIf
								lGeraPer 	:= .T.
								lTemVerbas	:= .F.
								lVerDINSS	:= .T.
								lGerDINSS	:= .F.
							EndIf
							If cCCAnt <> (cRHHAlias)->RHH_CC
								cTpInscr	:= ""
								cInscr		:= ""
								cCCAnt 		:= (cRHHAlias)->RHH_CC
								lFechEstLot	:= .F.
								lGeraEstLot	:= .T.
								lTemVerbas	:= .F.
								lVerDINSS	:= .T.
								lGerDINSS	:= .F.

								fEstabELot((cRHHAlias)->RHH_FILIAL,(cRHHAlias)->RHH_CC,@cTpInscr,@cInscr,@cBusca, Iif(lVerRJ5, (cRHHAlias)->RHH_CCBKP, ""), cCompete, @cChaveS1005)

								dbselectarea('CTT')
								DbsetOrder(1)
								CTT->(DBSeek( xFilial("CTT", (cRHHAlias)->RHH_FILIAL) + (cRHHAlias)->RHH_CC )  )

								cVerIndSimples := ''
								If cOptSimp == "1"
									cVerIndSimples := aTabInss[31, 1]
								EndIf

							endif

							If !((cRHHAlias)->RHH_VB == "000" .Or. (cRHHAlias)->RHH_VALOR <= 0.00)
								lTemVerbas	:= .T.
								If cRHHFilAnt <> (cRHHAlias)->RHH_FILIAL
									cRHHFilAnt 	:= (cRHHAlias)->RHH_FILIAL
									nFilRHH		+= 1
								EndIf
								If lFirstAnt
									lFirstAnt	:= .F.
									lGerouAnt	:= .T.
									If !lAbriu19
										If aScan(aInfPerAnt, { |x| x[1]+x[2] == SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
											aAdd( aInfPerAnt, { SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<infoPerAnt>
										EndIf
										lAbriu19 := .T.
									Endif
									If !lAbriu20
										If aScan(aIdeADCAnt, { |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == aIdeAdc[1,1]+aIdeAdc[1,2]+aIdeAdc[1,3]+aIdeAdc[1,4]+aIdeAdc[1,5]+aIdeAdc[1,6]+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD }) == 0
											aAdd( aIdeADCAnt, { aIdeAdc[1,1], aIdeAdc[1,2], aIdeAdc[1,3], aIdeAdc[1,4], aIdeAdc[1,5], aIdeAdc[1,6], SRA->RA_CIC, cDmDev+SRA->RA_CATEFD } )//<ideADC>
										EndIf
										lAbriu20 := .T.
										cTpAco	 := aIdeAdc[1,2]
									Endif
								EndIf
								If lGeraPer
									lFechPer	:= .T.
									lGeraPer 	:= .F.
									cPerRef		:= SubStr((cRHHAlias)->RHH_DATA,1,4) + "-" + SubStr((cRHHAlias)->RHH_DATA,5,2)
									If aScan(aIdePer, { |x| x[1]+x[2]+x[3] == cPerRef+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco }) == 0
										aAdd( aIdePer, { cPerRef, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco } )//<idePeriodo>
									EndIf
								EndIf
								If lGeraEstLot
									lFechEstLot := .T.
									lGeraEstLot	:= .F.
									If aScan(aEstLotAnt, { |x| x[1]+x[2]+x[3]+x[5]+x[6] == cTpInscr+cInscr+cBusca+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef }) == 0
										aAdd( aEstLotAnt, { cTpInscr, cInscr, cBusca, Nil, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef, cChaveS1005 } )//<ideEstabLot>
									EndIf
									If aScan(aRemPerAnt, { |x| x[1]+x[2]+x[3]+x[4] == cMatricula+cVerIndSimples+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca }) == 0
										aAdd( aRemPerAnt, { cMatricula, cVerIndSimples, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca } )//<remunPerAnt>
									EndIf
								EndIf

								// Posiciona na verba em trabalho
								cCodFol 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_CODFOL' )
								cCodFil 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_FILIAL' )
								cCodNat 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_NATUREZ' )
								cCodINCCP 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_INCCP' )
								cCodINCIRF 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_INCIRF' )
								cCodINCFGT 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_INCFGTS' )
								cIncINS 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_INSS' )
								cIncIRF 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_IR' )
								cIncFGT 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_FGTS' )
								cCodPerc 	:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_PERC' )
								cTpCod 		:= RetValSrv( (cRHHAlias)->RHH_VB, (cRHHAlias)->RHH_FILIAL, 'RV_TIPOCOD' )
								nValor 		:= (cRHHAlias)->RHH_VALOR

								If !Empty(xFilial("SRV",cCodFil))
									lGeraCod := .T.
								EndIf
								If lGeraCod
									cIdTbRub := cCodFil
								Else
									If cVersEnvio >= "2.3"
										cIdTbRub := cEmpAnt
									Else
										cIdTbRub := ""
									EndIf
								EndIf

								If lMiddleware
									If lPrimIdT
										lPrimIdT  := .F.
										cIdeRubr := fGetIdRJF( cCodFil, cIdTbRub )
										If Empty(cIdeRubr)
											aAdd( aErros, OemToAnsi(STR0156) + cIdTbRub + OemToAnsi(STR0157) )//"Atenção"##"Não será possível efetuar a integração. O identificador de tabela de rubrica do código: "##" não está cadastrado."
											Return .F.
										EndIf
									EndIf
									cIdTbRub := cIdeRubr
								EndIf

								If ( cVersaoEnv == '2.2' ) .OR.;
									( cVersaoEnv == '2.3' .AND. !((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (cCodNat $ '1409|4050|4051|1009'))) .OR.;
									( cVersaoEnv >= '2.4' .AND. !((SRA->RA_CATEFD $ (cBolsistas + cContrib)) .AND. (cCodINCCP $ '25|26|51')))
									if cCodNat <> "9213" .and. (VAL(cCodINCCP) <> 23 .AND. VAL(cCodINCCP) <> 24 .AND. VAL(cCodINCCP) <> 61);
									.AND. (( cVersaoEnv < "2.6.00" .And. !(SUBSTR(cCodINCIRF, 1, 2) $ '31|32|33|34|35|51|52|53|54|55|81|82|83') ) .OR. ;
									( cVersaoEnv >= "2.6.00" .And. !(fRetTpIRF(cCodINCIRF) $ "D|I|J") ))
										//[ PODEM SER N REGISTROS ]  itensRemun
										If cCodFol $ "0064/0065" .And. lVerDINSS
											lVerDINSS := .F.
											aAreaSRV := SRV->( GetArea() )
											cVerbBus := ""
											SRV->( dbSetOrder(2) )
											If cCodFol == "0064"
												If SRV->( dbSeek( xFilial("SRV", (cRHHAlias)->RHH_FILIAL ) + "0065" ) )
													cVerbBus := SRV->RV_COD
												EndIf
											ElseIf cCodFol == "0065"
												If SRV->( dbSeek( xFilial("SRV", (cRHHAlias)->RHH_FILIAL ) + "0064" ) )
													cVerbBus := SRV->RV_COD
												EndIf
											EndIf
											RHH->( dbSetOrder(1) )
											If !Empty(cVerbBus) .And. RHH->( dbSeek( (cRHHAlias)->RHH_FILIAL + (cRHHAlias)->RHH_MAT + (cRHHAlias)->RHH_MESANO + (cRHHAlias)->RHH_DATA + cVerbBus + Iif(lVerRJ5, (cRHHAlias)->RHH_CCBKP, (cRHHAlias)->RHH_CC) ) )
												If (cRHHAlias)->RHH_VALOR + RHH->RHH_VALOR > 0
													lGerDINSS := .T.
													If (cRHHAlias)->RHH_VALOR < 0 .Or. RHH->RHH_VALOR < 0
														nValor 	  := ((cRHHAlias)->RHH_VALOR + RHH->RHH_VALOR)
													EndIf
												EndIf
											Else
												If (cRHHAlias)->RHH_VALOR > 0
													lGerDINSS := .T.
												Endif
											EndIf
											RestArea(aAreaSRV)
										EndIf
										If !(cCodFol $ "0064/0065") .Or. (cCodFol $ "0064/0065" .And. lGerDINSS)
											nPercRub := (cCodPerc - 100)
											If (nPosItRem := aScan(aItRemAnt, { |x| x[1]+x[2]+x[7]+x[8] == (cRHHAlias)->RHH_VB+cIdTbRub+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula })) == 0
												aAdd( aItRemAnt, { (cRHHAlias)->RHH_VB, cIdTbRub, Str( 0 ), Iif((cCodPerc - 100) < 0, 0, Transform(nPercRub,"@E 999.99")), Nil, Str( NoRound( nValor / nParDiss, 2 ) ), SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula, cCodNat, cCodINCCP, cCodINCIRF, cCodINCFGT, cIncINS, cIncIRF, cIncFGT, cTpCod, (cCodFil+(cRHHAlias)->RHH_VB) } )//<itensRemun>
											Else
												aItRemAnt[nPosItRem, 6] := Str( Val(aItRemAnt[nPosItRem, 6]) + NoRound( nValor / nParDiss, 2 ) )
											EndIf
										EndIf
									EndIf
								EndIf
							EndIf

							(cRHHAlias)->( dbSkip() )
							If (cRHHAlias)->(!Eof()) .And. lTemVerbas .And. cPerAnt <> (cRHHAlias)->RHH_DATA .And. lFechPer
								If SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/")
									cOcorren := fGrauExp()
									If aScan( aAgNocAnt, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula  } ) == 0
										aAdd( aAgNocAnt, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
									EndIf
								EndIf
								lFechPer := .F.
								Loop
							Endif
							If (cRHHAlias)->(!Eof()) .And. lTemVerbas .And. cCCAnt <> (cRHHAlias)->RHH_CC .And. cPerAnt == (cRHHAlias)->RHH_DATA .And. lFechEstLot
								If SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/")
									cOcorren := fGrauExp()
									If aScan( aAgNocAnt, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula  } ) == 0
										aAdd( aAgNocAnt, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
									EndIf
								EndIf
								lFechEstLot := .F.
							Endif
						EndDo

						If Len(aItRemAnt) > 0 .And. lMesAnt
							lMsgDiss := .T.
						EndIf

						If nFilRHH > 1
							lDissMV := .T.
						EndIf

						If lGeraRat
							(cRHHAlias)->( dbCloseArea() )
						Else
							oTmpTabl2:Delete()
							oTmpTabRH:Delete()
							oTmpTabl2 := Nil
							oTmpTabRH := Nil
						EndIf
						If lTemVerbas
							If SRA->RA_CATEFD $ (fCatTrabEFD("TCV")+fCatTrabEFD("AGE")+fCatTrabEFD("AVU")+"738/731/734/")
								cOcorren := fGrauExp()
								If aScan( aAgNocAnt, { |x| x[1]+x[2]+x[3] == cOcorren+SRA->RA_CIC+cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula  } ) == 0
									aAdd( aAgNocAnt, { cOcorren, SRA->RA_CIC, cDmDev+SRA->RA_CATEFD+cTpAco+cPerRef+cTpInscr+cInscr+cBusca+cMatricula } )//<infoAgNocivo>
								EndIf
							EndIf
						EndIf
					ElseIf Empty(aLogDiss)
						aAdd( aLogDiss, OemToAnsi(STR0046) + OemToAnsi(STR0036) )//"[FALHA] "##"Preenchimento incorreto das tabelas S050/S126. As informações de dissídio não foram geradas."
						If lRelat
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0036) } )//"Preenchimento incorreto das tabelas S050/S126. As informações de dissídio não foram geradas."
						EndIf
						If Empty(cDscAc)
							aAdd( aLogDiss, OemToAnsi(STR0059) + DtoC(RHH->RHH_DTACOR) + OemToAnsi(STR0060) + RHH->RHH_SINDIC + OemToAnsi(STR0061) )//"Data de Acordo __/__/__, para o sindicato __, não tem descrição do acordo preenchida na tabela S126."
							If lRelat
								aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0059) + DtoC(RHH->RHH_DTACOR) + OemToAnsi(STR0060) + RHH->RHH_SINDIC + OemToAnsi(STR0061) } )//"Data de Acordo __/__/__, para o sindicato __, não tem descrição do acordo preenchida na tabela S126."
							EndIF
						EndIf
						If Empty(cTpAco)
							aAdd( aLogDiss, OemToAnsi(STR0062) + RHH->RHH_TPOAUM + OemToAnsi(STR0063) )//"O tipo de aumento ___ não tem Tipo de Acordo eSocial cadastrado na tabela S050."
							If lRelat
								aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0062) + RHH->RHH_TPOAUM + OemToAnsi(STR0063) } )//"O tipo de aumento ___ não tem Tipo de Acordo eSocial cadastrado na tabela S050."
							EndIf
						EndIf
						aAdd( aLogDiss, OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=379299221" )//"Para mais informações, consulte a documentação disponível em: "
						If lRelat
							aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=379299221" } )//"Para mais informações, consulte a documentação disponível em: "
						EndIf
					EndIf
				ElseIf Empty(aLogDiss)
					aAdd( aLogDiss, OemToAnsi(STR0064) )//"Não há dissídio calculado no período, confira a configuração das verbas."
					aAdd( aLogDiss, OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=392501017" )//"Para mais informações, consulte a documentação disponível em: "
					If lRelat
						aAdd( aRelIncons, { SRA->RA_FILIAL, SRA->RA_CIC, OemToAnsi(STR0064) + " " + OemToAnsi(STR0053) + "http://tdn.totvs.com/pages/viewpage.action?pageId=392501017" } )//"Não há dissídio calculado no período, confira a configuração das verbas."##"Para mais informações, consulte a documentação disponível em: "
					EndIf
				EndIf
			EndIf
		EndIf
	Next nContRes

return

/*/{Protheus.doc} fVerDtPgto
Função que verifica a data de pagamento do roteiro
@author Allyson
@since 17/08/2018
@version 1.0
@param cTabela	- Data de Pagamento da verba
@param cTabela	- Tabela da verba
@param cRecno	- Recno da verba
@return cDtPgt	- Data de pagamento do roteiro
/*/
Function fVerDtPgto( cData, cTabela, cRecno, cAliasBusc )

Local cDtPgt 		:= cData
Local cNumPag		:= ""
Local cPd			:= ""
Local cPeriodo		:= ""
Local cRoteiro		:= ""
Local cTpRot		:= ""
Local lAchou		:= .F.
Local lTabSRD		:= .F.
Local nRchIndex		:= 0

Default cAliasBusc	:= cSRDAlias

If (cAliasBusc)->TAB == "SRC"
	SRC->( dbGoTo( (cAliasBusc)->RECNO ) )
	cPeriodo	:= SRC->RC_PERIODO
	cNumPag		:= SRC->RC_SEMANA
	cRoteiro	:= SRC->RC_ROTEIR
	cTpRot 		:= fGetTipoRot( SRC->RC_ROTEIR )
Else
	SRD->( dbGoTo( (cAliasBusc)->RECNO ) )
	cPeriodo	:= SRD->RD_PERIODO
	cNumPag		:= SRD->RD_SEMANA
	cRoteiro	:= SRD->RD_ROTEIR
	cTpRot 		:= fGetTipoRot( SRD->RD_ROTEIR )
	lTabSRD		:= .T.
EndIf

If cTpRot $ "1/2/5/6/9/F"//FOL|ADI|131|132|AUT/PLR
	If cTpRot == "1"//FOL
		cPd := aCodFol[318, 1]//Salario do Mes
	ElseIf cTpRot == "2"//ADI
		cPd := aCodFol[006, 1]//Pagto do Adiantamento
	ElseIf cTpRot == "5"//131
		cPd := aCodFol[022, 1]//1¦ Parc. 13§ Sal.
	ElseIf cTpRot == "6"//132
		cPd := aCodFol[024, 1]//Parcela Final 13§ Sal
	ElseIf cTpRot == "9"//AUT
		cPd := aCodFol[221, 1]//Base Inss Aut./Pro-Labore
	ElseIf cTpRot == "F"//PLR
		cPd := aCodFol[151, 1]//Distribui‡„o de Lucros
	EndIf
	//Faz a pesquisa na SRC/SRD pela verba de pagamento do roteiro para buscar a data
	If !Empty(cPd)
		If lTabSRD
			SRD->( dbSetOrder(1) )//RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
			IF SRD->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cPeriodo + cPd + cNumPag) )
				While SRD->( !EoF() ) .And. SRA->RA_FILIAL + SRA->RA_MAT + SRD->RD_PERIODO + SRD->RD_PD + SRD->RD_SEMANA == SRA->RA_FILIAL + SRA->RA_MAT + cPeriodo + cPd + cNumPag
					If SRD->RD_ROTEIR == cRoteiro
						cDtPgt 	:= dToS(SRD->RD_DATPGT)
						lAchou	:= .T.
						Exit
					EndIf
					SRD->( dbSkip() )
				EndDo
			EndIf
		Else
			SRC->( dbSetOrder(4) )//RC_FILIAL+RC_MAT+RC_PERIODO+RC_ROTEIR+RC_SEMANA+RC_PD
			IF SRC->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + cPeriodo + cRoteiro + cNumPag + cPd ) )
				cDtPgt 	:= dToS(SRC->RC_DATA)
				lAchou	:= .T.
			EndIf
		EndIf
	EndIf
EndIf

//Se não encontrar a data no acumulado, busca a data pelo cadastro do periodo
If !lAchou
	nRchIndex	:= RetOrder( "RCH", "RCH_FILIAL+RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR" )
	RCH->( dbSetOrder(nRchIndex) )
	If RCH->( dbSeek( xFilial("RCH", SRA->RA_FILIAL) + SRA->RA_PROCES + cPeriodo + cNumPag + cRoteiro ) )
		cDtPgt := dToS(RCH->RCH_DTPAGO)
	EndIf
EndIf

Return cDtPgt

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fGetAssMed   ³Baseado em Copia GPEM026C ³ Data ³  25/05/17  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem os valores de Assistencia Medica                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fGetAssMed( cFil, cMat, cVersao, cPer, cOpcTab, lCPFDepOk, aDepAgreg, cdmDev )
	Local cGetAlias  	:= ""
	Local aDados     	:= {}
	Local aLstDeps   	:= {}
	Local nPos		 	:= 0
	Local nX		 	:= 0
	Local cFilRCC		:= xFilial('RCC', cFil)

	Default cFil		:= ""
	Default cMat	 	:= ""
	Default cVersao	 	:= ""
	Default cPer	 	:= ""
	Default cOpcTab	 	:= "0"
	Default lCPFDepOk	:= .T.
	Default aDepAgreg	:= {}
	Default cdmDev		:= ""

	cGetAlias  := GetNextAlias()

	If __oSt04 == Nil
		__oSt04 := FWPreparedStatement():New()
		cQrySt := "SELECT RHS_FILIAL,RHS_MAT,RHS_CODFOR,RHS_PD,RHS_CODIGO,RHS_COMPPG,RHS_TPFORN,RHS_ORIGEM,SUM(RHS_VLRFUN) TOTAL,RCC_CONTEU "
		cQrySt += "FROM " + RetSqlName('RHS') + " RHS "
		cQrySt += "JOIN " + RetSqlName('RCC') + " RCC ON RHS_CODFOR = SUBSTRING(RCC_CONTEU,1,3) "
		cQrySt += "WHERE RHS_FILIAL = ? AND "
		cQrySt += 		"RHS_MAT = ? AND "
		cQrySt += 		"RCC_FILIAL = ? AND "
		cQrySt += 		"(RCC.RCC_FIL = ' ' OR RCC.RCC_FIL = RHS_FILIAL) AND "
		cQrySt += 		"RCC.RCC_CODIGO = ( CASE WHEN RHS.RHS_TPFORN = '1' THEN 'S016' WHEN RHS.RHS_TPFORN = '2' THEN 'S017' END ) AND "
		cQrySt += 		"RHS_COMPPG = '" + cPer + "' AND "
		cQrySt += 		"RCC.D_E_L_E_T_ = ' ' AND "
		cQrySt += 		"RHS.D_E_L_E_T_ = ' ' "
		cQrySt += "GROUP BY RHS_FILIAL, RHS_MAT, RHS_CODFOR, RHS_PD, RHS_CODIGO, RHS_COMPPG, RHS_TPFORN, RHS_ORIGEM, RCC_CONTEU "
		cQrySt += "UNION ALL "
		cQrySt += "SELECT RHP_FILIAL,RHP_MAT,RHP_CODFOR,RHP_PD,RHP_CODIGO,RHP_COMPPG,RHP_TPFORN,RHP_ORIGEM,SUM(RHP_VLRFUN) TOTAL,RCC_CONTEU "
		cQrySt += "FROM " + RetSqlName('RHP') + " RHP "
		cQrySt += "JOIN " + RetSqlName('RCC') + " RCC ON RHP_CODFOR = SUBSTRING(RCC_CONTEU,1,3) "
		cQrySt += "WHERE RHP_FILIAL = ? AND "
		cQrySt += 		"RHP_MAT = ? AND "
		cQrySt += 		"RCC_FILIAL = ? AND "
		cQrySt += 		"(RCC.RCC_FIL = ' ' OR RCC.RCC_FIL = RHP_FILIAL) AND "
		cQrySt += 		"RCC.RCC_CODIGO = ( CASE WHEN RHP.RHP_TPFORN = '1' THEN 'S016' WHEN RHP.RHP_TPFORN = '2' THEN 'S017' END ) AND "
		cQrySt += 		"RHP_COMPPG = '" + cPer + "' AND "
		cQrySt += 		"RHP_TPLAN != '2' AND "
		cQrySt += 		"RCC.D_E_L_E_T_ = ' ' AND "
		cQrySt += 		"RHP.D_E_L_E_T_ = ' ' "
		cQrySt += "GROUP BY RHP_FILIAL, RHP_MAT, RHP_CODFOR, RHP_PD, RHP_CODIGO, RHP_COMPPG, RHP_TPFORN, RHP_ORIGEM, RCC_CONTEU "
		If cOpcTab == "1"
			cQrySt += "UNION ALL "
			cQrySt += "SELECT RHR_FILIAL,RHR_MAT,RHR_CODFOR,RHR_PD,RHR_CODIGO,RHR_COMPPG,RHR_TPFORN,RHR_ORIGEM,SUM(RHR_VLRFUN) TOTAL,RCC_CONTEU "
			cQrySt += "FROM " + RetSqlName('RHR') + " RHR "
			cQrySt += "JOIN " + RetSqlName('RCC') + " RCC ON RHR_CODFOR = SUBSTRING(RCC_CONTEU,1,3) "
			cQrySt += "WHERE RHR_FILIAL = ? AND "
			cQrySt += 		"RHR_MAT = ? AND "
			cQrySt += 		"RCC_FILIAL = ? AND "
			cQrySt += 		"(RCC.RCC_FIL = ' ' OR RCC.RCC_FIL = RHR_FILIAL) AND "
			cQrySt += 		"RCC.RCC_CODIGO = ( CASE WHEN RHR.RHR_TPFORN = '1' THEN 'S016' WHEN RHR.RHR_TPFORN = '2' THEN 'S017' END ) AND "
			cQrySt += 		"RHR_COMPPG = '" + cPer + "' AND "
			cQrySt += 		"RHR_TPLAN != '3' AND "
			cQrySt += 		"RCC.D_E_L_E_T_ = ' ' AND "
			cQrySt += 		"RHR.D_E_L_E_T_ = ' ' "
			cQrySt += "GROUP BY RHR_FILIAL, RHR_MAT, RHR_CODFOR, RHR_PD, RHR_CODIGO, RHR_COMPPG, RHR_TPFORN, RHR_ORIGEM, RCC_CONTEU "
		EndIf
		cQrySt := ChangeQuery(cQrySt)
		__oSt04:SetQuery(cQrySt)
	EndIf
	__oSt04:SetString(1, cFil)
	__oSt04:SetString(2, cMat)
	__oSt04:SetString(3, cFilRCC)
	__oSt04:SetString(4, cFil)
	__oSt04:SetString(5, cMat)
	__oSt04:SetString(6, cFilRCC)
	If cOpcTab == "1"
		__oSt04:SetString(7, cFil)
		__oSt04:SetString(8, cMat)
		__oSt04:SetString(9, cFilRCC)
	EndIf
	cQrySt := __oSt04:getFixQuery()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cGetAlias,.T.,.T.)

	While ( (cGetAlias)->( !Eof() ) )

		aLstDeps := {}
		If (cGetAlias)->RHS_ORIGEM == "2"
			If SRB->( dbSeek( (cGetAlias)->RHS_FILIAL + (cGetAlias)->RHS_MAT + (cGetAlias)->RHS_CODIGO ) )
				aAdd( aLstDeps, { SRB->RB_CIC, fSubst(SRB->RB_NOME), dToS(SRB->RB_DTNASC), (cGetAlias)->TOTAL, fTpDep(Alltrim(SRB->RB_TPDEP), cVersao), SRB->RB_COD, (cGetAlias)->RHS_ORIGEM} )
				If cVersao >= "2.5.00" .And. Empty(SRB->RB_CIC)
					lCPFDepOk := .F.
					If aScan(aDepAgreg, { |x| x == fSubst(SRB->RB_NOME) }) == 0
						aAdd( aDepAgreg, fSubst(SRB->RB_NOME) )
					EndIf
				EndIf
			EndIf
		ElseIf (cGetAlias)->RHS_ORIGEM == "3"
			RHM->( dbSetOrder(1) )
			If RHM->( dbSeek( (cGetAlias)->RHS_FILIAL + (cGetAlias)->RHS_MAT + (cGetAlias)->RHS_TPFORN + (cGetAlias)->RHS_CODFOR + (cGetAlias)->RHS_CODIGO ) )
				aAdd( aLstDeps, { RHM->RHM_CPF, fSubst(RHM->RHM_NOME), dToS(RHM->RHM_DTNASC), (cGetAlias)->TOTAL, fTpDep(Alltrim("13"), cVersao), RHM->RHM_CODIGO, (cGetAlias)->RHS_ORIGEM} )
				If cVersao >= "2.5.00" .And. Empty(RHM->RHM_CPF)
					lCPFDepOk := .F.
					If aScan(aDepAgreg, { |x| x == fSubst(RHM->RHM_NOME) }) == 0
						aAdd( aDepAgreg, fSubst(RHM->RHM_NOME) )
					EndIf
				EndIf
			EndIf
		EndIf

		nPos := ascan(aDados,{|X| X[6] == Substr( (cGetAlias)->RCC_CONTEU, 154, 14 )  }) //busca apenas pelo CNPJ
		If nPos == 0
			aAdd(aDados, { 	(cGetAlias)->RHS_FILIAL ,;					//Filial da RHS - Plano de Saude
										(cGetAlias)->RHS_MAT		,; 	//Matric da RHS - Plano de Saude
										(cGetAlias)->RHS_CODFOR	,; 		//CodFor da RHS - Plano de Saude
										(cGetAlias)->RHS_PD		,; 		//Verba  da RHS - Plano de Saude
										(cGetAlias)->RHS_CODIGO	,; 		//Depend da RHS - Plano de Saude
										Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ),;  //CNPJ Fornecedor
										Substr( (cGetAlias)->RCC_CONTEU, 168, 6 )  ,; //ANS Fornecedor
										Iif( (cGetAlias)->RHS_ORIGEM == "1", (cGetAlias)->TOTAL, 0)	 ,;//Valor Titular
										aLstDeps ,;						//Soma GastaRHS - Plano de Saude
										cdmDev}) 						//Identificador do dmDev (utilizado no S-1210)
		Else
			If aDados[nPos,7] == Substr( (cGetAlias)->RCC_CONTEU, 168, 6 )
				If Empty((cGetAlias)->RHS_CODIGO) .Or. (cGetAlias)->RHS_ORIGEM == "1"
					aDados[nPos,8] += (cGetAlias)->TOTAL
				EndIf
				For nX := 1 to Len(aLstDeps)
					nPos2 := ascan(aDados[nPos,9], {|X| X[7]+X[6] == aLstDeps[nX,7] + aLstDeps[nX,6] })
					If nPos2 == 0
						AAdd ( aDados[nPos,9], aLstDeps[nX] )
					Else
						aDados[nPos,9,nPos2,4] += aLstDeps[nX,4]
					EndIf
				Next
			ElseIf ascan(aFornPLA,{|X| X[3] == aDados[nPos,6]}) == 0 //se o codigo ANS for diferente, mas o CNPJ o mesmo, inclui mensagem de incorformidade
				lFornPLA:= .F.
				//"Fornecedor de Plano de Saúde "##" possui dois códigos ANS informados."##"Verifique os cadastros de Fornecedores de Plano de Saúde (S016) e Odontológico (S107). "
				aAdd( aFornPLA, { SRA->RA_FILIAL, SRA->RA_CIC,aDados[nPos,6], OemToAnsi(STR0152) + aDados[nPos,6] + OemToAnsi(STR0153) , OemToAnsi(STR0154) } )
			EndIf
		EndIf

		( cGetAlias )->(DbSkip())
	EndDo
	( cGetAlias )->( dbCloseArea() )

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GetMulVin       ºAutor ³Copia GPEM026C ³ Data ³  25/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem os Valores de Multiplos Vinculos do Funcionario       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetMulVin( cFil, cMat, cPer, cTipo )

Local cGetAlias  := ""
Local aDados 	 := {}
Local cPerIn	 := fSqlIN( cPer+SubStr(cPer, 1, 4)+"13", 6 )

	cGetAlias  := GetNextAlias()

	If __oSt10 == Nil
		__oSt10 := FWPreparedStatement():New()
		cQrySt := "SELECT RAW_FILIAL,RAW_MAT,RAW_FOLMES,RAW_TPFOL,RAW_TPREC,RAW_PROCES,RAW_SEMANA,RAW_ROTEIR,RAZ_TPINS,RAZ_INSCR,RAZ_VALOR,RAZ_CATEG "
		cQrySt += "FROM " + RetSqlName('RAW') + " AW "
		cQrySt += "JOIN " + RetSqlName('RAZ') + " AZ ON "
		cQrySt += 		"AW.RAW_FILIAL = AZ.RAZ_FILIAL AND "
		cQrySt += 		"AW.RAW_MAT = AZ.RAZ_MAT AND "
		cQrySt += 		"AW.RAW_FOLMES = AZ.RAZ_FOLMES AND "
		cQrySt += 		"AW.RAW_TPFOL = AZ.RAZ_TPFOL "
		cQrySt += "WHERE AW.RAW_FILIAL = ? AND "
		cQrySt += 		"AW.RAW_MAT = ? AND "
		cQrySt += 		"RAW_FOLMES IN (" + cPerIn + ") AND "
		cQrySt += 		"AW.D_E_L_E_T_ = ' ' AND "
		cQrySt += 		"AZ.D_E_L_E_T_ = ' ' "
		cQrySt := ChangeQuery(cQrySt)
		__oSt10:SetQuery(cQrySt)
	EndIf
	__oSt10:SetString(1, cFil)
	__oSt10:SetString(2, cMat)
	cQrySt := __oSt10:getFixQuery()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cGetAlias,.T.,.T.)

	While ( (cGetAlias)->( !Eof() ) )
		If cTipo == "1" .And. (cGetAlias)->RAW_ROTEIR != "132" .Or. cTipo == "2" .And. (cGetAlias)->RAW_ROTEIR == "132"
			aAdd(aDados, { 	(cGetAlias)->RAW_FILIAL ,;	//Filial Funcionario
								(cGetAlias)->RAW_MAT		,; //Matricula Funcionario
								(cGetAlias)->RAW_FOLMES	,; //Periodo de Apuracao
								(cGetAlias)->RAW_TPFOL	,; //Tipo da Folha
								(cGetAlias)->RAW_TPREC	,; //Tipo de Recolhimento
								(cGetAlias)->RAW_PROCES	,; //Codigo do Processo
								(cGetAlias)->RAW_SEMANA	,; //Numero de pagemento
								(cGetAlias)->RAW_ROTEIR	,; //Roteiro
								(cGetAlias)->RAZ_TPINS	,; //Tipo de Inscricao (CNPJ / CPF)
								(cGetAlias)->RAZ_INSCR	,; //Valor da Inscricao (N CPF ou CNPJ)
								(cGetAlias)->RAZ_VALOR	,; //Valor Pago
								(cGetAlias)->RAZ_CATEG	}) //Valor Pago
		EndIf
		DbSkip()
	EndDo

	( cGetAlias )->( dbCloseArea() )

Return aDados

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ FormText()     ³Autor³  Oswaldo L        ³ Data ³20/06/2017³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Fromata texto para relatorio                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM036                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
Function FormText(cTexto)
Local nPos     := 1
Local nQtd     := 0
Local nTam     := Len(cTexto)
Local cTxtFrmt := ''

For nPos := 1 to nTam
	cTxtFrmt += substr (cTexto, nPos, 1)
	nQtd += 1

	If nQtd == 130
		cTxtFrmt += Chr(13) + Chr(10)
		nQtd     := 0
	EndIf
next
cTexto := cTxtFrmt
return

/*/{Protheus.doc} fTpDep(aDependent,lVer23)
Função que retorna a string xml do tipo de dependente
@type  Function
@author Eduardo
@since 08/09/2017
@version 1.0
@param aDependent, array, array com o dependente
@param lVer23, boolean, Checagem da versão do esocial
@return cXml,String, retorno do tipo de dependente tratando as duas versões do eSocial.
/*/
static function fTpDep(cDependent,cVersEnvio)
Local cDep:= ""

Default cVersEnvio := "2.4"
If cVersEnvio >= "2.4"
	if val(cDependent)<03
		cDep := cDependent
	elseif val(cDependent)==03 .or. val(cDependent) ==05
		cDep := '03'
	elseif val(cDependent)==04
		cDep := '04'
	elseif val(cDependent)>=06 .and. val(cDependent) <=08
		cDep := '06'
	elseif val(cDependent)==09
		cDep := '09'
	elseif val(cDependent)==10
		cDep := '10'
	elseif val(cDependent)==11
		cDep := '11'
	elseif val(cDependent)==12
		cDep := '12'
	elseif val(cDependent)==13
		cDep := '99'
	Endif
Else
	if val(cDependent)<03
		cDep := cDependent
	elseif val(cDependent)==03 .or. val(cDependent) ==05
		cDep := '03'
	elseif val(cDependent)==04
		cDep := '08'
	elseif val(cDependent)>=06 .and. val(cDependent) <=08
		cDep := '04'
	elseif val(cDependent)==09
		cDep := '05'
	elseif val(cDependent)==10
		cDep := '06'
	elseif val(cDependent)==11
		cDep := '07'
	elseif val(cDependent)==12
		cDep := '15'
	elseif val(cDependent)==13
		cDep := '99'
	Endif
EndIF
Return cDep

/*/{Protheus.doc} fBscRes()
Função responsável por verificar se o funcionário possui rescisão calculada no período
@type function
@author Claudinei Soares
@since 30/05/2018
@version 1.0
@param cFilRes 		= Filial a ser pesquisada na tabela SRG
@param cMatRes 		= Matrícula a ser pesquisada na tabela SRG
@param cCompete 	= Período informado na geração do evento
@param dDtRes 		= Data da rescisão (utilizada no S-1210
@param l1200 		= Se a função foi chamada pelo evento S-1200
@param cTpRes 		= Tipo da rescisão para tratamento no S-1200
                 	  (0 = Rescisão normal ou complemententar no mesmo mes, 1 = Complementar sem ser por dissídio, 2 = Complementar por dissídio)
@param cPerResCmp	= Período da Rescisão complementar, utilizado na tag <perRef>
@param aResCompl	= Guarda os tipos de rescisão e data de demissão
@return lRet, Lógico, Retorno da função, se verdadeiro o funcionário possui rescisão no período
/*/

Function fBscRes(cFilRes, cMatRes, cCompete, dDtRes, l1200, cTpRes, cPerResCmp, aResCompl )

Local cGerac		:= ""
Local cDemis		:= ""
Local cHomom		:= ""
Local lRet			:= .F.
Local aArea			:= GetArea()
Local cComp			:= SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2)

Default cTpRes		:= ""
Default cPerResCmp	:= ""
Default dDtRes		:= cTod("//")
Default l1200		:= .F.
Default aResCompl	:= {}

dbSelectArea("SRG")
SRG->( dbSetOrder(1) )
SRG->(dbGoTop())

If SRG->( dbSeek( cFilRes + cMatRes ) )
	While SRG->( !Eof() .And. SRG->RG_FILIAL == cFilRes .And. SRG->RG_MAT == cMatRes )
		cGerac := AnoMes(SRG->RG_DTGERAR)
		cDemis := AnoMes(SRG->RG_DATADEM)
		cHomom := AnoMes(SRG->RG_DATAHOM)

		If SRG->RG_EFETIVA == "S" .And. (cGerac == cComp .Or. !l1200 .And. cHomom == cComp)
			If l1200
				If cDemis == cGerac
					cTpRes := "0" //Rescisão Normal ou Complementar no mesmo mês
				Else
					cTpRes := SRG->RG_RESCDIS
				Endif
				cPerResCmp := SUBSTR(cDemis,1,4) + "-" + SUBSTR(cDemis,5,2)
				aAdd( aResCompl, { cTpRes, cPerResCmp, SRG->RG_DTGERAR } )
			Else
				If !(cGerac > cDemis .And. SRG->RG_RESCDIS $ "1/2")
					lRet 		:= .T.
					dDtRes		:= SRG->RG_DATAHOM
					cPerResCmp 	:= AnoMes(SRG->RG_DATADEM)
					cTpRes 		:= SRG->RG_RESCDIS
				EndIf
				Exit
			Endif
		Endif
		SRG->(dbSkip())
	EndDo
EndIf

RestArea(aArea)

Return( lRet )

/*/{Protheus.doc} fGetRes()
Função responsável por verificar se o funcionário possui rescisão calculada no período
@type function
@author Claudinei Soares
@since 30/05/2018
@version 1.0
@param cFilRes 		= Filial a ser pesquisada na tabela SRG
@param cMatRes 		= Matrícula a ser pesquisada na tabela SRG
@param cCompete 	= Período informado na geração do evento
@param dDtRes 		= Data da rescisão (utilizada no S-1210
@param l1200 		= Se a função foi chamada pelo evento S-1200
@param cTpRes 		= Tipo da rescisão para tratamento no S-1200
                 	  (0 = Rescisão normal ou complemententar no mesmo mes, 1 = Complementar sem ser por dissídio, 2 = Complementar por dissídio)
@param cPerResCmp	= Período da Rescisão complementar, utilizado na tag <perRef>
@param aResCompl	= Guarda os tipos de rescisão e data de demissão
@param cSemRes		= Semana da Rescisão
@param cRecResc		= Recibo do S-2299/S-2399
@param cCatTSV		= Categorias TSV
@return lRet, Lógico, Retorno da função, se verdadeiro o funcionário possui rescisão no período
/*/

Function fGetRes(cFilRes, cMatRes, cCompete, dDtRes, l1200, cTpRes, cPerResCmp, aResCompl, cSemRes, cRecResc, cCatTSV, lResComp )

Local cGerac		:= ""
Local cDemis		:= ""
Local cHomom		:= ""
Local lRet			:= .F.
Local aArea			:= GetArea()
Local cComp			:= SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2)

Local aInfoC		:= {}
Local cChaveMid		:= ""
Local cKey			:= ""
Local cNrInsc		:= ""
Local cStatus		:= "-1"
Local cTpInsc		:= ""
Local lAdmPubl		:= .F.
Local lGerDem		:= .F. //Variável que verifica se a data de geração é menor que a data da demissão na rescisão original

Default cTpRes		:= ""
Default cPerResCmp	:= ""
Default dDtRes		:= cTod("//")
Default l1200		:= .F.
Default aResCompl	:= {}
Default cSemRes		:= "01"
Default cRecResc	:= ""
Default cCatTSV		:= fCatTrabEFD("TSV")
Default lResComp	:= .F.

dbSelectArea("SRG")
SRG->( dbSetOrder(1) )
SRG->(dbGoTop())

If SRG->( dbSeek( cFilRes + cMatRes ) )
	While SRG->( !Eof() .And. SRG->RG_FILIAL == cFilRes .And. SRG->RG_MAT == cMatRes )
		cGerac	:= AnoMes(SRG->RG_DTGERAR)
		cDemis	:= AnoMes(SRG->RG_DATADEM)
		cHomom	:= AnoMes(SRG->RG_DATAHOM)
		lGerDem	:= (cGerac <= cComp .And. SRG->RG_RESCDIS == "0" .And. cHomom == cComp .And. cDemis == cComp)

		If SRG->RG_EFETIVA == "S" .And. ((cGerac == cComp .Or. !l1200 .And. cHomom == cComp) .Or. (l1200 .And. lGerDem)) .And. cDemis <= cComp
			If l1200
				If cDemis == cGerac
					cTpRes := "0" //Rescisão Normal ou Complementar no mesmo mês
				Else
					cTpRes := SRG->RG_RESCDIS
				Endif
				cPerResCmp := SUBSTR(cDemis,1,4) + "-" + SUBSTR(cDemis,5,2)
				aAdd( aResCompl, { cTpRes, cPerResCmp, SRG->RG_DTGERAR } )
			Else
				If !(cGerac > cDemis .And. SRG->RG_RESCDIS $ "1/2")
					lRet 		:= .T.
					dDtRes		:= SRG->RG_DATAHOM
					cPerResCmp 	:= AnoMes(SRG->RG_DATADEM)
					cTpRes 		:= SRG->RG_RESCDIS
					cSemRes 	:= SRG->RG_SEMANA
					If lMiddleware
						If SRA->RA_CATEFD $ cCatTSV
							cKey := AllTrim( SRA->RA_CIC ) + AllTrim( SRA->RA_CATEFD ) + DTOS( SRA->RA_ADMISSA )
						Else
							cKey := SRA->RA_CODUNIC
						EndIf
						If lMiddleware
							fPosFil( cEmpAnt, SRA->RA_FILIAL )
						EndIf
						aInfoC   := fXMLInfos()
						If Len(aInfoC) >= 4
							cTpInsc  := aInfoC[1]
							lAdmPubl := aInfoC[4]
							cNrInsc  := aInfoC[2]
						EndIf
						If SRA->RA_CATEFD $ cCatTSV
							cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2399" + Padr(cKey, 36, " ")
						Else
							cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2299" + Padr(cKey, 36, " ")
						EndIf
						cStatus 	:= "-1"
						//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
						GetInfRJE( 2, cChaveMid, @cStatus, Nil, Nil, Nil, @cRecResc )
					EndIf
				ElseIf SRG->RG_RESCDIS == "1"
					lResComp := .T.
				EndIf
				Exit
			Endif
		Endif
		SRG->(dbSkip())
	EndDo
EndIf

RestArea(aArea)

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FSubst        ³ Autor ³ Cristina Ogura   ³ Data ³ 17/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que substitui os caracteres especiais por espacos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSubst()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM610                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FSubst(cTexto)

Local aAcentos:={}
Local aAcSubst:={}
Local cImpCar := Space(01)
Local cImpLin :=""
Local cAux 	  :=""
Local cAux1	  :=""
Local nTamTxt := Len(cTexto)
Local j
Local nPos

// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}

aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar

Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin

/*/{Protheus.doc} fGetTpAc
Função que retorna o tipo do acordo coletivo cadastrado na tabela S050 com base no tipo de aumento (campo RHH_TPOAUM)
@author Allyson
@since 29/06/2018
@version 1.0
@return cTipo - Tipo do acordo coletivo
/*/
Function fGetTpAc(lPosiciona, cTpRotBkp, cCompete, cDataCor, cData, lGpm040)

Local aArea		:= GetArea()
Local aTab		:= {}
Local cTipo 	:= ""
Local nPos  	:= 0
Local lRet		:= .F.

Default lPosiciona	:= .F.
Default cTpRotBkp	:= ""
Default cCompete	:= ""
Default cDataCor	:= ""
Default cData		:= ""
Default lGpm040		:= .F.

If lPosiciona
	DbSelectArea("RHH")
	RHH->( dbSetOrder(1) )//RHH_FILIAL+RHH_MAT+RHH_MESANO+RHH_DATA+RHH_VB+RHH_CC+RHH_ITEM+RHH_CLVL+RHH_SEMANA+RHH_SEQ+RHH_ROTEIR
	If ( lGpm040 .Or. lVerRHH ) .And. cTpRotBkp == "1" .And. fPesqRHH( SRA->RA_FILIAL, SRA->RA_MAT, SubStr(cCompete,3,4) + SubStr(cCompete,1,2) )
		lRet := .T.
		cDataCor := dToS(RHH->RHH_DTACOR)
		cData := SubStr(RHH->RHH_DATA,1,4) + "-" + SubStr(RHH->RHH_DATA,5,2)
	Endif
	RestArea(aArea)
EndIf

If !lPosiciona .Or. lRet
	fCarrTab( @aTab, "S050", Nil, .T., Nil, .T., RHH->RHH_FILIAL )

	If ( nPos := aScan( aTab, { |x| x[2] == RHH->RHH_FILIAL .And. x[5] == RHH->RHH_TPOAUM } ) ) > 0
		cTipo := aTab[nPos, 6]
	EndIf

	If nPos == 0
		If ( nPos := aScan( aTab, { |x| x[2] == Space(FwSizeFilial()) .And. x[5] == RHH->RHH_TPOAUM } ) ) > 0
			cTipo := aTab[nPos, 6]
		EndIf
	EndIf
Endif

Return cTipo

/*/{Protheus.doc} fGetDscAc
Função que retorna a descrição do acordo coletivo cadastrado na tabela S126 com base no sindicato e dato do acordo (campos RHH_SINDIC e RHH_DTACOR)
@author Allyson
@since 29/06/2018
@version 1.0
@return cDesc - Descrição do acordo coletivo
/*/
Function fGetDscAc(lPosiciona, cTpRotBkp, cCompete, dDtEfeito, lGpm040)

Local aArea	:= GetArea()
Local aTab	:= {}
Local cDesc := ""
Local nPos  := 0
Local lRet	:= .F.

Default lPosiciona	:= .F.
Default cTpRotBkp	:= ""
Default cCompete	:= ""
Default dDtEfeito	:= CTOD("//")
Default lGpm040		:= .F.

If lPosiciona
	DbSelectArea("RHH")
	RHH->( dbSetOrder(1) )//RHH_FILIAL+RHH_MAT+RHH_MESANO+RHH_DATA+RHH_VB+RHH_CC+RHH_ITEM+RHH_CLVL+RHH_SEMANA+RHH_SEQ+RHH_ROTEIR
	If ( lGpm040 .Or. lVerRHH ) .And. cTpRotBkp == "1" .And. fPesqRHH( SRA->RA_FILIAL, SRA->RA_MAT, SubStr(cCompete,3,4) + SubStr(cCompete,1,2) )
		lRet := .T.
	Endif
	RestArea(aArea)
EndIf

If !lPosiciona .Or. lRet
	fCarrTab( @aTab, "S126", Nil, .T., Nil, .T., RHH->RHH_FILIAL )

	If ( nPos := aScan( aTab, { |x| x[2] == RHH->RHH_FILIAL .And. x[5] == RHH->RHH_SINDIC .And. x[6] == RHH->RHH_DTACOR } ) ) > 0
		cDesc := AllTrim( aTab[nPos, 7] )

		//Se possuir o novo campo data efeito acordo leva ele para a tag dtEfAcConv senão leva a data do acordo
		If Len(aTab[nPos]) > 7 .And.  !Empty(aTab[nPos,8])
			dDtEfeito := aTab[nPos, 8]
		Else
			dDtEfeito := aTab[nPos, 6]
		Endif
	EndIf

	If nPos == 0
		If ( nPos := aScan( aTab, { |x| x[2] == Space(FwSizeFilial()) .And. x[5] == RHH->RHH_SINDIC .And. x[6] == RHH->RHH_DTACOR } ) ) > 0
			cDesc := AllTrim( aTab[nPos, 7] )
			//Se possuir o novo campo data efeito acordo leva ele para a tag dtEfAcConv senão leva a data do acordo
			If Len(aTab[nPos]) > 7 .And.  !Empty(aTab[nPos,8])
				dDtEfeito := aTab[nPos, 8]
			Else
				dDtEfeito := aTab[nPos, 6]
			Endif
		EndIf
	EndIf
Endif

Return cDesc

/*/{Protheus.doc} fVldMatriz
Função que verifica a filial que foi configurada como matriz no TAF
@author Allyson
@since 10/07/2018
@version 1.0
@return cMatriz - Código da Matriz
/*/
Function fVldMatriz( cFilEnv, cPeriodo )

Local aAreaSM0		:= SM0->( GetArea() )
Local aMatriz		:= {}
Local cMatriz		:= cFilEnv
Local nFilEmp		:= 0

Default cFilEnv		:= cFilAnt
Default cPeriodo 	:= AnoMes(dDatabase)

If !lMiddleware
	dbSelectArea("SM0")
	dbSetOrder(1)
	If dbSeek( cEmpAnt + cFilEnv )
		aMatriz := TAFGFilMatriz()
		If !Empty(aMatriz)
			cMatriz := aMatriz[2]
		EndIf
	EndIf
Else
	fPosFil( cEmpAnt, cFilEnv )
	If fVld1000( cPeriodo )
		If ( nFilEmp := aScan(aSM0, { |x| x[1] == cEmpAnt .And. X[18] == AllTrim(RJ9->RJ9_NRINSC) }) ) > 0
			cMatriz := aSM0[nFilEmp, 2]
		EndIf
	EndIf
EndIf

RestArea(aAreaSM0)

Return cMatriz

/*/{Protheus.doc} fVerStat
Função que verifica a filial que foi configurada como matriz no TAF
@author Allyson
@since 12/07/2018
@version 1.0
@param nTipo 	 - Tabela a ser verificada (1=C91/2=T3P)
@param cPeriodo	 - Período de busca do registro
@param aFilInTaf - Configuração de integração das filiais
@return cStatus  - Status do registro da C91/T3P, se encontrado
@return cTipo  	 - Tipo do registro
/*/
Function fVerStat( nTipo, cFilEnv, cPeriodo, aFilInTaf, cTipo, cStatNew, cOperNew, cRetfNew, nRecEvt, cRecibAnt, lNovoRJE, cKeyMid, lAdmPubl, cTpInsc, cNrInsc )

Local aAreaC9V	:= {}
Local aIdsC9V	:= {}
Local cAliasC9V	:= GetNextAlias()
Local cFilBkp	:= cFilEnv
Local cFilTAF	:= ""
Local cFilInt	:= ""
Local cStatus	:= "-1"
Local cRecibo	:= ""
Local nCont		:= 0

Local cCodEmp	:= ""

Local cChaveMid	:= ""
Local cMatriz	:= ""
Local cOperEvt	:= ""
Local cRetfEvt	:= ""

Default cTipo		:= "1"
Default cStatNew 	:= "1"
Default cOperNew	:= ""
Default cRetfNew	:= ""
Default nRecEvt 	:= 0
Default cRecibAnt	:= ""
Default lNovoRJE	:= .T.
Default cKeyMid		:= ""
Default lAdmPubl	:= .T.
Default cTpInsc		:= ""
Default cNrInsc		:= ""

If !lMiddleware
	aAreaC9V	:= C9V->( GetArea() )
EndIf

If cTipo == "2"
	cPeriodo := SubStr(cPeriodo, 1, 4) + Space(2)
EndIf

//Busca os ID's da C9V vinculados ao CPF
If !lMiddleware
	If __oSt13 == Nil
		__oSt13 := FWPreparedStatement():New()
		cQrySt := "SELECT C9V_FILIAL, C9V_ID "
		cQrySt += "FROM " + RetSqlName('C9V') + " C9V "
		cQrySt += "WHERE C9V_CPF = ? AND "
		cQrySt += 		"C9V.D_E_L_E_T_ = ' ' "
		cQrySt := ChangeQuery(cQrySt)
		__oSt13:SetQuery(cQrySt)
	EndIf
	__oSt13:SetString(1, SRA->RA_CIC)
	cQrySt := __oSt13:getFixQuery()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cAliasC9V,.T.,.T.)

	While (cAliasC9V)->( !EoF() )
		aAdd( aIdsC9V, { (cAliasC9V)->C9V_FILIAL, (cAliasC9V)->C9V_ID } )
		(cAliasC9V)->( dbSkip() )
	EndDo
	(cAliasC9V)->( dbCloseArea() )
EndIf

//Caso seja multiplo vinculo, procura primeiro o registro na matriz, gravado no CPF
If lMiddleware .Or. (lAglut .And. (SRA->RA_OCORREN $ "05/06/07/08" .Or. nQtdeFol > 1 ) )
	If !lMiddleware
		cFilTAF := fVldMatriz(cFilEnv)
		If nTipo == 1 .And. nOrdC91 > 0
			cFilInt := FTafGetFil( AllTrim( cEmpAnt ) + AllTrim( cFilTAF ) , , "C91", .T.)
			C91->( dbSetOrder(nOrdC91) )
			If C91->( dbSeek( cFilInt + cTipo + cPeriodo + SRA->RA_CIC + Left(SRA->RA_PIS, 11) + "S1200" + "1" ) )
				cStatus := C91->C91_STATUS
				cRecibo := C91->C91_PROTUL
			EndIf
		ElseIf nTipo == 2 .And. nOrdT3P > 0
			cFilInt := FTafGetFil( AllTrim( cEmpAnt ) + AllTrim( cFilEnv ) , , "T3P", .T.)
			T3P->( dbSetOrder(nOrdT3P) )
			If T3P->( dbSeek( cFilInt + "1" + cPeriodo + SRA->RA_CIC + "1" ) )
				cStatus := T3P->T3P_STATUS
				cRecibo := T3P->T3P_PROTUL
			EndIf
		EndIf
	Else
		If nTipo == 1
			cKeyMid		:= cPeriodo + cTipo + SRA->RA_CIC
			cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S1200" + Padr(cKeyMid, fTamRJEKey(), " ") + cPeriodo
		Else
			cKeyMid		:= cPeriodo + "1" + SRA->RA_CIC
			cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S1210" + Padr(cKeyMid, fTamRJEKey(), " ") + cPeriodo
		EndIf
		cStatus 	:= "-1"

		If nQtdeFol > 1
			cMatriz := fVldMatriz(cFilEnv, cPeriodo)
			//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
			GetInfRJE( 2, cChaveMid, @cStatus, @cOperEvt, @cRetfEvt, @nRecEvt, @cRecibo, @cRecibAnt, .T., cMatriz, .T. )
			If cStatus != "-1"
				cFilEnv := cMatriz
			EndIf
		EndIf
		If cStatus == "-1"
			cFilEnv := cFilBkp
			//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
			GetInfRJE( 2, cChaveMid, @cStatus, @cOperEvt, @cRetfEvt, @nRecEvt, @cRecibo, @cRecibAnt, .T., cFilEnv, .T. )
		EndIf

		If cStatus $ "1/3"
			cOperNew 	:= cOperEvt
			cRetfNew	:= cRetfEvt
			cStatNew	:= "1"
			lNovoRJE	:= .F.
		//Evento diferente de exclusão transmitido, irá gerar uma retificação
		ElseIf cStatus == "4"
			cOperNew 	:= "A"
			cRetfNew	:= "2"
			cStatNew	:=  "1"
			lNovoRJE	:= .T.
		//Será tratado como inclusão
		Else
			cOperNew 	:= "I"
			cRetfNew	:= "1"
			cStatNew	:= "1"
			lNovoRJE	:= .T.
		EndIf
		If cRetfNew == "2"
			If cStatus != "4"
				cRecibo 	:= cRecibAnt
			EndIf
		EndIf
	EndIf
EndIf
//Se não encontrar, procura na C91/T3P pelos ID's do funcionario
If !lMiddleware .And. cStatus == "-1"
	If lTemGC .And. lTemEmp
		cCodEmp	:= SubStr(cFilEnv, nIniEmp, nTamEmp)
	EndIf
	For nCont := 1 To Len(aIdsC9V)
		If lTemGC .And. lTemEmp
			If SubStr(aIdsC9V[nCont, 1], nIniEmp, nTamEmp) != cCodEmp
				Loop
			EndIf
		EndIf
		If nTipo == 1
			cFilInt := FTafGetFil( AllTrim( cEmpAnt ) + AllTrim( aIdsC9V[nCont, 1] ) , , "C91", .T.)
			If !fVldRaiz( cFilInt, cFilEnv )
				Loop
			EndIf
			C91->( dbSetOrder(2) )
			If C91->( dbSeek( cFilInt + cTipo + cPeriodo + aIdsC9V[nCont, 2] + "S1200" + "1" ) )
				C9V->( dbSetOrder(2) )
				If C9V->( dbSeek( C91->C91_FILIAL + C91->C91_TRABAL + "1" ) ) .And. C9V->C9V_CPF == SRA->RA_CIC
					cStatus := C91->C91_STATUS
					cRecibo := C91->C91_PROTUL
					Exit
				EndIf
			EndIf
		ElseIf nTipo == 2
			cFilInt := FTafGetFil( AllTrim( cEmpAnt ) + AllTrim( aIdsC9V[nCont, 1] ) , , "T3P", .T.)
			If !fVldRaiz( cFilInt, cFilEnv )
				Loop
			EndIf
			T3P->( dbSetOrder(2) )
			If T3P->( dbSeek( cFilInt + "1" + cPeriodo + aIdsC9V[nCont, 2] + "1" ) )
				C9V->( dbSetOrder(2) )
				If C9V->( dbSeek( T3P->T3P_FILIAL + T3P->T3P_BENEFI + "1" ) ) .And. C9V->C9V_CPF == SRA->RA_CIC
					cStatus := T3P->T3P_STATUS
					cRecibo := T3P->T3P_PROTUL
					Exit
				EndIf
			EndIf
		EndIf
	Next nCont
EndIf

If !lMiddleware
	RestArea( aAreaC9V )
EndIf

Return {cStatus, cRecibo}

/*/{Protheus.doc} fVldRaiz
Função que verifica se a raiz do CNPJ é diferente para pesquisa nas tabelas C91/T3P
@author Allyson
@since 28/03/2019
@version 1.0
@param cFilInt 	 - Filial a ser pesquisa
@param cPeriodo	 - Filial de integração
/*/
Static Function fVldRaiz( cFilInt, cFilEnv )

Local lRet 		:= .T.
Local nPos1 	:= 0
Local nPos2 	:= 0

If cFilInt != cFilEnv
	nPos1	:= aScan( aEstb, { |x| x[1] == AllTrim(cFilInt) } )
	nPos2	:= aScan( aEstb, { |x| x[1] == AllTrim(cFilEnv) } )
	If nPos1 > 0 .And. nPos2 > 0 .And. SubStr(aEstb[nPos1, 2], 1, 8) != SubStr(aEstb[nPos2, 2], 1, 8)
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} fDiasInter
Função responsável por buscar a quantidades de dias trabalhados pelo
funcionário com contrato intermitente
@author  Rafael Reis
@since   24/08/18
@version 1
/*/
//-------------------------------------------------------------------
Static Function fDiasInter(cFil, cMat, cCompete, cOpcTab)
Local cAliasTmp		:= GetNextAlias()
Local cJoinRDxRV	:= FWJoinFilial( "SRD", "SRV" )
Local cJoinRDxV7	:= FWJoinFilial( "SRD", "SV7" )
Local cJoinRCxRV	:= FWJoinFilial( "SRC", "SRV" )
Local cJoinRCxV7	:= FWJoinFilial( "SRC", "SV7" )
Local nQtdDias		:= 0

If __oSt07 == Nil
	__oSt07 := FWPreparedStatement():New()
	cQrySt := "SELECT RD_PD, RD_VALOR, RD_TIPO1, RD_HORAS, RD_CONVOC, RV_CODFOL, V7_HRSDIA "
	cQrySt += "FROM " + RetSqlName('SRD') + " SRD "
	cQrySt += "INNER JOIN " + RetSqlName('SRV') + " SRV ON " + cJoinRDxRV + " AND SRD.RD_PD = SRV.RV_COD "
	cQrySt += "INNER JOIN " + RetSqlName('SV7') + " SV7 ON " + cJoinRDxV7 + " AND SRD.RD_CONVOC = SV7.V7_COD AND SRD.RD_MAT = SV7.V7_MAT "
	cQrySt += "WHERE SRD.RD_FILIAL = ? AND "
	cQrySt += 		"SRD.RD_MAT = ? AND "
	cQrySt += 		"SRD.RD_PERIODO = '" + Substr(cCompete,3,4) + Substr(cCompete,1,2) + "' AND "
	cQrySt += 		"SRV.RV_CODFOL = '0032' AND "
	cQrySt += 		"SRD.D_E_L_E_T_ = ' ' AND "
	cQrySt += 		"SRV.D_E_L_E_T_ = ' ' AND "
	cQrySt += 		"SV7.D_E_L_E_T_ = ' ' "
	If cOpcTab == "1"
		cQrySt += "UNION ALL "
		cQrySt += "SELECT RC_PD, RC_VALOR, RC_TIPO1, RC_HORAS, RC_CONVOC, RV_CODFOL, V7_HRSDIA "
		cQrySt += "FROM " + RetSqlName('SRC') + " SRC "
		cQrySt += "INNER JOIN " + RetSqlName('SRV') + " SRV ON " + cJoinRCxRV + " AND SRC.RC_PD = SRV.RV_COD "
		cQrySt += "INNER JOIN " + RetSqlName('SV7') + " SV7 ON " + cJoinRCxV7 + " AND SRC.RC_CONVOC = SV7.V7_COD AND SRC.RC_MAT = SV7.V7_MAT "
		cQrySt += "WHERE SRC.RC_FILIAL = ? AND "
		cQrySt += 		"SRC.RC_MAT = ? AND "
		cQrySt += 		"SRC.RC_PERIODO = '" + Substr(cCompete,3,4) + Substr(cCompete,1,2) + "' AND "
		cQrySt += 		"SRV.RV_CODFOL = '0032' AND "
		cQrySt += 		"SRC.D_E_L_E_T_ = ' ' AND "
		cQrySt += 		"SRV.D_E_L_E_T_ = ' ' AND "
		cQrySt += 		"SV7.D_E_L_E_T_ = ' ' "
	EndIf
	cQrySt := ChangeQuery(cQrySt)
	__oSt07:SetQuery(cQrySt)
EndIf
__oSt07:SetString(1, cFil)
__oSt07:SetString(2, cMat)
If cOpcTab == "1"
	__oSt07:SetString(3, cFil)
	__oSt07:SetString(4, cMat)
EndIf
cQrySt := __oSt07:getFixQuery()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	nQtdDias += Int((cAliasTmp)->RD_HORAS / (cAliasTmp)->V7_HRSDIA)
	(cAliasTmp)->(DbSkip())
EndDo
(cAliasTmp)->(DbCloseArea())

Return nQtdDias

//-------------------------------------------------------------------
/*/{Protheus.doc} fBuscaConv
Função responsável por buscar o código do e-social das convocações de
um funcionário em determinada competência (Usado no evento S-1200)
@author  Rafael Reis
@since   27/08/18
@version 1
/*/
//-------------------------------------------------------------------
Static Function fBuscaConv(cFil,cMat,cCompete,cCC,cOpcTab)
Local cAliasTmp		:= GetNextAlias()
Local cJoinSRD		:= FWJoinFilial( "SRD", "SV7" )
Local cJoinSRC		:= FWJoinFilial( "SRC", "SV7" )
Local aConvocs		:= {}

If __oSt08 == Nil
	__oSt08 := FWPreparedStatement():New()
	cQrySt := "SELECT DISTINCT RD_CONVOC, V7_CONVC "
	cQrySt += "FROM " + RetSqlName('SRD') + " SRD "
	cQrySt += "INNER JOIN " + RetSqlName('SV7') + " SV7 ON " + cJoinSRD + " AND SRD.RD_CONVOC = SV7.V7_COD AND SRD.RD_MAT = SV7.V7_MAT "
	cQrySt += "WHERE SRD.RD_FILIAL = ? AND "
	cQrySt += 		"SRD.RD_MAT = ? AND "
	cQrySt += 		"SRD.RD_PERIODO = '" + Substr(cCompete,3,4) + Substr(cCompete,1,2) + "' AND "
	cQrySt += 		"SRD.RD_CC = '" + cCC + "' AND "
	cQrySt += 		"SRD.D_E_L_E_T_ = ' ' AND "
	cQrySt += 		"SV7.V7_CONVC <> '" + Space(nTamConvc) + "' AND "
	cQrySt += 		"SV7.D_E_L_E_T_ = ' ' "
	If cOpcTab == "1"
		cQrySt += "UNION ALL "
		cQrySt += "SELECT DISTINCT RC_CONVOC AS RD_CONVOC, V7_CONVC AS V7_CONVC"
		cQrySt += "FROM " + RetSqlName('SRC') + " SRC "
		cQrySt += "INNER JOIN " + RetSqlName('SV7') + " SV7 ON " + cJoinSRC + " AND SRC.RC_CONVOC = SV7.V7_COD AND SRC.RC_MAT = SV7.V7_MAT "
		cQrySt += "WHERE SRC.RC_FILIAL = ? AND "
		cQrySt += 		"SRC.RC_MAT = ? AND "
		cQrySt += 		"SRC.RC_PERIODO = '" + Substr(cCompete,3,4) + Substr(cCompete,1,2) + "' AND "
		cQrySt += 		"SRC.RC_CC = '" + cCC + "' AND "
		cQrySt += 		"SRC.D_E_L_E_T_ = ' ' AND "
		cQrySt += 		"SV7.V7_CONVC <> '" + Space(nTamConvc) + "' AND "
		cQrySt += 		"SV7.D_E_L_E_T_ = ' ' "
	EndIf
	cQrySt := ChangeQuery(cQrySt)
	__oSt08:SetQuery(cQrySt)
EndIf
__oSt08:SetString(1, cFil)
__oSt08:SetString(2, cMat)
If cOpcTab == "1"
	__oSt08:SetString(3, cFil)
	__oSt08:SetString(4, cMat)
EndIf
cQrySt := __oSt08:getFixQuery()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cAliasTmp,.T.,.T.)

While !(cAliasTmp)->(Eof())
	Aadd(aConvocs, Alltrim((cAliasTmp)->V7_CONVC))
	(cAliasTmp)->(DbSkip())
EndDo
(cAliasTmp)->(DbCloseArea())

Return aConvocs

Static function fVrfTrbVnc(cCpf, cTrabSemVinc, dCompete, lOutS2300, cFilFunc, aFilInTaf, lComplTSV, lExiste2300, lAdmPubl, cTpInsc, cNrInsc)

	Local lTrabInter 	:= .F.
	Local lAnytrbVnc 	:= .F.
	Local lCmplemTSV	:= .F.
	Local lReturn		:= .F.
	Local cAliasNSRA 	:= GetNextAlias()
	Local cBkpFil		:= cFilAnt
	Local cCatTSV		:= SuperGetMv( "MV_NTSV", .F., "701|711|712|741|" )
	Local cFilOld		:= ""
	Local cNomTrab	 	:= ""
	Local cNomAux	 	:= ""
	Local cRaizFunc		:= ""
	Local nPosEmp		:= 0
	Local nPosFunc		:= 0
	Local nX			:= 0

	Local cChaveMid	 	:= ""
	Local cStatMid   	:= ""

	//Query para buscar informacoes Trabalhadores
	If __oSt14 == Nil
		__oSt14 := FWPreparedStatement():New()
		cQrySt := "SELECT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_CIC,SRA.RA_CATEFD,SRA.RA_ADMISSA,SRA.RA_DEMISSA,SRA.RA_CODUNIC,SRA.RA_SITFOLH "
		cQrySt += "FROM " + RetSqlName('SRA') + " SRA "
		cQrySt += "WHERE SRA.RA_CIC = ? AND "
		cQrySt += 		"SRA.D_E_L_E_T_ = ' ' "
		cQrySt += "ORDER BY SRA.RA_CATEFD "
		cQrySt := ChangeQuery(cQrySt)
		__oSt14:SetQuery(cQrySt)
	EndIf
	__oSt14:SetString(1, cCpf)
	cQrySt := __oSt14:getFixQuery()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cAliasNSRA,.T.,.T.)

	TCSetField( cAliasNSRA, "RA_ADMISSA", "D", 8, 0 )
	TCSetField( cAliasNSRA, "RA_DEMISSA", "D", 8, 0 )

	If ( nPosFunc := aScan( aSM0, { |x| x[1] + x[2] == cEmpAnt + cFilFunc } ) ) > 0
		cRaizFunc := SubStr(aSM0[nPosFunc, 18], 1, 8)
	EndIf

	WHILE (cAliasNSRA)->(!EOF()) .AND. !lExiste2300
		If (cAliasNSRA)->RA_FILIAL != cFilOld
			cFilOld := (cAliasNSRA)->RA_FILIAL
			If !lMiddleware
				For nX := 1 To Len(aFilInTaf)
					If aScan( aFilInTaf[nX, 3], { |x| x == (cAliasNSRA)->RA_FILIAL } ) > 0
						cFilAnt := aFilInTaf[nX, 2]
						Exit
					EndIf
				Next nX
			Else
				cFilAnt := (cAliasNSRA)->RA_FILIAL
			EndIf
		EndIf
		IF (cAliasNSRA)->RA_CATEFD $ cTrabSemVinc
			If ( nPosEmp := aScan( aSM0, { |x| x[1] + x[2] == cEmpAnt + (cAliasNSRA)->RA_FILIAL } ) ) > 0 .And. cRaizFunc != SubStr(aSM0[nPosEmp, 18], 1, 8)
				(cAliasNSRA)->(dbSkip())
				Loop
			EndIf
			If !lMiddleware
				//Se não houver vínculo, verifica se existe o S-2300
				cStat2  := TAFGetStat("S-2300", AllTrim( (cAliasNSRA)->RA_CIC ) + ";" + AllTrim( (cAliasNSRA)->RA_CATEFD ) + ";" + DTOS( (cAliasNSRA)->RA_ADMISSA),,(cAliasNSRA)->RA_FILIAL, Nil, AnoMes(dCompete), .T.)
			Else
				cCPF 	:= AllTrim( (cAliasNSRA)->RA_CIC ) + AllTrim( (cAliasNSRA)->RA_CATEFD ) + DTOS( (cAliasNSRA)->RA_ADMISSA )
				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2300" + Padr(cCPF, 40, " ")
				cStat2 	:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStat2 )

				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2399" + Padr(cCPF, 40, " ")
				cStatMid 	:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStatMid )
				If cStatMid == "4" .And. !Empty((cAliasNSRA)->RA_DEMISSA) .And. AnoMes(dCompete) > AnoMes((cAliasNSRA)->RA_DEMISSA)
					cStat2 := "-2"
				EndIf
			EndIf
			//Se não houver o S-2300
			IF cStat2 == "-1" .Or. (!lMiddleware .And. cStat2 != "-1" .And. C9V->C9V_NOMEVE == "TAUTO") .Or. cStat2 == "-2"
				//Se a categoria está contida em alguma de TSV e não existe registro desse cpf com categoria de vínculo, deverá preencher o complemento.
				IF (AllTrim((cAliasNSRA)->RA_CATEFD ) $ cCatTSV)
					lComplTSV := .T.
				ENDIF
			Else
				lExiste2300 := .T.
				If (cAliasNSRA)->RA_FILIAL != cFilAnt
					lOutS2300 := .T.
				EndIf
			ENDIF

			IF !lAnytrbVnc
				lCmplemTSV := .T.
			ENDIF
		ELSE
			lAnytrbVnc := .T.

			//Verifica se não existe S-2200
			If !lMiddleware
				IF TAFGetStat( "S-2200", AllTrim((cAliasNSRA)->(RA_CIC)) + ";" + ALLTRIM((cAliasNSRA)->(RA_CODUNIC)), Nil, Nil, Nil, AnoMes(dCompete), .T. ) $ "-1/-2"
					lCmplemTSV := .T.
				ENDIF
			Else
				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2200" + Padr((cAliasNSRA)->RA_CODUNIC, 40, " ")
				cStat2 	:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStat2 )

				cChaveMid	:= cTpInsc + PADR( Iif( !lAdmPubl .And. cTpInsc == "1", SubStr(cNrInsc, 1, 8), cNrInsc), 14) + "S2299" + Padr((cAliasNSRA)->RA_CODUNIC, 40, " ")
				cStatMid 	:= "-1"
				//RJE_TPINSC+RJE_INSCR+RJE_EVENTO+RJE_KEY+RJE_INI
				GetInfRJE( 2, cChaveMid, @cStatMid )
				If cStatMid == "4" .And. !Empty((cAliasNSRA)->RA_DEMISSA) .And. AnoMes(dCompete) > AnoMes((cAliasNSRA)->RA_DEMISSA)
					cStat2 := "-2"
				EndIf
				If cStat2 $ "-1/-2"
					lCmplemTSV := .T.
				EndIf
			EndIf

			//Se houver vínculo, verifica se a CATEFD é igual é 111 para preencher a tag de func. intermitente
			IF (cAliasNSRA)->RA_CATEFD == "111"
				lTrabInter := .T.
				break
			ENDIF
		ENDIF
		(cAliasNSRA)->(dbSkip())
	END

	(cAliasNSRA)->(dbCloseArea())

	//Se não existe S-2300 OU S-2200
	IF lComplTSV .AND. lCmplemTSV .AND. !lExiste2300
		lReturn :=  .T.
	EndIf

	cFilAnt := cBkpFil

return lReturn

/*/{Protheus.doc} fGrauExp
Função que retorna valor para a tag <grauExp>
@author Allyson
@since 14/09/2018
@version 1.0
@return cCod  - Código de grau de exposição
/*/
Static Function fGrauExp()

Local cCod := "1"

If AllTrim(SRA->RA_OCORREN) $ "02#03#04#06#07#08"
	If AllTrim(SRA->RA_OCORREN) $ "02#06"
		cCod := "2"
	ElseIf AllTrim(SRA->RA_OCORREN) $ "03#07"
		cCod := "3"
	Else
		cCod := "4"
	EndIf
EndIf

Return cCod

//-------------------------------------------------------------------
/*/{Protheus.doc} fRetifAfas
Função responspavel por buscar se houve retificação de afastamento
de licensa saúde para acidente de trabalho
@author  Rafael Reis
@since   17/10/2018
@version 1
/*/
//-------------------------------------------------------------------
Static Function fRetifAfas(cFil, cMat, cCompete)
Local aArea	:= GetArea()
Local cAliasTmp		:= GetNextAlias()
Local cFilSR8		:= xFilial('SR8',cFil)
Local aReturn		:= {}

If __oSt15 == Nil
	__oSt15 := FWPreparedStatement():New()
	cQrySt := "SELECT R8_DATAINI, R8_DATAFIM , R8_DATALT, R8_DTER, R8_OBSAFAS "
	cQrySt += "FROM " + RetSqlName('SR8') + " SR8 "
	cQrySt += "WHERE R8_FILIAL = ? AND "
	cQrySt += 		"R8_MAT = ? AND "
	cQrySt += 		"SUBSTRING(R8_DATALT,1,6) = '" + Substr(cCompete,3,4) + Substr(cCompete,1,2) + "' AND "
	cQrySt += 		"SR8.D_E_L_E_T_ = ' ' "
	cQrySt := ChangeQuery(cQrySt)
	__oSt15:SetQuery(cQrySt)
EndIf
__oSt15:SetString(1, cFilSR8)
__oSt15:SetString(2, cMat)
cQrySt := __oSt15:getFixQuery()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cAliasTmp,.T.,.T.)

If (cAliasTmp)->(!Eof())
	aReturn := { SubStr((cAliasTmp)->R8_DATAINI,1,6), Substr((cAliasTmp)->R8_DATAFIM,1,6), (cAliasTmp)->R8_DATALT, (cAliasTmp)->R8_DTER, IF(Empty(Alltrim((cAliasTmp)->R8_OBSAFAS)), 'Conversão de Licença Saúde em Acidente de Trabalho', Alltrim((cAliasTmp)->R8_OBSAFAS) ) }
Endif
(cAliasTmp)->(dbCloseArea())

RestArea(aArea)
Return aReturn


//-------------------------------------------------------------------
/*/{Protheus.doc} fBusAuxDoe
Função responsável por buscar auxílio doença (Verba ID 1420) pago a
funcionário em determinado intervalo
@author  Rafael Reis
@since   17/10/2018
@version 1
/*/
//-------------------------------------------------------------------
Static Function fBusAuxDoe(cFil, cMat, cCompPiso, cCompTeto, cCompete)
Local aArea	:= GetArea()
Local cAliasTmp		:= GetNextAlias()
Local cJoinRDxRV	:= FWJoinFilial( "SRD", "SRV" )
Local aReturn		:= {}
Local cCCAnt	 	:= ""
Local cCCRJ5	 	:= ""

If __oSt16 == Nil
	__oSt16 := FWPreparedStatement():New()
	cQrySt := "SELECT SRD.RD_MAT, SUM(SRD.RD_VALOR) as RD_VALOR, SUM(SRD.RD_HORAS) AS RD_HORAS, SRD.RD_CC, SRD.RD_PERIODO "
	cQrySt += "FROM " + RetSqlName('SRD') + " SRD "
	cQrySt += "JOIN " + RetSqlName('SRV') + " SRV ON " + cJoinRDxRV + " AND SRD.RD_PD = SRV.RV_COD "
	cQrySt += "WHERE SRD.RD_FILIAL = ? AND "
	cQrySt += 		"SRD.RD_MAT = ? AND "
	cQrySt += 		"SRD.RD_PERIODO BETWEEN '" + cCompPiso + "' AND '" + cCompTeto + "' AND "
	cQrySt += 		"SRV.RV_CODFOL = '1420' AND "
	cQrySt += 		"SRD.D_E_L_E_T_ = ' ' AND "
	cQrySt += 		"SRV.D_E_L_E_T_ = ' ' "
	cQrySt += "GROUP BY SRD.RD_MAT, SRD.RD_CC, SRD.RD_PERIODO"
	cQrySt := ChangeQuery(cQrySt)
	__oSt16:SetQuery(cQrySt)
EndIf
__oSt16:SetString(1, cFil)
__oSt16:SetString(2, cMat)
cQrySt := __oSt16:getFixQuery()
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cAliasTmp,.T.,.T.)

While (cAliasTmp)->(!EoF())
	If lVerRJ5
		If cCCAnt != (cAliasTmp)->RD_CC
			cCCAnt := (cAliasTmp)->RD_CC
			cCCRJ5 := ""
			RJ5->( dbSetOrder(4) )//RJ5_FILIAL+RJ5_CC+RJ5_COD+RJ5_INI
			If RJ5->( dbSeek( xFilial("RJ5", cFil) + (cAliasTmp)->RD_CC) )
				While RJ5->( !EoF() ) .And. RJ5->RJ5_FILIAL == xFilial("RJ5", cFil) .And. RJ5->RJ5_CC == (cAliasTmp)->RD_CC
					If SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2) >= RJ5->RJ5_INI
						cCCRJ5 := RJ5->RJ5_COD
					EndIf
					RJ5->( dbSkip() )
				EndDo
			EndIf
		EndIf
	ElseIf !lGeraRat
		cCCRJ5 := SRA->RA_CC
	Else
		cCCRJ5 := (cAliasTmp)->RD_CC
	EndIf

	Aadd(aReturn, { (cAliasTmp)->RD_VALOR, (cAliasTmp)->RD_HORAS, cCCRJ5, (cAliasTmp)->RD_PERIODO, (cAliasTmp)->RD_CC })
	(cAliasTmp)->(DbSkip())
End
(cAliasTmp)->(DbCloseArea())

RestArea(aArea)
Return aReturn


//-------------------------------------------------------------------
/*/{Protheus.doc} fEstabELot
Função responsável por buscar identifcação do estabelecimento e
lotação, retornando nos parâmetros passados por referência ( cTpInscr
, cInscr e codLotacao)
@author  Rafael Reis
@since   17/10/2018
@version 1
/*/
//-------------------------------------------------------------------
Static Function fEstabELot(cFil, cCentroC, cTpInscr, cInscr, codLotacao, cCCOrig, cCompete, cChaveS1005)
Local cFilLocCTT := FWxFilial("CTT", cFil)
Local cFilLocRJ5 := ""
Local cFilTrb	 := ""
Local nPosLot 	 := 0
Local nPosEstb 	 := 0
Local cCEIObra 	 := ""
Local cCAEPF 	 := ""

//Variáveis private aEstb e aCC declaradas no início da Faz1200

If !lVerRJ5
	If !Empty(cCentroC) .AND. Len(aCC) > 0
		nPosLot := aScan(aCC,{|x| x[1] == cFilLocCTT .AND. x[2] == cCentroC })
		If nPosLot > 0
			//CTT->CTT_TPLOT == "01" .And. CTT->CTT_TIPO2 == "4" .And. CTT->CTT_CLASSE == "2"
			If aCC[nPosLot,6] == "01" .And. aCC[nPosLot,3] == "4" .And. aCC[nPosLot,8] == "2"
				cTpInscr	:= aCC[nPosLot,3]
				cInscr		:= aCC[nPosLot,4]
				cChaveS1005	:= xFilial("CTT", SRA->RA_FILIAL)+cInscr
			EndIf
		EndIf
	Endif
Else
	RJ5->( dbSetOrder(5) )//RJ5_FILIAL+RJ5_COD+RJ5_CC+RJ5_INI
	If RJ5->( dbSeek( xFilial("RJ5", cFil) + cCentroC + cCCOrig ) )
		While RJ5->( !EoF() ) .And. RJ5->RJ5_FILIAL == xFilial("RJ5", cFil) .And. RJ5->RJ5_COD == cCentroC .And. RJ5->RJ5_CC == cCCOrig
			If SubStr(cCompete, 3, 4) + SubStr(cCompete, 1, 2) >= RJ5->RJ5_INI
				cTpInscr	:= RJ5->RJ5_TPIO
				cInscr  	:= RJ5->RJ5_NIO
				cChaveS1005	:= xFilial("RJ5", SRA->RA_FILIAL)+cInscr
			EndIf
			RJ5->( dbSkip() )
		EndDo
	EndIf
EndIf

If Empty(cTpInscr) .OR. Empty(cInscr)
	If fBuscaOBRA( cFil, @cCEIObra )
		cTpInscr 	:= "4" // Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
		cInscr 	 	:= cCEIObra // Codigo da inscricao
		cChaveS1005	:= SRA->RA_FILIAL+cInscr
	Elseif fBuscaCAEPF( cFil, @cCAEPF )
		cTpInscr := "3"
		cInscr	 := cCAEPF
		cChaveS1005	:= SRA->RA_FILIAL+cInscr
	Else
		nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(cFil)})
		If nPosEstb > 0
			cTpInscr	:= aEstb[nPosEstb,3]
			cInscr		:= aEstb[nPosEstb,2]
			cChaveS1005	:= SRA->RA_FILIAL+cInscr
		EndIf
	EndIf
Endif

cCentroC := StrTran(cCentroC, "&", "&amp;")

If !lVerRJ5
	cFilTrb		:= cFilLocCTT
Else
	cFilLocRJ5 	:= FWxFilial("RJ5", cFil)
	cFilTrb		:= cFilLocRJ5
EndIf
If !Empty(cFilTrb)
	codLotacao := ( cFilTrb + cCentroC )
Else
	codLotacao	:= cCentroC
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} fVldOpcoes
Função responsável por validar o status do evento com as opções
de geração selecionadas
@author  Rafael Reis
@since   05/11/2018
@params
aCheck - Array com opções selecionadas (GPEM034)
cStatus - Status a ser validado
@return
0 - Nenhum problema encontrado.
1 - Registro não foi sobrescrito.
2 - Registro não foi retificado.
3 - Desprezado pois está aguardando retorno do governo.
@version 1
/*/
//-------------------------------------------------------------------
Function fVldOpcoes(aCheck,cStatus)
Local lCheck06 := aCheck[6]//Sobrescrever status branco ou 0 (não validados ou não transmitidos)
Local lCheck07 := aCheck[7]//Sobrescrever status 1 (inconsistência encontrada pelo TAF)
Local lCheck08 := aCheck[8]//Sobrescrever status 3 (inconsistência encontrada pelo RET)
Local lCheck09 := aCheck[9]//Sobrescrever status 7 (excluído com sucesso no RET)
Local lCheck10 := aCheck[10]//Retificar status 4 (trasmitido e retornado pelo RET)
Local lReturn  := 0

If cStatus $ " /0/1/3/7"
	If !(cStatus $ " /0" .And. lCheck06 .Or. cStatus $ "1" .And. Iif(!lMiddleware, lCheck07, lCheck06) .Or. cStatus $ "3" .And. lCheck08 .Or. cStatus $ "7" .And. lCheck09)
		lReturn := 1
	EndIf
ElseIf cStatus $ "4"
	If !lCheck10
		lReturn := 2
	EndIf
ElseIf cStatus $ "2/6"
	lReturn := 3
EndIf

Return lReturn

/*/{Protheus.doc} fOptSimp()
Função responsável por verificar se a filial é optante pelo Simples através de consulta a tabela S037
@type function
@author allyson.mesashi
@since 10/01/2019
@version 1.0
@param cFilFun		= Filial a ser pesquisada
@param cCompete 	= Competencia ser pesquisada
@return cSimples, Caracter, 1=Optante do simples;2=Não optante
/*/
Static Function fOptSimp(cFilFun, cCompete)

Local cSimples	:= ""
Local dDataRef  := cToD( "01/" + SubStr( cCompete, 1, 2 ) + "/" + SubStr( cCompete, 3, 4 ) )
Local lAchou	:= .F.
Local nPosTab	:= 0

If Empty(aTabS037)
	fCarrTab( @aTabS037, "S037", dDataRef, .T. )
EndIf

//--Verifica se Existe a Tabela Cadastrada
If ( nPosTab := Ascan(aTabS037,{ |x| x[2] == cFilFun .And. x[3] == MesAno(dDataRef) })) > 0
	lAchou := .T.
ElseIf ( nPosTab := Ascan(aTabS037,{ |x| x[2] == Space(FwGetTamFilial).And. x[3] == MesAno(dDataRef) })) > 0
	lAchou := .T.
Elseif ( nPosTab := Ascan(aTabS037,{ |x| x[2] == cFilFun .And. x[3] == Space(6) })) > 0
	lAchou := .T.
Elseif ( nPosTab := Ascan(aTabS037,{ |x| x[2] == Space(FwGetTamFilial) .And. x[3] == Space(6) })) > 0
	lAchou := .T.
EndIf

If lAchou
	cSimples := aTabS037[nPosTab, 11]
EndIf

Return cSimples

/*/{Protheus.doc} fCriaTmp()
Função que aglutina as verbas do alias cSRDAUT para o alias cSRDAlias
@type function
@author allyson.mesashi
@since 17/01/2019
@version 1.0
@param cSRDAlias	= Alias da tabela temporária principal
@param cSRDAut		= Alias da tabela temporária auxiliar
/*/
Static Function fCriaTmp(cSRDAlias, cSRDAut)
Local aColumns	 := {}
Local lNovo		 := .F.

aAdd( aColumns, { "RD_FILIAL"	,"C",FwGetTamFilial,0 })
aAdd( aColumns, { "RD_MAT"		,"C",nTamMat,0})
aAdd( aColumns, { "RD_DATARQ"	,"C",6,0})
aAdd( aColumns, { "RD_CC"		,"C",nTamCC,})
aAdd( aColumns, { "RD_PD"		,"C",nTamVb,0})
aAdd( aColumns, { "RD_PERIODO"	,"C",6,0})
aAdd( aColumns, { "RD_ROTEIR"	,"C",nTamRot,0})
aAdd( aColumns, { "RD_HORAS"	,"N",nTamHor,nDecHor})
aAdd( aColumns, { "RD_VALOR"	,"N",nTamVal,nDecVal})
aAdd( aColumns, { "RD_DATPGT"	,"C",8,0})
aAdd( aColumns, { "RECNO"		,"N",200,0})
aAdd( aColumns, { "TAB"			,"C",3,0})
aAdd( aColumns, { "RD_SEMANA"	, "C", 2, 0})

oTmpTable := FWTemporaryTable():New(cSRDAlias)
oTmpTable:SetFields( aColumns )
oTmpTable:AddIndex( "IND", { "RD_FILIAL", "RD_MAT", "RD_PERIODO", "RD_CC", "RD_PD", "RD_ROTEIR" } )
oTmpTable:Create()

While (cSRDAut)->(!Eof())
	lNovo	:= (cSRDAlias)->( !dbSeek( (cSRDAut)->RD_FILIAL+(cSRDAut)->RD_MAT+(cSRDAut)->RD_PERIODO+(cSRDAut)->RD_CC+(cSRDAut)->RD_PD+(cSRDAut)->RD_ROTEIR ) )
	If RecLock(cSRDAlias, lNovo)
		If lNovo
			(cSRDAlias)->RD_FILIAL 	:= (cSRDAut)->RD_FILIAL
			(cSRDAlias)->RD_MAT 	:= (cSRDAut)->RD_MAT
			(cSRDAlias)->RD_DATARQ 	:= (cSRDAut)->RD_DATARQ
			(cSRDAlias)->RD_CC		:= (cSRDAut)->RD_CC
			(cSRDAlias)->RD_PD		:= (cSRDAut)->RD_PD
			(cSRDAlias)->RD_PERIODO	:= (cSRDAut)->RD_PERIODO
			(cSRDAlias)->RD_ROTEIR	:= (cSRDAut)->RD_ROTEIR
			(cSRDAlias)->RD_DATPGT	:= (cSRDAut)->RD_DATPGT
			(cSRDAlias)->RECNO		:= (cSRDAut)->RECNO
			(cSRDAlias)->TAB		:= (cSRDAut)->TAB
			(cSRDAlias)->RD_SEMANA	:= (cSRDAut)->RD_SEMANA
		EndIf
		(cSRDAlias)->RD_HORAS	+= (cSRDAut)->RD_HORAS
		(cSRDAlias)->RD_VALOR	+= (cSRDAut)->RD_VALOR

		(cSRDAlias)->(MsUnLock())
	EndIf
	(cSRDAut)->(DbSkip())
EndDo

(cSRDAut)->( dbCloseArea() )
(cSRDAlias)->( dbGoTop() )

Return

/*/{Protheus.doc} fVerRJ5A()
Função que verifica o relacionamento da tabela RJ5 e utiliza o centro de custo informado em RJ5_COD
A troca é efetuada manualmente pois cada centro de custo pode ter um relacionamento diferente, com
início de validade diferente, o que impossibilita o "Inner Join" na query dos lançamentos
@type function
@author allyson.mesashi
@since 03/04/2019
@version 1.0
@param cSRDAlias	= Alias da tabela temporária principal
@param cSRDRJ5		= Alias da tabela temporária auxiliar
@param cPeriod		= Período para verificação da validade
@param lRJ5Ok		= Flag de cadastro do relacionamento na RJ5
@param aErrosRJ5	= Array com os centros de custo que não foram encontrados
/*/
Static Function fVerRJ5A(cSRDAlias, cSRDRJ5, cPeriod, lRJ5Ok, aErrosRJ5)
	Local aColumns	 := {}
	Local cKeyAux	 := ""
	Local cCCAnt	 := ""
	Local cCCRJ5	 := ""
	Local lNovo		 := .F.

	aAdd( aColumns, { "RD_FILIAL"	,"C",FwGetTamFilial,0 })
	aAdd( aColumns, { "RD_MAT"		,"C",nTamMat,0})
	aAdd( aColumns, { "RD_DATARQ"	,"C",6,0})
	aAdd( aColumns, { "RD_CC"		,"C",nTamCC,0})
	aAdd( aColumns, { "RD_PD"		,"C",nTamVb,0})
	aAdd( aColumns, { "RD_PERIODO"	,"C",6,0})
	aAdd( aColumns, { "RD_ROTEIR"	,"C",nTamRot,0})
	aAdd( aColumns, { "RD_HORAS"	,"N",nTamHor,nDecHor})
	aAdd( aColumns, { "RD_VALOR"	,"N",nTamVal,nDecVal})
	aAdd( aColumns, { "RD_DATPGT"	,"C",8,0})
	aAdd( aColumns, { "RECNO"		,"N",200,0})
	aAdd( aColumns, { "TAB"			,"C",3,0})
	aAdd( aColumns, { "RD_CCBKP"	,"C",nTamCC,0})

	//Cria uma tabela temporária auxiliar
	oTmpTabRJ := FWTemporaryTable():New(cSRDRJ5)
	oTmpTabRJ:SetFields( aColumns )
	oTmpTabRJ:AddIndex( "IND", { "RD_FILIAL", "RD_MAT", "RD_PERIODO", "RD_CC", "RD_PD", "RD_ROTEIR" } )
	oTmpTabRJ:Create()

	//Percorre o resultado da query da SRD/SRC e verifica o relacionamento na RJ5, efetuando troca do RD_CC por RJ5_COD
	//gravando o resultado na tabela temporária auxiliar
	While (cSRDAlias)->(!Eof())
		lNovo	:= (cSRDRJ5)->( !dbSeek( (cSRDAlias)->RD_FILIAL+(cSRDAlias)->RD_MAT+(cSRDAlias)->RD_PERIODO+(cSRDAlias)->RD_CC+(cSRDAlias)->RD_PD+(cSRDAlias)->RD_ROTEIR ) )
		If RecLock(cSRDRJ5, lNovo)
			If lNovo
				(cSRDRJ5)->RD_FILIAL 	:= (cSRDAlias)->RD_FILIAL
				(cSRDRJ5)->RD_MAT 		:= (cSRDAlias)->RD_MAT
				(cSRDRJ5)->RD_DATARQ 	:= (cSRDAlias)->RD_DATARQ

				If cCCAnt != (cSRDAlias)->RD_CC
					cCCAnt := (cSRDAlias)->RD_CC
					cCCRJ5 := ""
					RJ5->( dbSetOrder(4) )//RJ5_FILIAL+RJ5_CC+RJ5_COD+RJ5_INI
					If RJ5->( dbSeek( xFilial("RJ5", (cSRDAlias)->RD_FILIAL) + (cSRDAlias)->RD_CC) )
						While RJ5->( !EoF() ) .And. RJ5->RJ5_FILIAL == xFilial("RJ5", (cSRDAlias)->RD_FILIAL) .And. RJ5->RJ5_CC == (cSRDAlias)->RD_CC
							If cPeriod >= RJ5->RJ5_INI
								cCCRJ5 := RJ5->RJ5_COD
							EndIf
							RJ5->( dbSkip() )
						EndDo
					EndIf
					If Empty(cCCRJ5)
						lRJ5Ok 	:= .F.
						If aScan(aErrosRJ5, { |x| x == cCCAnt }) == 0
							aAdd( aErrosRJ5, cCCAnt )
						EndIf
					EndIf
				EndIf

				(cSRDRJ5)->RD_CC 		:= cCCRJ5
				(cSRDRJ5)->RD_PD		:= (cSRDAlias)->RD_PD
				(cSRDRJ5)->RD_PERIODO	:= (cSRDAlias)->RD_PERIODO
				(cSRDRJ5)->RD_ROTEIR	:= (cSRDAlias)->RD_ROTEIR
				(cSRDRJ5)->RD_DATPGT	:= (cSRDAlias)->RD_DATPGT
				(cSRDRJ5)->RECNO		:= (cSRDAlias)->RECNO
				(cSRDRJ5)->TAB			:= (cSRDAlias)->TAB
				(cSRDRJ5)->RD_CCBKP		:= cCCAnt
			EndIf
			(cSRDRJ5)->RD_HORAS		+= (cSRDAlias)->RD_HORAS
			(cSRDRJ5)->RD_VALOR		+= (cSRDAlias)->RD_VALOR

			(cSRDRJ5)->(MsUnlock())
		EndIf
		(cSRDAlias)->(DbSkip())
	EndDo

	(cSRDAlias)->( dbCloseArea() )
	(cSRDRJ5)->( dbGoTop() )

	//Cria uma tabela temporária com o mesmo alias da query da SRD/SRC
	oTmpTable := FWTemporaryTable():New(cSRDAlias)
	oTmpTable:SetFields( aColumns )
	oTmpTable:AddIndex( "IND", { "RD_FILIAL", "RD_MAT", "RD_PERIODO", "RD_CC", "RD_PD", "RD_ROTEIR" } )
	oTmpTable:Create()

	//Percorre a tabela temporário auxiliar gravando o resultado na tabela temporária com o mesmo alias da query da SRD/SRC
	While (cSRDRJ5)->(!Eof())
		lNovo	:= (cSRDAlias)->( !dbSeek( (cSRDRJ5)->RD_FILIAL+(cSRDRJ5)->RD_MAT+(cSRDRJ5)->RD_PERIODO+(cSRDRJ5)->RD_CC+(cSRDRJ5)->RD_PD+(cSRDRJ5)->RD_ROTEIR ) )
		If RecLock(cSRDAlias, lNovo)
			If lNovo
				(cSRDAlias)->RD_FILIAL 	:= (cSRDRJ5)->RD_FILIAL
				(cSRDAlias)->RD_MAT 	:= (cSRDRJ5)->RD_MAT
				(cSRDAlias)->RD_DATARQ 	:= (cSRDRJ5)->RD_DATARQ
				(cSRDAlias)->RD_CC		:= (cSRDRJ5)->RD_CC
				(cSRDAlias)->RD_PD		:= (cSRDRJ5)->RD_PD
				(cSRDAlias)->RD_PERIODO	:= (cSRDRJ5)->RD_PERIODO
				(cSRDAlias)->RD_ROTEIR	:= (cSRDRJ5)->RD_ROTEIR
				(cSRDAlias)->RD_DATPGT	:= (cSRDRJ5)->RD_DATPGT
				(cSRDAlias)->RECNO		:= (cSRDRJ5)->RECNO
				(cSRDAlias)->TAB		:= (cSRDRJ5)->TAB
				(cSRDAlias)->RD_CCBKP	:= (cSRDRJ5)->RD_CCBKP
			EndIf
			(cSRDAlias)->RD_HORAS	+= (cSRDRJ5)->RD_HORAS
			(cSRDAlias)->RD_VALOR	+= (cSRDRJ5)->RD_VALOR

			(cSRDAlias)->(MsUnlock())
		EndIf
		(cSRDRJ5)->(DbSkip())
	EndDo

	(cSRDAlias)->( dbGoTop() )

Return

/*/{Protheus.doc} fVerRJ5B()
Função que verifica o relacionamento da tabela RJ5 e utiliza o centro de custo informado em RJ5_COD
A troca é efetuada manualmente pois cada centro de custo pode ter um relacionamento diferente, com
início de validade diferente, o que impossibilita o "Inner Join" na query dos lançamentos
@type function
@author allyson.mesashi
@since 03/04/2019
@version 1.0
@param cRHHAlias	= Alias da tabela temporária principal
@param cRHHRJ5		= Alias da tabela temporária auxiliar
@param cPeriod		= Período para verificação da validade
@param lRJ5Ok		= Flag de cadastro do relacionamento na RJ5
@param aErrosRJ5	= Array com os centros de custo que não foram encontrados
/*/
Static Function fVerRJ5B(cRHHAlias, cRHHRJ5, cPeriod, lRJ5Ok, aErrosRJ5)
	Local aColumns	 := {}
	Local cKeyAux	 := ""
	Local cCCAnt	 := ""
	Local cCCRJ5	 := ""
	Local lNovo		 := .F.

	aAdd( aColumns, { "RHH_FILIAL"	,"C",FwGetTamFilial,0 })
	aAdd( aColumns, { "RHH_MAT"		,"C",nTamMat,0})
	aAdd( aColumns, { "RHH_MESANO"	,"C",6,0})
	aAdd( aColumns, { "RHH_DATA"	,"C",6,})
	aAdd( aColumns, { "RHH_VB"		,"C",nTamVb,0})
	aAdd( aColumns, { "RHH_CC"		,"C",nTamCC,0})
	aAdd( aColumns, { "RHH_VALOR"	,"N",nTamVal,nDecVal})
	aAdd( aColumns, { "RHH_CCBKP"	,"C",nTamCC,0})

	//Cria uma tabela temporária auxiliar
	oTmpTabRH := FWTemporaryTable():New(cRHHRJ5)
	oTmpTabRH:SetFields( aColumns )
	oTmpTabRH:AddIndex( "IND", { "RHH_FILIAL", "RHH_MAT", "RHH_MESANO", "RHH_DATA", "RHH_CC", "RHH_VB" } )
	oTmpTabRH:Create()

	//Percorre o resultado da query da SRD/SRC e verifica o relacionamento na RJ5, efetuando troca do RD_CC por RJ5_COD
	//gravando o resultado na tabela temporária auxiliar
	While (cRHHAlias)->(!Eof())
		lNovo	:= (cRHHRJ5)->( !dbSeek( (cRHHAlias)->RHH_FILIAL+(cRHHAlias)->RHH_MAT+(cRHHAlias)->RHH_MESANO+(cRHHAlias)->RHH_DATA+(cRHHAlias)->RHH_CC+(cRHHAlias)->RHH_VB ) )
		If RecLock(cRHHRJ5, lNovo)
			If lNovo
				(cRHHRJ5)->RHH_FILIAL 	:= (cRHHAlias)->RHH_FILIAL
				(cRHHRJ5)->RHH_MAT 		:= (cRHHAlias)->RHH_MAT
				(cRHHRJ5)->RHH_MESANO 	:= (cRHHAlias)->RHH_MESANO
				(cRHHRJ5)->RHH_DATA 	:= (cRHHAlias)->RHH_DATA
				(cRHHRJ5)->RHH_VB 		:= (cRHHAlias)->RHH_VB

				If cCCAnt != (cRHHAlias)->RHH_CC
					cCCAnt := (cRHHAlias)->RHH_CC
					cCCRJ5 := ""
					RJ5->( dbSetOrder(4) )//RJ5_FILIAL+RJ5_CC+RJ5_COD+RJ5_INI
					If RJ5->( dbSeek( xFilial("RJ5", (cRHHAlias)->RHH_FILIAL) + (cRHHAlias)->RHH_CC) )
						While RJ5->( !EoF() ) .And. RJ5->RJ5_FILIAL == xFilial("RJ5", (cRHHAlias)->RHH_FILIAL) .And. RJ5->RJ5_CC == (cRHHAlias)->RHH_CC
							If cPeriod >= RJ5->RJ5_INI
								cCCRJ5 := RJ5->RJ5_COD
							EndIf
							RJ5->( dbSkip() )
						EndDo
					EndIf
					If Empty(cCCRJ5)
						lRJ5Ok 	:= .F.
						If aScan(aErrosRJ5, { |x| x == cCCAnt }) == 0
							aAdd( aErrosRJ5, cCCAnt )
						EndIf
					EndIf
				EndIf

				(cRHHRJ5)->RHH_CC 		:= cCCRJ5
				(cRHHRJ5)->RHH_CCBKP	:= cCCAnt
			EndIf
			(cRHHRJ5)->RHH_VALOR	+= (cRHHAlias)->RHH_VALOR

			(cRHHRJ5)->(MsUnlock())
		EndIf
		(cRHHAlias)->(DbSkip())
	EndDo

	(cRHHAlias)->( dbCloseArea() )
	(cRHHRJ5)->( dbGoTop() )

	//Cria uma tabela temporária com o mesmo alias da query da SRD/SRC
	oTmpTabl2 := FWTemporaryTable():New(cRHHAlias)
	oTmpTabl2:SetFields( aColumns )
	oTmpTabl2:AddIndex( "IND", { "RHH_FILIAL", "RHH_MAT", "RHH_MESANO", "RHH_DATA", "RHH_CC", "RHH_VB" } )
	oTmpTabl2:Create()

	//Percorre a tabela temporário auxiliar gravando o resultado na tabela temporária com o mesmo alias da query da SRD/SRC
	While (cRHHRJ5)->(!Eof())
		lNovo	:= (cRHHAlias)->( !dbSeek( (cRHHRJ5)->RHH_FILIAL+(cRHHRJ5)->RHH_MAT+(cRHHRJ5)->RHH_MESANO+(cRHHRJ5)->RHH_DATA+(cRHHRJ5)->RHH_CC+(cRHHRJ5)->RHH_VB ) )
		If RecLock(cRHHAlias, lNovo)
			If lNovo
				(cRHHAlias)->RHH_FILIAL := (cRHHRJ5)->RHH_FILIAL
				(cRHHAlias)->RHH_MAT 	:= (cRHHRJ5)->RHH_MAT
				(cRHHAlias)->RHH_MESANO := (cRHHRJ5)->RHH_MESANO
				(cRHHAlias)->RHH_DATA	:= (cRHHRJ5)->RHH_DATA
				(cRHHAlias)->RHH_VB		:= (cRHHRJ5)->RHH_VB
				(cRHHAlias)->RHH_CC		:= (cRHHRJ5)->RHH_CC
				(cRHHAlias)->RHH_CCBKP	:= (cRHHRJ5)->RHH_CCBKP
			EndIf
			(cRHHAlias)->RHH_VALOR	+= (cRHHRJ5)->RHH_VALOR

			(cRHHAlias)->(MsUnlock())
		EndIf
		(cRHHRJ5)->(DbSkip())
	EndDo

	(cRHHAlias)->( dbGoTop() )

Return

/*/{Protheus.doc} fGerRatA()
Função que substitui o centro de custo do movimento pelo centro de custo do cadastro
@type function
@author allyson.mesashi
@since 25/07/2019
@version 1.0
@param cSRDAlias	= Alias da tabela temporária principal
@param cSRDRJ5		= Alias da tabela temporária auxiliar
@param cPeriod		= Período para verificação da validade
/*/
Static Function fGerRatA(cSRDAlias, cSRDRJ5, cPeriod)
	Local aColumns	 := {}
	Local cCCAnt	 := ""
	Local cCCRA	 	 := ""
	Local lNovo		 := .F.

	aAdd( aColumns, { "RD_FILIAL"	,"C",FwGetTamFilial,0 })
	aAdd( aColumns, { "RD_MAT"		,"C",nTamMat,0})
	aAdd( aColumns, { "RD_DATARQ"	,"C",6,0})
	aAdd( aColumns, { "RD_CC"		,"C",nTamCC,0})
	aAdd( aColumns, { "RD_PD"		,"C",nTamVb,0})
	aAdd( aColumns, { "RD_PERIODO"	,"C",6,0})
	aAdd( aColumns, { "RD_ROTEIR"	,"C",nTamRot,0})
	aAdd( aColumns, { "RD_HORAS"	,"N",nTamHor,nDecHor})
	aAdd( aColumns, { "RD_VALOR"	,"N",nTamVal,nDecVal})
	aAdd( aColumns, { "RD_DATPGT"	,"C",8,0})
	aAdd( aColumns, { "RECNO"		,"N",200,0})
	aAdd( aColumns, { "TAB"			,"C",3,0})
	aAdd( aColumns, { "RD_CCBKP"	,"C",nTamCC,0})

	//Cria uma tabela temporária auxiliar
	oTmpTabRJ := FWTemporaryTable():New(cSRDRJ5)
	oTmpTabRJ:SetFields( aColumns )
	oTmpTabRJ:AddIndex( "IND", { "RD_FILIAL", "RD_MAT", "RD_PERIODO", "RD_CC", "RD_PD", "RD_ROTEIR" } )
	oTmpTabRJ:Create()

	//Percorre o resultado da query da SRD/SRC e verifica o relacionamento na RJ5, efetuando troca do RD_CC por RJ5_COD
	//gravando o resultado na tabela temporária auxiliar
	While (cSRDAlias)->(!Eof())
		lNovo	:= (cSRDRJ5)->( !dbSeek( (cSRDAlias)->RD_FILIAL+(cSRDAlias)->RD_MAT+(cSRDAlias)->RD_PERIODO+(cSRDAlias)->RD_CC+(cSRDAlias)->RD_PD+(cSRDAlias)->RD_ROTEIR ) )
		If RecLock(cSRDRJ5, lNovo)
			If lNovo
				(cSRDRJ5)->RD_FILIAL 	:= (cSRDAlias)->RD_FILIAL
				(cSRDRJ5)->RD_MAT 		:= (cSRDAlias)->RD_MAT
				(cSRDRJ5)->RD_DATARQ 	:= (cSRDAlias)->RD_DATARQ

				If cCCAnt != (cSRDAlias)->RD_CC
					cCCAnt := (cSRDAlias)->RD_CC
					cCCRA  := SRA->RA_CC
				EndIf

				(cSRDRJ5)->RD_CC 		:= cCCRA
				(cSRDRJ5)->RD_PD		:= (cSRDAlias)->RD_PD
				(cSRDRJ5)->RD_PERIODO	:= (cSRDAlias)->RD_PERIODO
				(cSRDRJ5)->RD_ROTEIR	:= (cSRDAlias)->RD_ROTEIR
				(cSRDRJ5)->RD_DATPGT	:= (cSRDAlias)->RD_DATPGT
				(cSRDRJ5)->RECNO		:= (cSRDAlias)->RECNO
				(cSRDRJ5)->TAB			:= (cSRDAlias)->TAB
				(cSRDRJ5)->RD_CCBKP		:= cCCAnt
			EndIf
			(cSRDRJ5)->RD_HORAS		+= (cSRDAlias)->RD_HORAS
			(cSRDRJ5)->RD_VALOR		+= (cSRDAlias)->RD_VALOR

			(cSRDRJ5)->(MsUnlock())
		EndIf
		(cSRDAlias)->(DbSkip())
	EndDo

	(cSRDAlias)->( dbCloseArea() )
	(cSRDRJ5)->( dbGoTop() )

	//Cria uma tabela temporária com o mesmo alias da query da SRD/SRC
	oTmpTable := FWTemporaryTable():New(cSRDAlias)
	oTmpTable:SetFields( aColumns )
	oTmpTable:AddIndex( "IND", { "RD_FILIAL", "RD_MAT", "RD_PERIODO", "RD_CC", "RD_PD", "RD_ROTEIR" } )
	oTmpTable:Create()

	//Percorre a tabela temporário auxiliar gravando o resultado na tabela temporária com o mesmo alias da query da SRD/SRC
	While (cSRDRJ5)->(!Eof())
		lNovo	:= (cSRDAlias)->( !dbSeek( (cSRDRJ5)->RD_FILIAL+(cSRDRJ5)->RD_MAT+(cSRDRJ5)->RD_PERIODO+(cSRDRJ5)->RD_CC+(cSRDRJ5)->RD_PD+(cSRDRJ5)->RD_ROTEIR ) )
		If RecLock(cSRDAlias, lNovo)
			If lNovo
				(cSRDAlias)->RD_FILIAL 	:= (cSRDRJ5)->RD_FILIAL
				(cSRDAlias)->RD_MAT 	:= (cSRDRJ5)->RD_MAT
				(cSRDAlias)->RD_DATARQ 	:= (cSRDRJ5)->RD_DATARQ
				(cSRDAlias)->RD_CC		:= (cSRDRJ5)->RD_CC
				(cSRDAlias)->RD_PD		:= (cSRDRJ5)->RD_PD
				(cSRDAlias)->RD_PERIODO	:= (cSRDRJ5)->RD_PERIODO
				(cSRDAlias)->RD_ROTEIR	:= (cSRDRJ5)->RD_ROTEIR
				(cSRDAlias)->RD_DATPGT	:= (cSRDRJ5)->RD_DATPGT
				(cSRDAlias)->RECNO		:= (cSRDRJ5)->RECNO
				(cSRDAlias)->TAB		:= (cSRDRJ5)->TAB
				(cSRDAlias)->RD_CCBKP	:= (cSRDRJ5)->RD_CCBKP
			EndIf
			(cSRDAlias)->RD_HORAS	+= (cSRDRJ5)->RD_HORAS
			(cSRDAlias)->RD_VALOR	+= (cSRDRJ5)->RD_VALOR

			(cSRDAlias)->(MsUnlock())
		EndIf
		(cSRDRJ5)->(DbSkip())
	EndDo

	(cSRDAlias)->( dbGoTop() )

Return

/*/{Protheus.doc} fGerRatB()
Função que substitui o centro de custo do movimento pelo centro de custo do cadastro
@type function
@author allyson.mesashi
@since 25/07/2019
@version 1.0
@param cRHHAlias	= Alias da tabela temporária principal
@param cRHHRJ5		= Alias da tabela temporária auxiliar
@param cPeriod		= Período para verificação da validade
@param lRJ5Ok		= Flag de cadastro do relacionamento na RJ5
@param aErrosRJ5	= Array com os centros de custo que não foram encontrados
/*/
Static Function fGerRatB(cRHHAlias, cRHHRJ5, cPeriod)
	Local aColumns	 := {}
	Local cCCAnt	 := ""
	Local cCCRA	 	 := ""
	Local lNovo		 := .F.

	aAdd( aColumns, { "RHH_FILIAL"	,"C",FwGetTamFilial,0 })
	aAdd( aColumns, { "RHH_MAT"		,"C",nTamMat,0})
	aAdd( aColumns, { "RHH_MESANO"	,"C",6,0})
	aAdd( aColumns, { "RHH_DATA"	,"C",6,})
	aAdd( aColumns, { "RHH_VB"		,"C",nTamVb,0})
	aAdd( aColumns, { "RHH_CC"		,"C",nTamCC,0})
	aAdd( aColumns, { "RHH_VALOR"	,"N",nTamVal,nDecVal})
	aAdd( aColumns, { "RHH_CCBKP"	,"C",nTamCC,0})

	//Cria uma tabela temporária auxiliar
	oTmpTabRH := FWTemporaryTable():New(cRHHRJ5)
	oTmpTabRH:SetFields( aColumns )
	oTmpTabRH:AddIndex( "IND", { "RHH_FILIAL", "RHH_MAT", "RHH_MESANO", "RHH_DATA", "RHH_CC", "RHH_VB" } )
	oTmpTabRH:Create()

	//Percorre o resultado da query da SRD/SRC e verifica o relacionamento na RJ5, efetuando troca do RD_CC por RJ5_COD
	//gravando o resultado na tabela temporária auxiliar
	While (cRHHAlias)->(!Eof())
		lNovo	:= (cRHHRJ5)->( !dbSeek( (cRHHAlias)->RHH_FILIAL+(cRHHAlias)->RHH_MAT+(cRHHAlias)->RHH_MESANO+(cRHHAlias)->RHH_DATA+(cRHHAlias)->RHH_CC+(cRHHAlias)->RHH_VB ) )
		If RecLock(cRHHRJ5, lNovo)
			If lNovo
				(cRHHRJ5)->RHH_FILIAL 	:= (cRHHAlias)->RHH_FILIAL
				(cRHHRJ5)->RHH_MAT 		:= (cRHHAlias)->RHH_MAT
				(cRHHRJ5)->RHH_MESANO 	:= (cRHHAlias)->RHH_MESANO
				(cRHHRJ5)->RHH_DATA 	:= (cRHHAlias)->RHH_DATA
				(cRHHRJ5)->RHH_VB 		:= (cRHHAlias)->RHH_VB

				If cCCAnt != (cRHHAlias)->RHH_CC
					cCCAnt := (cRHHAlias)->RHH_CC
					cCCRA  := SRA->RA_CC
				EndIf

				(cRHHRJ5)->RHH_CC 		:= cCCRA
				(cRHHRJ5)->RHH_CCBKP	:= cCCAnt
			EndIf
			(cRHHRJ5)->RHH_VALOR	+= (cRHHAlias)->RHH_VALOR

			(cRHHRJ5)->(MsUnlock())
		EndIf
		(cRHHAlias)->(DbSkip())
	EndDo

	(cRHHAlias)->( dbCloseArea() )
	(cRHHRJ5)->( dbGoTop() )

	//Cria uma tabela temporária com o mesmo alias da query da SRD/SRC
	oTmpTabl2 := FWTemporaryTable():New(cRHHAlias)
	oTmpTabl2:SetFields( aColumns )
	oTmpTabl2:AddIndex( "IND", { "RHH_FILIAL", "RHH_MAT", "RHH_MESANO", "RHH_DATA", "RHH_CC", "RHH_VB" } )
	oTmpTabl2:Create()

	//Percorre a tabela temporário auxiliar gravando o resultado na tabela temporária com o mesmo alias da query da SRD/SRC
	While (cRHHRJ5)->(!Eof())
		lNovo	:= (cRHHAlias)->( !dbSeek( (cRHHRJ5)->RHH_FILIAL+(cRHHRJ5)->RHH_MAT+(cRHHRJ5)->RHH_MESANO+(cRHHRJ5)->RHH_DATA+(cRHHRJ5)->RHH_CC+(cRHHRJ5)->RHH_VB ) )
		If RecLock(cRHHAlias, lNovo)
			If lNovo
				(cRHHAlias)->RHH_FILIAL := (cRHHRJ5)->RHH_FILIAL
				(cRHHAlias)->RHH_MAT 	:= (cRHHRJ5)->RHH_MAT
				(cRHHAlias)->RHH_MESANO := (cRHHRJ5)->RHH_MESANO
				(cRHHAlias)->RHH_DATA	:= (cRHHRJ5)->RHH_DATA
				(cRHHAlias)->RHH_VB		:= (cRHHRJ5)->RHH_VB
				(cRHHAlias)->RHH_CC		:= (cRHHRJ5)->RHH_CC
				(cRHHAlias)->RHH_CCBKP	:= (cRHHRJ5)->RHH_CCBKP
			EndIf
			(cRHHAlias)->RHH_VALOR	+= (cRHHRJ5)->RHH_VALOR

			(cRHHAlias)->(MsUnlock())
		EndIf
		(cRHHRJ5)->(DbSkip())
	EndDo

	(cRHHAlias)->( dbGoTop() )

Return

/*/{Protheus.doc} fGerRes()
Função que gera as verbas da rescisão complementar
@type function
@author allyson.mesashi
@since 07/02/2019
@version 1.0
@param cSRDAlias	= Alias da tabela temporária principal
@param dDtGerar		= Data de Geração da Rescisão
/*/
Static Function fGerRes(cSRDAlias, dDtGerar, cPeriod, lRJ5Ok, aErrosRJ5)
Local aColumns	 := {}
Local lNovo		 := .F.
Local cCCAnt	 := ""
Local cCCRJ5	 := ""
Local cRot 		 := If(SRA->RA_CATFUNC $ "P*A", fGetCalcRot("9"), fGetRotOrdinar())

aAdd( aColumns, { "RD_FILIAL"	,"C",FwGetTamFilial,0 })
aAdd( aColumns, { "RD_MAT"		,"C",nTamMat,0})
aAdd( aColumns, { "RD_DATARQ"	,"C",6,0})
aAdd( aColumns, { "RD_CC"		,"C",nTamCC,0})
aAdd( aColumns, { "RD_PD"		,"C",nTamVb,0})
aAdd( aColumns, { "RD_PERIODO"	,"C",6,0})
aAdd( aColumns, { "RD_ROTEIR"	,"C",nTamRot,0})
aAdd( aColumns, { "RD_HORAS"	,"N",nTamHor,nDecHor})
aAdd( aColumns, { "RD_VALOR"	,"N",nTamVal,nDecVal})
aAdd( aColumns, { "RD_DATPGT"	,"C",8,0})
aAdd( aColumns, { "RECNO"		,"N",200,0})
aAdd( aColumns, { "TAB"			,"C",3,0})
aAdd( aColumns, { "RD_CCBKP"	,"C",nTamCC,0})

oTmpTable := FWTemporaryTable():New(cSRDAlias)
oTmpTable:SetFields( aColumns )
oTmpTable:AddIndex( "IND", { "RD_FILIAL", "RD_MAT", "RD_PERIODO", "RD_CC", "RD_PD", "RD_ROTEIR" } )
oTmpTable:Create()

SRR->( dbSetOrder(1) )
If SRR->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + "R" + dToS(dDtGerar) ) )
	While SRR->(!Eof() .And. SRR->RR_FILIAL + SRR->RR_MAT + SRR->RR_TIPO3 + dToS(SRR->RR_DATA) == SRA->RA_FILIAL + SRA->RA_MAT + "R" + dToS(dDtGerar))
		lNovo	:= (cSRDAlias)->( !dbSeek( SRR->RR_FILIAL+SRR->RR_MAT+SRR->RR_PERIODO+SRR->RR_CC+SRR->RR_PD+cRot ) )
		If RecLock(cSRDAlias, lNovo)
			If lNovo
				(cSRDAlias)->RD_FILIAL 	:= SRR->RR_FILIAL
				(cSRDAlias)->RD_MAT 	:= SRR->RR_MAT
				(cSRDAlias)->RD_DATARQ 	:= SRR->RR_PERIODO

				If lVerRJ5
					If cCCAnt != SRR->RR_CC
						cCCAnt := SRR->RR_CC
						cCCRJ5 := ""
						RJ5->( dbSetOrder(4) )//RJ5_FILIAL+RJ5_CC+RJ5_COD+RJ5_INI
						If RJ5->( dbSeek( xFilial("RJ5", SRR->RR_FILIAL) + SRR->RR_CC ) )
							While RJ5->( !EoF() ) .And. RJ5->RJ5_FILIAL == xFilial("RJ5", SRR->RR_FILIAL) .And. RJ5->RJ5_CC == SRR->RR_CC
								If cPeriod >= RJ5->RJ5_INI
									cCCRJ5 := RJ5->RJ5_COD
								EndIf
								RJ5->( dbSkip() )
							EndDo
						EndIf
						If Empty(cCCRJ5)
							lRJ5Ok 	:= .F.
							If aScan(aErrosRJ5, { |x| x == cCCAnt }) == 0
								aAdd( aErrosRJ5, cCCAnt )
							EndIf
						EndIf
					EndIf
				Else
					cCCAnt := SRR->RR_CC
					cCCRJ5 := SRR->RR_CC
				EndIf

				(cSRDAlias)->RD_CC		:= cCCRJ5
				(cSRDAlias)->RD_PD		:= SRR->RR_PD
				(cSRDAlias)->RD_PERIODO	:= SRR->RR_PERIODO
				(cSRDAlias)->RD_ROTEIR	:= cRot
				(cSRDAlias)->RD_DATPGT	:= dToS(SRR->RR_DATAPAG)
				(cSRDAlias)->RECNO		:= SRR->( Recno() )
				(cSRDAlias)->TAB		:= "SRR"
				(cSRDAlias)->RD_CCBKP	:= cCCAnt
			EndIf
			(cSRDAlias)->RD_HORAS	+= SRR->RR_HORAS
			(cSRDAlias)->RD_VALOR	+= SRR->RR_VALOR

			(cSRDAlias)->(MsUnLock())
		EndIf
		SRR->(DbSkip())
	EndDo
EndIf

(cSRDAlias)->( dbGoTop() )

Return

/*/{Protheus.doc} fQryCPF()
Função que guarda os CPFs que serão processados nos eventos S-1200/S-1210 em uma tabela física temporária para utilização na query dos funcionários que serão processados
@type function
@author allyson.mesashi
@since 11/04/2019
@version 1.0
/*/
Function fQryCPF(cFilQry, aFilInTaf, nI, cCPFDe, cCPFAte, cExpFiltro, l1200, cPeriodo, aArrayFil)

Local aColumns  := {}
Local cAliasQ   := GetNextAlias()
Local cQuery    := ""

aAdd( aColumns, { "RA_CIC"		,"C",11,0})

oTmpCPF := FWTemporaryTable():New(cSRACPF)
oTmpCPF:SetFields( aColumns )
oTmpCPF:Create()

cQuery := "SELECT SRA.RA_CIC FROM " + RetSqlName('SRA') + " SRA "
If lAglut .Or. !l1200
    cQuery += "WHERE SRA.RA_FILIAL IN (" + cFilQry + ") "
ElseIf !lMiddleware
    cQuery += "WHERE SRA.RA_FILIAL IN (" + StrTran(fGM23Fil(aFilInTaf, nI)[1], "%", "") + ") "
Else
    cQuery += "WHERE SRA.RA_FILIAL IN ('" + aArrayFil[nI] + "') "
EndIf
If !Empty(cCPFDe) .And. !Empty(cCPFAte)
    cQuery += "AND SRA.RA_CIC >= '" + cCPFDe + "' AND SRA.RA_CIC <= '" + cCPFAte + "' "
EndIf
If (l1200)
	cQuery += "AND NOT(SRA.RA_RESCRAI IN ('30','31') AND SRA.RA_DEMISSA < '" + cPeriodo + "01" + "') "
EndIf
If !Empty(cExpFiltro)
    cExpFiltro 	:= GPEParSQL(fPrepExpIn(cExpFiltro))
    cQuery 		+= "AND " + cExpFiltro
EndIf
cQuery += "AND SRA.RA_CIC <> ' ' "
cQuery += "AND SRA.D_E_L_E_T_ <> '*' "
cQuery += "GROUP BY SRA.RA_CIC "
cQuery += "ORDER BY SRA.RA_CIC"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQ,.T.,.T.)

While (cAliasQ)->(!Eof())
	If RecLock(cSRACPF, .T.)
		(cSRACPF)->RA_CIC := (cAliasQ)->RA_CIC

		(cSRACPF)->(MsUnLock())
	EndIf
	(cAliasQ)->(DbSkip())
EndDo

(cAliasQ)->( dbCloseArea() )

Return

/*/{Protheus.doc} fQryEmp()
Função que guarda os CNPJ's que serão processados nos eventos S-1200/S-1210 em uma tabela física temporária para utilização na query dos funcionários que serão processados
@type function
@author allyson.mesashi
@since 06/06/2019
@version 1.0
/*/
Function fQryEmp()

Local aColumns  := {}
Local nCont		:= 1

Aadd(aColumns, {"FILIAL", "C", FwSizeFilial()		, 0})
Aadd(aColumns, {"CNPJ"	, "C", 8 , 0})

oTmpEmp := FWTemporaryTable():New(cSRAEmp)
oTmpEmp:SetFields( aColumns )
oTmpEmp:Create()

For nCont := 1 To Len(aSM0)
	If aSM0[nCont, 1] == cEmpAnt .And. RecLock(cSRAEmp, .T.)
		(cSRAEmp)->FILIAL 	:= aSM0[nCont, 2]
		(cSRAEmp)->CNPJ 	:= SUBSTR(aSM0[nCont, 18],1,8)

		(cSRAEmp)->(MsUnLock())
	EndIf
Next nCont

Return

/*/{Protheus.doc} fPesqRHH()
Função que verifica se encontrou cálculo na tabela RHH
@type function
@author allyson.mesashi
@since 26/06/2019
@version 1.0
@param cFilRHH		= Código da filial
@param cMatRHH		= Código da matrícula
@param cPerRHH		= Período de busca na RHH
@param cPerIni		= Período inicial de cálculo do dissídio na RHH
@param cPerFim		= Período final de cálculo do dissídio na RHH
@return lAchou		= Indica se encontrou cálculo na RHH
/*/
Static Function fPesqRHH( cFilRHH, cMatRHH, cPerRHH, cPerIni, cPerFim, lMesAnt)

Local cLimPesq	:= ""
Local cMesDiss	:= ""
Local lAchou	:= .F.
Local cRHHAlias	:= ""

DEFAULT cFilRHH	:= ""
DEFAULT cMatRHH	:= ""
DEFAULT cPerRHH	:= ""
DEFAULT cPerIni	:= ""
DEFAULT cPerFim	:= ""
DEFAULT lMesAnt	:= .F.

lAchou 	:= RHH->( dbSeek( cFilRHH + cMatRHH + cPerRHH ) )

If !lAchou
	cMesDiss := StrZero( Val( fDesc( "RCE", SRA->RA_SINDICA, "RCE_MESDIS", Nil, SRA->RA_FILIAL ) ), 2 )
	If !Empty(cMesDiss)
		If SubStr(cPerRHH, 5, 2) < cMesDiss
			cLimPesq := AnoMes( YearSub( sToD(SubStr(cPerRHH, 1, 4)+cMesDiss+"01"), 1 ) )
		Else
			cLimPesq := SubStr(cPerRHH, 1, 4) + cMesDiss
		EndIf
	Else
		cLimPesq := AnoMes( YearSub( sToD(cPerRHH+"01"), 1 ) )
	EndIf

	cPerRHH := SubMesAno(cPerRHH)

	While cPerRHH >= cLimPesq
		lAchou 	:= RHH->( dbSeek( cFilRHH + cMatRHH + cPerRHH ) )
		If lAchou
			lMesAnt := .T.
			Exit
		EndIf
		cPerRHH := SubMesAno(cPerRHH)
	EndDo
EndIf

If lAchou
	cRHHAlias	:= GetNextAlias()
	cPerIni		:= RHH->RHH_DATA
	If __oSt17 == Nil
		__oSt17 := FWPreparedStatement():New()
		cQrySt := "SELECT RHH.RHH_DATA "
		cQrySt += "FROM " + RetSqlName('RHH') + " RHH "
		cQrySt += "WHERE RHH.RHH_FILIAL = ? AND "
		cQrySt += 		"RHH.RHH_MAT = ? AND "
		cQrySt += 		"RHH.RHH_MESANO = ? AND "
		cQrySt += 		"RHH.RHH_VB = '000' AND "
		cQrySt += 		"RHH.D_E_L_E_T_ = ' ' "
		cQrySt += "GROUP BY RHH_DATA "
		cQrySt += "ORDER BY 1"
		cQrySt := ChangeQuery(cQrySt)
		__oSt17:SetQuery(cQrySt)
	EndIf
	__oSt17:SetString(1, cFilRHH)
	__oSt17:SetString(2, cMatRHH)
	__oSt17:SetString(3, cPerRHH)
	cQrySt := __oSt17:getFixQuery()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySt),cRHHAlias,.T.,.T.)
	While (cRHHAlias)->( !EoF() )
		cPerFim		:= (cRHHAlias)->RHH_DATA
		(cRHHAlias)->( dbSkip() )
	EndDo
	(cRHHAlias)->( dbCloseArea() )
EndIf

Return lAchou

/*/{Protheus.doc} fXml1200
Função que monta o XML do evento S-1200 através da estrutura abaixo dos arrays de controle:

aEvtRemun <evtRemun>
	|
	-> aIdeEven <ideEvento> -> Relaciona com aEvtRemun por RA_CIC
	|
	-> aIdeTrabal <ideTrabalhador> -> Relaciona com aEvtRemun por RA_CIC
		|
		-> aInfMV <infoMV> -> Relaciona com aIdeTrabal por <cpfTrab>
			|
			-> aRemOutEmp <remunOutrEmpr> -> Relaciona com aInfMV por <cpfTrab>
		|
		-> aInfCompl <infoComplem> -> Relaciona com aIdeTrabal por <cpfTrab>
		|
		-> aProcJud <procJudTrab> -> Relaciona com aIdeTrabal por <cpfTrab>
		|
		-> aInfInter <infoInterm> -> Relaciona com aIdeTrabal por <cpfTrab>
	|
	-> aDmDev -> Algutina por <ideDmDev> e <codCateg>
		|
		-> aInfPerApur <infoPerApur> -> Relaciona com aDmDev por <ideDmDev> + <codCateg>
			|
			-> aEstLotApur <ideEstabLot> -> Relaciona com aInfPerApur por <ideDmDev> + <codCateg>
				|
				-> aRemPerApur <remunPerApur> -> Relaciona com aEstLotApur por <ideDmDev> + <codCateg> e <tpInsc> + <nrInsc> + <codLotacao>
					|
					-> aItRemApur <itensRemun> -> Relaciona com aRemPerApur por <ideDmDev> + <codCateg>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
					|
					-> aInfSauCole <infoSaudeColet> -> Relaciona com aRemPerApur por <ideDmDev> + <codCateg>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
						|
						-> aDetOper <detOper> -> Relaciona com aInfSauCole por <ideDmDev> + <codCateg>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
							|
							-> aDetPlano <detPlano> -> Relaciona com aDetOper por <ideDmDev> + <codCateg>, <tpInsc> + <nrInsc> + <codLotacao>, <matricula> e <cnpjOper>
					|
					-> aInfAgNoc <infoAgNocivo> -> Relaciona com aRemPerApur por <ideDmDev> + <codCateg>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
					|
					-> aInfTrabInt <infoTrabInterm> -> Relaciona com aRemPerApur por <ideDmDev> + <codCateg>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
		|
		-> aInfPerAnt <infoPerAnt> -> Relaciona com aDmDev por <ideDmDev> + <codCateg
			|
			->_ aIdeADCAnt <ideADC> -> Relaciona com aInfPerAnt por <ideDmDev> + <codCateg>
				|
				-> aIdePer <idePeriodo> -> Relaciona com aIdeADC por <ideDmDev> + <codCateg> e <tpAcConv>
					|
					-> aEstLotAnt <ideEstabLot> -> Relaciona com aDmDev por <ideDmDev> + <codCateg>, <tpAcConv> e <perRef>
						|
						-> aRemPerAnt <remunPerAnt> -> Relaciona com aEstLotAnt por <ideDmDev> + <codCateg>, <tpAcConv>, <perRef> e <tpInsc> + <nrInsc> + <codLotacao>
							|
							-> aItRemAnt <itensRemun> -> Relaciona com aRemPerAnt por <ideDmDev> + <codCateg>, <tpAcConv>, <perRef>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
							|
							-> aAgNocAnt <infoAgNocivo> -> Relaciona com aRemPerAnt por <ideDmDev> + <codCateg>, <tpAcConv>, <perRef>, <tpInsc> + <nrInsc> + <codLotacao> e <matricula>
		|
		-> aComplCont <infoComplCont> -> Relaciona com aDmDev por <ideDmDev> + <codCateg>

@author Allyson
@since 25/06/2019
@version 1.0
@param cXML 		- String com o XML do evento S-1200
/*/
Static Function fXml1200( cXML, cRetfNew, cRecibXML, cTpFolha, cPerApur, cIdXml, cVersMw, aErros, cPeriodo, cFilEnv, lAdmPubl, cTpInsc, cNrInsc, cGpeAmbe )

Local cChaveMid		:= "-1"
Local cStatus		:= "-1"
Local lS1000		:= .T.

Local lRet			:= .T.
Local nCntEvRem		:= 0
Local nCntIdEve		:= 0
Local nCntIdTrab	:= 0
Local nCntInfMV		:= 0
Local nCntRemOE		:= 0
Local nCntInfCom	:= 0
Local nCntPrcJud	:= 0
Local nCntInfInt	:= 0
Local nCntDmDev		:= 0
Local nCntInfApu	:= 0
Local nCntEstApu	:= 0
Local nCntRemApu	:= 0
Local nCntIteApu	:= 0
Local nCntInfSau	:= 0
Local nCntDetOpe	:= 0
Local nCntDetPla	:= 0
Local nCntAgNoc		:= 0
Local nCntTraInt	:= 0
Local nCntInfAnt	:= 0
Local nCntIdeAdc	:= 0
Local nCntIdePer	:= 0
Local nCntEstAnt	:= 0
Local nCntRemAnt	:= 0
Local nCntIteAnt	:= 0
Local nCntNocAnt	:= 0
Local nCntComCon	:= 0

Default cRetfNew	:= "1"
Default cRecibXML	:= ""
Default cTpFolha	:= ""
Default cPerApur	:= ""
Default cIdXml		:= ""
Default cVersMw		:= ""
Default aErros		:= {}
Default cPerApur	:= AnoMes(dDatabase)
Default cFilEnv		:= ""
Default lAdmPubl	:= .F.
Default cTpInsc		:= ""
Default cNrInsc		:= ""
Default cGpeAmbe	:= "2"

If !lMiddleware
	S1200A01(@cXml, .F.)//<eSocial>
Else
	cXml += "<eSocial xmlns='http://www.esocial.gov.br/schema/evt/evtRemun/v" + cVersMw + "'>"
	fPosFil( cEmpAnt, cFilEnv )
	lS1000 := fVld1000( cPeriodo, @cStatus )
	If !lS1000
		Do Case
			Case cStatus == "-1" // nao encontrado na base de dados
				aAdd( aErros, OemToAnsi(STR0160) + "S-1000" + OemToAnsi(STR0161) )//"Registro do evento X-XXXX não localizado na base de dados"
			Case cStatus == "1" // nao enviado para o governo
				aAdd( aErros, OemToAnsi(STR0160) + "S-1000" + OemToAnsi(STR0162) )//"Registro do evento X-XXXX não transmitido para o governo"
			Case cStatus == "2" // enviado e aguardando retorno do governo
				aAdd( aErros, OemToAnsi(STR0160) + "S-1000" + OemToAnsi(STR0163) )//"Registro do evento X-XXXX aguardando retorno do governo"
			Case cStatus == "3" // enviado e retornado com erro
				aAdd( aErros, OemToAnsi(STR0160) + "S-1000" + OemToAnsi(STR0164) )//"Registro do evento X-XXXX retornado com erro do governo"
		EndCase
		Return .F.
	ElseIf !Empty(aEvtRemun)
		fExcRJO( cFilEnv, cTpFolha, StrTran(cPerApur, "-", ""), aEvtRemun[1, 1], "S-1200" )
	EndIf
EndIf

For nCntEvRem := 1 To Len(aEvtRemun)
	If !lMiddleware
		S1200A02(@cXml, {}, .F.)//<evtRemun>
	Else
		cXML += "<evtRemun Id='" + cIdXml + "'>"//<evtRemun>
	EndIf
	For nCntIdEve := 1 To Len(aIdeEven)
		If aIdeEven[nCntIdEve, 8] == aEvtRemun[nCntEvRem, 1]//aEvtRemun -> aIdeEven | RA_CIC
			If !lMiddleware
				S1200A03(@cXml, aIdeEven[nCntIdEve], .T.)//<ideEvento>
			Else
				fXMLIdEve( @cXML, { cRetfNew, Iif(cRetfNew == "2", cRecibXML, Nil), cTpFolha, cPerApur, cGpeAmbe, 1, "12" } )//<ideEvento>
				fXMLIdEmp( @cXML, { cTpInsc, Iif( cTpInsc == "1" .And. !lAdmPubl, SubStr(cNrInsc, 1, 8), cNrInsc ) } )//<ideEmpregador>
			EndIf
		EndIf
	Next nCntIdEve
	For nCntIdTrab := 1 To Len(aIdeTrabal)
		If aIdeTrabal[nCntIdTrab, 1] == aEvtRemun[nCntEvRem, 1]//aEvtRemun -> aIdeTrabal | cpfTrab
			S1200A05(@cXml, aIdeTrabal[nCntIdTrab], .F.)//<ideTrabalhador>
			For nCntInfMV := 1 To Len(aInfMV)
				If aInfMV[nCntInfMV, 2] == aIdeTrabal[nCntIdTrab, 1]//aIdeTrabal -> aInfMV | cpfTrab
					S1200A06(@cXml, aInfMV[nCntInfMV], .F.)//<infoMV>
					For nCntRemOE := 1 To Len(aRemOutEmp)
						If aRemOutEmp[nCntRemOE, 5] == aInfMV[nCntInfMV, 2]//aInfMV -> aRemOutEmp | cpfTrab
							S1200A07(@cXml, aRemOutEmp[nCntRemOE], .T.)//<remunOutrEmpr>
						EndIf
					Next nCntRemOE
					S1200F06(@cXml)//<infoMV>
				EndIf
			Next nCntInfMV
			For nCntInfCom := 1 To Len(aInfCompl)
				If aInfCompl[nCntInfCom, 3] == aIdeTrabal[nCntIdTrab, 1]//aIdeTrabal -> aInfCompl | cpfTrab
					S1200A08(@cXml, aInfCompl[nCntInfCom], .T.)//<infoComplem>
				EndIf
			Next nCntInfCom
			For nCntPrcJud := 1 To Len(aProcJud)
				If aProcJud[nCntPrcJud, 2] == aIdeTrabal[nCntIdTrab, 1]//aIdeTrabal -> procJudTrab | cpfTrab
					S1200A25(@cXml, aProcJud[nCntPrcJud, 1])//<procJudTrab>
				EndIf
			Next nCntInfInt
			For nCntInfInt := 1 To Len(aInfInter)
				If aInfInter[nCntInfInt, 2] == aIdeTrabal[nCntIdTrab, 1]//aIdeTrabal -> aInfInter | cpfTrab
					S1200A23(@cXml, aInfInter[nCntInfInt, 1], .T.)//<infoInterm>
				EndIf
			Next nCntInfInt
			S1200F05(@cXml)//<ideTrabalhador>
		EndIf
	Next nCntIdTrab
	For nCntDmDev := 1 To Len(aDmDev)
		If aDmDev[nCntDmDev, 3] == aEvtRemun[nCntEvRem, 1] .And. (aScan( aItRemApur, { |x| aDmDev[nCntDmDev, 1] $ x[8] } ) > 0 .Or. aScan( aItRemAnt, { |x| aDmDev[nCntDmDev, 1] $ x[8] } ) > 0)//aEvtRemun -> aDmDev | RA_CIC
			S1200A10(@cXml, aDmDev[nCntDmDev], .F.)//<dmDev>
			For nCntInfApu := 1 To Len(aInfPerApur)
				If aInfPerApur[nCntInfApu, 1] == aDmDev[nCntDmDev, 3] .And. aInfPerApur[nCntInfApu, 2] == aDmDev[nCntDmDev, 1]+aDmDev[nCntDmDev, 2]//aDmDev -> aInfPerApur | ideDmDev + codCateg
					S1200A11(@cXml)//<infoPerApur>
					For nCntEstApu := 1 To Len(aEstLotApur)
						If aEstLotApur[nCntEstApu, 5] == aInfPerApur[nCntInfApu, 1] .And. aEstLotApur[nCntEstApu, 6] == aInfPerApur[nCntInfApu, 2]//aInfPerApur -> aEstLotApur | ideDmDev + codCateg
							S1200A12(@cXml, aEstLotApur[nCntEstApu], .F.)//<ideEstabLot>
							If lMiddleware
								fValPred(aEstLotApur[nCntEstApu, 7], "S1005", cPeriodo, @aErros, lAdmPubl, cTpInsc, cNrInsc )
								fValPred(aEstLotApur[nCntEstApu, 3], "S1020", cPeriodo, @aErros, lAdmPubl, cTpInsc, cNrInsc )
							EndIf
							For nCntRemApu := 1 To Len(aRemPerApur)
								If aRemPerApur[nCntRemApu, 3] == aEstLotApur[nCntEstApu, 5] .And. aRemPerApur[nCntRemApu, 4] == aEstLotApur[nCntEstApu, 6]+aEstLotApur[nCntEstApu, 1]+aEstLotApur[nCntEstApu, 2]+aEstLotApur[nCntEstApu, 3]//ideEstabLot -> aRemPerApur | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao
									S1200A13(@cXml, aRemPerApur[nCntRemApu], "remunPerApur", .F.)//<remunPerApur>
									For nCntIteApu := 1 To Len(aItRemApur)
										If aItRemApur[nCntIteApu, 7] == aRemPerApur[nCntRemApu, 3] .And. aItRemApur[nCntIteApu, 8] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1]//remunPerApur -> aItRemApur | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
											S1200A14(@cXml, aItRemApur[nCntIteApu], .T.)//<itensRemun>
											If lMiddleware
												fValPred(aItRemApur[nCntIteApu, 17], "S1010", cPeriodo, @aErros, lAdmPubl, cTpInsc, cNrInsc )												
												If (aItRemApur[nCntIteApu, 9] == "9901" .And. aItRemApur[nCntIteApu, 16] == "3") .Or. (aItRemApur[nCntIteApu, 9] == "9201" .And. aItRemApur[nCntIteApu, 10] $ "31/32") .Or. (aItRemApur[nCntIteApu, 9] == "1409" .And. aItRemApur[nCntIteApu, 10] == "51") .Or. (aItRemApur[nCntIteApu, 9] == "4050" .And. aItRemApur[nCntIteApu, 10] == "21") .Or. (aItRemApur[nCntIteApu, 9] == "4051" .And. aItRemApur[nCntIteApu, 10] == "22") .Or. (aItRemApur[nCntIteApu, 9] == "9902" .And. aItRemApur[nCntIteApu, 16] == "3") .Or. (aItRemApur[nCntIteApu, 9] == "9904" .And. aItRemApur[nCntIteApu, 16] == "3") .Or. (aItRemApur[nCntIteApu, 9] == "9908" .And. aItRemApur[nCntIteApu, 16] == "3")
													fGrvRJO(cFilEnv, cTpFolha, StrTran(cPerApur, "-", ""), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aRemPerApur[nCntRemApu, 1], aDmDev[nCntDmDev, 2], aEstLotApur[nCntEstApu, 1], aEstLotApur[nCntEstApu, 2], aEstLotApur[nCntEstApu, 3], aItRemApur[nCntIteApu, 9], aItRemApur[nCntIteApu, 16], aItRemApur[nCntIteApu, 10], aItRemApur[nCntIteApu, 11], aItRemApur[nCntIteApu, 12], Val(aItRemApur[nCntIteApu, 6]), "S-1200" )
												EndIf
											EndIf
										EndIf
									Next nCntIteApu
									For nCntInfSau := 1 To Len(aInfSauCole)
										If aInfSauCole[nCntInfSau, 1] == aRemPerApur[nCntRemApu, 3] .And. aInfSauCole[nCntInfSau, 2] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1]//remunPerApur -> aItRemApur | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
											S1200A15(@cXml, .F.)//<infoSaudeColet>
											For nCntDetOpe := 1 To Len(aDetOper)
												If aDetOper[nCntDetOpe, 4] == aInfSauCole[nCntInfSau, 1] .And. aDetOper[nCntDetOpe, 5] == aInfSauCole[nCntInfSau, 2]//aInfSauCole -> aDetOper | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
													S1200A16(@cXml, aDetOper[nCntDetOpe], .F.)//<detOper>
													For nCntDetPla := 1 To Len(aDetPlano)
														If aDetPlano[nCntDetPla, 6] == aDetOper[nCntDetOpe, 4] .And. aDetPlano[nCntDetPla, 7] == aDetOper[nCntDetOpe, 5]+aDetOper[nCntDetOpe, 1]//aDetOper -> aDetPlano | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula + cnpjOper
															S1200A17(@cXml, aDetPlano[nCntDetPla], .T.)//<detPlano>
														EndIf
													Next nCntDetPla
													S1200F16(@cXml)//<detOper>
												EndIf
											Next nCntDetOpe
											S1200F15(@cXml)//<infoSaudeColet>
										EndIf
									Next nCntInfSau
									For nCntAgNoc := 1 To Len(aInfAgNoc)
										If aInfAgNoc[nCntAgNoc, 2] == aRemPerApur[nCntRemApu, 3] .And. aInfAgNoc[nCntAgNoc, 3] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1]//remunPerApur -> aInfAgNoc | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
											S1200A18(@cXml, aInfAgNoc[nCntAgNoc], .T.)//<infoAgNocivo>
										EndIf
									Next nCntAgNoc
									For nCntTraInt := 1 To Len(aInfTrabInt)
										If aInfTrabInt[nCntTraInt, 2] == aRemPerApur[nCntRemApu, 3] .And. aInfTrabInt[nCntTraInt, 3] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1]//remunPerApur -> aInfTrabInt | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
											S1200A24(@cXml, aInfTrabInt[nCntTraInt, 1], .T.)//<infoTrabInterm>
										EndIf
									Next nCntTraInt
									S1200F13(@cXml, "remunPerApur")//<remunPerApur>
								EndIf
							Next nCntRemApu
							S1200F12(@cXml)//<ideEstabLot>
						EndIf
					Next nCntEstApu
					S1200F11(@cXml)//<infoPerApur>
				EndIf
			Next nCntInfApu
			For nCntInfAnt := 1 To Len(aInfPerAnt)
				If aInfPerAnt[nCntInfAnt, 1] == aDmDev[nCntDmDev, 3] .And. aInfPerAnt[nCntInfAnt, 2] == aDmDev[nCntDmDev, 1]+aDmDev[nCntDmDev, 2]//aDmDev -> aInfPerAnt | ideDmDev + codCateg
					S1200A19(@cXml, .F.)//<infoPerAnt>
					For nCntIdeAdc := 1 To Len(aIdeADCAnt)
						If aIdeADCAnt[nCntIdeAdc, 7] == aInfPerAnt[nCntInfAnt, 1] .And. aIdeADCAnt[nCntIdeAdc, 8] == aInfPerAnt[nCntInfAnt, 2]//aInfPerAnt -> aIdeADCAnt | ideDmDev + codCateg
							S1200A20(@cXml, aIdeADCAnt[nCntIdeAdc], .F.)//<ideADC>
							For nCntIdePer := 1 To Len(aIdePer)
								If aIdePer[nCntIdePer, 2] == aIdeADCAnt[nCntIdeAdc, 7] .And. aIdePer[nCntIdePer, 3] == aIdeADCAnt[nCntIdeAdc, 8]+aIdeADCAnt[nCntIdeAdc, 2]//aIdeADCAnt -> aIdePer | ideDmDev + codCateg + tpAcConv
									S1200A21(@cXml, aIdePer[nCntIdePer], .F.)//<idePeriodo>
									For nCntEstAnt := 1 To Len(aEstLotAnt)
										If aEstLotAnt[nCntEstAnt, 5] == aIdePer[nCntIdePer, 2] .And. aEstLotAnt[nCntEstAnt, 6] == aIdePer[nCntIdePer, 3]+aIdePer[nCntIdePer, 1]//aIdePer -> aEstLotAnt | ideDmDev + codCateg + tpAcConv + perRef
											S1200A12(@cXml, aEstLotAnt[nCntEstAnt], .F.)//<ideEstabLot>
											If lMiddleware
												fValPred(aEstLotAnt[nCntEstAnt, 7], "S1005", cPeriodo, @aErros, lAdmPubl, cTpInsc, cNrInsc )
												fValPred(aEstLotAnt[nCntEstAnt, 3], "S1020", cPeriodo, @aErros, lAdmPubl, cTpInsc, cNrInsc )
											EndIf
											For nCntRemAnt := 1 To Len(aRemPerAnt)
												If aRemPerAnt[nCntRemAnt, 3] == aEstLotAnt[nCntEstAnt, 5] .And. aRemPerAnt[nCntRemAnt, 4] == aEstLotAnt[nCntEstAnt, 6]+aEstLotAnt[nCntEstAnt, 1]+aEstLotAnt[nCntEstAnt, 2]+aEstLotAnt[nCntEstAnt, 3]//aEstLotAnt -> aRemPerAnt | ideDmDev + codCateg + tpAcConv + perRef + tpInsc + nrInsc + codLotacao
													S1200A13(@cXml, aRemPerAnt[nCntRemAnt], "remunPerAnt", .F.)//<remunPerAnt>
													For nCntIteAnt := 1 To Len(aItRemAnt)
														If aItRemAnt[nCntIteAnt, 7] == aRemPerAnt[nCntRemAnt, 3] .And. aItRemAnt[nCntIteAnt, 8] == aRemPerAnt[nCntRemAnt, 4]+aRemPerAnt[nCntRemAnt, 1]//aRemPerAnt -> aItRemAnt | ideDmDev + codCateg + tpAcConv + perRef + tpInsc + nrInsc + codLotacao + matricula
															S1200A14(@cXml, aItRemAnt[nCntIteAnt], .T.)//<itensRemun>
															If lMiddleware
																fValPred(aItRemAnt[nCntIteAnt, 17], "S1010", cPeriodo, @aErros, lAdmPubl, cTpInsc, cNrInsc )
																If (aItRemAnt[nCntIteAnt, 9] == "9901" .And. aItRemAnt[nCntIteAnt, 16] == "3") .Or. (aItRemAnt[nCntIteAnt, 9] == "9201" .And. aItRemAnt[nCntIteAnt, 10] $ "31/32") .Or. (aItRemAnt[nCntIteAnt, 9] == "1409" .And. aItRemAnt[nCntIteAnt, 10] == "51") .Or. (aItRemAnt[nCntIteAnt, 9] == "4050" .And. aItRemAnt[nCntIteAnt, 10] == "21") .Or. (aItRemAnt[nCntIteAnt, 9] == "4051" .And. aItRemAnt[nCntIteAnt, 10] == "22") .Or. (aItRemAnt[nCntIteAnt, 9] == "9902" .And. aItRemAnt[nCntIteAnt, 16] == "3") .Or. (aItRemAnt[nCntIteAnt, 9] == "9904" .And. aItRemAnt[nCntIteAnt, 16] == "3") .Or. (aItRemAnt[nCntIteAnt, 9] == "9908" .And. aItRemAnt[nCntIteAnt, 16] == "3")
																	fGrvRJO(cFilEnv, cTpFolha, StrTran(cPerApur, "-", ""), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aRemPerAnt[nCntRemAnt, 1], aDmDev[nCntDmDev, 2], aEstLotAnt[nCntEstAnt, 1], aEstLotAnt[nCntEstAnt, 2], aEstLotAnt[nCntEstAnt, 3], aItRemAnt[nCntIteAnt, 9], aItRemAnt[nCntIteAnt, 16], aItRemAnt[nCntIteAnt, 10], aItRemAnt[nCntIteAnt, 11], aItRemAnt[nCntIteAnt, 12], Val(aItRemAnt[nCntIteAnt, 6]), "S-1200" )
																EndIf
															EndIf
														EndIf
													Next nCntIteAnt
													For nCntNocAnt := 1 To Len(aAgNocAnt)
														If aAgNocAnt[nCntNocAnt, 2] == aRemPerAnt[nCntRemAnt, 3] .And. aAgNocAnt[nCntNocAnt, 3] == aRemPerAnt[nCntRemAnt, 4]+aRemPerAnt[nCntRemAnt, 1]//aRemPerAnt -> aItRemAnt | ideDmDev + codCateg + tpAcConv + perRef + tpInsc + nrInsc + codLotacao + matricula
															S1200A18(@cXml, aAgNocAnt[nCntNocAnt], .T.)//<infoAgNocivo>
														EndIf
													Next nCntNocAnt
													S1200F13(@cXml, "remunPerAnt")//<remunPerAnt>
												EndIf
											Next nCntRemAnt
											S1200F12(@cXml)//<ideEstabLot>
										EndIf
									Next nCntEstAnt
									S1200F21(@cXml)//<idePeriodo>
								EndIf
							Next nCntIdePer
							S1200F20(@cXml)//<ideADC>
						EndIf
					Next nCntIdeAdc
					S1200F19(@cXml)//<infoPerAnt>
				EndIf
			Next nCntInfAnt
			For nCntComCon := 1 To Len(aComplCont)
				If aComplCont[nCntComCon, 4] == aDmDev[nCntDmDev, 3] .And. aComplCont[nCntComCon, 5] == aDmDev[nCntDmDev, 1]+aDmDev[nCntDmDev, 2]//aDmDev -> aComplCont | ideDmDev + codCateg
					S1210A25(@cXml, aComplCont[nCntComCon], .T.)//<infoComplCont>
				EndIf
			Next nCntComCon
			S1200F10(@cXml)//<dmDev>
		EndIf
	Next nCntDmDev
	S1200F02(@cXml)//<evtRemun>
Next nCntEvRem

S1200F01(@cXml)//<eSocial>

If lMiddleware .And. !Empty(aErros)
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} fGeraRelat
Função que gera o relatório em Excel
@author Allyson
@since 27/06/2019
@version 1.0
/*/
Static Function fGeraRelat(cCompete)

Local aAuxDep		:= {}
Local cArquivo  	:= "RELATORIO_PERIODICOS_"+cCompete+".xls"
Local cDefPath		:= GetSrvProfString( "StartPath", "\system\" )
Local cPath     	:= ""
Local lFirstMv		:= .T.
Local nCntAuxDep	:= 0
Local nCntEvRem		:= 0
Local nCntInfMV		:= 0
Local nCntRemOE		:= 0
Local nCntDmDev		:= 0
Local nCntInfApu	:= 0
Local nCntEstApu	:= 0
Local nCntRemApu	:= 0
Local nCntIteApu	:= 0
Local nCntInfSau	:= 0
Local nCntDetOpe	:= 0
Local nCntDetPla	:= 0
Local nCntInfAnt	:= 0
Local nCntIdeAdc	:= 0
Local nCntIdePer	:= 0
Local nCntEstAnt	:= 0
Local nCntRemAnt	:= 0
Local nCntIteAnt	:= 0
Local nCntFDem		:= 0
Local nCntIncons	:= 0
Local oExcelApp 	:= Nil
Local oExcel

If !IsBlind()
	cPath	:= cGetFile( OemToAnsi(STR0083) + "|*.*", OemToAnsi(STR0084), 0,, .T., GETF_LOCALHARD + GETF_RETDIRECTORY, .T. )//"Diretório"##"Selecione um diretório para a geração do relatório"
Else
	cPath	:= cDefPath
EndIf

oExcel  := FWMSExcel():New()

cAba1   := OemToAnsi(STR0085)//"Demonstrativo Verbas"
cAba2   := OemToAnsi(STR0086)//"Dem. Plano de Saúde"
cAba3   := OemToAnsi(STR0087)//"MV - Outras Empresas"
cAba4   := OemToAnsi(STR0088)//"Dem. Meses Anteriores-PLR"
cAba5   := OemToAnsi(STR0089)//"S-2299-S-2399"
cAba6   := OemToAnsi(STR0090)//"Inconsistências"
cAba7   := OemToAnsi(STR0091)//"Legenda"

cTabela1 := OemToAnsi(STR0085)//"Demonstrativo Verbas"
cTabela2 := OemToAnsi(STR0092)//"Demonstrativo Plano de Saúde"
cTabela3 := OemToAnsi(STR0087)//"MV - Outras Empresas"
cTabela4 := OemToAnsi(STR0093)//"Demonstrativo Meses Anteriores / Complementar PLR"
cTabela5 := OemToAnsi(STR0094)//"S-2299 / S-2399"
cTabela6 := OemToAnsi(STR0090)//"Inconsistências"
cTabela7 := OemToAnsi(STR0091)//"Legenda"

// Criação de nova aba
oExcel:AddworkSheet(cAba1)
oExcel:AddworkSheet(cAba2)
oExcel:AddworkSheet(cAba3)
oExcel:AddworkSheet(cAba4)
oExcel:AddworkSheet(cAba5)
oExcel:AddworkSheet(cAba6)
oExcel:AddworkSheet(cAba7)

// Criação de tabela
oExcel:AddTable(cAba1, cTabela1)
oExcel:AddTable(cAba2, cTabela2)
oExcel:AddTable(cAba3, cTabela3)
oExcel:AddTable(cAba4, cTabela4)
oExcel:AddTable(cAba5, cTabela5)
oExcel:AddTable(cAba6, cTabela6)
oExcel:AddTable(cAba7, cTabela7)

// Criação de colunas
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0095) ,1,1,.F.)//"Filial do Funcionário"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0096) ,1,1,.F.)//"CPF do Funcionário"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0097) ,1,1,.F.)//"Nome do Funcionário"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0098) ,1,1,.F.)//"Categoria eSocial"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0099) ,1,1,.F.)//"ideDmDev"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0100) ,1,1,.F.)//"Estabelecimento (Tipo - Nr. Inscrição)"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0101) ,1,1,.F.)//"Lotação"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0102) ,1,1,.F.)//"Matricula - Matrícula eSocial"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0103) ,1,1,.F.)//"Ind. Simples"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0104) ,1,1,.F.)//"Verba"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0105) ,1,1,.F.)//"Tipo da Verba"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0106) ,1,3,.F.)//"Valor"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0107) ,1,1,.F.)//"Natureza"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0108) ,1,1,.F.)//"Incidência INSS eSocial"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0109) ,1,1,.F.)//"Incidência IRFF eSocial"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0110) ,1,1,.F.)//"Incidência FGTS eSocial"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0111) ,1,1,.F.)//"Incidência INSS Folha"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0112) ,1,1,.F.)//"Incidência IRRF Folha"
oExcel:AddColumn(cAba1, cTabela1, OemToAnsi(STR0113) ,1,1,.F.)//"Incidência FGTS Folha"

oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0095) ,1,1,.F.)//"Filial do Funcionário"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0096) ,1,1,.F.)//"CPF do Funcionário"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0097) ,1,1,.F.)//"Nome do Funcionário"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0098) ,1,1,.F.)//"Categoria eSocial"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0099) ,1,1,.F.)//"ideDmDev"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0100) ,1,1,.F.)//"Estabelecimento (Tipo - Nr. Inscrição)"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0101) ,1,1,.F.)//"Lotação"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0102) ,1,1,.F.)//"Matricula - Matrícula eSocial"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0114) ,1,1,.F.)//"Cód. Fornecedor"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0115) ,1,1,.F.)//"CNPJ Operadora"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0116) ,1,1,.F.)//"ANS Operadora"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0117) ,1,3,.F.)//"Valor Titular"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0118) ,1,1,.F.)//"Cód. Dependente"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0119) ,1,1,.F.)//"Tipo Dependente"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0120) ,1,1,.F.)//"Nome Dependente"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0121) ,1,1,.F.)//"CPF Dependente"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0122) ,1,1,.F.)//"Data Nascto. Dependente"
oExcel:AddColumn(cAba2, cTabela2, OemToAnsi(STR0123) ,1,3,.F.)//"Valor Dependente"

oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0095) ,1,1,.F.)//"Filial do Funcionário"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0096) ,1,1,.F.)//"CPF do Funcionário"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0097) ,1,1,.F.)//"Nome do Funcionário"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0102) ,1,1,.F.)//"Matricula - Matrícula eSocial"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0098) ,1,1,.F.)//"Categoria eSocial"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0124) ,1,1,.F.)//"Tipo de Recolhimento"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0125) ,1,1,.F.)//"Empresa (Tipo - Nr. Inscrição)"
oExcel:AddColumn(cAba3, cTabela3, OemToAnsi(STR0126) ,1,3,.F.)//"Valor Remuneração"

oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0095) ,1,1,.F.)//"Filial do Funcionário"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0096) ,1,1,.F.)//"CPF do Funcionário"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0097) ,1,1,.F.)//"Nome do Funcionário"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0098) ,1,1,.F.)//"Categoria eSocial"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0099) ,1,1,.F.)//"ideDmDev"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0127) ,1,1,.F.)//"Data do Acordo"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0128) ,1,1,.F.)//"Tipo do Acordo"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0129) ,1,1,.F.)//"Competência do Acordo"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0130) ,1,1,.F.)//"Data de Efeito"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0131) ,1,1,.F.)//"Período de Referência"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0100) ,1,1,.F.)//"Estabelecimento (Tipo - Nr. Inscrição)"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0101) ,1,1,.F.)//"Lotação"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0102) ,1,1,.F.)//"Matricula - Matrícula eSocial"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0103) ,1,1,.F.)//"Ind. Simples"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0104) ,1,1,.F.)//"Verba"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0105) ,1,1,.F.)//"Tipo da Verba"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0106) ,1,3,.F.)//"Valor"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0107) ,1,1,.F.)//"Natureza"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0108) ,1,1,.F.)//"Incidência INSS eSocial"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0109) ,1,1,.F.)//"Incidência IRFF eSocial"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0110) ,1,1,.F.)//"Incidência FGTS eSocial"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0111) ,1,1,.F.)//"Incidência INSS Folha"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0112) ,1,1,.F.)//"Incidência IRRF Folha"
oExcel:AddColumn(cAba4, cTabela4, OemToAnsi(STR0113) ,1,1,.F.)//"Incidência FGTS Folha"

oExcel:AddColumn(cAba5, cTabela5, OemToAnsi(STR0095) ,1,1,.F.)//"Filial do Funcionário"
oExcel:AddColumn(cAba5, cTabela5, OemToAnsi(STR0096) ,1,1,.F.)//"CPF do Funcionário"
oExcel:AddColumn(cAba5, cTabela5, OemToAnsi(STR0097) ,1,1,.F.)//"Nome do Funcionário"

oExcel:AddColumn(cAba6, cTabela6, OemToAnsi(STR0095) ,1,1,.F.)//"Filial do Funcionário"
oExcel:AddColumn(cAba6, cTabela6, OemToAnsi(STR0096) ,1,1,.F.)//"CPF do Funcionário"
oExcel:AddColumn(cAba6, cTabela6, OemToAnsi(STR0132) ,1,1,.F.)//"Inconsistências"

oExcel:AddColumn(cAba7, cTabela7, OemToAnsi(STR0133) ,1,1,.F.)//"Tipo"
oExcel:AddColumn(cAba7, cTabela7, OemToAnsi(STR0106) ,1,1,.F.)//"Valor"

//Geração das informações
For nCntEvRem := 1 To Len(aEvtRemun)
	lFirstMv	:= .T.
	For nCntDmDev := 1 To Len(aDmDev)
		If aDmDev[nCntDmDev, 3] == aEvtRemun[nCntEvRem, 1]//aEvtRemun -> aDmDev | RA_CIC
			For nCntInfApu := 1 To Len(aInfPerApur)
				If aInfPerApur[nCntInfApu, 1] == aDmDev[nCntDmDev, 3] .And. aInfPerApur[nCntInfApu, 2] == aDmDev[nCntDmDev, 1]+aDmDev[nCntDmDev, 2]//aDmDev -> aInfPerApur | ideDmDev + codCateg
					For nCntEstApu := 1 To Len(aEstLotApur)
						If aEstLotApur[nCntEstApu, 5] == aInfPerApur[nCntInfApu, 1] .And. aEstLotApur[nCntEstApu, 6] == aInfPerApur[nCntInfApu, 2]//aInfPerApur -> aEstLotApur | ideDmDev + codCateg
							For nCntRemApu := 1 To Len(aRemPerApur)
								If aRemPerApur[nCntRemApu, 3] == aEstLotApur[nCntEstApu, 5] .And. aRemPerApur[nCntRemApu, 4] == aEstLotApur[nCntEstApu, 6]+aEstLotApur[nCntEstApu, 1]+aEstLotApur[nCntEstApu, 2]+aEstLotApur[nCntEstApu, 3]//ideEstabLot -> aRemPerApur | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao
									If lFirstMv
										lFirstMv	:= .F.
										For nCntInfMV := 1 To Len(aInfMV)
											If aInfMV[nCntInfMV, 2] == aEvtRemun[nCntEvRem, 1]//aEvtRemun -> aInfMV | cpfTrab
												For nCntRemOE := 1 To Len(aRemOutEmp)
													If aRemOutEmp[nCntRemOE, 5] == aInfMV[nCntInfMV, 2]//aInfMV -> aRemOutEmp | cpfTrab
														oExcel:AddRow(cAba3, cTabela3, { SubStr(aDmDev[nCntDmDev, 1], 1, FwGetTamFilial), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aDmDev[nCntDmDev, 4]+" - "+aRemPerApur[nCntRemApu, 1], aRemOutEmp[nCntRemOE, 3], aInfMV[nCntInfMV, 1], aRemOutEmp[nCntRemOE, 1] + " - " + aRemOutEmp[nCntRemOE, 2], Val(aRemOutEmp[nCntRemOE, 4]) } )
													EndIf
												Next nCntRemOE
											EndIf
										Next nCntInfMV
									EndIf
									For nCntIteApu := 1 To Len(aItRemApur)
										If aItRemApur[nCntIteApu, 7] == aRemPerApur[nCntRemApu, 3] .And. aItRemApur[nCntIteApu, 8] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1]//remunPerApur -> aItRemApur | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
											oExcel:AddRow(cAba1, cTabela1, { SubStr(aDmDev[nCntDmDev, 1], 1, FwGetTamFilial), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aDmDev[nCntDmDev, 2], aDmDev[nCntDmDev, 1], aEstLotApur[nCntEstApu, 1]+" - "+aEstLotApur[nCntEstApu, 2], aEstLotApur[nCntEstApu, 3], aDmDev[nCntDmDev, 4]+" - "+aRemPerApur[nCntRemApu, 1], aRemPerApur[nCntRemApu, 2], aItRemApur[nCntIteApu, 1], aItRemApur[nCntIteApu, 16], Val(aItRemApur[nCntIteApu, 6]), aItRemApur[nCntIteApu, 9], aItRemApur[nCntIteApu, 10], aItRemApur[nCntIteApu, 11], aItRemApur[nCntIteApu, 12], aItRemApur[nCntIteApu, 13], aItRemApur[nCntIteApu, 14], aItRemApur[nCntIteApu, 15] } )
										EndIf
									Next nCntIteApu
									For nCntInfSau := 1 To Len(aInfSauCole)
										If aInfSauCole[nCntInfSau, 1] == aRemPerApur[nCntRemApu, 3] .And. aInfSauCole[nCntInfSau, 2] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1]//remunPerApur -> aItRemApur | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
											For nCntDetOpe := 1 To Len(aDetOper)
												If aDetOper[nCntDetOpe, 4] == aInfSauCole[nCntInfSau, 1] .And. aDetOper[nCntDetOpe, 5] == aInfSauCole[nCntInfSau, 2]//aInfSauCole -> aDetOper | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula
													If aScan( aItRemApur, { |x| x[7] == aRemPerApur[nCntRemApu, 3] .And. x[8] == aRemPerApur[nCntRemApu, 4]+aRemPerApur[nCntRemApu, 1] .And. x[9] == "9219"  } ) > 0
														For nCntDetPla := 1 To Len(aDetPlano)
															If aDetPlano[nCntDetPla, 6] == aDetOper[nCntDetOpe, 4] .And. aDetPlano[nCntDetPla, 7] == aDetOper[nCntDetOpe, 5]+aDetOper[nCntDetOpe, 1]//aDetOper -> aDetPlano | ideDmDev + codCateg + tpInsc + nrInsc + codLotacao + matricula + cnpjOper
																aAdd( aAuxDep, { SubStr(aDmDev[nCntDmDev, 1], 1, FwGetTamFilial), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aDmDev[nCntDmDev, 2], aDmDev[nCntDmDev, 1], aEstLotApur[nCntEstApu, 1]+" - "+aEstLotApur[nCntEstApu, 2], aEstLotApur[nCntEstApu, 3], aDmDev[nCntDmDev, 4]+" - "+aRemPerApur[nCntRemApu, 1], aDetOper[nCntDetOpe, 6], aDetOper[nCntDetOpe, 1], aDetOper[nCntDetOpe, 2], Val(aDetOper[nCntDetOpe, 3]), aDetPlano[nCntDetPla, 8], aDetPlano[nCntDetPla, 1], aDetPlano[nCntDetPla, 3], aDetPlano[nCntDetPla, 2], dToC(sToD(aDetPlano[nCntDetPla, 4])), Val(aDetPlano[nCntDetPla, 5]) } )
															EndIf
														Next nCntDetPla
														If Empty(aAuxDep)
															aAdd( aAuxDep, { SubStr(aDmDev[nCntDmDev, 1], 1, FwGetTamFilial), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aDmDev[nCntDmDev, 2], aDmDev[nCntDmDev, 1], aEstLotApur[nCntEstApu, 1]+" - "+aEstLotApur[nCntEstApu, 2], aEstLotApur[nCntEstApu, 3], aDmDev[nCntDmDev, 4]+" - "+aRemPerApur[nCntRemApu, 1], aDetOper[nCntDetOpe, 6], aDetOper[nCntDetOpe, 1], aDetOper[nCntDetOpe, 2], Val(aDetOper[nCntDetOpe, 3]), "", "", "", "", "", "" } )
														EndIf
														For nCntAuxDep := 1 To Len(aAuxDep)
															oExcel:AddRow(cAba2, cTabela2, aAuxDep[nCntAuxDep] )
														Next nCntAuxDep
														aAuxDep := {}
													Else
														aAdd( aRelIncons, { SubStr(aDmDev[nCntDmDev, 1], 1, FwGetTamFilial), aEvtRemun[nCntEvRem, 1], OemToAnsi(STR0079) } )//"Houve cálculo de plano de saúde, no entanto a(s) verba(s) está(ão) sem natureza 9219"
													EndIf
												EndIf
											Next nCntDetOpe
										EndIf
									Next nCntInfSau
								EndIf
							Next nCntRemApu
						EndIf
					Next nCntEstApu
				EndIf
			Next nCntInfApu
			For nCntInfAnt := 1 To Len(aInfPerAnt)
				If aInfPerAnt[nCntInfAnt, 1] == aDmDev[nCntDmDev, 3] .And. aInfPerAnt[nCntInfAnt, 2] == aDmDev[nCntDmDev, 1]+aDmDev[nCntDmDev, 2]//aDmDev -> aInfPerAnt | ideDmDev + codCateg
					For nCntIdeAdc := 1 To Len(aIdeADCAnt)
						If aIdeADCAnt[nCntIdeAdc, 7] == aInfPerAnt[nCntInfAnt, 1] .And. aIdeADCAnt[nCntIdeAdc, 8] == aInfPerAnt[nCntInfAnt, 2]//aInfPerAnt -> aIdeADCAnt | ideDmDev + codCateg
							For nCntIdePer := 1 To Len(aIdePer)
								If aIdePer[nCntIdePer, 2] == aIdeADCAnt[nCntIdeAdc, 7] .And. aIdePer[nCntIdePer, 3] == aIdeADCAnt[nCntIdeAdc, 8]+aIdeADCAnt[nCntIdeAdc, 2]//aIdeADCAnt -> aIdePer | ideDmDev + codCateg + tpAcConv
									For nCntEstAnt := 1 To Len(aEstLotAnt)
										If aEstLotAnt[nCntEstAnt, 5] == aIdePer[nCntIdePer, 2] .And. aEstLotAnt[nCntEstAnt, 6] == aIdePer[nCntIdePer, 3]+aIdePer[nCntIdePer, 1]//aIdePer -> aEstLotAnt | ideDmDev + codCateg + tpAcConv + perRef
											For nCntRemAnt := 1 To Len(aRemPerAnt)
												If aRemPerAnt[nCntRemAnt, 3] == aEstLotAnt[nCntEstAnt, 5] .And. aRemPerAnt[nCntRemAnt, 4] == aEstLotAnt[nCntEstAnt, 6]+aEstLotAnt[nCntEstAnt, 1]+aEstLotAnt[nCntEstAnt, 2]+aEstLotAnt[nCntEstAnt, 3]//aEstLotAnt -> aRemPerAnt | ideDmDev + codCateg + tpAcConv + perRef + tpInsc + nrInsc + codLotacao
													For nCntIteAnt := 1 To Len(aItRemAnt)
														If aItRemAnt[nCntIteAnt, 7] == aRemPerAnt[nCntRemAnt, 3] .And. aItRemAnt[nCntIteAnt, 8] == aRemPerAnt[nCntRemAnt, 4]+aRemPerAnt[nCntRemAnt, 1]//aRemPerAnt -> aItRemAnt | ideDmDev + codCateg + tpAcConv + perRef + tpInsc + nrInsc + codLotacao + matricula
															oExcel:AddRow(cAba4, cTabela4, { SubStr(aDmDev[nCntDmDev, 1], 1, FwGetTamFilial), aEvtRemun[nCntEvRem, 1], aEvtRemun[nCntEvRem, 2], aDmDev[nCntDmDev, 2], aDmDev[nCntDmDev, 1], Iif( ValType(aIdeADCAnt[nCntIdeAdc, 1]) == "C", dToC( sToD(aIdeADCAnt[nCntIdeAdc, 1]) ), ""), aIdeADCAnt[nCntIdeAdc, 2], aIdeADCAnt[nCntIdeAdc, 3], Iif( ValType(aIdeADCAnt[nCntIdeAdc, 4]) == "C", dToC( sToD(aIdeADCAnt[nCntIdeAdc, 1]) ), ""), aIdePer[nCntIdePer, 1], aEstLotAnt[nCntEstAnt, 1]+" - "+aEstLotAnt[nCntEstAnt, 2], aEstLotAnt[nCntEstAnt, 3], aDmDev[nCntDmDev, 4]+" - "+aRemPerAnt[nCntRemAnt, 1], aRemPerAnt[nCntRemAnt, 2], aItRemAnt[nCntIteAnt, 1], aItRemAnt[nCntIteAnt, 16], Val(aItRemAnt[nCntIteAnt, 6]), aItRemAnt[nCntIteAnt, 9], aItRemAnt[nCntIteAnt, 10], aItRemAnt[nCntIteAnt, 11], aItRemAnt[nCntIteAnt, 12], aItRemAnt[nCntIteAnt, 13], aItRemAnt[nCntIteAnt, 14], aItRemAnt[nCntIteAnt, 15] } )
														EndIf
													Next nCntIteAnt
												EndIf
											Next nCntRemAnt
										EndIf
									Next nCntEstAnt
								EndIf
							Next nCntIdePer
						EndIf
					Next nCntIdeAdc
				EndIf
			Next nCntInfAnt
		EndIf
	Next nCntDmDev
Next nCntEvRem

For nCntFDem := 1 To Len(aFuncDem)
	oExcel:AddRow(cAba5, cTabela5, { aFuncDem[nCntFDem, 1], aFuncDem[nCntFDem, 2], aFuncDem[nCntFDem, 3] } )
Next nCntFDem

For nCntIncons := 1 To Len(aRelIncons)
	oExcel:AddRow(cAba6, cTabela6, { aRelIncons[nCntIncons, 1], aRelIncons[nCntIncons, 2], aRelIncons[nCntIncons, 3] } )
Next nCntIncons

oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0134), OemToAnsi(STR0139) } )//"Tipos de Estabelecimento"##"1-CNPJ | 2-CPF | 3-CAEPF | 4-CNO | 5-CGC"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0135), OemToAnsi(STR0140) } )//"Indicador Simples"##"1-Contribuição Substituída Integralmente | 2-Contribuição não substituída | 3-Contribuição não substituída concomitante com contribuição substituída"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0136), OemToAnsi(STR0141) } )//"Tipo da Verba"##"1-Provento | 2-Desconto | 3-Base (Provento) | 4-Base (Desconto)"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0137), OemToAnsi(STR0142) } )//"Tipos de Dependente"##"01-Cônjuge | 02-Companheiro(a) com o(a) qual tenha filho ou viva há mais de 5 (cinco) anos ou possua Declaração de União Estável | 03-Filho(a) ou enteado(a) | 04-Filho(a) ou enteado(a), universitário(a) ou cursando escola técnica de 2º grau"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0137), OemToAnsi(STR0143) } )//"Tipos de Dependente"##"06-Irmão(ã), neto(a) ou bisneto(a) sem arrimo dos pais, do(a) qual detenha a guarda judicial | 07-Irmão(ã), neto(a) ou bisneto(a) sem arrimo dos pais, universitário(a) ou cursando escola técnica de 2° grau, do(a) qual detenha a guarda judicial"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0137), OemToAnsi(STR0144) } )//"Tipos de Dependente"##"09-Pais, avós e bisavós | 10-Menor pobre do qual detenha a guarda judicial | 11-A pessoa absolutamente incapaz, da qual seja tutor ou curador | 12-Ex-cônjuge | 99-Agregado/Outros"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0138), OemToAnsi(STR0145) } )//"Indicativo de Tipo de Recolhimento MV"##"1-O declarante aplica a alíquota de desconto do segurado sobre a remuneração por ele informada (o percentual da alíquota será obtido considerando a remuneração total do trabalhador)"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0138), OemToAnsi(STR0146) } )//"Indicativo de Tipo de Recolhimento MV"##"2-O declarante aplica a alíquota de desconto do segurado sobre a diferença entre o limite máximo do salário de contribuição e a remuneração de outra(s) empresa(s) para as quais o trabalhador informou que houve o desconto"
oExcel:AddRow(cAba7, cTabela7, { OemToAnsi(STR0138), OemToAnsi(STR0147) } )//"Indicativo de Tipo de Recolhimento MV"##"3- O declarante não realiza desconto do segurado, uma vez que houve desconto sobre o limite máximo de salário de contribuição em outra(s) empresa(s)"

If !Empty(oExcel:aWorkSheet)
    oExcel:Activate() //ATIVA O EXCEL
    oExcel:GetXMLFile(cArquivo)

    If !IsBlind()
		CpyS2T(cDefPath+cArquivo, cPath)
		If ApOleClient( "MSExcel" )
			oExcelApp := MsExcel():New()
			oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
			oExcelApp:SetVisible(.T.)
		EndIf
	EndIf
EndIf

Return

/*/{Protheus.doc} fNumId()
Função que busca NumID na SRK
@type function
@author lidio.oliveira
@since 12/12/2019
@version 1.0
@param cChave		= Filial + Matrícula + Verba
@param cDataMin		= Data de mínima de pesquisa
@return cNumId		= Retorna NumID
/*/
Static Function fNumId( cChave, cDataMin)

Local cNumId	:= ""
Local aArea		:= GetArea()

DEFAULT cChave		:= ""
DEFAULT cDataMin	:= ""

dbSelectArea( "SRK" )
SRK->(dbSetOrder(1))
If SRK->( Dbseek( cChave ) )
	If !Empty(SRK->RK_NUMID) .And. !Empty(SRK->RK_MESDISS)
		cNumId := SRK->RK_NUMID
	EndIf
EndIf

RestArea(aArea)

Return cNumId

/*/{Protheus.doc} fBuscaRJJ
Pesquisa os processos cadastrados para o funcionário na tabela RJJ
@type      	Static Function
@author Allyson Mesashi
@since 04/03/2020
@version	1.0
@param cCPF			= CPF do funcionário
@return aProc		= Processo do Funcionário
/*/
Static Function fBuscaRJJ( cCPF, cPeriodo )

Local aProc		:= {}

RJJ->( dbSetOrder(2) )
If RJJ->( dbSeek( cCPF ) )
	While RJJ->( !EoF() ) .And. RJJ->RJJ_CPF == cCPF
		If RJJ->RJJ_COMPET <= cPeriodo
			If aScan( aProc, { |x| x[1]+x[2]+x[3] } ) == 0
				aAdd( aProc, { RJJ->RJJ_TP, RJJ->RJJ_NRPROC, RJJ->RJJ_CSUSP }  )
			EndIf
		EndIf
		RJJ->( dbSkip() )
	EnddO
EndIf

Return aProc