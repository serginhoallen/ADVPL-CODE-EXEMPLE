#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMRETVEN

Endpont que retorna vencimentos para condição de pagamento, data início e valor,
passados por parâmetro.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function AMRETVEN()
Return

WSRESTFUL ret_vencimento DESCRIPTION "WebService Rest para Retornar Vencimentos"

	WSDATA CNPJ        AS STRING
	WSDATA condicao    AS STRING
	WSDATA data_inicio AS STRING
	WSDATA valor_Total AS FLOAT

	WSMETHOD GET DESCRIPTION "Vencimentos" WSSYNTAX "/ret_vencimento/" PATH "/ret_vencimento/"

END WSRESTFUL

WSMETHOD GET WSSERVICE ret_vencimento
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cDescRet  := ''
	Local cApiKey 	:= ''
	Local nStatRet  := 400
	Local aArrDados := {}

	Private oUDLOGFONTE		:= UDLOGFONTE():New('ret_vencimento',.F.)

	cErrorBloc  := ''
	lErroBloc   := .F.
	bErrorBloc  := ErrorBlock( { |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) } )


	// Faz Autenticação via APITOKEN [SX6]
	::SetHeader('Access-Control-Allow-Credentials' , "true")

	cApiKey := ::GetHeader('api-key')

	If U_ChkApiKey( cApiKey )

		Begin Sequence

			Default ::CNPJ     := ""
			Default ::condicao    := ""
			Default ::data_inicio := ""
			Default ::valor_Total := 0

			oUDLOGFONTE:Create()
			oUDLOGFONTE:Write('INICIO')

			//Se não existir o diretório de logs dentro da Protheus Data, será criado
			IF !ExistDir(LOG_DIRECTORY)
				MakeDir(LOG_DIRECTORY)
			EndIF

			oObjRet:SetEmpresa(::cnpj)
			If Len(oObjRet:aEmpresa) == 0
				nStatRet    := 401
				cDescRet    := "CNPJ emitente "+::CNPJ+" não possui uma filial correspondente no protheus..."

				oUDLOGFONTE:Write(cDescRet)
				Break
			Endif

			::SetContentType('application/problem+json')        // define o formato do retorno
			
			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/ret_vencimento/')
			oObjRet:SetEntidade('ret_vencimento')

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			aArrDados := fGet(oObjRet, ::condicao, ::data_inicio, ::valor_Total, @nStatRet, @cDescRet)

		End Sequence

		ErrorBlock(bErrorBloc)

		If lErroBloc
			If nStatRet == 200
				nStatRet := 401
				cDescRet := "Erro fatal na execução da consulta: "+cErrorBloc
			EndIf
			oUDLOGFONTE:Write(cErrorBloc)
		Endif

		oUDLOGFONTE:Write('FIM')
		oUDLOGFONTE:Close()

		oObjRet:SetStatus(nStatRet)
		::SetResponse(oObjRet:Set3Response())

		FreeObj(oObjRet)
	Else
		oObjRet:SetCodigo('001')
		oObjRet:SetInstance('/fsw/ret_vencimento/')
		oObjRet:SetEntidade('ret_vencimento')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} fGet

Função para montar json de retorno com informações das parcelas.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------
Static Function fGet(oObjRet, cCondicao, cData_Inicio, nValor_Total, nStatRet, cDescRet)

	Local aArrDados     := {}
	Local dData_Inicio := Stod(cData_Inicio)
	Local aVencimento := {}
	Local aParcelas := {}
	Local nI := 0
	Local cJson := ""
	Local oJson := LTJsonObject():New()
	Local oData := LTJsonObject():New()
	Local oParcelas
	Local oStatus
	Local lContinua := .T.

	SE4->(dbSetOrder(1))

	If Empty(cCondicao) .OR. !SE4->(dbSeek(xFilial("SE4")+cCondicao)) .OR. SE4->E4_MSBLQL == "1"
		nStatRet    := 401
		cDescRet    := "Informe uma condição de pagamento válida (Parâmetro condicao)."
		oUDLOGFONTE:Write(cDescRet)
		lContinua := .F.
	ElseIf Empty(dData_Inicio)
		nStatRet    := 401
		cDescRet    := "Informe uma data válida (Parâmetro data_inicio)."
		oUDLOGFONTE:Write(cDescRet)
		lContinua := .F.
	ElseIf nValor_Total <= 0
		nStatRet    := 401
		cDescRet    := "Informe um valor superior a ZERO (Parâmetro valor_total)."
		oUDLOGFONTE:Write(cDescRet)
		lContinua := .F.
	EndIf

	If lContinua
		nStatRet  := 200
		cDescRet  := 'Consulta realizada com sucesso.'
		aVencimento := Condicao(nValor_Total,cCondicao,,dData_Inicio)

		For nI := 1 To Len(aVencimento)
			oParcelas := LTJsonObject():New()
			oParcelas:PutVal("Vencimento",Dtoc(aVencimento[nI,1]))
			oParcelas:PutVal("Valor",aVencimento[nI,2])

			AADD(aParcelas,oParcelas)
		Next nI

		oData:PutVal("id",AllTrim(SE4->E4_CODIGO))
		oData:PutVal("descricao",EncodeUTF8(AllTrim(SE4->E4_DESCRI),'cp1252'))
		oData:PutVal("condicao",AllTrim(SE4->E4_COND))
		oData:PutVal("parcelas",aParcelas)
	EndIf

	oStatus := LTJsonObject():New()
	oStatus:PutVal("status", nStatRet)
	oStatus:PutVal("codigo", "001")
	oStatus:PutVal("descricao", EncodeUTF8(cDescRet,'cp1252'))
	oStatus:PutVal("instance", "/ret_vencimento/")

	oJson:PutVal("status",oStatus)

	If Len(aParcelas) > 0
		oJson:PutVal("data",oData)
	EndIf

	cJson := oJson:ToJson()

	oObjRet:SetCodigo('001')
	oObjRet:SetDescricao(cDescRet)
	oObjRet:SetEntidade('ret_vencimento')
	oObjRet:SetJsonRet(cJson)

Return(aArrDados)
