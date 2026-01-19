#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMATUNFE

Endpoint para realizar atualização de informações da pré-nota.

@author    Joaquim Novaes Jr
@version   12
@since     21/06/2024
/*/
//------------------------------------------------------------------------------------------

User Function AMATUNFE()
Return

WSRESTFUL atualPrenota DESCRIPTION "Endpoint para realizar atualizações de informações na pré-nota"

	WSDATA cnpj       AS STRING

	WSMETHOD POST DESCRIPTION "Atualiza Pré-Nota de Entrada" WSSYNTAX "/atualPrenota/" PATH "/atualPrenota/"

END WSRESTFUL

WSMETHOD POST QUERYPARAM cnpj WSSERVICE atualPrenota
	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cContent  := ''
	Local cDescRet  := ''
	Local cApiKey 	:= ''
	Local cStatRet  := 400
	Local aArrDados := {}
	Local oParseJson

	Private oUDLOGFONTE		:= UDLOGFONTE():New('atualPrenota',.F.)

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
			oObjRet:SetInstance('/fsw/atualPrenota/')
			oObjRet:SetEntidade('atualPrenota')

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
		oObjRet:SetInstance('/fsw/atualPrenota/')
		oObjRet:SetEntidade('atualPrenota')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet



Static Function fPost(oParseJson, cStatRet, cDescRet, aArrDados)

	Local cF1_ZZCHAMA := AllTrim(oParseJson:prenota:id_chamado)
	Local cF1_FORNECE := Padr(oParseJson:prenota:codigo_for,TamSX3("C7_FORNECE")[1])
	Local cF1_LOJA := Padr(oParseJson:prenota:loja_for,TamSX3("C7_LOJA")[1])
	Local cF1_DOC  := StrZero(Val(oParseJson:prenota:numero_nota),TamSX3("F1_DOC")[1])
	Local cF1_SERIE := Padr(oParseJson:prenota:serie_nota,TamSX3("F1_SERIE")[1])
	Local cF1_ZZUSTHO := AllTrim(oParseJson:prenota:usuario_thompson)
	Local lContinua:= .T.
	
	SA2->(dbSetOrder(1))
	SD1->(dbSetOrder(1))
	SF1->(dbSetOrder(1))

	nStatRet := 200
	cDescRet := 'Integração realizado com sucesso.'

	//Valida Informações Obrigatórias
	If Empty(cF1_DOC) .OR. Empty(cF1_SERIE) .OR. Empty(cF1_FORNECE) .OR. Empty(cF1_LOJA)
		nStatRet := 100
		cDescRet := "Parametros documento, serie, codigo_for e loja_for são obrigatórios."
		lContinua := .F.
	ElseIf !SA2->(dbSeek(xFilial("SA2")+cF1_FORNECE+cF1_LOJA))
		nStatRet := 100
		cDescRet := "Não existe um fornecedor cadastrado para o código e loja informados (codigo_for e loja_for)."
		lContinua := .F.
	ElseIf !SF1->(dbSeek(xFilial("SF1")+cF1_DOC+cF1_SERIE+cF1_FORNECE+cF1_LOJA))
		nStatRet := 100
		cDescRet := 'Não existe pré-nota cadastrada com os parâmetros informados.'
		lContinua := .F.
	EndIf

	If lContinua

		Begin Transaction
			If SF1->(RecLock("SF1",.F.))
				SF1->F1_ZZCHAMA := cF1_ZZCHAMA
				SF1->F1_ZZUSTHO := cF1_ZZUSTHO
				MsUnlock()
			EndIf
		End Transaction
	EndIf

Return
