#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDef.ch'

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMINTSA1

Classe para integrar informações de Cadastro de Clientes.

@author    Joaquim Novaes Jr
@version   12
@since     10/05/2024
/*/
//------------------------------------------------------------------------------------------

User Function AMINTSA1()
Return

	WSRESTFUL thomp_cliente DESCRIPTION "WebService Rest Cadastro de Clientes"

		WSDATA cnpj_fil       AS STRING
		WSDATA cnpj_cli       AS STRING OPTIONAL 
		WSDATA cod_cli        AS STRING OPTIONAL
		WSDATA loja_cli       AS STRING OPTIONAL
		WSDATA razao_cli      AS STRING OPTIONAL
		WSDATA nomefan_cli    AS STRING OPTIONAL

		WSMETHOD POST INCLU DESCRIPTION "Cadastro de Clientes" WSSYNTAX "/thomp_cliente/" PATH "/thomp_cliente/"
		WSMETHOD GET DESCRIPTION "Cadastro de Clientes" WSSYNTAX "/thomp_cliente/" PATH "/thomp_cliente/"

	END WSRESTFUL

WSMETHOD GET WSSERVICE thomp_cliente
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	//Local cToken    := ''
	Local cDescRet  := ''
	Local cStatRet  := 400
	//Local cUser     := ''
	Local aArrDados := {}
	Local cApiKey 	:= ''

	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_cliente',.F.)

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
			Default ::cnpj_cli := ""
			Default ::cod_cli := ""
			Default ::loja_cli := ""
			Default ::razao_cli := ""
			Default ::nomefan_cli := ""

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
			oObjRet:SetInstance('/fsw/thomp_cliente/')
			oObjRet:SetEntidade('thomp_cliente')

			/*
			RpcClearEnv()
			RpcSetType(3)
			RpcSetEnv(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])
			*/

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			aArrDados := fGet(::cnpj_cli, ::cod_cli, ::loja_cli, ::razao_cli, ::nomefan_cli, @cStatRet, @cDescRet)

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
		oObjRet:SetInstance('/fsw/thomp_cliente/')
		oObjRet:SetEntidade('thomp_cliente')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet



Static Function fGet(cCnpj_cli, cCod_cli, cLoja_cli, cRazo_cli, cNomeFan_cli, cStatRet, cDescRet)

	Local cQuery        := ''
	Local aArr    := {}
	Local oStatement    := FWPreparedStatement():New()
	Local aArrDados     := {}
	Local cAlias        := GetNextAlias()
	Local cCampo_Ordem  := "A1_NOME"
	Local nLimite := 10000

	cQuery  := "SELECT A1_COD,A1_LOJA,A1_NOME,A1_NREDUZ,A1_CGC,A1_EMAIL,A1_DDD,A1_TEL,A1_END "
	cQuery  += " FROM " + RetSQLName("SA1") + " SA1"
	cQuery  += " WHERE "
	cQuery  += " A1_FILIAL = '"+xFilial("SA1")+"' AND"
	If !Empty(cCnpj_cli)
		cQuery  += " A1_CGC LIKE '%"+cCnpj_cli+"%' AND"
		cCampo_Ordem  := "A1_CGC"
	EndIf
	If !Empty(cCod_cli)
		cQuery  += " A1_COD LIKE '%"+cCod_cli+"%' AND"
		cCampo_Ordem  := "A1_COD"
	EndIf
	If !Empty(cLoja_cli)
		cQuery  += " A1_LOJA LIKE '%"+cLoja_cli+"%' AND"
	EndIf
	If !Empty(cNomeFan_cli)
		cQuery  += " A1_NREDUZ LIKE '%"+cNomeFan_cli+"%' AND"
		cCampo_Ordem  := "A1_NREDUZ"
	EndIf
	If !Empty(cRazo_cli)
		cQuery  += " A1_NOME LIKE '%"+cRazo_cli+"%' AND"
		cCampo_Ordem  := "A1_NOME"
	EndIf
	cQuery  += " A1_MSBLQL <> '1' AND"
	cQuery  += " SA1.D_E_L_E_T_ = '' ORDER BY "+cCampo_Ordem

	oStatement:SetQuery(cQuery)

	PLSQuery(oStatement:GetFixQuery(), cAlias)

	If !(cAlias)->(Eof())
		cStatRet  := 200
		cDescRet  := 'Consulta realizada com sucesso.'
		While ! (cAlias)->(EoF()) .AND. Len(aArrDados) < nLimite
			aArr := {}
			AAdd(aArr, {'codigo'        , AllTrim((cAlias)->A1_COD)  	})
			AAdd(aArr, {'loja'          , AllTrim((cAlias)->A1_LOJA)  	})
			AAdd(aArr, {'razao_social'  , EncodeUTF8(AllTrim((cAlias)->A1_NOME),'cp1252') })
			AAdd(aArr, {'nome_fantazia' , EncodeUTF8(AllTrim((cAlias)->A1_NREDUZ),'cp1252') })
			AAdd(aArr, {'cgc'           , AllTrim((cAlias)->A1_CGC) })
			AAdd(aArr, {'email'         , AllTrim((cAlias)->A1_EMAIL) })
			AAdd(aArr, {'telefone'      , AllTrim((cAlias)->A1_DDD) + AllTrim((cAlias)->A1_TEL) })
			AAdd(aArr, {'endereco'      , AllTrim((cAlias)->A1_END) })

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

Método POST - Insere Cadastro de Cliente

@author    Joaquim Novaes Jr
@version   12
@since     10/05/2024
/*/
//------------------------------------------------------------------------------------------

WSMETHOD POST INCLU QUERYPARAM cnpj_fil WSSERVICE thomp_cliente

	Local lPost		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cDescRet  := ''
	Local cStatRet  := 400
	Local aArrDados := {}
	Local cApiKey 	:= ''
	Local oParseJson

	Private oUDLOGFONTE		:= UDLOGFONTE():New('thomp_cliente',.F.)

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
			oObjRet:SetInstance('/fsw/thomp_cliente/')
			oObjRet:SetEntidade('thomp_cliente')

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
		oObjRet:SetInstance('/fsw/thomp_cliente/')
		oObjRet:SetEntidade('thomp_cliente')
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
	Local nOpcao := MODEL_OPERATION_INSERT
	Local aErro := {}
	Local aArr := {}
	Local aSA1Auto := {}
	Local cErro := ""
	Local nI := 0

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.

	cStatRet := 200

	SA1->(dbsetorder(3))
	If SA1->(dbSeek(xFilial('SA1')+cCNPJ))
		//cStatRet := 400
		//cDescRet := "Ordem de compra ja efetivada anteriormente."

		//lRet := .F.
		nOpcao := MODEL_OPERATION_UPDATE
	EndIf

	If lRet
		
		AADD(aSA1Auto,{"A1_TIPO"    ,oParseJson:tipo_cliente, NIL})
		AADD(aSA1Auto,{"A1_PESSOA"  ,oParseJson:tipo_pessoa, NIL})
		AADD(aSA1Auto,{"A1_COD"     ,oParseJson:codigo, NIL})
		AADD(aSA1Auto,{"A1_LOJA"    ,oParseJson:loja, NIL})
		AADD(aSA1Auto,{"A1_NOME"    ,DecodeUTF8(AllTrim(oParseJson:razao_social), "cp1252"), NIL})
		AADD(aSA1Auto,{"A1_NREDUZ"  ,DecodeUTF8(AllTrim(oParseJson:nome_reduzido), "cp1252"), NIL})
		AADD(aSA1Auto,{"A1_END"     ,FORMATA_END(oParseJson,"E"), NIL})
		AADD(aSA1Auto,{"A1_CGC"     ,AllTrim(oParseJson:cnpj), NIL})
		AADD(aSA1Auto,{"A1_EST"     ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:uf), "cp1252"), NIL})
		AADD(aSA1Auto,{"A1_COD_MUN" ,AllTrim(oParseJson:endereco_completo:codigo_municipio), NIL})
		AADD(aSA1Auto,{"A1_MUN"     ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:nome_municipio), "cp1252"), NIL})
		AADD(aSA1Auto,{"A1_BAIRRO"  ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:bairro), "cp1252"), NIL})
		AADD(aSA1Auto,{"A1_CEP"     ,DecodeUTF8(AllTrim(oParseJson:endereco_completo:cep), "cp1252"), NIL})
		AADD(aSA1Auto,{"A1_DDD"     ,AllTrim(oParseJson:telefone_contato:ddd), NIL})
		AADD(aSA1Auto,{"A1_DDI"     ,AllTrim(oParseJson:telefone_contato:ddi), NIL})
		AADD(aSA1Auto,{"A1_TEL"     ,AllTrim(oParseJson:telefone_contato:numero), NIL})
		AADD(aSA1Auto,{"A1_PAIS"    ,AllTrim(oParseJson:endereco_completo:codigo_pais), NIL})
		AADD(aSA1Auto,{"A1_INSCR"   ,AllTrim(oParseJson:incricao_estadual), NIL})
		AADD(aSA1Auto,{"A1_EMAIL"   ,AllTrim(oParseJson:email_contato), NIL})
		AADD(aSA1Auto,{"A1_ENDCOB"  ,FORMATA_END(oParseJson,"E"), NIL})
		AADD(aSA1Auto,{"A1_CONTA"   ,AllTrim(oParseJson:conta_contabil), NIL})
		AADD(aSA1Auto,{"A1_RECISS"   ,AllTrim(oParseJson:informacoes_fiscais:recolhe_iss), NIL})
		AADD(aSA1Auto,{"A1_GRPTRIB"  ,AllTrim(oParseJson:informacoes_fiscais:grupo_tributacao), NIL})
		AADD(aSA1Auto,{"A1_CODPAIS" ,AllTrim(oParseJson:endereco_completo:pais_bacen), NIL})
		AADD(aSA1Auto,{"A1_RECINSS" ,AllTrim(oParseJson:informacoes_fiscais:recolhe_inss), NIL})
		AADD(aSA1Auto,{"A1_RECCOFI" ,AllTrim(oParseJson:informacoes_fiscais:recolhe_cofins), NIL})
		AADD(aSA1Auto,{"A1_RECCSLL" ,AllTrim(oParseJson:informacoes_fiscais:recolhe_csll), NIL})
		AADD(aSA1Auto,{"A1_RECPIS"  ,AllTrim(oParseJson:informacoes_fiscais:recolhe_pis), NIL})
		AADD(aSA1Auto,{"A1_SIMPNAC" ,AllTrim(oParseJson:informacoes_fiscais:simples_nacional), NIL})
		AADD(aSA1Auto,{"A1_CONTRIB" ,AllTrim(oParseJson:informacoes_fiscais:contribuinte_icms), NIL})
		AADD(aSA1Auto,{"A1_RECIRRF" ,AllTrim(oParseJson:informacoes_fiscais:recolhe_irrf), NIL})
		AADD(aSA1Auto,{"A1_CODSIAF" ,AllTrim(oParseJson:codigo_siaf), NIL})
		AADD(aSA1Auto,{"A1_XCHAMAD" ,AllTrim(oParseJson:numero_chamado), NIL})
		AADD(aSA1Auto,{"A1_XSEGBI"  ,AllTrim(oParseJson:seguimento_bi), NIL})

		MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,nOpcao)
		
		If lMsErroAuto
			aErro := GetAutoGRLog()

			For nI := 1 To Len(aErro)
				cErro += IIF(Empty(cErro),"",Chr(13)+Chr(10))+aErro[nI]
			Next

			cStatRet    := 401
			cDescRet    := "Erro na atualização do Cadastro de Cliente."

			AAdd(aArr, {'erro_ocorrido' , EncodeUTF8(cErro,'cp1252') 		})
			AAdd(aArr, {'solucao'       , ""  		})

			AAdd(aArrDados, aArr)
			lRet := .F.	
		Else
			cDescRet := "Cliente "+IIF(nOpcao == MODEL_OPERATION_INSERT,"inserido","atualizado")+" com sucesso."

			aArr := {}

			AAdd(aArrDados, aArr)
		EndIf

	EndIf

Return(lRet)


Static Function FORMATA_END(oParseJson,cTipo)

	Local cEndereco := ""
	
	If cTipo == "E"
		cEndereco := DecodeUTF8(AllTrim(oParseJson:endereco_completo:rua), "cp1252")

		If !Empty(oParseJson:endereco_completo:numero)
			cEndereco += ", "+DecodeUTF8(AllTrim(oParseJson:endereco_completo:numero), "cp1252")
		EndIf

		If !Empty(oParseJson:endereco_completo:complemento)
			cEndereco += " - "+DecodeUTF8(AllTrim(oParseJson:endereco_completo:complemento), "cp1252")
		EndIf
	Else
		cEndereco := DecodeUTF8(AllTrim(oParseJson:endereco_completo:rua_cobranca), "cp1252")

		If !Empty(oParseJson:endereco_completo:numero_cobranca)
			cEndereco += ", "+DecodeUTF8(AllTrim(oParseJson:endereco_completo:numero_cobranca), "cp1252")
		EndIf

		If !Empty(oParseJson:endereco_completo:complemento_cobranca)
			cEndereco += " - "+DecodeUTF8(AllTrim(oParseJson:endereco_completo:complemento_cobranca), "cp1252")
		EndIf
	EndIf

Return(cEndereco)
