#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fPerda  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04     	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para efetivar a perda utilizado no botao de perda	  ¦¦¦								  						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fPerda(gwAlias,gwRecNo)

	local aArea := GetArea()
	local aArray := {}
		
	Private cJusti := ""
	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.F.
	private cError := ""

	Private cEvento := ""
	
	if !MsgYesNo("Confirma efetivacao da perda? O processo gera um novo titulo que sera baixado para perda.","Confirma Efetivacao Perda")
		restArea(aArea)
		return .T.
	endif
	
	DbSelectArea("SE1")
	SE1->(DbGoTo(gwRecNo))

	if SE1->E1_SALDO = 0 .OR. !SE1->E1_BAIXA == StoD("")
		MsgStop("Nao e possivel realizar a perda, titulo possui perda","Titulo ja possui perda (fPerda)")
		restArea(aArea)
		return
	endif
	
	if !fJustificativa()
		restArea(aArea)
		return
	endif
	
	gwPrefixo := 'PER'
	gwValor := SE1->E1_VALOR
	gwTipo := 'DP'
	gwNaturez := '101206'
	gwCliente := SE1->E1_CLIENTE
	gwLoja := SE1->E1_LOJA
	gwEmissao := date()
	gwVencment := date()
	gwVencReal := date()
	gwCCusto := SE1->E1_CCUSTO
	gwDtCont := SE1->E1_XDTCON
	gwDtIn := SE1->E1_XDTINP
	gwHrIn := SE1->E1_XHRINP
	gwValTit := SE1->E1_VALOR
	gwValTit := SE1->E1_VLCRUZ
	gwDtGeracao := SE1->E1_XDTGER
	gwHrGeracao := SE1->E1_XHRGER
	gwFormPgt := SE1->E1_XPGTOP
	gwHist := SE1->E1_HIST
	gwChvPer := SE1->E1_FILIAL + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
	gwTpProv := SE1->E1_XTPPR
	
	lRet := fVerPer(SE1->E1_PREFIXO,gwFormPgt,gwCCusto,gwDtCont,gwTpProv)//Prefixo + Praca + Dt Contabil + Tipo Provisorio
	
	if !lRet
		MsgStop("Erro ja exite perda efetiva para essa forma de pagamento, praça e tipo de provisorio.","Erra Perda Ja Existe")
		restArea(aArea)	
		return .T.
	endif
	
	aRet :=  u_fNumPer(gwPrefixo,gwCliente,gwLoja,gwTipo,gwCCusto,gwDtCont)
	if !Empty(aRet)
		gwNumero := aRet[1]
		gwParcela := aRet[2]
	endif
 
aArray := {;
		{ "E1_PREFIXO"  , gwPrefixo         , NIL },;
		{ "E1_NUM"      , gwNumero          , NIL },;
		{ "E1_PARCELA"  , gwParcela			, NIL },;
		{ "E1_TIPO"     , gwTipo            , NIL },;
		{ "E1_NATUREZ"  , gwNaturez         , NIL },;
		{ "E1_CLIENTE"  , gwCliente          , NIL },;
		{ "E1_LOJA"     , gwLoja            , NIL },;
		{ "E1_EMISSAO"  , gwEmissao			, NIL },;
		{ "E1_VENCTO"   , gwVencment		, NIL },;
		{ "E1_VENCREA"  , gwVencReal		, NIL },;
		{ "E1_CCUSTO"	, gwCCusto			, NIL },;
		{ "E1_XDTCON"	, gwDtCont			, NIL },; 	//Data contabil
		{ "E1_XDTINP"	, gwDtIn			, NIL },; 	//Data inpu
		{ "E1_XHRINP"	, gwHrIn			, NIL },;	//Hora input
		{ "E1_HIST"		, gwHist			, NIL },;
		{ "E1_VALOR"	, gwValTit			, NIL },;
		{ "E1_VLCRUZ"   , gwValTit			, NIL },;	
		{ "E1_XDTGER"   , gwDtGeracao		, NIL },; //Data Geracao OpenRoad
		{ "E1_XHRGER"   , gwHrGeracao		, NIL },; //Hora Geracao OpenRoad
		{ "E1_XPGTOP"   , gwFormPgt			, NIL },; //Forma Pagamento OpenRoad
		{ "E1_XPERDA"   , gwChvPer			, NIL },;
		{ "E1_XJUSTI"	, cJusti			, NIL }} //Justificativa Efetivacao de Perda 


	Begin Transaction
		RecLock("SE1",.F.)

		SE1->E1_BAIXA := DATE()
		SE1->E1_SALDO := 0

		SE1->(MsUnlock())

		gwOpc := 3 //Escrever Titulo
			
		lRet := u_fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc)

		if !lRet
			DisarmTransaction()
			MsgStop("Erro ao tentar escrever o titulo","Erro Titulo nao Gerado(fPerda)")
			restArea(aArea)
			return .T.
		endif


		gwMotBx := 'DAC'
		gwOp := 2 //Efetivacao perda
		gwOpc := 3 //Realizar baixa de titulo
		lRet := u_fBaixa(gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValor,gwHist,gwMotBx,gwOp,gwOpc)
		if !lRet
			DisarmTransaction()
			MsgStop("Erro ao tentar realizar baixa do titulo","Erro Baixa (fPerda)")
			restArea(aArea)
			return .T.
		endif
	End Transaction
 
	restArea(aArea)	
return .T.

static function fVerPer(gwPrefixo,gwFormPgt,gwCCusto,gwDtCont,gwTpProv)
	local lRet := .T.
	
	local gwSaldo := 0
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	cQuery := "SELECT SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_TIPO, SE1.E1_PARCELA,SE1.E1_VALOR, SE1.R_E_C_N_O_"+ cEoL
	cQuery += "FROM " +RetSqlName("SE1")+ " SE1 "+ cEoL
	cQuery += "WHERE SE1.D_E_L_E_T_ <> '*' "+ cEoL
	cQuery += "AND SE1.E1_XDTCON = '"+DtoS(gwDtCont)+"'"+ cEoL
	cQuery += "AND SE1.E1_PREFIXO = '"+gwPrefixo+"'" + cEoL
	cQuery += "AND SE1.E1_TIPO = 'PR'" + cEoL
	cQuery += "AND SE1.E1_CCUSTO = '"+gwCCusto+"'" + cEoL
	cQuery += "AND SE1.E1_XPGTOP = '"+gwFormPgt+"'"+ cEoL
	cQuery += "AND SE1.E1_XTPPR = '"+gwTpProv+"'" + cEoL
	cQuery += "AND SE1.E1_SALDO = '0'" + cEoL
	//u_GwLog("\openroad\fSaldoPer.log",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP5") > 0
		TMP5->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP5"

	DbSelectArea("TMP5")
	if !TMP5->(EoF())
		lRet := .F.
	endif

return lRet


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fJustificativa  ¦ Autor ¦  Joao Elso ¦ Data ¦ 2018/10/04	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦DESCRICAO ¦Fonte para montar a tela de justificativa na exclusao do 	  ¦¦¦
¦¦¦pedido 							 									  ¦¦¦	
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fJustificativa()
	local lRet := .T.
	//local lJust := GetMv("MV_XLJUS",,.F.) //Parametro para Habilitar/Desabilitar justificativa
	Local oButton2
	Local oButton3
	Local oGet2
	Local oSay2
	Private cGet1 := Space(60)

	Static oDlg
	
	//if !lJust
	//	return .T.
	//endif 
	
	DEFINE MSDIALOG oDlg TITLE "Justificativa Efetivação de Perdas" FROM 000, 000  TO 300, 500 COLORS 0, 16777215 PIXEL

	@ 041, 024 SAY oSay2 PROMPT "Por favor informar a justificativa:" SIZE 053, 015 OF oDlg COLORS 0, 16777215 PIXEL
	@ 041, 084 MSGET oGet2 VAR cGet1 SIZE 145, 027 OF oDlg COLORS 0, 16777215 PIXEL
	@ 116, 044 BUTTON oButton3 PROMPT "Ok" SIZE 035, 012 OF oDlg PIXEL ACTION lRet := fOk()
	@ 116, 179 BUTTON oButton2 PROMPT "Cancelar" SIZE 035, 012 OF oDlg PIXEL ACTION lRet := fCancelar()

	ACTIVATE MSDIALOG oDlg CENTERED

return lRet

static function fOk()
	local lRet := .T.
	local aArea := getArea()

	if empty(cGet1)
		MsgStop("E necessario apresentar uma justificativa para a efetivação de perda","Informe uma justificativa(fPerda)")
		restArea(aArea)
		return .F.
	endif

	oDlg:End()

	cJusti := cGet1

	restArea(aArea)
return lRet

static function fCancelar()
	cJusti := ""
	oDlg:End()
return .F.
