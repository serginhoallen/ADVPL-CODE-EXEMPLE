#include 'totvs.ch'
#include 'restful.ch'

#DEFINE PADRAO_VISION               "V"

/*/{Protheus.doc} FA070CA4
PE que valida se cancelamento de baixa pode ser realizado.

1. Declara variável pública _lCancel_Baixa que será utilizado no
PE FINM010_PE.PRW

@author		Joaquim Novaes Junior
@since		13/10/2021
/*/
User Function FA070CA4()
	Local lRet := .T.
	Local nOpcx := PARAMIXB
	Local lIntVISION_NF := SuperGetMv("ZZ_INFVISI",.F.,.F.)

	If nOpcx == 5 .AND. lIntVISION_NF
		lRet := CANBAIXA_INTVISION()
	EndIf

Return(lRet)



//-------------------------------------------------------------------
/*/{Protheus.doc} CANBAIXA_INTVISION

Função que integra cancelamento da baixa com sistema Vision.

@author	Joaquim Novaes Junior
@since	13/10/2021
@version P12

/*/
Static Function CANBAIXA_INTVISION()
	Local cURL      := AllTrim(SuperGetMv("AM_URLVISI" ,.F.,"http://138.118.3.8:8090/ControllerAPITeste"))
	Local cEndPoint := AllTrim(SuperGetMv("AM_ICBVISI",.F.,"/api/pedido/parcela/baixa/cancelar"))
	Local cErro     := ""
	Local cToken    := U_AMGET_TOKEN(cURL,PADRAO_VISION,&cErro)
	Local oJson
	Local cJSONSend := ""
	Local lRet      := .T.
	Local aReqHead  := {}

	If !Empty(cToken)
		AAdd(aReqHead, 'Content-Type: application/json')
		AAdd(aReqHead, 'Authorization: Bearer '+cToken)

		SF2->(dbSetOrder(1))
		SD2->(dbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		SC5->(dbSetOrder(1))
		SZD->(dbSetOrder(1))

		SD2->(dbSeek(xFilial("SD2")+SE5->(E5_NUMERO+E5_PREFIXO+E5_CLIFOR+E5_LOJA)))

		SC5->(dbSeek(xFilial("SC5")+SD2->D2_PEDIDO))
		SZD->(dbSeek(xFilial("SZD")+SC5->C5_ZZCODIN))

		cJSONSend := '{'
		cJSONSend += '	"codigoPedido": '+AllTrim(SZD->ZD_IDSISGR)+','
		cJSONSend += '	"codigoBaixa": '+AllTrim(SE5->E5_ZZIDVIS)+','
		cJSONSend += '	"codigoIntegracao": 1'
		cJSONSend += '}'

		cJSONSend := FWNoAccent(cJSONSend)
		//cJSONSend := EncodeUTF8(cJSONSend, "cp1252")

		oJson := FWRest():New(cURL)
		oJson:SetPath(cEndPoint) //("/v2/groups")
		oJson:SetPostParams(cJSONSend)
		If !oJson:Post(aReqHead)
			If !FWAlertYesNo( "Integração do cancelamento da baixa com o sistema Vision não funcionou, o mesmo pode ter sido cancelado diretamente no programa.. Deseja continuar com o cancelamento no protheus? Causa: " +Chr(13)+Chr(10)+ oJson:GetResult(), 'CANBAIXA_INTVISION/FA070CA4' )
				lRet := .F.
			Endif
		EndIf
	ElseIf !lJob
		Aviso("Atenção!!!","Integração da baixa com o sistema Vision não funcionou. Baixa não será confirmada. Causa: "+Chr(13)+Chr(10)+cErro,{"Ok"})
		lRet := .F.
	EndIf

Return(lRet)
