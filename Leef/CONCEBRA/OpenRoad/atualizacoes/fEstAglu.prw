#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEstAglu  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/02/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para estornar aglutinacao dos titulos por vencimento ¦¦¦
¦¦¦e gerar um novo titulo											      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fEstAglu()
	local aArea := getArea()
	
	Processa({|| fExcEst()}, "Executando Estorno...")
	
	restArea(aArea)
return

static function fExcEst()
	local aArea := getArea()

	local lRet := .T.

	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	local AGLTip := ""

	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.F.

	//Campos do titulo aglutinado
	AGLPre := SE1->E1_PREFIXO
	AGLNum := SE1->E1_NUM
	AGLPar := SE1->E1_PARCELA
	AGLTip := SE1->E1_TIPO
	AGLNat := SE1->E1_NATUREZ
	AGLCli := SE1->E1_CLIENTE
	AGLLoj := SE1->E1_LOJA
	AGLEmi := SE1->E1_EMISSAO
	AGLVen := SE1->E1_VENCTO
	AGLVRe := SE1->E1_VENCREA
	AGLCus := SE1->E1_CCUSTO
	AGLDCo := SE1->E1_XDTCON
	AGLDIn := SE1->E1_XDTINP
	AGLHIn := SE1->E1_XHRINP
	AGLHis := SE1->E1_HIST
	AGLVal := SE1->E1_VALOR
	AGLVCr := SE1->E1_VLCRUZ
	AGLDGe := SE1->E1_XDTGER
	AGLHGe := SE1->E1_XHRGER
	AGLPOp := SE1->E1_XPGTOP
	AGLKey := SE1->E1_XAGLKEY

	if AGLPar <> 'FAT'
		MsgStop("Erro ao tentar estornar Aglutinacao nao e um titulo Algutinado, titulos Aglutinados possuem a parcela igual a FAT","Erro Estorno Aglutinacao (fEstAglu)")
		restArea(aArea)
		return
	endif

	if Empty(AGLKey)
		MsgStop("Erro ao tentar estornar Aglutinacao o titulo nao possui chave de Aglutinacao","Erro Estorno Aglutinacao (fEstAglu)")
		restArea(aArea)
		return
	endif

	Begin Transaction

		lRet := fEstBx(AGLPre,AGLVRe,AGLKey)

		if !lRet
			DisarmTransaction()
			MsgStop("Erro ao tentar excluir baixa do titulo","Erro Baixa (fEstAglu)")
			restArea(aArea)
			return
		endif

		lRet := fEstComp(AGLPre,DtoS(AGLVRe))

		if !lRet
			MsgStop("Erro ao tentar estornar compensacao","Erro Compensacao (fEstAglu)")
			DisarmTransaction()
			restArea(aArea)
			return
		endif

		//Exclusao do titulo aglutinado
		aArray := {;
		{ "E1_PREFIXO"  , AGLPre         	, NIL },;
		{ "E1_NUM"      , AGLNum         	, NIL },;
		{ "E1_PARCELA"  , AGLPar			, NIL },;
		{ "E1_TIPO"     , AGLTip            , NIL },;
		{ "E1_NATUREZ"  , AGLNat         	, NIL },;
		{ "E1_CLIENTE"  , AGLCli          	, NIL },;
		{ "E1_LOJA"     , AGLLoj            , NIL },;
		{ "E1_EMISSAO"  , AGLEmi			, NIL },;
		{ "E1_VENCTO"   , AGLVen			, NIL },;
		{ "E1_VENCREA"  , AGLVRe			, NIL },;
		{ "E1_CCUSTO"	, AGLCus			, NIL },;
		{ "E1_XDTCON"	, AGLDCo			, NIL },; 	//Data contabil
		{ "E1_XDTINP"	, AGLDIn			, NIL },; 	//Data inpu
		{ "E1_XHRINP"	, AGLHIn			, NIL },;	//Hora input
		{ "E1_HIST"		, AGLHis			, NIL },;
		{ "E1_VALOR"	, AGLVal			, NIL },;
		{ "E1_VLCRUZ"   , AGLVCr			, NIL },;	
		{ "E1_XDTGER"   , AGLDGe			, NIL },; //Data Geracao OpenRoad
		{ "E1_XHRGER"   , AGLHGe			, NIL },; //Hora Geracao OpenRoad
		{ "E1_XPGTOP"   , AGLPOp			, NIL }} //Forma Pagamento OpenRoad

		gwOpc := 5 // Exclusão de Titulo
		lRet := u_fEscreveTitulo(aArray,AGLPre,AGLNum,AGLPar,AGLTip,AGLCli,AGLLoj,AGLCus,AGLVal,AGLHis,gwOpc)

		if !lRet
			DisarmTransaction()
			MsgStop("Erro ao tentar excluir o titulo","Erro Titulo nao Excluido(fEstAglu)")
			restArea(aArea)
			return
		endif

	End Transaction

	restArea(aArea)
return 

static function fEstBx(AGLPre,AGLVRe,AGLKey)

	local lRet := .T.

	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	local nTotal := 0
	local nAtual := 0

	Local aArea := getArea()


	cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.R_E_C_N_O_," +cEoL
	cQuery += "SE1.E1_SALDO,SE1.E1_VALOR,SE1.E1_XOPKEY,SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_CCUSTO,SE1.E1_HIST " + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+AGLPre+"' " + cEoL 
	cQuery += "AND SE1.E1_TIPO = 'DP'"+ cEoL
	cQuery += "AND SE1.E1_VENCREA = '"+DtoS(AGLVRe)+"'" +cEoL
	cQuery += "AND SE1.E1_XAGLKEY = '"+AGLKey+"'"+cEoL
	cQuery += "AND SE1.E1_XOPKEY <> ''" +cEoL 
	cQuery += "AND SE1.E1_PARCELA <> 'FAT'" +cEoL 
	cQuery += "AND SE1.E1_BAIXA <> ''"+cEoL 

	MemoWrite("C:\temp\fAglutina.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSE1") > 0                       
		XSE1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSE1" 

	Count To nTotal
	ProcRegua(nTotal)

	XSE1->(DbGoTop())
	//Estorno da baixa dos titulos aglutinados
	while XSE1->(!Eof())

		//TITFil := XSE1->E1_FILIAL
		TITPre := XSE1->E1_PREFIXO
		TITNum := XSE1->E1_NUM
		TITPar := XSE1->E1_PARCELA
		TITTip := XSE1->E1_TIPO
		TITRec := XSE1->R_E_C_N_O_
		TITVal := XSE1->E1_VALOR
		//TITOpk := XSE1->E1_XOPKEY

		TITCli := XSE1->E1_CLIENTE
		TITLoj := XSE1->E1_LOJA
		TITCCu := XSE1->E1_CCUSTO
		TITHis := XSE1->E1_HIST

		nAtual++
		IncProc("Estornando baixa " +cValToChar(nAtual) +" de "+cValToChar(nTotal))

		DBSelectArea("SE1")
		SE1->(DbGoTo(TITRec))

		SE1->(RecLock("SE1",.F.))
		E1_XAGLKEY := ""
		SE1->(MsUnlock())

		gwMotBx := 'DAC'
		gwOp = 3 //Aglutinacao
		gwOpc := 6 //Excluir baixa de titulo

		lRet := u_fBaixa(TITPre,TITNum,TITPar,TITTip,TITCli,TITLoj,TITCCu,TITVal,TITHis,gwMotBx,gwOp,gwOpc)

		XSE1->(DbSkip())
	enddo

	restArea(aArea)
return lRet

static function fEstComp(cPrefixo,cVencRea)
	local lRet := .T.

	local lNCC := .F.

	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	Local aArea := getArea()

	local nTotal := 0
	local nAtual := 0

	cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.R_E_C_N_O_," +cEoL
	cQuery += "SE1.E1_SALDO,SE1.E1_VALOR,SE1.E1_XOPKEY,SE1.E1_CLIENTE,SE1.E1_LOJA,SE1.E1_BAIXA,SE1.E1_VENCREA " + cEoL
	cQuery += "FROM "+RetSqlName("SE1")+" SE1" + cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+cPrefixo+"' " + cEoL 
	cQuery += "AND SE1.E1_TIPO = 'NCC'"+ cEoL
	cQuery += "AND SE1.E1_SALDO = 0"+ cEoL
	cQuery += "AND SE1.E1_VENCREA = '"+cVencRea+"'" +cEoL 
	cQuery += "AND SE1.E1_XOPKEY <> ''" +cEoL 

	MemoWrite("C:\temp\fCompensa.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XNCC") > 0                       
		XNCC->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XNCC" 

	Count To nTotal
	ProcRegua(nTotal)

	XNCC->(DbGoTop())
	while XNCC->(!Eof())
		NCCFil := XNCC->E1_FILIAL
		NCCPre := XNCC->E1_PREFIXO
		NCCNum := XNCC->E1_NUM
		NCCPar := XNCC->E1_PARCELA
		NCCTip := XNCC->E1_TIPO
		NCCCli := XNCC->E1_CLIENTE
		NCCLoj := XNCC->E1_LOJA
		NCCDBx := XNCC->E1_BAIXA
		//NCCRec := XNCC->R_E_C_N_O_
		//NCCSal := XNCC->E1_SALDO
		//NCCVen := XNCC->E1_VENCREA
		NCCOpk := XNCC->E1_XOPKEY

		nAtual++
		IncProc("Estornando compensacao " +cValToChar(nAtual) +" de "+cValToChar(nTotal))

		lRet := fExecuta(NCCFil,NCCPre,NCCNum,NCCPar,NCCTip,NCCDBx,NCCCli,NCCLoj,NCCOpk)

		lNCC := .T.

		XNCC->(DbSkip())
	enddo

	if !lNCC
		//MsgStop("Nao existem titulos a compensar")
		restArea(aArea)
		return .T.
	endif

	restArea(aArea)
return lRet

static function fExecuta(NCCFil,NCCPre,NCCNum,NCCPar,NCCTip,NCCDBx,NCCCli,NCCLoj,NCCOpk)
	local cSeq := ""
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local lRet := .T.

	local aEstorno := {}
	Local cChaveSE5 := ""
	Local cE5TpDoc := "CP"
	Local cNCCTpDoc := "BA"


	Local aArea := getArea()

	cChaveNCC :=  NCCFil + cNCCTpDoc + NCCPre + NCCNum + NCCPar + NCCTip + NCCDBx + NCCCli + NCCLoj+ cSeq

	cQuery := "SELECT MAX(E5_SEQ) AS SEQ" + cEoL
	cQuery += "FROM "+RetSqlName("SE5")+" SE5" + cEoL
	cQuery += "WHERE D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE5.E5_FILIAL+SE5.E5_TIPODOC+SE5.E5_PREFIXO+SE5.E5_NUMERO+SE5.E5_PARCELA+SE5.E5_TIPO+SE5.E5_DATA+SE5.E5_CLIFOR+SE5.E5_LOJA = '"+cChaveNCC+"'" +cEoL

	MemoWrite("C:\temp\fGetSeqA.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSE5") > 0                       
		XSE5->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSE5" 

	if XSE5->(!Eof())
		cSeq := XSE5->SEQ
	else
		MsgAlert( "Nao foi possivel encontra a SE5 chave NCC(A): " +cChaveNCC)
		restArea(aArea)
		return .F.
	endif

	cChaveNCC := cChaveNCC + cSeq

	cQuery := "SELECT SE5.E5_DOCUMEN" + cEoL
	cQuery += "FROM "+RetSqlName("SE5")+" SE5" + cEoL
	cQuery += "WHERE D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SE5.E5_FILIAL+SE5.E5_TIPODOC+SE5.E5_PREFIXO+SE5.E5_NUMERO+SE5.E5_PARCELA+SE5.E5_TIPO+SE5.E5_DATA+SE5.E5_CLIFOR+SE5.E5_LOJA+SE5.E5_SEQ = '"+cChaveNCC+"'" +cEoL

	MemoWrite("C:\temp\fGetSeqB.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XTIT") > 0                       
		XTIT->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XTIT" 

	if XTIT->(!Eof())
		cDocumento := XTIT->E5_DOCUMEN
	else
		MsgAlert( "Nao foi possivel encontra a SE5 chave NCC(B): " +cChaveNCC)
		restArea(aArea)
		return .F.
	endif

	TITPre := SubStr(cDocumento,1,3)
	TITNum := SubStr(cDocumento,4,9)
	TITPar := SubStr(cDocumento,13,3)
	TITTip := SubStr(cDocumento,16,3)

	DbSelectArea("SE1")
	SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

	cChaveTit := NCCFil + NCCCli + NCCLoj + TITPre + TITNum + TITPar + TITTip

	if SE1->(DbSeek(cChaveTit))
		if (SE1->E1_XOPKEY == NCCOpk)
			aSE1 := { SE1->( Recno() ) }
		else
			MsgAlert( "Nao foi possivel titulo compensado chave Open Road: " +NCCOpk)
			restArea(aArea)
			return .F.
		endif

		cChaveSE5 :=  NCCFil + cE5TpDoc + TITPre + TITNum + TITPar + TITTip + NCCDBx + NCCCli + NCCLoj+ cSeq

		SE5->( DbSetOrder( 2 ) ) //E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DtoS(E5_DATA)+E5_CLIFOR+E5_LOJA+E5_SEQ
		If SE5->( MsSeek( cChaveSE5 ) )
			If !Empty( SE5->E5_DOCUMEN )
				aAdd(aEstorno, {{SE5->E5_DOCUMEN},SE5->E5_SEQ})
			endif

		endif

		if empty(aEstorno)
			MsgAlert( "Nao foi possivel encontra a SE5 chave: " +cChaveSE5)
			restArea(aArea)
			return .F.
		endif


		If MaIntBxCR( 3 ,aSE1 ,,,, {.F.,.F.,.F.,.F.,.F.,.F.},, aEstorno )
			//MsgInfo( "A compensação foi estornada com sucesso." )
		Else
			MsgAlert( "Não foi possível estornar a compensação." )
			restArea(aArea)
			return .F.
		EndIf
	else
		MsgAlert( "Nao foi possivel titulo SE1 chave: " +cChaveTit)
		restArea(aArea)
		return .F.
	endif

	restArea(aArea)
return lRet
