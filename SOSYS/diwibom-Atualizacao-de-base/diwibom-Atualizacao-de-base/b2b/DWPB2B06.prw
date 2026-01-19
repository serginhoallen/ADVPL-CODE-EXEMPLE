#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B06()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  18/08/2020                                                   								|
| Desc:  Rotina de integração de LIMITE DE CREDITO enviada ao B2B da Unilever (Infracommerce)		|
|		 Executada pelo ponto de entrada MA030TOK e demais rotinas do B2B													|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B06(_sCodCli, _sLojaCli,_nLC)
	Local 	aArea:= GetArea()
	Local _sXmlEnv := ""
	Local _sLog := ""
	Local _aHeadRest := {}
	Local _aRetPost := {}
	Local _lOkPost := .F.
	Local _lOk := .F.
	Local _oXmlResp as Object
	Local _sErro := ""
	Local _lRet := .F.
	Local _nSldPedAb := 0
	Local _lMenu := .f.

	//Private _sLocalPath := "\Log_Integracao_B2B\B2B_Limite_Credito.log"
	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Limite_Credito.log"

	Private cError := ""
	Private cWarning := ""

/*	_sCodCli := "010755"
	_sLojaCli := "01"
	_nLC := 0

	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
*/
	If Select("SX2") <> 0
		_lMenu := .t.
	Endif

	If !_lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf
	conout("ENTROOOOOOOOOOOOOOOOOOOOOOOOOUUUUUUUUUUUUUUUUUUUUUUU")
	DbSelectArea("SA1")
	DbSetOrder(1)

	DbSelectArea("PA1")
	DbSetOrder(1)

	If SA1->(DbSeek(xFilial("SA1")+_sCodCli+_sLojaCli))
		If PA1->(DbSeek(xFilial("PA1")+_sCodCli+_sLojaCli)) //Valida se o cliente é do B2B
			_sCGC := SA1->A1_CGC
			_nSldPedAb := U_RetSdPdv(_sCodCli,_sLojaCli)
			
			_nLimCred := _nLC - (SA1->A1_SALDUP + _nSldPedAb)
			
			If _nLimCred <= 1 .Or. SA1->A1_MSBLQL == '1' // 1 = Inativo
				_nLimCred := 0
			EndIf
			
			
			If Select("SX2") <> 0
				lMenu := .t.
			Endif

			If !lMenu
				RPCSetType(3)
				PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
			EndIf
			
			_sLog := ">>> INICIO Integração de Limite de Credito... CGC ==> "+_sCGC+"  Limite Credito = "+cvaltochar(_nLimCred)
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)

			_sXmlEnv := MontaCabec()

			_sXmlEnv += MontaCorpo(_sCGC, _nLimCred)

			_sXmlEnv += MontaRodap()

			//Monta o Cabeçalho Rest
			_aHeadRest := _Header()

			_aRetPost := apiPOST(_aHeadRest,_sXmlEnv)

			_lOkPost := _aRetPost[1]

			If _lOkPost
				Conout("POST enviado com sucesso.")
					_oXmlResp := XmlParser( _aRetPost[2], "_", @cError, @cWarning )
				If (_oXmlResp == NIL )
				_sLog := "	Falha ao gerar Objeto XML Response : "+cError+" / "+cWarning+" " + CRLF
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				Endif
				_lOk := VldRetorno(_oXmlResp)
				
				
				//_lOk := .T. //Marchi deixar comentado quando colocar em produção
				If _lOk
					_lRet := .T.
					
					//Atualiza o limite de crédito enviado ao B2B na tabela PA1
					Reclock("PA1",.F.)
						PA1->PA1_VLRLC  := _nLimCred
					MsUnlock()
					
					_sLog := "Sucesso POST Limite de Credito"
					U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				EndIf
			Else
				_lRet := .F.
				_sErro := _aRetPost[2]
				_sLog := "	Erro envio POST Limite de Credito " + _sEnter
				_sLog += "Erro ==> "+_sErro
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
			EndIf
		EndIf
		
		_sLog := ">>> FIM Integração de Limite de Credito..."
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
			
	EndIf
	
	RestArea(aArea)
	If !_lMenu
		RESET ENVIRONMENT
	EndIf	

Return _lRet

Static Function _Header()
	Local _aHeadRest := {}
	Local _sUser     := ""
	Local _sPsw      := ""
	Local _sContType := ""

	//Usuario e senha autenticação
	_sUser    := Alltrim(SuperGetMV("DW_B2BUSER"))
	_sPsw 	  := Alltrim(SuperGetMV("DW_B2BPSW"))
	_sContType := Alltrim(SuperGetMV("DW_B2BCTYP"))

	AADD(_aHeadRest,"Authorization: Basic " + Encode64(_sUser+":"+_sPsw))
	AADD(_aHeadRest,_sContType)

		
 	U_GravaLog(_sLocalPath,_sArqLog,"Header ====> "+_aHeadRest[1])
	U_GravaLog(_sLocalPath,_sArqLog,"Content-Type ====> "+_aHeadRest[2])

Return _aHeadRest

Static Function apiPOST (_aHeadRest,_sXMLPost)
	Local _sUrlGET := "https://hub.infracommerce.com.br/b2b"
	Local _oRestClient as Object
	Local _sPutErro := ""
	Local _sRetorno := ""

	U_GravaLog(_sLocalPath,_sArqLog,"xml envio ===> " +_sXMLPost)
	
	_oRestClient := FWRest():New(_sUrlGET)
	_oRestClient:setPath("/voucher")
	_oRestClient:SetPostparams(_sXMLPost)
	If _oRestClient:Post(_aHeadRest)
		_sRetorno := { .T., _oRestClient:GetResult()}
	Else
		_sPutErro += _oRestClient:GetLastError() + _sEnter
		//_sPutErro += "Descriçao do Erro => " + _oRestClient:GetResult() + _sEnter
		//_sPutErro += _sXMLPost
		_sRetorno := { .F., _sPutErro}
	EndIf

Return _sRetorno

Static Function MontaCabec()
	Local _sRet := ""

	_sRet := ' <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:vou="http://www.accurate.com/acec/VoucherServices" xmlns:cou="http://www.accurate.com/acec/coupon"> ' + CRLF
	_sRet += '    <soapenv:Header/>                                                                                                                                                                  ' + CRLF
	_sRet += '    <soapenv:Body>                                                                                                                                                                     ' + CRLF
	_sRet += '       <vou:replaceVoucherRequest>                                                                                                                                                     ' + CRLF
	_sRet += '          <cou:coupons>	  																																							 ' + CRLF

Return _sRet

Static Function MontaCorpo(_sCGC, _nLimCred)
	Local _sRet := ""

	_sRet := '            <cou:coupon>                                                   ' + CRLF
	_sRet += '                <cou:customerDocumentNr>'+_sCGC+'</cou:customerDocumentNr> ' + CRLF
	_sRet += '                <cou:value>'+cValToChar(_nLimCred)+'</cou:value>           ' + CRLF
	_sRet += '            </cou:coupon>                                                  ' + CRLF

Return _sRet

Static Function MontaRodap()
	Local _sRet := ""

	_sRet := '          </cou:coupons>             ' + CRLF
	_sRet += '       </vou:replaceVoucherRequest>  ' + CRLF
	_sRet += '    </soapenv:Body>                  ' + CRLF
	_sRet += ' </soapenv:Envelope>                 ' + CRLF

Return _sRet

Static Function VldRetorno(_oXmlRet)
	Local _lRet := .F.
	Local _sLog := ""
	Local _oXml as Object

	_oXml := _oXmlRet:_Env_Envelope:_Env_Body:_NS2_replaceVoucherResponse

	_sResposta := _oXml:_Success:Text

	If UPPER(_sResposta) == "TRUE"
		_lRet := .T.
	Else
		_sLog := "	Erro no Retorno: " + _sResposta
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	EndIf

Return _lRet


User Function RetSdPdv(_sCodCli,_sLojaCli)
	Local _nSaldo := 0
	Local _sQuery := ""
	
	
	_sQuery := " SELECT C6_QTDENT, C6_QTDVEN,C6_PRCVEN  " + CRLF
	_sQuery += "   FROM SC6010                          " + CRLF
	_sQuery += "  WHERE D_E_L_E_T_ = ''                 " + CRLF
	_sQuery += "    AND C6_CLI  = '"+_sCodCli+"'       	" + CRLF
	_sQuery += "    AND C6_LOJA = '"+_sLojaCli+"'      	" + CRLF
	_sQuery += "    AND C6_QTDENT < C6_QTDVEN      	    " + CRLF
	_sQuery += "    AND C6_BLQ  NOT IN ('R','S')        " + CRLF //Não considera pedidos que tenham exclusão de Resíduos
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'_SLDPDV',.F.,.F.)
	
	While !_SLDPDV->(EOF())
		_nSaldo += (_SLDPDV->C6_QTDVEN - _SLDPDV->C6_QTDENT) * _SLDPDV->C6_PRCVEN
		_SLDPDV->(DbSkip())
	End
	_SLDPDV->(DbCloseArea())
	
Return _nSaldo

