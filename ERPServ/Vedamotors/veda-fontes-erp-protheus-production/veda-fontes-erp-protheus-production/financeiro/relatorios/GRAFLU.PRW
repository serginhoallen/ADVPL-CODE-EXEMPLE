#include "FINR140.CH"
#Include "PROTHEUS.Ch"
#INCLUDE "fwcommand.ch"
#include "topconn.ch"

// Posi็๕es do aDados2.
#DEFINE DT_VENC		1
#DEFINE PREFIXO		2
#DEFINE TITUL		3
#DEFINE TIPO		4
#DEFINE EMISSAO		5
#DEFINE FORNEC		6
#DEFINE LOJA		7
#DEFINE DESC_TOTAL	8
#DEFINE NOM_FORNEC	9
#DEFINE HISTORICO	10
#DEFINE VL_ORIG		11
#DEFINE VL_PAG		12
#DEFINE VL_REC		13
#DEFINE VL_DIS		14
#DEFINE TAXA		15
#DEFINE NATUREZA	16
#DEFINE TAM_DADOS2	16  // Sempre deixar com a quantidade de posi็๕es no aDados2.

Static _oFINR1401
Static _oFINR1402

Static lFWCodFil  := .T.
Static nTamFilial := IIf(lFWCodFil, FWGETTAMFILIAL, 2)
Static lGestao    := (nTamFilial > 2)
Static cPerg      := "GRAFLU"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณ FINR140	ณ Autor ณ Daniel Tadashi Batori ณ Data ณ 12.09.06 			ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Fluxo de Caixa Analitico												ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ FINR140(void)														ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user Function GRAFLU(cEmpresa)
	
	Local AbriAmb:=.F.
	
	Conout("Entrada GRAFLU: "+cValToChar(Date())+"-"+cValToChar(Time()))
	
	RpcSetType(3)
	//RPCSETENV("01","01") 
	AbriAmb:=RpcSetEnv(cEmpresa,"01",,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automแticas
	If(AbriAmb)		
		Conout("Ambiente aberto com sucesso: "+cValToChar(Date())+"-"+cValToChar(Time()))
		DbSelectArea("Z22")
		DbSelectArea("Z23")
		DbSelectArea("Z24")
		DbSelectArea("Z25")
		DbSelectArea("Z26")
		DbSelectArea("Z27")
		DbSelectArea("Z28")

		fDeleteZ23()
		fDeleteZ22()
		fDeleteZ24()
		fDeleteZ25()
		fDeleteZ26()
		fDeleteZ27()
		fDeleteZ28()
			
		Private aAplicSeh

		// Variแveis utilizadas para parโmetros.
		// mv_par01 - N๚mero de Dias
		// mv_par02 - Moeda
		// mv_par03 - Imprime Por Filial ou Empresa
		// mv_par04 - Considera Pedidos de Vendas
		// mv_par05 - Considera Pedidos de Compras
		// mv_par06 - Considera Vencidos
		// mv_par07 - Considera Comissoes
		// mv_par08 - Considera Moedas
		// mv_par09 - Do Prefixo
		// mv_par10 - At o Prefixo
		// mv_par11 - Retroativo?
		// mv_par12 - Outras Moedas?
		// mv_par13 - Lista abatimentos?
		// mv_par14 - Tit. Emissao Futura
		// mv_par15 - Considera limite de credito ?
		// mv_par16 - Tipo de Saldo ?    (Normal/Conciliado/Nao Conciliado)
		// mv_par17 - Compoe Saldo por?  (Data da Baixa/Data de Credito/Data Digitacao)
		// mv_par19 - Lista Estorno?
		// mv_par20 - Visao Gerencial Financeira
		// mv_par21 - Considera Solic. Fundo

		//If Pergunte(cPerg, .T.)
			Pergunte(cPerg, .F.)
			
			mv_par01:=365
			mv_par02:=1
			mv_par03:=1
			mv_par04:=2//3
			mv_par05:=2//3
			mv_par06:=1
			mv_par07:=2
			mv_par08:="125678"
			mv_par09:=""
			mv_par10:="ZZZ"
			mv_par11:=2
			mv_par12:=1
			mv_par13:=1
			mv_par14:=1
			mv_par15:=2
			mv_par16:=1
			mv_par17:=1
			mv_par18:=2
			mv_par19:=2
			mv_par20:=""
			mv_par21:=2
			
			fProcessa()
			/*MsgRun("Aguarde, processando os dados..","Fluxo de Caixa",{|| fProcessa() })
			Aviso("Fluxo de Caixa","Processamento concluํdo com sucesso!",{"Ok"})*/
		//Endif
		
		RpcClearEnv()
	Else
		Conout("Ambiente nใo foi aberto: "+cValToChar(Date())+"-"+cValToChar(Time()))
	EndIf
	Conout("Saida GRAFLU: "+cValToChar(Date())+"-"+cValToChar(Time()))
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณReportPrintณ Autor ณDaniel Batori          ณ Data ณ10.07.06	ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณA funcao estatica ReportDef devera ser criada para todos os  ณฑฑ
ฑฑณ          ณrelatorios que poderao ser agendados pelo usuario.           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpO1: Objeto Report do Relat๓rio                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fProcessa()

Local aDados2[TAM_DADOS2]
Local cArqTmp	 := "" // Arquivo temporแrio das movimenta็๕es.

Local nDias
Local nValor
Local nTotSaidas
Local dDataVenc
Local lAchou	:= .F.
Local dDataAte
Local dDataImp
Local lFirst			:= .T.
Local lFstPrint			:= .T.
Local nDispon			:= 0
Local nEl				:= 0
Local nDiasInt			:= 0
Local nJurDiario		:= 0
Local nValJuros		:= 0
Local nValGanho		:= 0
Local aValAplic      := 0
Local nTotTitR			:= 0
Local nTotTitP			:= 0
Local nTotGTitR		:= 0
Local nTotGTitP		:= 0
Local nRecHoje			:= 0
Local nPagHoje			:= 0
Local nChqPend			:= 0
Local nTotAplic		:= 0
Local nTotResg			:= 0
Local nTotEntradas	:= 0
Local aAplic			:= {}
Local aResgate			:= {}
Local aBancosA			:= {}
Local aBancosR			:= {}
Local nSalDup			:= 0
Local cArqSA6			:= " "
Local cArqSE1			:= " "
Local cArqSE2			:= " "
Local cArqSE5			:= " "
Local cArqSEG			:= " "
Local cArqSEH			:= " "
Local cCondSE5			:= " "
Local nIndexSE3
Local nIndexSE1
Local nIndexSE2
Local nIndexSE5
Local nIndexSEG
Local nIndexSEH
Local nIndexFJA
Local nApagVenc		:= 0
Local nArecVenc		:= 0
Local nComissoes	:= 0
Local cArqSE3		:= ""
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
Local nImprPV       := 0
Local nImprPC       := 0
Local cAplCotas   	:= GetMv("MV_APLCAL4")
Local nAscan
Local nAbatim
Local nVlrImp    := 0
Local dOldData   := MsDate()
Local nLimCred   := 0
Local lLibCheq   := GetMv("MV_LIBCHEQ")=="N" // Para controlar os cheques pendentes de liberacao.
Local lMvBr10925 := IIf(cPaisLoc == "BRA", GetMv("MV_BR10925")== "1", .F.)
Local lChqLiber  := .T.
Local lTxMoeda   := .T.
Local cTitulo    := STR0004  // "Fluxo de Caixa Analitico"
Local cIpProj    := GetMv("MV_IPPRJAP")
Local dDataTrab
Local dDataVcOri
Local nX, nY
Local aRecSE1	:={}
Local nPos := 0
Local nAcumRc 	:= 0
Local nTotFutR := 0
Local aStru 	:= SE1->(DbStruct())
Local lImpFut	:= .F.
Local lBxFut	:= .F.
Local lImpDev	:= .F.
Local lMovBco	:= .F.
Local lSldZera	:= (mv_par18 <> 1)
Local nDiasRet	:= 0
Local nLastRec  := 0

Local cFilSA6   := xFilial("SA6")
Local cFilSE5   := xFilial("SE5")
Local cFilSE2   := xFilial("SE2")
Local cFilSE1   := xFilial("SE1")
Local cFilSEG   := xFilial("SEG")
Local cFilFJA   := xFilial("FJA")
Local cFilSEH   := xFilial("SEH")

Local nValMoeda :=	0
Local cNumMoeda := ""

Local lSolFund	:= MV_PAR21 == 1 .and. cPaisLoc == "ARG"
Local nTamEmp := Len(FwCodEmp())

Local nRegSM0		:= 0
Local nLenSelFil	:= 0
Local nLenFil		:= 0
Local cFilTmp		:= ""
Local aTmpFil		:= {}
Local cTmpFil		:= {}
Local aSM0			:= {}
Local aSelFil		:= {}
Local nTamUnNeg		:= 0
Local nTamTit		:= 0
Local cFilSel		:= ""
Local cTitRel		:= ""
Local oSX1
Local lFilA6E8		:= If( lGestao, FWModeAccess("SA6",3) == FWModeAccess("SE8",3), FWModeAccess("SA1",1) == FWModeAccess("SA2",1))

// SITCOB
Local cListDesc := FN022LSTCB(2) // Obt้m a lista de situa็๕es de cobran็as descontadas.
Local cListBco	:= FN022LSTCB(3) // Obt้m a lista de situa็๕es de cobran็as que possuem portador.

Private cErros := ""
Private adCompras := {}, adVendas := {}
Private aCompras  := {}, aVendas  := {}

// *************************************************************
// *  oSX1 - Pode ser retirado ap๓s o fim da versใo 12.1.17.   *
// *************************************************************
// Verifica as op็๕es dos parโmetros 4 e 5.
oSX1 := FWSX1Util():New()
oSX1:AddGroup(cPerg)
oSX1:SearchGroup()
If empty(oSX1:aGrupo[1, 2, 4]:cX1_DEF03)
	// Nesse caso as op็๕es sใo:
	// 1=Sim / 2=Nใo.
	nImprPV := If(mv_par04 = 2, 3, mv_par04)
	nImprPC := If(mv_par05 = 2, 3, mv_par05)
Else
	// Nesse caso as op็๕es sใo:
	// 1=Sint้tico / 2=Analํtico / 3=Nใo.
	nImprPV := mv_par04
	nImprPC := mv_par05
Endif
oSX1 := nil
// *******************************************************

//Ponto de entrada para escolha entre bancos com ou sem movimento
If ExistBlock("FA140MVB")
	lMovBco := ExecBlock("FA140MVB")
Endif

/*
GESTAO - inicio */
If !IsBlind()
	If lGestao .and. FindFunction("FwSelectGC")
		nRegSM0 := SM0->(Recno())
		If MV_PAR03 == 1	//filial
			aSelFil := FwSelectGC(.T.)
		Else
			aSelFil := FwSelectGC()
		Endif
	Else
		//aSelFil := AdmGetFil(.F., (MV_PAR03 == 1), "SE1")
		AAdd(aSelFil,'01') // ALTERADO PARA NรO MOSTRAR TELA DE FILIAL. WILLIAN
	Endif
Endif
If Empty(aSelFil)
	aSelFil := {cFilAnt}
	MV_PAR03 := 1
Endif

If !IsBlind() .and. lGestao .and. FindFunction("FwSelectGC")
	SM0->(DbGoTo(nRegSM0))
EndIf

If mv_par03 == 2 .Or. !Empty(aSelFil)	// Imprime Por Filial ou Empresa		/* GESTAO */
	// Contas a receber
	dbSelectArea("SE1")
	cArqSE1 := SubStr(criatrab("",.f.),1,7)+"A"
	IndRegua("SE1",cArqSE1,"DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE1 := RetIndex("SE1") + 1
	dbSetOrder( nIndexSE1 )

	// Contas a pagar
	dbSelectArea("SE2")
	cArqSE2 := SubStr(criatrab("",.f.),1,7)+"B"
	IndRegua("SE2",cArqSE2,"DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE2 := RetIndex("SE2") + 1
	dbSetOrder( nIndexSE2 )

	// Movimentacao bancaria
	dbSelectArea("SE5")
	cArqSE5 := SubStr(criatrab("",.f.),1,7)+"C"
	IndRegua("SE5",cArqSE5,"DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndexSE5 := RetIndex("SE5") + 1

	//Contas Correntes
	If !Empty(xFilial("SA6"))
		dbSelectArea("SA6")
		cArqSA6 := CriaTrab(,.F.)
		IndRegua("SA6",cArqSA6,"A6_COD+A6_AGENCIA+A6_NUMCON",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		nIndSA6 := RetIndex("SA6") + 1
		dbSetOrder(nIndSA6)
	Endif

	// Saldo Bancario
	dbSelectArea("SE8")
	cArqSE8 := CriaTrab(,.F.)
	IndRegua("SE8",cArqSE8,"E8_BANCO+E8_AGENCIA+E8_CONTA+DTOS(E8_DTSALAT)",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	nIndSE8 := RetIndex("SE8")+2
	dbSetOrder(nIndSE8)

	// Aplicacoes e emprestimos
	dbSelectArea("SEG")
	cArqSEG := SubStr(criatrab("",.f.),1,7)+"D"
	IndRegua("SEG",cArqSEG,"DTOS(EG_DATARES)+EG_BANCO+EG_AGENCIA+EG_CONTA",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	SEG->(dbCommit())
	nIndexSEG := RetIndex("SEG") + 1

	// Aplicacoes e emprestimos
	dbCommit()
	dbSelectArea("SEH")
	cArqSEH := criatrab("",.f.)
	IndRegua("SEH",cArqSEH,"EH_STATUS+EH_APLEMP",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
	SEH->(dbCommit())
	nIndexSEH := RetIndex("SEH") + 1

	//Solicitacoes de Fundo
	If lSolFund
		DbSelectArea("FJA")
		cArqFJA := CriaTrab(,.F.)
		IndRegua("FJA",cArqFJA,"DTOS(FJA_DATAPR)",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		nIndexFJA := RetIndex("FJA") + 1
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria indice condicional temporario para analise das comissoes ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if mv_par07 == 1		// Analisa comissoes == Sim
	If Empty(cArqSE3)
		dbSelectArea("SE3")
		cArqSE3 := SubStr(criatrab("",.f.),1,7)+"E"
		cChave := "DTOS(E3_DATA)"
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCondicao 1 - Somente filial 			  ณ
		//ณCondicao 2 - Todas filias (Empresa)	  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		if mv_par03 == 1 .And. Empty(aSelFil)
			// Nao Alterar o ctod(01/01/80)
			cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'".AND.E3_FILIAL=="'+xFilial("SE3")+'"'
		else
			cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'"'
		endif

		IndRegua("SE3",cArqSE3,cChave,,cCond,OemToAnsi(STR0008))  //"Selecionando Registros..."
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		dbSetOrder(nIndexSE3)
		SE3->(DbGoTop())
	Else
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		dbSetOrder( nIndexSE3 )
	Endif
Endif

cTitulo += " em " + GetMV("MV_MOEDA"+AllTrim(Str(mv_par02, 2)))
dDataAte := MsDate() + mv_par01

//oReport:SetTitle(cTitulo)

IF mv_par02 != 1
	cSuf := AllTrim(Str(mv_par02,2))
	dbSelectArea("SM2")
	dbSeek( MsDate() )
EndIF

// Imprime disponibilidade bancแria.
dbSelectArea("SA6")
/* GESTAO - inicio */
If !IsBlind()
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
Endif
/* GESTAO - fim
*/
cSuf := AllTrim(Str(mv_par02,2,0))

//oSection2:Init()
lBxFut := .T.
//HabiCel(.F.,oReport)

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
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se houve movimentao bancaria no dia da emissao do fluxoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("SE5")
		// 1-Verifica filial
		If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
			cCondSE5 := "!EOF() .and. E5_FILIAL == xFilial('SE5')"
		Else
			cCondSE5 := "!EOF()"
		Endif

		If mv_par03 == 1  // 1-Verifica Filial
			dbSetOrder(1)
			dbSeek( cFilSE5 + DTOS(MsDate()),.T. )
		Else
			dbSetOrder(nIndexSE5)
			dbSeek(DTOS(MsDate()),.T.)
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
				If E5_DATA > MsDate()
					Exit
				EndIf
			Endif

			IF mv_par03 == 1 .and. E5_FILIAL != cFilSE5
				Exit
			EndIF

			IF E5_SITUACA == "C" .or. E5_TIPODOC $ "JRþMTþDCþBAþCMþJ2þM2þD2þC2þV2þCXþCPüTL"
				dbSkip( )
				Loop
			EndIf

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se existe baixas estornadas           ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
			ElseIf E5_TIPODOC == "RA" .And. E5_RECPAG=="R" .And. E5_DATA <> MsDate()  // Pagamento Antecipado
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
		EndDo

		IF (nPagHoje+nRecHoje+nTotAplic+nTotResg+nChqPend) != 0

			aDados2[DESC_TOTAL] := STR0010  //"Movimentacao na data ate a hora da emissao"
			nTotEntradas := nTotResg + nRecHoje
			nTotSaidas	 := nTotAplic + nPagHoje + nChqPend
			//oSection2:PrintLine()
			aFill(aDados2,nil)

			aDados2[DESC_TOTAL] := STR0011  //"Aplicacoes "
			aDados2[VL_PAG] := If(mv_par02 == 1,nTotAplic,nTotAplic / &('SM2->M2_MOEDA'+cSuf))
			//oSection2:PrintLine()
			fInsereZ27(aDados2)
			aFill(aDados2,nil)
			

			IF nTotAplic>0
				For nX := 1 To Len(aBancosA)
					aDados2[DESC_TOTAL] := PadR(Space(4) + aAplic[nX][1] , 9)
					dbSelectArea("SA6")
					If ( xFilial("SA6") == Space(nTamFilial) )
						dbSeek( cFilSA6 + aAplic[nX][1] )
					Else
						dbSeek(aAplic[nX,3]+aAplic[nX][1])
					EndIf

					aDados2[DESC_TOTAL] += AllTrim(A6_NREDUZ)
					aDados2[VL_ORIG] := If(mv_par02==1,aAplic[nX][2],aAplic[nX][2]/&('SM2->M2_MOEDA'+cSuf))
					//oSection2:PrintLine()
					aFill(aDados2,nil)
				Next nX
			EndIF

			aDados2[DESC_TOTAL] := STR0012  //  "Resgates "
			aDados2[VL_REC] := If(mv_par02==1,nTotResg,nTotResg/&('SM2->M2_MOEDA'+cSuf))
			//oSection2:PrintLine()
			fInsereZ27(aDados2)
			aFill(aDados2,nil)

			IF nTotResg>0
				For nX := 1 To Len(aBancosR)
					aDados2[DESC_TOTAL] := Space(4) + aResgate[nX][1]
					dbSelectArea("SA6")
					If ( xFilial("SA6") == Space(nTamFilial) )
						dbSeek( cFilSA6 + aResgate[nX][1] )
					Else
						dbSeek(aResgate[nX,3]+aResgate[nX][1])
					EndIf

					aDados2[DESC_TOTAL] += AllTrim(A6_NREDUZ)
					aDados2[VL_ORIG] := If(mv_par02==1,aResgate[nX][2],aResgate[nX][2]/&('SM2->M2_MOEDA'+cSuf))
					//oSection2:PrintLine()
					aFill(aDados2,nil)
				Next nX
			EndIF

			aDados2[DESC_TOTAL] := STR0013  //"Outras Saidas "
			aDados2[VL_PAG] := If(mv_par02==1,nPagHoje,nPagHoje/&('SM2->M2_MOEDA'+cSuf))
			//oSection2:PrintLine()
			fInsereZ27(aDados2)
			aFill(aDados2,nil)

			If lLibCheq
				aDados2[DESC_TOTAL] := STR0028 // "Cheques pendentes de liberacao"
				aDados2[VL_PAG] := If(mv_par02==1,nChqPend,nChqPend/&('SM2->M2_MOEDA'+cSuf))
				//oSection2:PrintLine()
				fInsereZ27(aDados2)
				aFill(aDados2,nil)
			Endif

			aDados2[DESC_TOTAL] := STR0014  //"Outras Entradas "
			aDados2[VL_REC] := If(mv_par02==1,nRecHoje,If(SEH->EH_MOEDA > 1,nRecHoje,nRecHoje/&('SM2->M2_MOEDA'+cSuf)))
			//oSection2:PrintLine()
			fInsereZ27(aDados2)
			aFill(aDados2,nil)

			//oReport:SkipLine()
			aDados2[DESC_TOTAL] := STR0015  //"Totais ate a hora da emissao "
			aDados2[VL_PAG] := If(mv_par02==1,nTotSaidas,If(SEH->EH_MOEDA > 1,nTotSaidas,nTotSaidas/&('SM2->M2_MOEDA'+cSuf)))
			aDados2[VL_REC] := If(mv_par02==1,nTotEntradas,If(SEH->EH_MOEDA > 1,nTotEntradas,nTotEntradas/&('SM2->M2_MOEDA'+cSuf)))
			//oSection2:PrintLine()
			fInsereZ27(aDados2)
			aFill(aDados2,nil)

			//oReport:ThinLine()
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
	If !(dbSeek(If((MV_PAR03==1 .And. nLenSelFil == 0),xFilial(),"")+SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON+DtoS(MsDate()),.t.))	/* GESTAO */
		dbSkip(-1)
		dDtSE8  := SE8->E8_DTSALAT
		lSldSE8 := .F.
		nRecSE8 := SE8->(RECNO())
		/* GESTAO - Inicio */
		While (  !Bof() .And. If((MV_PAR03==1 .And. nLenSelFil == 0),xFilial()==SE8->E8_FILIAL, .T. ) .And.;
			SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
			SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
			SE8->E8_DTSALAT == dDtSE8 )
			If nLenSelFil > 0
				cFilTmp := AllTrim(SE8->E8_FILIAL)
				nLenFil := Len(cFilTmp)
				If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
					SE8->(DbSkip(-1))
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
			/* GESTAO - Fim */
			nRecSE8 := SE8->(RECNO())
			dbSkip(-1)
			lSldSE8 := .T.
		EndDo

		If lSldSE8
			dbGoTo(nRecSE8)
		EndIf
	EndIf

	nValor := 0
	/* GESTAO - inicio */
	While ( !Eof() .And. If((mv_par03==1 .And. nLenSelFil == 0),xFilial("SE8")==SE8->E8_FILIAL,.T. ) .And.;
		SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
		SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
		SE8->E8_DTSALAT <= MsDate())
		
		If nLenSelFil > 0
			cFilTmp := AllTrim(SE8->E8_FILIAL)
			nLenFil := Len(cFilTmp)
			If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
				SE8->(DbSkip())
				Loop
			Endif
			If lFilA6E8 .And. SA6->A6_FILIAL != SE8->E8_FILIAL
				SE8->(DbSkip())
				Loop
			EndIf
		Else
			If mv_par03 == 2
				If lGestao .and. Substring(xFilial("SE8"),1,nTamEmp )!= Substring(SE8->E8_FILIAL,1,nTamEmp)
					SE8->(DbSKip())
					Loop
				EndIf
			EndIf
		Endif
		/* GESTAO - Fim	*/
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

	// Valida a impressao de banco sem movimentacao, de acordo com o resultado do ponto de entrada FA140MVB
	If !(lSldZera .And. nValor == 0) .And. (!lMovBco .or. nValor + nLimCred != 0)
		If lFstPrint
			aDados2[DESC_TOTAL] := STR0016  //"Disponibilidade imediata"
			//oSection2:PrintLine()
			fInsereZ23(aDados2)
			aFill(aDados2,nil)
			lFstPrint := .F.
		EndIf

		aDados2[DESC_TOTAL] := SA6->(A6_NREDUZ + "  (" + A6_COD + ") ")
		aDados2[DESC_TOTAL] += SA6->("AG: " + A6_AGENCIA + " C/C: " + RTrim(A6_NUMCON))
		
		aDados2[VL_DIS]     := nValor
		
		/*If(AllTrim(SA6->A6_COD)=='001' .and. AllTrim(SA6->A6_AGENCIA)=='3420' .and. AllTrim(SA6->A6_NUMCON)=='350432')
			aDados2[VL_DIS]     := (nValor*-1)
		Else
			aDados2[VL_DIS]     := nValor
		EndIf*/
		
		//oSection2:PrintLine()
		fInsereZ23(aDados2)
		aFill(aDados2,nil)

		If mv_par15 == 1
			aDados2[DESC_TOTAL] := STR0027  // "Limite de Credito: "
			aDados2[VL_DIS]    := nLimCred
			//oSection2:PrintLine()
			fInsereZ23(aDados2)
			aFill(aDados2,nil)
		Endif
	Endif
	
	/*If(AllTrim(SA6->A6_COD)=='001' .and. AllTrim(SA6->A6_AGENCIA)=='3420' .and. AllTrim(SA6->A6_NUMCON)=='350432')
	//	nDispon -= (nValor + nLimCred)
	Else*/
		nDispon += (nValor + nLimCred)
	//EndIf

	// Se emitido por empresa e o SA6 for Exclusivo, posiciono na proxima conta diferenciada
	// ja que a rotina ja aglutinou os saldos de contas identicas (Bco/Age/Cta) que existam
	// nas diferentes filiais
	dbSelectArea("SA6")
	dbGoTo(nRegSa6)
	SA6->(dbSkip())

	lFirst := .F.
EndDo

IF (nRegSa6 != 0)
	//oReport:SkipLine()
	aDados2[DESC_TOTAL] := STR0017  //"Total Disponivel "
	aDados2[VL_DIS] := nDispon

	//oSection2:PrintLine()
	fInsereZ28(aDados2)
	//oReport:ThinLine()
	aFill(aDados2,nil)
	//oReport:SkipLine()
EndIF

//HabiCel(.T.,oReport)
lBxFut := .F.
//oSection2:Finish()

If Empty(MV_PAR20)

	aFill(aDados2,nil)
//	oSection2:Init()

	lFirst := .T.

	// Soma Titulos vencidos - a receber e a pagar
	If mv_par06 == 1  // Considera titulos em atraso

		// Soma contas a pagar vencida pela data de Vencimento
		IF TcSrvType() != "AS/400"
			cOrdSE2 := SqlOrder(SE2->(Indexkey()))
			cRecPagAnt := FormatIn( MVPAGANT, "/" )
			aStru := SE2->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE2 "
			cQuery += "FROM " + RetSqlName("SE2") + " SE2 "
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cQuery += "WHERE E2_FILIAL " + GetRngFil( aSelFil, "SE2", .T., @cTmpFil)
				Aadd(aTmpFil,cTmpFil)
			Else
				If mv_par03 == 1
					cQuery += "WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
				Else
					If lGestao
						If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
							cQuery += "WHERE SUBSTR(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
						Else
							cQuery += "WHERE SUBSTRING(E2_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE2"), 1, nTamEmp)+"'"
						Endif
					Else
						cQuery += "WHERE E2_FILIAL between ' ' AND 'zz'"
					EndIf
				Endif
			Endif
			/* GESTAO - fim
			*/
			cQuery += " AND E2_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E2_MOEDA IN " + StrTran(FormatIn(AllTrim('0' + mv_par08),,1),"'","")
			cQuery += " AND E2_VENCREA <= '" + Dtos(MsDate()-1) +"'"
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
				cQuery += " AND E2_EMIS1 <= '"+Dtos(MsDate()) +"'"
			Endif
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE2
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E2VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2] != "C", TCSetField("E2VENC", e[1], e[2], e[3], e[4]), Nil)})

			//oReport:SetMeter(RecCount())
			While E2VENC->(!EOF())
			//	oReport:IncMeter()
				SE2->(MsGoto(E2VENC->RECNOSE2))
				If mv_par11 == 1
					nSaldo := SaldoTit(E2VENC->E2_PREFIXO,E2VENC->E2_NUM,E2VENC->E2_PARCELA,E2VENC->E2_TIPO,E2VENC->E2_NATUREZ,"P",E2VENC->E2_FORNECE,mv_par02,E2VENC->E2_VENCREA,MsDate(),E2VENC->E2_LOJA,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0), mv_par17)

					// Calcula valores acess๓rios.
					nSaldo   += E2VENC->(FValAcess(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_NATUREZ, /*lBaixados*/, /*cCodVa*/, "P", MsDate(), /*aValAces*/, E2_MOEDA, mv_par02, E2_TXMOEDA))
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(E2VENC->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((E2VENC->E2_SALDO+E2VENC->E2_SDACRES-E2VENC->E2_SDDECRE),E2VENC->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",E2VENC->E2_TXMOEDA,0))

					// Calcula valores acess๓rios.
					nSaldo   += E2VENC->(FValAcess(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_NATUREZ, /*lBaixados*/, /*cCodVa*/, "P", E2_VENCREA, /*aValAces*/, E2_MOEDA, mv_par02, E2_TXMOEDA))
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
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSoma Contas a pagar vencida pela data de Vencimento			  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dDataVenc := MsDate()-1
			dbSelectArea("SE2")
			If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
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
				If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= MsDate(),.T.)
					SE2->(dbSkip())
					Loop
				EndIf
				IF SE2->E2_PREFIXO < mv_par09 .or. SE2->E2_PREFIXO > mv_par10  //Do Prefixo ao Prefixo
					SE2->(dbSkip())
					Loop
				EndIF
				If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMIS1 > MsDate() .and. mv_par14 == 2)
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
					nSaldo := SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZ,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,MsDate(),SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo := xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
				EndIf
				If SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG
					nApagVenc -= nSaldo
				Else
					nApagVenc += nSaldo
				EndIf
				SE2->(dbSkip())
			End
		Endif

		// Soma Contas a receber vencida pela data de Vencimento
		IF TcSrvType() != "AS/400"
			cRecPagAnt := FormatIn( MVRECANT + "/" + MVIRF, "/" )
			cOrdSE1 := SqlOrder(SE1->(Indexkey()))
			aStru := SE1->(DbStruct())
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT  " +SubStr(cQuery,2) + ", R_E_C_N_O_ RECNOSE1 "
			cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
			/*
			GESTAO - inicio */
			If nLenSelFil > 0
				cQuery += "WHERE E1_FILIAL " + GetRngFil( aSelFil, "SE1", .T., @cTmpFil)
				Aadd(aTmpFil,cTmpFil)
			Else
				If mv_par03 == 1
					cQuery += "WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
				Else
					If lGestao
						If UPPER(AllTrim(TcGetDb())) $ "DB2|ORACLE"
							cQuery += "WHERE SUBSTR(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
						Else
							cQuery += "WHERE SUBSTRING(E1_FILIAL, 1,"+Str(nTamEmp)+" )= '"+ Substring(xFilial("SE1"), 1, nTamEmp)+"'"
						EndIf
					Else
						cQuery += "WHERE E1_FILIAL between ' ' AND 'zz'"
					EndIf
				Endif
			Endif
			/* GESTAO - fim
			*/
			cQuery += " AND E1_PREFIXO between '" + mv_par09 + "' AND '"+mv_par10 + "'"
			cQuery += " AND E1_MOEDA IN " + StrTran(FormatIn(AllTrim('0' + mv_par08),,1),"'","")
			cQuery += " AND (E1_VENCREA <= '" + Dtos(MsDate()-1) +"')"
			//cQuery += " OR (E1_MOVIMEN <> ' ' AND E1_MOVIMEN <= '" + Dtos(MsDate()-1) + "'))"
			If  cPaisLoc=="BRA"
				cQuery += " AND E1_TIPO NOT IN " + cRecPagAnt
			EndIf
			cQuery += " AND E1_SITUACA NOT IN " + FormatIn(cListDesc,"|")			//sitcob
			If mv_par11 == 2
				cQuery += " AND E1_SALDO > 0 "
			Endif
			If mv_par12 == 2
				cQuery += " AND E1_MOEDA = " + Str(nMoeda,2)
			Endif
			cQuery += " AND E1_FLUXO <> 'N'"
			//Considerar ou nao titulos com emissao posterior a database
			If mv_par14 == 2
				cQuery += " AND E1_EMISSAO <= '"+Dtos(MsDate()) +"'"
			Endif
			If mv_par19 == 2
				cQuery += " AND E1_FILIAL||E1_PREFIXO||E1_NUM||E1_PARCELA NOT IN ( "
				cQuery += " SELECT SE5.E5_FILIAL||SE5.E5_PREFIXO||SE5.E5_NUMERO||SE5.E5_PARCELA "
				cQuery += " FROM " + RetSqlName("SE5")  + " SE5 "
				cQuery += " WHERE  SE5.E5_TIPODOC IN ('ES') AND SE5.D_E_L_E_T_ = ' ' )"
			Endif
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY " + cOrdSE1
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"E1VENC",.T.,.T.)
			aEval(aStru, {|e| If(e[2]!= "C", TCSetField("E1VENC", e[1], e[2],e[3],e[4]),Nil)})
			//oReport:SetMeter(RecCount())
			While !E1VENC->(EOF())
				//oReport:IncMeter()
				SE1->(MsGoto(E1VENC->RECNOSE1))
				If mv_par11 == 1
					nSaldo := SaldoTit(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,E1VENC->E1_TIPO,E1VENC->E1_NATUREZ,"R",E1VENC->E1_CLIENTE,mv_par02,E1VENC->E1_VENCREA,MsDate(),E1VENC->E1_LOJA,,If(cPaisLoc=="BRA",E1VENC->E1_TXMOEDA,0), mv_par17)
					IF cPaisLoc == "BRA" .And. lMvBr10925 .and. E1VENC->E1_TIPO $ "PIS|COF|CSL" .and. E1VENC->E1_BAIXA <= MsDate() // Quando o parametro MV_BR10925 estiver igual a 1 - Baixa
						nSaldo -= E1VENC->E1_VALOR
					Endif
					IF E1VENC->E1_TIPO $ MVABATIM .AND. E1VENC->E1_BAIXA <= MsDate()  //Quando se trata de impostos (abatimento) o saldotit nใo funciona corretamente por nao tratar tais movimentos de baixa.
						nSaldo -= E1VENC->E1_VALOR
					Endif
					IF E1VENC->(E1_PIS+E1_CSLL+E1_COFINS) > 0 .AND. mv_par13 == 1 // Reteve impostos
						nSaldo -= SomaAbat(E1VENC->E1_PREFIXO,E1VENC->E1_NUM,E1VENC->E1_PARCELA,"R",mv_par02,,E1VENC->E1_CLIENTE,E1VENC->E1_LOJA,E1VENC->E1_FILIAL,E1VENC->E1_EMISSAO)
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
				If HasTemplate("LOT")  .And. !Empty(SE1->E1_NCONTR)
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
				If mv_par19 == 1 .or. mv_par19 == 2
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Impressao dos titulos baixados p/ recebimento futuro.		  ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If nSaldo <> 0  .And. E1VENC->E1_SALDO == 0
						If !lImpFut
							//oReport:ThinLine()
							//oReport:PrintText(STR0045) //"Tํtulos Baixados com Previsใo de Movimenta็ใo Bancแria Futura"
							lImpFut := .T.
						EndIf
						If E1VENC->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nDispon  -= nSaldo
							nTotFutR -= nSaldo
						Else
							nDispon  += nSaldo
							nTotFutR += nSaldo
						EndIf
						//oSection2:PrintLine()
					EndIf
				Endif
				E1VENC->(dbSkip())
			Enddo
			//oReport:SkipLine()
			//oReport:ThinLine()
			E1VENC->(dbCloseArea())
			dbSelectArea("SE1")
		Else

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSoma Contas a receber vencida pela data de Vencimento			  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
			While ! SE1->(EOF()) .And. (SE1->E1_VENCREA <= MsDate()-1) .Or. (!Empty(SE1->E1_MOVIMEN) .And. SE1->E1_MOVIMEN <= MsDate()-1)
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
				If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > MsDate() .and. mv_par14 == 2)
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
					nSaldo := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,MsDate(),SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldo   := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				End
				// Se titulo do Template GEM
				If HasTemplate("LOT")  .And. !Empty(SE1->E1_NCONTR)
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
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Impressao dos titulos baixados p/ recebimento futuro.		  ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If nSaldo <> 0  .And. SE1->E1_SALDO == 0
						If !lImpFut
							//oReport:ThinLine()
							//oReport:PrintText(STR0045)	//"Tํtulos Baixados com Previsใo de Movimenta็ใo Bancแria Futura"
							lImpFut := .T.
						EndIf
						If SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
							nDispon  -= nSaldo
							nTotFutR -= nSaldo
						Else
							nDispon  += nSaldo
							nTotFutR += nSaldo
						EndIf
						//oSection2:PrintLine()
					EndIf
				Endif
				SE1->(dbSkip())
			EndDo
			//oReport:SkipLine()
			//oReport:ThinLine()
			//oSection2:Finish()
		Endif

		If nArecVenc # 0 .or. nApagVenc # 0
			nDispon += nArecVenc
			nDispon -= nApagVenc

			aDados2[DESC_TOTAL] := STR0018 // "Total De Tํtulos Vencidos"
			aDados2[VL_REC]:=nArecVenc
			aDados2[VL_PAG]:=nApagVenc
			aDados2[VL_DIS]:=nDispon
			
			lBxFut := .F.
			lImpDev := .T.
			//HabiCel(.F.,oReport)
			//oSection2:PrintLine()
			fInsereZ28(aDados2)
			//HabiCel(.T.,oReport)
			aFill(aDados2,nil)
			//oReport:SkipLine()
			lBxFut := .T.
			lImpDev := .F.
		Endif
	Endif
Else// Se for mostrar por visใo Gerencial

	lBxFut := .F.
	

	//oSection2:Init()

	dbSelectArea("FJ3")
	dbSetOrder(1)
	dbGoTop()

	dbSelectArea("cArqTmp")
	nLastRec := LastRec()
	dbSetOrder(1)
	dbGoTop()

	// Impressใo
	Do While CARQTMP->(!EOF())

		If FJ3->(dbSeek(xFilial("FJ3") + MV_PAR20 + AllTrim(CARQTMP->ORDEM))) //Procura pela descricao na FJ3 para impressao em branco
			// Inverte o saldo se assim a entidade estiver configurada
			If FJ3->FJ3_FATSLD == "2" .And. !(FJ3->FJ3_IDENT $ "5" ) //Nใo for linha sem valor
				RecLock("cArqTmp", .F.)
				CARQTMP->RECEBIDOS := -(CARQTMP->RECEBIDOS)
				CARQTMP->PAGOS     := -(CARQTMP->PAGOS)
				CARQTMP->DISPON    := -(CARQTMP->DISPON)
				MsUnLock()
			EndIf

			// Imprimir tra็o
			If FJ3->FJ3_IDENT = '5' .And. Alltrim(FJ3->FJ3_DESCCG) == "-"
				//oReport:ThinLine()
			EndIf
		EndIf

		// Retira a data dos titulos vencidos
		If (mv_par06 == 1 .and. RecNo() = 1 .and. SubStr(CARQTMP->CODDESC, 1, 10) == "00/00/0000")
			RecLock("cArqTmp",.F.)
			CARQTMP->CODDESC := STR0057  // "Tํtulos vencidos"
			MsUnLock()
		EndIf

		If CARQTMP->(RECEBIDOS <> 0 .or. PAGOS <> 0 .or. RecNo() = 1 .or. RecNo() = nLastRec)
			//oSection2:PrintLine()
		Endif

		CARQTMP->(dbSkip())
	EndDo
	cArqTmp->(dbCloseArea())

	//oSection2:Finish()

	If _oFINR1401 <> Nil
		_oFINR1401:Delete()
		_oFINR1401 := Nil
	Endif
EndIf

If Empty(MV_PAR20)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSoma as Comissoes. Os criterios de selecao dos registros foramณ
	//ณdeterminados no instante da criacao do indice condicional.	  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if mv_par07 == 1
		DbSelectArea("SE3")
		dbGoTop()
		While !Eof() .and. SE3->E3_DATA <= MsDate()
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
			nDispon -= nComissoes
			aDados2[DESC_TOTAL] := STR0019 //"Total de Comissoes A Pagar"
			aDados2[VL_PAG] := nComissoes
			aDados2[VL_DIS] := nDispon
			aDados2[NATUREZA] := "COMISSOES"
			lBxFut := .T.
			lImpDev := .T.
			//HabiCel(.F.,oReport)
			//oSection2:PrintLine()
			//HabiCel(.T.,oReport)
			fInsereZ22(aDados2,'2')
			aFill(aDados2,nil)
			//oReport:SkipLine()
		Endif
	Endif

	// Acessa titulos iniciais
	nDias := (dDataAte-MsDate())
	//oReport:SetMeter(nDias)

	// Verifica pedidos de venda
	If nImprPV <> 3
		Conout("Entrada fc020Venda: "+cValToChar(Date())+"-"+cValToChar(Time()))
		fc020Venda( mv_par08, /*cAliasPv*/, /*aTotais*/, /*lRegua*/, mv_par02, /*aPeriodo*/, /*cFilIni*/, /*cFilFin*/,,,, aSelFil, .T.)
		Conout("Saida fc020Venda: "+cValToChar(Date())+"-"+cValToChar(Time()))
// --->	Fun็ใo para acrescentar dias no vencimento dos pedidos de venda.	
		aVendas:=fAltAvenda(aVendas)
		
		aEval(aVendas, {|x| x[1] := max(x[1], MsDate())})
		aSort(aVendas,,, {|x, y| dtos(x[1]) + x[6] + x[5] < dtos(y[1]) + y[6] + y[5]})
	Endif

	// Verifica pedidos de compra
	If nImprPC <> 3
		fc020Compra(/*cAliasPc*/,/*aTotais*/,/*lRegua*/,mv_par02,/*aPeriodo*/,/*cFilIni*/,/*cFilFin*/, /*cPedidos*/,,, aSelFil, .T.)
		aEval(aCompras, {|x| x[1] := max(x[1], MsDate())})
		aSort(aCompras,,, {|x, y| dtos(x[1]) + x[6] + x[5] < dtos(y[1]) + y[6] + y[5]})
	Endif

	// Soma Contas a Receber pela data de Vencimento
	For nY := 1 To nDias
		dDataVenc := MsDate() + nY - 1
		lAchou := .F.
		dbSelectArea("SE1")
		If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
			dbSetOrder(7)
			dbSeek( cFilSE1 + DTOS(dDataVenc) )
		Else
			dbSetOrder( nIndexSE1 )
			dbSeek(DTOS(dDataVenc))
		Endif
		//oReport:IncMeter()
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
						SE1->(dbSkip())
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
			If SE1->E1_FLUXO == "N" .or. (SE1->E1_EMISSAO > MsDate() .and. mv_par14 == 2)
				dbSkip()
				Loop
			EndIf
			IF ( SE1->E1_SALDO = 0 .and. IIF( mv_par11 == 1, SE1->E1_BAIXA <= MsDate(), .T. )  ) .or. SE1->E1_SITUACA $ cListDesc //SITCOB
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
	Next nY

	// Ordena por data e cliente respectivamente.
	aRecSE1 := aSort(aRecSE1,,,{|x,y| DTOS(x[1])+x[3]<DTOS(y[1])+y[3]})
	//oSection2:Init()
	For nY := 1 To nDias
		dDataVenc := MsDate() + nY - 1
		nPos := 0
		If (nPos := aScan(aRecSe1,{|x| x[1] == dDataVenc},1)) > 0
			While (nPos<=Len(aRecSe1)) .and. (aRecSe1[nPos][1] == dDataVenc)
				SE1->(dbGoTo(aRecSe1[nPos][2]))
				If mv_par11 == 1
					nSaldup := SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,mv_par02,SE1->E1_VENCREA,MsDate(),SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0), mv_par17)
				Else
					// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
					lTxMoeda := SM2->(MsSeek(SE1->E1_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
					nSaldup  := xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,If(lTxMoeda,SE1->E1_VENCREA,MsDate()),nDecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				End
				// Se titulo do Template GEM
				If HasTemplate("LOT")  .And. !Empty(SE1->E1_NCONTR)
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
				IF !lAchou
					dDataTrab := SE1->E1_VENCREA
					If SE1->E1_SITUACA $ cListBco 	// Situacoes que nao considera dias de retencao  //sitcob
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
					aDados2[DT_VENC] := dDataTrab
				EndIF
				aDados2[DT_VENC] := dDataTrab
				aDados2[PREFIXO] := SE1->E1_PREFIXO
				aDados2[TITUL] := SE1->E1_NUM+(If(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
				aDados2[TIPO] := SE1->E1_TIPO
				aDados2[EMISSAO] := SE1->E1_EMISSAO
				aDados2[FORNEC] := SE1->E1_CLIENTE
				aDados2[LOJA] := SE1->E1_LOJA
				aDados2[NOM_FORNEC] := SubStr(SE1->E1_NOMCLI,1,25)
				aDados2[HISTORICO] := SubStr(SE1->E1_HIST,1,40)
				nAbatim := 0
				If mv_par13 == 2
					If mv_par14 == 1
						dOldData := MsDate()
						MsDate() := CTOD("31/12/40")
					Endif
					nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par02,,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_FILIAL)

					If mv_par14 == 1
						MsDate() := dOldData
					Endif

				Endif
				nSalDup -= nAbatim
				nDispon -= nAbatim

				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(dDataVenc)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				aDados2[VL_ORIG] := xMoeda(SE1->E1_VALOR+SE1->E1_ACRESC-SE1->E1_DECRESC-nAbatim,SE1->E1_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,MsDate()),,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
				aDados2[VL_ORIG] -= FaDescFin("SE1",,SE1->E1_VALOR,SE1->E1_MOEDA)
				aDados2[VL_REC] := nSalDup
				aDados2[VL_DIS] := nDispon
				aDados2[NATUREZA] := SE1->E1_NATUREZ

				If mv_par02 != 1 .and. !lAchou
					aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
					dDataImp:=dDataVenc
				EndIf
				lBxFut := .T.
				lImpDev := .T.
				//oSection2:PrintLine()
				fInsereZ22(aDados2,'1')
				aFill(aDados2,nil)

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
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existe aplicao a ser resgatada no dia				ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("SEG")
			If mv_par03 == 1 .And. nLenSelFil == 0		/* GESTAO */
				dbSetOrder(2)
				dbSeek( cFilSEG + Dtos(dDataVenc) )
			Else
				dbSetOrder(nIndexSEG)
				dbSeek(Dtos(dDataVenc))
			Endif

			lAchou :=.f.
			While !Eof() .And. SEG->EG_DATARES == dDataVenc
				/*
				GESTAO - inicio */
				If nLenSelFil > 0
					cFilTmp := AllTrim(SEG->EG_FILIAL)
					nLenFil := Len(cFilTmp)
					If Ascan(aSelFil,{|afil| cFilTmp == Substr(afil,1,nLenFil)}) == 0
						SEG->(DbSkip())
						Loop
					Endif
				ElseIF mv_par03 == 1 .and. SEG->EG_FILIAL != cFilSEG
					Exit
				Elseif mv_par03 == 2
					If lGestao .and. Substring(xFilial(),1,nTamEmp)!= Substring (SEG->EG_FILIAL,1,nTamEmp)
						SEG->(DbSkip())
						Loop
					EndIf
				Endif
				/* GESTAO - fim
				*/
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
					aDados2[DESC_TOTAL] := DtoC(EG_DATARES)
				EndIF
				aDados2[DT_VENC]:=dDataVenc
				aDados2[DESC_TOTAL] := /*PadR(aDados2[DESC_TOTAL], 11) + */STR0021  // "Projecao de Resgate de Aplicacao "
				aDados2[DESC_TOTAL] += EG_TIPO + " - " + EG_BANCO
				aDados2[VL_ORIG] := If(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf))
				aDados2[VL_REC]  := If(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				aDados2[VL_DIS]  := nDispon

				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIF

				lAchou:=.T.

				//HabiCel(.F.,oReport)
				lBxFut := .T.
				lImpDev := .T.
				//oSection2:PrintLine()
				//HabiCel(.T.,oReport)
				fInsereZ24(aDados2)
				aFill(aDados2,nil)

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

				If nLenSelFil > 0
					cFilTmp := AllTrim(SEH->EH_FILIAL)
					nLenFil := Len(cFilTmp)
					If Ascan(aSelFil, {|afil| cFilTmp == Substring(afil,1,nLenFil)}) == 0
						SEH ->(dbSkip())
						Loop
					Endif
				ElseIf mv_par03 == 2
					If lGestao .and. Substring(EH_FILIAL,1,nTamEmp)!=Substring(xFilial("SEH"),1,nTamEmp)
						SEH->(dbSkip())
						Loop
					Endif
				Endif

				If ( SEH->EH_APLEMP != "EMP" )
					If ( Empty(SEH->EH_DATARES) .And. nY == 1 ) .Or. ((SEH->EH_DATARES < dDataVenc) .And. nY==1) .Or. ( SEH->EH_DATARES == dDataVenc )  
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
							aDados2[DESC_TOTAL] := DtoC(SEH->EH_DATARES)
						EndIF
						aDados2[DT_VENC]:=dDataVenc
						aDados2[DESC_TOTAL] := /*PadR(aDados2[DESC_TOTAL], 11) + */STR0021  // "Projecao de Resgate de Aplicacao "
						aDados2[DESC_TOTAL] += SEH->(EH_TIPO + " - " + EH_BANCO)
						aDados2[VL_ORIG] := If(MV_PAR02==1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf))
						aDados2[VL_REC]  := If(MV_PAR02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
						aDados2[VL_DIS]  := nDispon

						IF ( MV_PAR02 != 1 .And. !lAchou )
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek(dDataVenc)
							aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
						EndIf

						//HabiCel(.F.,oReport)
						lBxFut := .T.
						lImpDev := .T.
						//oSection2:PrintLine()
						fInsereZ24(aDados2)
						//HabiCel(.T.,oReport)
						aFill(aDados2,nil)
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
			If SE2->E2_SALDO == 0 .and. IIf(mv_par11==1,SE2->E2_BAIXA <= MsDate(),.t.)
				SE2->(dbSkip())
				Loop
			End

			If mv_par12 = 2
				If SE2->E2_MOEDA != nMoeda
					SE2->(dbSkip())
					Loop
				EndIf
			EndIf

			If SE2->E2_BAIXA > MsDate() .And. mv_par11 == 1
				nSaldup  := SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZ,"P",SE2->E2_FORNECE,mv_par02,SE2->E2_VENCREA,MsDate(),SE2->E2_LOJA,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))

				// Calcula valores acess๓rios.
				nSaldup  += SE2->(FValAcess(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_NATUREZ, /*lBaixados*/, /*cCodVa*/, "P", MsDate(), /*aValAces*/, E2_MOEDA, mv_par02, E2_TXMOEDA))
			Else
				// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
				lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
				nSaldup  := xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))

				// Calcula valores acess๓rios.
				nSaldup  += SE2->(FValAcess(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_NATUREZ, /*lBaixados*/, /*cCodVa*/, "P", E2_VENCREA, /*aValAces*/, E2_MOEDA, mv_par02, E2_TXMOEDA))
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

			If SE2->E2_FLUXO == "N" .or. (SE2->E2_EMIS1 > MsDate() .and. mv_par14 == 2)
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

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existe cheque sobre titulo e busca no  ณ
			//ณSEF para verificar se cheque esta liberado para    ณ
			//ณimprimir ou nao o titulo.                          ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If SE2->E2_IMPCHEQ == "S" .And. lLibCheq
				aAreaSE2 := GetArea()
				dbSelectArea("SEF")
				SEF->(dbSetOrder(3))
				SEF->(MsSeek(xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)))
				While SEF->(!Eof()) .And. lChqLiber .And.;
					SEF->(EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) ==;
					xFilial("SEF")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)


					If nLenSelFil > 0
						cFilTmp := AllTrim(SEF->EF_FILIAL)
						nLenFil := Len(cFilTmp)
						If Ascan(aSelFil, {|afil| cFilTmp == Substring(afil,1,nLenFil)}) == 0
							SEF ->(dbSkip())
							Loop
						Endif
					ElseIf mv_par03 == 2
						If lGestao .and. Substring(EF_FILIAL,1,nTamEmp)!=Substring(xFilial("SEF"),1,nTamEmp)
							SEF->(dbSkip())
							Loop
						Endif
					Endif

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

			IF !lAchou
				aDados2[DT_VENC] := SE2->E2_VENCREA
			EndIF
			aDados2[DT_VENC] := SE2->E2_VENCREA
			aDados2[PREFIXO] := SE2->E2_PREFIXO
			aDados2[TITUL] := SE2->E2_NUM+(IIF(!EMPTY(SE2->E2_PARCELA),"-",""))+SE2->E2_PARCELA
			aDados2[TIPO] := SE2->E2_TIPO
			aDados2[EMISSAO] := SE2->E2_EMISSAO
			aDados2[FORNEC] := SE2->E2_FORNECE
			aDados2[LOJA] := SE2->E2_LOJA
			aDados2[NOM_FORNEC] := SubStr(SE2->E2_NOMFOR,1,25)
			aDados2[HISTORICO] := SubStr(SE2->E2_HIST,1,40)

			nAbatim := 0
			If mv_par13 == 2

				//Quando considerar Titulos com emissao futura, eh necessario
				//colocar-se a database para o futuro de forma que a Somaabat()
				//considere os titulos de abatimento
				If mv_par14 == 1
					dOldData := MsDate()
					MsDate() := CTOD("31/12/40")
				Endif

				nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par02,,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_FILIAL)

				If mv_par14 == 1
					MsDate() := dOldData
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

			aDados2[VL_ORIG] := xMoeda(nVlrImp,SE2->E2_MOEDA,mv_par02,If(lTxMoeda,dDataVenc,MsDate()),,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			IF cPaisLoc <> "BRA" .And. E2_TIPO $ MVPAGANT+"/"+MV_CPNEG
				aDados2[VL_PAG] := nSalDup * -1
			Else
				aDados2[VL_PAG] := nSalDup
			Endif
			aDados2[VL_DIS] := nDispon
			aDados2[NATUREZA] := SE2->E2_NATUREZ

			IF mv_par02!=1 .and. !lAchou
				dbSelectArea("SM2")
				dbSeek(dDataVenc)
				aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
			EndIF

			lBxFut := .T.
			lImpDev := .T.
			//oSection2:PrintLine()
			fInsereZ22(aDados2,'2')
			aFill(aDados2,nil)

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
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existe emprestimo a pagar no dia.					  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
					aDados2[DESC_TOTAL] := DtoC(EG_DATARES)
				EndIF

				aDados2[DESC_TOTAL] := PadR(aDados2[DESC_TOTAL], 11) + STR0022 + EG_TIPO + " - " + EG_BANCO  //"Projecao de Pagamento de Emprestimo "
				aDados2[VL_ORIG] := If(mv_par02==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf))
				aDados2[VL_PAG] := If(mv_par02==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
				aDados2[VL_DIS] := nDispon
				//aDados2[NATUREZA] := "1017"

				IF mv_par02!=1 .and. !lAchou
					dbSelectArea("SM2")
					dbSeek(dDataVenc)
					aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIF

				lAchou:=.T.

				//HabiCel(.F.,oReport)
				lBxFut := .T.
				lImpDev := .T.
				//oSection2:PrintLine()
				fInsereZ22(aDados2,'2')
				//HabiCel(.T.,oReport)
				aFill(aDados2,nil)

				dbSelectArea("SEG")
				nTotTitP	+= IIF(mv_par02==1,nValJuros,nValJuros/ &('SM2->M2_MOEDA'+cSuf))
				dbSkip()
			End
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existe emprestimo a pagar no dia.					  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
					If ( Empty(SEH->EH_DATARES) .And. nY == 1 ) .Or. ( SEH->EH_DATARES == dDataVenc )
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
							aDados2[DESC_TOTAL] := If( !Empty(SEH->EH_DATARES) , DtoC(SEH->EH_DATARES),nil )
						EndIf

						If(SEH->EH_MOEDA > 1)
							nValMoeda := &('SM2->M2_MOEDA' + cValToChar(SEH->EH_MOEDA))
						Else
							nValMoeda := 1
						EndIf
						aDados2[DESC_TOTAL] := PadR(aDados2[DESC_TOTAL], 11) + STR0022 +SEH->EH_TIPO+" - "+SEH->EH_BANCO  //"Projecao de Pagamento de Emprestimo "
						aDados2[VL_ORIG] := If(MV_PAR02==1,SEH->EH_SALDO*nValMoeda,If(SEH->EH_MOEDA > 1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)))
						aDados2[VL_PAG] := If(MV_PAR02==1,nValJuros,If(SEH->EH_MOEDA > 1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)))
						aDados2[VL_DIS] := nDispon
						aDados2[NATUREZA] := SEH->EH_NATUREZ

						If ( MV_PAR02!=1 .And. !lAchou )
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek(dDataVenc)
							aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
						EndIf

						//HabiCel(.F.,oReport)
						lBxFut := .T.
						lImpDev := .T.
						//oSection2:PrintLine()
						fInsereZ22(aDados2,'2')
						//HabiCel(.T.,oReport)
						aFill(aDados2,nil)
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

		// Imprime os pedidos de venda.
		
		If Len(aVendas) > 0
			
			nEl := Ascan(aVendas, {|e| e[1] == dDataVenc})
			IF nEl > 0
				/*If nImprPV == 1  // Sint้tico.
					nX := 0
					nValor := 0
					Do While nEl <= Len(aVendas) .And. aVendas[nEl, 1] == dDataVenc
						nValor += aVendas[nEl, 2]
						nEl++
						nX++
					EndDo

					nDispon += nValor
					aDados2[DT_VENC]    := DtoC(dDataVenc)
					aDados2[DESC_TOTAL] := STR0023 + " - " + cValToChar(nX) + " " + STR0054 // "Pedidos de Vendas" "pedido(s)"
					aDados2[VL_REC]     := nValor
					aDados2[VL_DIS]     := nDispon

					IF mv_par02 != 1
						dbSelectArea("SM2")
						Seek dDataVenc
						aDados2[TAXA] := &('SM2->M2_MOEDA' + cSuf)
					EndIF

					lBxFut := .T.
					lImpDev := .T.
					//HabiCel(.F.,oReport)
					//oSection2:PrintLine()
					//HabiCel(.T.,oReport)
					aFill(aDados2, nil)
					nTotTitR += nValor
				Else*/
					Do While nEl <= Len(aVendas) .And. aVendas[nEl, 1] == dDataVenc

						aDados2[DT_VENC] := DtoC(dDataVenc)
						aDados2[TITUL]   := If(Len(aSelFil) > 1, aVendas[nEl, 6] + " - ", "") + aVendas[nEl, 5]
						aDados2[TIPO]    := STR0052 // "PV"

						SC5->(dbSetOrder(1))  // C5_FILIAL, C5_NUM.
						If SC5->(dbSeek(aVendas[nEl, 6] + aVendas[nEl, 5], .F.))
							aDados2[EMISSAO] := SC5->C5_EMISSAO
							aDados2[FORNEC]  := SC5->C5_CLIENTE
							aDados2[LOJA]    := SC5->C5_LOJACLI
							If SC5->C5_TIPO $ "DB"
								SA2->(dbSetOrder(1))  // A2_FILIAL, A2_COD, A2_LOJA.
								If SA2->(msSeek(xFilial() + SC5->(C5_CLIENTE + C5_LOJACLI), .F.))
									aDados2[NOM_FORNEC] := AllTrim(SA2->A2_NOME)
								Endif
							Else
								SA1->(dbSetOrder(1))  // A1_FILIAL, A1_COD, A1_LOJA.
								If SA1->(msSeek(xFilial() + SC5->(C5_CLIENTE + C5_LOJACLI), .F.))
									aDados2[NOM_FORNEC] := AllTrim(SA1->A1_NOME)
								Endif
							Endif
						Endif

						nValor := aVendas[nEl, 2]
						nDispon += nValor
						aDados2[VL_REC] := nValor
						aDados2[VL_DIS] := nDispon

						IF mv_par02 != 1
							dbSelectArea("SM2")
							Seek dDataVenc
							aDados2[TAXA] := &('SM2->M2_MOEDA' + cSuf)
						EndIF

						lBxFut := .T.
						lImpDev := .T.
						//oSection2:PrintLine()
						fInsereZ25(aDados2)
						aFill(aDados2, nil)
						nTotTitR += nValor

						nEl++
					EndDo

				//Endif
			EndIF
		EndIF

		// Imprime os pedidos de compra.
		IF Len(aCompras) > 0
			nEl := Ascan(aCompras, {|e| e[1] == dDataVenc})
			IF nEl > 0
				/*If nImprPC == 1  // Sint้tico.
					nX := 0
					nValor := 0
					Do While nEl <= Len(aCompras) .And. aCompras[nEl, 1] == dDataVenc
						nValor += aCompras[nEl, 2]
						nEl++
						nX++
					EndDo

					nDispon -= nValor
					aDados2[DT_VENC]    := DtoC(dDataVenc)
					aDados2[DESC_TOTAL] := STR0024 + " - " + cValToChar(nX) + " " + STR0054 // "Pedidos de Compras" "pedido(s)"
					aDados2[VL_PAG]     := nValor
					aDados2[VL_DIS]     := nDispon

					IF mv_par02 != 1
						dbSelectArea("SM2")
						Seek dDataVenc
						aDados2[TAXA] := &('SM2->M2_MOEDA' + cSuf)
					EndIF

					lBxFut := .T.
					lImpDev := .T.
					//HabiCel(.F.,oReport)
					//oSection2:PrintLine()
					//HabiCel(.T.,oReport)
					aFill(aDados2, nil)
					nTotTitP += nValor
				Else*/
					Do While nEl <= Len(aCompras) .And. aCompras[nEl, 1] == dDataVenc

						aDados2[DT_VENC] := DtoC(dDataVenc)
						aDados2[TITUL]   := If(Len(aSelFil) > 1, aCompras[nEl, 6] + " - ", "") + aCompras[nEl, 5]
						aDados2[TIPO]    := STR0053 // "PC"

						SC7->(dbSetOrder(1))  // C7_FILIAL, C7_NUM, C7_ITEM, C7_SEQUEN.
						If SC7->(dbSeek(aCompras[nEl, 6] + aCompras[nEl, 5], .F.))
							aDados2[EMISSAO] := SC7->C7_EMISSAO
							aDados2[FORNEC]  := SC7->C7_FORNECE
							aDados2[LOJA]    := SC7->C7_LOJA
							SA2->(dbSetOrder(1))  // A2_FILIAL, A2_COD, A2_LOJA.
							If SA2->(msSeek(xFilial() + SC7->(C7_FORNECE + C7_LOJA), .F.))
								aDados2[NOM_FORNEC] := AllTrim(SA2->A2_NOME)
							Endif
						Endif

						nValor := aCompras[nEl, 2]
						nDispon -= nValor
						aDados2[VL_PAG] := nValor
						aDados2[VL_DIS] := nDispon

						IF mv_par02 != 1
							dbSelectArea("SM2")
							Seek dDataVenc
							aDados2[TAXA] := &('SM2->M2_MOEDA' + cSuf)
						EndIF

						lBxFut := .T.
						lImpDev := .T.
						//oSection2:PrintLine()
						fInsereZ26(aDados2)
						aFill(aDados2, nil)
						nTotTitP += nValor

						nEl++
					EndDo
				//Endif
			EndIF
		EndIF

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
					aDados2[TAXA] := &('SM2->M2_MOEDA'+cSuf)
				EndIf

				If !lAchou
					aDados2[DT_VENC] := FJA->FJA_DATAPR
				EndIf
				aDados2[DT_VENC] := FJA->FJA_DATAPR
				aDados2[PREFIXO]	:= ""
				aDados2[TITUL]		:= FJA->FJA_SOLFUN
				aDados2[EMISSAO]	:= FJA->FJA_DATA
				aDados2[FORNEC]		:= FJA->FJA_FORNEC
				aDados2[NOM_FORNEC]	:= SubStr(GetAdvFVal("SA2","A2_NOME",xFilial("SA2")+FJA->(FJA_FORNEC+FJA_LOJA),1,"",.T.),1,25)
				aDados2[HISTORICO]	:= SubStr(FJA->FJA_OBSERV,1,40)
				aDados2[VL_ORIG]	:= XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)
				aDados2[VL_PAG]		:= XMoeda(FJA->FJA_VALOR,Val(FJA->FJA_MOEDA),MV_PAR02,dDataVenc)
				aDados2[VL_DIS]		:= nDispon

				lBxFut := .T.
				lImpDev := .T.
				//oSection2:PrintLine()

				aFill(aDados2,Nil)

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
		/*If nTotTitR !=0 .or. nTotTitP != 0
			oReport:SkipLine()
			aDados2[DESC_TOTAL] := STR0025 + DtoC(dDataVenc) // "Total Do Dia ---> "
			aDados2[VL_PAG] := nTotTitP
			aDados2[VL_REC] := nTotTitR
			aDados2[VL_DIS] := nDispon
			lBxFut := .T.
			lImpDev := .T.
			HabiCel(.F.,oReport)
			oSection2:PrintLine()
			HabiCel(.T.,oReport)
			aFill(aDados2,nil)
			oReport:SkipLine()
			nTotGTitR += nTotTitR
			nTotGTitP += nTotTitP
			nTotTitP := 0
			nTotTitR := 0
		Endif*/
	Next nY

	//oReport:SkipLine()
	/*aDados2[DESC_TOTAL] := STR0026  //"Total Geral  --->"
	aDados2[VL_PAG] := nTotGTitP+nApagVenc
	aDados2[VL_REC] := nTotGTitR+nTotFutR+nArecVenc
	aDados2[VL_DIS] := nDispon*/

	//HabiCel(.F.,oReport)
	lBxFut := .T.
	lImpDev := .T.
	/*oSection2:PrintLine()
	HabiCel(.T.,oReport)*/
	aFill(aDados2,nil)

	//oSection2:Finish()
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

Ferase(cArqSEH+OrdBagExt())
Ferase(cArqSEG+OrdBagExt())
Ferase(cArqSE5+OrdBagExt())
Ferase(cArqSE2+OrdBagExt())
Ferase(cArqSE1+OrdBagExt())
Ferase(cArqSE3+OrdBagExt())
Ferase(cArqSE8+OrdBagExt())
Ferase(cArqSA6+OrdBagExt())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณListaES    ณ Autor ณ Andrea Verissimo      ณ Data ณ17/12/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤ--ฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณEssa funcao checa se o registro tem algum movimento bancario ณฑฑ
ฑฑณ          ณdo tipo ES.                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ.F. - em caso de nao listar o titulo pq ele tem ESTORNO.     ณฑฑ
ฑฑณ          ณ.T. - listar o titulo pq nao tenho ESTORNO.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNro da Filial, Prefixo, Numero, Parcela                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ListaES(cChavES)
Local cRetorno := .T.
Local aArea    := GetArea()

Static cAliasListaES := Nil

If cAliasListaES == Nil
	cAliasListaES := Criatrab(,.F.)
Endif

Default cChavES := ""

If !Empty(cChavES)
	BeginSql Alias cAliasListaES
		SELECT SE5.E5_FILIAL, SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA
		FROM %table:SE5% SE5
		WHERE SE5.E5_FILIAL + SE5.E5_PREFIXO + SE5.E5_NUMERO + SE5.E5_PARCELA = %exp:cChavES%
		AND SE5.E5_TIPODOC = "ES"
		AND SE5.%notDel%
		ORDER BY %Order:SE5%
	EndSql

	If !(cAliasListaES)->(Eof())
		cRetorno := .F.
	EndIf

	(cAliasListaES)->(DbCloseArea())
Endif

RestArea(aArea)

Return (cRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFLUXOV2   บAutor  ณWillian Wamser Rosa    บ Data ณ  25/09/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aVendas da fun็ใo fc020Venda e altera   บฑฑ
ฑฑบDesc.     ณa data de vencimento das parcelas do pedido conforme a      บฑฑ
ฑฑบDesc.     ณquantidade de dias do parametro VEDF140XDT.			      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltAvenda(aVendas)

	Local aCopia:={}
	Local i:=1
	Local nNumDias:=SuperGetMV("VEDF140XDT",.F.,"/C/D/")

	aCopia:=aClone(aVendas)

	While(i<=Len(aCopia))
		aCopia[i][1]:=DataValida(DaySum(aCopia[i][1],nNumDias),.T.)
		i+=1
	EndDo
	
Return aCopia

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  25/09/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z22. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ22(aDados,cTpCliFor)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE NATUREZA	16
	#DEFINE TAM_DADOS2	16  */
	
	//Conout("")
	//Conout("fInsereZ22 Titulo: "+aDados[TITUL])
	//Conout("fInsereZ22 Cliente: "+aDados[FORNEC]+" "+aDados[LOJA])
	//Conout("fInsereZ22 Tipo Cliente/Fornecedor: "+cTpCliFor)
	Conout("Entrada fInsereZ22: "+cValToChar(Date())+"-"+cValToChar(Time()))
	
	Reclock("Z22" , .T.)

		Z22->Z22_FILIAL:=xFilial("Z22")
		Z22->Z22_DTREF:=aDados[DT_VENC]
		Z22->Z22_PRF:=aDados[PREFIXO]
		Z22->Z22_DOC:=aDados[TITUL]
		Z22->Z22_TIPO:=aDados[TIPO]
		Z22->Z22_DTEMIS:=aDados[EMISSAO]
		Z22->Z22_CLIFOR:=aDados[FORNEC]
		Z22->Z22_LCLFOR:=aDados[LOJA]
		Z22->Z22_HISTOR:=aDados[HISTORICO]
		Z22->Z22_VORIG:=aDados[VL_ORIG]
		Z22->Z22_VPAGAR:=aDados[VL_PAG]
		Z22->Z22_VRECEB:=aDados[VL_REC]
		Z22->Z22_VDISPO:=aDados[VL_DIS]
		Z22->Z22_DTFLUX:=Date()
		Z22->Z22_NATURE:=aDados[NATUREZA]
		Z22->Z22_TPCLFO:=cTpCliFor

		Z22_DTCADA:=Date()
		Z22_HRCADA:=Time()
		Z22_NUSUCA:="PROTHEUS"

		Z22_DTALTE:=Date()
		Z22_HRALTE:=Time()
		Z22_NUSUAL:="PROTHEUS"
		
	Z22->(MSUnlock())

	Conout("Saida fInsereZ22: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  05/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z22 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ22()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z22")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z22_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z22_FILIAL='"+xFilial("Z22")+"' "

	If Select("QRYZ22") <> 0
		QRYZ22->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ22"

	If(QRYZ22->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z22")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z22_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z22_FILIAL='"+xFilial("Z22")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  06/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z23 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ23()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z23")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z23_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z23_FILIAL='"+xFilial("Z23")+"' "

	If Select("QRYZ23") <> 0
		QRYZ23->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ23"

	If(QRYZ23->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z23")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z23_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z23_FILIAL='"+xFilial("Z23")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  06/09/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z23. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ23(aDados)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE TAM_DADOS2	15  */
	
	Conout("Entrada fInsereZ23: "+cValToChar(Date())+"-"+cValToChar(Time()))

	Reclock("Z23" , .T.)

		Z23->Z23_FILIAL:=xFilial("Z23")		
		Z23->Z23_DCONTA:=aDados[DESC_TOTAL]
		Z23->Z23_VDISPO:=aDados[VL_DIS]
		Z23->Z23_DTFLUX:=Date()
		
	Z23->(MSUnlock())

	Conout("Entrada fInsereZ23: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  06/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z24 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ24()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z24")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z24_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z24_FILIAL='"+xFilial("Z24")+"' "

	If Select("QRYZ24") <> 0
		QRYZ24->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ24"

	If(QRYZ24->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z24")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z24_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z24_FILIAL='"+xFilial("Z24")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  06/09/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z24. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ24(aDados)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE TAM_DADOS2	15  */
	
	Conout("Entrada fInsereZ24: "+cValToChar(Date())+"-"+cValToChar(Time()))

	Reclock("Z24" , .T.)

		Z24->Z24_FILIAL:=xFilial("Z24")		
		Z24->Z24_DESCRI:=aDados[DESC_TOTAL]
		Z24->Z24_VORIG:=aDados[VL_ORIG]
		Z24->Z24_VRECEB:=aDados[VL_REC]
		Z24->Z24_VDISPO:=aDados[VL_DIS]
		Z24->Z24_DTFLUX:=Date()
		Z24->Z24_DTREF:=aDados[DT_VENC]
		
	Z24->(MSUnlock())

	Conout("Saida fInsereZ24: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  06/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z25 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ25()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z25")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z25_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z25_FILIAL='"+xFilial("Z25")+"' "

	If Select("QRYZ25") <> 0
		QRYZ25->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ25"

	If(QRYZ25->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z25")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z25_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z25_FILIAL='"+xFilial("Z25")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  06/09/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z25. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ25(aDados)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE TAM_DADOS2	15  */
	
	Conout("Entrada fInsereZ25: "+cValToChar(Date())+"-"+cValToChar(Time()))

	Reclock("Z25" , .T.)

		Z25->Z25_FILIAL:=xFilial("Z25")		
		Z25->Z25_NUM:=aDados[TITUL]
		Z25->Z25_CLIENT:=aDados[FORNEC]
		Z25->Z25_LOJCLI:=aDados[LOJA]
		Z25->Z25_TIPO:=aDados[TIPO]
		Z25->Z25_DTEMIS:=aDados[EMISSAO]
		Z25->Z25_DTREF:=CTOD(aDados[DT_VENC])
		Z25->Z25_VRECEB:=aDados[VL_REC]
		Z25->Z25_VDISPO:=aDados[VL_DIS]
		Z25->Z25_DTFLUX:=Date()
				
	Z25->(MSUnlock())

	Conout("Saida fInsereZ25: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  07/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z26 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ26()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z26")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z26_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z26_FILIAL='"+xFilial("Z26")+"' "

	If Select("QRYZ26") <> 0
		QRYZ26->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ26"

	If(QRYZ26->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z26")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z26_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z26_FILIAL='"+xFilial("Z26")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  07/09/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z26. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ26(aDados)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE TAM_DADOS2	15  */
	
	Conout("Entrada fInsereZ26: "+cValToChar(Date())+"-"+cValToChar(Time()))

	Reclock("Z26" , .T.)

		Z26->Z26_FILIAL:=xFilial("Z26")		
		Z26->Z26_NUM:=aDados[TITUL]
		Z26->Z26_FORNEC:=aDados[FORNEC]
		Z26->Z26_LOJFOR:=aDados[LOJA]
		Z26->Z26_TIPO:=aDados[TIPO]
		Z26->Z26_DTEMIS:=aDados[EMISSAO]
		Z26->Z26_DTREF:=CTOD(aDados[DT_VENC])
		Z26->Z26_VPAGAR:=aDados[VL_PAG]
		Z26->Z26_VDISPO:=aDados[VL_DIS]
		Z26->Z26_DTFLUX:=Date()
				
	Z26->(MSUnlock())
		
	Conout("Saida fInsereZ26: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  07/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z27 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ27()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z27")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z27_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z27_FILIAL='"+xFilial("Z27")+"' "

	If Select("QRYZ27") <> 0
		QRYZ27->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ27"

	If(QRYZ27->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z27")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z27_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z27_FILIAL='"+xFilial("Z27")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  07/09/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z27. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ27(aDados)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE TAM_DADOS2	15  */
	
	Conout("Entrada fInsereZ27: "+cValToChar(Date())+"-"+cValToChar(Time()))
	
	Reclock("Z27" , .T.)

		Z27->Z27_FILIAL:=xFilial("Z27")		
		Z27->Z27_DESCRI:=aDados[DESC_TOTAL]
		Z27->Z27_VPAGAR:=aDados[VL_PAG]
		Z27->Z27_VRECEB:=aDados[VL_REC]
		Z27->Z27_DTFLUX:=Date()
				
	Z27->(MSUnlock())

	Conout("Saida fInsereZ27: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  07/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro na tabela Z28 referente บฑฑ
ฑฑบDesc.     ณao fluxo de caixa da data do dia atual e apaga se existir.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDeleteZ28()

	Local cQry:=""
	Local cQryDel:=""
	Local nStatusDel:=0

	cQry+=" SELECT "
	cQry+=" 	R_E_C_N_O_ "
	cQry+=" FROM "
 	cQry+=" 	"+RetSqlName("Z28")+" "
	cQry+=" WHERE "
 	cQry+=" 	Z28_DTFLUX='"+DtoS(Date())+"' "
	cQry+="		AND "
	cQry+=" 	D_E_L_E_T_<>'*' "
	cQry+="		AND "
	cQry+=" 	Z28_FILIAL='"+xFilial("Z28")+"' "

	If Select("QRYZ28") <> 0
		QRYZ28->(dbCloseArea())
	End

	cQry := ChangeQuery(cQry)
    TCQUERY cQry NEW ALIAS "QRYZ28"

	If(QRYZ28->(!Eof()))
       
		cQryDel+=" UPDATE "
  		cQryDel+=" 	"+RetSqlName("Z28")+" "
 		cQryDel+=" SET "
		cQryDel+=" 	D_E_L_E_T_='*', "
		cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
 		cQryDel+=" WHERE  "
		cQryDel+=" 	Z28_DTFLUX='"+DtoS(Date())+"' "
		cQryDel+=" 	AND "
		cQryDel+=" 	Z28_FILIAL='"+xFilial("Z28")+"' "
		cQryDel+=" 	AND "
		cQryDel+="	D_E_L_E_T_<>'*' ";
		
		nStatusDel := TCSqlExec(cQryDel)
   
        If (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  07/09/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que recebe o aDados e insere os dados na tabela Z28. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ28(aDados)

	/*#DEFINE DT_VENC		1
	#DEFINE PREFIXO		2
	#DEFINE TITUL		3
	#DEFINE TIPO		4
	#DEFINE EMISSAO		5
	#DEFINE FORNEC		6
	#DEFINE LOJA		7
	#DEFINE DESC_TOTAL	8
	#DEFINE NOM_FORNEC	9
	#DEFINE HISTORICO	10
	#DEFINE VL_ORIG		11
	#DEFINE VL_PAG		12
	#DEFINE VL_REC		13
	#DEFINE VL_DIS		14
	#DEFINE TAXA		15
	#DEFINE TAM_DADOS2	15  */
	
		
	Conout("Entrada fInsereZ28: "+cValToChar(Date())+"-"+cValToChar(Time()))

	Reclock("Z28" , .T.)

		Z28->Z28_FILIAL:=xFilial("Z28")		
		Z28->Z28_DESCRI:=aDados[DESC_TOTAL]
		Z28->Z28_VPAGAR:=aDados[VL_PAG]
		Z28->Z28_VRECEB:=aDados[VL_REC]
		Z28->Z28_VDISPO:=aDados[VL_DIS]
		Z28->Z28_DTFLUX:=Date()
				
	Z28->(MSUnlock())

	Conout("Saida fInsereZ28: "+cValToChar(Date())+"-"+cValToChar(Time()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGRAFLU   บAutor  ณWillian Wamser Rosa    บ Data ณ  22/10/20 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para usar os parโmetros no schedule				  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function SchedDef(cTexto)
Local aParam := {}

aParam := {	"P"			,;	//Tipo R para relatorio P para processo
				"GRAFLU"	,;	//Nome do grupo de perguntas (SX1)
				Nil			,;	//cAlias (para Relatorio)
				Nil			,;	//aArray (para Relatorio)
				Nil			}	//Titulo (para Relatorio)

Return aParam

User function fLog(cTexto)
  
    local nHandle := FCREATE("\LOGWILLIAN.txt")
  
    if nHandle = -1
        conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
    else
        FWrite(nHandle, cTexto + CRLF)
        FClose(nHandle)
    endif
 
return
