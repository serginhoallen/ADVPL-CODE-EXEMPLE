#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEscTran  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/05/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para escrita dos títulos originados das operadoras   ¦¦¦
¦¦¦por data contabil													  ¦¦¦	  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fEscTran(oTitulo)
	local lRet := .T.

	local oTransacoes := nil
	local xCount := 1
	local xCMvFin := 1 //Contador oMvFinanc
	local xCountAceito := 1

	local lAjuste := .F.
	local aFormPgt := {}

	local gwPrefixo := ""
	local gwNumero:= ""
	local gwTipo := ""
	local gwNaturez := ""
	local gwCliente := ""
	local gwLoja   := ""
	local gwVencment := ""
	local gwVencReal := "" //DataValida()
	local gwValor := 0
	//Forma de pagamento
	local gwFormPgt := ""  //Codigo forma de pagamento
	local gwSFormPgt := "" //Sigla forma de pagamento
	//Tipo de Vencimento 1 TRF,2-TRN,3-Nao se Aplica
	local gwTpVen := ""

	local gwHist := ""

	local gwDtIn := date()
	local gwHrIn := time()
	local gwDtMov := date()
	local cEoL := chr(13)+chr(10)
	//Formas de pagamentos que nao utilizarao o campo TRANSACOES, mas sim o campo TRF
	local aMovGrv := {}

	//Controle de execucao Escrita TRF
	local lTRF := .T. 

	//Resetar o gwEmissao
	gwEmissao := date()

	u_GwLog("\openroad\OP001.log","Inicio fEscTran")

	//oTransacoes := oTitulo:TRANSACOES
	oMvFinanc := oTitulo:MTFINANC

	for xCMvFin:= 1 to len(oMvFinanc)
		gwMovimento := oMVFinanc[xCMvFin]
		gwSFormPgt := upper(alltrim(gwMovimento:SIGLAPAGTO))

		aFormPgt := u_fCarPrefixo("",gwSFormPgt)

		//Quando a forma de pagamento esta desativada
		if ValType(aFormPgt) == 'L'
			loop
		endif

		if Empty(aFormPgt)
			//Erros tratados na funcao fCarPrefixo
			u_GwLog("\openroad\OP001.log","Finalizado fEscTran com erro")
			return .F.
		endif

		gwPrefixo := aFormPgt[1]
		gwNaturez := aFormPgt[2]
		//gwAceito  := aFormPgt[3]
		gwCliente := aFormPgt[3]
		gwLoja	  := aFormPgt[4]
		gwFormPgt := aFormPgt[5]
		gwAtivo   := aFormPgt[6]
		gwTpVen   := aFormPgt[7]

		if gwAtivo <> '1'
			u_GwLog("\openroad\warning.log","Forma de pagamento: " + alltrim(gwSFormPgt)+" nao ativa")
			LOOP
		endif

		gwHist := "TRANSACAO "+gwPrefixo+' '+DtoC(gwDtCont)

		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))//A1_FILIAL, A1_COD, A1_LOJA, R_E_C_N_O_, D_E_L_E_T_

		if SA1->(DbSeek(xFilial("SA1")+gwCliente+gwLoja))
			gwCliente  := SA1->A1_COD
			gwLoja 	  := SA1->A1_LOJA
			gwCond 	  := iif(!Empty(SA1->A1_COND),SA1->A1_COND,'000') //Caso condicao esteja vazia pegar a vista
		else	//Erro cliente nao encontrado
			cEvento := '993'
			cError := "Forma de pagamento: " + alltrim(gwFormPgt)+ " sigla: " +alltrim(gwSFormPgt)+" nao vinculada a um cliente"
			cAssunto := "Erro cliente nao cadastrado"
			U_fEmail(cAssunto,cError,,cEvento)
			u_GwLog("\openroad\OP001.log","Finalizado fEscTran com erro")
			return .F.
		endif

		gwValAceito := val(StrTran(gwMovimento:ACEITO,',','.'))
		gwValRejeit := val(StrTran(gwMovimento:REJEITADO,',','.'))
		gwValAberto := val(StrTran(gwMovimento:ABERTO,',','.'))

		if lTRF
			lRet := processaTRF(oTitulo:TRF)
			lTRF := .F.
		endif
		/*
		//Para escrever os aceitos, utilizando o campo TRF
		if gwValAceito > 0
			oTRF := oTitulo:TRF
			gwPosTRF := aScan(oTRF,{|x| AllTrim(x:SIGLAPAGTO)== gwSFormPgt })
			if gwPosTRF > 0
				lRet := U_fEscTRF(oTRF[gwPosTRF],gwPrefixo,gwNaturez,gwCliente,gwLoja,gwFormPgt,gwSFormPgt,gwTpVen)
			else
				//Erro forma de pagamento com aceito mas sem TRF
				cEvento := '989'
				cError := "Erro forma de pagamento: "+alltrim(gwFormPgt)+" - "+alltrim(gwSFormPgt)+" possui valor aceito, mas nao foi recebido informacoes do TRF "
				cAssunto := "Nao foi recebido informacoes do TRF"
				U_fEmail(cAssunto,cError,,cEvento)
				u_GwLog("\openroad\OP001.log","Finalizado fEscTran com erro")
				return .F.
			endif
		endif
		*/

		//Escrita valor em aberto
		if gwvalAberto > 0
			gwTipo := 'PR'

			gwHist := "ABERTO "+gwPrefixo+' '+DtoC(gwDtCont)

			aNumeracao := U_fNumTit(gwPrefixo,gwCliente,gwLoja,gwTipo)
			gwNumero  := aNumeracao[1]
			gwParcela := aNumeracao[2]

			gwVencment := Date()
			gwVencReal := Date()

			gwTpProv := "1" // Tipo Provisório aberto

			gwValor := gwvalAberto
			gwSaldo := u_fSaldoPer(gwPrefixo,gwCliente,gwLoja,gwValor,gwNaturez,gwFormPgt,gwTpProv)

			if gwSaldo <> 0
				lAjuste := .T.
			endif

			gwTotal := gwValor - gwSaldo

			if gwTotal == 0 //Caso total esteja zerado nao e necessario grava outro titulo
				u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Centro de Custo: "+alltrim(gwCCusto)+" Prefixo: "+alltrim(gwPrefixo)+" Cliente: "+alltrim(gwCliente)+" Loja: "+alltrim(gwLoja)+ " nao teve alteracao de valor, nao sera gravado um novo titulo")
			else

				gwValTit := gwvalAberto
				gwDtMov := Date()
				gwOPKey := alltrim(gwCodPrc)+alltrim(gwPrefixo)+alltrim(gwSFormPgt)+alltrim(DtoS(gwDtCont))+alltrim(DtoS(gwDtMov))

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
					{ "E1_XDTCON"	, gwDtCont			, NIL },; //Data contabil
				{ "E1_XDTINP"	, gwDtIn			, NIL },; //Data inpu
				{ "E1_XHRINP"	, gwHrIn			, NIL },; //Hora input
				{ "E1_HIST"		, gwHist			, NIL },;
					{ "E1_VALOR"	, gwValTit			, NIL },;
					{ "E1_VLCRUZ"   , gwValTit			, NIL },;
					{ "E1_XDTGER"   , gwDtGeracao		, NIL },; //Data Geracao OpenRoad
				{ "E1_XHRGER"   , gwHrGeracao		, NIL },; //Hora Geracao OpenRoad
				{ "E1_XPGTOP"   , gwFormPgt			, NIL },; //Forma Pagamento OpenRoad
				{ "E1_XOPKEY"   , gwOPKey			, NIL },;  //Chave do Open Road PRACA + PREFIXO + SIGLA + DT CONTABIL + DT MOVIMENTO
				{ "E1_XTPPR"	, gwTpProv			, NIL}} //Tipo do provisório 1 - Aberto; 2 - Rejeitado

				gwOpc := 3 //Escrever Titulo

				lRet := u_fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc)
				if !lRet
					return .F.
				endif

			endif


		endif

		//Escrita valor rejeitado
		if gwValRejeit > 0
			gwTipo := 'PR'

			gwHist := "REJEITADO "+gwPrefixo+' '+DtoC(gwDtCont)

			aNumeracao := U_fNumTit(gwPrefixo,gwCliente,gwLoja,gwTipo)
			gwNumero  := aNumeracao[1]
			gwParcela := aNumeracao[2]


			gwVencment := Date()
			gwVencReal := Date()

			gwTpProv := "2" //Tipo provisorio Rejeitado

			gwValor := gwValRejeit
			gwSaldo := u_fSaldoPer(gwPrefixo,gwCliente,gwLoja,gwValor,gwNaturez,gwFormPgt,gwTpProv)

			if gwSaldo <> 0
				lAjuste := .T.
			endif

			gwTotal := gwValor - gwSaldo

			if gwTotal == 0 //Caso total esteja zerado nao e necessario grava outro titulo
				u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Centro de Custo: "+alltrim(gwCCusto)+" Prefixo: "+alltrim(gwPrefixo)+" Cliente: "+alltrim(gwCliente)+" Loja: "+alltrim(gwLoja)+ " nao teve alteracao de valor, nao sera gravado um novo titulo")
			else

				gwValTit := gwValRejeit
				gwDtMov := Date()
				gwOPKey := alltrim(gwCodPrc)+alltrim(gwPrefixo)+alltrim(gwSFormPgt)+alltrim(DtoS(gwDtCont))+alltrim(DtoS(gwDtMov))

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
					{ "E1_XDTCON"	, gwDtCont			, NIL },; //Data contabil
				{ "E1_XDTINP"	, gwDtIn			, NIL },; //Data inpu
				{ "E1_XHRINP"	, gwHrIn			, NIL },; //Hora input
				{ "E1_HIST"		, gwHist			, NIL },;
					{ "E1_VALOR"	, gwValTit			, NIL },;
					{ "E1_VLCRUZ"   , gwValTit			, NIL },;
					{ "E1_XDTGER"   , gwDtGeracao		, NIL },; //Data Geracao OpenRoad
				{ "E1_XHRGER"   , gwHrGeracao		, NIL },; //Hora Geracao OpenRoad
				{ "E1_XPGTOP"   , gwFormPgt			, NIL },; //Forma Pagamento OpenRoad
				{ "E1_XOPKEY"   , gwOPKey			, NIL },;  //Chave do Open Road PRACA + PREFIXO + SIGLA + DT CONTABIL + DT MOVIMENTO
				{ "E1_XTPPR"	, gwTpProv			, NIL}} //Tipo do provisório 1 - Aberto; 2 - Rejeitado

				gwOpc := 3 //Escrever Titulo

				lRet := u_fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc)
				if !lRet
					return .F.
				endif
			endif
		endif

		aAdd(aMovGrv,gwSFormPgt)
	next xCMvFin

	if oTitulo:VALIDADO == "2"
		lGwTipo := .F.
		gwTipo := "PR"
	else
		lGwTipo := .T.
	endif


	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fEscTran com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fEscTran com erro")
	endif

return lRet

static function processaTRF(oTRF)
	local lRet := .T.

	local gwPrefixo := ""
	local gwNumero:= ""
	local gwTipo := ""
	local gwNaturez := ""
	local gwCliente := ""
	local gwLoja   := ""
	local gwVencment := ""
	local gwVencReal := "" //DataValida()
	local gwValor := 0
	local countForma := 1

	for countForma := 1 to len(oTRF)
		gwSFormPgt := oTRF[countForma]:SIGLAPAGTO

		aFormPgt := u_fCarPrefixo("",gwSFormPgt)

		//Quando a forma de pagamento esta desativada
		if ValType(aFormPgt) == 'L'
			loop
		endif

		if Empty(aFormPgt)
			//Erros tratados na funcao fCarPrefixo
			u_GwLog("\openroad\OP001.log","Finalizado fEscTran com erro")
			return .F.
		endif

		gwPrefixo := aFormPgt[1]
		gwNaturez := aFormPgt[2]
		//gwAceito  := aFormPgt[3]
		gwCliente := aFormPgt[3]
		gwLoja	  := aFormPgt[4]
		gwFormPgt := aFormPgt[5]
		gwAtivo   := aFormPgt[6]
		gwTpVen   := aFormPgt[7]

		if gwAtivo <> '1'
			u_GwLog("\openroad\warning.log","Forma de pagamento: " + alltrim(gwSFormPgt)+" nao ativa")
			LOOP
		endif

		lRet := U_fEscTRF(oTRF[countForma],gwPrefixo,gwNaturez,gwCliente,gwLoja,gwFormPgt,gwSFormPgt,gwTpVen)
	next countForma

return lRet
