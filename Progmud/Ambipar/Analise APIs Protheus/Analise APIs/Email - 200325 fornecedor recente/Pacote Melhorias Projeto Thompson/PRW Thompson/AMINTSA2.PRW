#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDef.ch'

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINTSA2

Classe para integrar informações de Cadastro de Fornecedores.

@author    Joaquim Novaes Jr
@version   12
@since     02/06/2022
/*/
//------------------------------------------------------------------------------------------

User Function AMINTSA2()
Return

	WSRESTFUL thomp_fornecedor DESCRIPTION "WebService Rest Cadastro de Fornecedor"

		WSDATA cnpj_fil       AS STRING
		WSDATA cnpj_for       AS STRING OPTIONAL
		WSDATA cod_for        AS STRING OPTIONAL
		WSDATA loja_for       AS STRING OPTIONAL
		WSDATA razao_for      AS STRING OPTIONAL
		WSDATA nomefan_for    AS STRING OPTIONAL

		WSMETHOD POST INCLU DESCRIPTION "Cadastro de Fornecedor" WSSYNTAX "/thomp_fornecedor/" PATH "/thomp_fornecedor/"
		WSMETHOD GET DESCRIPTION "Cadastro de Fornecedor" WSSYNTAX "/thomp_fornecedor/" PATH "/thomp_fornecedor/"

	END WSRESTFUL

WSMETHOD GET WSSERVICE thomp_fornecedor
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	//Local cToken    := ''
	Local cDescRet  := ''
	Local cStatRet  := 400
	//Local cUser     := ''
	Local aArrDados := {}
	Local cApiKey 	:= ''

	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_fornecedor',.F.)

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

			Default ::cnpj_fil     := ""
			Default ::cnpj_for := ""
			Default ::cod_for := ""
			Default ::loja_for := ""
			Default ::razao_for := ""
			Default ::nomefan_for := ""

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			//Se não existir o diretório de logs dentro da Protheus Data, será criado
			IF !ExistDir(LOG_DIRECTORY)
				MakeDir(LOG_DIRECTORY)
			EndIF

			oObjRet:SetEmpresa(::cnpj_fil)
			If Len(oObjRet:aEmpresa) == 0
				cStatRet    := 401
				cDescRet    := "CNPJ emitente "+::cnpj_fil+" não possui uma filial correspondente no protheus..."

				oUDLOGFONTE:Write(cDescRet)
				Break
			Endif

			::SetContentType('application/problem+json')        // define o formato do retorno
			//cToken      := ::GetHeader('authorization')

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/thomp_fornecedor/')
			oObjRet:SetEntidade('thomp_fornecedor')

			/*
			RpcClearEnv()
			RpcSetType(3)
			RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])
			*/

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			aArrDados := fGet(::cnpj_for, ::cod_for, ::loja_for, ::razao_for, ::nomefan_for, @cStatRet, @cDescRet)

		End Sequence

		ErrorBlock(bErrorBloc)

		If lErroBloc
			If cStatRet == 200
				cStatRet := 401
				cDescRet := "Erro fatal na execução da consulta: "+cErrorBloc
			EndIf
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
		oObjRet:SetInstance('/fsw/thomp_fornecedor/')
		oObjRet:SetEntidade('thomp_fornecedor')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet



Static Function fGet(cCnpj_For, cCod_For, cLoja_For, cRazo_For, cNomeFan_For, cStatRet, cDescRet)

	Local cQuery        := ''
	Local aArr    := {}
	Local oStatement    := FWPreparedStatement():New()
	Local aArrDados     := {}
	Local cAlias        := GetNextAlias()
	Local cCampo_Ordem  := "A2_NOME"
	Local nLimite := 10000

	cQuery  := "SELECT A2_COD,A2_LOJA,A2_NOME,A2_NREDUZ,A2_CGC,A2_EMAIL,A2_DDD,A2_TEL,A2_END "
	cQuery  += " FROM " + RetSQLName("SA2") + " SA2"
	cQuery  += " WHERE "
	cQuery  += " A2_FILIAL = '"+xFilial("SA2")+"' AND"
	If !Empty(cCnpj_For)
		cQuery  += " A2_CGC LIKE '%"+cCnpj_For+"%' AND"
		cCampo_Ordem  := "A2_CGC"
	EndIf
	If !Empty(cCod_For)
		cQuery  += " A2_COD LIKE '%"+cCod_For+"%' AND"
		cCampo_Ordem  := "A2_COD"
	EndIf
	If !Empty(cLoja_For)
		cQuery  += " A2_LOJA LIKE '%"+cLoja_For+"%' AND"
	EndIf
	If !Empty(cNomeFan_For)
		cQuery  += " A2_NREDUZ LIKE '%"+cNomeFan_For+"%' AND"
		cCampo_Ordem  := "A2_NREDUZ"
	EndIf
	If !Empty(cRazo_For)
		cQuery  += " A2_NOME LIKE '%"+cRazo_For+"%' AND"
		cCampo_Ordem  := "A2_NOME"
	EndIf
	cQuery  += " A2_MSBLQL <> '1' AND"
	cQuery  += " SA2.D_E_L_E_T_ = '' ORDER BY "+cCampo_Ordem

	oStatement:SetQuery(cQuery)

	PLSQuery(oStatement:GetFixQuery(), cAlias)

	If !(cAlias)->(Eof())
		cStatRet  := 200
		cDescRet  := 'Consulta realizada com sucesso.'
		While ! (cAlias)->(EoF()) .AND. Len(aArrDados) < nLimite
			aArr := {}
			AAdd(aArr, {'codigo'        , AllTrim((cAlias)->A2_COD)  	})
			AAdd(aArr, {'loja'          , AllTrim((cAlias)->A2_LOJA)  	})
			AAdd(aArr, {'razao_social'  , EncodeUTF8(AllTrim((cAlias)->A2_NOME),'cp1252') })
			AAdd(aArr, {'nome_fantazia' , EncodeUTF8(AllTrim((cAlias)->A2_NREDUZ),'cp1252') })
			AAdd(aArr, {'cgc'           , AllTrim((cAlias)->A2_CGC) })
			AAdd(aArr, {'email'         , AllTrim((cAlias)->A2_EMAIL) })
			AAdd(aArr, {'telefone'      , AllTrim((cAlias)->A2_DDD) + AllTrim((cAlias)->A2_TEL) })
			AAdd(aArr, {'endereco'      , AllTrim((cAlias)->A2_END) })

			AAdd(aArrDados, aArr)

			(cAlias)->(DbSkip())
		End

		If Len(aArrDados) == nLimite
			cDescRet += " Limite de "+AllTrim(Str(nLimite))+" registros selecionados."
		EndIf
	Else
		cStatRet  := 400
		cDescRet  := 'Nenhum registro encontrado.'
	EndIf
	(cAlias)->(DbCloseArea())

Return(aArrDados)



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} POST

Método POST - Insere Cadastro de Fornecedor

@author    Joaquim Novaes Jr
@version   12
@since     10/05/2024
/*/
//------------------------------------------------------------------------------------------

WSMETHOD POST INCLU QUERYPARAM cnpj_fil WSSERVICE thomp_fornecedor

	Local lPost		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cDescRet  := ''
	Local cStatRet  := 400
	Local aArrDados := {}
	Local cApiKey 	:= ''
	Local oParseJson

	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_fornecedor',.F.)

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

			Default ::cnpj_fil     := ""

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			//Se não existir o diretório de logs dentro da Protheus Data, será criado
			IF !ExistDir(LOG_DIRECTORY)
				MakeDir(LOG_DIRECTORY)
			EndIF

			oObjRet:SetEmpresa(::cnpj_fil)
			If Len(oObjRet:aEmpresa) == 0
				cStatRet    := 401
				cDescRet    := "CNPJ emitente "+::cnpj_fil+" não possui uma filial correspondente no protheus..."

				oUDLOGFONTE:Write(cDescRet)
				Break
			Endif

			::SetContentType('application/problem+json')        // define o formato do retorno
			cContent    := ::GetContent()

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/thomp_fornecedor/')
			oObjRet:SetEntidade('thomp_fornecedor')

			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			If FWJsonDeserialize(cContent,@oParseJson)
				If !fPost(oParseJson, @cStatRet, @cDescRet, @aArrDados)
					oUDLOGFONTE:Write(cDescRet)
					Break
				EndIf
			else
				cStatRet    := 500
				cDescRet    := 'Parser Json Error.'
				oUDLOGFONTE:Write(cDescRet)
				Break
			EndIF

		End Sequence

		ErrorBlock(bErrorBloc)

		If lErroBloc
			If cStatRet == 200
				cStatRet := 401
				cDescRet := "Erro fatal na execução da consulta: "+cErrorBloc
			EndIf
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
		oObjRet:SetInstance('/fsw/thomp_fornecedor/')
		oObjRet:SetEntidade('thomp_fornecedor')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lPost


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} fPost

Função executada pelo método POST.
Efetiva a ordem de compra, vinculando os aprovadores da alçada.

@author    Joaquim Novaes Jr
@version   12
@since     01/04/2023
/*/
//------------------------------------------------------------------------------------------

Static Function fPost(oParseJson, cStatRet, cDescRet, aArrDados)

	Local cCNPJ  := oParseJson:cnpj
	Local lRet := .T.
	Local cCont := ""
	Local nOpcao := MODEL_OPERATION_INSERT
	Local oModel := Nil
	Local aErro := {}
	Local aArr := {}

	Private lMsErroAuto := .F.

	cStatRet := 200

	SA2->(dbsetorder(3))
	If SA2->(dbSeek(xFilial('SA2')+cCNPJ))
		//cStatRet := 400
		//cDescRet := "Ordem de compra ja efetivada anteriormente."

		//lRet := .F.
		nOpcao := MODEL_OPERATION_UPDATE
	EndIf

	if oParseJson:incricao_estadual  <> "ISENTO" // TOTVS - Sérgio
		cCont := "1"
	endif

	if "ISENTO" $ oParseJson:incricao_estadual // TOTVS - Sérgio
		cCont := "2"
	endif

	If lRet
		oModel := FwLoadModel ("MATA020")
		oModel:SetOperation(nOpcao)
		oModel:Activate()

		If nOpcao == MODEL_OPERATION_INSERT
			oModel:SetValue("SA2MASTER","A2_COD" ,oParseJson:codigo)
			oModel:SetValue("SA2MASTER","A2_LOJA" ,oParseJson:loja)
		EndIf
		oModel:SetValue("SA2MASTER","A2_TIPO"    ,oParseJson:tipo_fornecedor)
		oModel:SetValue("SA2MASTER","A2_CGC"     ,oParseJson:cnpj)
		oModel:SetValue("SA2MASTER","A2_NOME"    ,DecodeUTF8(AllTrim(oParseJson:razao_social), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_NREDUZ"  ,DecodeUTF8(AllTrim(oParseJson:nome_reduzido), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_END"     ,FORMATA_END(oParseJson))
		oModel:SetValue("SA2MASTER","A2_BAIRRO"  ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:bairro), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_EST"     ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:uf), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_COD_MUN" ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:codigo_municipio), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_MUN"     ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:nome_municipio), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_CEP"     ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:cep), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_PAIS"    ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:codigo_pais), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_DDI"     ,DecodeUTF8(AllTrim(oParseJson:telefone_contato:ddi), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_DDD"     ,DecodeUTF8(AllTrim(oParseJson:telefone_contato:ddd), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_TEL"     ,DecodeUTF8(AllTrim(oParseJson:telefone_contato:numero), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_INSCR"   ,DecodeUTF8(AllTrim(oParseJson:incricao_estadual), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_INSCRM"  ,DecodeUTF8(AllTrim(oParseJson:inscricao_municipal), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_CONTA"   ,DecodeUTF8(AllTrim(oParseJson:conta_contabil), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_EMAIL"   ,DecodeUTF8(AllTrim(oParseJson:email_contato), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_RECISS"  ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:recolhe_iss), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_RECPIS"  ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:recolhe_pis), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_RECCSLL" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:recolhe_csll), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_RECCOFI" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:recolhe_cofins), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_CALCIRF" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:calcula_ir), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_MINIRF"  ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:valor_minimo_irrf), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_RECINSS" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:recolhe_inss), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_TIPORUR" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:tipo_contrato_social), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_SIMPNAC" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:simples_nacional), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_CALCIRF" ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:calcula_irrf), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_IRPROG"  ,DecodeUTF8(AllTrim(oParseJson:informacoes_fiscais:irrf_progressiva), "cp1252"))

		oModel:SetValue("SA2MASTER","A2_ZFORPGT"  ,DecodeUTF8(AllTrim(oParseJson:forma_pgto), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_BANCO"   ,DecodeUTF8(AllTrim(oParseJson:banco), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_AGENCIA" ,DecodeUTF8(AllTrim(oParseJson:cod_agencia), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_NUMCON"  ,DecodeUTF8(AllTrim(oParseJson:cta_corrente), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_DGAGE"   ,DecodeUTF8(AllTrim(oParseJson:dig_agencia), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_DGCTA"   ,DecodeUTF8(AllTrim(oParseJson:dig_cta), "cp1252"))
		oModel:SetValue("SA2MASTER","A2_TIPCTA"  ,DecodeUTF8(AllTrim(oParseJson:tipo_conta), "cp1252"))

		oModel:SetValue("SA2MASTER","A2_XCHAMAD" ,DecodeUTF8(AllTrim(oParseJson:numero_chamado), "cp1252"))

		oModel:SetValue("SA2MASTER","A2_CONTRIB" ,DecodeUTF8(AllTrim(cCont), "cp1252")) // TOTVS - Sérgio

		If oModel:VldData()
			oModel:CommitData()
			cDescRet := "Fornecedor "+IIF(nOpcao == MODEL_OPERATION_INSERT,"inserido","atualizado")+" com sucesso."

			aArr := {}
			AAdd(aArr, {'Message' , EncodeUTF8(cDescRet,'cp1252') 		})

			AAdd(aArrDados, aArr)
		Else
			aErro := oModel:GetErrorMessage()

			cStatRet    := 401
			cDescRet    := "Erro na atualização do Cadastro de Fornecedor."

			AAdd(aArr, {'erro_ocorrido' , EncodeUTF8(aErro[6],'cp1252') 		})
			AAdd(aArr, {'solucao'       , EncodeUTF8(aErro[7],'cp1252')  		})

			AAdd(aArrDados, aArr)
			lRet := .F.
		EndIf

		oModel:DeActivate()
		oModel:Destroy()
		oModel := NIL
	EndIf

Return(lRet)


Static Function FORMATA_END(oParseJson)

	Local cEndereco := DecodeUTF8(AllTrim(oParseJson:endereco_completo:rua), "cp1252")

	If !Empty(oParseJson:endereco_completo:numero)
		cEndereco += ", "+DecodeUTF8(AllTrim(oParseJson:endereco_completo:numero), "cp1252")
	EndIf

	If !Empty(oParseJson:endereco_completo:complemento)
		cEndereco += " - "+DecodeUTF8(AllTrim(oParseJson:endereco_completo:complemento), "cp1252")
	EndIf

Return(cEndereco)
