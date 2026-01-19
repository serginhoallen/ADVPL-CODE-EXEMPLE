#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} FINA060_PE.PRW
Pontos de Entrada da Rotina FINA060 - Transferencias
Geracao de Bordero de Cobranca
@author By Wise
@since 02/2023
@version 1.0
/*/

//PE para ajuste da legenda
User Function F060CORES()

    Local aLegenda := {}//ParamIXB[1]
	Local cCSitu   :=  '0' + Space(Len(Space(TamSx3('E1_SITUACA')[1]))-1)
	Local cTipoTit := SuperGetMv("GR_TIPOBOR",,"NF")
	Local cE1Tipo  := PadR(cTipoTit,TamSx3('E1_TIPO')[1])

	Aadd(aLegenda, { 'E1_TIPO = "' + cE1Tipo + '" .And. !Empty(E1_NFELETR) .And. E1_SITUACA == ' +   "'" + cCSitu + "'"  +  ' .AND. E1_SALDO > 0', "LIGHTBLU", "Tit. Carteira c/ NF Autorizada" } )

Return aLegenda

//PE para filtrar os titulos no bordero
User Function FA060QRY()

	Local nTamTipo := TamSX3("E1_TIPO")[1]
	Local cTipoTit := GetMv("GR_TIPOBOR",,"NF")
	Local cQryExp  := ""

	//Filtro para trazer titulos de NF que estejam autorizadas
	cQryExp := "E1_TIPO <> '" + PadR(cTipoTit,nTamTipo) + "' OR (E1_TIPO = '" + PadR(cTipoTit,nTamTipo) + "' AND E1_NFELETR <> ' ')"

Return cQryExp

//PE para validar os parametros do Bordero
User Function F060VLOK()

	//ParamIXB {cNumBor, cPort060,cAgen060,cConta060,cSituacao,dVencIni,dVencFim,nLimite,nMoeda,cContrato,dEmisDe,dEmisAte,cCliDe,cCliAte}
	Local aParams  := ParamIXB
	Local aArea    := GetArea()
	Local aAreaSEE := SEE->(GetArea())
	Local cPrefSEE := ""
	Local cSubCta  := "001"
	Local lRet     := .T.

	//cPrefDe e cPrefAte são privates da FINA060

	SEE->(DbSetOrder(1))
	If SEE->(DbSeek( xFilial("SEE") + aParams[2] + aParams[3] + aParams[4] + cSubCta ))

		If SEE->(FieldPos("EE_XPRFCOB")) > 0 .And. !Empty(SEE->EE_XPRFCOB)
			cPrefSEE := SEE->EE_XPRFCOB
		Else
			If aParams[2] + aParams[3] + aParams[4] == "2370268 616431    "
				cPrefSEE := "BRD"
			EndIf
		EndIf

		If !Empty(cPrefSEE) .And. cPrefDe <> cPrefAte .And. cPrefDe <> cPrefSEE
			lRet := .F.
			Help(" ",1,"F060VLOK_GREEN",,"Este Banco, Agência e Conta processa apenas títulos a receber com o prefixo: " + cPrefSEE,1,0)
		EndIf

	EndIf

	SEE->(RestArea(aAreaSEE))
	RestArea(aArea)

Return lRet
