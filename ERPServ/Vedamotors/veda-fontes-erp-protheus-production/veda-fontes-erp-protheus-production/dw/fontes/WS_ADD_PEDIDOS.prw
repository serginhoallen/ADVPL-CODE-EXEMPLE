#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "topconn.ch"


//===========================================================================================================================
// Tags dos detalhes do pedido. Aliementará a tabela SC6

WSSTRUCT tAddPedidoDet

	WSDATA	ITEMDW		as string // numero
	WSDATA	ITEMPRODUTO	as string // produto_codigo
	WSDATA	ITEMQTDE	as float // quantidade_un_1
	WSDATA	ITEMQTDE2UM	as float OPTIONAL // quantidade_un_2
	WSDATA	ITEMPRCTAB	as float OPTIONAL// valor_unitario_tabela_preco
	WSDATA	ITEMVALDESC	as float OPTIONAL // valor_total_descontos
	WSDATA	ITEMPERDESC	as float OPTIONAL // percentual_total_descontos
	WSDATA	ITEMPRCVEN	as float OPTIONAL // valor_unitario_venda
	WSDATA	ITEMPERCOMS	as float OPTIONAL // comissao_porcentagem
	WSDATA	ITEMNUMPCOM	as string OPTIONAL // ordem_compra

ENDWSSTRUCT

//===========================================================================================================================
// Cabeçalho do pedido de vendas. Alimentará a tabela SC5

WSSTRUCT tAddPedidoCab

	WSDATA PEDIDODW		as string // codigo
	WSDATA COND_PGTO	as string // condicao_pagamento_codigo
	WSDATA TABELAPRECO	as string OPTIONAL // tabela_preco_codigo
	WSDATA TRANSPORT	as string OPTIONAL // transportadora_codigo
	WSDATA VENDEDOR	 	as string OPTIONAL // vendedor_codigo
	WSDATA TIPO_FRETE	as string // frete_codigo
	WSDATA DATA_ENTREGA	as date // data_entrega
	WSDATA DATA_EMISSAO	as date OPTIONAL // data_emissao
	WSDATA VALOR_FRETE	as float OPTIONAL // valor_total_frete
	WSDATA COMISSAO		as float OPTIONAL // porcentagem_total_comissao
	WSDATA MENS_NOTA	as string OPTIONAL // mensagem_nota_fiscal
	WSDATA MENS_PEDIDO	as string OPTIONAL // observacao_comercial
	WSDATA DESCONTO		as float OPTIONAL // percentual_total_descontos
	WSDATA STATUS		as string // status
	WSDATA OPERACAO		as string // operacao_codigo
	WSDATA ORDEM_COMPRA	as string OPTIONAL // ordem_compra

	WSDATA TOT_C_IMPOST		as float OPTIONAL // valor_total_com_impostos
	WSDATA TOT_S_IMPOST		as float OPTIONAL // valor_total_sem_impostos
	WSDATA VALOR_DESC		as float OPTIONAL // valor_total_descontos
	WSDATA TOTAL_IPI		as float OPTIONAL // valor_total_ipi
	WSDATA TOTAL_ICMS		as float OPTIONAL // valor_total_icms
	WSDATA TOTAL_ICMS_ST	as float OPTIONAL //valor_total_st
	WSDATA TOTAL_DESCONT	as float OPTIONAL // valor_total_sem_descontos
	WSDATA TOTAL_IMPOSTOS	as float OPTIONAL  // valor_total_impostos
	WSDATA PESO_TOTAL		as float OPTIONAL  // peso_total
	WSDATA MOTIV_REPROV		as string OPTIONAL  // motivo_reprovacao_codigo
	WSDATA QTDE_FATURADA	as float OPTIONAL // total_quantidade_un_1_faturada
	WSDATA QTDE_PEDIDO		as float OPTIONAL // total_quantidade_un_1
	WSDATA HORA_EMISSAO		as string OPTIONAL // hora_emissao
	WSDATA ALCADA			as string OPTIONAL // alcada
	WSDATA ORIGEM_PEDIDO	as string OPTIONAL // origem
	WSDATA TOTAL_COMISSAO	as float OPTIONAL // valor_total_comissao
	WSDATA REPRESENTANTE	as string OPTIONAL // pedido_representante
	WSDATA DATA_FATURAM		as date OPTIONAL // data_faturamento
	WSDATA CUBAGEM			as float OPTIONAL // total_metragem_cubica
	WSDATA PEDIDO_ORIGEM	as string OPTIONAL // pedido_origem
	WSDATA NRO_EDICOES		as string OPTIONAL // edicoes
	WSDATA CONTATO_PED		as string OPTIONAL // contato_codigo
	WSDATA USUARIO			as string OPTIONAL // usuario_codigo
	WSDATA PENDENCIA		as string OPTIONAL // aceita_pendencia
	WSDATA VAL_DEONERADO	as float OPTIONAL // valor_total_desoneracao_icms
	WSDATA PV_BONIFIC		as string OPTIONAL // pedido_bonificado_codigo
	// itens do pedido
	WSDATA zzItensDoPedido	AS Array Of tAddPedidoDet

ENDWSSTRUCT

//==============================================================================================================================
// serviço de atualização de Pedidos de Vendas

WSSERVICE WANW001 DESCRIPTION "Serviço de atualização dos pedidos de vendas"

	WSDATA CNPJ				AS String
	WSDATA tAddPedido		AS tAddPedidoCab
	WSDATA NumeroDoPedido	AS String
	WSDATA WsStrDel			AS String

	WSMETHOD AddPedido      DESCRIPTION "Modo de Inclusão do Pedido de Vendas"

ENDWSSERVICE

//=============================================================================================================================
//Metodo para Inclusao do Pedido de Venda.

WSMETHOD AddPedido WSRECEIVE CNPJ, tAddPedido WSSEND NumeroDoPedido WSSERVICE WANW001

Local aArea			:= {}
Local aCab			:= {}

Local aItens		:= {}
Local aErros    	:= {}
Local aCabDw		:= {}
Local aItemDw		:= {}
Local cStrErro		:= ""
Local cSC5Filial	:= ""
Local cSA1Filial	:= ""
Local cLojaCliente	:= ""
Local cCodigoCliente:= ""
Local cCondPag		:= ""
Local cDesconto 	:= ""
Local cTrasport		:= ""
Local cVendedor		:= ""
Local cTipCli 		:= ""
Local lReturn  		:= .T.
Local lValidaCad	:= .F.
Local lValidaCab	:= .T.
Local lValidaItm	:= .T.
Local lRetDW		:= .T.
Local nErro    		:= 0
Local nErros   		:= 0
Local cPedRepet		:= ""
local cPportal 		:= ""
local nPportal 		:= 0
Local lGeraPed		:= .T.
Local nQtdItem		:= 0
Local aRetIte		:= {}
Local lVldDw 		:= ExistBlock("VEDAPDDW")

Private cNumpedDW 		:= ::tAddPedido:PEDIDODW
Private cCnpj			:= UnMaskCNPJ( ::CNPJ )

Private lMsErroAuto		:= .F.	// Variavel que define que o help deve ser gravado no arquivo de log e que as informacoes estao vindo a partir da rotina automatica
Private lMsHelpAuto		:= .T.	// Forca a gravacao das informacoes de erro em array para manipulacao da gravacao ao inves de gravar direto no arquivo temporario
PRIVATE lAutoErrNoFile	:= .T.
PRIVATE _nSeq			:= 0
PRIVATE _cNumPed		:= ""

aArea	:= GetArea()

/*ConOut(Repl("-",80))
ConOut("[WS_ADD_PEDIDOS] WebService Pedido de Venda")
ConOut("[WS_ADD_PEDIDOS] Inicio: " + Time() + " Data: " + DtoC(Date()))*/

FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, Repl("-",80), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_PEDIDOS] WebService Pedido de Venda", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_PEDIDOS] Inicio: " + Time() + " Data: " + DtoC(Date()), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

if lVldDw
	aItemDw := u_VEDAPDDW(cNumpedDW,cCnpj,@::tAddPedido,@::tAddPedido:zzItensDoPedido)
	if aItemDw[1]
		// Envio o número do pedido para o DW
		cQuery := " Select count(C5_NUM) QUANT, C5_NUM, C5_XPEDDW "
		cQuery += " from " + retSqlName("SC5") + " SC5 "
		cQuery += " where SC5.D_E_L_E_T_ <> '*' "
		cQuery += " and C5_XPEDDW like '" + cNumpedDW + "% ' "
		cQuery += " and C5_FILIAL = '" + xFilial("SC5") + "' "
		cQuery += " group by C5_XPEDDW,C5_NUM "

		TCQuery cQuery NEW ALIAS "WSPED1"

		if WSPED1->QUANT > 0
			while WSPED1->(!EOF())
				_cNumPed := alltrim(WSPED1->C5_NUM)
				::NumeroDoPedido := alltrim(_cNumPed)
				 WSPED1->(dbSkip())
			enddo
		endif

		// alimento a ZA5 e demais informações
		dbselectarea("ZA5")
		dbsetorder(01)
		if dbseek(xFilial("ZA5") + cNumpedDW)
			reclock("ZA5",.F.)
				ZA5->ZA5_PROTHE := alltrim(_cNumPed)
				ZA5->ZA5_DTFIM	:= date()
				ZA5->ZA5_HRFIM	:= Time()
			ZA5->(msUnlock())
		endif

		WSPED1->(dbCloseArea())
		lValidaPed	:= .T.
	else
		if !empty(aItemDw[2])
			//conout(,aItemDw[2])
			FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, aItemDw[2], /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			SetSoapFault( "AddPedido" ,aItemDw[2])
		endif
		lReturn := .F.
	endif
else
// validações gerais do cabeçalho
	aCabDw := WFADDCABDW(@::tAddPedido)
	if aCabDw[1]
		//conout(oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " está apto a passar pela validação dos itens para gerar Pedido de Vendas"))
		aItemDw := WFADDITDW(@::tAddPedido,@::tAddPedido:zzItensDoPedido)
		if aItemDw[1]
			//conout(oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " está apto a gerar Pedido de Vendas"))
			aRetIte := WSGRPED(@::tAddPedido, @::tAddPedido:zzItensDoPedido)
			if aRetIte[1]
				// Envio o número do pedido para o DW
				cQuery := " Select count(C5_NUM) QUANT, C5_NUM, C5_XPEDDW "
				cQuery += " from " + retSqlName("SC5") + " SC5 "
				cQuery += " where SC5.D_E_L_E_T_ <> '*' "
				cQuery += " and C5_XPEDDW = '" + cNumpedDW + " ' "
				cQuery += " and C5_FILIAL = '" + xFilial("SC5") + "' "
				cQuery += " group by C5_XPEDDW,C5_NUM "

				TCQuery cQuery NEW ALIAS "WSPED1"

				if WSPED1->QUANT > 0
					while WSPED1->(!EOF())
						_cNumPed := alltrim(WSPED1->C5_NUM)
						::NumeroDoPedido := alltrim(_cNumPed)
						 WSPED1->(dbSkip())
					enddo
				endif
				WSPED1->(dbCloseArea())
			else
				if !empty(aRetIte[2])
					//conout(,aRetIte[2])
					FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, aRetIte[2], /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
					SetSoapFault( "AddPedido" ,aRetIte[2])
				endif
				lReturn := .F.

			endif
			lValidaPed	:= .T.
		else
			if !empty(aItemDw[2])
				//conout(,aItemDw[2])
				FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, aItemDw[2], /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
				SetSoapFault( "AddPedido" ,aItemDw[2])
			endif
			lReturn := .F.
		endif
	else
		if !empty(aCabDw[2])
			//conout(,aCabDw[2])
			FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, aCabDw[2], /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			SetSoapFault( "AddPedido" ,aCabDw[2])
		endif
		lReturn := .F.

	endif
endif

RestArea(aArea)

/*ConOut("[WS_ADD_PEDIDOS] Fim: " + Time() + " Data: " + DtoC(Date()))
ConOut(Repl("-",80))*/

FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_PEDIDOS] Fim: " + Time() + " Data: " + DtoC(Date()), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, Repl("-",80), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

Return( lReturn )

//===========================================================================================================================
// geração do pedido de vendas propriamente dita

static function WSGRPED(oObjSC5, oObjSC6)

Local aArea 		:= GetArea()
Local lRetPv		:= .T.
Local lOrdenaIt		:= .F.
Local cQuery 		:= ""
Local aItem     	:= {}
Local _cPendC5		:= getNextAlias()
Local cItemSeq	:= Replicate( "0" , GetSx3Cache( "C6_ITEM" , "X3_TAMANHO" ) )
Local nItem     := 0
Local nItens  	:= 0
Local cRastro	:= " "
Local nLimite	:= 999 // supergetmv("MV_NUMITEN",.F.,150)
Local _aDevol	:= {}
local nItemPed	:= 0
local nStrut	:= 0
Local _aItDw	:= oObjSC6
LOcal _aPedZ6	:= {}
Local _aStrut	:= {}
Local lZero		:= .T.
Local nPcDescCp := 0

Private cPedido 	:= ""
Private lRetItem  	:= .T.
Private _cDevol		:= ""
Private cOperC5 	:= alltrim(oObjSC5:Operacao)

Private aCab 		:= {}
Private aItem		:= {}
Private aItens		:= {}

nPcDescCp:= fDscCpCl(alltrim(oObjSC5:COND_PGTO))

nItens := Len(oObjSC6)

For nItem := 1 To nItens

	If !Empty(oObjSC6[nItem]:ITEMPRODUTO)

		//Conout("C6_PRODUTO: "+oObjSC6[nItem]:ITEMPRODUTO+" | C6_PRCVEN: "+cValToChar(oObjSC6[nItem]:ITEMPRCVEN)+" | C6_VDDESGR: "+cValToChar(oObjSC6[nItem]:ITEMPERDESC))

		cItemSeq := Soma1(cItemSeq)
		
		//--> Campos fixos MANTER ESSA ORDENAÇÃO
		aAdd( aItem , { "C6_ITEM"  		, cItemSeq      							, NIL } )
		aAdd( aItem , { "C6_PRODUTO"	, oObjSC6[nItem]:ITEMPRODUTO				, NIL } )
		aAdd( aItem , { "C6_DESCONT"  	, (1 -( (1 - (nPcDescCp/100)) * (1- (oObjSC6[nItem]:ITEMPERDESC /100)) ) ) *100, NIL } )
		aAdd( aItem , { "C6_QTDVEN"  	, oObjSC6[nItem]:ITEMQTDE					, NIL } )
		aAdd( aItem , { "C6_PRCVEN"  	, oObjSC6[nItem]:ITEMPRCVEN					, NIL } )
		//aAdd( aItem , { "C6_DESCONT"  	, oObjSC6[nItem]:ITEMPERDESC+nPcDescCp		, NIL } )
		//aAdd( aItem , { "C6_DESCONT"  	, (1 -( (1 - (nPcDescCp/100)) * (1- (oObjSC6[nItem]:ITEMPERDESC /100)) ) ) *100, NIL } )
		aAdd( aItem , { "C6_NUMPCOM"  	, oObjSC5:ORDEM_COMPRA						, NIL } )
		aAdd( aItem , { "C6_PEDCLI"  	, oObjSC5:ORDEM_COMPRA						, NIL } )
		aAdd( aItem , { "C6_ITEMPC"  	, oObjSC6[nItem]:ITEMDW						, NIL } )
		aAdd( aItem , { "C6_OPER"	  	, "01"           							, NIL } )
		aAdd( aItem , { "C6_ENTREG"  	, oObjSC5:DATA_ENTREGA						, NIL } )
		aAdd( aItem , { "C6_VDDESGR"  	, oObjSC6[nItem]:ITEMPERDESC				, NIL } )
		If SC6->(FieldPos("C6_XITEMDW")) > 0
			aAdd( aItem , { "C6_XITEMDW"  	, val(oObjSC6[nItem]:ITEMDW)					, NIL } )
		EndIf

		aItem := WsAutoOpc( @aItem , .T. )
		//aItem:=FWVetByDic( aItem, "SC6" )

		aAdd( aItens , aItem )
		aItem := {}
		nItemPed := nItemPed + 1
	EndIf

	// se o numeero do item lido + 1 for maior que o parametrizado, gero o cabeçalho do pedido de vendas
	if nItemPed + 1 > nLimite
		_nSeq := _nSeq + 1
		PutPvHead(oObjSC5,aItens)
		cItemSeq	:= Replicate( "0" , GetSx3Cache( "C6_ITEM" , "X3_TAMANHO" ) )
		nItemPed := 0
		aCab 	:= {}
		aItens 	:= {}
	endif

Next nItem

//pego o que sobrou para não ficar nada de fora
if len(aItens) > 0
	_nSeq := _nSeq + 1
	PutPvHead(oObjSC5,aItens)
endif

restarea(aArea)

aadd(_aDevol, lRetItem)
aadd(_aDevol, _cDevol)

Return ( _aDevol )

//============================================================================================================================
// geração do cabe?lho do pedido de vendas

Static Function PutPvHead(oObj,aItens)

Local cPedDw			:= alltrim(oObj:PEDIDODW)
Local cPedido			:= ""
Local cCodigoCliente 	:= posicione("SA1",03,xFilial("SA1") + cCnpj, "A1_COD")
Local cLojaCliente 		:= posicione("SA1",03,xFilial("SA1") + cCnpj, "A1_LOJA")
Local cTipoCliente 		:= posicione("SA1",03,xFilial("SA1") + cCnpj, "A1_TIPO")
Local _nDesc1			:= 0
Local _nDesc2			:= 0
Local _nDesc3			:= 0
Local _nDesc4			:= 0
Local _nDesc5			:= 0
Local _nDesc6			:= 0
Local cMsgPed			:=	""
Local nTamMsgNF1   		:=	TamSX3("C5_MENNOTA")[1]
Local nTamMsgPd1		:=	IIf(SC5->(FieldPos("C5_MENPED")) > 0,TamSX3("C5_MENPED")[1],0)
Local nBegin 			:= 0
Local cCodTransp		:=posicione("SA1",03,xFilial("SA1") + cCnpj, "A1_TRANSP")
Local lMrkPedAlt:=SuperGetMV("VD_MKPDAL",.F.,"/C/D/")
Local cTipoTabel:=""

Local cTipoTabel:=posicione("DA0",01,xFilial("DA0")+oObj:TABELAPRECO, "DA0_LINHAT")

conout("oObj:TABELAPRECO: "+oObj:TABELAPRECO)

cMsgPed := FwNoAccent(alltrim(oObj:MENS_PEDIDO))

if _nSeq > 1
	cPedDw := cPedDw + "-" + alltrim(str(_nSeq - 1))
endif
// zero o aCab
aCab 	:= {}

dbselectarea("SC5")
SC5->(dbSetOrder(1))
While (.T.)
	cPedido := GETSXENUM("SC5","C5_NUM")
	If !SC5->(dbSeek(xFilial("SC5") + cPedido))
		SC5->(rollbackSx8())
		Exit
	Endif
	SC5->(ConfirmSX8())
Enddo

// considero os descontos do cadastro de clientes

conout("cCodigoCliente: "+cvaltochar(cCodigoCliente))
conout("cLojaCliente: "+cvaltochar(cLojaCliente))
conout("cTipoTabel: "+cvaltochar(cTipoTabel))

If(cTipoTabel=='V')
	_nDesc1 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC1")
	_nDesc2 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC2")
	_nDesc3 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC3")
	_nDesc4 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC4")
	_nDesc5 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC5")
	_nDesc6 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC6")
ElseIf(cTipoTabel=='S')
	_nDesc1 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC1S")
	_nDesc2 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC2S")
	_nDesc3 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC3S")
	_nDesc4 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC4S")
	_nDesc5 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC5S")
	_nDesc6 := posicione("SA1",01,xfilial("SA1") + cCodigoCliente + cLojaCliente, "A1_DESC6S")
EndIf

//Descontos do cliente impressão de teste.
conout("_nDesc1: "+cvaltochar(_nDesc1))
conout("_nDesc2: "+cvaltochar(_nDesc2))
conout("_nDesc3: "+cvaltochar(_nDesc3))
conout("_nDesc4: "+cvaltochar(_nDesc4))
conout("_nDesc5: "+cvaltochar(_nDesc5))
conout("_nDesc6: "+cvaltochar(_nDesc6))

aAdd( aCab , { "C5_NUM"		, cPedido	      							, NIL } )
aAdd( aCab , { "C5_EMISSAO"	, oObj:DATA_EMISSAO							, NIL } )
aAdd( aCab , { "C5_TIPO"	, "N"										, NIL } )
aAdd( aCab , { "C5_TPFRETE"	, oObj:TIPO_FRETE							, NIL } )
aAdd( aCab , { "C5_CLIENTE"	, cCodigoCliente							, NIL } )
aAdd( aCab , { "C5_LOJACLI"	, cLojaCliente								, NIL } )
aAdd( aCab , { "C5_CLIENT"	, cCodigoCliente							, NIL } )
aAdd( aCab , { "C5_LOJAENT"	, cLojaCliente								, NIL } )
aAdd( aCab , { "C5_TIPOCLI"	, cTipoCliente								, NIL } )
// comentado em 2019-04-28 conforme solicitação
aAdd( aCab , { "C5_ORIGEM"	, "APP"	        							, NIL } )

aAdd( aCab , { "C5_DESC1"	, _nDesc1									, NIL } )
aAdd( aCab , { "C5_DESC2"	, _nDesc2									, NIL } )
aAdd( aCab , { "C5_DESC3"	, _nDesc3									, NIL } )
aAdd( aCab , { "C5_DESC4"	, _nDesc4									, NIL } )
aAdd( aCab , { "C5_DESC5"	, _nDesc5									, NIL } )
aAdd( aCab , { "C5_DESC6"	, _nDesc6									, NIL } )

aAdd( aCab , { "C5_VEND1"	, oObj:VENDEDOR								, NIL } )
aAdd( aCab , { "C5_TRANSP"	, cCodTransp								, NIL } )
//aAdd( aCab , { "C5_TRANSP"	, oObj:TRANSPORT							, NIL } )
aAdd( aCab , { "C5_CONDPAG"	, oObj:COND_PGTO							, NIL } )
aAdd( aCab , { "C5_TABELA"	, oObj:TABELAPRECO							, NIL } )
If SC5->(FieldPos("C5_XPEDDW")) > 0
	aAdd( aCab , { "C5_XPEDDW"	, AllTrim(cPedDw)			, NIL } )	//-> Campo customizado
EndIf
aAdd( aCab , { "C5_MENNOTA"	, alltrim(oObj:MENS_NOTA)   				, NIL } )
aAdd( aCab , { "C5_MENPED"	, alltrim(oObj:MENS_PEDIDO)					, NIL } )
//aAdd( aCab , { "C5_PEDCLI"	, substr(alltrim(oObj:ORDEM_COMPRA),1,20) 	, NIL } )
aAdd( aCab , { "C5_ENTREG"  , oObj:DATA_ENTREGA							, NIL } )
aAdd( aCab , { "C5_DTIMPPO"	, Date()       								, Nil } )
aAdd( aCab , { "C5_HRIMPPO"	, Time()       								, Nil } )
aAdd( aCab , { "C5_OBSPORT"	, alltrim(oObj:MENS_PEDIDO)					, NIL } )
aAdd( aCab , { "C5_PO"	, substr(alltrim(oObj:ORDEM_COMPRA),1,50)	 	, NIL } )

If(lMrkPedAlt)
	aAdd( aCab , { "C5_ALTERAD"	, "1"										, NIL } ) // Adicionado campo para dizer que ele foi alterado e necessita ser integrado para o BI
Else
	aAdd( aCab , { "C5_ALTERAD"	, "0"										, NIL } ) // Adicionado campo para dizer que ele foi alterado e necessita ser integrado para o BI
EndIf

aCab := WsAutoOpc( @aCab )
aCab:=FWVetByDic( aCab, "SC5" )

// geração do pedido de vendas
if len(aCab) > 0 .and. len(aItens) > 0
	//conout ("[WS_ADD_PEDIDOS] Inicio - Montando pedido " + cPedido)
	FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_PEDIDOS] Inicio - Montando pedido " + cPedido, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			
	begintran()

	MsExecAuto({|x,y,z|MATA410(x,y,z)},aCab,aItens,3)
	//conout ("[WS_ADD_PEDIDOS] Final - Montando pedido " + cPedido)
	FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, "[WS_ADD_PEDIDOS] Final - Montando pedido " + cPedido, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

	If lMsErroAuto
		aAutoErro := GETAUTOGRLOG()
		_cDevol := alltrim(xDatAt() + "[ERRO]" + XCONVERRLOG(aAutoErro))
		//conout(_cDevol)
		FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cDevol, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		lRetItem := .F.
	else
		RecLock("SC5",.F.)
			MSMM(SC5->C5_CODOBS,80,,AllTrim(cMsgPed),1,4,.T.,"SC5","C5_CODOBS")
   		MsUnlock()
		// Zero as vari?eis tempor?ias
		cItemSeq	:= Replicate( "0" , GetSx3Cache( "C6_ITEM" , "X3_TAMANHO" ) )
		nItemPed := 0
		aCab 	:= {}
		aItens 	:= {}
		//U_VED323PR(CTOD(oObj:DATA_EMISSAO),CTOD(oObj:DATA_EMISSAO),cPedido,cPedido)
		//U_VED323PR(oObj:DATA_EMISSAO,oObj:DATA_EMISSAO,cPedido,cPedido)
	EndIF
	endtran()
else
	if len(aCab) == 0
		_cDevol := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + alltrim(oObj:PEDIDODW) + " - Problema no cabeçalho do pedido do cliente " + cCNPJ  + ".")
		//conout(_cDevol)
		FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cDevol, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		lRetItem := .F.
	elseif len(aItens) == 0
		_cDevol :=  oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + alltrim(oObj:PEDIDODW) + " - Problema nos itens do pedido do cliente " + cCNPJ  + ".")
		//conout(_cDevol)
		FWLogMsg("INFO", /*cTransactionId*/, "WS_ADD_PEDIDOS", /*cCategory*/, /*cStep*/, /*cMsgId*/, _cDevol, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		lRetItem := .F.
	endif
endif

return()
//============================================================================================================================
// Validações do cabeçalho de vendas
Static Function WFADDCABDW(oSC5Tmp)

Local lExiste 	:= .T.
Local cMsg		:= ""
Local cQuery 	:= ""
Local _cAliasDw	:= ""
Local _aArea	:= ""
Local cSA1Fil	:= xFilial("SA1")
Local _aRet		:= {}

// pedido já existe no protheus?
_cAliasDw := getNextAlias()

cQuery := " select count(*) TOTAL
cQuery += " from " + retSqlTab("SC5")
cQuery += " where SC5.D_E_L_E_T_ <> '*'
cQuery += " and C5_FILIAL = '" + xFilial("SC5") + "' "
cQuery += " and C5_XPEDDW like '%" + cNumpedDW + "%' "

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),_cAliasDw,.T.,.T.)

if (_cAliasDw)->TOTAL <> 0
	lExiste := .F.
	cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - Cliente do CNPJ " + cCnpj  + " Já processado anteriormente.")
endif
(_cAliasDw)->(dbcloseArea())

// CNPJ existe no Protheus?
if lExiste
	IF Empty(cCnpj)
		lExiste := .F.
		cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " sem CNPJ / CPF informado!")
	else
		SA1->(dbSetOrder(03)) // A1_FILIAL+A1_CGC
		IF SA1->(!dbSeek(xfilial("SA1") + cCnpj))
			lExiste := .F.
			cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - Cliente do CNPJ " + cCnpj  + " não encontrado. Verificar cadastro de clientes.")
		else
			if SA1->(FieldPos("A1_MSBLQL")) > 0
				if SA1->A1_MSBLQL == "1"
					lExiste := .F.
					cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - Cliente do CNPJ " + cCnpj  + " está com cadastro BLOQUEADO.")
				endif
			endif
		endif
	EndIF
endif

// demais dados do cabeçalho do pedido de vendas é valido?
// Tipo de frete é válido?
if lExiste
	if (!oSC5Tmp:TIPO_FRETE $ "C#F#T#R#D#S") .or. empty(oSC5Tmp:TIPO_FRETE)
		lExiste := .F.
		cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - tipo de frete " + oSC5Tmp:TIPO_FRETE  + " é inválido..")
	endif
endif

// condição de pagamento existe e é válida?
if lExiste
	if empty(oSC5Tmp:COND_PGTO)
		lExiste := .F.
		cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - condição de pagamento não informada.")
	else
		dbselectarea("SE4")
		dbsetorder(01)
		if !dbseek(xfilial("SE4") + padr(alltrim(oSC5Tmp:COND_PGTO),tamSx3("E4_CODIGO")[01]))
			lExiste := .F.
			cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - está com condição de pagamento inválida.")
		endif

	endif
endif

// Se informada, a tabela de preços existe?
if lExiste
	if !empty(oSC5Tmp:TABELAPRECO)
		dbselectarea("DA0")
		dbsetorder(01)
		if !dbseek(xfilial("DA0") + padr(alltrim(oSC5Tmp:TABELAPRECO),tamSx3("DA0_CODTAB")[01]))
			lExiste := .F.
			cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - está com tabela de preços inválida.")
		endif
	endif
endif

aadd(_aRet,lExiste)
aadd(_aRet,cMsg)

return(_aRet)
//============================================================================================================================
// Validações do item de vendas
Static Function WFADDITDW(oSC5Tmp,oSC6Tmp)

Local lExiste 	:= .T.
Local cMsg		:= ""
Local cQuery 	:= ""
Local _cAliasDw	:= ""
Local _aArea	:= ""
Local _aCabPed	:= oSC5Tmp
Local _aItPed	:= oSC6Tmp
Local cSA1Fil	:= xFilial( "SA1" )
Local nItens 	:= 0
Local nItem 	:= 0
Local _aRet		:= {}

nItens := Len(_aItPed)

For nItem := 1 To nItens

	if lExiste
		dbselectarea("SB1")
		dbsetorder(01)
		if dbseek(xFilial("SB1") + oSc6Tmp[nItem]:ITEMPRODUTO)
			// o produto está ativo no cadastro?
			if SB1->(FieldPos("B1_MSBLQL")) > 0
				If SB1->B1_MSBLQL == "1"
					lExiste := .F.
					cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - produto " + alltrim(oSc6Tmp[nItem]:ITEMPRODUTO)  + " está com cadastro BLOQUEADO.")
				EndIf
			endif
		endif
	endif

	if lExiste
		// a quantidade foi informada?
		if oSc6Tmp[nItem]:ITEMQTDE == 0
			lExiste := .F.
			cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - produto " + alltrim(oSc6Tmp[nItem]:ITEMPRODUTO)  + " está com quantidade zerada.")
		endif
	endif

	if lExiste
		//caso não exista tabela de preços ou o produto não esteja em uma tabela de preços, o preço unitário deve ser informado
		if empty(oSC5Tmp:TABELAPRECO)
			if oSc6Tmp[nItem]:ITEMPRCVEN == 0
				lExiste := .F.
				cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - produto " + alltrim(oSc6Tmp[nItem]:ITEMPRODUTO)  + " está sem preço.")
			endif
		else
			dbselectarea("DA1")
			dbsetorder(01)
			if !dbseek(xfilial("DA1") + padr(alltrim(oSC5Tmp:TABELAPRECO),tamSx3("DA1_CODTAB")[01])+ padr(alltrim(oSc6Tmp[nItem]:ITEMPRODUTO),tamSx3("DA1_CODPRO")[01]) )
				// se não encontrar o preço na tabela de preços, sou obrigado a ter o preço do produto
				if empty(oSC5Tmp:TABELAPRECO)
					if oSc6Tmp[nItem]:ITEMPRCVEN == 0
						lExiste := .F.
						cMsg := oemtoansi("[WS_ADD_PEDIDOS] Pedido DW " + cNumpedDW + " - produto " + alltrim(oSc6Tmp[nItem]:ITEMPRODUTO)  + " possui tabela de preços, mas não possui um preço.")
					endif
				endif
			endif
		endif
	endif
	// demais campos do item de vendas estão OK?

Next nItem

aadd(_aRet,lExiste)
aadd(_aRet,cMsg)

return(_aRet)

//===========================================================================================================================
// remove a mascara do CNPJ
Static Function UnMaskCNPJ( cCNPJ )

Local cCNPJClear := cCNPJ

BEGIN SEQUENCE

	IF Empty( cCNPJClear )

		BREAK
	EndIF

	cCNPJClear := StrTran( cCNPJClear , "." , "" )
	cCNPJClear := StrTran( cCNPJClear , "/" , "" )
	cCNPJClear := StrTran( cCNPJClear , "-" , "" )
	cCNPJClear := AllTrim( cCNPJClear )

END SEQUENCE

Return( cCNPJClear )

//===========================================================================================================================
// converte error log

Static Function xConverrLog(aAutoErro)

Local cRet := ""
Local _ni   := 1

FOR _ni := 1 to Len(aAutoErro)
	cRet += CRLF+AllTrim(aAutoErro[_ni])
NEXT _ni

RETURN cRet

//==========================================================================================================================
//Retorna data e Hora Atual Convertido em Caracter

Static Function xDatAt()

Local cRet	:=	""
cRet	:=	CRLF+"("+DTOC(DATE())+" "+TIME()+")"

Return cRet

Static Function fDscCpCl (cCondPag)
	Local nRetorno:=0

	dbSelectArea("SE4")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SE4")+cCondPag,.T.)

	nRetorno:= SE4->E4_DESCPED

Return nRetorno
