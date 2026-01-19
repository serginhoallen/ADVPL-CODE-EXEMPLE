#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINTNFE

Classe para integrar informa��es e criar Pr�-Nota de Entrada.

@author    Joaquim Novaes Jr
@version   12
@since     02/06/2022
/*/
//------------------------------------------------------------------------------------------

User Function AMINTNFE()
Return

	WSRESTFUL thomp_prenota DESCRIPTION "WebService Rest Cadastro de Pré-Nota de Entrada"

		WSDATA cnpj       AS STRING

		WSMETHOD POST DESCRIPTION "Cadastro de Pré-Nota de Entrada" WSSYNTAX "/thomp_prenota/" PATH "/thomp_prenota/"

	END WSRESTFUL

WSMETHOD POST QUERYPARAM cnpj WSSERVICE thomp_prenota
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cContent  := ''
	Local cDescRet  := ''
	Local cApiKey 	:= ''
	Local cStatRet  := 400
	Local aArrDados := {}

	Private oParseJson
	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_prenota',.F.)
	Private lRetPass := .F.


	cErrorBloc  := ''
	lErroBloc   := .F.
	bErrorBloc  := ErrorBlock( { |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) } )

	// Faz Autentica��o via APITOKEN [SX6]
	::SetHeader('Access-Control-Allow-Credentials' , "true")

	cApiKey := ::GetHeader('api-key')

	If U_ChkApiKey( cApiKey )

		Begin Sequence

			Default ::cnpj     := ""

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			//Se n�o existir o diret�rio de logs dentro da Protheus Data, ser� criado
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

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/thomp_prenota/')
			oObjRet:SetEntidade('thomp_prenota')

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			If FWJsonDeserialize(cContent,@oParseJson)
				fPost(@cStatRet, @cDescRet, @aArrDados, @lRetPass)
			Else
				cStatRet    := 500
				cDescRet    := 'Parser Json Error.'
			EndIF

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
		if !lRetPass
			oObjRet:SetStatus(cStatRet)
			oObjRet:SetDescricao(cDescRet)
			oObjRet:SetArrData(aArrDados)

			::SetResponse(oObjRet:SetResponse())

			FreeObj(oObjRet)
		else
			cClonJson := '{'+ CRLF
			cClonJson += '"status":'+cValToChar(cStatRet)+',' + CRLF
			cClonJson += '"codigo":"'+oObjRet:ccodigo+'",'+ CRLF
			cClonJson += '"descricao":"'+cDescRet+'",'+ CRLF
			cClonJson += '"lib_senha": true,'+ CRLF
			cClonJson += '"instance":"'+oObjRet:cinstance+'"'+ CRLF
			cClonJson += '}'

			::SetResponse(cClonJson)
		endif
		//

	Else
		oObjRet:SetCodigo('001')
		oObjRet:SetInstance('/fsw/thomp_prenota/')
		oObjRet:SetEntidade('thomp_prenota')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} fPost

Fun��o que recebe json com informa��es da nf e inclui a pr�-nota.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------
Static Function fPost(cStatRet, cDescRet, aArrDados,lRetPass)

	Local aCabec := {}
	Local aLinha := {}
	Local aItens := {}
	Local aRatCC := {}
	Local cF1_ZZIDTHO := AllTrim(oParseJson:prenota:id_thompson)
	Local cF1_FORNECE := Padr(oParseJson:prenota:codigo_for,TamSX3("C7_FORNECE")[1])
	Local cF1_LOJA := Padr(oParseJson:prenota:loja_for,TamSX3("C7_LOJA")[1])
	Local cF1_COND  := Padr(oParseJson:prenota:cond_pag,TamSX3("C7_COND")[1])
	Local nF1_MOEDA := IIF(oParseJson:prenota:moeda == 0,1,oParseJson:prenota:moeda)
	Local nF1_TXMOEDA := IIF(oParseJson:prenota:taxa_cotacao == 0,1,oParseJson:prenota:taxa_cotacao)
	//Campo F1_TPFRETE passa a n�o receber conte�do pois, segundo TDN abaixo, F1_TPFRETE dever� ser preenchido apenas quando n�o existir pedido vinculado.
	//Em 100% dos casos da NF integrada do ACQUA, vai existir PC vinculado
	//Atualiza��o em 19/02/2025 - Joaquim Novaes
	//https://centraldeatendimento.totvs.com/hc/pt-br/articles/360012068432-Cross-Segmentos-Totvs-Backoffice-Protheus-SIGACOM-Help-A103FRETE-no-Documento-de-Entrada-MATA103-F1-TPFRETE-n%C3%A3o-traz-conte%C3%BAdo-do-Pedido-de-Compra
	Local cF1_TPFRETE := "" //Padr(Upper(oParseJson:prenota:tipo_frete),TamSX3("C7_TPFRETE")[1])
	Local nF1_FRETE := oParseJson:prenota:valor_frete
	Local nF1_DESPESA := oParseJson:prenota:valor_despesas
	Local nF1_SEGURO := oParseJson:prenota:valor_seguro
	Local nF1_VLDESC := oParseJson:prenota:valor_desconto
	Local nDesc_Original := nF1_VLDESC
	Local nDesc_Rateio := 0
	Local nF1_VALMERC := 0
	Local dF1_EMISSAO := Stod(oParseJson:prenota:data_emissao)
	Local cF1_DOC  := AllTrim(oParseJson:prenota:numero_nota) //StrZero(Val(oParseJson:prenota:numero_nota),TamSX3("F1_DOC")[1])
	Local cF1_SERIE := AllTrim(oParseJson:prenota:serie_nota)
	Local cF1_CHVNFE := AllTrim(oParseJson:prenota:chave_nfe)
	Local cF1_ZZCHAMA := AllTrim(oParseJson:prenota:id_chamado)
	Local oParcelas := oParseJson:prenota:parcelas
	Local cF1_FORMUL := IIF(!Empty(oParseJson:prenota:numero_nota),"N","S")
	Local oItens := oParseJson:prenota:itens
	Local cF1_ZZUSTHO := AllTrim(oParseJson:prenota:usuario_thompson)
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
	Local nValor_Parcelas := 0
	Local nValor_NF := 0
	Local aArr := {}
	Local cTpNrNfs  := SuperGetMV("MV_TPNRNFS")

	Private cIDProt := AllTrim(oParseJson:prenota:id_protheus)
	Private cSenha_Duplicidade := ""
	Private cMensagem_Erro := ""
	Private lMsErroAuto := .F.
	//Aplicado tratativa para garantir que o campo F1_SERIE sempre tenha 3 posi��es com ZEROS � esquerda
	If Len(cF1_SERIE) < TamSX3("F1_SERIE")[1]
		cF1_SERIE := Replicate("0",(TamSX3("F1_SERIE")[1])-Len(cF1_SERIE))+cF1_SERIE
	EndIf

	If Type("oParseJson:prenota:senha_libera") <> 'U' .AND. !Empty(oParseJson:prenota:senha_libera)
		cSenha_Duplicidade := AllTrim(oParseJson:prenota:senha_libera)
	EndIf

	SA2->(dbSetOrder(1))
	SB1->(dbSetOrder(1))
	SC7->(dbSetOrder(1))
	SF1->(dbSetOrder(1))
	SX5->(dbSetOrder(1))
	SCH->(dbSetOrder(1))

	//Valida n�mero da NF com 9 d�gitos
	//Data: 09/05/2024
	//Por: Joaquim Novaes
	If Len(cF1_DOC) <> TamSX3("F1_DOC")[1]
		cStatRet := 100
		cDescRet := 'Número da NF deve ser enviado com '+AllTrim(Str(TamSX3("F1_DOC")[1]))+' posições.'
		Return
	EndIf

	//Valida Informa��es Obrigat�rias
	If Empty(cF1_FORNECE) .OR. Empty(cF1_LOJA)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campos \"codigo_for\" ou \"loja_for\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	If Empty(cF1_SERIE)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação do campo \"serie_nota\" para realizar a inclusão da pré-nota de entrada.'
		Return
	EndIf
	If cF1_FORMUL == "N" .AND. Empty(cF1_DOC)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campo \"numero_nota\", com formulário próprio NÃO, para realizar a inclusão da pré-nota de entrada.'
		Return
	EndIf
	If cF1_FORMUL == "S"
		SX5->(dbSetOrder(1))
		If SX5->(dbSeek(cFilAnt+"01"+Padr(cF1_SERIE,TamSX3("X5_CHAVE")[1])))
			cF1_DOC := StrZero(Val(SX5->X5_DESCRI),TamSX3("F1_DOC")[1])
			If RecLock("SX5",.F.)
				SX5->X5_DESCRI := Soma1(cF1_DOC)
				SX5->(MsUnlock())
			EndIf
		Else
			cStatRet := 100
			cDescRet := 'Não foi localizado sequência de numeração de nota fiscal para a série enviada em \"serie_nota\", com formulário próprio SIM, para realizar a inclusão da pré-nota de entrada.'
			Return
		EndIf
	ElseIf SF1->(dbSeek(xFilial("SF1")+cF1_DOC+cF1_SERIE+cF1_FORNECE+cF1_LOJA)) .and. empty(cSenha_Duplicidade) // TOTVS - S�rgio
		cStatRet := 100
		cDescRet := 'Ja existe nota cadastrada para numero_nota \"'+cF1_DOC+'\", serie_nota \"'+cF1_SERIE+'\", codigo_for \"'+cF1_FORNECE+'\" e loja_for \"'+cF1_LOJA+'\".' //Sérgio
		lRetPass := .T. // TOTVS - S�rgio
		Return lRetPass
	ElseIf !VALIDA_DUPL_NOTA(cF1_DOC,cF1_SERIE,cF1_FORNECE,cF1_LOJA,@cDescRet)
		If Empty(cSenha_Duplicidade) .OR. !VALIDA_SENHA(cF1_DOC,cF1_FORNECE,cF1_LOJA,@cDescRet,cIDProt)
			cStatRet := 100
			Return
		EndIf
	EndIf
	If Empty(cF1_COND)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campo \"cond_pag\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	/*
	//Campo F1_TPFRETE passa a n�o receber conte�do pois, segundo TDN abaixo, F1_TPFRETE dever� ser preenchido apenas quando n�o existir pedido vinculado.
	//Em 100% dos casos da NF integrada do ACQUA, vai existir PC vinculado
	//Atualiza��o em 19/02/2025 - Joaquim Novaes
	//https://centraldeatendimento.totvs.com/hc/pt-br/articles/360012068432-Cross-Segmentos-Totvs-Backoffice-Protheus-SIGACOM-Help-A103FRETE-no-Documento-de-Entrada-MATA103-F1-TPFRETE-n%C3%A3o-traz-conte%C3%BAdo-do-Pedido-de-Compra
	If Empty(cF1_TPFRETE)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campo \"tipo_frete\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	*/
	If Len(oItens) == 0
		cStatRet := 100
		cDescRet := 'Não foram enviados informações dos produtos \"itens\" do pedido de compras.'
		Return
	Else
		For nI := 1 To Len(oItens)
			aCampos_Det := {"item","grupo_controladoria","produto","quantidade","valor_unitario","valor_total","pedido","item_pedido","observacoes"}
			For nJ := 1 To Len(aCampos_Det)
				cCampo := "oItens["+AllTrim(Str(nI))+"]:"+aCampos_Det[nJ]
				If Empty(&cCampo)
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', não foi enviado a informação do campo \"'+aCampos_Det[nJ]+'\" para realizar a inclusão do pedido de compras.'
					lErro := .T.
					Exit
				EndIf
			Next nJ
			If !lErro
				If !SC7->(dbSeek(xFilial("SC7")+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])))
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', pedido \"'+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+'\" e item_pedido \"'+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])+'\" não existem cadastrados no protheus.'
					lErro := .T.
					Exit
				ElseIf SC7->(C7_FORNECE+C7_LOJA) <> cF1_FORNECE+cF1_LOJA
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', código de fornecedor/loja vinculado ao pedido \"'+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+'\" e item_pedido \"'+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])+'\" não corresponde ao codigo_for \"'+cF1_FORNECE+'\" e loja_for \"'+cF1_LOJA+'\".'
					lErro := .T.
					Exit
				ElseIf SC7->C7_RESIDUO == "S"
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', o pedido \"'+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+'\" e item_pedido \"'+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])+'\" encontra-se encerrado por eliminação de resíduo.'
					lErro := .T.
					Exit
				ElseIf SC7->(C7_QUANT-C7_QUJE) <= 0
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', o pedido \"'+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+'\" e item_pedido \"'+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])+'\" encontra-se encerrado por já estar 100% atendido.'
					lErro := .T.
					Exit
				ElseIf SC7->(C7_QUANT-C7_QUJE-C7_QTDACLA) < oItens[nI]:quantidade
					cStatRet := 100
					cDescRet := 'No item '+StrZero(nI,TamSX3("C7_ITEM")[1])+', o pedido \"'+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+'\" e item_pedido \"'+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])+'\" não possui saldo suficiente para atender à quantidade informada \"'+AllTrim(Transform(oItens[nI]:quantidade,PesqPict("SD1","D1_QUANT")))+'\".'
					lErro := .T.
					Exit
				EndIf
			Else
				Exit
			EndIf
		Next nI

		//Compara somat�ria de valores de Itens e Parcelas
		If Len(oParcelas) > 0
			For nI := 1 To Len(oParcelas)
				nValor_Parcelas += oParcelas[nI]:valor
			Next nI
			For nI := 1 To Len(oItens)
				nValor_NF += oItens[nI]:valor_total
			Next nI

			If nValor_Parcelas <> nValor_NF
				cStatRet := 100
				cDescRet := 'Somatória de valores dos itens da NF '+AllTrim(Transform(nValor_NF,PesqPict("SD1","D1_TOTAL")))+' deve ser igual à somatória dos valores das parcelas '+AllTrim(Transform(nValor_Parcelas,PesqPict("SD1","D1_TOTAL")))+'.'
				lErro := .T.
			EndIf
		EndIf
	EndIf

	If lErro
		Return
	EndIf

	cStatRet := 200
	cDescRet := 'Integração realizado com sucesso.'
	lRetPass := .F.

	//Calcula Valor Total
	For nI := 1 To Len(oItens)
		nF1_VALMERC += oItens[nI]:valor_total
	Next nI

	Begin Transaction

		SA2->(dbSeek(xFilial("SA2")+cF1_FORNECE+cF1_LOJA))

		aCabec := {}
		aItens := {}
		AADD(aCabec,  		{"F1_DOC"     , cF1_DOC			, NIL})
		AADD(aCabec, 		{"F1_SERIE"   , cF1_SERIE		, NIL})
		AADD(aCabec, 		{"F1_FORNECE" , cF1_FORNECE  	, NIL})
		AADD(aCabec, 		{"F1_LOJA"    , cF1_LOJA    	, NIL})
		AADD(aCabec, 		{"F1_COND" 	  , cF1_COND    	, NIL})
		AADD(aCabec, 		{"F1_EMISSAO" , dF1_EMISSAO		, Nil})
		AADD(aCabec, 		{"F1_EST"     , SA2->A2_EST		, Nil})
		AADD(aCabec, 		{"F1_TIPO"    , 'N'				, Nil})
		AADD(aCabec,		{"F1_FORMUL"  , cF1_FORMUL		, Nil})
		AADD(aCabec, 		{"F1_DTDIGIT" , dDataBase		, Nil})
		AADD(aCabec, 		{"F1_ESPECIE" , 'SPED'			, Nil})
		//AADD(aCabec, 		{"F1_DESPESA" , nF1_DESPESA		, Nil})
		//AADD(aCabec,		{"F1_DESCONT" , nF1_VLDESC		, Nil})
		//AADD(aCabec,		{"F1_SEGURO"  , nF1_SEGURO		, Nil})
		AADD(aCabec,		{"F1_MOEDA"   , nF1_MOEDA		, Nil})
		AADD(aCabec,		{"F1_TXMOEDA" , nF1_TXMOEDA		, Nil})
		//Campo F1_TPFRETE passa a n�o receber conte�do pois, segundo TDN abaixo, F1_TPFRETE dever� ser preenchido apenas quando n�o existir pedido vinculado.
		//Em 100% dos casos da NF integrada do ACQUA, vai existir PC vinculado
		//Atualiza��o em 19/02/2025 - Joaquim Novaes
		//https://centraldeatendimento.totvs.com/hc/pt-br/articles/360012068432-Cross-Segmentos-Totvs-Backoffice-Protheus-SIGACOM-Help-A103FRETE-no-Documento-de-Entrada-MATA103-F1-TPFRETE-n%C3%A3o-traz-conte%C3%BAdo-do-Pedido-de-Compra
		//AADD(aCabec,    	{"F1_TPFRETE" , cF1_TPFRETE		, Nil})
		//AADD(aCabec, 		{"F1_FRETE"	  , nF1_FRETE		, Nil})

		For nI := 1 To Len(oItens)
			If nI < Len(oItens)
				nDesc_Rateio := Round(nDesc_Original * oItens[nI]:valor_total/nF1_VALMERC,TamSX3("D1_VALDESC")[2])
				nF1_VLDESC -= nDesc_Rateio
			Else
				nDesc_Rateio := nF1_VLDESC
			EndIf
			aLinha := {}
			AADD(aLinha,{"D1_ZZGRUPO"	, Padr(oItens[nI]:grupo_controladoria,TamSX3("D1_ZZGRUPO")[1])	 , Nil   } )
			AADD(aLinha,{"D1_COD"		, Padr(oItens[nI]:produto,TamSX3("D1_COD")[1])	 , Nil   } )
			//AADD(aLinha,{"D1_ZZGRUPO"	, Padr(oItens[nI]:grupo_controladoria,TamSX3("D1_ZZGRUPO")[1])	 , Nil   } )
			AADD(aLinha,{"D1_ITEM"		, Padr(oItens[nI]:item,TamSX3("D1_ITEM")[1])			 , Nil   } )
			AADD(aLinha,{"D1_QUANT"		, oItens[nI]:quantidade	 , Nil   } )
			AADD(aLinha,{"D1_VUNIT"		, oItens[nI]:valor_unitario		 , Nil   } )
			AADD(aLinha,{"D1_TOTAL"		, oItens[nI]:valor_total		 , Nil   } )
			AADD(aLinha,{"D1_PEDIDO"	, Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])		 , ".T." } )
			If !Empty(oItens[nI]:centro_custo)
				AADD(aLinha,{"D1_CC"			, Padr(oItens[nI]:centro_custo,TamSX3("D1_CC")[1])		 , Nil   } )
			EndIf
			If !Empty(oItens[nI]:item_contabil)
				AADD(aLinha,{"D1_ITEMCTA"	, Padr(oItens[nI]:item_contabil,TamSX3("D1_ITEMCTA")[1])	 , Nil   } )
			EndIf
			If !Empty(oItens[nI]:classe_valor)
				AADD(aLinha,{"D1_CLVL"		, Padr(oItens[nI]:classe_valor,TamSX3("D1_CLVL")[1])		 , Nil   } )
			EndIf
			AADD(aLinha,{"D1_ZZOBS"			, Padr(oItens[nI]:observacoes,TamSX3("D1_ZZOBS")[1])		 , Nil   } )
			If SCH->(dbSeek(xFilial("SCH")+Padr(oItens[nI]:pedido,TamSX3("D1_PEDIDO")[1])+cF1_FORNECE+cF1_LOJA+Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])))
				AADD(aLinha,{"D1_CONTA"			, CriaVar("D1_CONTA",.F.)		 , Nil   } )
			EndIf
			AADD(aLinha,{"D1_ITEMPC"		, Padr(oItens[nI]:item_pedido,TamSX3("D1_ITEMPC")[1])		 , ".T." } )
			AADD(aLinha,{"D1_VALDESC"		, nDesc_Rateio		 , NIL } )
			AADD(aLinha,{"D1_VALFRE"		, IIF(nI == 1,nF1_FRETE,0)		 , NIL } )
			AADD(aLinha,{"D1_SEGURO"		, IIF(nI == 1,nF1_SEGURO,0)		 , NIL } )
			AADD(aLinha,{"D1_DESPESA"		, IIF(nI == 1,nF1_DESPESA,0)		 , NIL } )

			AADD(aLinha,{"D1_ZZITAUX"		, AllTrim(str(nI))			 								 , Nil   } )

			AADD(aItens,aLinha)

		Next nI

		MSExecAuto( { |x,y,z | MATA140(x,y,z) } , aCabec , aItens , 3 )

		If lMsErroAuto
			cErro := MostraErro("\LOGS",cF1_ZZIDTHO+".LOG")

			Ferase("\LOGS\"+cF1_ZZIDTHO+".LOG")

			AADD(aArr, {'erro_nota'     , EncodeUTF8(AllTrim(cErro),'cp1252') 	})
			AADD(aArrDados, aArr)

			cStatRet := 401
			cDescRet := 'Erro ao tentar incluir a pré-nota de entrada.'

			RollBackSX8()
			DisarmTransaction()
		Else
			RecLock("SF1",.F.)
			SF1->F1_ZZIDTHO := cF1_ZZIDTHO
			SF1->F1_ZZUSTHO := cF1_ZZUSTHO
			SF1->F1_ZZCHAMA := cF1_ZZCHAMA
			SF1->F1_CHVNFE  := cF1_CHVNFE
			SF1->F1_ZZTPCHA := "CP.019"
			MsUnlock()

			//Grava parcelas em tabela personalizada
			U_GRVPAR_AMINTNFE(SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA,SF1->F1_TIPO,oParcelas)

			//Corrigindo falha da rotina autom�tica que grava D1_SERIE <> F1_SERIE (com ZEROS a esquerda)
			SD1->(dbSetOrder(1))
			If !SD1->(dbSeek(xFilial("SD1")+SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)))
				cQuery := "UPDATE SD1 SET D1_SERIE = '"+SF1->F1_SERIE+"'"
				cQuery += " FROM "+RetSqlName("SD1")+" SD1"
				cQuery += " WHERE"
				cQuery += " D1_FILIAL = '"+SF1->F1_FILIAL+"' AND"
				cQuery += " D1_DOC = '"+SF1->F1_DOC+"' AND"
				cQuery += " D1_SERIE <> '"+SF1->F1_SERIE+"' AND"
				cQuery += " D1_FORNECE = '"+SF1->F1_FORNECE+"' AND"
				cQuery += " D1_LOJA = '"+SF1->F1_LOJA+"' AND"
				cQuery += " D1_EMISSAO = '"+Dtos(SF1->F1_EMISSAO)+"' AND"
				cQuery += " SD1.D_E_L_E_T_ = ''"
				If TcSqlExec(cQuery) < 0
					AADD(aArr, {'erro_nota'     , EncodeUTF8(AllTrim(TCSQLError()),'cp1252') 	})
					AADD(aArrDados, aArr)

					cStatRet := 401
					cDescRet := 'Erro ao tentar ajustar série da pré-nota de entrada.'

					RollBackSX8()
					DisarmTransaction()
				EndIf
			EndIf

			If cStatRet == 200
				AADD(aArr, {'nro_nota'  	, SF1->F1_DOC 	})
				AADD(aArr, {'serie_nota'	, SF1->F1_SERIE 	})
				AADD(aArrDados, aArr)
			EndIf
		EndIf

	End Transaction
Return


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GRVPAR_AMINTNFE

Fun��o que atualiza parcelas em tabela personalizada.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------
User Function GRVPAR_AMINTNFE(cF1_DOC,cF1_SERIE,cF1_FORNECE,cF1_LOJA,cF1_TIPO,oParcelas)

	Local nI := 0

	//Aciona fun��o que exclui todas as parcelas dessa NF, caso exista alguma - desbalanceamento entre SF1 x SZL
	U_SZL_A140EXC(cF1_DOC,cF1_SERIE,cF1_FORNECE,cF1_LOJA,cF1_TIPO)

	For nI := 1 To Len(oParcelas)
		If RecLock("SZL",.T.)
			SZL->ZL_FILIAL  := xFilial("SZL")
			SZL->ZL_DOC     := cF1_DOC
			SZL->ZL_SERIE   := cF1_SERIE
			SZL->ZL_FORNECE := cF1_FORNECE
			SZL->ZL_LOJA    := cF1_LOJA
			SZL->ZL_TIPO    := cF1_TIPO
			SZL->ZL_SEQ     := StrZero(nI,TamSX3("ZL_SEQ")[1])
			SZL->ZL_VENCTO  := Ctod(oParcelas[nI]:vencimento)
			SZL->ZL_VALPARC := oParcelas[nI]:valor
			MsUnlock()
		EndIf
	Next nI

Return



Static Function VALIDA_DUPL_NOTA(cF1_DOC,cF1_SERIE,cF1_FORNECE,cF1_LOJA,cDescRet)

	Local nX 			:= 0
	Local cCompE 		:= ''
	Local cCompU 		:= ''
	Local cCompF 		:= ''
	Local cFilPesq 		:= ''
	Local aSM0 			:= {}
	Local aFilPesq 		:= {}
	Local aArea 		:= {}
	Local lExist 		:= .F.
	Local cQuery        := ""
	Local cAlias        := GetNextAlias()

	// Salvar a �rea atual.
	aArea := GetArea()
	// Retorna todas informa��es referente a empresa unidade de neg�cio e filial.
	aSM0 := FWArrFilAtu()
	// Retorna o modo de compartilhamento em n�vel empresa.
	cCompE := FWModeAccess('SE2',1)
	// Retorna o modo de compartilhamento em n�vel unidade de neg�cio.
	cCompU := FWModeAccess('SE2',2)
	// Retorna o modo de compartilhamento em n�vel grupo de empresa.
	cCompF := FWModeAccess('SE2',3)
	// Verificar qual o tipo de retorno de compartilhamento.
	If cCompE == 'C' .And. cCompU == 'C' .And. cCompF == 'C'
		cFilPesq := xFilial( 'SF1' )
	ElseIf cCompU == 'E'
		aFilPesq := FWAllFilial( aSM0[ SM0_EMPRESA ], aSM0[ SM0_UNIDNEG ] )
	ElseIf cCompE == 'E'
		aFilPesq := FWAllUnitBusiness( aSM0[ SM0_EMPRESA ] )
	Endif
	// Montar o c�digo de todas as filiais localizado.
	For nX := 1 To Len( aFilPesq )
		If nX > 1
			cFilPesq+="','"
		EndIf
		If cCompF == 'E'
			cFilPesq += aSM0[ SM0_EMPRESA ] + aSM0[ SM0_UNIDNEG ] + aFilPesq[ nX ]
		ElseIf cCompU == 'E'
			cFilPesq += aSM0[ SM0_EMPRESA ] + aSM0[ SM0_UNIDNEG ] + Space( Len( aFilPesq[ nX ] ) )
		ElseIf cCompE == 'E'
			cFilPesq += aSM0[ SM0_EMPRESA ] + Space( Len( aSM0[ SM0_UNIDNEG ] ) ) + Space( Len( aSM0[ SM0_FILIAL ] ) )
		EndIf
	Next nX

	// Elaborar a query e executar.
	cQuery := "SELECT COUNT(*) NCOUNT, F1_FILIAL"+Chr(13)+Chr(10)
	cQuery += " FROM "+RetSqlName("SF1")+" SF1"+Chr(13)+Chr(10)
	cQuery += " WHERE"+Chr(13)+Chr(10)
	cQuery += " F1_DOC = '"+cF1_DOC+"' AND"+Chr(13)+Chr(10)
	cQuery += " F1_FORNECE = '"+cF1_FORNECE+"' AND"+Chr(13)+Chr(10)
	cQuery += " F1_LOJA = '"+cF1_LOJA+"' AND"+Chr(13)+Chr(10)
	cQuery += " F1_TIPO = 'N' AND"+Chr(13)+Chr(10)
	cQuery += " SF1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
	cQuery += " GROUP BY F1_FILIAL"
	dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)

	// Avaliar o conte�do/retorno da query.
	If !(cAlias)->(Eof()) .AND. (cAlias)->NCOUNT > 0
		cM0_NOME   := RTrim( Posicione( 'SM0', 1, cEmpAnt + (cAlias)->F1_FILIAL, 'M0_NOME' ) )
		cM0_FILIAL := RTrim( Posicione( 'SM0', 1, cEmpAnt + (cAlias)->F1_FILIAL, 'M0_FILIAL' ) )
		lExist := .T.
		cDescRet := 'Os dados do tipo da nota, numero, fornecedor e loja deste documento de entrada foi localizado na filial '+cM0_NOME+' '+cM0_FILIAL + '. Senha especial de liberação é necessária.'
		lRetPass := .T.
	EndIf
	// Fechar a query.
	(cAlias)->( dbCloseArea() )

	// Restaurar a �rea atual.
	RestArea( aArea )

Return(!lExist)


Static Function VALIDA_SENHA(cF1_DOC,cF1_FORNECE,cF1_LOJA,cDescRet,cIDProt)

	Local lRet := .T.
	Local cUsuario := UsrRetName(cIDProt)
	Local cChave := xFilial("SF1")+cF1_DOC+cF1_FORNECE+cF1_LOJA
	Local cRotina := "MATA103"

	ZZ0->(dbSetOrder(2))
	If ZZ0->(dbSeek(xFilial("ZZ0") + cSenha_Duplicidade))
		If AllTrim(ZZ0->ZZ0_USUARI) == cUsuario .and. AllTrim(ZZ0->ZZ0_ROTINA) == cRotina .and. AllTrim(ZZ0->ZZ0_CHAVE) == cChave
			If Empty(ZZ0->ZZ0_DTUTIL) .or. ZZ0->ZZ0_DTUTIL == Date()
				lRet := .T.
				RecLock("ZZ0",.F.)
				ZZ0_DTUTIL := Date()
				MsUnLock()
			Else
				cDescRet := "Senha especial de liberação já utilizada."
				lRet := .F.
			EndIf

		Else
			lRet := .F.
			cDescRet := "Senha especial de liberação é inválida para esse lançamento."
			conout("Usuario: "+ cUsuario)
			conout("Rotina: "+ cRotina)
			conout("Chave: "+ cChave)
			conout("Senha: "+ cSenha_Duplicidade)

		EndIf
	Else
		lRet := .F.
		cDescRet := "Senha especial de liberação não é valida."
	EndIf

Return(lRet)
