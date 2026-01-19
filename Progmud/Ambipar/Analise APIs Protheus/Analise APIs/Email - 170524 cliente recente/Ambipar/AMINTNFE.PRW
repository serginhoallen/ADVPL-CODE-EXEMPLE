#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINTNFE

Classe para integrar informações e criar pedido de compras no protheus.

@author    Joaquim Novaes Jr
@version   12
@since     02/06/2022
/*/
//------------------------------------------------------------------------------------------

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
	Local oParseJson

	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_prenota',.F.)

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
			oObjRet:SetInstance('/fsw/thomp_prenota/')
			oObjRet:SetEntidade('thomp_prenota')

			/*
			If oObjRet:aEmpresa[1] != cEmpAnt  	
				RpcClearEnv()
				RpcSetType(3)
				RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])
			ENDIF
			If oObjRet:aEmpresa[2] != cFilAnt 
				cFilAnt := oObjRet:aEmpresa[2]
			EndIf

			cUser_Comprador := SuperGetMv("AM_USCACQU",.F.,"")
			cPass_Comprador := SuperGetMv("AM_PSCACQU",.F.,"")
			If !Empty(cUser_Comprador) .AND. !Empty(cPass_Comprador)
				RpcClearEnv()
				RpcSetType(3)
				If RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2],cUser_Comprador,cPass_Comprador)
					If FWJsonDeserialize(cContent,@oParseJson)
						fPost(oParseJson, @cStatRet, @cDescRet, @aArrDados)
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
			*/

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			If FWJsonDeserialize(cContent,@oParseJson)
				fPost(oParseJson, @cStatRet, @cDescRet, @aArrDados)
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

		oObjRet:SetStatus(cStatRet)
		oObjRet:SetDescricao(cDescRet)
		oObjRet:SetArrData(aArrDados)

		::SetResponse(oObjRet:SetResponse())

		FreeObj(oObjRet)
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



Static Function fPost(oParseJson, cStatRet, cDescRet, aArrDados)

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
	Local cF1_TPFRETE := Padr(oParseJson:prenota:tipo_frete,TamSX3("C7_TPFRETE")[1])
	Local nF1_FRETE := oParseJson:prenota:valor_frete
	Local nF1_DESPESA := oParseJson:prenota:valor_despesas
	Local nF1_SEGURO := oParseJson:prenota:valor_seguro
	Local nF1_VLDESC := oParseJson:prenota:valor_desconto
	Local dF1_EMISSAO := Stod(oParseJson:prenota:data_emissao)
	Local cF1_DOC  := AllTrim(oParseJson:prenota:numero_nota) //StrZero(Val(oParseJson:prenota:numero_nota),TamSX3("F1_DOC")[1])
	Local cF1_SERIE := AllTrim(oParseJson:prenota:serie_nota)
	Local cF1_CHVNFE := AllTrim(oParseJson:prenota:chave_nfe)
	Local cF1_ZZCHAMA := AllTrim(oParseJson:prenota:id_chamado)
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
	Local aArr := {}
	Local cTpNrNfs  := SuperGetMV("MV_TPNRNFS")

	Private lMsErroAuto := .F.

	//Aplicado tratativa para garantir que o campo F1_SERIE sempre tenha 3 posições com ZEROS à esquerda
	If Len(cF1_SERIE) < TamSX3("F1_SERIE")[1]
		cF1_SERIE := Replicate("0",(TamSX3("F1_SERIE")[1])-Len(cF1_SERIE))+cF1_SERIE
	EndIf

	SA2->(dbSetOrder(1))
	SB1->(dbSetOrder(1))
	SC7->(dbSetOrder(1))
	SF1->(dbSetOrder(1))
	SX5->(dbSetOrder(1))
	SCH->(dbSetOrder(1))

	cStatRet := 200
	cDescRet := 'Integração realizado com sucesso.'

	//Valida número da NF com 9 dígitos
	//Data: 09/05/2024
	//Por: Joaquim Novaes
	If Len(cF1_DOC) <> TamSX3("F1_DOC")[1]
		cStatRet := 100
		cDescRet := 'Número da NF deve ser enviado com '+AllTrim(Str(TamSX3("F1_DOC")[1]))+' posições.'
		Return
	EndIf

	//Valida Informações Obrigatórias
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
	ElseIf SF1->(dbSeek(xFilial("SF1")+cF1_DOC+cF1_SERIE+cF1_FORNECE+cF1_LOJA))
		cStatRet := 100
		cDescRet := 'Já existe nota cadastrada para numero_nota \"'+cF1_DOC+'\", serie_nota \"'+cF1_SERIE+'\", codigo_for \"'+cF1_FORNECE+'\" e loja_for \"'+cF1_LOJA+'\".'
		Return
	EndIf
	If Empty(cF1_COND)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação dos campo \"cond_pag\" para realizar a inclusão do pedido de compras.'
		Return
	EndIf
	If Empty(cF1_TPFRETE)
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
		If lErro
			Return
		EndIf
	EndIf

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
		AADD(aCabec, 		{"F1_DESPESA" , nF1_DESPESA		, Nil})
		AADD(aCabec,		{"F1_DESCONT" , nF1_VLDESC		, Nil})
		AADD(aCabec,		{"F1_SEGURO"  , nF1_SEGURO		, Nil})
		AADD(aCabec,		{"F1_MOEDA"   , nF1_MOEDA		, Nil})
		AADD(aCabec,		{"F1_TXMOEDA" , nF1_TXMOEDA		, Nil})
		AADD(aCabec,    	{"F1_TPFRETE" , cF1_TPFRETE		, Nil})
		AADD(aCabec, 		{"F1_FRETE"	  , nF1_FRETE		, Nil})

		For nI := 1 To Len(oItens)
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
			SF1->F1_CHVNFE := cF1_CHVNFE
			MsUnlock()

			//Corrigindo falha da rotina automática que grava D1_SERIE <> F1_SERIE (com ZEROS a esquerda)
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
