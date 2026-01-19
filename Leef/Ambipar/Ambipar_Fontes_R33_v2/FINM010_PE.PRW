#include 'totvs.ch'
#include 'restful.ch'

#DEFINE PADRAO_VISION               "V"

//-------------------------------------------------------------------
/*/{Protheus.doc} FINM010

PE MVC executado nos processos de atualização das baixas.

1. Trata integração de baixa de títulos a receber
2. Trata integração de cancelamento de baixas de titulo a receber.

@author	Joaquim Novaes Junior
@since	13/10/2021
@version P12

/*/
//--------------------------------------------------------------------

User Function FINM010()

	Local aParam := PARAMIXB
	Local lRet := .T.
	Local oSubFK1 := ''
	Local cIdPonto := ''
	Local cIdModel := ''
	Local lIntVISION_NF := SuperGetMv("ZZ_INFVISI",.F.,.F.)

	If Funname() $ "FINA070/FINA740" .AND. aParam <> NIL

		oSubFK1 := aParam[1] //Objeto do formulário ou do modelo, conforme o caso
		cIdPonto := aParam[2] //ID do local de execução do ponto de entrada
		cIdModel := aParam[3] //ID do formulário

		If lIntVISION_NF
			If Type("lAltera") == "L" .AND. lAltera .AND. AllTrim(cIdPonto) == "MODELPRE" .AND. AllTrim(cIdModel) == "FINM010" .AND. ;
				SE5->(E5_FILIAL+E5_NUMERO+E5_PREFIXO+E5_CLIFOR+E5_LOJA) == SE1->(E1_FILIAL+E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA) .AND. ;
				Empty(SE5->E5_ZZIDVIS)
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial("SF2")+SE5->(E5_NUMERO+E5_PREFIXO+E5_CLIFOR+E5_LOJA))) .AND. SF2->F2_ZZISISG == "S"
					lRet := BAIXA_INTVISION()
				EndIf
			EndIf
		EndIf
	EndIf

Return(lRet)

Static Function BAIXA_INTVISION()

	Local cURL  		:= AllTrim(SuperGetMv("AM_URLVISI"  ,.F.,"http://138.118.3.8:8090/ControllerAPITeste"))
	Local cEndPoint := AllTrim(SuperGetMv("AM_IBXVISI",.F.,"/api/pedido/parcela/baixa"))
	Local cErro := ""
	Local cToken := U_AMGET_TOKEN(cURL,PADRAO_VISION,&cErro)
	Local oJson
	Local cJSONSend := ""
	Local lRet := .T.
	Local cIDParcela := "0"
	Local cContaCorrente := IIF(cFilAnt == "32001","1083","1084")
	Local cJson := ""
	Local oParseJson
	Local cCodBaixa := ""
	Local aReqHead := {}

	If !Empty(cToken)
		AAdd(aReqHead, 'Content-Type: application/json')
		AAdd(aReqHead, 'Authorization: Bearer '+cToken)
		
		SF2->(dbSetOrder(1))
		SD2->(dbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		SC5->(dbSetOrder(1))
		SZD->(dbSetOrder(1))
		SA6->(dbSetOrder(1))

		If SA6->(dbSeek(xFilial("SA6")+SE5->(E5_BANCO+E5_AGENCIA+E5_CONTA))) .AND. !Empty(SA6->A6_ZZCTVIS)
			cContaCorrente := AllTrim(SA6->A6_ZZCTVIS)
		EndIf

		SD2->(dbSeek(xFilial("SD2")+SE5->(E5_NUMERO+E5_PREFIXO+E5_CLIFOR+E5_LOJA)))

		SC5->(dbSeek(xFilial("SC5")+SD2->D2_PEDIDO))
		SZD->(dbSeek(xFilial("SZD")+SC5->C5_ZZCODIN))

		If Empty(SE5->E5_PARCELA) .OR. AllTrim(SE5->E5_PARCELA) $ "1/01/A"
			cIDParcela := AllTrim(SZD->ZD_IDPARC1)
		ElseIf AllTrim(SE5->E5_PARCELA) $ "2/02/B"
			cIDParcela := AllTrim(SZD->ZD_IDPARC2)
		ElseIf AllTrim(SE5->E5_PARCELA) $ "3/03/C"
			cIDParcela := AllTrim(SZD->ZD_IDPARC3)
		ElseIf AllTrim(SE5->E5_PARCELA) $ "4/04/D"
			cIDParcela := AllTrim(SZD->ZD_IDPARC4)
		EndIf

		cJSONSend := '{'
		cJSONSend += '	"codigoPedido": '+AllTrim(SZD->ZD_IDSISGR)+','
		cJSONSend += '	"codigoParcela": "'+cIDParcela+'",'
		cJSONSend += '	"dataPagamento": "'+U_Format_Date(Dtos(SE5->E5_DATA))+'",'
		cJSONSend += '	"valorPagamento": "'+AllTrim(Str(SE5->E5_VALOR))+'",'
		cJSONSend += '	"valorJuros": "'+AllTrim(Str(SE5->E5_VLMULTA))+'",'
		cJSONSend += '	"valorDesconto": "'+AllTrim(Str(SE5->E5_VLDESCO))+'",'
		cJSONSend += '	"codigoContaCorrente": "'+cContaCorrente+'",'
		cJSONSend += '	"codigoIntegracao": 1'
		cJSONSend += '}'

		cJSONSend := FWNoAccent(cJSONSend)
		//cJSONSend := EncodeUTF8(cJSONSend, "cp1252")

		oJson := FWRest():New(cURL)
		oJson:SetPath(cEndPoint) //("/v2/groups")
		oJson:SetPostParams(cJSONSend)
		If oJson:Post(aReqHead)
			cJson := AllTrim(oJson:GetResult())

			If FWJsonDeserialize(cJson,@oParseJson)
				cCodBaixa := AllTrim(Str(oParseJson:data))
			EndIf

			If !Empty(cCodBaixa)
				RecLock("SE5",.F.)
				SE5->E5_ZZIDVIS := cCodBaixa
				MsUnlock()
			EndIf
		Else
			Aviso("Atenção!!!","Integração da baixa com o sistema Vision não funcionou. Baixa não será confirmada. Causa: "+Chr(13)+Chr(10)+oJson:GetResult(),{"Ok"})
			lRet := .F.
		EndIf
	Else
		Aviso("Atenção!!!","Integração da baixa com o sistema Vision não funcionou. Baixa não será confirmada. Causa: "+Chr(13)+Chr(10)+cErro,{"Ok"})
		lRet := .F.
	EndIf

Return(lRet)
