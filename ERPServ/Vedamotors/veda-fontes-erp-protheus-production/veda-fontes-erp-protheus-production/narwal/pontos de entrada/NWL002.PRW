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
User Function NWL002(cFuncao, aPedidos, cDestino)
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
	Local aRetorno		 := {}
	Local aRet			 := {}
	Local cTexto		 := ""
	Local lReturn        := .F.
	Local x,i
	Private oRestClient    := FWRest():New(cUrl)
	Private lGeralog	   := SuperGetMv("NWL_GERLOG",,.F.)
	oRestClient:setPath("/api/pedidocompra/v2/" + cFuncao + "/")
	
	cPedido := aPedidos[Len(aPedidos)]
	//cPedPO := aPedidos[Len(aPedidos)]
	For x := 1 to len(aPedidos)
		SC7->(dbSetOrder(1))
		SC7->(dbSeek(xFilial("SC7") + aPedidos[x]))
				
		SA2->(dbSetOrder(1))
		SA2->(dbSeek(xFilial("SA2") + SC7->(C7_FORNECE + C7_LOJA)))
		
		aFornecedor := {}
		aadd(aFornecedor,{"Chave",SM0->M0_CODIGO + xFilial("SA2") + SC7->(C7_FORNECE + AllTrim(C7_LOJA))})
		aadd(aFornecedor,{"Nome" ,AllTrim(SA2->A2_NOME)})
		aadd(aFornecedor,{"NumeroDocumento" ,SA2->A2_CGC})
		aadd(aFornecedor,{"Agencia" ,AllTrim(SA2->A2_AGENCIA)})
		aadd(aFornecedor,{"Conta" ,AllTrim(SA2->A2_NUMCON)})
		aadd(aFornecedor,{"LinhaEndereco1" ,SA2->A2_END})
		aadd(aFornecedor,{"NomeCidade" ,SA2->A2_MUN})
		aadd(aFornecedor,{"Bairro" ,SA2->A2_BAIRRO})
		aadd(aFornecedor,{"Cep" ,SA2->A2_CEP})
		aadd(aFornecedor,{"Telefone" ,SA2->A2_TEL})
		aadd(aFornecedor,{"Estado" ,SA2->A2_EST})
		aadd(aFornecedor,{"PaisCodigo" ,SA2->A2_CODPAIS})
		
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
		aadd(aFilial,{"PaisCodigo"	  ,Nil})
		aadd(aFilial,{"EstadoSigla"	  ,Nil})
		
		aMoeda := {}
		SYF->(dbSetOrder(1))
		SYF->(dbSeek(xFilial("SYF") + SuperGetMv("NWL_MOEDA",,"BRL")))
		aadd(aMoeda,{"CodigoMoeda",SYF->YF_COD_GI})
		aadd(aMoeda,{"Chave"      ,SC7->C7_MOEDA})
		aadd(aMoeda,{"Descricao"  ,SYF->YF_DESC_SI})
		aadd(aMoeda,{"Simbolo"    ,SYF->YF_MOEDA})
		
		aFormaPagamento := {}
		If !SC7->C7_COND $ ("")
		
		EndIf
		
		aadd(aFormaPagamento,{"Chave" , SC7->C7_COND})
	
		aDados :={}
		aadd(aDados,	{"Chave"                , SM0->M0_CODIGO + xFilial("SC7") + aPedidos[x]})
		aadd(aDados,	{"Numero"               , aPedidos[x]   })
		aadd(aDados,	{"Filial"               , aFilial   })
		aadd(aDados,	{"Fornecedor"           , aFornecedor})
		aadd(aDados,	{"Moeda"              	, aMoeda   })
		aadd(aDados,	{"FormaPagamento"       , aFormaPagamento})	
		incProc('Pedido: '+ aPedidos[x])

		//For i := 1 to Len(aPedidos)
				cPedido := aPedidos[x]

				SC7->(dbGoTop())
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + cPedido))

				SA2->(dbGoTop())
				SA2->(dbSetOrder(1))
				SA2->(dbSeek(xFilial("SA2") + SC7->(C7_FORNECE + C7_LOJA)))

				While SC7->(!EOF()) .and. SC7->C7_NUM == cPedido

					SB1->(dbSetOrder(1))
					SB1->(dbSeek(xFilial("SB1") + SC7->C7_PRODUTO))

					SYD->(dbSetOrder(1))
					SYD->(dbSeek(xFilial("SYD") + SB1->B1_POSIPI))

					aNcmItem := {}
					aadd(aNcmItem,{"Chave"           , SYD->YD_TEC})
					aadd(aNcmItem,{"Codigo"          , SYD->YD_TEC})
					aadd(aNcmItem,{"Descricao"       , SYD->YD_DESC_P})

					aProduto := {}
					aadd(aProduto,{"Chave"                , SM0->M0_CODIGO + xFilial("SB1") + SC7->C7_PRODUTO})
					aadd(aProduto,{"Descricao"            , AllTrim(SB1->B1_DESC)})
					aadd(aProduto,{"Ncm"                  , aNcmItem})

					aadd(aItensProcesso,{})
					nItem := Len(aItensProcesso)

					aadd(aItensProcesso[nItem],{"Chave"                , SM0->M0_CODIGO + xFilial("SC7") + SC7->(C7_NUM + AllTrim(C7_ITEM))})
					aadd(aItensProcesso[nItem],{"Produto"              , aProduto})
					aadd(aItensProcesso[nItem],{"Ncm"                  , aNcmitem})
					aadd(aItensProcesso[nItem],{"HsCode"               , Nil })
					aadd(aItensProcesso[nItem],{"Quantidade"           , SC7->C7_QUANT })
					aadd(aItensProcesso[nItem],{"Preco"                , SC7->C7_PRECO })
					aadd(aItensProcesso[nItem],{"PesoLiquidoUnitario"  , iif(SB1->B1_PESO==0,1,SB1->B1_PESO) })
					aadd(aItensProcesso[nItem],{"PesoLiquido"   	   , iif(SB1->B1_PESO==0,1,SB1->B1_PESO) * SC7->C7_QUANT})
					aadd(aItensProcesso[nItem],{"unidadeMedidaChave"   , SB1->B1_UM})
					
					aFornecedor := {}
					aadd(aFornecedor,{"Chave",SM0->M0_CODIGO + xFilial("SA2") + SC7->(C7_FORNECE + AllTrim(C7_LOJA))})
					aadd(aFornecedor,{"Nome" ,AllTrim(SA2->A2_NOME)})
					aadd(aFornecedor,{"NumeroDocumento" ,SA2->A2_CGC})
					aadd(aFornecedor,{"Agencia" ,AllTrim(SA2->A2_AGENCIA)})
					aadd(aFornecedor,{"Conta" ,AllTrim(SA2->A2_NUMCON)})
					aadd(aFornecedor,{"LinhaEndereco1" ,SA2->A2_END})
					aadd(aFornecedor,{"NomeCidade" ,SA2->A2_MUN})
					aadd(aFornecedor,{"Bairro" ,SA2->A2_BAIRRO})
					aadd(aFornecedor,{"Cep" ,SA2->A2_CEP})
					aadd(aFornecedor,{"Telefone" ,SA2->A2_TEL})
					aadd(aFornecedor,{"Estado" ,SA2->A2_EST})
					aadd(aFornecedor,{"PaisCodigo" ,SA2->A2_CODPAIS})
					
					aadd(aItensProcesso[nItem],{"Fornecedor"   , aFornecedor})
		
					aFabricante := {}
					aadd(aFabricante,{"Chave",SM0->M0_CODIGO + xFilial("SA2") + SC7->(C7_FORNECE + AllTrim(C7_LOJA))})
					aadd(aFabricante,{"Nome" ,AllTrim(SA2->A2_NOME)})
					aadd(aFabricante,{"NumeroDocumento" ,SA2->A2_CGC})
					aadd(aFabricante,{"Agencia" ,AllTrim(SA2->A2_AGENCIA)})
					aadd(aFabricante,{"Conta" ,AllTrim(SA2->A2_NUMCON)})
					aadd(aFabricante,{"LinhaEndereco1" ,SA2->A2_END})
					aadd(aFabricante,{"NomeCidade" ,SA2->A2_MUN})
					aadd(aFabricante,{"Bairro" ,SA2->A2_BAIRRO})
					aadd(aFabricante,{"Cep" ,SA2->A2_CEP})
					aadd(aFabricante,{"Telefone" ,SA2->A2_TEL})
					aadd(aFabricante,{"Estado" ,SA2->A2_EST})
					aadd(aFabricante,{"PaisCodigo" ,SA2->A2_CODPAIS})
					aadd(aItensProcesso[nItem],{"Fabricante"   , aFabricante})
				
					SC7->(dbSkip())
				EndDo

			//Next i		
			aadd(aDados, {"ItensPedidoCompra", aItensProcesso,.T.}) //.T. define se inclui 	: [ nesse nível	
			
			cJSON := EncodeUtf8(fGerJson(aDados))
			aRet := u_fRetNwl(cPedido, cFuncao, cJSON)	
			aadd(aRetorno,aRet)
			aDados := {}
			aItensProcesso := {}
			cJSON := ''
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
	
Return 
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
