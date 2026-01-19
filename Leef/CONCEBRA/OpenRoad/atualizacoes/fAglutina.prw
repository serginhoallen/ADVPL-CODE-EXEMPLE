#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAglutina  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/01/29	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para realizar aglutinacao dos titulos por vencimento ¦¦¦
¦¦¦e gerar um novo titulo											      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fAglutina(lJob,cToday)
	local aArea := getArea()
	default cToday := ""

	if !lJob
		oProcess := MsNewProcess():New({|| fExcAgl(oProcess,lJob,cToday)}, "Processando "+cToday, "Aguarde...", .T.)
		oProcess:Activate()
	else
		fExcAgl(Nil,lJob)
	endif
	restArea(aArea)
return

static function fExcAgl(oProcess,lJob,cToday)
	local lRet := .T.
	local prefixo := 1
	local aPrefixos := {}

	local aArea := getArea()
	local nTotal := 0
	//local cToday := DtoS(date())

	private cJob := ""

	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.F.

	Default lJob        := .F.

	If ! lJob  .And. Select("SX2") == 0 // Via JOB
		lJob := .T.
	endif

	if lJob	
		RpcSetType(3)	
		PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" TABLES "SE1" 

		cToday := DtoS(DaySum(date(),1))

		cJob := "Automatico - "
	endif

	/*Escrita do Log fAglutina*/
	u_GwLog("\openroad\fAglutina.log",cJob+ "Inicio do Programa  - " + DtoC(StoD(cToday)))

	aPrefixos := fGetPre()

	if Empty(aPrefixos)
		u_GwLog("\openroad\fAglutina.log",cJob+"Nao existem prefixos para aglutinar")
		u_GwLog("\openroad\fAglutina.log",cJob+"fAglutina "+cJob+" finalizado com sucesso")
		restArea(aArea)
		return 
	endif

	nTotal := len(aPrefixos)

	if !lJob
		oProcess:SetRegua1(nTotal)
	endif

	begin Transaction

		for prefixo := 1 to nTotal
			
			if !lJob
				oProcess:IncRegua1("Executando prefixo " + cValToChar(prefixo) + " de " + cValToChar(nTotal) + "...")
			endif
			
			cPrefixo := aPrefixos[prefixo]
			lRet := u_fCompensa(oProcess,cPrefixo,cToday,lJob,cJob)
			lRet := fExecuta(oProcess,cPrefixo,cToday,lJob)

		next prefixo

	end Transaction

	if lRet
		u_GwLog("\openroad\fAglutina.log",cJob+"fAglutina finalizado com SUCESSO")
	else
		u_GwLog("\openroad\fAglutina.log",cJob+"fAglutina finalizado com ERRO")
	endif

	restArea(aArea)
return

static function fExecuta(oProcess,cPrefixo,cToday,lJob)
	local lRet := .T.

	local aArea := getArea()

	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	local lTitulos := .F.
	local SaldoTotal := 0

	local nTitulo := 0
	local nTotal := 0
	
	u_GwLog("\openroad\fAglutina.log",cJob+">>>>>>INICIO fExecuta")
	
	//Buscar informacoes do prefixo
	aFormPgt := u_fCarPrefixo("",cPrefixo)

	if Empty(aFormPgt)
		//Erros tratados na funcao fCarPrefixo
		u_GwLog("\openroad\fAglutina.log",cJob+"Nao foi possivel carregar o prefixo: "+alltrim(cPrefixo))
		lRet := .F.
	endif

	//gwPrefixo := aFormPgt[1]
	gwPrefixo := cPrefixo
	gwNaturez := aFormPgt[2]
	//gwAceito  := aFormPgt[3]
	gwCliente := aFormPgt[3]
	gwLoja	  := aFormPgt[4]
	gwFormPgt := aFormPgt[5]
	gwAtivo   := aFormPgt[6]
	
	
	gwParcela := 'FAT'
	gwTipo := 'DP'

	gwNumero := u_fNumAgl(cPrefixo,gwParcela,gwTipo)

	//Chave de aglutinacao
	gwAGLKey := gwPrefixo+cToday+gwPrefixo+gwNumero+gwParcela+gwTipo

	cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.R_E_C_N_O_," +cEoL
	cQuery += "SE1.E1_SALDO,SE1.E1_XOPKEY,SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_CCUSTO " + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+cPrefixo+"' " + cEoL 
	cQuery += "AND SE1.E1_TIPO = 'DP'"+ cEoL
	cQuery += "AND SE1.E1_SALDO <> 0"+ cEoL
	cQuery += "AND SE1.E1_VENCREA = '"+cToday+"'" +cEoL
	cQuery += "AND SE1.E1_XAGLKEY = ''"+cEoL
	cQuery += "AND SE1.E1_XOPKEY <> ''" +cEoL 

	MemoWrite("C:\temp\fAglutina.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSE1") > 0                       
		XSE1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSE1" 

	if !lJob
		Count To nTotal
		oProcess:SetRegua2(nTotal)

		XSE1->(DbGoTop())
	endif

	while XSE1->(!Eof())
		//TITFil := XSE1->E1_FILIAL
		TITPre := XSE1->E1_PREFIXO
		TITNum := XSE1->E1_NUM
		TITPar := XSE1->E1_PARCELA
		TITTip := XSE1->E1_TIPO
		TITRec := XSE1->R_E_C_N_O_
		TITSal := XSE1->E1_SALDO
		//TITOpk := XSE1->E1_XOPKEY

		TITCli := XSE1->E1_CLIENTE
		TITLoj := XSE1->E1_LOJA
		TITCCu := XSE1->E1_CCUSTO

		//aAdd(aTitulos,{TITFil,TITPre,TITNum,TITPar,TITTip,TITRec,TITSal,TITOpk})

		DBSelectArea("SE1")
		SE1->(DbGoTo(TITRec))

		SE1->(RecLock("SE1",.F.))
		E1_XAGLKEY := gwAGLKey
		SE1->(MsUnlock())

		HistBx := 'BX AUT AGLUTINCACAO '+DtoC(StoD(cToday))
		gwMotBx := 'DAC'
		gwOp = 3 //Aglutinacao
		gwOpc := 3 //Realizar baixa de titulo
		lRet := u_fBaixa(TITPre,TITNum,TITPar,TITTip,TITCli,TITLoj,TITCCu,TITSal,HistBx,gwMotBx,gwOp,gwOpc)
		if !lRet
			DisarmTransaction()
		endif

		if !lJob
			nTitulo++
			oProcess:IncRegua2("Baixando titulo " + cValToChar(nTitulo) + " de " + cValToChar(nTotal) + "...")
		endif

		SaldoTotal += TITSal

		lTitulos := .T.

		XSE1->(DbSkip())
	enddo

	if !lTitulos
		u_GwLog("\openroad\fAglutina.log",cJob+"Nao existem titulos para aglutinar")
		restArea(aArea)
		return .T.
	endif


	//Definir os demais campos do novo titulo
	gwEmissao := StoD(cToday)
	gwVencment := StoD(cToday)
	gwVencReal := StoD(cToday)

	gwCCusto := ""

	gwDtCont := StoD("")

	gwDtIn := date()
	gwHrIn := time()

	gwHist := "Titulo Aglutinado Venc Real: "+DtoC(StoD(cToday))

	gwDtGeracao := StoD("")
	gwHrGeracao := ""

	gwFormPgt := ""

	gwDtMov := StoD("")
	gwOPKey := ""

	aArray := {;
	{ "E1_PREFIXO"  , gwPrefixo         , NIL },;
	{ "E1_NUM"      , gwNumero          , NIL },;
	{ "E1_PARCELA"  , gwParcela			, NIL },;
	{ "E1_TIPO"     , gwTipo            , NIL },;
	{ "E1_NATUREZ"  , gwNaturez         , NIL },;
	{ "E1_CLIENTE"  , gwCliente         , NIL },;
	{ "E1_LOJA"     , gwLoja            , NIL },;
	{ "E1_EMISSAO"  , gwEmissao			, NIL },;
	{ "E1_VENCTO"   , gwVencment		, NIL },;
	{ "E1_VENCREA"  , gwVencReal		, NIL },;
	{ "E1_CCUSTO"	, gwCCusto			, NIL },;
	{ "E1_XDTCON"	, gwDtCont			, NIL },; //Data contabil
	{ "E1_XDTINP"	, gwDtIn			, NIL },; //Data inpu
	{ "E1_XHRINP"	, gwHrIn			, NIL },; //Hora input
	{ "E1_HIST"		, gwHist			, NIL },;
	{ "E1_VALOR"	, SaldoTotal		, NIL },;
	{ "E1_VLCRUZ"   , SaldoTotal		, NIL },;	
	{ "E1_XDTGER"   , gwDtGeracao		, NIL },; //Data Geracao OpenRoad
	{ "E1_XHRGER"   , gwHrGeracao		, NIL },; //Hora Geracao OpenRoad
	{ "E1_XPGTOP"   , gwFormPgt			, NIL },; //Forma Pagamento OpenRoad
	{ "E1_XDTMOV"   , gwDtMov			, NIL },; //Data de movimentacao aceite TRF
	{ "E1_XOPKEY"   , gwOPKey			, NIL },;  //Chave do Open Road PRACA + PREFIXO + SIGLA + DT CONTABIL + DT MOVIMENTO
	{ "E1_XAGLKEY"  , gwAGLKey			, NIL }}

	gwOpc := 3 //Escrever Titulo

	lRet := u_fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,SaldoTotal,gwHist,gwOpc)

	if !lRet
		u_GwLog("\openroad\fAglutina.log",cJob+"Nao foi possivel incluir o titulo novo AGLUTINADO")
		DisarmTransaction()
	endif
	
	
	u_GwLog("\openroad\fAglutina.log",cJob+"<<<<<<FIM  fExecuta")
	
	restArea(aArea)
return lRet



static function fGetPre()
	local aPrefixos := {}
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	u_GwLog("\openroad\fAglutina.log",cJob+">>>>>>INICIO fGetPre")

	cQuery := "SELECT DISTINCT(ZZC_PREFIX) AS ZZC_PREFIX" + cEoL
	cQuery += "FROM "+RetSqlName("ZZC")+" ZZC"+ cEoL
	cQuery += "WHERE ZZC.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND ZZC.ZZC_AGLUTI = '1'" + cEoL

	MemoWrite("C:\temp\fGetPre.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZC") > 0                       
		XZZC->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZC" 

	while XZZC->(!Eof())
		Prefixo := XZZC->ZZC_PREFIX


		aAdd(aPrefixos,Prefixo)

		XZZC->(DbSkip())
	enddo
	
	u_GwLog("\openroad\fAglutina.log",cJob+"<<<<<<FIM  fGetPre")

return aPrefixos

