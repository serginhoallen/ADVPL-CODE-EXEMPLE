#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B07()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  18/08/2020                                                   								|
| Desc:  Rotina de integração de UPDATE STATUS CLIENTE enviada ao B2B da Unilever (Infracommerce)	|
|		 Executada pelo ponto de entrada MA030TOK													|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B07(_sCodCli,_sLoja,_nLC,_cBlq)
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

	//Private _sLocalPath := "\Log_Integracao_B2B\B2B_Update Customer.log"
	
	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog    := "B2B_Update Customer.log"

	Private cError := ""
	Private cWarning := ""

	//_sCodCli := "004674"
	//_sLoja := "01"
	//_nLC := Nil
	//_cBlq := Nil

	lMenu := .f.
	If Select("SX2") <> 0
		lMenu := .t.
	Endif

	If !lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf

	_sLog := ">>> INICIO Integração de Update Customer..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

	DbSelectArea("SA1")
	DbSetOrder(1)

	_sQuery := "SELECT PA1_FILIAL,PA1_COD, PA1_LOJA, PA1_STATOK " + CRLF
	_sQuery += "  FROM PA1010            " + CRLF
	_sQuery += " WHERE D_E_L_E_T_ = ''   " + CRLF
	_sQuery += "   AND PA1_CADOK = 'S'   " + CRLF
	_sQuery += "   AND PA1_FINOK = 'S'   " + CRLF
	If !Empty(_sCodCli) .And. !Empty(_sLoja)
		_sQuery += "   AND PA1_COD = '"+_sCodCli+"'   " + CRLF
		_sQuery += "   AND PA1_LOJA = '"+_sLoja+"'   " + CRLF
	else
		_sQuery += "   AND PA1_STATOK <> ''  " + CRLF
	Endif

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), "_PA1",.F.,.F.)

	While !_PA1->(EOF())

		If SA1->(DbSeek(_PA1->PA1_FILIAL + _PA1->PA1_COD + _PA1->PA1_LOJA))

			_nLimCred := IiF(Empty(_nLC),SA1->A1_LC,_nLC)
			_cBloqCli := IiF(Empty(_cBlq),SA1->A1_MSBLQL,_cBlq)

			If(_nLimCred <= 1 .Or. _cBloqCli = "1")
				_sStats := "RPV"
			Else	
				_sStats := "APV"
			EndIf

			If (_sStats <> _PA1->PA1_STATOK) .Or. (!Empty(_sCodCli) .And. !Empty(_sLoja))
				Begin Transaction
					AtuStatCli(SA1->A1_FILIAL,SA1->A1_COD,SA1->A1_LOJA,_sStats)

					If _sStats == "RPV" //SE O CADASTRO FOR REPROVADO, CANCELA TODOS OS PEDIDOS EM ABERTO DO CLIENTE
						CancPed(SA1->A1_COD,SA1->A1_LOJA, "CAN")
					EndIf
					
					_sXmlEnv := MontaXML(SA1->A1_CGC, _sStats)

					//Monta o Cabeçalho Rest
					_aHeadRest := _Header()

						_sLog := "    Enviando Status ao B2B: CGC ==> "+SA1->A1_CGC+" STATUS= "+_sStats
						U_GravaLog(_sLocalPath,_sArqLog,_sLog)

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

							If _lOk
						_lRet := .T.
						_sLog := "Sucesso POST Update Customer"
						U_GravaLog(_sLocalPath,_sArqLog,_sLog)

						//Envia Limite de Crédito do CLiente
						U_DWPB2B06(SA1->A1_COD,SA1->A1_LOJA,SA1->A1_LC)

						//Envia Politica de Preço do Cliente
						U_DWPB2B10(SA1->A1_COD)
					EndIf
				Else
					_lRet := .F.
					_sErro := _aRetPost[2]
					_sLog := "	Erro envio POST Update Customer " + _sEnter
					_sLog += "Erro ==> "+_sErro
					U_GravaLog(_sLocalPath,_sArqLog,_sLog)
					DisarmTransaction()
				EndIf
			End Transaction
		EndIf

	EndIf

	_PA1->(DbSkip())
	End

	_PA1->(DbCloseArea())

	_sLog := ">>> FIM Integração de Update Customer..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

	If !lMenu
		RESET ENVIRONMENT
	EndIf

	RestArea(aArea)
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

Return _aHeadRest

Static Function apiPOST (_aHeadRest,_sXMLPost)
	Local _sUrlGET := "https://hub.infracommerce.com.br/b2b" //HOMOLOGAÇÃO: "http://hub-unilever-hom.ifcshop.com.br/b2b"
	Local _oRestClient as Object
	Local _sPutErro := ""
	Local _sRetorno := ""
	
	//U_GravaLog(_sLocalPath,_sArqLog,"XML Enviado: "+ _sXMLPost)
	_oRestClient := FWRest():New(_sUrlGET)
	_oRestClient:setPath("/customerStatus")
	_oRestClient:SetPostparams(_sXMLPost)
	If _oRestClient:Post(_aHeadRest)
		_sRetorno := { .T., _oRestClient:GetResult()}
	Else
		_sPutErro += _oRestClient:GetLastError() + _sEnter
		_sPutErro += "Descriçao do Erro => " + _oRestClient:GetResult() + _sEnter
		_sPutErro += _sXMLPost
		_sRetorno := { .F., _sPutErro}
	EndIf

Return _sRetorno

Static Function MontaXML(_sCGC,_sStatus)
	Local _sRet := ""



	_sRet := '<soapenv:Envelope xmlns:cli="http://www.accurate.com/acec/Customer" xmlns:cus="http://www.accurate.com/acec/CustomerServices" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/">' + CRLF
	_sRet += '	<soapenv:Header/>                                                                                                                                                                     ' + CRLF
	_sRet += '	<soapenv:Body>                                                                                                                                                                        ' + CRLF
	_sRet += '		<cus:updateCustomerRequest>                                                                                                                                                       ' + CRLF
	_sRet += '			<cli:customer>                                                                                                                                                                ' + CRLF
	_sRet += '				<cli:documentNr>'+_sCGC+'</cli:documentNr>                                                                                                                           	  ' + CRLF
	_sRet += '			</cli:customer>                                                                                                                                                               ' + CRLF
	_sRet += '			<cus:status>'+_sStatus+'</cus:status>                                                                                                                                         ' + CRLF
	_sRet += '		</cus:updateCustomerRequest>                                                                                                                                                      ' + CRLF
	_sRet += '	</soapenv:Body>                                                                                                                                                                       ' + CRLF
	_sRet += '</soapenv:Envelope>                                                                                                                                                                     ' + CRLF

Return _sRet

Static Function VldRetorno(_oXmlRet)
	Local _lRet := .F.
	Local _sLog := ""
	Local _oXml as Object

	_oXml := _oXmlRet:_Soapenv_Envelope:_Soapenv_Body:_UpdateCustomerResponse

	_sResposta := _oXml:_Status:Text

	If UPPER(_sResposta) == "OK"
		_lRet := .T.
	Else
		_sLog := "	Erro no Retorno: " + _sResposta
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	EndIf

Return _lRet

Static Function AtuStatCli(_sFilial, _sCodCli, _sLojaCli,_sStatus)

	DbSelectArea("PA1")
	DbSetOrder(1)
	DbSeek(_sFilial + _sCodCli + _sLojaCli)
	If Found()
		Reclock("PA1",.F.)
		PA1->PA1_STATOK := _sStatus
		MsUnlock()
	EndIf

	PA1->(DbCloseArea())

Return

Static Function CancPed(_sCodCli, _sLojaCli,_sStatus)
	Local _sQuery := ""
	
	_sQuery := " SELECT *                            " + CRLF
	_sQuery += "   FROM "+RetSqlName("SC5")+" SC5    " + CRLF
	_sQuery += "  WHERE "+RetSqlCond("SC5")+"      " + CRLF
	_sQuery += "    AND C5_CLIENTE = '"+_sCodCli+"'  " + CRLF
	_sQuery += "    AND C5_LOJACLI = '"+_sLojaCli+"' " + CRLF
	_sQuery += "    AND C5_B2BPDID <> ''			 " + CRLF //Pedidos de origem do B2B
	_sQuery += "    AND C5_B2BPAY <> 'AP'     		 " + CRLF //Pedidos com pagamento confirmado não serão encerrados
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), "_SC5",.F.,.F.)

	While !_SC5->(EOF())
		DbSelectArea('SC9')
		SC9->(DbSetOrder(1)) //C9_FILIAL + C9_PEDIDO + C9_ITEM
		SC9->(DbGoTop())

		DbSelectArea("SC6")
		DbSetorder(1)
		DbSeek(xFilial("SC6")+_SC5->C5_NUM)
		While !SC6->(EOF()) .And. SC6->C6_FILIAL == _SC5->C5_FILIAL .And. SC6->C6_NUM == _SC5->C5_NUM
			
			//Posiciona na liberação do item do pedido e estorna a liberação
			SC9->(DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM))
            While  (!SC9->(Eof())) .AND. SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM) == xFilial('SC9')+SC6->(C6_NUM+C6_ITEM)
                SC9->(a460Estorna(.T.))
                SC9->(DbSkip())
            EndDo
			
			Reclock("SC6",.F.)
				SC6->C6_BLQ := "R"
			MsUnlock()
			//MaResDoFat() //Elimina Residuo (ESTA ROTINA NÃO FUNCIONOU
			SC6->(DbSkip())
		End
		SC6->(DbCloseArea())
		SC9->(DbCloseArea())

		DbSelectArea("SC5")
		DbGoTo(_SC5->R_E_C_N_O_)
		
		Reclock("SC5",.F.)
			SC5->C5_NOTA := "XXXXXXXXX" 
			SC5->C5_B2BSTAT := _sStatus
		MsUnlock()

		//Chama rotina de Tracking
		U_DWPB2B08(SC5->C5_NUM)
		
		_SC5->(DbSkip())

	End
	_SC5->(DbCloseArea())

Return

