#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINTSC7

Classe para integrar informações e criar pedido de compras no protheus.

@author    Joaquim Novaes Jr
@version   12
@since     02/06/2022
/*/
//------------------------------------------------------------------------------------------

WSRESTFUL thomp_pedidocompra DESCRIPTION "WebService Rest Cadastro de Pedido de Compra + Pre-Nota"

	WSDATA cnpj       AS STRING

	WSMETHOD POST DESCRIPTION "Cadastro de Pedido de Compra + Pre-Nota" WSSYNTAX "/thomp_pedidocompra/" PATH "/thomp_pedidocompra/"

END WSRESTFUL

WSMETHOD POST QUERYPARAM cnpj WSSERVICE thomp_pedidocompra
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cContent  := ''
	Local cDescRet  := ''
	Local cApiKey 	:= ''
	Local cStatRet  := 400
	Local aArrDados := {}
	Local oParseJson
	Local cReturn := ""
	
	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_pedidocompra',.F.)

	cErrorBloc  := ''
	lErroBloc   := .F.
	bErrorBloc  := ErrorBlock( { |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) } )

	// -------------------------------------
	// Faz Autenticação via APITOKEN [SX6]
	// --------------------------------------
	::SetHeader('Access-Control-Allow-Credentials' , "true")

	cApiKey := ::GetHeader('api-key')

	If U_ChkApiKey( cApiKey )

		Begin Sequence

			Default ::cnpj     := ""

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			//Se não existir o diretório de logs dentro da Protheus Data, será criado
			IF !ExistDir(LOG_DIRECTORY)
				MakeDir(LOG_DIRECTORY)
			EndIF

			oObjRet:SetEmpresa(::cnpj)
			If Len(oObjRet:aEmpresa) == 0
				cStatRet    := 401
				cDescRet    := "CNPJ emitente "+::cnpj+" não possui uma filial correspondente no protheus..."

				oUDLOGFONTE:Write(cDescRet)
				Break
			Endif

			::SetContentType('application/problem+json')        // define o formato do retorno
			cContent    := ::GetContent()
			//cToken      := ::GetHeader('authorization')

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/thomp_pedidocompra/')
			oObjRet:SetEntidade('thomp_pedidocompra')

			/*
			RpcClearEnv()
			RpcSetType(3)
			RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])
			*/ 

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])
			
			cUser_Comprador := SuperGetMv("AM_USCACQU",.F.,"")
			cPass_Comprador := SuperGetMv("AM_PSCACQU",.F.,"")
			If !Empty(cUser_Comprador) .AND. !Empty(cPass_Comprador)
				RpcClearEnv()
				RpcSetType(3)
				If RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2],cUser_Comprador,cPass_Comprador)
					If FWJsonDeserialize(cContent,@oParseJson)
						cReturn := fPost(oParseJson, @cStatRet, @cDescRet, @aArrDados)
					Else
						cStatRet    := 500
						cDescRet    := 'Parser Json Error.'
					EndIF
				Else
					cStatRet := 100
					cDescRet := 'Não foi possível realizar conexão no protheus com o usuário '+cUser_Comprador+' (AM_USCACQU).'
				EndIf
			Else
				cStatRet := 100
				cDescRet := 'Usuario definido como comprador não existe cadastrado. Confirmar no protheus os parâmetros (SX6) AM_USCACQU e AM_PSCACQU'
			EndIf

		End Sequence

		ErrorBlock(bErrorBloc)

		If lErroBloc
			//If cStatRet == 200
				cStatRet := 401
				cDescRet := "Erro fatal na execução da consulta: "+cErrorBloc
			//EndIf
			oUDLOGFONTE:Write(cErrorBloc)
		Endif

		oUDLOGFONTE:Write('FIM')
		oUDLOGFONTE:Close()

		oObjRet:SetStatus(cStatRet)
		oObjRet:SetDescricao(cDescRet)

		If cStatRet == 200
			oObjRet:SetJsonRet(cReturn)
			::SetResponse(oObjRet:Set3Response())
		Else
			oObjRet:SetArrData(aArrDados)
			::SetResponse(oObjRet:SetResponse())
		EndIf

		FreeObj(oObjRet)
	Else
		oObjRet:SetCodigo('001')
		oObjRet:SetInstance('/fsw/thomp_pedidocompra/')
		oObjRet:SetEntidade('thomp_pedidocompra')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet



Static Function fPost(oParseJson, cStatRet, cDescRet, aArrDados)

	Local aCabec := {}
	Local aLinha := {}
	Local aItens := {}
	Local aRatCC := {}
	Local cId_Thompson := AllTrim(oParseJson:pedido:id_thompson)
	Local cC7_NUM := CriaVar('C7_NUM', .T.)
	Local cC7_FORNECE := Padr(oParseJson:pedido:codigo_for,TamSX3("C7_FORNECE")[1])
	Local cC7_LOJA := Padr(oParseJson:pedido:loja_for,TamSX3("C7_LOJA")[1])
	Local cC7_COND  := Padr(oParseJson:pedido:cond_pag,TamSX3("C7_COND")[1])
	Local cC7_CONTATO := DecodeUTF8(Padr(oParseJson:pedido:contato,TamSX3("C7_CONTATO")[1]), "cp1252")
	Local cC7_FILENT := cFilAnt
	Local nC7_MOEDA := IIF(oParseJson:pedido:moeda == 0,1,oParseJson:pedido:moeda)
	Local nC7_TXMOEDA := IIF(oParseJson:pedido:taxa_cotacao == 0,1,oParseJson:pedido:taxa_cotacao)
	Local cC7_TPFRETE := Padr(oParseJson:pedido:tipo_frete,TamSX3("C7_TPFRETE")[1])
	Local nC7_FRETE := oParseJson:pedido:valor_frete
	Local nC7_DESPESA := oParseJson:pedido:valor_despesas
	Local nC7_SEGURO := oParseJson:pedido:valor_seguro
	Local nC7_VLDESC := oParseJson:pedido:valor_desconto
	Local cC7_ZZUSACQ := oParseJson:pedido:usuario_thompson
	Local cC7_ZZNPACQ := oParseJson:pedido:pedido_thompson
	
	/*
	Local cC7_ZZIDTHO := oParseJson:pedido:id_thompson
	Local cF1_DOC  := Padr(oParseJson:pedido:numero_nota,TamSX3("F1_DOC")[1])
	Local cF1_SERIE := Padr(oParseJson:pedido:serie_nota,TamSX3("F1_SERIE")[1])
	Local cF1_FORMUL := IIF(!Empty(cF1_DOC),"N","S")
	*/
	Local oItens := oParseJson:pedido:itens
	Local oRateio
	Local aCampos_Det := {}
	Local cCampo := ""
	Local lErro := .F.
	Local cQuery        := ''
	Local cAlias := GetNextAlias()
	Local oStatement    := FWPreparedStatement():New()
	Local nI := 0
	Local nJ := 0
	Local nK := 0
	Local cErro := ""
	Local aArr := {}
	Local oJson := LTJsonObject():New()
	Local oItem_Ret
	Local aItem_Ret := {} 
	Local cReturn := ""

	Private lMsErroAuto := .F.

	SA2->(dbSetOrder(1))
	SB1->(dbSetOrder(1))
	SC7->(dbSetOrder(1))
	SX5->(dbSetOrder(1))

	cStatRet := 200
	cDescRet := 'Integração realizado com sucesso.'

	//Valida Informações Obrigatórias
	If Empty(cC7_FORNECE) .OR. Empty(cC7_LOJA)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campos \"codigo_for\" ou \"loja_for\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	If Empty(cC7_COND)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campo \"cond_pag\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	If Empty(cC7_TPFRETE)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campo \"tipo_frete\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	If Len(oItens) == 0
		cStatRet := 100
		cDescRet := 'Não foram enviados informações dos produtos \"itens\" do pedido de compras.'
		Return
	Else
		For nI := 1 To Len(oItens)
			aCampos_Det := {"item","grupo_controladoria","produto","quantidade","valor_unitario","valor_total","data_entrega"} //,"observacoes"}
			For nJ := 1 To Len(aCampos_Det)
				cCampo := "oItens["+AllTrim(Str(nI))+"]:"+aCampos_Det[nJ]
				If Empty(&cCampo)
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo \"'+aCampos_Det[nJ]+'\" para realizar a inclusão do pedido de compras.'
					lErro := .T.
					Exit
				EndIf
			Next nJ
			If lErro
				Exit
			Else
				If nI == 1 .AND. Empty(oItens[nI]:telefone_unidade)
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo \"telefone_unidade\" para realizar a inclusão do pedido de compras.'
					lErro := .T.
					Exit
				EndIf
				If Empty(oItens[nI]:centro_custo) .AND. Len(oItens[nI]:rateio) == 0
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo \"centro_custo\" para realizar a inclusão do pedido de compras.'
					lErro := .T.
					Exit
				EndIf
				If Empty(oItens[nI]:item_contabil) .AND. Len(oItens[nI]:rateio) == 0
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo \"item_contabil\" para realizar a inclusão do pedido de compras.'
					lErro := .T.
					Exit
				EndIf
				If Empty(oItens[nI]:classe_valor) .AND. Len(oItens[nI]:rateio) == 0
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo \"classe_valor\" para realizar a inclusão do pedido de compras.'
					lErro := .T.
					Exit
				EndIf
				If Len(oItens[nI]:rateio) > 0
					oRateio := oItens[nI]:rateio
					aCampos_Det := {"percentual","centro_custo","item_contabil","classe_valor"}
					For nJ := 1 To Len(oRateio)
						For nK := 1 To Len(aCampos_Det)
							cCampo := "oRateio["+AllTrim(Str(nK))+"]:"+aCampos_Det[nK]
							If Empty(cCampo)
								cStatRet := 100
								cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo de rateio \"rateio:'+aCampos_Det[nK]+'\" para realizar a inclusão do pedido de compras.'
								lErro := .T.
								Exit
							EndIf
						Next nK
						If lErro
							Exit
						EndIf
					Next nJ
					If lErro
						Exit
					EndIf
				EndIf
			EndIf
		Next nI
		If lErro
			Return
		EndIf
	EndIf

	Begin Transaction

		//Inclui Pedido de Compras
		AADD(aCabec,{"C7_NUM" ,cC7_NUM})
		AADD(aCabec,{"C7_EMISSAO" ,dDataBase})
		AADD(aCabec,{"C7_FORNECE" ,cC7_FORNECE})
		AADD(aCabec,{"C7_LOJA" ,cC7_LOJA})
		AADD(aCabec,{"C7_COND" ,cC7_COND})
		AADD(aCabec,{"C7_CONTATO" ,cC7_CONTATO})
		AADD(aCabec,{"C7_FILENT" ,cC7_FILENT})
		AADD(aCabec,{"C7_MOEDA" ,nC7_MOEDA})
		AADD(aCabec,{"C7_TXMOEDA" ,nC7_TXMOEDA})
		AADD(aCabec,{"C7_TPFRETE" ,cC7_TPFRETE})
		AADD(aCabec,{"C7_FRETE" ,nC7_FRETE})
		AADD(aCabec,{"C7_DESPESA" ,nC7_DESPESA})
		AADD(aCabec,{"C7_SEGURO" ,nC7_SEGURO})
		AADD(aCabec,{"C7_VLDESC" ,nC7_VLDESC})
		//AADD(aCabec,{"C7_ZZIDTHO",cC7_ZZIDTHO})

		For nI := 1 To Len(oItens)
			aLinha := {}
			AADD(aLinha,{"C7_ZCODBEM" ,Padr(oItens[nI]:codigo_bem,TamSX3("C7_ZCODBEM")[1]),Nil})
			AADD(aLinha,{"C7_ZZGRUPO" ,Padr(oItens[nI]:grupo_controladoria,TamSX3("C7_ZZGRUPO")[1]),Nil})
			AADD(aLinha,{"C7_PRODUTO" ,Padr(oItens[nI]:produto,TamSX3("C7_PRODUTO")[1]),Nil})
			AADD(aLinha,{"C7_QUANT" ,oItens[nI]:quantidade ,Nil})
			AADD(aLinha,{"C7_PRECO" ,oItens[nI]:valor_unitario ,Nil})
			AADD(aLinha,{"C7_TOTAL" ,oItens[nI]:valor_total ,Nil})
			//If !Empty(oItens[nI]:centro_custo)
				AADD(aLinha,{"C7_CC" ,Padr(oItens[nI]:centro_custo,TamSX3("C7_CC")[1]),Nil})
			//EndIf
			//If !Empty(oItens[nI]:item_contabil)
				AADD(aLinha,{"C7_ITEMCTA" ,Padr(oItens[nI]:item_contabil,TamSX3("C7_ITEMCTA")[1]),Nil})
			//EndIf
			//If !Empty(oItens[nI]:classe_valor)
				AADD(aLinha,{"C7_CLVL" ,Padr(oItens[nI]:classe_valor,TamSX3("C7_CLVL")[1]),Nil})
			//EndIf
			AADD(aLinha,{"C7_DATPRF" ,Ctod(oItens[nI]:data_entrega) ,Nil})
			AADD(aLinha,{"C7_ZZTEL" ,Padr(oItens[nI]:telefone_unidade,TamSX3("C7_PRODUTO")[1]) ,Nil})
			AADD(aLinha,{"C7_OBS" ,DecodeUTF8(Padr(oItens[nI]:observacoes,TamSX3("C7_OBS")[1]), "cp1252") ,Nil})
			AADD(aLinha,{"C7_ZZIDTHO" ,cId_Thompson ,Nil})
			AADD(aLinha,{"C7_ZZUSACQ" ,cC7_ZZUSACQ ,Nil})
			AADD(aLinha,{"C7_ZZPARNU" ,Padr(oItens[nI]:partnumber,TamSX3("C7_ZZPARNU")[1]) ,Nil})
			AADD(aLinha,{"C7_ZZNPACQ" ,cC7_ZZNPACQ ,Nil})
			AADD(aItens,aLinha)

			// Monta itens rateio
			If Len(oItens[nI]:rateio)
				SB1->(dbSeek(xFilial("SB1")+Padr(oItens[nI]:produto,TamSX3("C7_PRODUTO")[1])))

				AADD(aRatCC,{Padr(oItens[nI]:item,TamSX3("C7_ITEM")[1]),{}})

				oRateio := oItens[nI]:rateio
				For nJ := 1 To Len(oRateio)
					aLinha := {}
					AADD(aLinha, {"CH_FILIAL" , xFilial("SCH"), Nil})
					AADD(aLinha, {"CH_ITEM" , StrZero(nJ, TamSx3("CH_ITEM")[1]), Nil})
					AADD(aLinha, {"CH_PERC" , oRateio[nJ]:percentual, Nil})
					AADD(aLinha, {"CH_CC" , oRateio[nJ]:centro_custo, Nil})
					AADD(aLinha, {"CH_CONTA" , SB1->B1_CONTA, Nil})
					AADD(aLinha, {"CH_ITEMCTA" , oRateio[nJ]:item_contabil, Nil})
					AADD(aLinha, {"CH_CLVL" , oRateio[nJ]:classe_valor, Nil})
					AADD(aLinha, {"CH_ZZBEM" , oRateio[nJ]:codigo_bem, Nil})

					AADD(aRatCC[Len(aRatCC)][2], aClone(aLinha))
				Next nJ
			EndIf

			oItem_Ret  := LTJsonObject():New()
			oItem_Ret:PutVal('Item'               , StrZero(Len(aItens),TamSX3("C7_ITEM")[1]) )

			AADD(aItem_Ret,oItem_Ret)

		Next nI

		MSExecAuto({|k,v,w,x,y,z| MATA120(k,v,w,x,y,z)},1,aCabec,aItens,3,,aRatCC)

		If lMsErroAuto
			cErro := MostraErro("\LOGS",cC7_NUM+".LOG")

			Ferase("\LOGS\"+cC7_NUM+".LOG")

			AADD(aArr, {'erro_pedido'     , EncodeUTF8(AllTrim(cErro),'cp1252') 	})
			AADD(aArrDados, aArr)

			cStatRet := 401
			cDescRet := 'Erro ao tentar incluir o pedido de compra.'

			RollBackSX8()
			DisarmTransaction()
		Else
			oJson:PutVal('Pedido', cC7_NUM )
			oJson:PutVal('Itens'  , aItem_Ret)

			cReturn := oJson:ToJson()

		EndIf

	End Transaction

Return(cReturn)
