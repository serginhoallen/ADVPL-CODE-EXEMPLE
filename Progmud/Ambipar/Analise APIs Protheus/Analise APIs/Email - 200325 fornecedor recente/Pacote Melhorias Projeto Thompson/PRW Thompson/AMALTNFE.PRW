#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE LOG_DIRECTORY               "\log_integ"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMALTNFE

Classe para integrar informações e criar Pré-Nota de Entrada.

@author    Joaquim Novaes Jr
@version   12
@since     25/09/2024
/*/
//------------------------------------------------------------------------------------------

User Function AMALTNFE()
Return

	WSRESTFUL update_prenota DESCRIPTION "WebService Rest Altera Informações da Pré-Nota de Entrada"

		WSDATA cnpj       AS STRING

		WSMETHOD POST DESCRIPTION "Altera Informações da Pré-Nota de Entrada" WSSYNTAX "/update_prenota/" PATH "/update_prenota/"

	END WSRESTFUL

WSMETHOD POST QUERYPARAM cnpj WSSERVICE update_prenota

	Local lGet		:= .T.
	Local oObjRet	:= QryResponse():New()
	Local cContent  := ''
	Local cDescRet  := ''
	Local cApiKey 	:= ''
	Local cStatRet  := 400
	Local aArrDados := {}

	Private oParseJson
	Private oUDLOGFONTE		:= UDLOGFONTE():New('update_prenota',.F.)

	cErrorBloc  := ''
	lErroBloc   := .F.
	bErrorBloc  := ErrorBlock( { |e| cErrorBloc := e:ErrorStack, lErroBloc := .T., Break(e) } )

	// Faz Autenticação via APITOKEN [SX6]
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

			oObjRet:SetCodigo('001')
			oObjRet:SetInstance('/fsw/update_prenota/')
			oObjRet:SetEntidade('update_prenota')

			//Confirma empresa e filial abertas pela API
			U_FSCONFEMP(oObjRet:aEmpresa[1], oObjRet:aEmpresa[2])

			If FWJsonDeserialize(cContent,@oParseJson)
				fPost(@cStatRet, @cDescRet, @aArrDados)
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
		oObjRet:SetInstance('/fsw/update_prenota/')
		oObjRet:SetEntidade('update_prenota')
		oObjRet:SetStatus(401)
		oObjRet:SetDescricao("API-KEY inválido.")

		::SetResponse(oObjRet:SetResponse())
		FreeObj(oObjRet)
	EndIf

Return lGet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} fPost

Função que recebe json com informações da nf e inclui a pré-nota.

@author    Joaquim Novaes Jr
@version   12
@since     25/09/2024
/*/
//------------------------------------------------------------------------------------------

Static Function fPost(cStatRet, cDescRet, aArrDados)

	Local cF1_FORNECE := Padr(oParseJson:prenota:codigo_for,TamSX3("C7_FORNECE")[1])
	Local cF1_LOJA := Padr(oParseJson:prenota:loja_for,TamSX3("C7_LOJA")[1])
	Local cF1_DOC  := AllTrim(oParseJson:prenota:numero_nota) //StrZero(Val(oParseJson:prenota:numero_nota),TamSX3("F1_DOC")[1])
	Local cF1_SERIE := AllTrim(oParseJson:prenota:serie_nota)
	Local cF1_ZZCHAMA := AllTrim(oParseJson:prenota:id_chamado)
	Local cF1_ZZTPPGT := AllTrim(oParseJson:prenota:tipo_pagamento)
	Local oParcelas := oParseJson:prenota:parcelas 
	Local nI := 0
	Local nValor_Parcelas := 0
	Local nValor_NF := 0
	
	Private cSenha_Duplicidade := ""
	Private cMensagem_Erro := ""
	Private lMsErroAuto := .F.
	//Aplicado tratativa para garantir que o campo F1_SERIE sempre tenha 3 posições com ZEROS à esquerda
	If Len(cF1_SERIE) < TamSX3("F1_SERIE")[1]
		cF1_SERIE := Replicate("0",(TamSX3("F1_SERIE")[1])-Len(cF1_SERIE))+cF1_SERIE
	EndIf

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

	If Empty(cF1_ZZTPPGT)
		cStatRet := 100
		cDescRet := 'Não foi enviado a informação do campo \"cF1_ZZTPPGT\" para realizar a inclusão da pré-nota de entrada.'
		Return
	EndIf

	SF1->(dbSetOrder(1))
	If !SF1->(dbSeek(xFilial("SF1")+cF1_DOC+cF1_SERIE+cF1_FORNECE+cF1_LOJA))
		cStatRet := 100
		cDescRet := 'Não existe pré-nota cadastrada com as informações enviadas: numero_nota \"'+cF1_DOC+'\", serie_nota \"'+cF1_SERIE+'\", codigo_for \"'+cF1_FORNECE+'\" e loja_for \"'+cF1_LOJA+'\".'
		Return
	ElseIf !Empty(SF1->F1_STATUS)
		cStatRet := 100
		cDescRet := 'Nota fiscal enviada não pode ser alterada pois já encontra-se CLASSIFICADA: numero_nota \"'+cF1_DOC+'\", serie_nota \"'+cF1_SERIE+'\", codigo_for \"'+cF1_FORNECE+'\" e loja_for \"'+cF1_LOJA+'\".'
		Return
	EndIf

	//Compara somatória de valores de Itens e Parcelas
	If Len(oParcelas) > 0
		For nI := 1 To Len(oParcelas)
			nValor_Parcelas += oParcelas[nI]:valor
		Next nI
		SD1->(dbSetOrder(1))
		SD1->(dbSeek(xFilial("SD1")+cF1_DOC+cF1_SERIE+cF1_FORNECE+cF1_LOJA))
		While !SD1->(Eof()) .AND. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cF1_DOC+cF1_SERIE+cF1_FORNECE+cF1_LOJA
			nValor_NF += SD1->D1_TOTAL

			SD1->(dbSkip())
		End

		If nValor_Parcelas <> nValor_NF
			cStatRet := 100
			cDescRet := 'A somatória dos valores das parcelas '+AllTrim(Transform(nValor_Parcelas,PesqPict("SD1","D1_TOTAL")))+' deve ser igual ao valor da NF '+AllTrim(Transform(nValor_NF,PesqPict("SD1","D1_TOTAL")))+'.'
			Return
		EndIf
	EndIf

	cStatRet := 200
	cDescRet := 'Integração realizado com sucesso.'

	Begin Transaction

		RecLock("SF1",.F.)
		SF1->F1_ZZCHAMA := cF1_ZZCHAMA
		SF1->F1_ZZTPPGT := cF1_ZZTPPGT
		MsUnlock()

		//Grava parcelas em tabela personalizada
		If nValor_Parcelas > 0
			U_GRVPAR_AMINTNFE(SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA,SF1->F1_TIPO,oParcelas)
		EndIf

	End Transaction

Return
