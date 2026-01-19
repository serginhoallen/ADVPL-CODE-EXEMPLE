#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEscTRF  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/05/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para escrita dos títulos aceitos utilizando os TRF's ¦¦¦ 
¦¦¦e a data de envio do TRN 										      ¦¦¦	  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function fEscTRF(oTRF,gwPrefixo,gwNaturez,gwCliente,gwLoja,gwFormPgt,gwSFormPgt,gwTpVen)
	local lRet := .T.
	local oArquivos := oTRF:ARQUIVOS
	//Monta os titulos por data
	local aSaldos := {}

	local gwTitulos := {}

	local xCount := 1
	local xCountTitulos := 1


	
	//Resetar o gwEmissao
	gwEmissao := date()

	u_GwLog("\openroad\OP001.log","Inicio fEscTRF")

	//Carrega a condicao de pagamento para o cliente
	DbSelectArea("SA1")
	SA1->(DbSetOrder(1))//A1_FILIAL, A1_COD, A1_LOJA, R_E_C_N_O_, D_E_L_E_T_

	if SA1->(DbSeek(xFilial("SA1")+gwCliente+gwLoja))
		gwCliente  := SA1->A1_COD
		gwLoja 	  := SA1->A1_LOJA
		gwCond 	  := iif(!Empty(SA1->A1_COND),SA1->A1_COND,'000') //Caso condicao esteja vazia pegar a vista
	else	//Erro cliente nao encontrado
		cEvento := '993'
		cError := "993 - Forma de pagamento: " + alltrim(oTransacoes[xCount]:FORMAPAGTO)+ " sigla: " +alltrim(oTransacoes[xCount]:SIGLAPAGTO)+" nao vinculada a um cliente"
		cAssunto := "Erro cliente nao cadastrado"
		U_fEmail(cAssunto,cError,,cEvento)
		u_GwLog("\openroad\OP001.log","Finalizado fEscTran com erro")
		return .F.
	endif


	for xCount := 1  to len(oArquivos)
		
		//Vencimento pelo TRF
		if gwTpVen == '1'
			gwData := StoD(SubStr(oArquivos[xCount]:DATAGERACAO,7,4)+SubStr(oArquivos[xCount]:DATAGERACAO,4,2)+SubStr(oArquivos[xCount]:DATAGERACAO,0,2))
		//Vencimento pelo TRN
		elseif gwTpVen == '2'
			gwData := StoD(SubStr(oArquivos[xCount]:TRNDATAGERACAO,7,4)+SubStr(oArquivos[xCount]:TRNDATAGERACAO,4,2)+SubStr(oArquivos[xCount]:TRNDATAGERACAO,0,2))
		endif

		gwValor := val(StrTran(oArquivos[xCount]:VALOR,',','.'))
		nPosData := aScan(gwTitulos,{|x| x[2] == gwData })

		if nPosData > 0
			gwTitulos[nPosData][1] += gwValor
		else
			aAdd(gwTitulos,{gwValor,gwData})
		endif

	next xCount

	for xCountTitulos := 1 to len(gwTitulos)
		gwValor := gwTitulos[xCountTitulos][1]
		gwDtMov := gwTitulos[xCountTitulos][2]

		lRet := fTitulo(gwPrefixo,gwNaturez,gwCliente,gwLoja,gwFormPgt,gwSFormPgt,gwValor,gwDtMov)

	next xCountTitulos

	aSaldos := U_fASaldo(gwPrefixo,gwCliente,gwLoja)

	for xCountTitulos := 1 to len(aSaldos)
		gwValor := 0
		gwDtMov := aSaldos[xCountTitulos][2]
		nPosData := aScan(gwTitulos,{|x| x[2] == gwDtMov })

		if nPosData == 0
			lRet := fTitulo(gwPrefixo,gwNaturez,gwCliente,gwLoja,gwFormPgt,gwSFormPgt,0,gwDtMov)
		endif

	next xCountTitulos

	if lRet
		u_GwLog("\openroad\OP001.log","Finalizado fEscTRF com sucesso")
	else
		u_GwLog("\openroad\OP001.log","Finalizado fEscTRF com erro")
	endif

return lRet

static function fTitulo(gwPrefixo,gwNaturez,gwCliente,gwLoja,gwFormPgt,gwSFormPgt,gwValor,gwDtMov)
	local lRet := .T.
	local lAjuste := .F.

	local gwHist := "TRANSACAO "+gwPrefixo+' '+DtoC(gwDtCont)

	local gwDtIn := date()
	local gwHrIn := time()

	//Chave do Open Road PRACA + PREFIXO + SIGLA + DT CONTABIL + DT MOVIMENTO
	gwOPKey := alltrim(gwCodPrc)+alltrim(gwPrefixo)+alltrim(gwSFormPgt)+alltrim(DtoS(gwDtCont))+alltrim(DtoS(gwDtMov))

	gwSaldo := u_fSaldoTit('','','','','','',gwOPKey)

	if gwSaldo <> 0
		lAjuste := .T.
	endif

	gwTotal := gwValor - gwSaldo

	if gwTotal == 0 //Caso total esteja zerado nao e necessario grava outro titulo
		u_GwLog("\openroad\openroad.log","Data Contabil: "+DtoS(gwDtCont)+" Centro de Custo: "+alltrim(gwCCusto)+" Prefixo: "+alltrim(gwPrefixo)+" Cliente: "+alltrim(gwCliente)+" Loja: "+alltrim(gwLoja)+ " nao teve alteracao de valor, nao sera gravado um novo titulo")
		return .T.
	endif

	if gwTotal > 0
		gwTipo := "DP"
		if lAjuste
			gwHist := "AJUSTE "+gwPrefixo+' '+DtoC(gwDtCont)
		endif
	else
		gwTipo := "NCC"
		if lAjuste
			gwHist := "AJUSTE "+gwPrefixo+' '+DtoC(gwDtCont)
		endif
	endif

	gwTotal := iif(gwTotal < 0 ,gwTotal * (-1),gwTotal) //Para valores negativos tornar positivo, sera tratado no tipo Positivo(DP) e Negativo(NCC)
	gwValTit := IIF(gwTipo == 'PR',gwValor,gwTotal) // Para o tipo PR como o titulo e excluido nao se utiliza o valor diferencial, mas sim o valor do titulo

	//Funcao para pegar proxima numeracao e parcela da SE1 por forma de pagamento e cliente
	//Nao e possivel por praca por causa da chave unica da SE1
	aNumeracao := U_fNumTit(gwPrefixo,gwCliente,gwLoja,gwTipo)
	gwNumero  := aNumeracao[1]
	gwParcela := aNumeracao[2]

	//TotPed – Valor total a ser parcelado
	//cCond – Código da condição de pagamento
	//ValIPI – Valor do IPI, destacado para condição que obrigue o pagamento do IPI na 1ª parcela
	//dEmiss – Data inicial para considerar
	//ValSOL - Valor ICMS Solidario
	//Retorna
	//aRet – Array de retorno ( { {VENCTO,VALOR} , … } )

	aParce := Condicao(gwTotal,gwCond,0,gwDtMov,0)

	if Empty(aParce)
		cEvento := '990'
		cError := "Erro na condicao de pagamento "+alltrim(gwCond)+" do cliente "+alltrim(gwCliente)+ " loja "+alltrim(gwLoja)+". Nao foi possivel a criacao da data de vencimento"
		cAssunto := "Erro Condicao de pagamento"
		U_fEmail(cAssunto,cError,,cEvento)
		u_GwLog("\openroad\OP001.log","Finalizado fEscTRF com erro")
		return .F.
	endif

	gwVencment := aParce[1][1]
	gwVencReal := DataValida(gwVencment,.T.)

	if gwVencment < gwEmissao
		gwEmissao := gwVencment
		gwVencReal := DataValida(gwVencment,.T.)
	endif

	//Verificar se possui chave de identificacao
	if (gwTipo) == 'DP' .and. Empty(gwOPKey) .AND. gwPrefixo <> 'PER'
		cError := "Titulo DP sem chave de identificação"
		u_GwLog("\openroad\OP001.log","Finalizado fEscTRF com erro")
		return .F.
	endif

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
		{ "E1_VALOR"	, gwValTit			, NIL },;
		{ "E1_VLCRUZ"   , gwValTit			, NIL },;
		{ "E1_XDTGER"   , gwDtGeracao		, NIL },; //Data Geracao OpenRoad
	{ "E1_XHRGER"   , gwHrGeracao		, NIL },; //Hora Geracao OpenRoad
	{ "E1_XPGTOP"   , gwFormPgt			, NIL },; //Forma Pagamento OpenRoad
	{ "E1_XDTMOV"   , gwDtMov			, NIL },; //Data de movimentacao aceite TRF ou TRN
	{ "E1_XOPKEY"   , gwOPKey			, NIL }}  //Chave do Open Road PRACA + PREFIXO + SIGLA + DT CONTABIL + DT MOVIMENTO

	gwOpc := 3 //Escrever Titulo

	lRet := u_fEscreveTitulo(aArray,gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc)
return lRet
