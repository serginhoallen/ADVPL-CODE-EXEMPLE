#include "FINR140.CH"
#Include "PROTHEUS.Ch"
#INCLUDE "fwcommand.ch"
#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "SET.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"                                                 

#DEFINE DESCRICAO	1
#DEFINE ORIG		2
#DEFINE PAGAR		3
#DEFINE RECEB		4
#DEFINE DISPO		5                            

#DEFINE DISPONIVEL	2

#DEFINE DT_VENC		1
#DEFINE PREFIXO		2
#DEFINE TITUL		3
#DEFINE TIPO		4
#DEFINE EMISSAO		5
#DEFINE FORNEC		6
#DEFINE NOM_FORNEC	7
#DEFINE HISTORICO	8
#DEFINE VL_ORIG		9
#DEFINE VL_PAG		10
#DEFINE VL_REC		11
#DEFINE VL_DIS		12
#DEFINE TAXA		13
#DEFINE OBSERV		14
#DEFINE DESC_TOTAL	15

Static lFWCodFil := FindFunction("FWCodFil")
Static nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )
Static lGestao   := ( nTamFilial > 2 )

// 17/08/2009 - Compilacao para o campo filial de 4 posicoes
// 18/08/2009 - Compilacao para o campo filial de 4 posicoes

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FINR140	³ Autor ³ Daniel Tadashi Batori ³ Data ³ 12.09.06 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fluxo de Caixa Analitico												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR140(void)														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function VEDF140X()
Local oReport

fCriaTRBC7()

oReport := ReportDef()
oReport:SetPreview(.F.)

oReport:PrintDialog()
If Select("TMPC7") <> 0
	dbSelectArea("TMPC7")
	dbCloseArea("TMPC7")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Daniel Batori         ³ Data ³ 11.08.06 ³±±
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
Local oSection1, oSection2, oSection3, oSection4
Local nTamDesc
Local cPictVal
Local nTamVal, nTamTit
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI()
Local oSecFil	:= Nil


oReport := TReport():New("FINR140",STR0004,"VEDF140X",{|oReport| ReportPrint(oReport)},STR0001+STR0002+STR0003)
oReport:SetLandScape(.T.) 
oReport:DisableOrientation()
/*
GESTAO - inicio */
oReport:SetUseGC(.F.)
/* GESTAO - fim
*/
///Ajusta()
If lPrjCni 
	pergunte("VEDF140X",.T.)
Else
	pergunte("VEDF140X",.F.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				// Nro de Dias 								  ³
//³ mv_par02				// Moeda 										  ³
//³ mv_par03				// Imprime Por Filial ou Empresa 		  ³
//³ mv_par04				// Considera Pedidos de Vendas			  ³
//³ mv_par05				// Considera Pedidos de Compras			  ³
//³ mv_par06				// Considera Vencidos						  ³
//³ mv_par07				// Considera Comissoes						  ³
//³ mv_par08				// Considera Moedas							  ³
//³ mv_par09				// Do Prefixo       							  ³
//³ mv_par10				// At‚ o Prefixo       						  ³
//³ mv_par11				// Retroativo?         						  ³ 
//³ mv_par12				// Outras Moedas?    				        ³
//³ mv_par13				// Lista abatimentos?				        ³
//³ mv_par14   			// Tit. Emissao Futura                   ³
//³ mv_par15   			// Considera limite de credito ?			  ³
//³ mv_par16   			// Tipo de Saldo ?							  ³
//³                        (Normal/Conciliado/Nao Conciliado)	  ³
//³ mv_par17   			// Compoe Saldo por?		(Data da Baixa/  ³
//³                        Data de Credito/Data Digitacao)   	  ³
//³ mv_par19   			// Lista Estorno?		                       ³
//³ mv_par20   			// Visao Gerencial Financeira            ³
//³ mv_par20 (ARG)		// Considera Solic. Fundo                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTamTit  := TamSX3("E2_NUM")[1] + TamSX3("E2_PARCELA")[1]
cPictVal := PesqPict("SE2","E2_VALOR")
nTamVal	 := TamSX3("E2_VALOR")[1]+6
nTamHist := IIf(cPaisLoc=="BRA",21,22) //Define o tamanho da coluna Historico de acordo com a localizacao para que os valores sejam alinhados corretamente

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Daniel Batori          ³ Data ³10.07.06	³±±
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local aCabec1:={"Aplicação                 ","Disponibilidade","         ","      ","      "}
Local aCabec2:={"Banco                     ","Disponibilidade"}
Local aCabec3:={"Data Ref","Prf","Numero-PC","Tipo","Dt Emiss","Cli/For","Nome Cliente/Fornecedor","Historico      ","Vlr Original","      a Pagar","    a Receber","    Disponivel","Observacoes    ","   ","   "}
Local aCabec4:={"Codigo-Nome do Fornecedor","Prf-Numero-Parc.","Tp","Natureza","Data de Emissao","Data de Vencto","Vencto Real","Valor Original","Tit Vencidos Valor nominal","Tit Vencidos Valor corrigido","Titulos a vencer Valor nominal","Historico(Vencidos+Vencer)","C.Custo"}
Local aCabec5:={"Data   ","        A pagar","      A receber","    Saldo Final"}
Local aDados1:={}
Local aDados2:={}
Local aDados5:={}
Local cArqTmp	 := ""            	// Arquivo temporario das movimentacoes
Local lPrjCni	 := FindFunction("ValidaCNI") .And. ValidaCNI()

LOCAL cbCont,CbTxt
LOCAL nDias
LOCAL nValor
LOCAL w
LOCAL nTotSaidas
LOCAL dDataVenc
LOCAL lAchou	:= .F.
LOCAL dDataAte
LOCAL dDataImp
LOCAL limite			:= 220
LOCAL lContinua			:= .T.
LOCAL lFirst			:= .T.
LOCAL nDispon			:= 0
LOCAL nDisponA			:= 0
LOCAL nTAplic			:= 0
LOCAL nEl				:= 0
LOCAL aContas			:= {}
LOCAL nDiasInt			:= 0
LOCAL nJurDiario		:= 0
LOCAL nValJuros		:= 0
LOCAL nValGanho		:= 0
LOCAL aValAplic      := 0
LOCAL nTotTitR			:= 0
LOCAL nTotTitP			:= 0
LOCAL nTotGTitR		:= 0
LOCAL nTotGTitP		:= 0
LOCAL nRecHoje			:= 0
LOCAL nPagHoje			:= 0
Local nChqPend			:= 0
LOCAL nTotAplic		:= 0
LOCAL nTotResg			:= 0
LOCAL nTotEntradas	:= 0
LOCAL aAplic			:= {}
LOCAL aResgate			:= {}
LOCAL aBancosA			:= {}
LOCAL aBancosR			:= {}
LOCAL nSalDup			:= 0
LOCAL cArqSA6			:= " "
LOCAL cArqSE1			:= " "
LOCAL cArqSE2			:= " "
LOCAL cArqSE5			:= " "
LOCAL cArqSEG			:= " "
LOCAL cArqSEH			:= " "
LOCAL cCondSE1			:= " "
LOCAL cCondSE2			:= " "
LOCAL cCondSE5			:= " "
LOCAL nIndexSE3
LOCAL nIndexSE1
LOCAL nIndexSE2
LOCAL nIndexSE5
LOCAL nIndexSEG
LOCAL nIndexSEH
LOCAL nIndexFJA
LOCAL nApagVenc		:= 0 
LOCAL nArecVenc		:= 0 
LOCAL nComissoes	:= 0
LOCAL cArqSE3		:= ""
Local dDtSE8        := Ctod("")
Local lSldSE8		:= .F.
Local nIndSE8		:= 1
Local cArqSE8       := ""
Local cArqFJA       := ""
Local nRegSa6       := 0
Local nRecSE8       := 0
Local nDecs			:= GetMv("MV_CENT"+(IIF(mv_par02 > 1 , STR(mv_par02,1),""))) 
Local nMoedaBco		:=	1
Local nMoeda        := mv_par02
Local cAplCotas   	:= GetMv("MV_APLCAL4")
Local nAscan
Local lDataInf := .F.
Local lAchouUm := .F.
Local nAbatim
Local nVlrImp	:= 0
Local dOldData	:= dDatabase
Local nLimCred := 0
Local j 
Local i         := 0 
Local lLibCheq := GetMv("MV_LIBCHEQ")=="N" // Para controlar os cheques pendentes de liberacao.
Local lChqLiber := .T.
Local lTxMoeda	:= .T.
Local cTitulo := OemToAnsi(STR0004)  // "Fluxo de Caixa Analitico"
Local nRegs
///Local cIpProj := GetMv("MV_IPPRJAP")
Local cIpProj := If(MV_PAR22==1,"S","N") 
Local dDataTrab
Local dDataVcOri     
Local nX             
Local aRecSE1	:={}          
Local nPos := 0
Local nAcumRc 	:= 0
Local nTotFutR := 0
Local aStru 	:= SE1->(DbStruct())
Local lImpFut  := .F.
Local lBxFut	:= .F.
Local lImpDev	:= .F.
Local lMovBco  := .F.  
Local lSldZera := IIF(mv_par18==1,.F.,.T.)
Local dVencRea		:= CtoD("")
///Local dDataVcOri	:= CtoD("")
Local nDiasRet		:= 0 
///Local nX			:= 0
Local lFirstTime := .F.

Local cFilSA6   := xFilial("SA6")
Local cFilSE5   := xFilial("SE5")
Local cFilSE2   := xFilial("SE2")
Local cFilSE1   := xFilial("SE1")
Local cFilSEG   := xFilial("SEG")
Local cFilFJA   := xFilial("FJA")
Local cFilSEH   := xFilial("SEH")

Local nValMoeda :=	0   
Local cNumMoeda := "M2_MOEDA"

Local lSolFund	:=  cPaisLoc == "ARG" .and. MV_PAR20 == 1
Local nTamEmp := Len(FwCodEmp())
/*
GESTAO - inicio */
Local nRegSM0		:= 0
Local nLenSelFil	:= 0
Local nLenFil		:= 0
Local cFilTmp		:= ""
Local aTmpFil		:= {}
Local cTmpFil		:= {}
Local aSM0			:= {}
Local aSelFil    	:= {}
Local nTamUnNeg		:= 0
Local nTamTit		:= 0
Local cFiLSel		:= ""
Local cTitRel		:= ""
Local aAplicSeh
Local dDataIniV
/* GESTAO - fim 
*/
Local cTitulo   := "Escolha a pasta"
Local nMascpad  := 0
Local cDirini   := "\"
Local lSalvar   := .F. /*.F. = Salva || .T. = Abre*/
Local nOpcoes   := GETF_LOCALHARD
Local lArvore   := .F. /*.T. = apresenta o árvore do servidor || .F. = não apresenta*/
Local cMascara  := "Todos os arquivos|."

targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes, lArvore)
targetDir:=strtran(targetDir,".") 

Private aDados4:={}
Private aDados3:={}

Aadd(aDados1,Array(5))
Aadd(aDados2,Array(2))
Aadd(aDados3,Array(15))
Aadd(aDados4,Array(13))
Aadd(aDados5,Array(4))

Private cErros 	:= ""
Private adCompras := {},adVendas:={}
Private aCompras	:= {},aVendas:={}
Private aPeriodo	:= {}

dDataIniV:=datavalida(ddatabase)

aadd(aPeriodo,{dDataIniV, 1})

For i:=1 to (ddatabase+mv_par01)-ddatabase+1
	dDataIniV+=1
	dDataIniV:=datavalida(dDataIniV)
    aadd(aPeriodo,{dDataIniV,i+1})
Next i

aAplicSeh := Aplicacoes(mv_par03==1,MV_PAR02)

//Ponto de entrada para escolha entre bancos com ou sem movimento
If ExistBlock("FA140MVB")
	lMovBco := ExecBlock("FA140MVB")
Endif

//GESTAO - inicio 
	If	!IsBlind() 
		If !lPrjCni 
			If lGestao .and. FindFunction("FwSelectGC")
				nRegSM0 := SM0->(Recno())
				If MV_PAR03 == 1	//filial
					aSelFil := FwSelectGC(.T.)
				Else
					aSelFil := FwSelectGC()
				Endif
			Else
				aSelFil := AdmGetFil(.F.,(MV_PAR03 == 1),"SE1")
			Endif
		Endif
	Endif
	
	If Empty(aSelFil)
		aSelFil := {cFilAnt}
		MV_PAR03 := 1
	Endif
	
		SM0->(DbGoTo(nRegSM0))
		/* imprime a lista de filiais selecionadas para o relatorio */
		If Len(aSelFil) > 1
			aSM0 := FWLoadSM0()
			nTamEmp := Len(FWSM0LayOut(,1))
			nTamUnNeg := Len(FWSM0LayOut(,2))
		
		Endif
	

If mv_par03 == 2 .Or. !Empty(aSelFil)	// Imprime Por Filial ou Empresa		/* GESTAO */

	// Contas a receber
	dbSelectArea("SE1")
	cArqSE1 := SubStr(criatrab("",.f.),1,7)+"A"
	IndRegua("SE1",cArqSE1,"DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE1 := RetIndex("SE1") + 1
	#IFNDEF TOP
		SE1->(dbSetIndex(cArqSE1+OrdBagExt()))
	#ENDIF
	dbSetOrder( nIndexSE1 ) 
	
	// Contas a pagar
	dbSelectArea("SE2")
	cArqSE2 := SubStr(criatrab("",.f.),1,7)+"B"
	IndRegua("SE2",cArqSE2,"DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE2 := RetIndex("SE2") + 1
	#IFNDEF TOP
		SE2->(dbSetIndex(cArqSE2+OrdBagEXT()))
	#ENDIF
	dbSetOrder( nIndexSE2 )
		
	// Movimentacao bancaria
	dbSelectArea("SE5")
	cArqSE5 := SubStr(criatrab("",.f.),1,7)+"C"
	IndRegua("SE5",cArqSE5,"DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE5 := RetIndex("SE5") + 1
	#IFNDEF TOP
		SE5->(dbSetIndex(cArqSE5+OrdBagEXt()))
	#ENDIF

	//Contas Correntes
	dbSelectArea("SA6")
	If !Empty(xFilial("SA6"))
		dbSelectArea("SA6")
		cArqSA6 := CriaTrab(,.F.)
		IndRegua("SA6",cArqSA6,"A6_COD+A6_AGENCIA+A6_NUMCON",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		nIndSA6 := RetIndex("SA6") + 1
		#IFNDEF TOP
			dbSetIndex(cArqSA6+OrdBagExT())
		#ENDIF
		dbSetOrder(nIndSA6)
	Endif

	// Saldo Bancario
	dbSelectArea("SE8")
	cArqSE8 := CriaTrab(,.F.)
	IndRegua("SE8",cArqSE8,"E8_BANCO+E8_AGENCIA+E8_CONTA+DTOS(E8_DTSALAT)",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndSE8 := RetIndex("SE8") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE8+OrdBagExT())
	#ENDIF
	dbSetOrder(nIndSE8)

	// Aplicacoes e emprestimos
	dbSelectArea("SEG")
	cArqSEG := SubStr(criatrab("",.f.),1,7)+"D"
	IndRegua("SEG",cArqSEG,"DTOS(EG_DATARES)+EG_BANCO+EG_AGENCIA+EG_CONTA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	SEG->(dbCommit())
	nIndexSEG := RetIndex("SEG") + 1
	#IFNDEF TOP
		SEG->(dbSetIndex(cArqSEG+OrdBagEXT()))
	#ENDIF

	// Aplicacoes e emprestimos
	dbCommit()
	dbSelectArea("SEH")
	cArqSEH := criatrab("",.f.)
	IndRegua("SEH",cArqSEH,"EH_STATUS+EH_APLEMP",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	SEH->(dbCommit())
	nIndexSEH := RetIndex("SEH") + 1
	#IFNDEF TOP
		SEH->(dbSetIndex(cArqSEH+OrdBagExt()))
	#ENDIF

	//Solicitacoes de Fundo  
	If lSolFund
		DbSelectArea("FJA")
		cArqFJA := CriaTrab(,.F.)
		IndRegua("FJA",cArqFJA,"DTOS(FJA_DATAPR)",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		nIndexFJA := RetIndex("FJA") + 1
		#IFNDEF TOP
			FJA->(DbSetIndex(cArqFJA+OrdBagExT()))
		#ENDIF

    Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria indice condicional temporario para analise das comissoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par07 == 1		// Analisa comissoes == Sim

	If Empty(cArqSE3)

		dbSelectArea("SE3")
		cArqSE3 := SubStr(criatrab("",.f.),1,7)+"E"
		cChave := "DTOS(E3_DATA)"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Condicao 1 - Somente filial 			  ³
		//³Condicao 2 - Todas filias (Empresa)	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			if mv_par03 == 1 .And. Empty(aSelFil)
				// Nao Alterar o ctod(01/01/80)
				cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'".AND.E3_FILIAL=="'+xFilial("SE3")+'"'
			else
				cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'"'
			endif
		#ELSE
			If mv_par03 == 1
				cCond := "EMPTY(E3_DATA) .and. E3_FILIAL == xfilial('SE3')"
			Else
				cCond := "EMPTY(E3_DATA)"
			Endif
		#ENDIF
		
		IndRegua("SE3",cArqSE3,cChave,,cCond,OemToAnsi(STR0008))  //"Selecionando Registros..."
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		#IFNDEF TOP
			SE3->(dbSetIndex(cArqSE3+OrdBagExt()))
		#ENDIF
		dbSetOrder(nIndexSE3)
		SE3->(DbGoTop())
	Else
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		#IFNDEF TOP
			SE3->(dbSetIndex(cArqSE3+OrdBagExt()))
		#ENDIF
		dbSetOrder( nIndexSE3 )
	Endif
Endif

cTitulo += " em "+GetMV("MV_MOEDA"+AllTrim(Str(mv_par02,2)))
dDataAte := dDataBase+mv_par01

IF mv_par02 != 1
	cSuf := AllTrim(Str(mv_par02,2))
	cabec1 := OemToAnsi(STR0009) //"Data Ref Prf Numero    PC Tipo Dt Emiss Cli/For               Nome Cliente/Fornecedor     Historico                  Valor Original          a Receber            a Pagar          Disponivel         Taxa do Dia    Observacoes"
	dbSelectArea("SM2")
	dbSeek( dDataBase )
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime disponibilidade Bancaria									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA6")
/* GESTAO - inicio */
If	!IsBlind()
	nLenSelFil := Len(aSelFil)
	If nLenSelFil == 0
		If ( MV_PAR03 == 1 )
			dbSeek( cFilSA6 )
		Else
			dbGotop()
		EndIf
	Else
		nPosFil := 0
		SA6->(DbGotop())
	Endif
Else

	nLenSelFil := 1
	/*
	If ( MV_PAR03 == 1 )
		SA6->(dbSeek( cFilSA6 ))
		SA6->(dbGotop())
	Else
		SA6->(dbGotop())
	EndIf
	*/
Endif
/* GESTAO - fim
*/
cSuf := AllTrim(Str(mv_par02,2,0))


While !SA6->(Eof()) .and. If(nLenSelFil == 0,If(MV_PAR03==1,SA6->A6_FILIAL == cFilSA6,.T.),.T.)
	/* GESTAO - inicio */
	If nLenSelFil > 0
		cFilTmp := AllTrim(SA6->A6_FILIAL)
		nLenFil := Len(cFilTmp)
		nPosFil := Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)})
		If nPosFil == 0
			SA6->(DbSkip())
			Loop
		Endif
	Else
		If mv_par03 == 2 
			If lGestao .and. Substring(SA6->A6_FILIAL, 1,nTamEmp) != Substring(cFilSA6, 1,nTamEmp )
		   		SA6->(dbSkip())
		   		Loop
			EndIf
		EndIf
	Endif
	/* GESTAO fim
	*/
	IF SA6->A6_FLUXCAI == "N"
		SA6->(dbSkip())
		Loop
	Endif
	nRegSa6 := RecNo()
	If lFirst
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se houve movimenta‡„o bancaria no dia da emissao do fluxo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE5")
		// 1-Verifica filial
		If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */			
			cCondSE5 := "!EOF() .and. E5_FILIAL == xFilial('SE5')"
		Else
			cCondSE5 := "!EOF()"
		Endif
		
		If mv_par03 == 1  // 1-Verifica Filial
			dbSetOrder(1)
			dbSeek( cFilSE5 + DTOS(dDataBase),.T. )
		Else
			dbSetOrder(nIndexSE5)
			dbSeek(DTOS(dDataBase),.T.)
		Endif
		
		While &cCondSE5
			/* 
			GESTAO - inicio */
			If nLenSelFil > 0
				cFilTmp := AllTrim(SE5->E5_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SE5->(DbSkip())
					Loop
				Endif
			Else
				If mv_par03 == 2
					If lGestao .and. Substring(SE5->E5_FILIAL,1,nTamEmp) != Substring(xFilial("SE5"),1, nTamEmp)
						dbSkip()
						Loop
					EndIf
				EndIf
			Endif
			/* GESTAO - fim 
			*/
			If mv_par14 == 1
			   If E5_DATA > dDataAte
			      Exit
			   EndIf			
			Else
			   If E5_DATA > dDataBase
			      Exit
			   EndIf						
			Endif   		
			
			IF mv_par03 == 1 .and. E5_FILIAL != cFilSE5
				Exit
			EndIF
			
			IF E5_SITUACA == "C" .or. E5_TIPODOC $ "JRşMTşDCşBAşCMşJ2şM2şD2şC2şV2şCXşCPüTL"
				dbSkip( )
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe baixas estornadas           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
				dbskip()
				loop
			EndIf
			nMoedaTit := BuscaMoeda()
        		
			If cPaisLoc	# "BRA".And.!Empty(SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA)
				SA6->(DbSetOrder(1))
				SA6->(DbSeek(xFilial()+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA))
				nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
			Else
				nMoedaBco	:=	1
			Endif

			If mv_par12 = 2
				If nMoedaBco <> nMoeda   
					SE5->(dbSkip())
					Loop
				EndIf
			EndIf
			
			IF E5_TIPODOC == "AP"  .And. E5_RECPAG = "P"     //Aplicacoes
				nTotAplic += xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosA,E5_BANCO)
				IF nEl == 0
					AADD(aBancosA,E5_BANCO)
					AADD(aAplic,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aAplic[nEl][2] += xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf
			ElseIf E5_TIPODOC == "AP" .And. E5_RECPAG = "R"      //Estorno de Aplicacoes
				nTotAplic -= xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosA,E5_BANCO)
				IF nEl == 0
					AADD(aBancosA,E5_BANCO)
					AADD(aAplic,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aAplic[nEl][2] -= xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf
			ElseIf E5_TIPODOC == "RF" .And. E5_RECPAG = "R"  //Resgates
				nTotResg += xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosR,E5_BANCO)
				IF nEl == 0
					AADD(aBancosR,E5_BANCO)
					AADD(aResgate,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aResgate[nEl][2]+=xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf
			ElseIf E5_TIPODOC == "RF" .And. E5_RECPAG = "P"  //Estorno de Resgates
				nTotResg -= xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosR,E5_BANCO)
				IF nEl == 0
					AADD(aBancosR,E5_BANCO)
					AADD(aResgate,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aResgate[nEl][2]-=xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf	
			ElseIf E5_TIPODOC == "EP" .And. E5_RECPAG=="R" // Emprestimo
				nRecHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "EP" .And. E5_RECPAG=="P" // Estorno de Emprestimo
				nRecHoje -= Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "PE" .And. E5_RECPAG=="P" // Pagamento de emprestimo
				nPagHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "PE" .And. E5_RECPAG=="R" // Estorno de pagamento de emprestimo
				nPagHoje -= Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "RA" .And. E5_RECPAG=="R" .And. E5_DATA <> dDataBase  // Pagamento Antecipado
				nPagHoje -= Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1))												 									 
			ElseIf E5_RECPAG == "R" .And. ! E5_TIPODOC $ "EP#PE#AP#RF"
				// Movimento a receber que nao seja emprestimo nem pagto de emprestimo
				nRecHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_RECPAG == "P" .And. ! E5_TIPODOC $ "EP#PE#AP#RF"
				If lLibCheq
					// Pesquisa cheque pendentes de liberacao
					SEF->(DbSetOrder(3))									 
					If SEF->(MsSeek(xFilial("SEF")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_NUMCHEQ+E5_SEQ))) .And.;
						SEF->EF_LIBER $ " N"
						nChqPend += SEF->EF_VALOR
					Else
						// Movimento a pagar que nao seja emprestimo nem pagto de emprestimo
						nPagHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
										 xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1))	 
					Endif	
				Else
					// Movimento a pagar que nao seja emprestimo nem pagto de emprestimo
					nPagHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1))	 
				Endif	
			EndIf
			
			dbSkip()
			
		End

		IF (nPagHoje+nRecHoje+nTotAplic+nTotResg+nChqPend) != 0
			adados1[len(adados1)][DESCRICAO] := STR0010  //"Movimentacao na data ate a hora da emissao"
			nTotEntradas := nTotResg + nRecHoje
			nTotSaidas	 := nTotAplic + nPagHoje + nChqPend
			aadd(aDados1,Array(len(aDados1[1])))

			adados1[len(adados1)][DESCRICAO] := STR0011 + Replicate(".",109)   //"Aplicacoes "
			adados1[len(adados1)][PAGAR] := If(mv_par02 == 1,nTotAplic,nTotAplic / &('SM2->M2_MOEDA'+cSuf)) 
			aadd(aDados1,Array(len(aDados1[1])))

			IF nTotAplic>0
				For w := 1 To Len(aBancosA)
					adados1[len(adados1)][DESCRICAO] := PadR(Space(4) + aAplic[w][1] , 9)
					dbSelectArea("SA6")
					If ( xFilial("SA6") == Space(nTamFilial) )
						dbSeek( cFilSA6 + aAplic[w][1] )
					Else
						dbSeek(aAplic[w,3]+aAplic[w][1])
					EndIf

					adados1[len(adados1)][DESCRICAO]	+= AllTrim(A6_NREDUZ)+Replicate(".",90-Len(AllTrim(A6_NREDUZ)))
					adados1[len(adados1)][ORIG] 		:=  IIF(mv_par02==1,aAplic[w][2],aAplic[w][2]/&('SM2->M2_MOEDA'+cSuf))	
					aadd(aDados1,Array(len(aDados1[1])))
				Next w
			EndIF

			adados1[len(adados1)][DESCRICAO] := STR0012 + Replicate(".",111)  //  "Resgates "
			adados1[len(adados1)][RECEB] := IIF(mv_par02==1,nTotResg,nTotResg/&('SM2->M2_MOEDA'+cSuf))	 
			aadd(aDados1,Array(len(aDados1[1])))
				
			IF nTotResg>0
				For w:=1 To Len(aBancosR)

					adados1[len(adados1)][DESCRICAO] := Space(4) + aResgate[w][1]
					dbSelectArea("SA6")
					If ( xFilial("SA6") == Space(nTamFilial) )
						dbSeek( cFilSA6 + aResgate[w][1] )
					Else
						dbSeek(aResgate[w,3]+aResgate[w][1])
					EndIf

					adados1[len(adados1)][DESCRICAO] := sPACE(9) + AllTrim(A6_NREDUZ) + Replicate(".",90-Len(AllTrim(A6_NREDUZ)))
					adados1[len(adados1)][ORIG] := IIF(mv_par02==1,aResgate[w][2],aResgate[w][2]/&('SM2->M2_MOEDA'+cSuf))  
					aadd(aDados1,Array(len(aDados1[1])))
				Next w
			EndIF

			adados1[len(adados1)][DESCRICAO] := STR0013 + Replicate(".",106)  //"Outras Saidas "
			adados1[len(adados1)][PAGAR] := IIF(mv_par02==1,nPagHoje,nPagHoje/&('SM2->M2_MOEDA'+cSuf))
			aadd(aDados1,Array(len(aDados1[1])))

			If lLibCheq
				adados1[len(adados1)][DESCRICAO] := STR0028+Replicate(".",90) // "Cheques pendentes de liberacao"
				adados1[len(adados1)][PAGAR] := If(mv_par02==1,nChqPend,nChqPend/&('SM2->M2_MOEDA'+cSuf))
				aadd(aDados1,Array(len(aDados1[1])))
			Endif	

			adados1[len(adados1)][DESCRICAO] := STR0014 + Replicate(".",104)  //"Outras Entradas "
			adados1[len(adados1)][RECEB] := IIF(mv_par02==1,nRecHoje,If(SEH->EH_MOEDA > 1,nRecHoje,nRecHoje/&('SM2->M2_MOEDA'+cSuf)))  
			aadd(aDados1,Array(len(aDados1[1])))
	
			adados1[len(adados1)][DESCRICAO] := STR0015 + Replicate(".",90)  //"Totais ate a hora da emissao "
			adados1[len(adados1)][PAGAR] := If(mv_par02==1,nTotSaidas,If(SEH->EH_MOEDA > 1,nTotSaidas,nTotSaidas/&('SM2->M2_MOEDA'+cSuf)))	
			adados1[len(adados1)][RECEB] := If(mv_par02==1,nTotEntradas,If(SEH->EH_MOEDA > 1,nTotEntradas,nTotEntradas/&('SM2->M2_MOEDA'+cSuf)))  
			aadd(aDados1,Array(len(aDados1[1])))
				
			nPagHoje := 0
			nRecHoje := 0
			nTotAplic:= 0 
			nTotResg := 0
		EndIF
			
	EndIF

	dbSelectArea("SA6")
	dbGoTo(nRegSa6)
	dbSelectArea("SE8")
	dbSetOrder( nIndSE8 )
	If !(dbSeek(If((MV_PAR03==1 .And. nLenSelFil == 0),xFilial(),"")+SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON+DtoS(dDataBase),.t.))	/* GESTAO */
		dbSkip( -1 )
		dDtSE8  := SE8->E8_DTSALAT
		lSldSE8 := .F. 
		nRecSE8 := SE8->(RECNO())
		/*
		GESTAO - inicio */ 
		While (  !Bof() .And. If((MV_PAR03==1 .And. nLenSelFil == 0),xFilial()==SE8->E8_FILIAL, .T. ) .And.;
						SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
						SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
						SE8->E8_DTSALAT == dDtSE8 )
			If nLenSelFil > 0
				cFilTmp := AllTrim(SE8->E8_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SE8->(DbSkip())
					Loop
				Endif
			Else
				If mv_par03 == 2 
					If lGestao .and. Substring(xFilial(),1,nTamEmp)!= Substring(SE8->E8_FILIAL,1,nTamEmp)
						SE8->(DbSkip())
						Loop
					EndIf
				EndIf
			Endif
		/* GESTAO - fim
		*/
			nRecSE8 := SE8->(RECNO())
			dbSkip(-1)	
			lSldSE8 := .T.
		EndDo
		
		If ( lSldSE8 )
			If SE8->(Bof())
				dbGoTo(nRecSE8)
			Else
				dbSkip()
			Endif
		EndIf
	EndIf
	
	nValor := 0
	/*
	GESTAO - inicio */
	While ( !Eof() .And. If((mv_par03==1 .And. nLenSelFil == 0),xFilial("SE8")==SE8->E8_FILIAL,.T. ) .And.;
			SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
		  	SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
		   SE8->E8_DTSALAT <= dDataBase)
		If nLenSelFil > 0
			cFilTmp := AllTrim(SE8->E8_FILIAL)
			nLenFil := Len(cFilTmp)
			If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
				SE8->(DbSkip())
				Loop
			Endif
		Else
			If mv_par03 == 2 
				If lGestao .and. Substring(xFilial("SE8"),1,nTamEmp )!= Substring(SE8->E8_FILIAL,1,nTamEmp)
					SE8->(DbSKip())
					Loop
				EndIf
			EndIf
		Endif
	/* GESTAO - fim
	*/
		If mv_par16 == 1			//Normal
			nValor += xMoeda(SE8->E8_SALATUA,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
		ElseIf mv_par16 == 2   //Conciliado
			nValor += xMoeda(SE8->E8_SALRECO,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
		ElseIf mv_par16 == 3   //Nao Conciliado
			nValor += xMoeda(SE8->E8_SALATUA-SE8->E8_SALRECO,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
		EndIf
		dbSkip()
	Enddo
	
	If mv_par15 == 1 // Se considera limite de credito
		nLimCred := xMoeda(SA6->A6_LIMCRED,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
	Endif	
	
	//valida a impressao de banco sem movimentacao, de acordo com o resultado do ponto de entrada FA140MVB	
	If !(lSldZera .And. nValor == 0) .And. (Iif(lMovBco,nValor+nLimCred != 0,.T.))	
		If lFirst
			adados2[len(adados2)][DESCRICAO] := STR0016  //"Disponibilidade imediata"
			adados2[len(adados2)][2] := 0  //"Disponibilidade imediata"
			aadd(aDados2,Array(len(aDados2[1])))
			lFirst := .f.
		EndIf
	
		adados2[len(adados2)][DESCRICAO] := PADR(SA6->A6_NREDUZ,15) + "  (" + SA6->A6_COD + ")" + ;
										Space(6)+"  AG: " + PADR(SA6->A6_AGENCIA,TamSX3("A6_AGENCIA")[1]) + "  C/C: " +;
										SA6->A6_NUMCON
		adados2[len(adados2)][DISPONIVEL] := nValor
		aadd(aDados2,Array(len(aDados2[1])))
	
		If mv_par15 == 1
			adados2[len(adados2)][DESCRICAO] := STR0027 + Replicate(".",134)  //"Limite de Credito: "
			adados2[len(adados2)][DISPONIVEL] := nLimCred
			aadd(aDados2,Array(len(aDados2[1])))
		Endif	
				
	Endif
	nDispon += (nValor+nLimCred)
	
	
	dbSelectArea("SA6")
	// Se emitido por empresa e o SA6 for Exclusivo, posiciono na proxima conta diferenciada
	// ja que a rotina ja aglutinou os saldos de contas identicas (Bco/Age/Cta) que existam 
	// nas diferentes filiais
//	If mv_par03 == 2 .And. !Empty(xFilial("SA6"))
		// Vai para proximo bco+agencia+conta, caso a data do saldo seja maior que a data do saldo
		// atual e o bco+agencia+conta sejam os mesmos do registro atual do SE8.
//		SA6->(MsSeek(IncLast(SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON),.T.))
		
//		If nRegSa6 == SA6->(Recno())
           //--- Evita que entre em Loop infinito
//		   Exit
//		EndIf

//	Else
	dbGoTo(nRegSa6)
	SA6->(dbSkip())
//	Endif
	
	lFirst := .f.
		
End

IF (nRegSa6 != 0)
	adados2[len(adados2)][DESCRICAO] := "(A) Disponivel Bancos " + Replicate(".",135)  //"Total Disponivel "
	adados2[len(adados2)][DISPONIVEL] := nDispon
	aadd(aDados2,Array(len(aDados2[1])))
    nDisponA+=nDispon
EndIF


If cIpProj =="S"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe aplica‡„o a ser resgatada no dia				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEG")
	If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
		dbSetOrder(2)
		dbSeek( cFilSEG + Dtos(dDataBase) )
	Else
		dbSetOrder(nIndexSEG)
		dbSeek(Dtos(dDataBase))
	Endif
	
	lAchou :=.f.
	While !Eof() .And. EG_DATARES <=DataBase+mv_par01
		/*
		GESTAO - inicio */
		If nLenSelFil > 0
			cFilTmp := AllTrim(SEG->EG_FILIAL)
			nLenFil := Len(cFilTmp)
			If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
				SEG->(DbSkip())
				Loop
			Endif
		Else
			IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
				Exit
			End
		Endif
		/* GESTAO - fim
		*/
		If SEG->EG_TIPO == "EMP"
			dbSkip( )
			Loop
		End
		nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
		nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
		nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
		nValGanho := nValJuros-EG_VALOR
		nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
/*
		IF mv_par02 == 1
			nDispon += nValJuros
		Else
			dbSelectArea("SM2")
			dbSeek( dDatabase )
			nDispon += nValJuros/&('SM2->M2_MOEDA'+cSuf)
		EndIF
*/
		dbSelectArea("SEG")
		
		IF !lAchou
			adados3[len(adados3)][DESC_TOTAL] := DtoC(EG_DATARES)
		EndIF
		
		///			adados3[len(adados3)][HISTORICO] := PadR(adados3[len(adados3)][HISTORICO],09) + "Proj.Resgate Aplicacao " + EG_TIPO + " - " + EG_BANCO  //"Proj.Resgate de Aplicacao "
		adados3[len(adados3)][HISTORICO] := "Proj.Resgate Aplicacao " + EG_TIPO + " - " + EG_BANCO  //"Proj.Resgate de Aplicacao "
		adados3[len(adados3)][VL_ORIG] := If(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf))
		adados3[len(adados3)][VL_REC] := If(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		adados3[len(adados3)][VL_DIS] := nDispon
		
		
		
		
		IF mv_par02!=1 .and. !lAchou
			dbSelectArea("SM2")
			dbSeek(dDataBase)
			adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
		EndIF
		
		lAchou:=.T.
		
		lBxFut := .T.
		lImpDev := .T.
		aadd(aDados3,Array(len(aDados3[1])))
		
		dbSelectArea("SEG")
		nTotTitR	+= IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		dbSkip()
	EndDo
	
	dbSelectArea("SEH")
	If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
		dbSetOrder(2)
		dbSeek(xFilial("SEH")+"A")
	Else
		dbSetOrder(nIndexSEH)
		dbSeek("A")
	Endif
	
	lAchou := .f.
	
	While ( !Eof() .And.If((MV_PAR03==1 .And. nLenSelFil == 0),SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
		SEH->EH_STATUS == "A" )
		If ( SEH->EH_APLEMP != "EMP" )
			If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
				( SEH->EH_DATARES <= dDatabase+mv_par01 ) .or. ( SEH->EH_SALDO>0 )
				nValJuros := SEH->EH_SALDO
				If !SEH->EH_TIPO $ cAplCotas
					aValAplic := Fa171Calc(	dDatabase,,,,,,,, mv_par03 = 1)
					nValJuros += aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
				Else
					aValAplic := {0,0,0,0,0,0}
					nAscan := Ascan(aAplicSeh, {|e|	e[1] == SEH->EH_CONTRAT .And.;
					e[2] == SEH->EH_BCOCONT .And.;
					e[3] == SEH->EH_AGECONT})
					If nAscan > 0
						aValAplic :=	Fa171Calc(dDatabase,;
						SEH->EH_SLDCOTA,;
						,;
						,;
						,;
						SE9->E9_VLRCOTA,;
						IIF(VALTYPE(aAplicSeh[nAscan][6])=="C",Val(aAplicSeh[nAscan][6]),aAplicSeh[nAscan][6]),;
						(SEH->EH_SLDCOTA * IIF(VALTYPE(aAplicSeh[nAscan][6])=="C",Val(aAplicSeh[nAscan][6]),aAplicSeh[nAscan][6])))
						
					Endif
					nValJuros := xMoeda(aValAplic[1]-(aValAplic[2]+aValAplic[3]+aValAplic[4]),1,mv_par02)
				Endif
			Else
				nValJuros := 0
			EndIf
			If ( nValJuros != 0 )
			/*	
				IF MV_PAR02 == 1
					nDispon += (nValJuros)
				Else
					dbSelectArea("SM2")
					dbSetOrder(1)
					dbSeek( dDatabase )
					nDispon += (nValJuros)/&('SM2->M2_MOEDA'+cSuf)
				EndIf
			*/	
				cDesc:="Proj.Resgate Aplicacao "+SEH->EH_TIPO+" - "+SEH->EH_BANCO
				
				nPos:=Ascan(aDados2,{|x| x[1] == cDesc })
				///nPOS:=0
				If nPos<>0
					adados2[nPos][DISPONIVEL] += If(MV_PAR02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				Else
					adados2[len(adados2)][DESCRICAO] := cDesc
					adados2[len(adados2)][DISPONIVEL] := If(MV_PAR02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
					aadd(aDados2,Array(len(aDados2[1])))
				Endif
				
				nTAplic+=If(MV_PAR02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
			EndIf
		EndIf
		
		dbSelectArea("SEH")
		dbSkip()
	EndDo
	
	
Endif

nDispon+=nTAplic
nDisponA+=nTAplic

adados2[len(adados2)][DESCRICAO] := "(B) Total Aplicações "+Replicate(".",180)
adados2[len(adados2)][DISPONIVEL] := nTAplic
aadd(aDados2,Array(len(aDados2[1])))


If !lPrjCni
	aadd(aDados3,Array(len(aDados3[1])))
	lFirst := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Titulos vencidos - a receber e a pagar						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par06 == 1	 // Considera titulos em atraso
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Contas a pagar vencida pela data de Vencimento			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		IF TcSrvType() != "AS/400" 
			cOrdSE2 := SqlOrder(SE2->(Indexkey()))
			cRecPagAnt := FormatIn( MVPAGANT, "/" )
			aStru := SE2->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE2 "
			cQuery += " FROM " + RetSqlName("SE2")
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cQuery += "WHERE E2_FILIAL " + GetRngFil( aSelFil, "SE2", .T., @cTmpFil)
				Aadd(aTmpFil,cTmpFil)
			Else
				If mv_par03 == 1
					cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
				Else
					If lGestao 
						If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
							cQuery += " WHERE SUBSTR(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
						Else
							cQuery += " WHERE SUBSTRING(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
						Endif
					Else
						cQuery += " WHERE E2_FILIAL between ' ' AND 'zz'"
					EndIf
				Endif
			Endif
			/* GESTAO - fim
			*/
			cQuery += " AND E2_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E2_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
			cQuery += " AND E2_VENCREA <= '" + Dtos(dDataBase-1) +"'"
			If cPaisLoc=="BRA"
				cQuery += " AND E2_TIPO NOT IN " + cRecPagAnt
			EndIf
			If mv_par11 == 2
				cQuery += " AND E2_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E2_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E2_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database
			If mv_par14 == 2
				cQuery += " AND E2_EMIS1 <= '"+Dtos(dDataBase) +"'"
			Endif
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE2
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E2VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E2VENC", e[1], e[2],e[3],e[4]),Nil)})
			oReport:SetMeter(RecCount())
			While ! E2VENC->(EOF())
				oReport:IncMeter()
				SE2->(MsGoto(E2VENC->RECNOSE2))
				If (mv_par17 == 1 .And. !Empty(E2VENC->E2_BAIXA) .And. dDatabase >= E2VENC->E2_BAIXA).and. E2VENC->E2_TIPO $ MVABATIM .OR. (mv_par17 <> 1 .And. !Empty(E2VENC->E2_BAIXA)).and. E2VENC->E2_TIPO $ MVABATIM
					E2VENC->(dbSkip())
					Loop
				EndIf				
				If mv_par11 == 1
					nSaldo:=SaldoTit(E2VENC->E2_PREFIXO,E2VENC->E2_NUM,E2VENC->E2_PARCELA,E2VENC->E2_TIPO,E2VENC->E2_NATUREZA,"P",E2VENC->E2_FORNECE,mv_par02,E2VENC->E2_VENCREA,dDataBase,E2VENC->E2_LOJA,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E2VENC->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo:=xMoeda((E2VENC->E2_SALDO+E2VENC->E2_SDACRES-E2VENC->E2_SDDECRE),E2VENC->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0))
				EndIf
				If cPaisLoc<>"BRA"
			    	If E2VENC->E2_TIPO $ MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					Endif
	     		Else
					If E2VENC->E2_TIPO $ MVABATIM .or. E2VENC->E2_TIPO $ MV_CPNEG
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					Endif
				EndIf
				E2VENC->(dbSkip())
			Enddo
			E2VENC->(dbCloseArea())
			dbSelectArea("SE2")
		Else
	#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a pagar vencida pela data de Vencimento			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dDataVenc := dDataBase-1
			dbSelectArea("SE2")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE2")
				EndIf
				dbSelectArea("SE2")
				SE2->(dbSetOrder(3))
				SE2->(dbSeek( cFilSE2 + DTOS(CTOD("01/01/60","ddmmyy")) ,.t.))
			Else
				dbGoTop()
			EndIf
			While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
				IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilSE2
					Exit
				EndIf
				If SE2->E2_TIPO $ MVPAGANT .And. cPaisLoc=="BRA"
					SE2->(dbSkip())
					Loop
				EndIf
				If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
					dbSkip()
					Loop
				EndIf
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.T.)
					SE2->(dbSkip())
					Loop
				EndIf
				IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE2->(dbSkip())
					Loop
				EndIF
				If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMIS1 > dDataBase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf
		        If mv_par12 = 2
		           If SE2->E2_MOEDA != nMoeda   
		              SE2->(dbSkip())
		              Loop
		           EndIf
		        EndIf
				If mv_par11 == 1
					nSaldo:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				EndIf
				If SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nApagVenc -= nSaldo
				Else
					nApagVenc += nSaldo
				EndIf
				SE2->(dbSkip())
			End
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber vencida pela data de Vencimento		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		IF TcSrvType() != "AS/400" 
			cRecPagAnt := FormatIn( MVRECANT + "/" + MVIRF, "/" )
			cOrdSE1 := SqlOrder(SE1->(Indexkey()))
			aStru := SE1->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE1 "
			cQuery += " FROM " + RetSqlName("SE1")
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cQuery += "WHERE E1_FILIAL " + GetRngFil( aSelFil, "SE1", .T., @cTmpFil)
				Aadd(aTmpFil,cTmpFil)
			Else
				If mv_par03 == 1
					cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
				Else
					If lGestao 
						If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
							cQuery += " WHERE SUBSTR(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
						Else
							cQuery += " WHERE SUBSTRING(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
						EndIf
					Else
						cQuery += " WHERE E1_FILIAL between ' ' AND 'zz'"
					EndIf
				Endif
			Endif
			/* GESTAO - fim
			*/
			cQuery += " AND E1_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E1_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
			cQuery += " AND (E1_VENCREA <= '" + Dtos(dDataBase-1) +"')"
			//cQuery += " OR (E1_MOVIMEN <> ' ' AND E1_MOVIMEN <= '" + Dtos(dDataBase-1) + "'))"
			If  cPaisLoc=="BRA"
				cQuery += " AND E1_TIPO NOT IN " + cRecPagAnt
			EndIf
			cQuery += " AND E1_SITUACA NOT IN ('2','7')"
			If mv_par11 == 2
				cQuery += " AND E1_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E1_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E1_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database
			If mv_par14 == 2
				cQuery += " AND E1_EMISSAO <= '"+Dtos(dDataBase) +"'"
			Endif

			If mv_par23 == 2
				cQuery += " AND NOT ( E1_CLIENTE='28285' AND E1_TIPO='PR') "
			Endif

			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE1
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E1VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E1VENC", e[1], e[2],e[3],e[4]),Nil)})
			oReport:SetMeter(RecCount())
			While ! E1VENC->(EOF())
				oReport:IncMeter()
				SE1->(MsGoto(E1VENC->RECNOSE1))	
				If (mv_par17 == 1 .And. !Empty(E1VENC->E1_BAIXA) .And. dDatabase >= E1VENC->E1_BAIXA).and. E1VENC->E1_TIPO $ MVABATIM .OR. (mv_par17 <> 1 .And. !Empty(E1VENC->E1_BAIXA)).and. E1VENC->E1_TIPO $ MVABATIM
					E1VENC->(dbSkip())
					Loop
				EndIf 						
				If mv_par11 == 1
					nSaldo := SaldoTit(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,E1VENC->E1_TIPO,E1VENC->E1_NATUREZA,"R",E1VENC->E1_CLIENTE,mv_par02,E1VENC->E1_VENCREA,dDataBase,E1VENC->E1_LOJA,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0), mv_par17)
	 				IF cPaisLoc == "BRA" .And. GetMv("MV_BR10925")== "1" .and. E1VENC->E1_TIPO $ "PIS|COF|CSL" .and. E1VENC->E1_BAIXA <= dDatabase // Quando o parametro MV_BR10925 estiver igual a 1 - Baixa
						nSaldo -= E1VENC->E1_VALOR
					Endif
					IF E1VENC->E1_TIPO $ MVABATIM .AND. E1VENC->E1_BAIXA <= dDatabase  //Quando se trata de impostos (abatimento) o saldotit não funciona corretamente por nao tratar tais movimentos de baixa.
						nSaldo -= E1VENC->E1_VALOR
					Endif
					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
					Endif
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E1VENC->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((E1VENC->E1_SALDO+E1VENC->E1_SDACRES-E1VENC->E1_SDDECRE),E1VENC->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0))
					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
					Endif
				Endif
				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldo //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf
				If E1VENC->E1_SALDO > 0
					If cPaisLoc<>"BRA"
						IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							nArecVenc -= nSaldo
						Else
							nArecVenc += nSaldo
						EndIf                                                              
					Else
						IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nArecVenc -= nSaldo
						Else
							nArecVenc += nSaldo
						EndIf
					EndIf
				Else    
					If cPaisLoc<>"BRA"
						IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					Else
						IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					EndIf			
				Endif          
				//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
		      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))
				  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  If nSaldo <> 0  .And. E1VENC->E1_SALDO == 0
				    	If !lImpFut
						  lImpFut := .T.
					   EndIf
				  	   If E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						  nDispon  -= nSaldo
					     nTotFutR -= nSaldo
					   Else	
						  nDispon  += nSaldo
						  nTotFutR += nSaldo
					  EndIf
				  EndIf
				Endif  
				E1VENC->(dbSkip())
			Enddo
			E1VENC->(dbCloseArea())
			dbSelectArea("SE1")
		Else	
	#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a receber vencida pela data de Vencimento			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SE1")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE1")
				EndIf
				dbSelectArea("SE1")
				SE1->(dbSetOrder(7))
				SE1->(dbSeek( cFilSE1 + DTOS(CTOD("01/01/60","ddmmyy")),.T.))
			Else
				dbGoTop()
			EndIf
			While ! SE1->(EOF()) .And. (SE1->E1_VENCREA <= dDataBase-1) .Or. (!Empty(SE1->E1_MOVIMEN) .And. SE1->E1_MOVIMEN <= dDataBase-1)
				IF mv_par03 == 1 .and. cFilSE1 != SE1->E1_FILIAL
					Exit
				EndIf
				If SE1->E1_TIPO $ MVRECANT .And. cPaisLoc=="BRA"
					SE1->(dbSkip())
					Loop
				EndIf
				IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE1->(dbSkip())
					Loop
				EndIF
				If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
					dbSkip( )
					Loop
				EndIf
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf
		        If mv_par12 = 2
		           If SE1->E1_MOEDA != nMoeda   
		              SE1->(dbSkip())
		              Loop
		           EndIf
		        EndIf
				If mv_par11 == 1
					nSaldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				End
				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf
				If SE1->E1_SALDO > 0
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				Else    
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nAcumRc -= nSaldo
					Else
						nAcumRc += nSaldo
					EndIf
				Endif          
				//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
		      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))			
				  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  If nSaldo <> 0  .And. SE1->E1_SALDO == 0
				    If !lImpFut
						lImpFut := .T.
					 EndIf
				  	 If SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nDispon  -= nSaldo
					   nTotFutR -= nSaldo
					 Else	
						nDispon  += nSaldo
						nTotFutR += nSaldo
					 EndIf
				  EndIf
				Endif  
				SE1->(dbSkip())
			EndDo
		Endif
		If nArecVenc # 0 .or. nApagVenc # 0
///			nDispon += nArecVenc /// A pedido de Natalia desconsiderado vencidos a receber
///			nDispon -= nApagVenc/// A pedido de Natalia desconsiderado vencidos a pagar
			lBxFut := .F.
			lImpDev := .T.
            
			aadd(aDados2,Array(len(aDados2[1])))
			adados2[len(adados2)][DESCRICAO] := "(C) Total Venc.a Pagar"+ Replicate(".",135)
			adados2[len(adados2)][DISPONIVEL] := nApagVenc
			nDisponA:=nDisponA-nApagVenc

			aadd(aDados2,Array(len(aDados2[1])))
			adados2[len(adados2)][DESCRICAO] := "(D) Total Venc.a Receber"+ Replicate(".",135)
			adados2[len(adados2)][DISPONIVEL] := nArecVenc
			
///			nDisponA-=nApagVenc/// A pedido de Natalia desconsiderado vencidos a pagar
			
			aadd(aDados2,Array(len(aDados2[1])))

			aadd(aDados3,Array(len(aDados3[1])))

			lBxFut := .T. 
			lImpDev := .F.
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma as Comissoes. Os criterios de selecao dos registros foram³
	//³determinados no instante da criacao do indice condicional.	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par07 == 1
		DbSelectArea("SE3")
		dbGoTop()
		While !Eof() .and. SE3->E3_DATA <= dDataBase
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cFilTmp := AllTrim(SE3->E3_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SE3->(DbSkip())
					Loop
				Endif
			Endif
			/* GESTAO - fim
			*/
			nComissoes += xMoeda(SE3->E3_COMIS,1,mv_par02)
			dbSkip()
		End
		If nComissoes # 0
			
/*			
			nDispon -= nComissoes
			adados3[len(adados3)][DESC_TOTAL] := STR0019 //"Total de Comissoes A Pagar"
			adados3[len(adados3)][VL_PAG] := nComissoes
			adados3[len(adados3)][VL_DIS] := nDispon
			adados3[len(adados3)][VL_ORIG] := 0
			adados3[len(adados3)][VL_REC] := 0
			aadd(aDados2,Array(len(aDados2[1])))
			adados2[len(adados2)][DESCRICAO] := Alltrim(STR0019)+ Replicate(".",135) //"Total de Comissoes A Pagar"
			adados2[len(adados2)][DISPONIVEL] := nComissoes
///			adados2[len(adados2)][VL_DIS] := nDispon

			lBxFut := .T.
			lImpDev := .T.		
			aadd(aDados3,Array(len(aDados3[1])))			
*/
			adados2[len(adados2)][DESCRICAO] := "(E) Total de Comissoes A Pagar "+Replicate(".",180)
			adados2[len(adados2)][DISPONIVEL] := nComissoes
			aadd(aDados2,Array(len(aDados2[1])))
			nDisponA:=nDisponA-nComissoes

		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa titulos iniciais												  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDias := (dDataAte-dDataBase)
	oReport:SetMeter(nDias)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica Pedidos de Compra e de Venda								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par04 == 1
		/*
		GESTAO - inicio */
		If nLenSelFil > 0
			cFilTmp := cFilAnt
			For nX := 1 To nLenSelFil
				cFilAnt := aSelFil[nX]
				fc020Venda( mv_par08, /*cAliasPv*/, /*aTotais*/, /*lRegua*/, mv_par02, /*aPeriodo*/, aSelFil[nX], aSelFil[nX] )
			Next
			cFilAnt := cFilTmp
		Else 
			fc020Venda( mv_par08, /*cAliasPv*/, /*aTotais*/, /*lRegua*/, mv_par02, /*aPeriodo*/, /*cFilIni*/, /*cFilFin*/ )
		Endif
	Endif
	If mv_par05 == 1
		/*
		GESTAO - inicio */
		If nLenSelFil > 0
			cFilTmp := cFilAnt
			For nX := 1 To nLenSelFil
				cFilAnt := aSelFil[nX]
				fc020Compra("TMPC7",/*aTotais*/,/*lRegua*/,mv_par02,aPeriodo,aSelFil[nX],aSelFil[nX], /*cPedidos*/)
///				fc020Compra(/*cAliasPc*/,/*aTotais*/,/*lRegua*/,mv_par02,/*aPeriodo*/,aSelFil[nX],aSelFil[nX], /*cPedidos*/)
				fAjustPeriodo()
			Next
			cFilAnt := cFilTmp
		Else
			fc020Compra("TMPC7",/*aTotais*/,/*lRegua*/,mv_par02,aPeriodo,/*cFilIni*/,/*cFilFin*/, /*cPedidos*/)
		Endif
		/* GESTAO - fim
		*/
	Endif
	lDataInf := .F.
	lAchouUm := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a Receber pela data de Vencimento					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For j := 1 To nDias
		dDataVenc := dDataBase+j-1
		lAchou := .F.
		dbSelectArea("SE1")
		If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
			dbSetOrder(7)
			dbSeek( cFilSE1 + DTOS(dDataVenc) )
		Else
			dbSetOrder( nIndexSE1 )
			dbSeek(DTOS(dDataVenc))
		Endif
//		oReport:IncMeter()
		While !Eof() .And. SE1->E1_VENCREA == dDataVenc
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cFilTmp := AllTrim(SE1->E1_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SE1->(DbSkip())
					Loop
				Endif
			Else
				IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilSE1
					Exit
				EndIF
				IF mv_par03 == 2
					If lGestao .and. Substring(SE1->E1_FILIAL,1,nTamEmp )!= Substring(cFilSE1,1,nTamEmp )
						dbSkip()
						Loop
					EndIf
				EndIF
			Endif
			/* GESTAO - fim
			*/
			If SE1->E1_TIPO $ MVRECANT
				dbSkip()
				Loop
			Endif
			IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
				SE1->(dbSkip())
				Loop
			EndIF
			If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
				dbSkip( )
				Loop
			EndIf
			If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
				dbSkip()
				Loop
			EndIf

			If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
				dbSkip()
				Loop
			EndIf

			IF ( SE1->E1_SALDO = 0 .and. IIF( mv_par11 == 1, SE1->E1_BAIXA <= dDataBase, .T. )  ) .or. SE1->E1_SITUACA $ "27"
				dbSkip()
				Loop
			EndIF
			IF mv_par13 == 2 .And. SE1->E1_TIPO $ MVABATIM
				dbSkip()
				Loop
			EndIf 
	        If mv_par12 = 2
	           If SE1->E1_MOEDA != nMoeda   
	              SE1->(dbSkip())
	              Loop
	           EndIf
	        EndIf               
			AAdd(aRecSE1,{SE1->E1_VENCREA,SE1->(Recno()),SE1->E1_NOMCLI})
			SE1->(dbSkip()) 
		EndDo
	Next j
	//Ordena por data e cliente respectivamente.
	aRecSE1 := aSort(aRecSE1,,,{|x,y| DTOS(x[1])+x[3]<DTOS(y[1])+y[3]})
	For j := 1 To nDias
		dDataVenc := dDataBase+j-1                        
		nPos := 0
		If (nPos := aScan(aRecSe1,{|x| x[1] == dDataVenc},1)) > 0
			While (nPos<=Len(aRecSe1)) .and. (aRecSe1[nPos][1] == dDataVenc)
				SE1->(dbGoTo(aRecSe1[nPos][2])) 
				If mv_par11 == 1
					nSaldup := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldup  := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,If(lTxMoeda,SE1->E1_VENCREA,dDataBase),nDecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				End
				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldup += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf
				dbSelectArea("SE1")
				If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
					dbSetOrder(7)
				Endif
				IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
					nDispon-=nSalDup
				Else
					nDispon+=nSalDup
				EndIf
//				IF !lAchou
					dDataTrab := SE1->E1_VENCREA
					If SE1->E1_SITUACA <> "0FG"		// Situacoes que nao considera dias de retencao
						dDataVcOri := SE1->E1_VENCTO
						//Verifico se o proximo dia util apos o vencimento eh igual ao vencto real do titulo
						//Se for igual e o titulo estiver em cobranca, aplico os dias de retencao do banco
						//Se for diferente e o titulo estiver em cobranca, quer dizer que ja foram aplicados os dias de retencao
						//logo nao aplico novamente.
						If DtoS( DataValida( dDataVcOri ) ) == DtoS( dDataTrab )
							// Posiciona no banco para obter dias de retencao
							SA6->( dbSetOrder( 1 ) )
							SA6->( MsSeek( xFilial("SA6") + SE1->( E1_PORTADO + E1_AGEDEP + E1_CONTA ) ) )
							// Dias de retencao do banco em que o titulo esta
							nDiasRet := SA6->A6_RETENCA
							// Calcula proxima data valida (nao feriado) adicionados os dias de retencao
							For nX := 1 To nDiasRet                         
								dDataTrab := DataValida( dDataTrab + 1, .T. )
							Next
						EndIf
					EndIf
					adados3[len(adados3)][DT_VENC] := dDataTrab
 ///			EndIF      

				adados3[len(adados3)][PREFIXO] := SE1->E1_PREFIXO
				adados3[len(adados3)][TITUL] := SE1->E1_NUM+(If(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
				adados3[len(adados3)][TIPO] := SE1->E1_TIPO
				adados3[len(adados3)][EMISSAO] := DTOC(SE1->E1_EMISSAO)
				adados3[len(adados3)][FORNEC] := SE1->E1_CLIENTE
				adados3[len(adados3)][NOM_FORNEC] := SubStr(SE1->E1_NOMCLI,1,25)
				adados3[len(adados3)][HISTORICO] := SubStr(SE1->E1_HIST,1,25)
				adados3[len(adados3)][15]:=If(Posicione('SA1',1,xFilial('SA1')+SE1->(E1_CLIENTE+E1_LOJA),'A1_TIPO')=="X","X","N")

				nAbatim := 0 
				If mv_par13 == 2
					If mv_par14 == 1
						dOldData := dDataBase
						dDataBase := CTOD("31/12/40")
					Endif
					nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par02,,SE1->E1_CLIENTE,SE1->E1_LOJA)

					If mv_par14 == 1
						dDataBase := dOldData
					Endif

				Endif	
				nSalDup -= nAbatim
				nDispon -= nAbatim

				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				adados3[len(adados3)][VL_ORIG] := xMoeda(SE1->E1_VALOR+SE1->E1_ACRESC-SE1->E1_DECRESC-nAbatim,SE1->E1_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				adados3[len(adados3)][VL_ORIG] -= FaDescFin("SE1",,SE1->E1_VALOR,SE1->E1_MOEDA)
				adados3[len(adados3)][VL_REC] := nSalDup
				adados3[len(adados3)][VL_DIS] := nDispon
		
				If mv_par02 != 1 .and. !lAchou
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf) 
					dDataImp:=dDataVenc
				EndIf
				lBxFut := .T.
				lImpDev := .T.		
				aadd(aDados3,Array(len(aDados3[1])))
		
				lAchou:=.t.
				dbSelectArea("SE1")
				IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
					nTotTitR -= nSalDup
				Else
					nTotTitR += nSalDup
				End	
				nPos += 1
			EndDo
		EndIf
	

		dbSelectArea("SE2")
		If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
			If lFirst
				RetIndex("SE2")
			End
			SE2->(dbSetOrder(3))
			SE2->(dbSeek( cFilSE2 + DTOS(dDataVenc) ,.t.) )
		Else
			dbSetOrder( nIndexSE2 )
			SE2->(dbSeek(DTOS(dDataVenc)),.t.)
		End
	
		lAchou := .f.
		While !Eof() .And. E2_VENCREA == dDataVenc
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cFilTmp := AllTrim(SE2->E2_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SE2->(DbSkip())
					Loop
				Endif
			Else
				IF mv_par03 == 1 .and. E2_FILIAL != cFilSE2
					Exit
				EndIF
				If mv_par03 == 2
					If lGestao .and. Substring(E2_FILIAL,1,nTamEmp)!=Substring(cFilSE2,1,nTamEmp)
						SE2->(dbSkip())
						Loop
					EndIf
				EndIf
			Endif
			/* GESTAO - fim
			*/
			If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.t.)
				SE2->(dbSkip())
				Loop
			End
		
	        If mv_par12 = 2
	           If SE2->E2_MOEDA != nMoeda   
	              SE2->(dbSkip())
	              Loop
	           EndIf
	        EndIf
		
			If SE2->E2_BAIXA > dDataBase .And. mv_par11 == 1
				nSaldup:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			Else
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				nSaldup:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			End
		
			IF mv_par13 == 2 .And. SE2->E2_TIPO $ MVABATIM
				dbSkip()
				Loop
			End
			If E2_TIPO $ MVPAGANT
				dbSkip( )
				Loop
			Endif
		
			IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
				SE2->(dbSkip())
				Loop
			EndIF
		
			If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
				dbSkip()
				Loop
			End
		
			If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMIS1 > dDataBase .and. mv_par14 == 2)
				dbSkip()
				Loop
			End
		
			dbSelectArea("SE2")
			If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
				dbSetOrder(3)
			Endif
		
			IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
				nDispon+=nSalDup
			Else
				nDispon-=nSalDup
			Endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe cheque sobre titulo e busca no  ³
			//³SEF para verificar se cheque esta liberado para    ³
			//³imprimir ou nao o titulo.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SE2->E2_IMPCHEQ == "S" .And. lLibCheq
				aAreaSE2 := GetArea()
				dbSelectArea("SEF")
				SEF->(dbSetOrder(3))      
				SEF->(MsSeek(xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))
				While SEF->(!Eof()) .And. lChqLiber .And.; 
						SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) ==;
						xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
					If SEF->EF_ORIGEM = "FINA390TIT" .And. SEF->EF_LIBER == "S"
						lChqLiber := .F.
					EndIf
					SEF->(dbSkip())
				EndDo
				RestArea(aAreaSE2)
				If !lChqLiber
					SE2->(dbSkip())
					Loop
				EndIf
			EndIf
  		
//			IF !lAchou
				adados3[len(adados3)][DT_VENC] := SE2->E2_VENCREA
//			EndIF

			adados3[len(adados3)][PREFIXO] := SE2->E2_PREFIXO
			adados3[len(adados3)][TITUL] := SE2->E2_NUM+(IIF(!EMPTY(SE2->E2_PARCELA),"-",""))+SE2->E2_PARCELA
			adados3[len(adados3)][TIPO] := SE2->E2_TIPO
			adados3[len(adados3)][EMISSAO] := DTOC(SE2->E2_EMISSAO)
			adados3[len(adados3)][FORNEC] := SE2->E2_FORNECEDOR
			adados3[len(adados3)][NOM_FORNEC] := SubStr(SE2->E2_NOMFOR,1,25)
			adados3[len(adados3)][HISTORICO] := SubStr(SE2->E2_HIST,1,25)
			adados3[len(adados3)][15] := If(Posicione('SA2',1,xFilial('SA2')+SE2->(E2_FORNECE+E2_LOJA),'A2_TIPO')=="X","X","N")


			nAbatim := 0
			If mv_par13 == 2

				//Quando considerar Titulos com emissao futura, eh necessario
				//colocar-se a database para o futuro de forma que a Somaabat()
				//considere os titulos de abatimento
				If mv_par14 == 1
					dOldData := dDataBase
					dDataBase := CTOD("31/12/40")
				Endif

				nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par02,,SE2->E2_FORNECE,SE2->E2_LOJA)

				If mv_par14 == 1
					dDataBase := dOldData
				Endif

			Endif	
			nSaldup -= nAbatim
			nDispon -= nAbatim      
			If cPaisLoc <> "BRA" .And. (E2_TIPO $ MV_CPNEG	 .Or. ( SE2->E2_TIPO $ MVPAGANT .And. (!Empty(SE2->E2_ORDPAGO) .Or. cPaisLoc =="ARG")))
				nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim) * -1
			Else
				nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim)
			EndIf
			// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
			lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0

			adados3[len(adados3)][VL_ORIG] := xMoeda(nVlrImp,SE2->E2_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			IF cPaisLoc <> "BRA" .And. E2_TIPO $ MVPAGANT+"/"+MV_CPNEG
				adados3[len(adados3)][VL_PAG] := nSalDup * -1
			Else
				adados3[len(adados3)][VL_PAG] := nSalDup
			Endif
			adados3[len(adados3)][VL_DIS] := nDispon

			IF mv_par02!=1 .and. !lAchou
				dbSelectArea("SM2")
				dbSeek(dDataVenc)
				adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
			EndIF

            fAddDetalhe()

			lBxFut := .T.
			lImpDev := .T.		
			aadd(aDados3,Array(len(aDados3[1])))
///			oSection3:PrintLine()
///			aFill(aDados3,nil)

			lAchou:=.T.
			dbSelectArea("SE2")
			IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
				nTotTitP -= nSalDup
			Else
				nTotTitP += nSalDup
			End
			dbSkip()
		End
	
	If cIpProj =="S"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe emprestimo a pagar no dia.					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SEG" )
		If mv_par03 == 1 .And. nLenSelFil == 0
			dbSetOrder(2)
			dbSeek( cFilSEG + Dtos(dDataVenc) )
		Else
			dbSetOrder( nIndexSEG ) 
			dbSeek(Dtos(dDataVenc))
		Endif
	
		lAchou := .f.

		While !Eof() .And. EG_DATARES == dDataVenc
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cFilTmp := AllTrim(SEG->EG_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SEG->(DbSkip())
					Loop
				Endif
			Else
				IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
					Exit
				EndIf
				If mv_par03 == 2
					If lGestao .and. Substring(EG_FILIAL,1,nTamEmp)!=Substring(cFilSEG,1,nTamEmp)
			  			SEG->(dbSkip())
		        		Loop
					EndIf
				EndIf
			Endif
			/* GESTAO - fim
			*/
			If SEG->EG_TIPO != "EMP"
				dbSkip( )
				Loop
			EndIf
		
			nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
			nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
			nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
			nValGanho := nValJuros-EG_VALOR
			nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
			IF mv_par02 == 1
				nDispon -= nValJuros
			Else
				dbSelectArea("SM2")
				dbSeek( dDataVenc )
				nDispon -= nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIF
			dbSelectArea("SEG")

			IF !lAchou
				adados3[len(adados3)][DESC_TOTAL] := DtoC(EG_DATARES)
			EndIF

			adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],09) + STR0022 + EG_TIPO + " - " + EG_BANCO  //"Projecao de Pagamento de Emprestimo "
			adados3[len(adados3)][VL_ORIG] := If(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf))
			adados3[len(adados3)][VL_PAG] := If(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
			adados3[len(adados3)][VL_DIS] := nDispon

			IF mv_par02!=1 .and. !lAchou
				dbSelectArea("SM2")
				dbSeek(dDataVenc)
				adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
			EndIF
		
			lAchou:=.T.
		
//			HabiCel(.F.,oReport)
			lBxFut := .T.
			lImpDev := .T.		
///			oSection3:PrintLine()
//			HabiCel(.T.,oReport)
			aadd(aDados3,Array(len(aDados3[1])))
///			aFill(aDados3,nil)

			dbSelectArea("SEG")
			nTotTitP	+= IIF(mv_par02==1,nValJuros,nValJuros/ &('SM2->M2_MOEDA'+cSuf))
			dbSkip()
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe emprestimo a pagar no dia.					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEH")
		If ( MV_PAR03 == 1 ) .And. nLenSelFil == 0		/* GESTAO */
			dbSetOrder(2)
			dbSeek(xFilial("SEH")+"A")
		Else
			dbSetOrder( nIndexSEH ) 
			dbSeek("A")
		Endif

		lAchou := .f.
		While ( !Eof() .And. If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"), .T. ) .And.;
					SEH->EH_STATUS=="A" )
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cFilTmp := AllTrim(SEH->EH_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SEH->(DbSkip())
					Loop
				Endif
			Else
				If mv_par03 == 2
					If lGestao .and. Substring(EH_FILIAL,1,nTamEmp)!=Substring(cFilSEH,1,nTamEmp)
		              	SEH->(dbSkip())
	    	          	Loop
					EndIf
				EndIf
			Endif
			/* GESTAO - fim
			*/
			If ( SEH->EH_APLEMP == "EMP" )
				If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
					nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)
	            If mv_par02 == 1 //Controlo a operacao para moeda 1 e demais moedas (2~X)
						nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)   //Moeda 1
					Else
						nValJuros := SEH->EH_SALDO                            //Demais moedas (2~X)
					EndIf
					aValAplic := Fa171Calc(dDataVenc,,,,,,,, mv_par03 = 1)
					If Len(aValAplic) > 0	
						nValJuros += aValAplic[2,2]
					Endif	
				Else
					nValJuros := 0
				EndIf
				If ( nValJuros != 0 )
					If ( MV_PAR02 == 1 )
						nDispon -= (nValJuros)
					Else
						dbSelectArea("SM2")
						dbSetOrder(1)
						dbSeek( dDataVenc )
						nDispon -= (nValJuros)
					EndIf

					IF !lAchou
						//adados3[len(adados3)][DESC_TOTAL] := DtoC(SEH->EH_DATARES)
						adados3[len(adados3)][DESC_TOTAL] := If( !Empty(SEH->EH_DATARES) , DtoC(SEH->EH_DATARES),nil )
					EndIf

	            If(SEH->EH_MOEDA > 1)
	            	nValMoeda := &('SM2->M2_MOEDA' + CVALTOCHAR(SEH->EH_MOEDA))
	            Else
	            	nValMoeda := 1
	            EndIf
					adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],09) + STR0022 +SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Pagamento de Emprestimo "
					adados3[len(adados3)][VL_ORIG] := If(MV_PAR02==1,SEH->EH_SALDO*nValMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)))
					adados3[len(adados3)][VL_PAG] := If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
					adados3[len(adados3)][VL_DIS] := nDispon
		
					If ( MV_PAR02!=1 .And. !lAchou )
						dbSelectArea("SM2")
						dbSetOrder(1)
						dbSeek(dDataVenc)
						adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
					EndIf

					lBxFut := .T.
					lImpDev := .T.						
					aadd(aDados3,Array(len(aDados3[1])))
				EndIf

				lAchou:=.T.
			
				nTotTitP	+= If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))

				If dDataVenc < SEH->EH_DATA
					dDataVenc := SEH->EH_DATA
				EndIf
			EndIf
			dbSelectArea("SEH")
			dbSkip()
		EndDo

	Endif
		nEL:=0
		IF Len(aVendas)>0
			nEl:=Ascan(adVendas,dDataVenc)
			If nEl > 0 .And. !lAchouUm
				lAchouUm := .T.
			Endif	
			// Nao encontrou um pedido de venda na data atual e eh a primeira busca
			If !lAchouUm .And. !lDataInf 
				// Procura em uma data menor, apenas uma vez
				nEl:=Ascan(adVendas,{|e| e <= dDataVenc} )
				lDataInf := .T.
			Endif
		EndIF
		lAchou := .f.
		IF nEl != 0

			IF !lAchou
				adados3[len(adados3)][DESC_TOTAL] := DtoC(dDataVenc)
			EndIF
		
			nValor := aVendas[nEl,2]
			nEl++		
			Do While nEl <= Len(aVendas) .And. aVendas[nEl,1] == dDataVenc
				nValor += aVendas[nEl,2]
				nEl++
			EndDo
		
			nDispon += nValor
		
			adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],11) + STR0023  //"Pedidos de Vendas"
			adados3[len(adados3)][VL_REC] := nValor
			adados3[len(adados3)][VL_DIS] := nDispon

			IF mv_par02 != 1 .and. !lAchou
				dbSelectArea("SM2")
				Seek dDataVenc
				adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
			EndIF

			lBxFut := .T.
			lImpDev := .T.				
			aadd(aDados3,Array(len(aDados3[1])))

			lAchou := .T.
			nTotTitR += nValor
		EndIF

		nEl:=0


       IF TMPC7->(DBSeek(DTOS(dDataVenc)))  /// COMPRAS
           
			While TMPC7->DATAX==dDataVenc .and.  TMPC7->(!Eof())

				adados3[len(adados3)][DT_VENC] 	:= TMPC7->DATAX
				adados3[len(adados3)][PREFIXO] 	:= TMPC7->DATAX
				adados3[len(adados3)][PREFIXO] 	:= "PC"
				adados3[len(adados3)][TITUL] 		:= TMPC7->NUMERO
				adados3[len(adados3)][TIPO] 		:= "PC"
				adados3[len(adados3)][FORNEC] 	:= TMPC7->CLIFOR
				adados3[len(adados3)][EMISSAO] 	:= DTOC(TMPC7->&("EMISSAO"))
				adados3[len(adados3)][NOM_FORNEC] := SubStr(TMPC7->NOMCLIFOR,1,25)
				adados3[len(adados3)][HISTORICO] := SubStr("PED.COMPRA "+ TMPC7->CHAVE,1,25)

				adados3[len(adados3)][VL_PAG] := 0

				adados3[len(adados3)][15]:=If(Posicione('SA2',1,xFilial('SA2')+TMPC7->(CLIFOR),'A2_TIPO')=="X","X","N")
			
				While TMPC7->DATAX==dDataVenc .and.  TMPC7->(!Eof()).and. TMPC7->NUMERO==adados3[len(adados3)][TITUL] 

					adados3[len(adados3)][VL_PAG] += TMPC7->SALDO
					nDispon 		-=TMPC7->SALDO 
					adados3[len(adados3)][VL_DIS] := nDispon
					nTotTitP 		+= TMPC7->SALDO

			        TMPC7->(DBSkip())

			    End
 
				adados3[len(adados3)][VL_ORIG] := adados3[len(adados3)][VL_PAG]

				aadd(aDados3,Array(len(aDados3[1])))

				lBxFut := .T.
				lImpDev := .T.				
            
            End
            

		ENDIF  /// FIM COMPRAS
		
		//--------------------------------------------------------------
		// Solicitacoes de Fundo
		//--------------------------------------------------------------
		If lSolFund
			
			DbSelectArea("SA2")
			
			DbSelectArea("FJA")
			If MV_PAR03 == 1 .And. nLenSelFil == 0		//Imprime por - Filial		/* GESTAO */
				FJA->(DbSetOrder(5)) //FJA_FILIAL+FJA_DATAPR
				FJA->(DbSeek( cFilFJA + DToS(dDataVenc)) )
			Else //Imprime por - Empresa
				DbSetOrder(nIndexFJA)
				DbSeek(DToS(dDataVenc))
			Endif

			lAchou :=.F.

			While FJA->(!Eof()) .And. FJA_DATAPR == dDataVenc
				/*
				GESTAO - inicio */
				If nLenSelFil > 0
					cFilTmp := AllTrim(FJA->FJA_FILIAL)
					nLenFil := Len(cFilTmp)
					If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
						FJA->(DbSkip())
						Loop
					Endif
				Else
					If MV_PAR03 == 1 .And. FJA_FILIAL != cFilFJA
						Exit
					EndIf
					If mv_par03 == 2
						If lGestao .and. Substring(FJA_FILIAL,1,nTamEmp)!=Substring(cFilFJA,1,nTamEmp)
							FJA->(dbSkip())
	    	             	Loop
						EndIf
					EndIf
				Endif
				/* GESTAO - fim
				*/	
				// Solicitacoes de fundo Pendentes ou Aprovadas sem OP associada
				If ( FJA->FJA_ESTADO <> "1" .AND. FJA->FJA_ESTADO <> "2" )
					DbSkip()
					Loop
				EndIf

				nDispon -= XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)

				If !lAchou .And. MV_PAR02 != 1 //Moeda
					DbSelectArea("SM2")
					DbSeek(dDataVenc)
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIf

  //				If !lAchou 
					adados3[len(adados3)][DT_VENC] := FJA->FJA_DATAPR
//				EndIf

				adados3[len(adados3)][PREFIXO]	:= ""
				adados3[len(adados3)][TITUL]		:= FJA->FJA_SOLFUN
				adados3[len(adados3)][EMISSAO]	:= DTOC(FJA->FJA_DATA)
				adados3[len(adados3)][FORNEC]		:= FJA->FJA_FORNEC
				adados3[len(adados3)][NOM_FORNEC]	:= SubStr(GetAdvFVal("SA2","A2_NOME",xFilial("SA2")+FJA->(FJA_FORNEC+FJA_LOJA),1,"",.T.),1,25)
				adados3[len(adados3)][HISTORICO]	:= SubStr(FJA->FJA_OBSERV,1,25)
				adados3[len(adados3)][VL_ORIG]	:= XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)
				adados3[len(adados3)][VL_PAG]		:= XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)
				adados3[len(adados3)][VL_DIS]		:= nDispon

				lBxFut := .T.
				ImpDev := .T.
				aadd(aDados3,Array(len(aDados3[1])))

				lAchou := .T.

				//----------------------------------------------
				// Adiciona o valor no total de titulos a pagar
				//----------------------------------------------
				nTotTitP += XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)

			FJA->(DbSkip())
			EndDo
       EndIf
		//------------------------
		// Imprime o total do dia
		//------------------------
		If nTotTitR !=0 .or. nTotTitP != 0
/*
			adados3[len(adados3)][PREFIXO]	:= ""
			adados3[len(adados3)][TITUL]		:= ""
			adados3[len(adados3)][EMISSAO]	:= ""
			adados3[len(adados3)][FORNEC]		:= ""
			adados3[len(adados3)][NOM_FORNEC]	:= ""
			adados3[len(adados3)][HISTORICO]	:= ""
			adados3[len(adados3)][VL_ORIG]	:= 0
*/  

			aadd(aDados5,Array(len(aDados5[1])))

			adados5[len(adados5)][1] := DtoC(dDataVenc)  //"Total Do Dia ---> "
			adados5[len(adados5)][2] := nTotTitP
			adados5[len(adados5)][3] := ntotTitR
			adados5[len(adados5)][4] := nDispon
			lBxFut := .T.
			lImpDev := .T.
///			aadd(aDados3,Array(len(aDados3[1])))
			nTotGTitR += nTotTitR
			nTotGTitP += nTotTitP
			nTotTitP := 0
			nTotTitR := 0   
		Endif
	
	Next j


	adados3[len(adados3)][DESC_TOTAL] := STR0026  //"Total Geral  --->"
	adados3[len(adados3)][VL_PAG] := nTotGTitP+nApagVenc
	adados3[len(adados3)][VL_REC] := nTotGTitR+nTotFutR+nArecVenc
	adados3[len(adados3)][VL_DIS] := nDispon
	aadd(aDados3,Array(len(aDados3[1])))
Else
	If (Empty(MV_PAR20))
		aadd(aDados3,Array(len(aDados3[1])))
	
		lFirst := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Titulos vencidos - a receber e a pagar					³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par06 == 1	 // Considera titulos em atraso
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a pagar vencida pela data de Vencimento			 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			IF TcSrvType() != "AS/400" 
				cOrdSE2 := SqlOrder(SE2->(Indexkey()))
				cRecPagAnt := FormatIn( MVPAGANT, "/" )
				aStru := SE2->(DbStruct())
				cQuery := ""
				aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
				cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE2 "
				cQuery += " FROM " + RetSqlName("SE2")
				If mv_par03 == 1
					cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
				Else
					If lGestao 
						If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
							cQuery += " WHERE SUBSTR(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
						Else
							cQuery += " WHERE SUBSTRING(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
						EndIf
					Else
						cQuery += " WHERE E2_FILIAL between ' ' AND 'zz'"
					EndIf
				Endif
				cQuery += " AND E2_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
				cQuery += " AND E2_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
				cQuery += " AND E2_VENCREA <= '" + Dtos(dDataBase-1) +"'"
				If cPaisLoc=="BRA"
					cQuery += " AND E2_TIPO NOT IN " + cRecPagAnt
				EndIf
				If mv_par11 == 2
					cQuery += " AND E2_SALDO > 0 "
				Endif
				If mv_par12 == 2
					cQuery += " AND E2_MOEDA = " + Str(nMoeda,2)
				Endif
				cQuery += " AND E2_FLUXO <> 'N'"
				//Considerar ou nao titulos com emissao posterior a database
				If mv_par14 == 2
					cQuery += " AND E2_EMISSAO <= '"+Dtos(dDataBase) +"'"
				Endif
				cQuery += " AND D_E_L_E_T_ = ' '"
				cQuery += " ORDER BY " + cOrdSE2
			
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E2VENC",.T.,.T.)
				aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E2VENC", e[1], e[2],e[3],e[4]),Nil)})
	
				oReport:SetMeter(RecCount())
	
				While ! E2VENC->(EOF())
					oReport:IncMeter()
					SE2->(MsGoto(E2VENC->RECNOSE2))
					If mv_par11 == 1
						nSaldo:=SaldoTit(E2VENC->E2_PREFIXO,E2VENC->E2_NUM,E2VENC->E2_PARCELA,E2VENC->E2_TIPO,E2VENC->E2_NATUREZA,"P",E2VENC->E2_FORNECE,mv_par02,E2VENC->E2_VENCREA,dDataBase,E2VENC->E2_LOJA,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0), mv_par17)
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(E2VENC->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldo:=xMoeda((E2VENC->E2_SALDO+E2VENC->E2_SDACRES-E2VENC->E2_SDDECRE),E2VENC->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0))
					EndIf
	
					If cPaisLoc<>"BRA"
				    	If E2VENC->E2_TIPO $ MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							nApagVenc -= nSaldo
						Else
							nApagVenc += nSaldo
						Endif
		     		Else
	            
						If E2VENC->E2_TIPO $ MVABATIM .or. E2VENC->E2_TIPO $ MV_CPNEG
							nApagVenc -= nSaldo
						Else
							nApagVenc += nSaldo
						Endif
					EndIf
				
					E2VENC->(dbSkip())
				Enddo
				E2VENC->(dbCloseArea())
				dbSelectArea("SE2")
			Else
		#ENDIF
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Soma Contas a pagar vencida pela data de Vencimento			  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dDataVenc := dDataBase-1
			
				dbSelectArea("SE2")
				If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
					If lFirst
						RetIndex("SE2")
					EndIf
					dbSelectArea("SE2")
					SE2->(dbSetOrder(3))
					SE2->(dbSeek( cFilSE2 + DTOS(CTOD("01/01/60","ddmmyy")) ,.t.) )
				Else
					dbGoTop()
				EndIf
			
				While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
					/*
					GESTAO - inicio */
					If nLenSelFil > 0
						cFilTmp := AllTrim(SE2->E2_FILIAL)
						nLenFil := Len(cFilTmp)
						If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
							SE2->(DbSkip())
							Loop
						Endif
					Else
						IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilSE2
							Exit
						EndIf
						If mv_par03 == 2
							If lGestao .and. Substring(E2_FILIAL,1,nTamEmp)!=Substring(cFilSE2,1,nTamEmp)
								SE2->(dbSkip())
								Loop
							EndIf
						EndIf
					Endif
					/* GESTAO - fim
					*/
					If SE2->E2_TIPO $ MVPAGANT .And. cPaisLoc=="BRA"
						SE2->(dbSkip())
						Loop
					EndIf
				
					If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
						dbSkip()
						Loop
					EndIf
				
					If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.T.)
						SE2->(dbSkip())
						Loop
					EndIf
				
					IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
						SE2->(dbSkip())
						Loop
					EndIF
				
					If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMISSAO > dDataBase .and. mv_par14 == 2)
						dbSkip()
						Loop
					EndIf
				
			        If mv_par12 = 2
			           If SE2->E2_MOEDA != nMoeda   
			              SE2->(dbSkip())
			              Loop
			           EndIf
			        EndIf
			
					If mv_par11 == 1
						nSaldo:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
					EndIf
				
					If SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					EndIf
					SE2->(dbSkip())
				End
			Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Contas a receber vencida pela data de Vencimento		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			IF TcSrvType() != "AS/400" 
				cRecPagAnt := FormatIn( MVRECANT + "/" + MVIRF, "/" )
				cOrdSE1 := SqlOrder(SE1->(Indexkey()))
				aStru := SE1->(DbStruct())
				cQuery := ""
				aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
				cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE1 "
				cQuery += " FROM " + RetSqlName("SE1")
				If mv_par03 == 1
					cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
				Else
					If lGestao 
						If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
							cQuery += " WHERE SUBSTR(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
						Else
							cQuery += " WHERE SUBSTRING(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
						EndIf
					Else
						cQuery += " WHERE E1_FILIAL between ' ' AND 'zz'"
					EndIf
				Endif
				cQuery += " AND E1_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
				cQuery += " AND E1_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
				cQuery += " AND (E1_VENCREA <= '" + Dtos(dDataBase-1) +"')"
				//cQuery += " OR (E1_MOVIMEN <> ' ' AND E1_MOVIMEN <= '" + Dtos(dDataBase-1) + "'))"
				If  cPaisLoc=="BRA"
					cQuery += " AND E1_TIPO NOT IN " + cRecPagAnt
				EndIf
				cQuery += " AND E1_SITUACA NOT IN ('2','7')"
				If mv_par11 == 2
					cQuery += " AND E1_SALDO > 0 "
				Endif
				If mv_par12 == 2
					cQuery += " AND E1_MOEDA = " + Str(nMoeda,2)
				Endif
				cQuery += " AND E1_FLUXO <> 'N'"
				//Considerar ou nao titulos com emissao posterior a database
				If mv_par14 == 2
					cQuery += " AND E1_EMISSAO <= '"+Dtos(dDataBase) +"'"
				Endif

				If mv_par23 == 2
					cQuery += " AND NOT ( E1_CLIENTE='28285' AND E1_TIPO='PR') "
				Endif
	
				cQuery += " AND D_E_L_E_T_ = ' '"
				cQuery += " ORDER BY " + cOrdSE1
			
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E1VENC",.T.,.T.)
				aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E1VENC", e[1], e[2],e[3],e[4]),Nil)})
	
				oReport:SetMeter(RecCount())
			
				While ! E1VENC->(EOF())
					oReport:IncMeter()
					SE1->(MsGoto(E1VENC->RECNOSE1))								
					If mv_par11 == 1
						nSaldo := SaldoTit(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,E1VENC->E1_TIPO,E1VENC->E1_NATUREZA,"R",E1VENC->E1_CLIENTE,mv_par02,E1VENC->E1_VENCREA,dDataBase,E1VENC->E1_LOJA,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0), mv_par17)
	                
		 				IF cPaisLoc == "BRA" .And. GetMv("MV_BR10925")== "1" .and. E1VENC->E1_TIPO $ "PIS|COF|CSL" .and. E1VENC->E1_BAIXA <= dDatabase // Quando o parametro MV_BR10925 estiver igual a 1 - Baixa
							nSaldo -= E1VENC->E1_VALOR
						Endif
									
						IF E1VENC->E1_TIPO $ MVABATIM .AND. E1VENC->E1_BAIXA <= dDatabase  //Quando se trata de impostos (abatimento) o saldotit não funciona corretamente por nao tratar tais movimentos de baixa.
							nSaldo -= E1VENC->E1_VALOR
						Endif
	
						IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
							nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
						Endif
	
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(E1VENC->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldo   := xMoeda((E1VENC->E1_SALDO+E1VENC->E1_SDACRES-E1VENC->E1_SDDECRE),E1VENC->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0))
	
						IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
							nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
						Endif
					Endif
	
					// Se titulo do Template GEM
					If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
						If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
							SE1->E1_VALOR == nSaldo //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
							nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
						EndIf
					EndIf
	
					If E1VENC->E1_SALDO > 0
						If cPaisLoc<>"BRA"
							IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
								nArecVenc -= nSaldo
							Else
								nArecVenc += nSaldo
							EndIf
						Else
							IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
								nArecVenc -= nSaldo
							Else
								nArecVenc += nSaldo
							EndIf
						EndIf
					Else    
						If cPaisLoc<>"BRA"
							IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
								nAcumRc -= nSaldo
							Else
								nAcumRc += nSaldo
							EndIf
						Else
							IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
								nAcumRc -= nSaldo
							Else
								nAcumRc += nSaldo
							EndIf
						EndIf			
		
					Endif          
				
					//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
			      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  If nSaldo <> 0  .And. E1VENC->E1_SALDO == 0
					    	If !lImpFut
							  lImpFut := .T.
						   EndIf
					  	   If E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							  nDispon  -= nSaldo
						     nTotFutR -= nSaldo
						   Else	
							  nDispon  += nSaldo
							  nTotFutR += nSaldo
						  EndIf
					  EndIf
					Endif  
					E1VENC->(dbSkip())
				Enddo
				E1VENC->(dbCloseArea())
				dbSelectArea("SE1")
			Else	
		#ENDIF
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Soma Contas a receber vencida pela data de Vencimento			  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SE1")
				If mv_par03 == 1
					If lFirst
						RetIndex("SE1")
					EndIf
					dbSelectArea("SE1")
					SE1->(dbSetOrder(7))
					SE1->(dbseek( cFilSE1 + DTOS(CTOD("01/01/60","ddmmyy")),.T.) )
				Else
					dbGoTop()
				EndIf
			
				While ! SE1->(EOF()) .And. (SE1->E1_VENCREA <= dDataBase-1) .Or. (!Empty(SE1->E1_MOVIMEN) .And. SE1->E1_MOVIMEN <= dDataBase-1)
				
					IF mv_par03 == 1 .and. cFilSE1 != SE1->E1_FILIAL
						Exit
					EndIf
					If mv_par03 == 2
						If lGestao .and. Substring(E1_FILIAL,1,nTamEmp)!=Substring(cFilSE1,1,nTamEmp)
		    				SE1->(dbSkip())
	    	    			Loop
						EndIf
					EndIf
				
					If SE1->E1_TIPO $ MVRECANT .And. cPaisLoc=="BRA"
						SE1->(dbSkip())
						Loop
					EndIf
				
					IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
						SE1->(dbSkip())
						Loop
					EndIF
				
					If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
						dbSkip( )
						Loop
					EndIf
				
					If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
						dbSkip()
						Loop
					EndIf

					If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
						dbSkip()
						Loop
					EndIf
			
			        If mv_par12 = 2
			           If SE1->E1_MOEDA != nMoeda   
			              SE1->(dbSkip())
			              Loop
			           EndIf
			        EndIf
				
					If mv_par11 == 1
						nSaldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldo   := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
					End
	
					// Se titulo do Template GEM
					If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
						If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
							SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
							nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
						EndIf
					EndIf
	
					If SE1->E1_SALDO > 0
						IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nArecVenc -= nSaldo
						Else
							nArecVenc += nSaldo
						EndIf
					Else    
						IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					Endif          
				
					//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
			      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))			
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  If nSaldo <> 0  .And. SE1->E1_SALDO == 0
					    If !lImpFut
							lImpFut := .T.
						 EndIf
					  	 If SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nDispon  -= nSaldo
						   nTotFutR -= nSaldo
						 Else	
							nDispon  += nSaldo
							nTotFutR += nSaldo
						 EndIf
					  EndIf
					Endif  
					SE1->(dbSkip())
				EndDo
			Endif
			If nArecVenc # 0 .or. nApagVenc # 0
				nDispon += nArecVenc
				nDispon -= nApagVenc
				lBxFut := .F.
				lImpDev := .T.
				aadd(aDados3,Array(len(aDados3[1])))
				lBxFut := .T. 
				lImpDev := .F.
			Endif
		Endif
	
	Else// Se for mostrar por visão Gerencial

		FRVisaoGer(nDispon, @cArqTmp, oReport, nMoeda,nDecs) 
	

		dbSelectArea("FJ3")
		dbSetOrder(1)
		dbGoTop()
	
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		dbGoTop()  
	
		//Impressao
	
		Do While CARQTMP->(!EOF())
	
			If FJ3->(dbSeek(xFilial("FJ3")+MV_PAR20+AllTrim(CARQTMP->ORDEM))) //Procura pela descricao na FJ3 para impressao em branco			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inverte o saldo se assim a entidade estiver configurada ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FJ3->FJ3_FATSLD == "2" .And. !(FJ3->FJ3_IDENT $ "5" ) //Não for linha sem valor
					RecLock("cArqTmp",.F.)		
		    			CARQTMP->RECEBIDOS  := ((CARQTMP->RECEBIDOS) * -1)
		    			CARQTMP->PAGOS      := ((CARQTMP->PAGOS) * -1)
		    			CARQTMP->DISPON := ((CARQTMP->DISPON) * -1)
		   			MsUnLock()
		    		EndIf
			
		    EndIf  
		
		
			cData := SubStr(CARQTMP->CODDESC,1,10) 
		
			//Retira a data dos titulos vencidos
			If (mv_par06 == 1 .And. SubStr(CARQTMP->CODDESC,1,10) == "00/00/0000")
				RecLock("cArqTmp",.F.)
		   			CARQTMP->CODDESC := SubStr(CARQTMP->CODDESC,11,30) 
		  		MsUnLock()
		 	EndIf
		

		  	CARQTMP->(dbSkip())
		EndDo 
	
		
		cArqTmp->(dbCloseArea()) 
		fErase(cArqtmp + OrdBagExt())
		fErase(cArqtmp + GetDBExtension())        
	
	EndIf

	If (Empty(MV_PAR20))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma as Comissoes. Os criterios de selecao dos registros foram³
		//³determinados no instante da criacao do indice condicional.	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if mv_par07 == 1
			DbSelectArea("SE3")
			dbGoTop()
			While !Eof() .and. SE3->E3_DATA <= dDataBase
				nComissoes += xMoeda(SE3->E3_COMIS,1,mv_par02)
				dbSkip()
			End
	
			If nComissoes # 0
				nDispon -= nComissoes
	
				adados3[len(adados3)][DESC_TOTAL] := STR0019 //"Total de Comissoes A Pagar"
				adados3[len(adados3)][VL_PAG] := nComissoes
				adados3[len(adados3)][VL_DIS] := nDispon
				lBxFut := .T.
				lImpDev := .T.		
				aadd(aDados3,Array(len(aDados3[1])))
			Endif
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa titulos iniciais												  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDias := (dDataAte-dDataBase)
	
		oReport:SetMeter(nDias)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica Pedidos de Compra e de Venda								  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par04 == 1
			fc020Venda( mv_par08, /*cAliasPv*/, /*aTotais*/, /*lRegua*/, mv_par02, /*aPeriodo*/, /*cFilIni*/, /*cFilFin*/ )
		Endif
	
		If mv_par05 == 1 .and. TMPC7->(!Eof())
			fc020Compra("TMPC7",/*aTotais*/,/*lRegua*/,mv_par02,aPeriodo,/*cFilIni*/,/*cFilFin*/, /*cPedidos*/)
		Endif
		lDataInf := .F.
		lAchouUm := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Contas a Receber pela data de Vencimento					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For j := 1 To nDias
		
			dDataVenc := dDataBase+j-1
		
			lAchou := .F.
			dbSelectArea("SE1")
		
			If mv_par03 == 1
				dbSetOrder(7)
				dbseek( cFilSE1 + DTOS(dDataVenc) )
			Else
				dbSetOrder( nIndexSE1 )
				dbSeek(DTOS(dDataVenc))
			Endif
	
			oReport:IncMeter()
			
			While !Eof() .And. SE1->E1_VENCREA == dDataVenc
			
				IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilSE1
					Exit
				EndIF
				If mv_par03 == 2
					If lGestao .and. Substring(E1_FILIAL,1,nTamEmp)!=Substring(cFilSE1,1,nTamEmp)
						SE1->(dbSkip())
						Loop
					EndIf
				EndIf			
				If SE1->E1_TIPO $ MVRECANT
					dbSkip()
					Loop
				Endif
			
				IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE1->(dbSkip())
					Loop
				EndIF
			
				If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
					dbSkip( )
					Loop
				EndIf
			
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf

				If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
					dbSkip()
					Loop
				EndIf
				
				IF ( SE1->E1_SALDO = 0 .and. IIF( mv_par11 == 1, SE1->E1_BAIXA <= dDataBase, .T. )  ) .or. SE1->E1_SITUACA $ "27"
					dbSkip()
					Loop
				EndIF
		
				IF mv_par13 == 2 .And. SE1->E1_TIPO $ MVABATIM
					dbSkip()
					Loop
				EndIf 
		        If mv_par12 = 2
		           If SE1->E1_MOEDA != nMoeda   
		              SE1->(dbSkip())
		              Loop
		           EndIf
		        EndIf               
	        
							AAdd(aRecSE1,{SE1->E1_VENCREA,SE1->(Recno()),SE1->E1_NOMCLI})
			SE1->(dbSkip()) 
			EndDo
		Next j
	
		//Ordena por data e cliente respectivamente.
		aRecSE1 := aSort(aRecSE1,,,{|x,y| DTOS(x[1])+x[3]<DTOS(y[1])+y[3]})
	
	
		For j := 1 To nDias
	
			dDataVenc := dDataBase+j-1                        
	
			nPos := 0
	
			If (nPos := aScan(aRecSe1,{|x| x[1] == dDataVenc},1)) > 0
				While (nPos<=Len(aRecSe1)) .and. (aRecSe1[nPos][1] == dDataVenc)
					SE1->(dbGoTo(aRecSe1[nPos][2])) 
					If mv_par11 == 1
						nSaldup := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldup  := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,If(lTxMoeda,SE1->E1_VENCREA,dDataBase),nDecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
					End
	
					// Se titulo do Template GEM
					If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
						If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
							SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
							nSaldup += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
						EndIf
					EndIf
	
					dbSelectArea("SE1")
			
					If mv_par03 == 1
						dbSetOrder(7)
					Endif
			
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nDispon-=nSalDup
					Else
						nDispon+=nSalDup
					EndIf
			
//					IF !lAchou
					   dDataTrab := SE1->E1_VENCREA
					   If SE1->E1_SITUACA <> "0FG"		// Situacoes que nao considera dias de retencao
			                                                     
						dDataVcOri := SE1->E1_VENCTO
			                                
						//Verifico se o proximo dia util apos o vencimento eh igual ao vencto real do titulo
						//Se for igual e o titulo estiver em cobranca, aplico os dias de retencao do banco
						//Se for diferente e o titulo estiver em cobranca, quer dizer que ja foram aplicados os dias de retencao
						//logo nao aplico novamente.
						If DtoS( DataValida( dDataVcOri ) ) == DtoS( dDataTrab )

							// Posiciona no banco para obter dias de retencao
							SA6->( dbSetOrder( 1 ) )
							SA6->( MsSeek( xFilial("SA6") + SE1->( E1_PORTADO + E1_AGEDEP + E1_CONTA ) ) )
					
							// Dias de retencao do banco em que o titulo esta
							nDiasRet := SA6->A6_RETENCA

							// Calcula proxima data valida (nao feriado) adicionados os dias de retencao
							For nX := 1 To nDiasRet                         
								dDataTrab := DataValida( dDataTrab + 1, .T. )
							Next

						EndIf
		                         
					   EndIf
					   adados3[len(adados3)][DT_VENC] := dDataTrab
//					EndIF      
			
					adados3[len(adados3)][PREFIXO] := SE1->E1_PREFIXO
					adados3[len(adados3)][TITUL] := SE1->E1_NUM+(If(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
					adados3[len(adados3)][TIPO] := SE1->E1_TIPO
					adados3[len(adados3)][EMISSAO] := DTOC(SE1->E1_EMISSAO)
					adados3[len(adados3)][FORNEC] := SE1->E1_CLIENTE
					adados3[len(adados3)][NOM_FORNEC] := SubStr(SE1->E1_NOMCLI,1,25)
					adados3[len(adados3)][HISTORICO] := SubStr(SE1->E1_HIST,1,25)

					adados3[len(adados3)][15]:=If(Posicione('SA1',1,xFilial('SA1')+SE1->(E1_CLIENTE+E1_LOJA),'A1_TIPO')=="X","X","N")
	
					nAbatim := 0 
					If mv_par13 == 2
						If mv_par14 == 1
							dOldData := dDataBase
							dDataBase := CTOD("31/12/40")
						Endif
	
						nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par02,,SE1->E1_CLIENTE,SE1->E1_LOJA)
	
						If mv_par14 == 1
							dDataBase := dOldData
						Endif
	
					Endif	
					nSalDup -= nAbatim
					nDispon -= nAbatim
	
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					adados3[len(adados3)][VL_ORIG] := xMoeda(SE1->E1_VALOR+SE1->E1_ACRESC-SE1->E1_DECRESC-nAbatim,SE1->E1_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
					adados3[len(adados3)][VL_ORIG] -= FaDescFin("SE1",,SE1->E1_VALOR,SE1->E1_MOEDA)
					adados3[len(adados3)][VL_REC] := nSalDup
					adados3[len(adados3)][VL_DIS] := nDispon
			
					If mv_par02 != 1 .and. !lAchou
						adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf) 
						dDataImp:=dDataVenc
					EndIf
					lBxFut := .T.
					lImpDev := .T.		
					aadd(aDados3,Array(len(aDados3[1])))
			
					lAchou:=.t.
					dbSelectArea("SE1")
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nTotTitR -= nSalDup
					Else
						nTotTitR += nSalDup
					End	
					nPos += 1
				EndDo
			EndIf
		
		If cIpProj =="S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe aplica‡„o a ser resgatada no dia				³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SEG")
			If mv_par03 == 1
				dbSetOrder(2)
				dbSeek( cFilSEG + Dtos(dDataVenc) )
			Else
				dbSetOrder(nIndexSEG)
				dbSeek(Dtos(dDataVenc))
			Endif
		
			lAchou :=.f.
			While !Eof() .And. EG_DATARES == dDataVenc
			
				IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
					Exit
				EndIf
				If mv_par03 == 2
					If lGestao .and. Substring(EG_FILIAL,1,nTamEmp)!=Substring(cFilSEG,1,nTamEmp)
						SEG->(dbSkip())
						Loop
					EndIf
				EndIf
				If SEG->EG_TIPO == "EMP"
					dbSkip( )
					Loop
				EndIf
				nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
				nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
				nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
				nValGanho := nValJuros-EG_VALOR
				nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
				IF mv_par02 == 1
					nDispon += nValJuros
				Else
					dbSelectArea("SM2")
					dbSeek( dDataVenc )
					nDispon += nValJuros/&('SM2->M2_MOEDA'+cSuf)
				EndIF
				dbSelectArea("SEG")
	
				IF !lAchou 
					adados3[len(adados3)][DESC_TOTAL] := DtoC(EG_DATARES)
				EndIF
		
///				adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],11) + STR0021 + EG_TIPO + " - " + EG_BANCO  //"Projecao de Resgate de Aplicacao "
				adados3[len(adados3)][HISTORICO] := "Proj.Resgate Aplicacao " + EG_TIPO + " - " + EG_BANCO  //"Projecao de Resgate de Aplicacao "
				adados3[len(adados3)][VL_ORIG] := If(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf))
				adados3[len(adados3)][VL_REC] := If(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				adados3[len(adados3)][VL_DIS] := nDispon
	
				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf) 
				EndIF
				
				lAchou:=.T.
				
				lBxFut := .T.
				lImpDev := .T.		
				aadd(aDados3,Array(len(aDados3[1])))
	
				dbSelectArea("SEG")
				nTotTitR	+= IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				dbSkip()
			EndDo
		
			dbSelectArea("SEH")
			If mv_par03 == 1
				dbSetOrder(2)
				dbSeek(xFilial("SEH")+"A")
			Else
				dbSetOrder(nIndexSEH)
				dbSeek("A")
			Endif
	
			lAchou := .f.
			While ( !Eof() .And.If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
						SEH->EH_STATUS == "A" )
				If mv_par03 == 2
					If lGestao .and. Substring(EH_FILIAL,1,nTamEmp)!=Substring(xFilial("SEH"),1,nTamEmp)
		            	  SEH->(dbSkip())
			              Loop
					EndIf
				EndIf
				If ( SEH->EH_APLEMP != "EMP" )
					If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
						( SEH->EH_DATARES == dDataVenc )
						nValJuros := SEH->EH_SALDO
						If !SEH->EH_TIPO $ cAplCotas
							aValAplic := Fa171Calc(	dDataVenc,,,,,,,, mv_par03 = 1)
							nValJuros += aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
						Else
							aValAplic := {0,0,0,0,0,0}
							nAscan := Ascan(aAplicSeh, {|e|	e[1] == SEH->EH_CONTRAT .And.;
															 		   e[2] == SEH->EH_BCOCONT .And.;
																	   e[3] == SEH->EH_AGECONT})
							If nAscan > 0																	   
								aValAplic :=	Fa171Calc(dDataVenc,SEH->EH_SLDCOTA,,,,SE9->E9_VLRCOTA,aAplicSeh[nAscan][6],(SEH->EH_SLDCOTA * aAplicSeh[nAscan][6]))
							Endif	
							nValJuros := xMoeda(aValAplic[1]-(aValAplic[2]+aValAplic[3]+aValAplic[4]),1,mv_par02)
						Endif
					Else
						nValJuros := 0
					EndIf
					If ( nValJuros != 0 )
						IF MV_PAR02 == 1
							nDispon += (nValJuros)
						Else
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek( dDataVenc )
							nDispon += (nValJuros)/&('SM2->M2_MOEDA'+cSuf)
						EndIf
	
						IF !lAchou
							adados3[len(adados3)][DESC_TOTAL] := DtoC(SEH->EH_DATARES)
						EndIF
	
						adados3[len(adados3)][HISTORICO] := "Proj.Resgate Aplicacao "+SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Resgate de Aplicacao "
						adados3[len(adados3)][VL_ORIG] := If(MV_PAR02==1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))
						adados3[len(adados3)][VL_REC] := If(MV_PAR02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
						adados3[len(adados3)][VL_DIS] := nDispon
	
						IF ( MV_PAR02 != 1 .And. !lAchou )
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek(dDataVenc)
							adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
						EndIf
					
						lBxFut := .T.
						lImpDev := .T.		
						aadd(aDados3,Array(len(aDados3[1])))
					EndIf
					lAchou:=.T.
					nTotTitR	+= If(MV_PAR02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
	
					If dDataVenc < SEH->EH_DATA
						dDataVenc := SEH->EH_DATA
					EndIf
				EndIf
			
				dbSelectArea("SEH")
				dbSkip()
			EndDo
	
		Endif
	
			dbSelectArea("SE2")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE2")
				End
				SE2->(dbSetOrder(3))
				SE2->( dbSeek(cFilSE2 + DTOS(dDataVenc) ,.t.) )
			Else
				dbSetOrder( nIndexSE2 )
				SE2->(dbSeek(DTOS(dDataVenc)),.t.)
			End
		
			lAchou := .f.
			While !Eof() .And. E2_VENCREA == dDataVenc
			
				IF mv_par03 == 1 .and. E2_FILIAL != cFilSE2
					Exit
				EndIF
				If mv_par03 == 2
					If lGestao .and. Substring(E2_FILIAL,1,nTamEmp)!=Substring(cFilSE2,1,nTamEmp)
						SE2->(dbSkip())
		                 Loop
					EndIf
				EndIf			
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.t.)
					SE2->(dbSkip())
					Loop
				End
			
		        If mv_par12 = 2
		           If SE2->E2_MOEDA != nMoeda   
		              SE2->(dbSkip())
		              Loop
		           EndIf
		        EndIf
			
				If SE2->E2_BAIXA > dDataBase .And. mv_par11 == 1
					nSaldup:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldup:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				End
			
				IF mv_par13 == 2 .And. SE2->E2_TIPO $ MVABATIM
					dbSkip()
					Loop
				End
				If E2_TIPO $ MVPAGANT
					dbSkip( )
					Loop
				Endif
			
				IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE2->(dbSkip())
					Loop
				EndIF
			
				If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
					dbSkip()
					Loop
				End
			
				If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMISSAO > dDataBase .and. mv_par14 == 2)
					dbSkip()
					Loop
				End
			
				dbSelectArea("SE2")
				If mv_par03 == 1
					dbSetOrder(3)
				Endif
			
				IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nDispon+=nSalDup
				Else
					nDispon-=nSalDup
				Endif
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe cheque sobre titulo e busca no  ³
				//³SEF para verificar se cheque esta liberado para    ³
				//³imprimir ou nao o titulo.                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SE2->E2_IMPCHEQ == "S" .And. lLibCheq
					aAreaSE2 := GetArea()
					dbSelectArea("SEF")
					SEF->(dbSetOrder(3))      
					SEF->(MsSeek(xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))
					While SEF->(!Eof()) .And. lChqLiber .And.; 
							SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) ==;
							xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
						If mv_par03 == 2
							If lGestao .and. Substring(EF_FILIAL,1,nTamEmp)!=Substring(xFilial("SEF"),1,nTamEmp)
								SEF->(dbSkip())
						        Loop
							EndIf
						EndIf
				
						If SEF->EF_ORIGEM = "FINA390TIT" .And. SEF->EF_LIBER == "S"
							lChqLiber := .F.
						EndIf
						SEF->(dbSkip())
					EndDo
					RestArea(aAreaSE2)
					If !lChqLiber
						SE2->(dbSkip())
						Loop
					EndIf
				EndIf
	  		
//				IF !lAchou
					adados3[len(adados3)][DT_VENC] := SE2->E2_VENCREA
//				EndIF
	
				adados3[len(adados3)][PREFIXO] := SE2->E2_PREFIXO
				adados3[len(adados3)][TITUL] := SE2->E2_NUM+(IIF(!EMPTY(SE2->E2_PARCELA),"-",""))+SE2->E2_PARCELA
				adados3[len(adados3)][TIPO] := SE2->E2_TIPO
				adados3[len(adados3)][EMISSAO] := DTOC(SE2->E2_EMISSAO)
				adados3[len(adados3)][FORNEC] := SE2->E2_FORNECEDOR
				adados3[len(adados3)][NOM_FORNEC] := SubStr(SE2->E2_NOMFOR,1,25)
				adados3[len(adados3)][HISTORICO] := SubStr(SE2->E2_HIST,1,25)

				adados3[len(adados3)][15]:=If(Posicione('SA2',1,xFilial('SA2')+SE2->(E2_FORNECE+E2_LOJA),'A2_TIPO')=="X","X","N")
	
				nAbatim := 0
				If mv_par13 == 2
	
					//Quando considerar Titulos com emissao futura, eh necessario
					//colocar-se a database para o futuro de forma que a Somaabat()
					//considere os titulos de abatimento
					If mv_par14 == 1
						dOldData := dDataBase
						dDataBase := CTOD("31/12/40")
					Endif
	
					nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par02,,SE2->E2_FORNECE,SE2->E2_LOJA)
	
					If mv_par14 == 1
						dDataBase := dOldData
					Endif
	
				Endif	
				nSaldup -= nAbatim
				nDispon -= nAbatim      
				If cPaisLoc <> "BRA" .And. (E2_TIPO $ MV_CPNEG	 .Or. ( SE2->E2_TIPO $ MVPAGANT .And. (!Empty(SE2->E2_ORDPAGO) .Or. cPaisLoc =="ARG")))
					nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim) * -1
				Else
					nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim)
				EndIf
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
	
				adados3[len(adados3)][VL_ORIG] := xMoeda(nVlrImp,SE2->E2_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				IF cPaisLoc <> "BRA" .And. E2_TIPO $ MVPAGANT+"/"+MV_CPNEG
					adados3[len(adados3)][VL_PAG] := nSalDup * -1
				Else
					adados3[len(adados3)][VL_PAG] := nSalDup
				Endif
				adados3[len(adados3)][VL_DIS] := nDispon
	
				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIF
            	
            	fAddDetalhe()
	
				lBxFut := .T.
				lImpDev := .T.		
//				oSection3:PrintLine()
///				aFill(aDados3,nil)
				aadd(aDados3,Array(len(aDados3[1])))
	
				lAchou:=.T.
				dbSelectArea("SE2")
				IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nTotTitP -= nSalDup
				Else
					nTotTitP += nSalDup
				End
				dbSkip()
			End
		
		If cIpProj =="S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe emprestimo a pagar no dia.					  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea( "SEG" )
			If mv_par03 == 1
				dbSetOrder(2)
				dbSeek( cFilSEG + Dtos(dDataVenc) )
			Else
				dbSetOrder( nIndexSEG ) 
				dbSeek(Dtos(dDataVenc))
			Endif
		
			lAchou := .f.
	
			While !Eof() .And. EG_DATARES == dDataVenc
			
				IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
					Exit
				EndIf
				If mv_par03 == 2
					If lGestao .and. Substring(EG_FILIAL,1,nTamEmp)!=Substring(cFilSEG,1,nTamEmp)
						SEG->(dbSkip())
						Loop
					EndIf
				EndIf
			
				If SEG->EG_TIPO != "EMP"
					dbSkip( )
					Loop
				EndIf
			
				nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
				nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
				nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
				nValGanho := nValJuros-EG_VALOR
				nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
				IF mv_par02 == 1
					nDispon -= nValJuros
				Else
					dbSelectArea("SM2")
					dbSeek( dDataVenc )
					nDispon -= nValJuros/&('SM2->M2_MOEDA'+cSuf)
				EndIF
				dbSelectArea("SEG")
	
				IF !lAchou
					adados3[len(adados3)][DESC_TOTAL] := DtoC(EG_DATARES)
				EndIF
	
				adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],11) + STR0022 + EG_TIPO + " - " + EG_BANCO  //"Projecao de Pagamento de Emprestimo "
				adados3[len(adados3)][VL_ORIG] := If(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf))
				adados3[len(adados3)][VL_PAG] := If(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				adados3[len(adados3)][VL_DIS] := nDispon
	
				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIF
			
				lAchou:=.T.
			
				lBxFut := .T.
				lImpDev := .T.		
				aadd(aDados3,Array(len(aDados3[1])))				
	
				dbSelectArea("SEG")
				nTotTitP	+= IIF(mv_par02==1,nValJuros,nValJuros/ &('SM2->M2_MOEDA'+cSuf))
				dbSkip()
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe emprestimo a pagar no dia.					  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SEH")
			If ( MV_PAR03 == 1 )
				dbSetOrder(2)
				dbSeek(xFilial("SEH")+"A")
			Else
				dbSetOrder( nIndexSEH ) 
				dbSeek("A")
			Endif
	
			lAchou := .f.
			While ( !Eof() .And. If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
						SEH->EH_STATUS=="A" )
				If mv_par03 == 2
					If lGestao .and. Substring(EH_FILIAL,1,nTamEmp)!=Substring(xFilial("SEH"),1,nTamEmp)
						SEH->(dbSkip())
						Loop
					EndIf
				EndIf
				If ( SEH->EH_APLEMP == "EMP" )
					If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
						( SEH->EH_DATARES == dDataVenc )
						nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)
		            If mv_par02 == 1 //Controlo a operacao para moeda 1 e demais moedas (2~X)
							nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)   //Moeda 1
						Else
							nValJuros := SEH->EH_SALDO                            //Demais moedas (2~X)
						EndIf
						aValAplic := Fa171Calc(dDataVenc,,,,,,,, mv_par03 = 1)
						If Len(aValAplic) > 0	
							nValJuros += aValAplic[2,2]
						Endif	
					Else
						nValJuros := 0
					EndIf
					If ( nValJuros != 0 )
						If ( MV_PAR02 == 1 )
							nDispon -= (nValJuros)
						Else
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek( dDataVenc )
							nDispon -= (nValJuros)
						EndIf
	
						IF !lAchou
							//adados3[len(adados3)][DESC_TOTAL] := DtoC(SEH->EH_DATARES)
							adados3[len(adados3)][DESC_TOTAL] := If( !Empty(SEH->EH_DATARES) , DtoC(SEH->EH_DATARES),nil )
						EndIf
	
		            If(SEH->EH_MOEDA > 1)
		            	nValMoeda := &('SM2->M2_MOEDA' + CVALTOCHAR(SEH->EH_MOEDA))
		            Else
		            	nValMoeda := 1
		            EndIf
						adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],11) + STR0022 +SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Pagamento de Emprestimo "
						adados3[len(adados3)][VL_ORIG] := If(MV_PAR02==1,SEH->EH_SALDO*nValMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)))
						adados3[len(adados3)][VL_PAG] := If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
						adados3[len(adados3)][VL_DIS] := nDispon
			
						If ( MV_PAR02!=1 .And. !lAchou )
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek(dDataVenc)
							adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
						EndIf
	
///						HabiCel(.F.,oReport)
						lBxFut := .T.
						lImpDev := .T.						
						aadd(aDados3,Array(len(aDados3[1])))
					EndIf
	
					lAchou:=.T.
				
					nTotTitP	+= If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
	
					If dDataVenc < SEH->EH_DATA
						dDataVenc := SEH->EH_DATA
					EndIf
				EndIf
				dbSelectArea("SEH")
				dbSkip()
			EndDo
	
		Endif
			nEL:=0
			IF Len(aVendas)>0
				nEl:=Ascan(adVendas,dDataVenc)
				If nEl > 0 .And. !lAchouUm
					lAchouUm := .T.
				Endif	
				// Nao encontrou um pedido de venda na data atual e eh a primeira busca
				If !lAchouUm .And. !lDataInf 
					// Procura em uma data menor, apenas uma vez
					nEl:=Ascan(adVendas,{|e| e <= dDataVenc} )
					lDataInf := .T.
				Endif
			EndIF
			lAchou := .f.
			IF nEl != 0
	
				IF !lAchou
					adados3[len(adados3)][DESC_TOTAL] := DtoC(dDataVenc)
				EndIF
			
				nValor := aVendas[nEl,2]
				nEl++		
				Do While nEl <= Len(aVendas) .And. aVendas[nEl,1] == dDataVenc
					nValor += aVendas[nEl,2]
					nEl++
				EndDo
			
				nDispon += nValor
			
				adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],11) + STR0023  //"Pedidos de Vendas"
				adados3[len(adados3)][VL_REC] := nValor
				adados3[len(adados3)][VL_DIS] := nDispon
	
				IF mv_par02 != 1 .and. !lAchou
					dbSelectArea("SM2")
					Seek dDataVenc
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIF
	
				lBxFut := .T.
				lImpDev := .T.				
				aadd(aDados3,Array(len(aDados3[1])))
	
				lAchou := .T.
				nTotTitR += nValor
			EndIF
		
			nEl:=0
		
			IF Len(aCompras)>0
				If lPrjCni
					nEl := Ascan(adCompras,{|e| e <= dDataVenc}) 
				Else
					nEl := Ascan(adCompras,dDataVenc)
				EndIf
			EndIF
		
			lAchou := .f.
			IF nEl != 0
				IF !lAchou
					adados3[len(adados3)][DESC_TOTAL] := DtoC(dDataVenc)
				EndIF
	
			nValor:=0
			For i:=1 to Len(aCompras)
				If lPrjCni
					If aCompras[i][1]<=dDataVenc
						nValor+= aCompras[I][2]
					EndIf
				Else
					If aCompras[i][1]==dDataVenc
						nValor+= aCompras[I][2]
					EndIf
				EndIf
			Next i
			nDispon -= nValor
	      
				adados3[len(adados3)][DESC_TOTAL] := PadR(adados3[len(adados3)][DESC_TOTAL],11) + STR0024  //"Pedidos de Compras"
				adados3[len(adados3)][VL_PAG] := nValor
				adados3[len(adados3)][VL_DIS] := nDispon
	
				IF mv_par02 != 1 .and. ! lAchou
					dbSelectArea("SM2")
					Seek dDataVenc
					adados3[len(adados3)][TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIF
	
				lBxFut := .T.
				lImpDev := .T.				
				aadd(aDados3,Array(len(aDados3[1])))
	
				nTotTitP += nValor
				lAchou := .T.
			EndIF
		
			If nTotTitR !=0 .or. nTotTitP != 0
/*
				adados3[len(adados3)][PREFIXO]	:= ""
				adados3[len(adados3)][TITUL]		:= ""
				adados3[len(adados3)][EMISSAO]	:= " "
				adados3[len(adados3)][FORNEC]		:= ""
				adados3[len(adados3)][NOM_FORNEC]	:= ""
				adados3[len(adados3)][HISTORICO]	:= ""
				adados3[len(adados3)][VL_ORIG]	:= 0

				aadd(aDados3,Array(len(aDados3[1])))
	
				adados3[len(adados3)][DESC_TOTAL] := STR0025 + DtoC(dDataVenc)  //"Total Do Dia ---> "
				adados3[len(adados3)][VL_PAG] := nTotTitP
				adados3[len(adados3)][VL_REC] := ntotTitR
				adados3[len(adados3)][VL_DIS] := nDispon
*/

				aadd(aDados5,Array(len(aDados5[1])))
	
				adados5[len(adados5)][1] := DtoC(dDataVenc)  //"Total Do Dia ---> "
				adados5[len(adados5)][2] := nTotTitP
				adados5[len(adados5)][3] := ntotTitR
				adados5[len(adados5)][4] := nDispon
	
				lBxFut := .T.
				lImpDev := .T.				
///				aadd(aDados3,Array(len(aDados3[1])))
				nTotGTitR += nTotTitR
				nTotGTitP += nTotTitP
				nTotTitP := 0
				nTotTitR := 0   
			Endif
		
		Next j
	
	
		adados3[len(adados3)][DESC_TOTAL] := STR0026  //"Total Geral  --->"
		adados3[len(adados3)][VL_PAG] := nTotGTitP+nApagVenc
		adados3[len(adados3)][VL_REC] := nTotGTitR+nTotFutR+nArecVenc
		adados3[len(adados3)][VL_DIS] := nDispon
	
		lBxFut := .T.
		lImpDev := .T.		
		aadd(aDados3,Array(len(aDados3[1])))

	EndIf
EndIf
/*
GESTAO - inicio */
If !Empty(aTmpFil)
	For nX := 1 To Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])
	Next
Endif
/* GESTAO - fim
*/		
// Contas a receber
RetIndex("SE1")
dbSelectArea("SE1")
SE1->(dbSetOrder(1))
SE1->(dbClearFilter())

// Contas a pagar
RetIndex("SE2")
dbSelectArea("SE2")
SE2->(dbSetOrder(1))
SE2->(dbClearFilter())

// Comissao de vendas
RetIndex("SE3")
dbSelectArea("SE3")
SE3->(dbSetOrder(1))
SE3->(dbClearFilter())

// Movimentacao bancaria
RetIndex("SE5")
dbSelectArea("SE5")
SE5->(dbSetOrder(1))
SE5->(dbClearFilter())

// Contas Corrente
RetIndex("SA6")
dbSelectArea("SA6")
SA6->(dbSetOrder(1))
SA6->(dbClearFilter())

// Saldos bancarios
RetIndex("SE8")
dbSelectArea("SE8")
SE8->(dbSetOrder(1))
SE8->(dbClearFilter())

// Controle de aplicacoes
RetIndex("SEG")
dbSelectArea("SEG")
SEG->(dbSetOrder(1))
SEG->(dbClearFilter())

RetIndex("SEH")
dbSelectArea("SEH")
SEH->(dbSetOrder(1))
SEH->(dbClearFilter())

adados2[len(adados2)][DESCRICAO] := "Disponivel (A+B) "+Replicate(".",180)
adados2[len(adados2)][DISPONIVEL] := nDisponA
aadd(aDados2,Array(len(aDados2[1])))



aDados1:=fAjusteNil(aDados1)
aDados2:=fAjusteNil(aDados2)
aDados3:=fAjusteNil(aDados3,{9,10,11,12})
aDados4:=fAjusteNil(aDados4)
aDados5:=fAjusteNil(aDados5)

aDados4:=faddTotais(aDados4)

/*
#DEFINE DT_VENC		1
#DEFINE PREFIXO		2
#DEFINE TITUL		3
#DEFINE TIPO		4
#DEFINE EMISSAO		5
#DEFINE FORNEC		6
#DEFINE NOM_FORNEC	7
#DEFINE HISTORICO	8
#DEFINE VL_ORIG		9
#DEFINE VL_PAG		10
#DEFINE VL_REC		11
#DEFINE VL_DIS		12
#DEFINE TAXA		13
#DEFINE OBSERV		14
#DEFINE DESC_TOTAL	15         
*/

MsgRun("Aguarde....", "Exportando para o Excel",{||fFormatExc({aCabec2,aCabec3,aCabec4,aCabec5},{aDados2,aDados3,aDados4,aDados5},"Fluxo de Caixa",targetDir,{"RESUMO","FLUXO","POS_PAGAR","POS_RESUMIDA"})} )

Ferase(cArqSEH+OrdBagExt())
Ferase(cArqSEG+OrdBagExt())
Ferase(cArqSE5+OrdBagExt())
Ferase(cArqSE2+OrdBagExt())
Ferase(cArqSE1+OrdBagExt())
Ferase(cArqSE3+OrdBagExt())
Ferase(cArqSE8+OrdBagExt())
Ferase(cArqSA6+OrdBagExt())

cNumMoeda := " "
Return

Static Function fAddDetalhe()
*****************************
Local cCC:=""
///					1							2				3		4			5 					6				7				8			9				                   10                             11                               12
///aCabec4:={"Codigo-Nome do Fornecedor","Prf-Numero-Parc.","Tp","Natureza","Data de Emissao","Data de Vencto","Vencto Real","Valor Original","Tit Vencidos Valor nominal","Tit Vencidos Valor corrigido","Titulos a vencer Valor nominal","Historico(Vencidos+Vencer)"}

aadd(aDados4,array(len(aDados4[1])))

aDados4[len(aDados4)][1]:=aDados3[len(aDados3)][FORNEC]+"-"+aDados3[len(aDados3)][NOM_FORNEC]
aDados4[len(aDados4)][2]:=aDados3[len(aDados3)][PREFIXO]+"-"+aDados3[len(aDados3)][TITUL]
aDados4[len(aDados4)][3]:=aDados3[len(aDados3)][TIPO]
aDados4[len(aDados4)][4]:=SE2->E2_NATUREZ
aDados4[len(aDados4)][5]:=aDados3[len(aDados3)][EMISSAO]
aDados4[len(aDados4)][6]:=DTOC(SE2->E2_VENCTO)
aDados4[len(aDados4)][7]:=DTOC(SE2->E2_VENCREA)  //// Vencto Real
aDados4[len(aDados4)][8]:=SE2->E2_VALOR
If SE2->E2_VENCREA<DDATABASE
	aDados4[len(aDados4)][9]:=SE2->E2_VALOR
	aDados4[len(aDados4)][10]:=aDados3[len(aDados3)][VL_PAG]
	aDados4[len(aDados4)][11]:=0

Else
	aDados4[len(aDados4)][9]:=0
	aDados4[len(aDados4)][10]:=0
	aDados4[len(aDados4)][11]:=aDados3[len(aDados3)][VL_PAG]
Endif
aDados4[len(aDados4)][12]:=aDados3[len(aDados3)][HISTORICO]

cCC:=fBuscaCC()

aDados4[len(aDados4)][13]:=cCC

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDF140X  ºAutor  ³Fabricio Cargnin    º Data ³  03/12/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca Centros de Custos do título                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fBuscaCC()
**************************
Local cCC:=""
Local cQuery

If Alltrim(SE2->E2_TIPO)=="NF"

	cQuery:=" SELECT DISTINCT D1_CC FROM "+RetSqlTab("SD1")
	cQuery+="  WHERE "+RetSqlFil("SD1")
	cQuery+="  	AND D1_DOC='"+SE2->E2_NUM+"'"
	cQuery+="  	AND D1_SERIE='"+SE2->E2_PREFIXO+"'"
	cQuery+="  	AND D1_FORNECE='"+SE2->E2_FORNECE+"'"
	cQuery+="  	AND D1_LOJA='"+SE2->E2_LOJA+"'"
	cQuery+="  	AND " +RetSqlDel("SD1")

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E2CC",.T.,.T.)

    While E2CC->(!Eof()) 
        If !Empty(E2CC->D1_CC)
        	cCC+=Alltrim(E2CC->D1_CC)+","
        Endif
		E2CC->(DBSkip())
	End
	E2CC->(DBCloseArea())
    If len(cCC)>0
       cCC:=Subs(cCC,1,len(cCC)-1)
    Endif
Endif	

Return cCC



Static function faddTotais(aDados4)
***********************************
Local nTot1:=nTot2:=nTot3:=nTot4:=nTotG1:=nTotG2:=nTotG3:=nTotG4:=0
Local dData:=aDados4[1][6]
Local aDadosRet:={}
Local i

aDados4 := aSort(aDados4,,,{|x,y| DTOS(CTOD(x[6]))<DTOS(CTOD(y[6]))})

For i:=1 to len(aDados4)
	If !empty(aDados4[i][1])
		If aDados4[i][6]<>dData
			dData:=aDados4[i][6]	
			nTotG1+=nTot1
			nTotG2+=nTot2
			nTotG3+=nTot3
			nTotG4+=nTot4
			aadd(aDadosRet,{"SubTotal.............","","","","","","",nTot1,nTot2,nTot3,nTot4,"",""})
			nTot1:=0
			nTot2:=0
			nTot3:=0
			nTot4:=0
	    Endif
	    nTot1+=If(!Empty(aDados4[i][8]),aDados4[i][8],0)
	    nTot2+=If(!Empty(aDados4[i][9]),aDados4[i][9],0)
	    nTot3+=If(!Empty(aDados4[i][10]),aDados4[i][10],0)
	    nTot4+=If(!Empty(aDados4[i][11]),aDados4[i][11],0)
	    aadd(aDadosRet,aDados4[i])
    Endif
Next i

nTotG1+=nTot1
nTotG2+=nTot2
nTotG3+=nTot3
nTotG4+=nTot4
aadd(aDadosRet,{"SubTotal.............","","","","","","",nTot1,nTot2,nTot3,nTot4,"",""})

aadd(aDadosRet,{"Total Geral.............","","","","","","",nTotG1,nTotG2,nTotG3,nTotG4,"",""})


Return aDadosRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FA140Imp ³ Autor ³ Wagner Xavier 		  ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fluxo de Caixa Analitico											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA140IMP(lEnd,wnRel,cString)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd	  - A‡Æo do Codeblock										  ³±±
±±³			 ³ wnRel   - T¡tulo do relat¢rio 									  ³±±
±±³			 ³ cString - Mensagem													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FA140Imp(lEnd,wnRel,cString,aAplicSeh)

LOCAL cbCont,CbTxt
LOCAL nDias
LOCAL nValor
LOCAL w
LOCAL nTotSaidas
LOCAL dDataVenc
LOCAL lAchou	:= .F.
LOCAL dDataAte
LOCAL dDataImp
LOCAL limite			:= 220
LOCAL lContinua		:= .T.
LOCAL lFirst			:= .T.
LOCAL nDispon			:= 0
LOCAL nEl				:= 0
LOCAL aContas			:= {}
LOCAL nDiasInt			:= 0
LOCAL nJurDiario		:= 0
LOCAL nValJuros		:= 0
LOCAL nValGanho		:= 0
LOCAL aValAplic      := 0
LOCAL nTotTitR			:= 0
LOCAL nTotTitP			:= 0
LOCAL nTotGTitR		:= 0
LOCAL nTotGTitP		:= 0
LOCAL nRecHoje			:= 0
LOCAL nPagHoje			:= 0
Local nChqPend			:= 0
LOCAL nTotAplic		:= 0
LOCAL nTotResg			:= 0
LOCAL nTotEntradas	:= 0
LOCAL aAplic			:= {}
LOCAL aResgate			:= {}
LOCAL aBancosA			:= {}
LOCAL aBancosR			:= {}
LOCAL nSalDup			:= 0
LOCAL cArqSA6			:= " "
LOCAL cArqSE1			:= " "
LOCAL cArqSE2			:= " "
LOCAL cArqSE5			:= " "
LOCAL cArqSEG			:= " "
LOCAL cArqSEH			:= " "
LOCAL cArqFJA			:= " "
LOCAL cCondSE1			:= " "
LOCAL cCondSE2			:= " "
LOCAL cCondSE5			:= " "
LOCAL nIndexSE3
LOCAL nIndexSE1
LOCAL nIndexSE2
LOCAL nIndexSE5
LOCAL nIndexSEG
LOCAL nIndexSEH
LOCAL nIndexFJA
LOCAL nApagVenc		:= 0 
LOCAL nArecVenc		:= 0 
LOCAL nComissoes	:= 0
LOCAL cArqSE3		:= ""
Local dDtSE8        := Ctod("")
Local lSldSE8		:= .F.
Local nIndSE8		:= 1
Local cArqSE8       := ""
Local nRegSa6       := 0
Local nRecSE8       := 0
Local nDecs			:= GetMv("MV_CENT"+(IIF(mv_par02 > 1 , STR(mv_par02,1),""))) 
Local nMoedaBco		:=	1
Local nMoeda        := mv_par02
Local cAplCotas   	:= GetMv("MV_APLCAL4")
Local nAscan
Local lDataInf := .F.
Local lAchouUm := .F.
Local nAbatim
Local nVlrImp	:= 0
Local dOldData	:= dDatabase
Local nLimCred := 0
Local j
Local i        := 0
Local lLibCheq := GetMv("MV_LIBCHEQ")=="N" // Para controlar os cheques pendentes de liberacao.
Local lChqLiber := .T.
Local lTxMoeda	:= .T.
Local nAcumRc 	:= 0
Local nTotFutR := 0
Local aStru 	:= SE1->(DbStruct())
Local lImpFut  := .F.
Local nVlMoeda := 0
Local lMovBco := .F. 
Local lSldZera := IIF(mv_par18==1,.F.,.T.)
Local dVencRea		:= CtoD("")
Local dDataVcOri	:= CtoD("")
Local nDiasRet		:= 0 
Local nX			:= 0
LOCAL cArqTmp	:= ""             // Arquivo temporario das movimentacoes
Local cData := ""
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI()
Local lSolFund	:=  cPaisLoc == "ARG" .and. MV_PAR20 == 1
Local lFirstTime := .F.

Local cFilSA6   := xFilial("SA6")
Local cFilSE5   := xFilial("SE5")
Local cFilSE2   := xFilial("SE2")
Local cFilSE1   := xFilial("SE1")
Local cFilSEG   := xFilial("SEG")
Local cFilFJA   := xFilial("FJA")
Local nTamEmp := Len(FwCodEmp())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt  := SPACE(10)
cbcont := 0
li 	 := 80
m_pag  := 1

//Ponto de entrada para escolha entre bancos com ou sem movimento
If ExistBlock("FA140MVB")
	lMovBco := ExecBlock("FA140MVB")
Endif

if mv_par03 == 2

	// Contas a receber
	dbSelectArea("SE1")
	cArqSE1 := SubStr(criatrab("",.f.),1,7)+"A"
	IndRegua("SE1",cArqSE1,"DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE1 := RetIndex("SE1") + 1
	#IFNDEF TOP
		SE1->(dbSetIndex(cArqSE1+OrdBagExt()))
	#ENDIF
	dbSetOrder( nIndexSE1 ) 
	
	// Contas a pagar
	dbSelectArea("SE2")
	cArqSE2 := SubStr(criatrab("",.f.),1,7)+"B"
	IndRegua("SE2",cArqSE2,"DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE2 := RetIndex("SE2") + 1
	#IFNDEF TOP
		SE2->(dbSetIndex(cArqSE2+OrdBagEXT()))
	#ENDIF
	dbSetOrder( nIndexSE2 )
		
	// Movimentacao bancaria
	dbSelectArea("SE5")
	cArqSE5 := SubStr(criatrab("",.f.),1,7)+"C"
	IndRegua("SE5",cArqSE5,"DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE5 := RetIndex("SE5") + 1
	#IFNDEF TOP
		SE5->(dbSetIndex(cArqSE5+OrdBagEXt()))
	#ENDIF

	//Contas Correntes
	If !Empty(xFilial("SA6"))
		dbSelectArea("SA6")
		cArqSA6 := CriaTrab(,.F.)
		IndRegua("SA6",cArqSA6,"A6_COD+A6_AGENCIA+A6_NUMCON",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		nIndSA6 := RetIndex("SA6") + 1
		#IFNDEF TOP
			dbSetIndex(cArqSA6+OrdBagExT())
		#ENDIF
		dbSetOrder(nIndSA6)
	Endif

	// Saldo Bancario
	dbSelectArea("SE8")
	cArqSE8 := CriaTrab(,.F.)
	IndRegua("SE8",cArqSE8,"E8_BANCO+E8_AGENCIA+E8_CONTA+DTOS(E8_DTSALAT)",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndSE8 := RetIndex("SE8") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE8+OrdBagExT())
	#ENDIF
	dbSetOrder(nIndSE8)

	// Aplicacoes e emprestimos
	dbSelectArea("SEG")
	cArqSEG := SubStr(criatrab("",.f.),1,7)+"D"
	IndRegua("SEG",cArqSEG,"DTOS(EG_DATARES)+EG_BANCO+EG_AGENCIA+EG_CONTA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	SEG->(dbCommit())
	nIndexSEG := RetIndex("SEG") + 1
	#IFNDEF TOP
		SEG->(dbSetIndex(cArqSEG+OrdBagEXT()))
	#ENDIF
	// Aplicacoes e emprestimos
	dbCommit()
	dbSelectArea("SEH")
	cArqSEH := criatrab("",.f.)
	IndRegua("SEH",cArqSEH,"EH_STATUS+EH_APLEMP",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	SEH->(dbCommit())
	nIndexSEH := RetIndex("SEH") + 1
	#IFNDEF TOP
		SEH->(dbSetIndex(cArqSEH+OrdBagExt()))
	#ENDIF

	//Solicitacoes de Fundo 
 
	 If lSolFund
		DbSelectArea("FJA")
		cArqFJA := CriaTrab(,.F.)
		IndRegua("FJA",cArqFJA,"DTOS(FJA_DATAPR)",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		nIndexFJA := RetIndex("FJA") + 1
		#IFNDEF TOP
			FJA->(DbSetIndex(cArqFJA+OrdBagExT()))
		#ENDIF
	 EndIf
    
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria indice condicional temporario para analise das comissoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par07 == 1		// Analisa comissoes == Sim

	If Empty(cArqSE3)

		dbSelectArea("SE3")
		cArqSE3 := SubStr(criatrab("",.f.),1,7)+"E"
		cChave := "DTOS(E3_DATA)"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Condicao 1 - Somente filial 			  ³
		//³Condicao 2 - Todas filias (Empresa)	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			if mv_par03 == 1
				// Nao Alterar o ctod(01/01/80)
				cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'".AND.E3_FILIAL=="'+xFilial("SE3")+'"'
			else
				cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'"'
			endif
		#ELSE
			If mv_par03 == 1
				cCond := "EMPTY(E3_DATA) .and. E3_FILIAL == xfilial('SE3')"
			Else
				cCond := "EMPTY(E3_DATA)"
			Endif
		#ENDIF
		
		IndRegua("SE3",cArqSE3,cChave,,cCond,OemToAnsi(STR0008))  //"Selecionando Registros..."
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		#IFNDEF TOP
			SE3->(dbSetIndex(cArqSE3+OrdBagExt()))
		#ENDIF
		dbSetOrder(nIndexSE3)
		SE3->(DbGoTop())
	Else
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		#IFNDEF TOP
			SE3->(dbSetIndex(cArqSE3+OrdBagExt()))
		#ENDIF
		dbSetOrder( nIndexSE3 )
	Endif
Endif

Titulo += " em "+GetMV("MV_MOEDA"+AllTrim(Str(mv_par02,2)))
dDataAte := dDataBase+mv_par01

IF mv_par02 != 1
	cSuf := AllTrim(Str(mv_par02,2))
	cabec1 := OemToAnsi(STR0009) //"Data Ref Prf Numero    PC Tipo Dt Emiss Cli/For               Nome Cliente/Fornecedor     Historico                  Valor Original          a Receber            a Pagar          Disponivel         Taxa do Dia    Observacoes"
	dbSelectArea("SM2")
	dbSeek( dDataBase )
EndIF

IF li == 80
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime disponibilidade Bancaria									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA6")
If ( MV_PAR03 == 1 )
	dbSeek( cFilSA6 )
Else
	dbGotop()
EndIf
cSuf := AllTrim(Str(mv_par02,2,0))
While ! SA6->(Eof()) .and. If(MV_PAR03==1,SA6->A6_FILIAL == cFilSA6,.T.)
	
	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
		lFirst:=.T.
	EndIF
	
	IF SA6->A6_FLUXCAI == "N"
		SA6->(dbSkip())
		Loop
	Endif
	nRegSa6 := RecNo()
	If lFirst
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se houve movimenta‡„o bancaria no dia da emissao do fluxo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE5")
		// 1-Verifica filial
		If mv_par03 == 1			
			cCondSE5 := "!EOF() .and. E5_FILIAL == xFilial('SE5')"
		Else
			cCondSE5 := "!EOF()"
		Endif
		
		If mv_par03 == 1  // 1-Verifica Filial
			dbSetOrder(1)
			dbSeek( cFilSE5 + DTOS(dDataBase),.T. )
		Else
			dbSetOrder(nIndexSE5)
			dbSeek(DTOS(dDataBase),.T.)
		Endif
		
		While &cCondSE5
			If mv_par14 == 1
			   If E5_DATA > dDataAte
			      Exit
			   EndIf			
			Else
			   If E5_DATA > dDataBase
			      Exit
			   EndIf						
			Endif 
			
			IF mv_par03 == 1 .and. E5_FILIAL != cFilSE5
				Exit
			EndIF
			
			IF E5_SITUACA == "C" .or. E5_TIPODOC $ "JRşMTşDCşBAşCMşJ2şM2şD2şC2şV2şCXşCPüTL"
				dbSkip( )
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe baixas estornadas           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
				dbskip()
				loop
			EndIf
			nMoedaTit := BuscaMoeda()
        		
			If cPaisLoc	# "BRA".And.!Empty(SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA)
				SA6->(DbSetOrder(1))
				SA6->(DbSeek(xFilial()+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA))
				nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
			Else
				nMoedaBco	:=	1
			Endif

            If mv_par12 = 2
               If nMoedaBco <> nMoeda   
                  SE5->(dbSkip())
                  Loop
               EndIf
            EndIf
			
			IF E5_TIPODOC == "AP"  .And. E5_RECPAG = "P"     //Aplicacoes
				nTotAplic += xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosA,E5_BANCO)
				IF nEl == 0
					AADD(aBancosA,E5_BANCO)
					AADD(aAplic,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aAplic[nEl][2] += xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf
			ElseIf E5_TIPODOC == "AP" .And. E5_RECPAG = "R"      //Estorno de Aplicacoes
				nTotAplic -= xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosA,E5_BANCO)
				IF nEl == 0
					AADD(aBancosA,E5_BANCO)
					AADD(aAplic,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aAplic[nEl][2] -= xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf
			ElseIf E5_TIPODOC == "RF" .And. E5_RECPAG = "R"  //Resgates
				nTotResg += xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosR,E5_BANCO)
				IF nEl == 0
					AADD(aBancosR,E5_BANCO)
					AADD(aResgate,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aResgate[nEl][2]+=xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf
			ElseIf E5_TIPODOC == "RF" .And. E5_RECPAG = "P"  //Estorno de Resgates
				nTotResg -= xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				nEl := Ascan(aBancosR,E5_BANCO)
				IF nEl == 0
					AADD(aBancosR,E5_BANCO)
					AADD(aResgate,{E5_BANCO,E5_VALOR,E5_FILIAL})
				Else
					aResgate[nEl][2]-=xMoeda(E5_VALOR,nMoedaBco,nMoeda,E5_DATA,nDecs+1)
				EndIf	
			ElseIf E5_TIPODOC == "EP" .And. E5_RECPAG=="R" // Emprestimo
				nRecHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "EP" .And. E5_RECPAG=="P" // Estorno de Emprestimo
				nRecHoje -= Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "PE" .And. E5_RECPAG=="P" // Pagamento de emprestimo
				nPagHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "PE" .And. E5_RECPAG=="R" // Estorno de pagamento de emprestimo
				nPagHoje -= Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_TIPODOC == "RA" .And. E5_RECPAG=="R" .And. E5_DATA <> dDataBase  // Pagamento Antecipado
				nPagHoje -= Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1))												 									 			
			ElseIf E5_RECPAG == "R" .And. ! E5_TIPODOC $ "EP#PE#AP#RF"
				// Movimento a receber que nao seja emprestimo nem pagto de emprestimo
				nRecHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
			ElseIf E5_RECPAG == "P" .And. ! E5_TIPODOC $ "EP#PE#AP#RF"
				If lLibCheq
					// Pesquisa cheque pendentes de liberacao
					SEF->(DbSetOrder(3))									 
					If SEF->(MsSeek(xFilial("SEF")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_NUMCHEQ+E5_SEQ))) .And.;
						SEF->EF_LIBER $ " N"
						nChqPend += SEF->EF_VALOR
					Else
						// Movimento a pagar que nao seja emprestimo nem pagto de emprestimo
						nPagHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
										 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))
					Endif	
				Else
					// Movimento a pagar que nao seja emprestimo nem pagto de emprestimo
					nPagHoje += Iif(mv_par02 == 1,xMoeda(E5_VALOR,nMoedaBco,1,E5_DATA,nDecs+1),;
									 If(SEH->EH_MOEDA > 1,E5_VLMOED2,xMoeda(E5_VLMOED2,nMoedaTit,nMoeda,E5_DATA,nDecs+1)))	 
				Endif	
			EndIf
			
			dbSkip()
			
		End
		
		IF (nPagHoje+nRecHoje+nTotAplic+nTotResg+nChqPend) != 0
			@li,0 PSAY OemToAnsi(STR0010)  //"Movimentacao na data ate a hora da emissao"
			nTotEntradas := nTotResg + nRecHoje
			nTotSaidas	 := nTotAplic + nPagHoje + nChqPend
			li++
			@li,	0 PSAY OemToAnsi(STR0011)+Replicate(".",109)  //"Aplicacoes "
			@li,130 PSAY IIF(mv_par02 == 1,nTotAplic,If(SEH->EH_MOEDA > 1,nTotAplic,nTotAplic/&('SM2->M2_MOEDA'+cSuf)))  PicTure tm(IIF(mv_par02==1,nTotAplic,If(SEH->EH_MOEDA > 1,nTotAplic,nTotAplic/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
			IF nTotAplic>0
				For w := 1 To Len(aBancosA)
					li++
					@li,  4 PSAY aAplic[w][1]
					dbSelectArea("SA6")
					If ( xFilial("SA6") == Space(nTamFilial) )
						dbSeek( cFilSA6 + aAplic[w][1] )
					Else
						dbSeek(aAplic[w,3]+aAplic[w][1])
					EndIf
					@li,  9 PSAY AllTrim(A6_NREDUZ)+Replicate(".",90-Len(AllTrim(A6_NREDUZ)))
					@li,107 PSAY IIF(mv_par02==1,aAplic[w][2],If(SEH->EH_MOEDA > 1,aAplic[w][2],aAplic[w][2]/&('SM2->M2_MOEDA'+cSuf)))	PicTure tm(IIF(mv_par02==1,aAplic[w][2],If(SEH->EH_MOEDA > 1,aAplic[w][2],aAplic[w][2]/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
				Next w
			EndIF
			li++
			@li,	0 PSAY OemToAnsi(STR0012)+Replicate(".",111)  //  "Resgates "
			@li,153 PSAY IIF(mv_par02==1,nTotResg,If(SEH->EH_MOEDA > 1,nTotResg,nTotResg/&('SM2->M2_MOEDA'+cSuf)))	 PicTure tm(IIF(mv_par02==1,nTotResg,If(SEH->EH_MOEDA > 1,nTotResg,nTotResg/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
			IF nTotResg>0
				For w:=1 To Len(aBancosR)
					li++
					@li,  4 PSAY aResgate[w][1]
					dbSelectArea("SA6")
					If ( xFilial("SA6") == Space(nTamFilial) )
						dbSeek( cFilSA6 + aResgate[w][1] )
					Else
						dbSeek(aResgate[w,3]+aResgate[w][1])
					EndIf
					@li,  9 PSAY AllTrim(A6_NREDUZ)+Replicate(".",90-Len(AllTrim(A6_NREDUZ)))
					@li,107 PSAY IIF(mv_par02==1,aResgate[w][2],If(SEH->EH_MOEDA > 1,aResgate[w][2],aResgate[w][2]/&('SM2->M2_MOEDA'+cSuf)))  PicTure tm(IIF(mv_par02==1,aResgate[w][2],If(SEH->EH_MOEDA > 1,aResgate[w][2],aResgate[w][2]/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
				Next w
			EndIF
			li++
			@li,	0 PSAY OemToAnsi(STR0013)+Replicate(".",106)  //"Outras Saidas "
			@li,130 PSAY IIF(mv_par02==1,nPagHoje,If(SEH->EH_MOEDA > 1,nPagHoje,nPagHoje/&('SM2->M2_MOEDA'+cSuf)))  PicTure tm(IIF(mv_par02==1,nPagHoje,If(SEH->EH_MOEDA > 1,nPagHoje,nPagHoje/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
			li++
			If lLibCheq
				@li,	0 PSAY STR0028+Replicate(".",90) // "Cheques pendentes de liberacao"
				@li,130 PSAY IIF(mv_par02==1,nChqPend,If(SEH->EH_MOEDA > 1,nChqPend,nChqPend/&('SM2->M2_MOEDA'+cSuf)))  PicTure tm(IIF(mv_par02==1,nChqPend,If(SEH->EH_MOEDA > 1,nChqPend,nChqPend/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
				li++
			Endif	
			@li,	0 PSAY OemToAnsi(STR0014)+Replicate(".",104)  //"Outras Entradas "
			@li,153 PSAY IIF(mv_par02==1,nRecHoje,If(SEH->EH_MOEDA > 1,nRecHoje,nRecHoje/&('SM2->M2_MOEDA'+cSuf)))  PicTure tm(IIF(mv_par02==1,nRecHoje,If(SEH->EH_MOEDA > 1,nRecHoje,nRecHoje/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
			li+=2
			@li,	0 PSAY OemToAnsi(STR0015)+Replicate(".",90)  //"Totais ate a hora da emissao "
			@li,130 PSAY IIF(mv_par02==1,nTotSaidas,If(SEH->EH_MOEDA > 1,nTotSaidas,nTotSaidas/&('SM2->M2_MOEDA'+cSuf)))	PicTure tm(IIF(mv_par02==1,nTotSaidas,If(SEH->EH_MOEDA > 1,nTotSaidas,nTotSaidas/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
			@li,153 PSAY IIF(mv_par02==1,nTotEntradas,If(SEH->EH_MOEDA > 1,nTotEntradas,nTotEntradas/&('SM2->M2_MOEDA'+cSuf)))  PicTure tm(IIF(mv_par02==1,nTotEntradas,If(SEH->EH_MOEDA > 1,nTotEntradas,nTotEntradas/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
			li++
			@li,0 PSAY Replicate("-",220)
			li+=2
			nPagHoje := 0
			nRecHoje := 0
			nTotAplic:= 0 
			nTotResg := 0
		EndIF
	EndIF
	
	dbSelectArea("SA6")
	dbGoTo(nRegSa6)
	dbSelectArea("SE8")
	dbSetOrder( nIndSE8 )
	If !(dbSeek(If(MV_PAR03==1,xFilial(),"")+SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON+DtoS(dDataBase),.t.))
		dbSkip( -1 )
		dDtSE8  := SE8->E8_DTSALAT
		lSldSE8 := .F. 
		nRecSE8 := SE8->(RECNO())
		While (  !Bof() .And. If(MV_PAR03==1,xFilial()==SE8->E8_FILIAL,.T.) .And.;
					SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
					SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
					SE8->E8_DTSALAT == dDtSE8 )
				nRecSE8 := SE8->(RECNO())
				dbSkip(-1)	
				lSldSE8 := .T.
		EndDo
		If ( lSldSE8 )
			If SE8->(Bof())
				dbGoTo(nRecSE8)
			Else
				dbSkip()
			Endif
		EndIf
	EndIf
	nValor := 0
	While ( !Eof() .And. If(mv_par03==1,xFilial("SE8")==SE8->E8_FILIAL,.T.) .And.;
		SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
	  	SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
	   SE8->E8_DTSALAT <= dDataBase)
		If mv_par16 == 1			//Normal
			nValor += xMoeda(SE8->E8_SALATUA,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
		ElseIf mv_par16 == 2   //Conciliado
			nValor += xMoeda(SE8->E8_SALRECO,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
		ElseIf mv_par16 == 3   //Nao Conciliado
			nValor += xMoeda(SE8->E8_SALATUA-SE8->E8_SALRECO,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
		EndIf
		dbSkip()
	Enddo
	If mv_par15 == 1 // Se considera limite de credito
		nLimCred := xMoeda(SA6->A6_LIMCRED,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),mv_par02)
	Endif	

	//valida a impressao de banco sem movimentacao, de acordo com o resultado do ponto de entrada FA140MVB
	If !(lSldZera .And. nValor == 0) .AND. (Iif(lMovBco,nValor+nLimCred != 0,.T.))
		If lFirst
			@ li,0 PSAY OemToAnsi(STR0016)  //"Disponibilidade imediata"
			lFirst := .f.
		EndIf
		li++
		@li,	0 PSAY SA6->A6_NREDUZ + "  (" + SA6->A6_COD + ")" +;
			Space(6)+"  AG: " + SA6->A6_AGENCIA + "  C/C: " +;
			SA6->A6_NUMCON
		@li,176 PSAY nValor	Picture tm(nValor,22,nDecs)
		If mv_par15 == 1
			li++
			@li,0 PSAY OemToAnsi(STR0027)+Replicate(".",134)  //"Limite de Credito: "
			@li,176 PSAY nLimCred Picture tm(nLimCred,22,nDecs)
		Endif			
	Endif
	nDispon += (nValor+nLimCred)

	dbSelectArea("SA6")
	// Se emitido por empresa e o SA6 for Exclusivo, posiciono na proxima conta diferenciada
	// ja que a rotina ja aglutinou os saldos de contas identicas (Bco/Age/Cta) que existam 
	// nas diferentes filiais
	If mv_par03 == 2 .And. !Empty(xFilial("SA6"))
		// Vai para proximo bco+agencia+conta, caso a data do saldo seja maior que a data do saldo
		// atual e o bco+agencia+conta sejam os mesmos do registro atual do SE8.
		SA6->(MsSeek(IncLast(SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON),.T.))

		If nRegSa6 == SA6->(Recno())
           //--- Evita que entre em Loop infinito
		   Exit
		EndIf

	Else
		dbGoTo(nRegSa6)
		SA6->(dbSkip())
	Endif
	lFirst := .f.
End

IF (nRegSa6 != 0)
	li += 2
	@li, 0 PSAY OemToAnsi(STR0017) +Replicate(".",135)  //"Total Disponivel "
	@li,176 PSAY nDispon	PicTure tm(nDispon,22,nDecs)
	li += 2
EndIF

IF !lFirst
	li++
EndIF

lFirst := .T. 
If !lPrjCNI
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Titulos vencidos - a receber e a pagar						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par06 == 1	 // Considera titulos em atraso
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Contas a pagar vencida pela data de Vencimento			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		IF TcSrvType() != "AS/400" 
			cOrdSE2 := SqlOrder(SE2->(Indexkey()))
			cRecPagAnt := FormatIn( MVPAGANT, "/" )
			aStru := SE2->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE2 "
			cQuery += " FROM " + RetSqlName("SE2")
			If mv_par03 == 1
				cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
			Else
				If lGestao
					If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
						cQuery += " WHERE SUBSTR(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
					Else
						cQuery += " WHERE SUBSTRING(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
					EndIf
				Else
					cQuery += " WHERE E2_FILIAL between ' ' AND 'zz'"
				EndIf
			Endif
			cQuery += " AND E2_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E2_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
			cQuery += " AND E2_VENCREA <= '" + Dtos(dDataBase-1) +"'"
			If cPaisLoc=="BRA"
				cQuery += " AND E2_TIPO NOT IN " + cRecPagAnt
			EndIf
			If mv_par11 == 2
				cQuery += " AND E2_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E2_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E2_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database
			If mv_par14 == 2
				cQuery += " AND E2_EMIS1 <= '"+Dtos(dDataBase) +"'"
			Endif
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE2
		
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E2VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E2VENC", e[1], e[2],e[3],e[4]),Nil)})
			SetRegua(RecCount())
			While ! E2VENC->(EOF())
				IncRegua()
				SE2->(MsGoto(E2VENC->RECNOSE2))
				If (mv_par17 == 1 .And. !Empty(E2VENC->E2_BAIXA) .And. dDatabase >= E2VENC->E2_BAIXA).and.E2VENC->E2_TIPO $ MVABATIM .OR. (mv_par17 <> 1 .And. !Empty(E2VENC->E2_BAIXA)).and.E2VENC->E2_TIPO $ MVABATIM
					E2VENC->(dbSkip())
					Loop
				EndIf				
				If mv_par11 == 1
					nSaldo:=SaldoTit(E2VENC->E2_PREFIXO,E2VENC->E2_NUM,E2VENC->E2_PARCELA,E2VENC->E2_TIPO,E2VENC->E2_NATUREZA,"P",E2VENC->E2_FORNECE,mv_par02,E2VENC->E2_VENCREA,dDataBase,E2VENC->E2_LOJA,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E2VENC->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo:=xMoeda((E2VENC->E2_SALDO+E2VENC->E2_SDACRES-E2VENC->E2_SDDECRE),E2VENC->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0))
				EndIf
	            If cPaisLoc<>"BRA"
		            If E2VENC->E2_TIPO $ MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					Endif
	            Else
            
		 			If E2VENC->E2_TIPO $ MVABATIM .or. E2VENC->E2_TIPO $ MV_CPNEG
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					Endif
				EndIf
				E2VENC->(dbSkip())
			Enddo
			E2VENC->(dbCloseArea())
			dbSelectArea("SE2")
		Else
	#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a pagar vencida pela data de Vencimento			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dDataVenc := dDataBase-1
		
			dbSelectArea("SE2")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE2")
				EndIf
				dbSelectArea("SE2")
				SE2->(dbSetOrder(3))
				SE2->(dbSeek( cFilSE2 + DTOS(CTOD("01/01/60","ddmmyy")) ,.t.) )
			Else
				dbGoTop()
			EndIf
		
			While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
			
				IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilSE2
					Exit
				EndIf
			
				If SE2->E2_TIPO $ MVPAGANT .And. cPaisLoc=="BRA"
					SE2->(dbSkip())
					Loop
				EndIf
			
				If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
					dbSkip()
					Loop
				EndIf
			
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.T.)
					SE2->(dbSkip())
					Loop
				EndIf
			
				IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE2->(dbSkip())
					Loop
				EndIF
			
				If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMIS1 > dDataBase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf
			
		        If mv_par12 = 2
		           If SE2->E2_MOEDA != nMoeda   
		              SE2->(dbSkip())
		              Loop
		           EndIf
		        EndIf
		
				If mv_par11 == 1
					nSaldo:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				EndIf
			
				If SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nApagVenc -= nSaldo
				Else
					nApagVenc += nSaldo
				EndIf
				SE2->(dbSkip())
			EndDo
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber vencida pela data de Vencimento		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		IF TcSrvType() != "AS/400" 
			cRecPagAnt := FormatIn( MVRECANT + "/" + MVIRF, "/" )
			cOrdSE1 := SqlOrder(SE1->(Indexkey()))
			aStru := SE1->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE1 "
			cQuery += " FROM " + RetSqlName("SE1")
			If mv_par03 == 1
				cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
			Else
				If lGestao
					If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
						cQuery += " WHERE SUBSTR(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
					Else
						cQuery += " WHERE SUBSTRING(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
					EndIf
				Else
					cQuery += " WHERE E1_FILIAL between ' ' AND 'zz'"
				EndIf
			Endif
			cQuery += " AND E1_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E1_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
			cQuery += " AND (E1_VENCREA <= '" + Dtos(dDataBase-1) +"')"
			//cQuery += " OR (E1_MOVIMEN <> ' ' AND E1_MOVIMEN <= '" + Dtos(dDataBase-1) + "'))"
			If  cPaisLoc=="BRA"
				cQuery += " AND E1_TIPO NOT IN " + cRecPagAnt
			EndIf
			cQuery += " AND E1_SITUACA NOT IN ('2','7')"
			If mv_par11 == 2
				cQuery += " AND E1_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E1_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E1_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database
			If mv_par14 == 2
				cQuery += " AND E1_EMISSAO <= '"+Dtos(dDataBase) +"'"
			Endif

			If mv_par23 == 2
				cQuery += " AND NOT ( E1_CLIENTE='28285' AND E1_TIPO='PR') "
			Endif

			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE1
		
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E1VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E1VENC", e[1], e[2],e[3],e[4]),Nil)})
			SetRegua(RecCount())	
			While ! E1VENC->(EOF())
				IncRegua()
			   SE1->(MsGoto(E1VENC->RECNOSE1))
				If (mv_par17 == 1 .And. !Empty(E1VENC->E1_BAIXA) .And. dDatabase >= E1VENC->E1_BAIXA).and. E1VENC->E1_TIPO $ MVABATIM .OR. (mv_par17 <> 1 .And. !Empty(E1VENC->E1_BAIXA)).and. E1VENC->E1_TIPO $ MVABATIM
					E1VENC->(dbSkip())
					Loop
				EndIf 			   
				If mv_par11 == 1
					nSaldo := SaldoTit(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,E1VENC->E1_TIPO,E1VENC->E1_NATUREZA,"R",E1VENC->E1_CLIENTE,mv_par02,E1VENC->E1_VENCREA,dDataBase,E1VENC->E1_LOJA,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0), mv_par17)
				
					IF cPaisLoc == "BRA" .And. GetMv("MV_BR10925")== "1" .and. E1VENC->E1_TIPO $ "PIS|COF|CSL" .and. E1VENC->E1_BAIXA <= dDatabase // Quando o parametro MV_BR10925 estiver igual a 1 - Baixa
						nSaldo -= E1VENC->E1_VALOR
					Endif
				
					IF E1VENC->E1_TIPO $ MVABATIM .AND. E1VENC->E1_BAIXA <= dDatabase  //Quando se trata de impostos (abatimento) o saldotit não funciona corretamente por nao tratar tais movimentos de baixa.
						nSaldo -= E1VENC->E1_VALOR
					Endif

					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
					Endif
				
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E1VENC->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((E1VENC->E1_SALDO+E1VENC->E1_SDACRES-E1VENC->E1_SDDECRE),E1VENC->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0))

					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
					Endif
				EndIF

				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldo //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf

				If E1VENC->E1_SALDO > 0
				If cPaisLoc<>"BRA"
					IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				Else
			
					IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				EndIf
				Else    
					If cPaisLoc<>"BRA"
						IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					Else
						IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					EndIf			
	
				Endif          
				//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
		      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))				
				  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  If nSaldo <> 0  .And. E1VENC->E1_SALDO == 0
				    If li > 58
						cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
					 EndIf
					 If !lImpFut
						li++
						@li,0 PSAY STR0045 + Replicate("-",159)	//"Títulos Baixados com Previsão de Movimentação Bancária Futura"
						li++
						lImpFut := .T.
					 EndIf

					 @li, 0 PSAY E1VENC->E1_VENCREA
					 @li, 11 PSAY E1VENC->E1_PREFIXO
					 @li, 15 PSAY E1VENC->E1_NUM+(IIF(!EMPTY(E1VENC->E1_PARCELA),"-",""))+E1VENC->E1_PARCELA
					 @li, 30 PSAY E1VENC->E1_TIPO
					 @li, 34 PSAY E1VENC->E1_EMISSAO
					 @li, 45 PSAY Alltrim(E1VENC->E1_CLIENTE)
					 @li, 60 PSAY SubStr(E1VENC->E1_NOMCLI,1,23)
					 @li, 82 PSAY If(E1VENC->E1_SALDO == 0,STR0046,SubStr(E1VENC->E1_HIST,1,25))		//"Tit.Baixado p/Rec. Futuro"
					 @ li,153 PSAY nSaldo Picture tm(nSaldo,22,nDecs)
				  	 If E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
					  	nDispon  -= nSaldo
					   nTotFutR -= nSaldo
					 Else	
					  	nDispon  += nSaldo
						nTotFutR += nSaldo
					 EndIf
					 @ li,176 PSAY nDispon   Picture tm(nDispon,22,nDecs)
					 li ++
				  EndIf
				Endif  
				E1VENC->(dbSkip())
			Enddo
			@li,0 PSAY Replicate("-",220)
			E1VENC->(dbCloseArea())
			dbSelectArea("SE1")
		Else	
	#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a receber vencida pela data de Vencimento			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SE1")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE1")
				EndIf
				dbSelectArea("SE1")
				SE1->(dbSetOrder(7))
				SE1->(dbSeek( cFilSE1 + DTOS(CTOD("01/01/60","ddmmyy")),.T.) )
			Else
				dbGoTop()
			EndIf
		
			While ! SE1->(EOF()) .And. (SE1->E1_VENCREA <= dDataBase-1) .Or. (!Empty(SE1->E1_MOVIMEN) .And. SE1->E1_MOVIMEN <= dDataBase-1)
			
				IF mv_par03 == 1 .and. cFilSE1 != SE1->E1_FILIAL
					Exit
				EndIf
			
				If SE1->E1_TIPO $ MVRECANT .And. cPaisLoc=="BRA"
					SE1->(dbSkip())
					Loop
				EndIf
			
				IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE1->(dbSkip())
					Loop
				EndIF
			
				If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
					dbSkip( )
					Loop
				EndIf
			
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf

				If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
					dbSkip()
					Loop
				EndIf
				
		
		        If mv_par12 = 2
		           If SE1->E1_MOEDA != nMoeda   
		              SE1->(dbSkip())
		              Loop
		           EndIf
		        EndIf
			
				If mv_par11 == 1
					nSaldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				EndIf

				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf
			
				If SE1->E1_SALDO > 0
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				Else    
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nAcumRc -= nSaldo
					Else
						nAcumRc += nSaldo
					EndIf
				EndIf
			
				//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
		      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))			
				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				 //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
				 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				 If nSaldo <> 0  .And. SE1->E1_SALDO == 0
					If li > 58
						cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
					EndIf
					If !lImpFut
						li++
						@li,0 PSAY STR0045 + Replicate("-",159)	//"Títulos Baixados com Previsão de Movimentação Bancária Futura"
						li++
						lImpFut := .T.
					EndIf

					@li, 0 PSAY SE1->E1_VENCREA
					@li, 11 PSAY SE1->E1_PREFIXO
					@li, 15 PSAY SE1->E1_NUM+(IIF(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
					@li, 30 PSAY SE1->E1_TIPO
					@li, 34 PSAY SE1->E1_EMISSAO
					@li, 45 PSAY Alltrim(SE1->E1_CLIENTE)
					@li, 60 PSAY SubStr(SE1->E1_NOMCLI,1,23)
					@li, 82 PSAY If(SE1->E1_SALDO == 0,STR0046,SubStr(SE1->E1_HIST,1,25))		//"Tit.Baixado p/Rec. Futuro"
					@ li,153 PSAY nSaldo Picture tm(nSaldo,22,nDecs)
				  	If SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nDispon  -= nSaldo
					   nTotFutR -= nSaldo
					Else	
						nDispon  += nSaldo
						nTotFutR += nSaldo
					EndIf
					@ li,176 PSAY nDispon   Picture tm(nDispon,22,nDecs)
					li ++
				 EndIf	
				Endif 
				SE1->(dbSkip())
			EndDo
			@li,0 PSAY Replicate("-",220)
		Endif
		If nArecVenc # 0 .or. nApagVenc # 0
			nDispon += nArecVenc
			nDispon -= nApagVenc
			li++
			@ li,000 PSAY OemToAnsi(STR0018)  //"Total de Titulos Vencidos"
			@ li,130 PSAY nApagVenc Picture tm(nApagVenc,22,nDecs)
			@ li,153 PSAY nArecVenc Picture tm(nArecVenc,22,nDecs)
			@ li,176 PSAY nDispon   Picture tm(nDispon,22,nDecs)
			li ++
		Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma as Comissoes. Os criterios de selecao dos registros foram³
	//³determinados no instante da criacao do indice condicional.	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par07 == 1
		DbSelectArea("SE3")
		dbGoTop()
		While !Eof() .and. SE3->E3_DATA <= dDataBase
			nComissoes += xMoeda(SE3->E3_COMIS,1,mv_par02)
			dbSkip()
		End
		If nComissoes # 0
			li ++
			nDispon -= nComissoes
			@ li,000 PSAY OemToAnsi(STR0019)  //"Total de Comissoes A Pagar"
			@ li,130 PSAY nComissoes Picture tm(nComissoes,22,nDecs)
			@ li,176 PSAY nDispon 	Picture tm(nDispon,22,nDecs)
			li++
		Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa titulos iniciais												  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDias := (dDataAte-dDataBase)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controle da Regua 														  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetRegua(nDias)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica Pedidos de Compra e de Venda								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par04 == 1
		fc020Venda( mv_par08, /*cAliasPv*/, /*aTotais*/, /*lRegua*/, mv_par02, /*aPeriodo*/, /*cFilIni*/, /*cFilFin*/ )
	Endif

	If mv_par05 == 1
		fc020Compra("TMPC7",/*aTotais*/,/*lRegua*/,mv_par02,aPeriodo,/*cFilIni*/,/*cFilFin*/, /*cPedidos*/)
	Endif
	lDataInf := .F.
	lAchouUm := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a Receber pela data de Vencimento					  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For j := 1 To nDias
	
		dDataVenc := dDataBase+j-1
	
		lAchou := .F.
		dbSelectArea("SE1")
	
		If mv_par03 == 1
			dbSetOrder(7)
			dbSeek( cFilSE1 + DTOS(dDataVenc) )
		Else
			dbSetOrder( nIndexSE1 )
			dbSeek(DTOS(dDataVenc))
		Endif
	
		IncRegua()
	
		While !Eof() .And. SE1->E1_VENCREA == dDataVenc
		
			IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilSE1
				Exit
			EndIF

			If mv_par03 == 2
				If lGestao .and. Substring(E1_FILIAL,1,nTamEmp)!=Substring(cFilSE1,1,nTamEmp)
					SE1->(dbSkip())
					Loop
				EndIf
			EndIf			
		
			If SE1->E1_TIPO $ MVRECANT
				dbSkip()
				Loop
			Endif
		
			IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
				SE1->(dbSkip())
				Loop
			EndIF
		
			If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
				dbSkip( )
				Loop
			EndIf
		
			If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
				dbSkip()
				Loop
			EndIf

			If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
				dbSkip()
				Loop
			EndIf
		
			IF ( SE1->E1_SALDO = 0 .and. IIF( mv_par11 == 1, SE1->E1_BAIXA <= dDataBase, .T. )  ) .or. SE1->E1_SITUACA $ "27"
				dbSkip()
				Loop
			EndIF
	
			IF mv_par13 == 2 .And. SE1->E1_TIPO $ MVABATIM
				dbSkip()
				Loop
			End
	        If mv_par12 = 2
	           If SE1->E1_MOEDA != nMoeda   
	              SE1->(dbSkip())
	              Loop
	           EndIf
	        EndIf

			If mv_par11 == 1
				nSaldup := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
			Else
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				nSaldup  := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
			End

			// Se titulo do Template GEM
			If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
				If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
					SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
					nSaldup += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
				EndIf
			EndIf
		
			dbSelectArea("SE1")
		
			If mv_par03 == 1
				dbSetOrder(7)
			Endif
		
			IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
				nDispon-=nSalDup
			Else
				nDispon+=nSalDup
			EndIf
		
			IF li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
			EndIf
		
			li++
			IF !lAchou
		        
				dDataTrab := SE1->E1_VENCREA
		
				If SE1->E1_SITUACA <> "0FG"		// Situacoes que nao considera dias de retencao
			                                                     
					dDataVcOri := SE1->E1_VENCTO
			                                
					//Verifico se o proximo dia util apos o vencimento eh igual ao vencto real do titulo
					//Se for igual e o titulo estiver em cobranca, aplico os dias de retencao do banco
					//Se for diferente e o titulo estiver em cobranca, quer dizer que ja foram aplicados os dias de retencao
					//logo nao aplico novamente.
					If DtoS( DataValida( dDataVcOri ) ) == DtoS( dDataTrab )

						// Posiciona no banco para obter dias de retencao
						SA6->( dbSetOrder( 1 ) )
						SA6->( MsSeek( xFilial("SA6") + SE1->( E1_PORTADO + E1_AGEDEP + E1_CONTA ) ) )
					
						// Dias de retencao do banco em que o titulo esta
						nDiasRet := SA6->A6_RETENCA

						// Calcula proxima data valida (nao feriado) adicionados os dias de retencao
						For nX := 1 To nDiasRet                         
							dDataTrab := DataValida( dDataTrab + 1, .T. )
						Next

					EndIf
		                         
				EndIf
		
				@li, 0 PSAY dDataTrab
			EndIf
		
			@li, 11 PSAY SE1->E1_PREFIXO
			@li, 15 PSAY SE1->E1_NUM+(IIF(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
			@li, 30 PSAY SE1->E1_TIPO
			@li, 34 PSAY SE1->E1_EMISSAO
			@li, 45 PSAY Alltrim(SE1->E1_CLIENTE)
			@li, 60 PSAY SubStr(SE1->E1_NOMCLI,1,23)
			@li, 82 PSAY SubStr(SE1->E1_HIST,1,25)
			nAbatim := 0 
			If mv_par13 == 2
				//Quando considerar Titulos com emissao futura, eh necessario
				//colocar-se a database para o futuro de forma que a Somaabat()
				//considere os titulos de abatimento
				If mv_par14 == 1
					dOldData := dDataBase
					dDataBase := CTOD("31/12/40")
				Endif

				nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par02,,SE1->E1_CLIENTE,SE1->E1_LOJA)

				If mv_par14 == 1
					dDataBase := dOldData
				Endif

			Endif	
			nSalDup -= nAbatim
			nDispon -= nAbatim
			// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
			lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
			@li,107 PSAY (xMoeda(SE1->E1_VALOR+SE1->E1_ACRESC-SE1->E1_DECRESC-nAbatim,SE1->E1_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)))- (FaDescFin("SE1",,SE1->E1_VALOR,SE1->E1_MOEDA)) Picture PesqPict("SE1","E1_VALOR",22,mv_par02)           //leandro
			@li,153 PSAY nSalDup	Picture tm(nSalDup,22,nDecs)
			@li,176 PSAY nDispon	Picture tm(nDispon,22,nDecs)
			IF mv_par02 != 1 .and. !lAchou
				@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
				dDataImp:=dDataVenc
			EndIf
			lAchou:=.t.
			dbSelectArea("SE1")
			IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
				nTotTitR -= nSalDup
			Else
				nTotTitR += nSalDup
			End
			dbSkip()
		EndDO
	If cIpProj =="S"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe aplica‡„o a ser resgatada no dia				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEG")
		If mv_par03 == 1
			dbSetOrder(2)
			dbSeek( cFilSEG + Dtos(dDataVenc) )
		Else
			dbSetOrder(nIndexSEG)
			dbSeek(Dtos(dDataVenc))
		Endif
	
		lAchou :=.f.
		While !Eof() .And. EG_DATARES == dDataVenc
		
			IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
				Exit
			End
		
			If SEG->EG_TIPO == "EMP"
				dbSkip( )
				Loop
			End
			nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
			nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
			nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
			nValGanho := nValJuros-EG_VALOR
			nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
			IF mv_par02 == 1
				nDispon += nValJuros
			Else
				dbSelectArea("SM2")
				dbSeek( dDataVenc )
				nDispon += nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIF
			dbSelectArea("SEG")
			li++
				IF !lAchou
					@li, 0 PSAY EG_DATARES
				EndIF

				@li,011 PSAY OemToAnsi(STR0021)+ EG_TIPO + " - " + EG_BANCO  //"Projecao de Resgate de Aplicacao "
				@li,107 PSAY IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)) Picture tm(IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
				@li,153 PSAY IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  Picture tm(IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
				@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)

				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
				EndIF
				lAchou:=.T.
			dbSelectArea("SEG")
			nTotTitR	+= IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
			dbSkip()
		EndDO
		dbSelectArea("SEH")
		If mv_par03 == 1
			dbSetOrder(2)
			dbSeek(xFilial("SEH")+"A")
		Else
			dbSetOrder(nIndexSEH)
			dbSeek("A")
		Endif

		lAchou := .f.
		While ( !Eof() .And.If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
					SEH->EH_STATUS == "A" )
			If ( SEH->EH_APLEMP != "EMP" )
				If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
					nValJuros := SEH->EH_SALDO
					If !SEH->EH_TIPO $ cAplCotas
						aValAplic := Fa171Calc(	dDataVenc,,,,,,,, mv_par03 = 1)
						nValJuros += aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
					Else
						aValAplic := {0,0,0,0,0,0}
						nAscan := Ascan(aAplicSeh, {|e|	e[1] == SEH->EH_CONTRAT .And.;
														 		   e[2] == SEH->EH_BCOCONT .And.;
																   e[3] == SEH->EH_AGECONT})
						If nAscan > 0																	   
							aValAplic :=	Fa171Calc(dDataVenc,SEH->EH_SLDCOTA,,,,SE9->E9_VLRCOTA,aAplicSeh[nAscan][6],(SEH->EH_SLDCOTA * aAplicSeh[nAscan][6]))
						Endif	
						nValJuros := xMoeda(aValAplic[1]-(aValAplic[2]+aValAplic[3]+aValAplic[4]),1,mv_par02)
					Endif
				Else
					nValJuros := 0
				EndIf
				If ( nValJuros != 0 )
					IF MV_PAR02 == 1
						nDispon += (nValJuros)
					Else
						dbSelectArea("SM2")
						dbSetOrder(1)
						dbSeek( dDataVenc )
						nDispon += (nValJuros)/&('SM2->M2_MOEDA'+cSuf)
					EndIf
					li++
					IF !lAchou
						@li, 0 PSAY SEH->EH_DATARES
					EndIF
					@li,011 PSAY OemToAnsi(STR0021)+SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Resgate de Aplicacao "
					@li,107 PSAY If(MV_PAR02==1,SEH->EH_SALDO,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))) PICTURE TM(If(MV_PAR02==1,SEH->EH_SALDO,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
					@li,153 PSAY If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))	  PICTURE TM(If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
					@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
					IF ( MV_PAR02 != 1 .And. !lAchou )
						dbSelectArea("SM2")
						dbSetOrder(1)
						dbSeek(dDataVenc)
						@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
					EndIf
				EndIf
				lAchou:=.T.
				nTotTitR	+= If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))

				If dDataVenc < SEH->EH_DATA
					dDataVenc := SEH->EH_DATA
				EndIf
			EndIf
			dbSelectArea("SEH")
			dbSkip()
		EndDo
	Endif
		dbSelectArea("SE2")
		If mv_par03 == 1
			If lFirst
				RetIndex("SE2")
			End
			SE2->(dbSetOrder(3))
			SE2->(dbSeek( cFilSE2 + DTOS(dDataVenc) ,.t.) )
		Else
			dbSetOrder( nIndexSE2 )
			SE2->(dbSeek(DTOS(dDataVenc)),.t.)
		End
	
		lAchou := .f.
		While !Eof() .And. E2_VENCREA == dDataVenc
		
			IF mv_par03 == 1 .and. E2_FILIAL != cFilSE2
				Exit
			EndIF
		
			If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.t.)
				SE2->(dbSkip())
				Loop
			End
		
	        If mv_par12 = 2
	           If SE2->E2_MOEDA != nMoeda   
	              SE2->(dbSkip())
	              Loop
	           EndIf
	        EndIf
		
			If mv_par11 == 1
				nSaldup:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
			Else
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				nSaldup:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			End
		
			IF mv_par13 == 2 .And. SE2->E2_TIPO $ MVABATIM
				dbSkip()
				Loop
			End
			If E2_TIPO $ MVPAGANT
				dbSkip( )
				Loop
			Endif
		
			IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
				SE2->(dbSkip())
				Loop
			EndIF
		
			If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
				dbSkip()
				Loop
			End
		
			If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMIS1 > dDataBase .and. mv_par14 == 2)
				dbSkip()
				Loop
			End
		
			dbSelectArea("SE2")
			If mv_par03 == 1
				dbSetOrder(3)
			Endif
		
			IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
				nDispon+=nSalDup
			Else
				nDispon-=nSalDup
			Endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe cheque sobre titulo e busca no  ³
			//³SEF para verificar se cheque esta liberado para    ³
			//³imprimir ou nao o titulo.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SE2->E2_IMPCHEQ == "S" .And. lLibCheq
				aAreaSE2 := GetArea()
				dbSelectArea("SEF")
				SEF->(dbSetOrder(3))      
				SEF->(MsSeek(xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))
				While SEF->(!Eof()) .And. lChqLiber .And.; 
						SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) ==;
						xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
					If SEF->EF_ORIGEM = "FINA390TIT" .And. SEF->EF_LIBER == "S"
						lChqLiber := .F.
					EndIf
					SEF->(dbSkip())
				EndDo
				RestArea(aAreaSE2)
				If !lChqLiber
					SE2->(dbSkip())
					Loop
				EndIf
			EndIf
  		
			IF li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
			Endif
		
			li++
			IF !lAchou
				@li, 0 PSAY SE2->E2_VENCREA
			EndIF
			@li, 11 PSAY SE2->E2_PREFIXO
			@li, 15 PSAY SE2->E2_NUM+(IIF(!EMPTY(SE2->E2_PARCELA),"-",""))+SE2->E2_PARCELA
			@li, 30 PSAY SE2->E2_TIPO
			@li, 34 PSAY SE2->E2_EMISSAO
			@li, 45 PSAY Alltrim(SE2->E2_FORNECEDOR)
			@li, 60 PSAY SubStr(SE2->E2_NOMFOR,1,23)
			@li, 82 PSAY SubStr(SE2->E2_HIST,1,25)
			nAbatim := 0
			If mv_par13 == 2

				//Quando considerar Titulos com emissao futura, eh necessario
				//colocar-se a database para o futuro de forma que a Somaabat()
				//considere os titulos de abatimento
				If mv_par14 == 1
					dOldData := dDataBase
					dDataBase := CTOD("31/12/40")
				Endif

				nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par02,,SE2->E2_FORNECE,SE2->E2_LOJA)

				If mv_par14 == 1
					dDataBase := dOldData
				Endif

			Endif	
			nSaldup -= nAbatim
			nDispon -= nAbatim      
			If cPaisLoc <> "BRA" .And. (E2_TIPO $ MV_CPNEG	 .Or. ( SE2->E2_TIPO $ MVPAGANT .And. (!Empty(SE2->E2_ORDPAGO) .Or. cPaisLoc =="ARG")))
				nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim) * -1
			Else
				nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim)
			EndIf
			// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
			lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
		
			@li,107 PSAY xMoeda(nVlrImp,SE2->E2_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))  Picture PesqPict("SE2","E2_VALOR",22,mv_par02)
			IF cPaisLoc <> "BRA" .And. E2_TIPO $ MVPAGANT+"/"+MV_CPNEG	   
				@li,130 PSAY nSalDup * -1 		Picture tm(nSalDup*-1,22,nDecs)
			Else
				@li,130 PSAY nSalDup 			Picture tm(nSalDup,22,nDecs)
			Endif
			@li,176 PSAY nDispon					Picture tm(nDispon,22,nDecs)
			IF mv_par02!=1 .and. !lAchou
				dbSelectArea("SM2")
				dbSeek(dDataVenc)
				@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
			EndIF
			lAchou:=.T.
			dbSelectArea("SE2")
			IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
				nTotTitP -= nSalDup
			Else
				nTotTitP += nSalDup
			End
			dbSkip()
		End
	If cIpProj =="S"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe emprestimo a pagar no dia.					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "SEG" )
		If mv_par03 == 1
			dbSetOrder(2)
			dbSeek( cFilSEG + Dtos(dDataVenc) )
		Else
			dbSetOrder( nIndexSEG ) 
			dbSeek(Dtos(dDataVenc))
		Endif
	
		lAchou := .f.
		While !Eof() .And. EG_DATARES == dDataVenc
		
			IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
				Exit
			EndIf
		
			If SEG->EG_TIPO != "EMP"
				dbSkip( )
				Loop
			EndIf
		
			nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
			nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
			nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
			nValGanho := nValJuros-EG_VALOR
			nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
			IF mv_par02 == 1
				nDispon -= nValJuros
			Else
				dbSelectArea("SM2")
				dbSeek( dDataVenc )
				nDispon -= nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIF
			dbSelectArea("SEG")
			li++
			IF !lAchou
				@li, 0 PSAY EG_DATARES
			EndIF
			@li,011 PSAY OemToAnsi(STR0022)   + EG_TIPO + " - " + EG_BANCO  //"Projecao de Pagamento de Emprestimo "
			@li,107 PSAY IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)) Picture tm(IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
			@li,130 PSAY IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  Picture tm(IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
			@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
		
			IF mv_par02!=1 .and. !lAchou
				dbSelectArea("SM2")
				dbSeek(dDataVenc)
				@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
			EndIF
		
			lAchou:=.T.
			dbSelectArea("SEG")
			nTotTitP	+= IIF(mv_par02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
			dbSkip()
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe emprestimo a pagar no dia.					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEH")
		If ( MV_PAR03 == 1 )
			dbSetOrder(2)
			dbSeek(xFilial("SEH")+"A")
		Else
			dbSetOrder( nIndexSEH ) 
			dbSeek("A")
		Endif

		lAchou := .f.
		While ( !Eof() .And. If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
					SEH->EH_STATUS=="A" )
			If ( SEH->EH_APLEMP == "EMP" )
				If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
	            If(mv_par02 == 1)
						nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)
	            Else
	            	nValJuros := SEH->EH_SALDO
	            EndIF
					aValAplic := Fa171Calc(dDataVenc,,,,,,,, mv_par03 = 1)
					If Len(aValAplic) > 0	
						nValJuros += aValAplic[2,2]
					Endif	
				Else
					nValJuros := 0
				EndIf
				If ( nValJuros != 0 )
					If ( MV_PAR02 == 1 )
						nDispon -= (nValJuros)
					Else
						dbSelectArea("SM2")
						dbSetOrder(1)
						dbSeek( dDataVenc )
						nDispon -= (nValJuros)
					EndIf
					li++
					IF !lAchou
						@li, 0 PSAY SEH->EH_DATARES
					EndIf
	            If(SEH->EH_MOEDA > 1)
	            	nVlMoeda := &('SM2->M2_MOEDA' + CVALTOCHAR(SEH->EH_MOEDA))
	            Else
	            	nVlMoeda := 1
	            EndIf 
					@li,011 PSAY OemToAnsi(STR0022)+SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Pagamento de Emprestimo "
					@li,107 PSAY If(MV_PAR02==1,SEH->EH_SALDO*nVlMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))) PICTURE TM(If(MV_PAR02==1,SEH->EH_SALDO*nVlMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
					@li,130 PSAY If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))) PICTURE TM(If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
					@li,176 PSAY nDispon		PICTURE TM(nDispon,22,nDecs)
					If ( MV_PAR02!=1 .And. !lAchou )
						dbSelectArea("SM2")
						dbSetOrder(1)
						dbSeek(dDataVenc)
						@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) PICTURE TM(&('SM2->M2_MOEDA'+cSuf),10)
					EndIf
				
				EndIf
				lAchou:=.T.
				nTotTitP	+= If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))

				If dDataVenc < SEH->EH_DATA
					dDataVenc := SEH->EH_DATA
				EndIf
			EndIf
			dbSelectArea("SEH")
			dbSkip()
		EndDo
	Endif
		nEL:=0
		IF Len(aVendas)>0
			nEl:=Ascan(adVendas,dDataVenc)
			If nEl > 0 .And. !lAchouUm
				lAchouUm := .T.
			Endif	
			// Nao encontrou um pedido de venda na data atual e eh a primeira busca
			If !lAchouUm .And. !lDataInf 
				// Procura em uma data menor, apenas uma vez
				nEl:=Ascan(adVendas,{|e| e <= dDataVenc} )
				lDataInf := .T.
			Endif
		EndIF
		lAchou := .f.
		IF nEl != 0
			li++
			IF !lAchou
				@li, 0 PSAY dDataVenc
			EndIF
			@li,11 PSAY OemToAnsi(STR0023)  //"Pedidos de Vendas"
			nValor:=aVendas[nEl][2]
			nEl++		
			Do While nEl <= Len(aVendas) .And. aVendas[nEl,1] == dDataVenc
				nValor += aVendas[nEl,2]
				nEl++
			EndDo
			@li,153 PSAY nValor	  Picture tm(nValor,22,nDecs)
			nDispon += nValor
			@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
			IF mv_par02 != 1 .and. !lAchou
				dbSelectArea("SM2")
				Seek dDataVenc
				@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
			EndIF
			lAchou := .T.
			nTotTitR += nValor
		EndIF
	
		nEl:=0
	
		IF Len(aCompras)>0
			If !lFirstTime
				For nX := 1 To Len(aCompras)
					// Se a data do pedido ja venceu, insere na primeira data do fluxo
					If aCompras[nX][1] < dDataVenc
						aCompras[nX][1] := dDataVenc
						adCompras[nX] := dDataVenc
					Endif
				Next
				lFirstTime := .T.	
			EndIf									
			nEl := Ascan(adCompras,dDataVenc)
		EndIF
	
		lAchou := .f.
		IF nEl != 0
			li ++
			IF !lAchou
				@li, 0 PSAY dDataVenc
			EndIF
			nValor:=0
			For i:=1 to Len(aCompras)
				If aCompras[i][1]==dDataVenc
					nValor+= aCompras[I][2]
				EndIf
			Next i		
			@li,11 PSAY OemToAnsi(STR0024)  //"Pedidos de Compras"		
			@li,130 PSAY nValor	  Picture tm(nValor,22,nDecs)
			nDispon -= nValor
			@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
			IF mv_par02 != 1 .and. ! lAchou
				dbSelectArea("SM2")
				Seek dDataVenc
				@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
			EndIF
			nTotTitP += nValor
			lAchou := .T.
		EndIF

		//--------------------------------------------------------------
		// Solicitacoes de Fundo
		//-------------------------------------------------------------- 
 	
		If lSolFund

			DbSelectArea("SA2")

			DbSelectArea("FJA")
			If MV_PAR03 == 1 //Imprime por - Filial
				FJA->(DbSetOrder(5)) //FJA_FILIAL+FJA_DATAPR
				FJA->(DbSeek( cFilFJA + DToS(dDataVenc)) )
			Else //Imprime por - Empresa
				DbSetOrder(nIndexFJA)
				DbSeek(DToS(dDataVenc))
			Endif

			lAchou	:=.F. 

			While FJA->(!Eof()) .And. FJA->FJA_DATAPR == dDataVenc

				If MV_PAR03 == 1 .And. FJA->FJA_FILIAL != cFilFJA
					Exit
				EndIf

				// Solicitacoes de fundo Pendentes ou Aprovadas sem OP associada
				If ( FJA->FJA_ESTADO <> "1" .AND. FJA->FJA_ESTADO <> "2" )
					DbSkip()
					Loop
				EndIf

				//Converte para a moeda selecionada no relatorio
				nDispon -= XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)

				li++
				If !lAchou
					@li, 0 PSAY dDataVenc
				EndIF

				@li,015 PSAY FJA->FJA_SOLFUN
				@li,034 PSAY FJA->FJA_DATA
				@li,045 PSAY FJA->FJA_FORNEC
				@li,054 PSAY SubStr(GetAdvFVal("SA2","A2_NOME",xFilial("SA2")+FJA->(FJA_FORNEC+FJA_LOJA),1,"",.T.),1,25)
				@li,082 PSAY SubStr(FJA->FJA_OBSERV,1,25)
				@li,107 PSAY FJA->FJA_VALOR Picture tm(If(MV_PAR02==1,FJA->FJA_VALOR,FJA->FJA_VALOR),22,nDecs)

				@li,176 PSAY nDispon Picture tm(nDispon ,22,nDecs)

				lAchou := .T.

				// Adiciona o valor no total de titulos a pagar
				nTotTitP += XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)

			FJA->(DbSkip())
			EndDo
		EndIf
       
		If nTotTitR !=0 .or. nTotTitP != 0
			Li+=2
			IF li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
			End
			@Li,000 PSAY OemToAnsi(STR0025) +DTOC(dDataVenc)  //"Total Do Dia ---> "
			@Li,130 PSAY nTotTitP 					  Picture Tm(nTotTitP,22,nDecs)
			@Li,153 PSAY ntotTitR 					  Picture Tm(nTotTitR,22,nDecs)
			@li,176 PSAY nDispon				      Picture tm(nDispon ,22,nDecs)
			Li++
		Endif
	
		nTotGTitR += nTotTitR
		nTotGTitP += nTotTitP
		nTotTitP := 0
		nTotTitR := 0
	   
	Next j

	IF li != 80
		Li++
		@Li,000 PSAY OemToAnsi(STR0026)  //"Total Geral  --->"
		@Li,130 PSAY nTotGTitP+nApagVenc			Picture Tm(nTotGTitP,22,nDecs)
		@Li,153 PSAY ntotGTitR+nTotFutR+nArecVenc	Picture Tm(nTotGTitR,22,nDecs)
		@li,176 PSAY nDispon						Picture tm(nDispon ,22,nDecs)
		Li++
		roda(cbcont,cbtxt,"G")
	EndIF

Else
	If (Empty(MV_PAR20))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Titulos vencidos - a receber e a pagar						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par06 == 1	 // Considera titulos em atraso
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Contas a pagar vencida pela data de Vencimento			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		IF TcSrvType() != "AS/400" 
			cOrdSE2 := SqlOrder(SE2->(Indexkey()))
			cRecPagAnt := FormatIn( MVPAGANT, "/" )
			aStru := SE2->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE2 "
			cQuery += " FROM " + RetSqlName("SE2")
			If mv_par03 == 1
				cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
			Else
				If lGestao
					If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
						cQuery += " WHERE SUBSTR(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
					Else
						cQuery += " WHERE SUBSTRING(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
					EndIf
				Else
					cQuery += " WHERE E2_FILIAL between ' ' AND 'zz'"
				EndIf
			Endif
			cQuery += " AND E2_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E2_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
			cQuery += " AND E2_VENCREA <= '" + Dtos(dDataBase-1) +"'"
			If cPaisLoc=="BRA"
				cQuery += " AND E2_TIPO NOT IN " + cRecPagAnt
			EndIf
			If mv_par11 == 2
				cQuery += " AND E2_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E2_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E2_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database
			If mv_par14 == 2
				cQuery += " AND E2_EMISSAO <= '"+Dtos(dDataBase) +"'"
			Endif
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE2
		
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E2VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E2VENC", e[1], e[2],e[3],e[4]),Nil)})
			SetRegua(RecCount())
			While ! E2VENC->(EOF())
				IncRegua()
				SE2->(MsGoto(E2VENC->RECNOSE2))
				If mv_par11 == 1
					nSaldo:=SaldoTit(E2VENC->E2_PREFIXO,E2VENC->E2_NUM,E2VENC->E2_PARCELA,E2VENC->E2_TIPO,E2VENC->E2_NATUREZA,"P",E2VENC->E2_FORNECE,mv_par02,E2VENC->E2_VENCREA,dDataBase,E2VENC->E2_LOJA,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E2VENC->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo:=xMoeda((E2VENC->E2_SALDO+E2VENC->E2_SDACRES-E2VENC->E2_SDDECRE),E2VENC->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0))
				EndIf
	            If cPaisLoc<>"BRA"
		            If E2VENC->E2_TIPO $ MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					Endif
	            Else
            
		 			If E2VENC->E2_TIPO $ MVABATIM .or. E2VENC->E2_TIPO $ MV_CPNEG
						nApagVenc -= nSaldo
					Else
						nApagVenc += nSaldo
					Endif
				EndIf
				E2VENC->(dbSkip())
			Enddo
			E2VENC->(dbCloseArea())
			dbSelectArea("SE2")
		Else
	#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a pagar vencida pela data de Vencimento			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dDataVenc := dDataBase-1
		
			dbSelectArea("SE2")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE2")
				EndIf
				dbSelectArea("SE2")
				SE2->(dbSetOrder(3))
				SE2->(dbSeek( cFilSE2 + DTOS(CTOD("01/01/60","ddmmyy")) ,.t.) )
			Else
				dbGoTop()
			EndIf
		
			While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
			
				IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilSE2
					Exit
				EndIf
			
				If SE2->E2_TIPO $ MVPAGANT .And. cPaisLoc=="BRA"
					SE2->(dbSkip())
					Loop
				EndIf
			
				If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
					dbSkip()
					Loop
				EndIf
			
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.T.)
					SE2->(dbSkip())
					Loop
				EndIf
			
				IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE2->(dbSkip())
					Loop
				EndIF
			
				If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMISSAO > dDataBase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf
			
		        If mv_par12 = 2
		           If SE2->E2_MOEDA != nMoeda   
		              SE2->(dbSkip())
		              Loop
		           EndIf
		        EndIf
		
				If mv_par11 == 1
					nSaldo:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				EndIf
			
				If SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nApagVenc -= nSaldo
				Else
					nApagVenc += nSaldo
				EndIf
				SE2->(dbSkip())
			EndDo
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber vencida pela data de Vencimento		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		IF TcSrvType() != "AS/400" 
			cRecPagAnt := FormatIn( MVRECANT + "/" + MVIRF, "/" )
			cOrdSE1 := SqlOrder(SE1->(Indexkey()))
			aStru := SE1->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE1 "
			cQuery += " FROM " + RetSqlName("SE1")
			If mv_par03 == 1
				cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
			Else
				If lGestao
					If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
						cQuery += " WHERE SUBSTR(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
					Else
						cQuery += " WHERE SUBSTRING(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
					EndIf
				Else
					cQuery += " WHERE E1_FILIAL between ' ' AND 'zz'"
				EndIf
			Endif
			cQuery += " AND E1_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E1_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
			cQuery += " AND (E1_VENCREA <= '" + Dtos(dDataBase-1) +"')"
			//cQuery += " OR (E1_MOVIMEN <> ' ' AND E1_MOVIMEN <= '" + Dtos(dDataBase-1) + "'))"
			If  cPaisLoc=="BRA"
				cQuery += " AND E1_TIPO NOT IN " + cRecPagAnt
			EndIf
			cQuery += " AND E1_SITUACA NOT IN ('2','7')"
			If mv_par11 == 2
				cQuery += " AND E1_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E1_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E1_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database

			If mv_par23 == 2
				cQuery += " AND NOT ( E1_CLIENTE='28285' AND E1_TIPO='PR') "
			Endif

			If mv_par14 == 2
				cQuery += " AND E1_EMISSAO <= '"+Dtos(dDataBase) +"'"
			Endif
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE1
		
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E1VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E1VENC", e[1], e[2],e[3],e[4]),Nil)})
			SetRegua(RecCount())	
			While ! E1VENC->(EOF())
				IncRegua()
			   SE1->(MsGoto(E1VENC->RECNOSE1))
				If mv_par11 == 1
					nSaldo := SaldoTit(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,E1VENC->E1_TIPO,E1VENC->E1_NATUREZA,"R",E1VENC->E1_CLIENTE,mv_par02,E1VENC->E1_VENCREA,dDataBase,E1VENC->E1_LOJA,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0), mv_par17)
				
					IF cPaisLoc == "BRA" .And. GetMv("MV_BR10925")== "1" .and. E1VENC->E1_TIPO $ "PIS|COF|CSL" .and. E1VENC->E1_BAIXA <= dDatabase // Quando o parametro MV_BR10925 estiver igual a 1 - Baixa
						nSaldo -= E1VENC->E1_VALOR
					Endif
				
					IF E1VENC->E1_TIPO $ MVABATIM .AND. E1VENC->E1_BAIXA <= dDatabase  //Quando se trata de impostos (abatimento) o saldotit não funciona corretamente por nao tratar tais movimentos de baixa.
						nSaldo -= E1VENC->E1_VALOR
					Endif

					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
					Endif
				
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E1VENC->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((E1VENC->E1_SALDO+E1VENC->E1_SDACRES-E1VENC->E1_SDDECRE),E1VENC->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0))

					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,,E1VENC->E1_EMISSAO)
					Endif
				EndIF

				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldo //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf

				If E1VENC->E1_SALDO > 0
				If cPaisLoc<>"BRA"
					IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				Else
			
					IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				EndIf
				Else    
					If cPaisLoc<>"BRA"
						IF Alltrim(E1VENC->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					Else
						IF E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nAcumRc -= nSaldo
						Else
							nAcumRc += nSaldo
						EndIf
					EndIf			
	
				Endif          
				//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
		      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))				
				  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
				  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  If nSaldo <> 0  .And. E1VENC->E1_SALDO == 0
				    If li > 58
						cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
					 EndIf
					 If !lImpFut
						li++
						@li,0 PSAY STR0045 + Replicate("-",159)	//"Títulos Baixados com Previsão de Movimentação Bancária Futura"
						li++
						lImpFut := .T.
					 EndIf

					 @li, 0 PSAY E1VENC->E1_VENCREA
					 @li, 11 PSAY E1VENC->E1_PREFIXO
					 @li, 15 PSAY E1VENC->E1_NUM+(IIF(!EMPTY(E1VENC->E1_PARCELA),"-",""))+E1VENC->E1_PARCELA
					 @li, 30 PSAY E1VENC->E1_TIPO
					 @li, 34 PSAY E1VENC->E1_EMISSAO
					 @li, 45 PSAY E1VENC->E1_CLIENTE
					 @li, 54 PSAY SubStr(E1VENC->E1_NOMCLI,1,25)
					 @li, 82 PSAY If(E1VENC->E1_SALDO == 0,STR0046,SubStr(E1VENC->E1_HIST,1,25))		//"Tit.Baixado p/Rec. Futuro"
					 @ li,153 PSAY nSaldo Picture tm(nSaldo,22,nDecs)
				  	 If E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
					  	nDispon  -= nSaldo
					   nTotFutR -= nSaldo
					 Else	
					  	nDispon  += nSaldo
						nTotFutR += nSaldo
					 EndIf
					 @ li,176 PSAY nDispon   Picture tm(nDispon,22,nDecs)
					 li ++
				  EndIf
				Endif  
				E1VENC->(dbSkip())
			Enddo
			@li,0 PSAY Replicate("-",220)
			E1VENC->(dbCloseArea())
			dbSelectArea("SE1")
		Else	
	#ENDIF
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma Contas a receber vencida pela data de Vencimento			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SE1")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE1")
				EndIf
				dbSelectArea("SE1")
				SE1->(dbSetOrder(7))
				SE1->(dbseek( cFilSE1 + DTOS(CTOD("01/01/60","ddmmyy")),.T.) )
			Else
				dbGoTop()
			EndIf
		
			While ! SE1->(EOF()) .And. (SE1->E1_VENCREA <= dDataBase-1) .Or. (!Empty(SE1->E1_MOVIMEN) .And. SE1->E1_MOVIMEN <= dDataBase-1)
			
				IF mv_par03 == 1 .and. cFilSE1 != SE1->E1_FILIAL
					Exit
				EndIf
			
				If SE1->E1_TIPO $ MVRECANT .And. cPaisLoc=="BRA"
					SE1->(dbSkip())
					Loop
				EndIf
			
				IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE1->(dbSkip())
					Loop
				EndIF
			
				If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
					dbSkip( )
					Loop
				EndIf
			
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf
			
				If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
					dbSkip()
					Loop
				EndIf
			
		        If mv_par12 = 2
		           If SE1->E1_MOEDA != nMoeda   
		              SE1->(dbSkip())
		              Loop
		           EndIf
		        EndIf
			
				If mv_par11 == 1
					nSaldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				EndIf

				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf
			
				If SE1->E1_SALDO > 0
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nArecVenc -= nSaldo
					Else
						nArecVenc += nSaldo
					EndIf
				Else    
					IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nAcumRc -= nSaldo
					Else
						nAcumRc += nSaldo
					EndIf
				EndIf
			
				//Quando o parametro mv_par19 = 2 e o titulo tiver estorno ele nao deve ser exibido no relatorio.
		      If mv_par19 == 1 .or. (mv_par19 == 2 .and. ListaES(xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA))			
				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				 //³ Impressao dos titulos baixados p/ recebimento futuro.		  ³
				 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				 If nSaldo <> 0  .And. SE1->E1_SALDO == 0
					If li > 58
						cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
					EndIf
					If !lImpFut
						li++
						@li,0 PSAY STR0045 + Replicate("-",159)	//"Títulos Baixados com Previsão de Movimentação Bancária Futura"
						li++
						lImpFut := .T.
					EndIf

					@li, 0 PSAY SE1->E1_VENCREA
					@li, 11 PSAY SE1->E1_PREFIXO
					@li, 15 PSAY SE1->E1_NUM+(IIF(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
					@li, 30 PSAY SE1->E1_TIPO
					@li, 34 PSAY SE1->E1_EMISSAO
					@li, 45 PSAY SE1->E1_CLIENTE
					@li, 54 PSAY SubStr(SE1->E1_NOMCLI,1,25)
					@li, 82 PSAY If(SE1->E1_SALDO == 0,STR0046,SubStr(SE1->E1_HIST,1,25))		//"Tit.Baixado p/Rec. Futuro"
					@ li,153 PSAY nSaldo Picture tm(nSaldo,22,nDecs)
				  	If SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
						nDispon  -= nSaldo
					   nTotFutR -= nSaldo
					Else	
						nDispon  += nSaldo
						nTotFutR += nSaldo
					EndIf
					@ li,176 PSAY nDispon   Picture tm(nDispon,22,nDecs)
					li ++
				 EndIf	
				Endif 
				SE1->(dbSkip())
			EndDo
			@li,0 PSAY Replicate("-",220)
		Endif
		If nArecVenc # 0 .or. nApagVenc # 0
			nDispon += nArecVenc
			nDispon -= nApagVenc
			li++
			@ li,000 PSAY OemToAnsi(STR0018)  //"Total de Titulos Vencidos"
			@ li,130 PSAY nApagVenc Picture tm(nApagVenc,22,nDecs)
			@ li,153 PSAY nArecVenc Picture tm(nArecVenc,22,nDecs)
			@ li,176 PSAY nDispon   Picture tm(nDispon,22,nDecs)
			li ++
		Endif
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma as Comissoes. Os criterios de selecao dos registros foram³
		//³determinados no instante da criacao do indice condicional.	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if mv_par07 == 1
			DbSelectArea("SE3")
			dbGoTop()
			While !Eof() .and. SE3->E3_DATA <= dDataBase
				nComissoes += xMoeda(SE3->E3_COMIS,1,mv_par02)
				dbSkip()
			End
			If nComissoes # 0
				li ++
				nDispon -= nComissoes
				@ li,000 PSAY OemToAnsi(STR0019)  //"Total de Comissoes A Pagar"
				@ li,130 PSAY nComissoes Picture tm(nComissoes,22,nDecs)
				@ li,176 PSAY nDispon 	Picture tm(nDispon,22,nDecs)
				li++
			Endif
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa titulos iniciais												  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDias := (dDataAte-dDataBase)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controle da Regua 														  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SetRegua(nDias)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica Pedidos de Compra e de Venda								  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par04 == 1
			fc020Venda( mv_par08, /*cAliasPv*/, /*aTotais*/, /*lRegua*/, mv_par02, /*aPeriodo*/, /*cFilIni*/, /*cFilFin*/ )
		Endif
	
		If mv_par05 == 1
			fc020Compra("TMPC7",/*aTotais*/,/*lRegua*/,mv_par02,aPeriodo,/*cFilIni*/,/*cFilFin*/, /*cPedidos*/)
		Endif
		lDataInf := .F.
		lAchouUm := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma Contas a Receber pela data de Vencimento					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For j := 1 To nDias
		
			dDataVenc := dDataBase+j-1
		
			lAchou := .F.
			dbSelectArea("SE1")
		
			If mv_par03 == 1
				dbSetOrder(7)
				dbSeek( cFilSE1 + DTOS(dDataVenc) )
			Else
				dbSetOrder( nIndexSE1 )
				dbSeek(DTOS(dDataVenc))
			Endif
		
			IncRegua()
		
			While !Eof() .And. SE1->E1_VENCREA == dDataVenc
			
				IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilSE1
					Exit
				EndIF
			
				If SE1->E1_TIPO $ MVRECANT
					dbSkip()
					Loop
				Endif
			
				IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE1->(dbSkip())
					Loop
				EndIF
			
				If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
					dbSkip( )
					Loop
				EndIf
			
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
					dbSkip()
					Loop
				EndIf

				If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
					dbSkip()
					Loop
				EndIf
				
				IF ( SE1->E1_SALDO = 0 .and. IIF( mv_par11 == 1, SE1->E1_BAIXA <= dDataBase, .T. )  ) .or. SE1->E1_SITUACA $ "27"
					dbSkip()
					Loop
				EndIF
		
				IF mv_par13 == 2 .And. SE1->E1_TIPO $ MVABATIM
					dbSkip()
					Loop
				End
		        If mv_par12 = 2
		           If SE1->E1_MOEDA != nMoeda   
		              SE1->(dbSkip())
		              Loop
		           EndIf
		        EndIf
	
				If mv_par11 == 1
					nSaldup := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldup  := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				End
	
				// Se titulo do Template GEM
				If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
					If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
						SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
						nSaldup += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
					EndIf
				EndIf
			
				dbSelectArea("SE1")
			
				If mv_par03 == 1
					dbSetOrder(7)
				Endif
			
				IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
					nDispon-=nSalDup
				Else
					nDispon+=nSalDup
				EndIf
			
				IF li > 58
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
				EndIf
			
				li++
				IF !lAchou
					dDataTrab := SE1->E1_VENCREA
		
					If SE1->E1_SITUACA <> "0FG"		// Situacoes que nao considera dias de retencao
			                                                     
						dDataVcOri := SE1->E1_VENCTO
			                                
						//Verifico se o proximo dia util apos o vencimento eh igual ao vencto real do titulo
						//Se for igual e o titulo estiver em cobranca, aplico os dias de retencao do banco
						//Se for diferente e o titulo estiver em cobranca, quer dizer que ja foram aplicados os dias de retencao
						//logo nao aplico novamente.
						If DtoS( DataValida( dDataVcOri ) ) == DtoS( dDataTrab )

							// Posiciona no banco para obter dias de retencao
							SA6->( dbSetOrder( 1 ) )
							SA6->( MsSeek( xFilial("SA6") + SE1->( E1_PORTADO + E1_AGEDEP + E1_CONTA ) ) )
					
							// Dias de retencao do banco em que o titulo esta
							nDiasRet := SA6->A6_RETENCA

							// Calcula proxima data valida (nao feriado) adicionados os dias de retencao
							For nX := 1 To nDiasRet                         
								dDataTrab := DataValida( dDataTrab + 1, .T. )
							Next

						EndIf
		                         
					EndIf
		
					@li, 0 PSAY dDataTrab
				EndIf
				@li, 11 PSAY SE1->E1_PREFIXO
				@li, 15 PSAY SE1->E1_NUM+(IIF(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
				@li, 30 PSAY SE1->E1_TIPO
				@li, 34 PSAY SE1->E1_EMISSAO
				@li, 45 PSAY SE1->E1_CLIENTE
				@li, 54 PSAY SubStr(SE1->E1_NOMCLI,1,25)
				@li, 82 PSAY SubStr(SE1->E1_HIST,1,25)
				nAbatim := 0 
				If mv_par13 == 2
					//Quando considerar Titulos com emissao futura, eh necessario
					//colocar-se a database para o futuro de forma que a Somaabat()
					//considere os titulos de abatimento
					If mv_par14 == 1
						dOldData := dDataBase
						dDataBase := CTOD("31/12/40")
					Endif
	
					nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par02,,SE1->E1_CLIENTE,SE1->E1_LOJA)
	
					If mv_par14 == 1
						dDataBase := dOldData
					Endif
	
				Endif	
				nSalDup -= nAbatim
				nDispon -= nAbatim
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				@li,107 PSAY (xMoeda(SE1->E1_VALOR+SE1->E1_ACRESC-SE1->E1_DECRESC-nAbatim,SE1->E1_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)))- (FaDescFin("SE1",,SE1->E1_VALOR,SE1->E1_MOEDA)) Picture PesqPict("SE1","E1_VALOR",22,mv_par02)           //leandro
				@li,153 PSAY nSalDup	Picture tm(nSalDup,22,nDecs)
				@li,176 PSAY nDispon	Picture tm(nDispon,22,nDecs)
				IF mv_par02 != 1 .and. !lAchou
					@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
					dDataImp:=dDataVenc
				EndIf
				lAchou:=.t.
				dbSelectArea("SE1")
				IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
					nTotTitR -= nSalDup
				Else
					nTotTitR += nSalDup
				End
				dbSkip()
			EndDO
		If cIpProj =="S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe aplica‡„o a ser resgatada no dia				³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SEG")
			If mv_par03 == 1
				dbSetOrder(2)
				dbSeek( cFilSEG + Dtos(dDataVenc) )
			Else
				dbSetOrder(nIndexSEG)
				dbSeek(Dtos(dDataVenc))
			Endif
		
			lAchou :=.f.
			While !Eof() .And. EG_DATARES == dDataVenc
			
				IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
					Exit
				EndIf
			
				If SEG->EG_TIPO == "EMP"
					dbSkip( )
					Loop
				EndIf
				nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
				nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
				nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
				nValGanho := nValJuros-EG_VALOR
				nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
				IF mv_par02 == 1
					nDispon += nValJuros
				Else
					dbSelectArea("SM2")
					dbSeek( dDataVenc )
					nDispon += nValJuros/&('SM2->M2_MOEDA'+cSuf)
				EndIF
				dbSelectArea("SEG")
				li++
					IF !lAchou
						@li, 0 PSAY EG_DATARES
					EndIF
	
					@li,011 PSAY OemToAnsi(STR0021)+ EG_TIPO + " - " + EG_BANCO  //"Projecao de Resgate de Aplicacao "
					@li,107 PSAY IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)) Picture tm(IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
					@li,153 PSAY IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  Picture tm(IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
					@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
	
					IF mv_par02!=1 .and. !lAchou
						dbSelectArea("SM2")
						dbSeek(dDataVenc)
						@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
					EndIF
					lAchou:=.T.
				dbSelectArea("SEG")
				nTotTitR	+= IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				dbSkip()
			EndDO
			dbSelectArea("SEH")
			If mv_par03 == 1
				dbSetOrder(2)
				dbSeek(xFilial("SEH")+"A")
			Else
				dbSetOrder(nIndexSEH)
				dbSeek("A")
			Endif
	
			lAchou := .f.
			While ( !Eof() .And.If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
						SEH->EH_STATUS == "A" )
				If ( SEH->EH_APLEMP != "EMP" )
					If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
						( SEH->EH_DATARES == dDataVenc )
						nValJuros := SEH->EH_SALDO
						If !SEH->EH_TIPO $ cAplCotas
							aValAplic := Fa171Calc(	dDataVenc,,,,,,,, mv_par03 = 1)
							nValJuros += aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
						Else
							aValAplic := {0,0,0,0,0,0}
							nAscan := Ascan(aAplicSeh, {|e|	e[1] == SEH->EH_CONTRAT .And.;
															 		   e[2] == SEH->EH_BCOCONT .And.;
																	   e[3] == SEH->EH_AGECONT})
							If nAscan > 0																	   
								aValAplic :=	Fa171Calc(dDataVenc,SEH->EH_SLDCOTA,,,,SE9->E9_VLRCOTA,aAplicSeh[nAscan][6],(SEH->EH_SLDCOTA * aAplicSeh[nAscan][6]))
							Endif	
							nValJuros := xMoeda(aValAplic[1]-(aValAplic[2]+aValAplic[3]+aValAplic[4]),1,mv_par02)
						Endif
					Else
						nValJuros := 0
					EndIf
					If ( nValJuros != 0 )
						IF MV_PAR02 == 1
							nDispon += (nValJuros)
						Else
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek( dDataVenc )
							nDispon += (nValJuros)/&('SM2->M2_MOEDA'+cSuf)
						EndIf
						li++
						IF !lAchou
							@li, 0 PSAY SEH->EH_DATARES
						EndIF
						@li,011 PSAY OemToAnsi(STR0021)+SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Resgate de Aplicacao "
						@li,107 PSAY If(MV_PAR02==1,SEH->EH_SALDO,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))) PICTURE TM(If(MV_PAR02==1,SEH->EH_SALDO,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
						@li,153 PSAY If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))	  PICTURE TM(If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
						@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
						IF ( MV_PAR02 != 1 .And. !lAchou )
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek(dDataVenc)
							@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
						EndIf
					EndIf
					lAchou:=.T.
					nTotTitR	+= If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
	
					If dDataVenc < SEH->EH_DATA
						dDataVenc := SEH->EH_DATA
					EndIf
				EndIf
				dbSelectArea("SEH")
				dbSkip()
			EndDo
		Endif
			dbSelectArea("SE2")
			If mv_par03 == 1
				If lFirst
					RetIndex("SE2")
				End
				SE2->(dbSetOrder(3))
				SE2->(dbSeek( cFilSE2 + DTOS(dDataVenc) ,.t.) )
			Else
				dbSetOrder( nIndexSE2 )
				SE2->(dbSeek(DTOS(dDataVenc)),.t.)
			End
		
			lAchou := .f.
			While !Eof() .And. E2_VENCREA == dDataVenc
			
				IF mv_par03 == 1 .and. E2_FILIAL != cFilSE2
					Exit
				EndIF
			
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.t.)
					SE2->(dbSkip())
					Loop
				End
			
		        If mv_par12 = 2
		           If SE2->E2_MOEDA != nMoeda   
		              SE2->(dbSkip())
		              Loop
		           EndIf
		        EndIf
			
				If mv_par11 == 1
					nSaldup:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldup:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				End
			
				IF mv_par13 == 2 .And. SE2->E2_TIPO $ MVABATIM
					dbSkip()
					Loop
				End
				If E2_TIPO $ MVPAGANT
					dbSkip( )
					Loop
				Endif
			
				IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE2->(dbSkip())
					Loop
				EndIF
			
				If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
					dbSkip()
					Loop
				End
			
				If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMISSAO > dDataBase .and. mv_par14 == 2)
					dbSkip()
					Loop
				End
			
				dbSelectArea("SE2")
				If mv_par03 == 1
					dbSetOrder(3)
				Endif
			
				IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nDispon+=nSalDup
				Else
					nDispon-=nSalDup
				Endif
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe cheque sobre titulo e busca no  ³
				//³SEF para verificar se cheque esta liberado para    ³
				//³imprimir ou nao o titulo.                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SE2->E2_IMPCHEQ == "S" .And. lLibCheq
					aAreaSE2 := GetArea()
					dbSelectArea("SEF")
					SEF->(dbSetOrder(3))      
					SEF->(MsSeek(xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))
					While SEF->(!Eof()) .And. lChqLiber .And.; 
							SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) ==;
							xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
						If SEF->EF_ORIGEM = "FINA390TIT" .And. SEF->EF_LIBER == "S"
							lChqLiber := .F.
						EndIf
						SEF->(dbSkip())
					EndDo
					RestArea(aAreaSE2)
					If !lChqLiber
						SE2->(dbSkip())
						Loop
					EndIf
				EndIf
	  		
				IF li > 58
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
				Endif
			
				li++
				IF !lAchou
					@li, 0 PSAY SE2->E2_VENCREA
				EndIF
				@li, 11 PSAY SE2->E2_PREFIXO
				@li, 15 PSAY SE2->E2_NUM+(IIF(!EMPTY(SE2->E2_PARCELA),"-",""))+SE2->E2_PARCELA
				@li, 30 PSAY SE2->E2_TIPO
				@li, 34 PSAY SE2->E2_EMISSAO
				@li, 45 PSAY SE2->E2_FORNECEDOR
				@li, 54 PSAY SubStr(SE2->E2_NOMFOR,1,25)
				@li, 82 PSAY SubStr(SE2->E2_HIST,1,25)
				nAbatim := 0
				If mv_par13 == 2
	
					//Quando considerar Titulos com emissao futura, eh necessario
					//colocar-se a database para o futuro de forma que a Somaabat()
					//considere os titulos de abatimento
					If mv_par14 == 1
						dOldData := dDataBase
						dDataBase := CTOD("31/12/40")
					Endif
	
					nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par02,,SE2->E2_FORNECE,SE2->E2_LOJA)
	
					If mv_par14 == 1
						dDataBase := dOldData
					Endif
	
				Endif	
				nSaldup -= nAbatim
				nDispon -= nAbatim      
				If cPaisLoc <> "BRA" .And. (E2_TIPO $ MV_CPNEG	 .Or. ( SE2->E2_TIPO $ MVPAGANT .And. (!Empty(SE2->E2_ORDPAGO) .Or. cPaisLoc =="ARG")))
					nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim) * -1
				Else
					nVlrImp:= (SE2->E2_VALOR+SE2->E2_ACRESC-SE2->E2_DECRESC-nAbatim)
				EndIf
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
			
				@li,107 PSAY xMoeda(nVlrImp,SE2->E2_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,dDataBase),,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))  Picture PesqPict("SE2","E2_VALOR",22,mv_par02)
				IF cPaisLoc <> "BRA" .And. E2_TIPO $ MVPAGANT+"/"+MV_CPNEG	   
					@li,130 PSAY nSalDup * -1 		Picture tm(nSalDup*-1,22,nDecs)
				Else
					@li,130 PSAY nSalDup 			Picture tm(nSalDup,22,nDecs)
				Endif
				@li,176 PSAY nDispon					Picture tm(nDispon,22,nDecs)
				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
				EndIF
				lAchou:=.T.
				dbSelectArea("SE2")
				IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nTotTitP -= nSalDup
				Else
					nTotTitP += nSalDup
				End
				dbSkip()
			End
		If cIpProj =="S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe emprestimo a pagar no dia.					  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea( "SEG" )
			If mv_par03 == 1
				dbSetOrder(2)
				dbSeek( cFilSEG + Dtos(dDataVenc) )
			Else
				dbSetOrder( nIndexSEG ) 
				dbSeek(Dtos(dDataVenc))
			Endif
		
			lAchou := .f.
			While !Eof() .And. EG_DATARES == dDataVenc
			
				IF mv_par03 == 1 .and. EG_FILIAL != cFilSEG
					Exit
				EndIf
			
				If SEG->EG_TIPO != "EMP"
					dbSkip( )
					Loop
				EndIf
			
				nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
				nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
				nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
				nValGanho := nValJuros-EG_VALOR
				nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
				IF mv_par02 == 1
					nDispon -= nValJuros
				Else
					dbSelectArea("SM2")
					dbSeek( dDataVenc )
					nDispon -= nValJuros/&('SM2->M2_MOEDA'+cSuf)
				EndIF
				dbSelectArea("SEG")
				li++
				IF !lAchou
					@li, 0 PSAY EG_DATARES
				EndIF
				@li,011 PSAY OemToAnsi(STR0022)   + EG_TIPO + " - " + EG_BANCO  //"Projecao de Pagamento de Emprestimo "
				@li,107 PSAY IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)) Picture tm(IIF(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
				@li,130 PSAY IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  Picture tm(IIF(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),22,nDecs)
				@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
			
				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
				EndIF
			
				lAchou:=.T.
				dbSelectArea("SEG")
				nTotTitP	+= IIF(mv_par02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
				dbSkip()
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe emprestimo a pagar no dia.					  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SEH")
			If ( MV_PAR03 == 1 )
				dbSetOrder(2)
				dbSeek(xFilial("SEH")+"A")
			Else
				dbSetOrder( nIndexSEH ) 
				dbSeek("A")
			Endif
	
			lAchou := .f.
			While ( !Eof() .And. If(MV_PAR03==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
						SEH->EH_STATUS=="A" )
				If ( SEH->EH_APLEMP == "EMP" )
					If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
						( SEH->EH_DATARES == dDataVenc )
		            If(mv_par02 == 1)
							nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)
		            Else
		            	nValJuros := SEH->EH_SALDO
		            EndIF
						aValAplic := Fa171Calc(dDataVenc,,,,,,,, mv_par03 = 1)
						If Len(aValAplic) > 0	
							nValJuros += aValAplic[2,2]
						Endif	
					Else
						nValJuros := 0
					EndIf
					If ( nValJuros != 0 )
						If ( MV_PAR02 == 1 )
							nDispon -= (nValJuros)
						Else
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek( dDataVenc )
							nDispon -= (nValJuros)
						EndIf
						li++
						IF !lAchou
							@li, 0 PSAY SEH->EH_DATARES
						EndIf
		            If(SEH->EH_MOEDA > 1)
		            	nVlMoeda := &('SM2->M2_MOEDA' + CVALTOCHAR(SEH->EH_MOEDA))
		            Else
		            	nVlMoeda := 1
		            EndIf 
						@li,011 PSAY OemToAnsi(STR0022)+SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Pagamento de Emprestimo "
						@li,107 PSAY If(MV_PAR02==1,SEH->EH_SALDO*nVlMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))) PICTURE TM(If(MV_PAR02==1,SEH->EH_SALDO*nVlMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
						@li,130 PSAY If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))) PICTURE TM(If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))),22,nDecs)
						@li,176 PSAY nDispon		PICTURE TM(nDispon,22,nDecs)
						If ( MV_PAR02!=1 .And. !lAchou )
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek(dDataVenc)
							@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) PICTURE TM(&('SM2->M2_MOEDA'+cSuf),10)
						EndIf
					
					EndIf
					lAchou:=.T.
					nTotTitP	+= If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
	
					If dDataVenc < SEH->EH_DATA
						dDataVenc := SEH->EH_DATA
					EndIf
				EndIf
				dbSelectArea("SEH")
				dbSkip()
			EndDo
		Endif
			nEL:=0
			IF Len(aVendas)>0
				nEl:=Ascan(adVendas,dDataVenc)
				If nEl > 0 .And. !lAchouUm
					lAchouUm := .T.
				Endif	
				// Nao encontrou um pedido de venda na data atual e eh a primeira busca
				If !lAchouUm .And. !lDataInf 
					// Procura em uma data menor, apenas uma vez
					nEl:=Ascan(adVendas,{|e| e <= dDataVenc} )
					lDataInf := .T.
				Endif
			EndIF
			lAchou := .f.
			IF nEl != 0
				li++
				IF !lAchou
					@li, 0 PSAY dDataVenc
				EndIF
				@li,11 PSAY OemToAnsi(STR0023)  //"Pedidos de Vendas"
				nValor:=aVendas[nEl][2]
				nEl++		
				Do While nEl <= Len(aVendas) .And. aVendas[nEl,1] == dDataVenc
					nValor += aVendas[nEl,2]
					nEl++
				EndDo
				@li,153 PSAY nValor	  Picture tm(nValor,22,nDecs)
				nDispon += nValor
				@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
				IF mv_par02 != 1 .and. !lAchou
					dbSelectArea("SM2")
					Seek dDataVenc
					@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
				EndIF
				lAchou := .T.
				nTotTitR += nValor
			EndIF
		
			nEl:=0
		
			IF Len(aCompras)>0
				nEl := Ascan(adCompras,dDataVenc)
			EndIF
		
			lAchou := .f.
			IF nEl != 0
				li ++
				IF !lAchou
					@li, 0 PSAY dDataVenc
				EndIF
				nValor:=0
				For i:=1 to Len(aCompras)
					If aCompras[i][1]==dDataVenc
						nValor+= aCompras[I][2]
					EndIf
				Next i		
				@li,11 PSAY OemToAnsi(STR0024)  //"Pedidos de Compras"
				If lPrjCni
					nValor := aCompras[nEl][2]
				EndIf
				@li,130 PSAY nValor	  Picture tm(nValor,22,nDecs)
				nDispon -= nValor
				@li,176 PSAY nDispon		Picture tm(nDispon, 22,nDecs)
				IF mv_par02 != 1 .and. ! lAchou
					dbSelectArea("SM2")
					Seek dDataVenc
					@li,199 PSAY &('SM2->M2_MOEDA'+cSuf) Picture tm(&('SM2->M2_MOEDA'+cSuf),10)
				EndIF
				nTotTitP += nValor
				lAchou := .T.
			EndIF
		
			If nTotTitR !=0 .or. nTotTitP != 0
				Li+=2
				IF li > 58
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
				End
				@Li,000 PSAY OemToAnsi(STR0025) +DTOC(dDataVenc)  //"Total Do Dia ---> "
				@Li,130 PSAY nTotTitP 					  Picture Tm(nTotTitP,22,nDecs)
				@Li,153 PSAY ntotTitR 					  Picture Tm(nTotTitR,22,nDecs)
				@li,176 PSAY nDispon				      Picture tm(nDispon ,22,nDecs)
				Li++
			Endif
		
			nTotGTitR += nTotTitR
			nTotGTitP += nTotTitP
			nTotTitP := 0
			nTotTitR := 0
		
		Next j
	
		IF li != 80
			Li++
			@Li,000 PSAY OemToAnsi(STR0026)  //"Total Geral  --->"
			@Li,130 PSAY nTotGTitP+nApagVenc					Picture Tm(nTotGTitP,22,nDecs)
			@Li,153 PSAY ntotGTitR+nTotFutR+nArecVenc		Picture Tm(nTotGTitR,22,nDecs)
			@li,176 PSAY nDispon									Picture tm(nDispon ,22,nDecs)
			Li++
			roda(cbcont,cbtxt,"G")
		EndIF
	
	Else 

		FRVisaoGer(nDispon, @cArqTmp, , nMoeda,nDecs) 

		dbSelectArea("FJ3")
		dbSetOrder(1)
		dbGoTop()
	
		dbSelectArea("cArqTmp")
		dbSetOrder(1)
		dbGoTop()  
	
		//Impressao
	
		Do While CARQTMP->(!EOF()) 
	
			//Quebra página quando mudar a data
			IF li > 58 .Or. (cData <> SubStr(CARQTMP->CODDESC,1,10))
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,NumImp())
			EndIF  
	
			
			If (mv_par06 == 1 .And. (CARQTMP->(Recno()) == 1))	 // Considera titulos em atraso
				@Li,00 PSAY "TÍTULOS VENCIDOS"
				Li++
			EndIf 
		
	  	
		  	cData := SubStr(CARQTMP->CODDESC,1,10) 
		
			//Retira a data dos titulos vencidos
			If (mv_par06 == 1 .And. SubStr(CARQTMP->CODDESC,1,10) == "00/00/0000")
				RecLock("cArqTmp",.F.)
		   			CARQTMP->CODDESC := SubStr(CARQTMP->CODDESC,11,30) 
		  		MsUnLock()
		 	EndIf
	  	
		  	If FJ3->(dbSeek(xFilial("FJ3")+MV_PAR20+AllTrim(CARQTMP->ORDEM))) //Procura pela descricao na FJ3 para impressao em branco 
				//Se deve imprimir em branco
				If (FJ3->FJ3_IDENT $ "5")
			
				    If (FJ3->FJ3_IDENT $ "5" .And. Alltrim(FJ3->FJ3_DESCCG) == "-") 
		                //Desabilita a impressão da linha quando for imprimir o traco
						@Li,00 PSAY Replicate("-",200)
						Li++
				  	Else
				   		@Li,00 PSAY RTrim(CARQTMP->CODDESC)//CARQTMP->CODDESC 
				   		@Li,138 PSAY "" //Recebidos
						@Li,161 PSAY "" //Pagos	
						@Li,184 PSAY "" //Disponivel
						Li++
					EndIf
				Else  	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inverte o saldo se assim a entidade estiver configurada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (FJ3->FJ3_FATSLD == "2") 
						RecLock("cArqTmp",.F.)		
			    			CARQTMP->RECEBIDOS  := ((CARQTMP->RECEBIDOS) * -1)
			    			CARQTMP->PAGOS      := ((CARQTMP->PAGOS) * -1)
			    			CARQTMP->DISPON := ((CARQTMP->DISPON) * -1)
			   			MsUnLock()
		    		EndIf  
	    		 
					@Li,00 PSAY RTrim(CARQTMP->CODDESC)
					@Li,138 PSAY CARQTMP->RECEBIDOS	PICTURE TM(CARQTMP->RECEBIDOS,14,nDecs) // "@E 999,999,999.99"
					@Li,161 PSAY CARQTMP->PAGOS 		PICTURE TM(CARQTMP->PAGOS,14,nDecs) //"@E 999,999,999.99"
					@Li,184 PSAY CARQTMP->DISPON		PICTURE TM(CARQTMP->DISPON,14,nDecs) //"@E 999,999,999.99"
					Li++
		    	EndIf
			EndIf  
		
		
			CARQTMP->(dbSkip()) 	
		EndDo
	
	EndIf
EndIF
// Contas a receber
RetIndex("SE1")
dbSelectArea("SE1")
SE1->(dbSetOrder(1))
SE1->(dbClearFilter())

// Contas a pagar
RetIndex("SE2")
dbSelectArea("SE2")
SE2->(dbSetOrder(1))
SE2->(dbClearFilter())

// Comissao de vendas
RetIndex("SE3")
dbSelectArea("SE3")
SE3->(dbSetOrder(1))
SE3->(dbClearFilter())

// Movimentacao bancaria
RetIndex("SE5")
dbSelectArea("SE5")
SE5->(dbSetOrder(1))
SE5->(dbClearFilter())

// Contas Corrente
RetIndex("SA6")
dbSelectArea("SA6")
SA6->(dbSetOrder(1))
SA6->(dbClearFilter())

// Saldos bancarios
RetIndex("SE8")
dbSelectArea("SE8")
SE8->(dbSetOrder(1))
SE8->(dbClearFilter())

// Controle de aplicacoes
RetIndex("SEG")
dbSelectArea("SEG")
SEG->(dbSetOrder(1))
SEG->(dbClearFilter())

RetIndex("SEH")
dbSelectArea("SEH")
SEH->(dbSetOrder(1))
SEH->(dbClearFilter())

Ferase(cArqSEH+OrdBagExt())
Ferase(cArqSEG+OrdBagExt())
Ferase(cArqSE5+OrdBagExt())
Ferase(cArqSE2+OrdBagExt())
Ferase(cArqSE1+OrdBagExt())
Ferase(cArqSE3+OrdBagExt())
Ferase(cArqSE8+OrdBagExt())
Ferase(cArqSA6+OrdBagExt())

Set Device To Screen

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH()  
If lPrjCni
	If (!Empty(MV_PAR20))
		cArqTmp->(dbCloseArea())
		fErase( cArqtmp + OrdBagExt() )
		fErase( cArqtmp + GetDBExtension() )    
	EndIf
EndIf	
Return   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ListaES    ³ Autor ³ Andrea Verissimo      ³ Data ³17/12/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄ--ÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Essa funcao checa se o registro tem algum movimento bancario ³±±
±±³          ³do tipo ES.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.F. - em caso de nao listar o titulo pq ele tem ESTORNO.     ³±±
±±³          ³.T. - listar o titulo pq nao tenho ESTORNO.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nro da Filial, Prefixo, Numero, Parcela                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ListaES(cChavES)
Local cRetorno := .T.
Local aArea    := GetArea()	     
 dbSelectArea("SE5")
 SE5->(dbSetOrder(7))
 SE5->(Dbseek(cChavES,.t.))
 While !EOF() .and. (xFilial("SE5")+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA) = cChavES
    If SE5->E5_TIPODOC = "ES"
      cRetorno := .F. 
      Exit  
    Endif
	 SE5->(Dbskip())
 Enddo
 dbCloseArea()
 RestArea(aArea)
Return (cRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Ajusta    ³ Autor ³ Márcio Menon	 		  ³ Data ³ 11/12/2006		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Insere novas perguntas na tabela SX1 a Ajusta o Picture dos valores	³±±
±±³          ³ no SX3                                                           	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ 																		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ajusta()

Local aPergs 	:= {}
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI()

Aadd( aHelpPor, "Selecione a data, 'Data da Baixa' ou ")
Aadd( aHelpPor, "'Data de Crédito', para considerar na ")
Aadd( aHelpPor, "composição do saldo do título, quando a ")
Aadd( aHelpPor, "pergunta 'Compõem Saldo Retroativo' for ")
Aadd( aHelpPor, "igual a 'Sim'.")
Aadd( aHelpPor, "Exemplo: Título baixado em 30/03/2007, ")
Aadd( aHelpPor, "com data de crédito em 31/03/2007. Se o ")
Aadd( aHelpPor, "relatório for impresso em  30/03/2007 ")
Aadd( aHelpPor, "com 'Compõem Saldo Retroativo' igual a ")
Aadd( aHelpPor, "'Sim' e 'Compoe Saldo por' for igual a ")
Aadd( aHelpPor, "'Data de Crédito', o título será ")
Aadd( aHelpPor, "impresso.")

Aadd( aHelpSpa, "Seleccione la fecha 'Fecha de la Baja' o ")
Aadd( aHelpSpa, "'Fecha'de Credito' para considerar en ")
Aadd( aHelpSpa, "la composicion del saldo del titulo. ")
Aadd( aHelpSpa, "En cuanto a la pregunta 'Componen Saldo ")
Aadd( aHelpSpa, "Retroactivo' es igual a 'Si'. Por ejemplo:")
Aadd( aHelpSpa, "Titulo dado de baja el 30/03/2007, con ")
Aadd( aHelpSpa, "fecha de credito del 31/03/2007. Si se ")
Aadd( aHelpSpa, "imprime el informe el 30/03/2007 con ")
Aadd( aHelpSpa, "'Componen Saldo Retroactivo' igual a ")
Aadd( aHelpSpa, "'Si' y 'Compone Saldo por' es igual a ")
Aadd( aHelpSpa, "'Fecha de Credito', se imprimira el ")
Aadd( aHelpSpa, "titulo.")

Aadd( aHelpEng, "Choose one of the dates 'Posting Date' or ")
Aadd( aHelpEng, "'Credit Date' to be considered during ")
Aadd( aHelpEng, "the bill balance composition, when the ")
Aadd( aHelpEng, "question 'Compose Retroactive Balance' is ")
Aadd( aHelpEng, "marked  'Yes'. Example: Bill posted on ")
Aadd( aHelpEng, "3/30/07, with a credit date of 3/31/07. ")
Aadd( aHelpEng, "If the report is printed on 3/30/07 with ")
Aadd( aHelpEng, "'Compose Retroactive Balance' marked ")
Aadd( aHelpEng, "'Yes' and  'Compose Balance by' is the ")
Aadd( aHelpEng, "same as 'Credit Date', the bill will be ")
Aadd( aHelpEng, "printed.")

Aadd(aPergs,{"Compoe Saldo por?","¿Compone Saldo por?","Set Balance by?","mv_chh","N",1,0,1,"C","","mv_par17","Data da Baixa","Fecha de Cancel","Posting Date","","","Data de Credito","Fecha de Credit","Credit Date","","","Data Digitacao","Fch.Digitacion","Entry Date","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa})


aHelpPor := {"Indica se será impresso saldos" , "zerados(Sim), ou não será impresso(Não)"}
aHelpSpa := {"Indica si se imprimiran saldos" , "en cero (Si), o no se imprimiran (No)."}
aHelpEng := {"Indicates if zeroed balances" , "are printed (Yes), or not (No)."}
Aadd(aPergs,{"Considera Saldos Zerados?","Considera Saldos Zerados?","Considera Saldos Zerados?","mv_ch18","N",1,0,2,"C","","mv_par18", "Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})    
	
aHelpPor := {"Indica se será impresso estornos(Sim)," , "ou não será impresso(Não)"}
aHelpSpa := {"Indica si se imprimiran reversiones(Si)," , "o no se imprimiran (No)."}
aHelpEng := {"Indicates if reversals are printed(Yes)," , "or not (No)."}
Aadd(aPergs,{"Lista Estorno?","Lista Reversion?","List Reversal?","mv_ch19","N",1,0,2,"C","","mv_par19","Sim","Si","Yes","","","Nao","No","No","" ,"","","" ,"","","","","","","","","","","",""," ","S","",aHelpPor,aHelpEng,aHelpSpa})    

If lPrjCni
	//--------------------------------------------------------------------------------------
	// Pergunte gerado para atender o projeto CNI.
	// A validacao para geracao deste pergunte foi inclusa na validacao do proprio pergunte
	// pois a ausencia do mesmo gerava erro nos proximos perguntes cadastrados
	//--------------------------------------------------------------------------------------
	Aadd(aPergs,{"Qual Visao?","Cuál es la visión?","What is Vision?","mv_ch20","C",3,,,"G","Vazio() .Or. (FindFunction('ValidaCNI') .And. ValidaCNI())","mv_par20", "" ,"" ,"","","","","","","" ,"","","" ,"","","","","","","","","","","","    "," ","   ","S",""})    
Else
	dbSelectArea("SX1")
	dbSetOrder(1)
	If dbSeek("FIN140    20")
		RecLock("SX1",.F.)	
		dbDelete()
		MsUnlock()
	EndIf	
EndIf
If cPaisLoc == "ARG"
	//------------------------------------
	// Pergunte especifico para Argentina
	//------------------------------------
	aHelpPor := {"Selecione a opção Sim, se o relatório"	,"deve considerar as solicitações de fundo"	,"ou Não, caso contrário. Este parâmetro é"	,"especifico da localização Argentina."					}
	aHelpSpa := {"Seleccione la opcion Si, si el informe"	,"debe considerar las solicitudes de fondo"	,"o No, en caso contrario. Este parametro"	,"es especifico para la localizacion"	,"Argentina."	}
	aHelpEng := {"Select the option Yes if report must"		,"consider fund requests or No, otherwise."	,"This parameter is specific of Argentina."															}
	AAdd(aPergs,{"Considera Solic. Fundo","Considera Solic. Fondo","Consider Fund Req","MV_CHL","N",1,0,1,"C","","MV_PAR20","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".FIN14020.","9",aHelpPor,aHelpEng,aHelpSpa})
Else
	dbSelectArea("SX1")
	dbSetOrder(1)
	If dbSeek("FIN140    21")
		RecLock("SX1",.F.)
		dbDelete()
		MsUnlock()
	EndIf
EndIf

AjustaSx1("FIN140",aPergs)

//Ajuste do SX3
dbSelectArea("SX3")
dbSetOrder(2)

If dbSeek("E2_VALOR")
	Reclock("SX3")
	Replace X3_PICTURE With "@E 999,999,999,999,999.99"
	MsUnlock()
Endif

Return
                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR770   ºAutor  ³Microsiga           º Data ³  08/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que montara o arquivo temporario para impressao     º±±
±±º          ³ do relatorio com visao gerencial financeira                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRVisaoGer(nDispon, cArqTmp, oReport, nMoeda,nDecs)
//Local oSection1 := oReport:Section(1) 
Local dDataAnt      
Local dDataAte
Local aCampos		:= {		{"CODDESC   ","C",30 ,0},;
								{"RECEBIDOS ","N",17,2},;
								{"PAGOS     ","N",17,2},;
								{"DISPON","N",17,2},;
								{"DATAAN","D",8,0},;
								{"ORDEM","C",17,0}}

Local nMoedaBco	:=	1
Local nI 			:= 0
Local cOrder      := ""
Local cFilUser          
Local cQueryVis  
Local cSuperior 
Local cIdenti	 
Local nCont      
Local nTotRec	:= 0
Local nTotPago  := 0
Local nTotDisp	:= 0
Local cData         
Local nRec        
Local nRecno   
Local cRecPagAntSE1
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI()

cIndex		:= "a"+Substr(CriaTrab( NIL, .f. ),2,7)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo tempor rio das movimentacoes.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTmp	:= CriaTrab(aCampos)
dbUseArea(.T.,,cArqTmp,"cArqTmp",if(.F. .OR. .F.,!.F., NIL),.F.)

#IFNDEF TOP
	IndRegua ("cArqTmp",cArqTmp,"DtoS(DATAAN)",,,STR0013 )  //"Selecionando Registros..."
	dbSetIndex(cArqTmp+ordBagExt())
#ELSE
	IndRegua ("cArqTmp",cArqTmp,"DATAAN",,,STR0013 )  //"Selecionando Registros..."
#ENDIF
dbSetOrder(1)

dDataAnt := dDataBase
dDataAte := dDataBase + MV_PAR01 //Data final      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Query para buscar a visão gerencial escolhida no parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cQueryVis := " SELECT 0 as FJ3_REC, 0 AS FJ3_PAGO, 0 AS FJ3_DISP , FJ3.* "
cQueryVis += " FROM " + RetSqlName("FJ3") + " FJ3 "
cQueryVis += " WHERE FJ3_CODPLA = '" + MV_PAR20 + "' "
cQueryVis += " AND FJ3.D_E_L_E_T_ <> '*' "  
cQueryVis += " ORDER BY FJ3_CODPLA, FJ3_ORDEM "

cQueryVis := ChangeQuery(cQueryVis)

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryVis), 'TRB', .T., .T.)  
If lPrjCni
	TcSetField("TRB","FJ3_REC","N",17,2)
	TcSetField("TRB","FJ3_PAGO","N",17,2)
	TcSetField("TRB","FJ3_DISP","N",17,2)
EndIf
dbSelectArea("TRB")

IF FILE("TRB4.DBF")
   FErase("TRB4.DBF")
ENDIF
COPY TO TRB4.DBF    

dbUseArea(.T.,,"TRB4.DBF","TRB4") 

If (mv_par06 == 1)	 // Considera titulos em atraso

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da SE2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄ
	cOrdSE2 := SqlOrder(SE2->(Indexkey()))
	cRecPagAnt := FormatIn( MVPAGANT, "/" )
	aStru := SE2->(DbStruct())
	cQuery := ""
	aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
	cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE2 "
	cQuery += " FROM " + RetSqlName("SE2")
	If mv_par03 == 1
		cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
	Else
		If lGestao
			If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
				cQuery += " WHERE SUBSTR(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
			Else
				cQuery += " WHERE SUBSTRING(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
			EndIf
		Else
			cQuery += " WHERE E2_FILIAL between ' ' AND 'zz'"
		EndIf
	Endif
	cQuery += " AND E2_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
	cQuery += " AND E2_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
	cQuery += " AND E2_VENCREA <= '" + Dtos(dDataBase-1) +"'"
	If cPaisLoc=="BRA"
		cQuery += " AND E2_TIPO NOT IN " + cRecPagAnt
	EndIf
	If mv_par11 == 2
		cQuery += " AND E2_SALDO > 0 "
	Endif
	If mv_par12 == 2
		cQuery += " AND E2_MOEDA = " + Str(nMoeda,2)
	Endif
	cQuery += " AND E2_FLUXO <> 'N'"
	//Considerar ou nao titulos com emissao posterior a database
	If mv_par14 == 2
		cQuery += " AND E2_EMISSAO <= '"+Dtos(dDataBase) +"'"
	Endif
	cQuery += " AND D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY " + cOrdSE2  
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB2",.T.,.T.)
	aEval(aStru, {|e| If(e[2]!= "C", TCSetField("TRB2", e[1], e[2],e[3],e[4]),Nil)})
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄø
	//³Query da SE1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄ
	cRecPagAntSE1 := FormatIn( MVRECANT + "/" + MVIRF, "/" )
	cOrdSE1 := SqlOrder(SE1->(Indexkey()))
	aStruSE1 := SE1->(DbStruct())
	cQuerySE1 := ""
	aEval(aStruSE1,{|x| cQuerySE1 += ","+AllTrim(x[1])})
	cQuerySE1 := "SELECT  " +SubStr(cQuerySE1,2) + ", R_E_C_N_O_ RECNOSE1 "
	cQuerySE1 += " FROM " + RetSqlName("SE1")
	If mv_par03 == 1
		cQuerySE1 += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
	Else
		If lGestao
			If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
				cQuery += " WHERE SUBSTR(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
			Else
				cQuery += " WHERE SUBSTRING(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
			EndIf
		Else
			cQuery += " WHERE E1_FILIAL between ' ' AND 'zz'"
		EndIf
	Endif
	cQuerySE1 += " AND E1_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
	cQuerySE1 += " AND E1_MOEDA IN " + StrTran(FormatIn(AllTrim(mv_par08),,1),"'","")
	cQuerySE1 += " AND (E1_VENCREA <= '" + Dtos(dDataBase-1) +"')"
	If  cPaisLoc=="BRA"
		cQuerySE1 += " AND E1_TIPO NOT IN " + cRecPagAntSE1
	EndIf
	cQuerySE1 += " AND E1_SITUACA NOT IN ('2','7')"
	If mv_par11 == 2
		cQuerySE1 += " AND E1_SALDO > 0 "
	Endif
	If mv_par12 == 2
		cQuerySE1 += " AND E1_MOEDA = " + Str(nMoeda,2)
	Endif
	cQuerySE1 += " AND E1_FLUXO <> 'N'"
	//Considerar ou nao titulos com emissao posterior a database
	If mv_par14 == 2
		cQuerySE1 += " AND E1_EMISSAO <= '"+Dtos(dDataBase) +"'"
	Endif

	If mv_par23 == 2
		cQuery += " AND NOT ( E1_CLIENTE='28285' AND E1_TIPO='PR') "
	Endif

	cQuerySE1 += " AND D_E_L_E_T_ = ' '"
	
	cQuerySE1 += " ORDER BY " + cOrdSE1
	
	cQuerySE1 := ChangeQuery(cQuerySE1)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuerySE1),"TRB3",.T.,.T.)
	aEval(aStruSE1, {|e| If(e[2]!= "C", TCSetField("TRB3", e[1], e[2],e[3],e[4]),Nil)})

	
	dbSelectArea("TRB4")
	dbGoTop()
	        
   	dbSelectArea("TRB2")  
   //	COPY TO "TRB2.TXT" SDF   
	dbGoTop()
	
	dbSelectArea("TRB3")
  //	COPY TO "TRB3.TXT" SDF
	dbGoTop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento de recebidos, pagos e DISPON de Titulos vencidos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While (TRB4->(!EOF()))
	    
	    // Se for analitica -  busco por naturezas
		If (!Empty(TRB4->FJ3_SEDINI) .And. !Empty(TRB4->FJ3_SEDFIM))  
			
			Do While (TRB2->(!EOF()))
			
				nSaldo := 0
			
			    //Confere a natureza do registro SE5 E se a data eh a do dia processado
				If ((AllTrim(TRB2->E2_NATUREZ) >= AllTrim(TRB4->FJ3_SEDINI) .And. AllTrim(TRB2->E2_NATUREZ) <= AllTrim(TRB4->FJ3_SEDFIM)) /*.And. TRB2->E2_VENCREA == dDataAnt*/)
					
					//Descobrir qual o valor real do titulo
					If mv_par11 == 1
						nSaldo:=SaldoTit(TRB2->E2_PREFIXO,TRB2->E2_NUM,TRB2->E2_PARCELA,TRB2->E2_TIPO,TRB2->E2_NATUREZA,"P",TRB2->E2_FORNECE,mv_par02,TRB2->E2_VENCREA,dDataBase,TRB2->E2_LOJA,,If(cPaisLoc=="BRA",TRB2->E2_TXMOEDA,0), mv_par17)
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(TRB2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldo:=xMoeda((TRB2->E2_SALDO+TRB2->E2_SDACRES-TRB2->E2_SDDECRE),TRB2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",TRB2->E2_TXMOEDA,0))
					EndIf
		             
					//Soma na propria linha da Entidade o valor correto do titulo
					If cPaisLoc<>"BRA"
				    	If TRB2->E2_TIPO $ MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							RecLock("TRB4",.F.)
					   	   		TRB4->FJ3_PAGO -= nSaldo
							MsUnLock() 
						Else
							RecLock("TRB4",.F.)
					   	   		TRB4->FJ3_PAGO += nSaldo
							MsUnLock()
						Endif
		     		Else
		            
						If TRB2->E2_TIPO $ MVABATIM .or. TRB2->E2_TIPO $ MV_CPNEG
							RecLock("TRB4",.F.)
					   	   		TRB4->FJ3_PAGO -= nSaldo
							MsUnLock()
						Else
							RecLock("TRB4",.F.)
					   	   		TRB4->FJ3_PAGO += nSaldo
							MsUnLock()
						Endif
					EndIf
					
					cSuperior := TRB4->FJ3_CTASUP // Conta Superior
					cIdenti	  := TRB4->FJ3_IDENT // Somar ou Subtrair
					nCont     := TRB4->(Recno())
	
					//Procurar nas superiores e somar ou subtrair
					Do While (!Empty(cSuperior)) 
					                        
						//Somar ou Subtrair conforme campo FJ3_IDENTI
						If (cSuperior == TRB4->FJ3_CONTAG)
							If (cIdenti == '1')
							   	RecLock("TRB4",.F.)
								   	TRB4->FJ3_PAGO += nSaldo
							  	MsUnLock()
							Else
							   	RecLock("TRB4",.F.)
								  	TRB4->FJ3_PAGO -= nSaldo
							   	MsUnLock()
							EndIf
						EndIf 
						
						cSuperior := TRB4->FJ3_CTASUP
						TRB4->(dbSkip(-1))
					EndDo
					
					TRB4->(dbGoto(nCont))// Posiciona no ultimo registro
	
				EndIf
				
				TRB2->(dbSkip())
			EndDo 
			
			//Contas a receber
			Do While (TRB3->(!EOF()))
			
				nSaldo := 0
			
			    //Confere a natureza do registro SE5 E se a data eh a do dia processado
				If ((AllTrim(TRB3->E1_NATUREZ) >= AllTrim(TRB4->FJ3_SEDINI) .And. AllTrim(TRB3->E1_NATUREZ) <= AllTrim(TRB4->FJ3_SEDFIM)))
					
					If mv_par11 == 1
						nSaldo := SaldoTit(TRB3->E1_PREFIXO,TRB3->E1_NUM,TRB3->E1_PARCELA,TRB3->E1_TIPO,TRB3->E1_NATUREZA,"R",TRB3->E1_CLIENTE,mv_par02,TRB3->E1_VENCREA,dDataBase,TRB3->E1_LOJA,,If(cPaisLoc=="BRA",TRB3->E1_TXMOEDA,0), mv_par17)
		                
		 				IF cPaisLoc == "BRA" .And. GetMv("MV_BR10925")== "1" .and. TRB3->E1_TIPO $ "PIS|COF|CSL" .and. TRB3->E1_BAIXA <= dDatabase // Quando o parametro MV_BR10925 estiver igual a 1 - Baixa
							nSaldo -= TRB3->E1_VALOR
						Endif
										
						IF TRB3->E1_TIPO $ MVABATIM .AND. TRB3->E1_BAIXA <= dDatabase  //Quando se trata de impostos (abatimento) o saldotit não funciona corretamente por nao tratar tais movimentos de baixa.
							nSaldo -= TRB3->E1_VALOR
						Endif
		
						IF TRB3->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
							nSaldo -= SomaAbat(TRB3->E1_PREFIXO,TRB3->E1_NUM,TRB3->E1_PARCELA,"R",mv_par02,,TRB3->E1_CLIENTE,TRB3->E1_LOJA,,TRB3->E1_EMISSAO)
						Endif
		
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(TRB3->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldo   := xMoeda((TRB3->E1_SALDO+TRB3->E1_SDACRES-TRB3->E1_SDDECRE),TRB3->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",TRB3->E1_TXMOEDA,0))
		
						IF TRB3->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
							nSaldo -= SomaAbat(TRB3->E1_PREFIXO,TRB3->E1_NUM,TRB3->E1_PARCELA,"R",mv_par02,,TRB3->E1_CLIENTE,TRB3->E1_LOJA,,TRB3->E1_EMISSAO)
						Endif
					Endif
	
					// Se titulo do Template GEM
					If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
						If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
							SE1->E1_VALOR == nSaldo //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
							nSaldo += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
						EndIf
					EndIf
		
					If TRB3->E1_SALDO > 0
						If cPaisLoc<>"BRA"
							IF Alltrim(TRB3->E1_TIPO) $  MV_CRNEG+"/"+MV_CPNEG+"/"+MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM+"/"+MVRECANT+"/"+MVPAGANT
							    RecLock("TRB4",.F.)
					   	   			TRB4->FJ3_REC -= nSaldo
								MsUnLock()
							Else
								RecLock("TRB4",.F.)
					   	   			TRB4->FJ3_REC += nSaldo
								MsUnLock()
							EndIf
						Else
							IF TRB3->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
								RecLock("TRB4",.F.)
					   	   			TRB4->FJ3_REC -= nSaldo
								MsUnLock()
							Else
								RecLock("TRB4",.F.)
					   	   			TRB4->FJ3_REC += nSaldo
								MsUnLock()
							EndIf
						EndIf
					Endif          
					
					cSuperior := TRB4->FJ3_CTASUP // Conta Superior
					cIdenti	  := TRB4->FJ3_IDENT // Somar ou Subtrair
					nCont     := TRB4->(Recno())
	
					//Procurar nas superiores e somar ou subtrair
					Do While (!Empty(cSuperior)) 
					                        
						//Somar ou Subtrair conforme campo FJ3_IDENTI
						If (cSuperior == TRB4->FJ3_CONTAG)
							If (cIdenti == '1')
							   	RecLock("TRB4",.F.)
								   	TRB4->FJ3_REC += nSaldo
							  	MsUnLock()
							Else
							   	RecLock("TRB4",.F.)
								  	TRB4->FJ3_REC -= nSaldo
							   	MsUnLock()
							EndIf
						EndIf 
						
						cSuperior := TRB4->FJ3_CTASUP
						TRB4->(dbSkip(-1))
					EndDo
					
					TRB4->(dbGoto(nCont))// Posiciona no ultimo registro
	
				EndIf
				
				TRB3->(dbSkip())
			EndDo
			
		EndIf		
		
	    TRB4->(dbSkip())	     
	    
	   If !(TRB4->(EOF()))
	    	If (TRB2->(EOF()))
	       		TRB2->(dbGoTop()) //Inicia o arquivo de SE2 novamente pois o arquivo de visao nao esta no fim
	     	EndIf
	     	
	       	If (TRB3->(EOF()))
	       		TRB3->(dbGoTop()) //Inicia o arquivo de SE1 novamente pois o arquivo de visao nao esta no fim
	       	EndIf	
	    EndIf
	
	EndDo
	
	    
    dbSelectArea("TRB4")
    TRB4->(dbGoTop()) 
       		
       		//Calcular o DISPON de todas as contas (Recebido - Pago)
   	Do While (TRB4->(!EOF()))
    		
       	RecLock("TRB4",.F.)
    	   	TRB4->FJ3_DISP = TRB4->FJ3_REC - TRB4->FJ3_PAGO
    	   	//Com saldo bancario
    	   	TRB4->FJ3_DISP += nDispon
      	MsUnLock()
    		
    	TRB4->(dbSkip())
    EndDo
	    	    
    TRB4->(dbGoTop())
	    	
    	//Calculo das formulas digitadas pelo usuario
   	Do While (TRB4->(!EOF()))  
    	
    	If (!Empty(TRB4->FJ3_SEDINI) .And. !Empty(TRB4->FJ3_SEDFIM)) //Soh entra nas analiticas  
		    	
	    	CNICalc140() 
	    EndIf
	    	
	   	TRB4->(dbSkip()) 
	EndDo
	    	    
   	TRB4->(dbGoTop())
	    		 	
   	Do While (TRB4->(!EOF())) 
    	// Soh imprimir se a linha estiver como SIM no VISENT
       	If (TRB4->FJ3_VISENT == '1')
	    		// Incluir no arquivo de trabalho para impressão na tela
    	   	RecLock("cArqTmp",.T.)
    			CARQTMP->CODDESC    := "00/00/0000"+" "+Space(TRB4->FJ3_COLUNA)+TRB4->FJ3_DESCCG
	   			CARQTMP->RECEBIDOS  := TRB4->FJ3_REC
	   			CARQTMP->PAGOS      := TRB4->FJ3_PAGO
	   			CARQTMP->DISPON 	:= TRB4->FJ3_DISP   
	   			CARQTMP->DATAAN 	:= dDataAnt
	   			CARQTMP->ORDEM 		:= TRB4->FJ3_ORDEM
       		MsUnLock()
       	EndIf  
    		
   		RecLock("TRB4",.F.)	
    		//Inicializo os campos utilizados
    		TRB4->FJ3_REC  := 0 
   			TRB4->FJ3_PAGO := 0
   			TRB4->FJ3_DISP := 0 
   		MsUnLock()
    		
    	TRB4->(dbSkip())
   	EndDo
    		
 	TRB4->(dbGoTop())// Comecar de novo
	     
	
	dbSelectArea("FJ3")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("cArqTmp")
	dbSetOrder(1)
	dbGoTop()  
	
	//Soma o Total Geral(Recebido, pago e DISPON)
	Do While (CARQTMP->(!EOF()))
	
		nTotRec  := 0
		nTotPago := 0
		nTotDisp := 0
	
	   	cData := SubStr(CARQTMP->CODDESC,1,10) 
	   	nRec := CARQTMP->(Recno())
	
		Do While(cData == SubStr(CARQTMP->CODDESC,1,10))
		
			If FJ3->(dbSeek(xFilial("FJ3")+MV_PAR20+AllTrim(CARQTMP->ORDEM))) 
				//Se nao tiver entidade superior deve ser somada
				If (Empty(FJ3->FJ3_CTASUP) .And. FJ3->FJ3_TOTVIS == '2')
					//Se for debito
				 //	If(FJ3->FJ3_NORMAL == '1')
						nTotRec  += CARQTMP->RECEBIDOS
						nTotPago += CARQTMP->PAGOS
						nTotDisp += CARQTMP->DISPON
				  /*	Else //Se for credito
						nTotRec  += (CARQTMP->RECEBIDOS * -1)
						nTotPago += (CARQTMP->PAGOS * -1)
						nTotDisp += (CARQTMP->DISPON * -1)
					EndIf */
				EndIf
			EndIf 
			
			CARQTMP->(dbSkip())
		End
		
		CARQTMP->(dbGoto(nRec))//Volta para o primeiro registro da data selecionada 
		cData := SubStr(CARQTMP->CODDESC,1,10)
		
		Do While(cData == SubStr(CARQTMP->CODDESC,1,10))
		   
			If FJ3->(dbSeek(xFilial("FJ3")+MV_PAR20+AllTrim(CARQTMP->ORDEM))) 
				If (Empty(FJ3->FJ3_CTASUP) .And. FJ3->FJ3_TOTVIS == '1') // Totaliza na entidade totalizadora por data
					RecLock("cArqTmp",.F.)
						CARQTMP->RECEBIDOS := nTotRec
						CARQTMP->PAGOS := nTotPago
						CARQTMP->DISPON := nTotDisp
					MsUnLock() 
				EndIf
			EndIf
			
			CARQTMP->(dbSkip())
		EndDo
	EndDo
	
EndIf
	
	dbSelectArea("SE1")//Receber 
	dbGoTop()

	dbSelectArea("SE2")//Pagar
	dbGoTop()
	
	dbSelectArea("TRB4")
	dbGoTop()

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento de recebidos, pagos e DISPON de Titulos que irão vencer   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While (dDataAnt <= dDataAte)
	    
	    // Se for analitica -  busco por naturezas
		If (!Empty(TRB4->FJ3_SEDINI) .And. !Empty(TRB4->FJ3_SEDFIM))  
			
			Do While (SE2->(!EOF()))
			
				nSaldo := 0
				
				IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilSE2
					Exit
				EndIF
				
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= dDataBase,.t.)
					SE2->(dbSkip())
					Loop
				End
				
		        If mv_par12 = 2
		           If SE2->E2_MOEDA != nMoeda   
		              SE2->(dbSkip())
		              Loop
		           EndIf
		        EndIf 
		        
				
			    //Confere a natureza do registro SE5 E se a data eh a do dia processado
				If ((AllTrim(SE2->E2_NATUREZ) >= AllTrim(TRB4->FJ3_SEDINI) .And. AllTrim(SE2->E2_NATUREZ) <= AllTrim(TRB4->FJ3_SEDFIM)) .And. SE2->E2_VENCREA == dDataAnt)
					
					nSaldup := 0
					
					If SE2->E2_BAIXA > dDataBase .And. mv_par11 == 1
						nSaldup:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldup:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
					End
					
					IF mv_par13 == 2 .And. SE2->E2_TIPO $ MVABATIM
						SE2->(dbSkip())
						Loop
					End
					If SE2->E2_TIPO $ MVPAGANT
						SE2->(dbSkip())
						Loop
					Endif
					
					IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
						SE2->(dbSkip())
						Loop
					EndIF
					
					If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ mv_par08 )
						SE2->(dbSkip())
						Loop
					End
					
					If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMISSAO > dDataBase .and. mv_par14 == 2)
						SE2->(dbSkip())
						Loop
					End 
					
					nAbatim := 0
					If mv_par13 == 2
			
						//Quando considerar Titulos com emissao futura, eh necessario
						//colocar-se a database para o futuro de forma que a Somaabat()
						//considere os titulos de abatimento
						If mv_par14 == 1
							dOldData := dDataBase
							dDataBase := CTOD("31/12/40")
						Endif
			
						nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par02,,SE2->E2_FORNECE,SE2->E2_LOJA)
			
						If mv_par14 == 1
							dDataBase := dOldData
						Endif
			
					Endif
						
					nSaldup -= nAbatim
                    
    				RecLock("TRB4",.F.)
						IF cPaisLoc <> "BRA" .And. E2_TIPO $ MVPAGANT+"/"+MV_CPNEG
							TRB4->FJ3_PAGO += (nSalDup * -1)
						Else
							TRB4->FJ3_PAGO += nSalDup
						Endif 
					MsUnLock()
								
					cSuperior := TRB4->FJ3_CTASUP // Conta Superior
					cIdenti	  := TRB4->FJ3_IDENT // Somar ou Subtrair
					nCont     := TRB4->(Recno())
	
					//Procurar nas superiores e somar ou subtrair
					Do While (!Empty(cSuperior)) 
					                        
						//Somar ou Subtrair conforme campo FJ3_IDENTI
						If (cSuperior == TRB4->FJ3_CONTAG)
							If (cIdenti == '1')
							   	RecLock("TRB4",.F.)
								   	TRB4->FJ3_PAGO += nSalDup
							  	MsUnLock()
							Else
							   	RecLock("TRB4",.F.)
								  	TRB4->FJ3_PAGO -= nSalDup
							   	MsUnLock()
							EndIf
						EndIf 
						
						cSuperior := TRB4->FJ3_CTASUP
						TRB4->(dbSkip(-1))
					EndDo
					
					TRB4->(dbGoto(nCont))// Posiciona no ultimo registro
	
				EndIf
				
				SE2->(dbSkip())
			EndDo 
			
			//Contas a receber
			Do While (SE1->(!EOF()))
			
				nSaldo := 0 		
				
				IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilSE1
					Exit
				EndIF
				
				If SE1->E1_TIPO $ MVRECANT
					SE1->(dbSkip())
					Loop
				Endif
				
				IF SE1->E1_PREFIXO < mv_par09 .or. SE1->E1_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE1->(dbSkip())
					Loop
				EndIF
				
				If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ mv_par08 )
					SE1->(dbSkip())
					Loop
				EndIf
				
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > dDatabase .and. mv_par14 == 2)
					SE1->(dbSkip())
					Loop
				EndIf

				If mv_par23==2 .and. Alltrim(SE1->E1_CLIENTE)=="28285" .AND. E1_TIPO="PR"
					dbSkip()
					Loop
				EndIf
					
				IF ( SE1->E1_SALDO = 0 .and. IIF( mv_par11 == 1, SE1->E1_BAIXA <= dDataBase, .T. )  ) .or. SE1->E1_SITUACA $ "27"
					SE1->(dbSkip())
					Loop
				EndIF
			
				IF mv_par13 == 2 .And. SE1->E1_TIPO $ MVABATIM
					SE1->(dbSkip())
					Loop
				EndIf 
		        If mv_par12 = 2
		           If SE1->E1_MOEDA != nMoeda   
		              SE1->(dbSkip())
		              Loop
		           EndIf
		        EndIf 
		        
		        nSaldup := 0
			
			    //Confere a natureza do registro SE5 E se a data eh a do dia processado
				If ((AllTrim(SE1->E1_NATUREZ) >= AllTrim(TRB4->FJ3_SEDINI) .And. AllTrim(SE1->E1_NATUREZ) <= AllTrim(TRB4->FJ3_SEDFIM)) .And. SE1->E1_VENCREA == dDataAnt)
					
					If mv_par11 == 1
						nSaldup := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
					Else
						// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
						lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
						nSaldup  := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,If(lTxMoeda,SE1->E1_VENCREA,dDataBase),nDecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
					End
		
					// Se titulo do Template GEM
					If HasTemplate("LOT") .And. SE1->(FieldPos("E1_NCONTR")) > 0 .And. !Empty(SE1->E1_NCONTR)
						If SE1->E1_VALOR == SE1->E1_SALDO .Or.;
							SE1->E1_VALOR == nSaldup //o titulo pode estar quitado(e1_saldo=0) mas valor em datas retroativas nao, portanto devera somar o valor do gem
							nSaldup += CMDtPrc(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_VENCREA,SE1->E1_VENCREA)[2]
						EndIf
					EndIf
		
					nAbatim := 0 
					If mv_par13 == 2
						If mv_par14 == 1
							dOldData := dDataBase
							dDataBase := CTOD("31/12/40")
						Endif
		
						nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par02,,SE1->E1_CLIENTE,SE1->E1_LOJA)
		
						If mv_par14 == 1
							dDataBase := dOldData
						Endif
		
					Endif	
					nSalDup -= nAbatim
					
					RecLock("TRB4",.F.)
						TRB4->FJ3_REC += nSalDup
					MsUnLock()          
					
					cSuperior := TRB4->FJ3_CTASUP // Conta Superior
					cIdenti	  := TRB4->FJ3_IDENT // Somar ou Subtrair
					nCont     := TRB4->(Recno())
	
					//Procurar nas superiores e somar ou subtrair
					Do While (!Empty(cSuperior)) 
					                        
						//Somar ou Subtrair conforme campo FJ3_IDENTI
						If (cSuperior == TRB4->FJ3_CONTAG)
							If (cIdenti == '1')
							   	RecLock("TRB4",.F.)
								   	TRB4->FJ3_REC += nSalDup
							  	MsUnLock()
							Else
							   	RecLock("TRB4",.F.)
								  	TRB4->FJ3_REC -= nSalDup
							   	MsUnLock()
							EndIf
						EndIf 
						
						cSuperior := TRB4->FJ3_CTASUP
						TRB4->(dbSkip(-1))
					EndDo
					
					TRB4->(dbGoto(nCont))// Posiciona no ultimo registro
	
				EndIf
				
				SE1->(dbSkip())
			EndDo
			
		EndIf		
		
	    TRB4->(dbSkip())
	    
	    If (TRB4->(EOF()))
	     
	    	dbSelectArea("TRB4")
	    	If (dDataAnt <= dDataAte)
	       		TRB4->(dbGoTop()) 
	       		
	       		//Calcular o DISPON de todas as contas (Recebido - Pago)
	    		Do While (TRB4->(!EOF()))
		    		
		    	   	RecLock("TRB4",.F.)
		    		   	TRB4->FJ3_DISP = TRB4->FJ3_REC - TRB4->FJ3_PAGO
		    		   	//Com saldo bancario
		    		   	   TRB4->FJ3_DISP += nDispon
		    	  	MsUnLock()
		    		
		    		TRB4->(dbSkip())
		    	EndDo
		    	    
		    	TRB4->(dbGoTop())
		    	
		    	//Calculo das formulas digitadas pelo usuario
		    	Do While (TRB4->(!EOF()))  
		    	
		    		If (!Empty(TRB4->FJ3_SEDINI) .And. !Empty(TRB4->FJ3_SEDFIM)) //Soh entra nas analiticas  
				    	
				    	CNICalc140() 
				    EndIf
			    	
			    	TRB4->(dbSkip()) 
			    EndDo
		    	    
		    	TRB4->(dbGoTop())
		    		 	
		    	Do While (TRB4->(!EOF())) 
		    	
	    			// Soh imprimir se a linha estiver como SIM no VISENT
	    	   		If (TRB4->FJ3_VISENT == '1')
			    		// Incluir no arquivo de trabalho para impressão na tela
			    	   	RecLock("cArqTmp",.T.)
			    			CARQTMP->CODDESC    := DTOC(dDataAnt)+" "+Space(TRB4->FJ3_COLUNA)+TRB4->FJ3_DESCCG
			    			CARQTMP->RECEBIDOS  := TRB4->FJ3_REC
			    			CARQTMP->PAGOS      := TRB4->FJ3_PAGO
			    			CARQTMP->DISPON 	:= TRB4->FJ3_DISP   
			    			CARQTMP->DATAAN 	:= dDataAnt//DTOC(dDataAnt)
			    			CARQTMP->ORDEM 		:= TRB4->FJ3_ORDEM
		    	   		MsUnLock()
		    	   	EndIf  
		    		
		    		RecLock("TRB4",.F.)	
		    			//Inicializo os campos utilizados
		    			TRB4->FJ3_REC  := 0 
		    			TRB4->FJ3_PAGO := 0
		    			TRB4->FJ3_DISP := 0 
		    		MsUnLock()
		    		
		    		TRB4->(dbSkip())
	    		EndDo
	    		
	    		TRB4->(dbGoTop())// Comecar de novo 
	    		SE2->(dbGoTop())
	    	EndIf 
	    	
	    	dDataAnt := dDataAnt + 1//soma 1 dia na data anterior
	    Else
	    	If (SE2->(EOF()))
	       		SE2->(dbGoTop()) //Inicia o arquivo de SE2 novamente pois o arquivo de visao nao esta no fim
	     	EndIf
	     	
	       	If (SE1->(EOF()))
	       		SE1->(dbGoTop()) //Inicia o arquivo de SE2 novamente pois o arquivo de visao nao esta no fim
	       	EndIf	
	    EndIf
	
	EndDo 
	
	dbSelectArea("FJ3")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("cArqTmp")
	dbSetOrder(1)
	dbGoTop()  
	
	//Soma o Total Geral(Recebido, pago e DISPON)
	Do While (CARQTMP->(!EOF()))
	
		nTotRec  := 0
		nTotPago := 0
		nTotDisp := 0
	
	   	cData := SubStr(CARQTMP->CODDESC,1,10) 
	   	nRec := CARQTMP->(Recno())
	
		Do While(cData == SubStr(CARQTMP->CODDESC,1,10))
		
			If FJ3->(dbSeek(xFilial("FJ3")+MV_PAR20+AllTrim(CARQTMP->ORDEM))) 
				//Se nao tiver entidade superior deve ser somada
				If (Empty(FJ3->FJ3_CTASUP) .And. FJ3->FJ3_TOTVIS == '2')
					//Se for debito
				  //	If(FJ3->FJ3_NORMAL == '1')
						nTotRec  += CARQTMP->RECEBIDOS
						nTotPago += CARQTMP->PAGOS
						nTotDisp += CARQTMP->DISPON
				 /*	Else //Se for credito
						nTotRec  += (CARQTMP->RECEBIDOS * -1)
						nTotPago += (CARQTMP->PAGOS * -1)
						nTotDisp += (CARQTMP->DISPON * -1)
					EndIf*/
				EndIf
			EndIf 
			
			CARQTMP->(dbSkip())
		EndDo 
		
		CARQTMP->(dbGoto(nRec))//Volta para o primeiro registro da data selecionada 
		cData := SubStr(CARQTMP->CODDESC,1,10)
		
		Do While(cData == SubStr(CARQTMP->CODDESC,1,10))
		   
			If FJ3->(dbSeek(xFilial("FJ3")+MV_PAR20+AllTrim(CARQTMP->ORDEM))) 
				If (Empty(FJ3->FJ3_CTASUP) .And. FJ3->FJ3_TOTVIS == '1') // Totaliza na entidade totalizadora por data
					RecLock("cArqTmp",.F.)
						CARQTMP->RECEBIDOS := nTotRec
						CARQTMP->PAGOS := nTotPago
						CARQTMP->DISPON := nTotDisp
					MsUnLock() 
				EndIf
			EndIf
			
			CARQTMP->(dbSkip())
		EndDo
	EndDo
	  

	
	TRB->(dbCloseArea())   
	
	If (mv_par06 == 1)
		TRB2->(dbCloseArea()) 
		TRB3->(dbCloseArea())
	EndIf
	
	TRB4->(dbCloseArea())  
	 
	
Return        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR770   ºAutor  ³Microsiga           º Data ³  08/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula saldo com base na formula digitada                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CNICalc140 ()
Local cSuperior
Local cIdent
Local nCont
Local nFator

cSuperior := TRB4->FJ3_CTASUP // Conta Superior
cIdenti	  := TRB4->FJ3_IDENT // Somar ou Subtrair
nCont     := TRB4->(Recno())

//Procurar nas superiores e somar ou subtrair
Do While (!Empty(cSuperior)) 
                        
	//Ralizar calculo com a formula digitada pelo usuario
	If (cSuperior == TRB4->FJ3_CONTAG)
			If (Left(TRB4->FJ3_FORMUL, 7) == "ROTINA=")
				nFator := &(Subs(TRB4->FJ3_FORMUL, 8)) 
				
				RecLock("TRB4",.F.)
					TRB4->FJ3_DISP *= nFator 
				MsUnLock() 
				
			ElseIf Left(TRB4->FJ3_FORMUL, 6) == "FATOR="
				nFator := &(Subs(TRB4->FJ3_FORMUL, 7))
				
				RecLock("TRB4",.F.)
					TRB4->FJ3_DISP *= nFator 
				MsUnLock()
				
			Elseif Left(TRB4->FJ3_FORMUL,6 ) == "SALDO="		
				nFator := &(Subs(TRB4->FJ3_FORMUL, 7))
				
				RecLock("TRB4",.F.)
					TRB4->FJ3_DISP := nFator 
				MsUnLock()			
				
		    EndIf	 		
	EndIf 
	
	cSuperior := TRB4->FJ3_CTASUP
	TRB4->(dbSkip(-1))
EndDo

TRB4->(dbGoto(nCont))// Posiciona no ultimo registro 

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDF140   ºAutor  ³Fabricio Cargnin    º Data ³  02/02/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criação arquivo temporário dos pedidos de vendas para       º±±
±±º          ³chamada na função fc020Compras                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fCriaTRBC7()
****************************

Local aCampos		:= {		{"DATAX","D",8 ,0},;
								{"PERIODO","N",5,0},;
								{"NUMERO","C",6,0},;
								{"EMISSAO","D",8,2},;
								{"CLIFOR","C",TamSX3("A2_COD")[1],0},;
								{"NOMCLIFOR","C",TamSX3("A2_NOME")[1],0},;
								{"ITEM","C",TamSX3("C7_ITEM")[1],0},;
								{"PRODUTO","C",TamSX3("C7_PRODUTO")[1],0},;
								{"CHAVE","C",15,0},;
								{"SALDO","N",TamSX3("C7_TOTAL")[1],TamSX3("C7_TOTAL")[2]},;
								{"VALPAGANT","N",TamSX3("C7_TOTAL")[1],TamSX3("C7_TOTAL")[2]},;
								{"TIPO","N",1,0}}


cIndex		:= "a"+Substr(CriaTrab( NIL, .f. ),2,7)
cArqTmp	:= CriaTrab(aCampos)

If Select("TMPC7") <> 0
	dbSelectArea("TMPC7")
	dbCloseArea("TMPC7")
Endif

dbUseArea(.T.,,cArqTmp,"TMPC7",if(.F. .OR. .F.,!.F., NIL),.F.)

IndRegua ("TMPC7",cArqTmp,"DTOS(DATAX)+NUMERO",,,"Selecionando Registros..." )  //"Selecionando Registros..."

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDF140   ºAutor  ³Fabricio Cargnin    º Data ³  02/07/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o ajuste das datas dos pedidos vencidos para o      º±±
±±º          ³primeiro período do relatório                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fAjustPeriodo()
*******************************
Local dData:=aPeriodo[1][1]

TMPC7->(DBGotop())

While TMPC7->DATAX<aPeriodo[1][1]
    Reclock("TMPC7",.F.)
	TMPC7->DATAX	:=aPeriodo[1][1]
	TMPC7->(MSUnlock())
	TMPC7->(DBGotop())
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDF140X  ºAutor  ³Fabricio Cargnin    º Data ³  11/30/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para ajuste das posições NIL do array                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fAjusteNil(aDados,aNum)/// 
***************************************
Local i,j
Local nNil
Default aNum:={0}

nTot:=len(aDados)
i:=1
While i<=nTot
   	nNil:=0
    For j:=1 to len(aDados[i])
        If aDados[i][j]==Nil
            If ascan(aNum,j)<>0  /// posiçoes numéricas do array
				aDados[i][j]:=0            
			Else
         		aDados[i][j]:=""
            Endif
            nNil++
        Endif
    Next j
    If nNil==len(aDados[i])
       aDel(aDados,i)
       aDados:=aSize(aDados,len(aDados)-1)
       nTot--
    Else
       i++
    Endif
End

Return aDados           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDF140X  ºAutor  ³Fabricio Cargnin    º Data ³  11/30/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exporta informações para o Excel                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function fFormatExc(aExcelCabP,aExcelP,cTitulo,targetDir,aPlan)
**********************************************************************
Local cSheet :="FLUXODECAIXA"
Local c,i
oExcel := FWMsExcelEx():New()

	
For i:=1 to len(aExcelCabP)
///For i:=1 to 2
	
	aExcelCab	:=aExcelCabP[i]
	aExcel		:=aExcelP[i]
	If len(aExcel)>0
		cSheet :=Alltrim(aPlan[i])
		cTitulo:="Tabela_"+Alltrim(aPlan[i])
		oExcel:AddworkSheet(cSheet)
		oExcel:AddTable (cSheet,cTitulo)
		
		For c:=1 to len(aExcelCab)
			If ValType(aExcel[1][c])=="C"
				nTipo:=1
				nAlin:=1
				lTotal:=.F.
			ElseIf ValType(aExcel[1][c])=="N"
				nTipo:=2
				nAlin:=3
				///		lTotal:=.T.
				lTotal:=.F.
			ElseIf ValType(aExcel[1][c])=="D"
				nTipo:=4
				nAlin:=2
				lTotal:=.F.
			Else
				nTipo:=1
				nAlin:=1
				lTotal:=.F.
			Endif
			oExcel:AddColumn(cSheet,cTitulo,aExcelCab[c],nAlin,nTipo,lTotal)
		Next c
		
		For c:=1 to len(aExcel)
			oExcel:SetLineBold(.F.)
			oExcel:AddRow(cSheet,cTitulo,aExcel[c])
		Next c
		
	Endif
Next i

oExcel:Activate()
oExcel:GetXMLFile("VEDF140X.xml")

CpyS2T("VEDF140X.xml", targetDir )

ShellExecute("Open", targetDir+"VEDF140X.xml","Excel", "C:\",1 )

Return   

/*
User Function TESTE()
Local oExcel := FWMsExcelEx():New()
oExcel:AddworkSheet("Teste - 1")
oExcel:AddTable ("Teste - 1","Titulo de teste 1")
oExcel:AddColumn("Teste - 1","Titulo de teste 1","Col1",1,1)
oExcel:AddColumn("Teste - 1","Titulo de teste 1","Col2",2,2)
oExcel:AddColumn("Teste - 1","Titulo de teste 1","Col3",3,3)
oExcel:AddColumn("Teste - 1","Titulo de teste 1","Col4",1,1)
oExcel:SetCelBold(.T.)
oExcel:SetCelFont('Arial')
oExcel:SetCelItalic(.T.)
oExcel:SetCelUnderLine(.T.)
oExcel:SetCelSizeFont(10)

oExcel:AddRow("Teste - 1","Titulo de teste 1",{11,12,13,14},{1,3})

oExcel:SetCelBold(.T.)
oExcel:SetCelFont('Arial')
oExcel:SetCelItalic(.T.)
oExcel:SetCelUnderLine(.T.)
oExcel:SetCelSizeFont(15)
oExcel:SetCelFrColor("#FFFFFF")
oExcel:SetCelBgColor("#000666")

oExcel:AddRow("Teste - 1","Titulo de teste 1",{21,22,23,24},{1})
oExcel:SetCelBold(.T.)
oExcel:SetCelFont('Courier New')
oExcel:SetCelItalic(.F.)
oExcel:SetCelUnderLine(.T.)
oExcel:SetCelSizeFont(10)
oExcel:SetCelFrColor("#FFFFFF") 
oExcel:SetCelBgColor("#000333")
oExcel:AddRow("Teste - 1","Titulo de teste 1",{31,32,33,34},{2,4})

oExcel:SetCelBold(.T.)
oExcel:SetCelFont('Line Draw')
oExcel:SetCelItalic(.F.)
oExcel:SetCelUnderLine(.F.)
oExcel:SetCelSizeFont(12)
oExcel:SetCelFrColor("#FFFFFF")
oExcel:SetCelBgColor("#D7BCFB")


oExcel:AddRow("Teste - 1","Titulo de teste 1",{41,42,43,44},{3})
oExcel:AddworkSheet("Teste - 2")
oExcel:AddTable("Teste - 2","Titulo de teste 1")
oExcel:AddColumn("Teste - 2","Titulo de teste 1","Col1",1)
oExcel:AddColumn("Teste - 2","Titulo de teste 1","Col2",2)
oExcel:AddColumn("Teste - 2","Titulo de teste 1","Col3",3)
oExcel:AddColumn("Teste - 2","Titulo de teste 1","Col4",1)
oExcel:AddRow("Teste - 2","Titulo de teste 1",{11,12,13,stod("20121212")})
oExcel:AddRow("Teste - 2","Titulo de teste 1",{21,22,23,stod("20121212")})
oExcel:AddRow("Teste - 2","Titulo de teste 1",{31,32,33,stod("20121212")})
oExcel:AddRow("Teste - 2","Titulo de teste 1",{41,42,43,stod("20121212")})
oExcel:AddRow("Teste - 2","Titulo de teste 1",{51,52,53,stod("20121212")})
oExcel:Activate()
oExcel:GetXMLFile("TESTE.xml")
Return
*/