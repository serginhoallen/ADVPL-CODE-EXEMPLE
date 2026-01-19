#INCLUDE "PROTHEUS.CH"
#include "Rwmake.ch"
#include "Topconn.ch"

// #########################################################################################
// Projeto: Integração Protheus x Portal Narwal
// Modulo : Compras
// Fonte  : NWL002
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 29/03/16 | Eliandro Cardoso  | Integração Pedido de Compra x Edibramex                    
// ---------+-------------------+-----------------------------------------------------------
User Function NWL010(cFuncao, aPedidos)
	*************************************************
	Local aDados         := {}
	Local aItensProcesso := {}
	Local aPais          := {}
	Local aMoeda         := {}
	Local aEstado        := {}
	Local aFilial        := {}
	Local cPedido        := ''
	Local cPedPO         := ''
	Local cUrl           := SUPERGETMV("NWL_URLAPI", .F., "http://10.17.7.22:8084") //URL INTERNA
	Local cPref          := SUPERGETMV("NWL_PREF"  , .F., "") 
	Local nConsNcm		 := SUPERGETMV("NWL_NCMPED", .F., 1) 
	Local cJSON          := ""
	Local lReturn        := .F.
	Local cTexto		 := ""
	Local aRetorno 		 := {}
	Local aRet			 := {}
	Local nPeso			 := 0
	Local x
	Private oRestClient    := FWRest():New(cUrl)
	Private lGeralog	     := SuperGetMv("NWL_GERLOG",,.F.)
	oRestClient:setPath("/api/pedidovenda/v2/" + cFuncao + "/")

	//cPedido := aPedidos[Len(aPedidos)]
	//cPedPO := aPedidos[Len(aPedidos)]
	For x := 1 to len(aPedidos)
		SC5->(dbSetOrder(1))
		SC5->(dbSeek(xFilial("SC5") + aPedidos[x]))
		
		SC6->(dbSetOrder(1))
		SC6->(dbSeek(xFilial("SC6") + aPedidos[x]))
	
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1") + SC6->(C6_CLI + C6_LOJA)))
	
		aFornecedor := {}
		aadd(aFornecedor,{"Chave"	,SM0->M0_CODIGO + FWCodFil() + SC6->(C6_CLI + AllTrim(C6_LOJA))})
		aadd(aFornecedor,{"Nome" 	,AllTrim(SA1->A1_NOME)})
		aadd(aFornecedor,{"Banco" 	,Nil})
		aadd(aFornecedor,{"Agencia" ,Nil})
		aadd(aFornecedor,{"Conta" 	,Nil})
		aPais := {}
		aadd(aPais,{"CodigoPais",SuperGetMv("NWL_CDPAIS",,"76")})
	
		aMoeda := {}
		SYF->(dbSetOrder(1))
		SYF->(dbSeek(xFilial("SYF") + SuperGetMv("NWL_MOEDA",,"BRL")))
		aadd(aMoeda,{"CodigoMoeda",SYF->YF_COD_GI})
		//aadd(aMoeda,{"Chave"      ,SYF->YF_MOEDA})
		aadd(aMoeda,{"Chave"      ,SC5->C5_MOEDA})
		aadd(aMoeda,{"Descricao"  ,SYF->YF_DESC_SI})
		aadd(aMoeda,{"Simbolo"    ,SYF->YF_MOEDA})
	
		aEstado := {}
		aadd(aEstado,{"Sigla",SM0->M0_ESTENT})
	
		aFilial := {}
		aadd(aFilial,{"Chave"         ,SM0->M0_CODIGO + FWCodFil()})
		aadd(aFilial,{"Cnpj"          ,SM0->M0_CGC})
		aadd(aFilial,{"Nome"          ,SM0->M0_FILIAL})
		aadd(aFilial,{"LinhaEndereco1",SM0->M0_ENDENT})
		aadd(aFilial,{"LinhaEndereco2", Nil})
		aadd(aFilial,{"ZipCode"       ,SM0->M0_CEPENT})
		aadd(aFilial,{"FilialMercosul",Nil})
		aadd(aFilial,{"Pais"          ,aPais})
		aadd(aFilial,{"Estado"        ,aEstado})
		aadd(aFilial,{"NomeCidade"    ,SM0->M0_CIDENT})
	
		aDados :={}
		aadd(aDados,	{"Chave"                , SM0->M0_CODIGO + xFilial("SC5") + aPedidos[x]})
		aadd(aDados,	{"Numero"               , aPedidos[x]  })
		aadd(aDados,	{"Filial"               , aFilial})
		aadd(aDados,	{"Status"           	, 0})
		aadd(aDados,	{"DataFechamento"       , Nil})
		aadd(aDados,	{"MoedaMercadoria"      , aMoeda})		
			
		aFormaPagamento := {}
		aadd(aFormaPagamento,{"Chave"                , SC5->C5_CONDPAG})
		
		aadd(aDados,{"FormaPagamento"       , aFormaPagamento})	
		
		incProc("Pedido: " + aPedidos[x])
		
		//For i := 1 to Len(aPedidos)
			cPedido := aPedidos[x]
	/*
			SC6->(dbGoTop())
			SC6->(dbSetOrder(1))
			SC6->(dbSeek(xFilial("SC6") + cPedido))
	*/
			SA1->(dbGoTop())
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1") + SC6->(C6_CLI + C6_LOJA)))
			
			While SC6->(!EOF()) .and. SC6->C6_NUM == cPedido
	
				IncProc()
	
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1") + SC6->C6_PRODUTO))
	
				SYD->(dbSetOrder(1))
				SYD->(dbSeek(xFilial("SYD") + SB1->B1_POSIPI))
				
				aCliente := {}
				aadd(aCliente,{"Chave",SM0->M0_CODIGO + xFilial("SA1") + SC6->(C6_CLI + AllTrim(C6_LOJA))})
				aadd(aCliente,{"Nome" ,AllTrim(SA1->A1_NOME)})
				aadd(aCliente,{"NumeroDocumento" ,SA1->A1_CGC})
				aadd(aCliente,{"Banco" ,Nil})
				aadd(aCliente,{"Agencia" ,Nil})
				aadd(aCliente,{"Conta" ,Nil})
				aadd(aCliente,{"DigitoAgencia" ,Nil})
				aadd(aCliente,{"AgenciaCompleta" ,Nil})
				aadd(aCliente,{"ContaCompleta" ,Nil})
				aadd(aCliente,{"LinhaEndereco1" ,SA1->A1_END})
				aadd(aCliente,{"LinhaEndereco2" ,Nil})
				aadd(aCliente,{"EnderecoNumero" ,Nil})
				aadd(aCliente,{"NomeCidade" ,SA1->A1_MUN})
				aadd(aCliente,{"Bairro" ,SA1->A1_BAIRRO})
				aadd(aCliente,{"Cep" ,SA1->A1_CEP})
				aadd(aCliente,{"Telefone" ,SA1->A1_TEL})
				aadd(aCliente,{"Estado" ,SA1->A1_EST})
				aadd(aCliente,{"Pais" ,nil})
				aadd(aCliente,{"PaisCodigo" ,SA1->A1_CODPAIS})
	
				aNcmItem := {}
				aadd(aNcmItem,{"Chave"           , SYD->YD_TEC})
				aadd(aNcmItem,{"Codigo"          , SYD->YD_TEC})
				aadd(aNcmItem,{"Descricao"       , SYD->YD_DESC_P})
	
				aProduto := {}
				aadd(aProduto,{"Chave"                , SM0->M0_CODIGO + xFilial("SB1") + SC6->C6_PRODUTO})
				aadd(aProduto,{"Descricao"            , AllTrim(SB1->B1_DESC)})
				aadd(aProduto,{"Ncm"                  , aNcmItem})
				
				aadd(aItensProcesso,{})
				nItem := Len(aItensProcesso)
	
				aadd(aItensProcesso[nItem],{"Chave"                			, SM0->M0_CODIGO + xFilial("SC5") + SC6->(C6_NUM + AllTrim(C6_ITEM))})
				aadd(aItensProcesso[nItem],{"Ncm"                  			, aNcmitem})	
				aadd(aItensProcesso[nItem],{"HsCode"               			, Nil })
				aadd(aItensProcesso[nItem],{"Produto"              			, aProduto})
				aadd(aItensProcesso[nItem],{"Cliente"          	   			, aCliente })
				aadd(aItensProcesso[nItem],{"Quantidade"           			, SC6->C6_QTDVEN })			
				aadd(aItensProcesso[nItem],{"Saldo"           				, 0 })
				aadd(aItensProcesso[nItem],{"QuantidadeNaEmbalagem"         , 0 })
				aadd(aItensProcesso[nItem],{"QuantidadeDeEmbalagens"		, 0 })			
				aadd(aItensProcesso[nItem],{"Embalagem"           			, Nil })
				aadd(aItensProcesso[nItem],{"Preco"               			, SC6->C6_PRCVEN })
				aadd(aItensProcesso[nItem],{"PesoLiquidoUnitario"   		, iif(SB1->B1_PESO==0,1,SB1->B1_PESO) })
				aadd(aItensProcesso[nItem],{"PesoBruto"   					, If(SB1->B1_PESBRU==0,0.01,SB1->B1_PESBRU)*SC6->C6_QTDVEN })
				aadd(aItensProcesso[nItem],{"ValorSeguro"          			, 0 })
				aadd(aItensProcesso[nItem],{"ValorFrete"          			, 0 })
				aadd(aItensProcesso[nItem],{"ValorInland"          			, 0 })
				aadd(aItensProcesso[nItem],{"ValorOutrasDespesas"   		, 0 })
				aadd(aItensProcesso[nItem],{"ValorDescontos"        		, 0 })
				aadd(aItensProcesso[nItem],{"ValorProforma"         		, Round(SC6->C6_QTDVEN * SC6->C6_PRCVEN,TamSx3("C7_TOTAL")[1]) })
				aadd(aItensProcesso[nItem],{"SaldoMovimentado"      		, Nil })
				aadd(aItensProcesso[nItem],{"Vincular"        				, Nil })
				aadd(aItensProcesso[nItem],{"SaldoAtual"        			, 0 })
				nPeso += iif(SB1->B1_PESO==0,1,SB1->B1_PESO) * SC6->C6_QTDVEN
				SC6->(dbSkip())
			EndDo
	
		//Next i	
		
		aadd(aDados,	{"PesoBruto"           , nPeso})
		aadd(aDados,	{"PesoLiquido"           , nPeso})
	
		aadd(aDados, {"PedidoVendaItens", aItensProcesso,.T.}) //.T. define se inclui 	: [ nesse nível				
	
	
		cJSON := EncodeUtf8(fGerJson(aDados))
		aRet := u_fRetNwl(cPedido, cFuncao, cJSON)	
		aadd(aRetorno,aRet)
		cJSON := ""
		aDados := {}
		aItensProcesso := {}
		//cJSON := AllTrim(cJSON)
		
		/*
		If lGeralog
			MemoWrite("C:\TOTVS\NWL_JSON\" + cPedido + cFuncao + ".txt",cJSON)
		EndIf 
		
		oRestClient:SetPostParams(cJSON)
		aHeadJSon := {}
		aadd(aHeadJSon,'Content-Type: application/json;odata=verbose')
	
		If oRestClient:Post(aHeadJSon)
			cRetorno :=  oRestClient:GetResult()
			lReturn := .T.
		Else
			cRetorno := oRestClient:cResult
			lReturn := .F.
		EndIf
	
		If lGeralog
			MemoWrite("C:\TOTVS\NWL_JSON\" + cPedido + cFuncao + ".txt",cJSON)
		EndIf
		
		If lReturn
			MSGINFO("Pedido integrado ao NARWAL com Sucesso!")
		Else
			MSGSTOP(DecodeUTF8(cRetorno))
		EndIf
		*/
	Next x
	
	cTexto := ""
	If len(aRetorno) > 0
		For i := 1 to len(aRetorno)
			cTexto += 'Pedido: ' + aRetorno[i][1][1] + ', Retorno da integração: '+ aRetorno[i][1][2] + Chr(13) + Chr(10)
		Next i
	Else
		cTexto := "Problemas na integração, contate o suporte da Narwal Sistemas: (48) 3433-9753"
	EndIf
	Aviso( "Narwal Sistemas", cTexto, { "Fechar"},3, "Resultado da integração",, '', .F., 50000 )
Return lReturn

// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 29/03/16 | Eliandro Cardoso  | Gera String no formato JSON.                                             
// ---------+-------------------+-----------------------------------------------------------
Static Function fGerJson(aDados, lQuebra, nNivel)
	*************************************************
	Local i         := 0
	Local x         := 0
	Local y         := 0
	Local cConteudo := ""
	Local cRet      := "{"
	Default lQuebra := .F.
	Default nNivel  := 0

	nNivel ++
	For i := 1 to Len(aDados)

		cConteudo := ""

		IF VALTYPE(aDados[i][2]) == "A"

			if Len(aDados[i]) == 2
				cConteudo := fGerJson(aDados[i][2],lQuebra,nNivel)
				cRet +=  iif(lQuebra,Space(nNivel*5),"") + '"' + aDados[i][1] + '" : ' + cConteudo + "," + iif(lQuebra,Chr(13)+Chr(10),"")
			Else
				cRet +=  iif(lQuebra,Space(nNivel*5),"") + '"' + aDados[i][1] + '" : ['
				For x := 1 to Len(aDados[i][2])
					cConteudo := fGerJson(aDados[i][2][x],lQuebra,nNivel)
					cRet += cConteudo + ','
				Next x
				cRet := SubStr(cRet,1,Len(cRet)-1)
				cRet += iif(lQuebra,Space(nNivel*5),"") + "]" + iif(lQuebra,Chr(13)+Chr(10),"")
			Endif
		Else
			If VALTYPE(aDados[i][2]) = "C"
				cConteudo := '"' + StrTran(AllTrim(aDados[i][2]),'"','') + '" '
			ElseIf VALTYPE(aDados[i][2]) = "N"
				cConteudo := AllTrim(cValToChar(aDados[i][2]))
			ElseIf VALTYPE(aDados[i][2]) = "D"
				cConteudo := '"'+DTOC(aDados[i][2])+'"'
			ElseIf VALTYPE(aDados[i][2]) = "L"
				cConteudo := IF(aDados[i][2], '"true"' , '"false"')
			Elseif VALTYPE(aDados[i][2]) = "U"
				cConteudo := "null"
			Endif

			cRet +=  iif(lQuebra,Space(nNivel*5),"") + '"' + AllTrim(aDados[i][1]) + '" : ' + cConteudo + "," + iif(lQuebra,Chr(13)+Chr(10),"")
		ENDIF
	Next i
	cRet += iif(lQuebra,Space(nNivel*5),"") + "}"

Return cRet

User Function Nwl010t()
***********************
Local aPedidos := {}
RpcSetEnv("01","01")
aAdd(aPedidos,"174617")
aAdd(aPedidos,"174753")
u_NWL010("integrar", aPedidos)
Return