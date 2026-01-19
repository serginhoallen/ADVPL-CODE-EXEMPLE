#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B05()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  14/08/2020                                                   								|
| Desc:  Rotina de integração de PREÇOS enviada ao B2B da Unilever (Infracommerce)					|
|					    																			|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B05()
	Local _sQuery    := ""
	Local _sTabPreco := ""
	Local _sCodEAN 	 := ""
	Local _nPrcBase  := 0
	Local _sXmlEnv   := ""
	Local _sTpTab    := ""
	Local _lOkPost   := .F.
	Local _aProdEnv  := {}
	local _aCorpo := {}
	Local _aXmlEnv := {}
	Local _aCorpoEnv := {}
	Local _nX := 0
	Local _nJ := 0
	
	//Private _sLocalPath := "\Log_Integracao_B2B\B2B_Preco.log"

	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Preco.log"

	Private cError := ""
	Private cWarning := ""
	
	If !Used()
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf
	
	_sLog := ">>> INICIO Integração de Precos..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
	_sTabPreco := SuperGetMV("DW_B2BTBPR")
	
	//_sXmlEnv += MontaCabec()

	_sQuery := " SELECT B1_COD,B1_CODBAR,B1_QE, DA1_PRCVEN,DA0_BOLFAT,DA1_CODTAB, DA1.R_E_C_N_O_ RECNO " + _sEnter 
	_sQuery += "   FROM "+RetSqlName("DA1")+" DA1 " + _sEnter
	_sQuery += "      , "+RetSqlName("SB1")+" SB1 " + _sEnter
	_sQuery += "      , "+RetSqlName("SB2")+" SB2 " + _sEnter
	_sQuery += "      , "+RetSqlName("DA0")+" DA0 " + _sEnter
	_sQuery += "  WHERE "+RetSqlCond("SB1")+"     " + _sEnter
	_sQuery += "    AND "+RetSqlCond("SB2")+" 	  " + _sEnter
	_sQuery += "    AND "+RetSqlCond("DA1")+" 	  " + _sEnter
	_sQuery += "    AND "+RetSqlCond("DA0")+" 	  " + _sEnter
	_sQuery += "    AND DA1_CODTAB = DA0_CODTAB   " + _sEnter
	_sQuery += "    AND B1_COD = DA1_CODPRO  	  " + _sEnter
	_sQuery += "    AND B2_COD = B1_COD 	 	  " + _sEnter
	_sQuery += "    AND B1_LOCPAD = B2_LOCAL	  " + _sEnter		
	_sQuery += "    AND B1_MSBLQL <> '1' 		  " + _sEnter
	_sQuery += "    AND B1_TIPO = 'PA'	  		  " + _sEnter
//	_sQuery += "    AND B2_B2BUSLD > 0     		  " + _sEnter
	_sQuery += "    AND DA1_PRCVEN <> DA1_B2BPRC  " + _sEnter
	_sQuery += "    AND DA1_CODTAB IN ("+_sTabPreco+")" + _sEnter 
//	_sQuery += "    AND B1_CODBAR IN  ('7891075010130','7891075010161','7891075403215','7891075081215','7891150055957')" + _sEnter
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_TABPRC',.F.,.F.)
	
	While !SQL_TABPRC->(EOF())
	
		If Empty(SQL_TABPRC->B1_QE) .Or. Empty(SQL_TABPRC->B1_CODBAR)
			_sLog := "	ERRO ===>>> Item sem Qtde. Embalagem ou Cód. Barras informado(s). Código: " + SQL_TABPRC->B1_COD
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
			//loop
		Else
		
			_sCodEAN  := ALLTRIM(SQL_TABPRC->B1_CODBAR)  + "C" + ALLTRIM(cValToChar(SQL_TABPRC->B1_QE))

			// DWT Luciano - 20230719
			// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo
			_sCodEAN  := Posicione( "SB5", 1, xFilial("SB5") + AllTrim(SQL_TABPRC->B1_COD), "B5_2CODBAR" )
			If Empty( AllTrim( _sCodEAN ) )
			
				_sCodEAN  := ALLTRIM(SQL_TABPRC->B1_CODBAR)  + "C" + ALLTRIM(cValToChar(SQL_TABPRC->B1_QE))
			EndIF

			_nPrcBase := SQL_TABPRC->DA1_PRCVEN
			_sTpTab   := ALLTRIM(UPPER(SQL_TABPRC->DA0_BOLFAT))
			
			if Empty(_sTpTab)
				_sLog := "	ERRO ===>>> Tabela de Preço sem indicador de Tipo de Tabela: Tabela " + SQL_TABPRC->DA1_CODTAB
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				
				//Loop
			else
				
				aADD (_aProdEnv,{SQL_TABPRC->RECNO,_nPrcBase})
				
				_aXmlEnv := MontaCorpo(_sCodEAN, _nPrcBase,_sTpTab)
				
				For _nY := 1 to Len(_aXmlEnv)
					aAdd(_aCorpo,_aXmlEnv[_nY])
				Next
				
				If len(_aCorpo) > 40 
					aadd(_aCorpoEnv, aClone(_aCorpo))
					_aCorpo := {}
				EndIf
			endif
		EndIf
		
		SQL_TABPRC->(dbSkip())
	End
	
	//Monta o Cabeçalho Rest
	_aHeadRest := _Header()
	
	For _nX := 1 to Len (_aCorpoEnv)
	
		_sXmlEnv := MontaCabec()
		
		For _nJ := 1 to Len(_aCorpoEnv[_nX])
		
			_sXmlEnv += _aCorpoEnv[_nX][_nJ]
		
		Next _nJ
		
		_sXmlEnv += MontaRodap()
		
		//MemoWrite("C:\temp\XMLB2B"+cValTochar(_nX)+".txt",_sXmlEnv)
			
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
				_sLog := "Sucesso POST Preços"
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				AtuUltPrc(_aProdEnv)
			EndIf
		Else
			_sErro := _aRetPost[2]
			_sLog := "	Erro envio POST Preços " + _sEnter
			_sLog += "Erro ==> "+_sErro
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		EndIf
		
	Next _nX	
	
	_sLog := ">>> FIM Integração de Precos..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
	RESET ENVIRONMENT
Return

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
	Local _sUrlGET := "https://hub.infracommerce.com.br/b2b"
	Local _oRestClient as Object
	Local _sPutErro := ""
	Local _sRetorno := ""
	        
    _oRestClient := FWRest():New(_sUrlGET)
    _oRestClient:setPath("/price")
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

Static Function MontaCabec()
	Local _sRet := ""
		
	_sRet := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:br="br.com.accurate.acpr.priceservices">  ' + _sEnter
	_sRet += '   <soapenv:Header/>                                                                                                        ' + _sEnter
	_sRet += '   <soapenv:Body>                                                                                                           ' + _sEnter
	_sRet += '      <br:integrateProductPriceFromSku>                                                                                     ' + _sEnter
	_sRet += '         <sku_list>    
	
Return _sRet

Static Function MontaCorpo(_sEAN, _nVlrBase, _sTpTab)
	Local _sRet := ""
	Local _nX := 0
	Local _aTpPreco := {}
	Local _aLinha := {}
	
	_aTpPreco := ConvTpPrc(_sTpTab)	
	
	For _nX := 1 to Len(_aTpPreco)
		_sRet := '<sku>                                    				' + _sEnter
		_sRet += '	<skuId>'+_sEAN+'</skuId>     								' + _sEnter
		_sRet += '	<productPriceList>                     				' + _sEnter
		_sRet += '		<productPrice>                     					' + _sEnter
		_sRet += '			<priceValue>'+cValToChar(_nVlrBase)+'</priceValue> ' + _sEnter
		_sRet += '			<priceTp>'+_aTpPreco[_nX]+'</priceTp>        		' + _sEnter
		_sRet += '		</productPrice>                    							' + _sEnter
		_sRet += '	</productPriceList>                    						' + _sEnter
		_sRet += '</sku> 								   									' + _sEnter
		
		aAdd(_aLinha,_sRet)
	
	Next
	
Return _aLinha


Static Function MontaRodap()
	Local _sRet := ""
	
	_sRet := "         </sku_list>                      " + _sEnter
	_sRet += "      </br:integrateProductPriceFromSku>  " + _sEnter
	_sRet += "   </soapenv:Body>                        " + _sEnter
	_sRet += "</soapenv:Envelope>                       " + _sEnter

Return _sRet

Static Function VldRetorno(_oXmlRet)
	Local _lRet := .F.
	Local _sLog := ""
	Local _oXml as Object
	
	if AttIsMemberOf(_oXmlRet:_Soap_env_Envelope:_soap_env_body:_SOAP_ENV_FAULT,"_FAULTSTRING")
	    _oXml := _oXmlRet:_Soap_env_Envelope:_soap_env_body:_SOAP_ENV_FAULT:_FAULTSTRING
		_sResposta := _oXml:Text	
	endif 
	
	if AttIsMemberOf(_oXmlRet,"_S_Envelope")
	    IF AttIsMemberOf(_oXmlRet:_S_Envelope,"_S_Body") 
	        _oXml := _oXmlRet:_S_Envelope:_S_Body:_NS2_integrateProductPriceFromSkuResponse
	    endif
		_sResposta := _oXml:_Result:Text	
	endif

	
	
	If UPPER(_sResposta) == "OK"
		_lRet := .T.
	Else
		_sLog := "	Erro no Retorno: " + _sResposta
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
	EndIf

Return _lRet


Static Function  AtuUltPrc(_aProdEnv)
	Local _nX := 0
	DbSelectArea("DA1")
	For _nX := 1 to Len (_aProdEnv)
		DbGoTo(_aProdEnv[_nX][1])		
		Reclock("DA1",.F.)	
			DA1->DA1_B2BPRC := _aProdEnv[_nX][2]
			DA1->DA1_DTPRC  := Date()
		MsUnlock("DA1")
	Next
	DA1->(DbCloseArea())
	
Return

Static Function ConvTpPrc(_sTpTab)
	Local _aRet := {} 
	
	Do Case
		Case _sTpTab == "AV"
			_aRet := {"DFL"}
			//_aRet := {"DFL","CRL-7","CRL-14"} //1 tabela de preço para os 3 tipos de pagamentos
		Case _sTpTab == "7D"
			_sRet := {"CRL-7"}
		Case _sTpTab == "14D"
			_sRet := {"CRL-14"}
		Case _sTpTab == "21D"
			_aRet := {"CRL-21"}
		Case _sTpTab == "28D"
			_aRet := {"CRL-28"}
		Otherwise
			_aRet := {"ERRO"}
	EndCase
	
Return _aRet
