
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEstPer  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04       ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para que executa o estorno de perda utilizado no     ¦¦¦
¦¦¦botao de estorno				                                          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fEstPer(gwAlias,gwRecNo)

	local aArea := GetArea()
	local aAreaSE1 := GetArea("SE1")
	local aArray := {}
	local gwOri := 1

	Private	lMsErroAuto		:=	.F.
	Private	lMsHelpAuto		:=	.T.
	Private	lAutoErrNoFile	:=	.F.
	
	private cError := ""

	Private cEvento := ""

	if !MsgYesNo("Confirma estorno da perda? O processo estornara a baixa e exclui o titulo de perda.","Confirma Estorno de Perda")
		restArea(aArea)
		return .T.
	endif
	
/*
gwOri
1 - Titulo Gerador
2 - Titulo Gerado
*/
	if Empty(SE1->E1_XPERDA) .AND. alltrim(SE1->E1_TIPO) == 'PR'
		gwOri := 1
	elseif !Empty(SE1->E1_XPERDA) .AND. alltrim(SE1->E1_PREFIXO) == 'PER'
		gwOri := 2
	else
		MsgStop("Esse titulo nao esta vinculado a rotina de perda do Open Road","Nao e perda (fEstPer)")
		restArea(aArea)
		return .T.
	endif
	
	DbSelectArea("SE1")
	SE1->(DbGoTo(gwRecNo))

	if SE1->E1_SALDO <> 0 .OR. SE1->E1_BAIXA == StoD("")
		MsgStop("Nao e possivel realizar o estorno, titulo nao possui perda","Titulo nao possui perda (fPerda)")
		restArea(aArea)
		return
	endif


	Begin Transaction

		if gwOri = 1 //Titulo Gerador

			gwChvPer := SE1->E1_FILIAL + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO

			RecLock("SE1",.F.)
			SE1->E1_BAIXA := StoD('')
			SE1->E1_SALDO := SE1->E1_VALOR
			SE1->(MsUnlock())

			aAreaSE1 := GetArea("SE1")
			DBSelectArea("SE1")
			if SE1->(DbOrderNickname("PERDA"))
				if SE1->(DbSeek(gwChvPer))

					gwPrefixo := SE1->E1_PREFIXO
					gwNumero := SE1->E1_NUM
					gwParcela := SE1->E1_PARCELA
					gwValor := SE1->E1_VALOR
					gwTipo := 'DP'
					gwNaturez := '101206'
					gwCliente := SE1->E1_CLIENTE
					gwLoja := SE1->E1_LOJA
					gwEmissao := SE1->E1_EMISSAO
					gwVencment := SE1->E1_VENCTO
					gwVencReal := SE1->E1_VENCREA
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


				else 
					DisarmTransaction()
					MsgStop("Erro titulo gerador com chave:"+gwChvPerda+"  nao encontrado","Erro Titulo nao Encontrado(fEstPer)")
					restArea(aAreaSE1)
					restArea(aArea)
					return .T.
				endif
			else //Erro nickname do indice nao encontrado
				DisarmTransaction()
				MsgStop("Indice PERDA nao existe na SIX")
				restArea(aAreaSE1)
				restArea(aArea)
				return .T.
			endif
			restArea(aAreaSE1)

		elseif gwOri = 2 //Titulo Gerado

			gwPrefixo := SE1->E1_PREFIXO
			gwNumero := SE1->E1_NUM
			gwParcela := SE1->E1_PARCELA
			gwValor := SE1->E1_VALOR
			gwTipo := 'DP'
			gwNaturez := '101206'
			gwCliente := SE1->E1_CLIENTE
			gwLoja := SE1->E1_LOJA
			gwEmissao := SE1->E1_EMISSAO
			gwVencment := SE1->E1_VENCTO
			gwVencReal := SE1->E1_VENCREA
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

			gwChvPer := SE1->E1_XPERDA

			aAreaSE1 := GetArea("SE1")
			DBSelectArea("SE1")
			SE1->(DbSetOrder(2))// E1_FILIAL, E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
			if SE1->(DbSeek(gwChvPer))
				RecLock("SE1",.F.)
				SE1->E1_BAIXA := StoD('')
				SE1->E1_SALDO := SE1->E1_VALOR
				SE1->(MsUnlock())
			else 
				DisarmTransaction()
				MsgStop("Erro titulo original:"+gwChvPer+"  nao encontrado","Erro Titulo nao Encontrado(fEstPer)")
				restArea(aAreaSE1)
				restArea(aArea)
				return .T.
			endif
			restArea(aAreaSE1)
		endif

		gwMotBx := 'DAC'
		gwOp := 2 //Efetivacao perda
		gwOpc := 6 //Excluir baixa de titulo
		lRet := u_fBaixa(gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValor,gwHist,gwMotBx,gwOp,gwOpc)
		if !lRet
			DisarmTransaction()
			MsgStop("Erro ao tentar excluir baixa do titulo","Erro Baixa (fEstPer)")
			restArea(aArea)
			return .T.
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
		{ "E1_XPGTOP"   , gwFormPgt			, NIL }} //Forma Pagamento OpenRoad
		
		gwOpc := 5 // Exclusão de Titulo
		lRet := u_fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc)

		if !lRet
			DisarmTransaction()
			MsgStop("Erro ao tentar excluir o titulo","Erro Titulo nao Gerado(fEstPer)")
			restArea(aArea)
			return .T.
		endif

	End Transaction

	restArea(aArea)	
return .T.