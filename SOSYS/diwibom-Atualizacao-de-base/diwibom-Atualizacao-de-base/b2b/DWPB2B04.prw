#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B04()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  05/05/2020                                                   								|
| Desc:  Rotina de integração de ESTOQUE enviada ao B2B da Unilever (Infracommerce)					|
|					    																			|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B04()
	Local _lOk        := .F.
	Local _lEnvia     := .F.
	Local _sMsg    	:= ""
	Local _sLog 	   := ""
	Local _sRecno 	   := ""
	Local _sSubGrp    := ""
	Local _sQuery	   := ""
	Local _sCodBar    := ""
	Local _nUltSld    := 0
	Local _nSldDisp   := 0
	Local _oXmlResp   as Object	
	Local _nPEnvEstq  := ""
	Local _nPVarEstq  := ""
	Local _aHeadRest := {}
	
	Local lDebug     := .T. 
	//Private _sLocalPath := "\Log_Integracao_B2B\B2B_Estoque.log"

	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Estoque.log"
	//Private _sArqLog := "TESTE_DWT_ESTOQUE.log" //mARCHI - pARA DEBUG

	Private cError := ""
	Private cWarning := ""
	
	If !Used()
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf
	
	lDebug      := SuperGetMV( "DW_DEBUGB2B", .F., .F. )

	_nPEnvEstq  := SuperGetMV("DW_B2BPSLD")
	_nPVarEstq  := SuperGetMV("DW_B2BPVAR")
	
	_EstDes  := SuperGetMV("DW_B2BESTD")

    _sLog := ">>> INICIO Integração de Estoque..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
 
	_sQuery := " SELECT (B2_QATU - B2_QPEDVEN) SALDO         " + _sEnter
	_sQuery += "      , B1_CODBAR                            " + _sEnter
	_sQuery += "      , B1_QE	                             " + _sEnter
	_sQuery += "      , B2_B2BUSLD                           " + _sEnter
	_sQuery += "      , SB2.R_E_C_N_O_  RECNO                " + _sEnter
	_sQuery += "      , B1_COD                               " + _sEnter
	_sQuery += "      , B1_SUBGPO                            " + _sEnter
	//_sQuery += "      , B1_SUBGPO                            " + _sEnter
	_sQuery += "      , B1_DESC                              " + _sEnter
	_sQuery += "   FROM "+RetSqlName("SB1")+" SB1            " + _sEnter
	_sQuery += "      , "+RetSqlName("SB2")+" SB2            " + _sEnter
	_sQuery += "  WHERE "+RetSqlCond("SB1")+"                " + _sEnter
	_sQuery += "    AND "+RetSqlCond("SB2")+"                " + _sEnter
	_sQuery += "    AND B2_COD = B1_COD 					 " + _sEnter
	_sQuery += "    AND B1_LOCPAD = B2_LOCAL				 " + _sEnter
	_sQuery += "    AND B1_MSBLQL <> '1' 					 " + _sEnter
	_sQuery += "    AND B1_TIPO = 'PA'						 " + _sEnter
	_sQuery += "    AND (B2_QATU - B2_QPEDVEN)<> B2_B2BUSLD  " + _sEnter
	_sQuery += "    AND B1_CODBAR <> ''						 " + _sEnter
	_sQuery += "    AND B1_GRUPO <> '0004'						 " + _sEnter //20211114 - Marchi - Desconsiderar grupo 004 - Seca no envio para o B2B, cfe solicitado por Diogo
	_sQuery += "    AND B1_COD NOT IN (" + _EstDes + ")" + _sEnter
    //_sQuery += "    AND B1_CODBAR IN ('67279427','7891150076136')	 " + _sEnter
	//_sQuery += "    ANd B2_COD IN ( '67279427', '67808754' ) "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_SLD',.F.,.F.)
	
//	_sLog := "	SQL ===>>> " + _sQuery
	U_GravaLog(_sLocalPath,"SQL_B2B_Estoque.log",_sLog)
	//Monta o Cabeçalho Rest
	_aHeadRest := _Header()
	
	While !SQL_SLD->(EOF())
		
		If Empty(SQL_SLD->B1_QE)
			_sLog := "	ERRO ===>>> Item sem Qtde. Embalagem informada: EAN " + SQL_SLD->B1_CODBAR
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		Else

			_sSubGrp  := SQL_SLD->B1_SUBGPO
			_sCodProd := SQL_SLD->B1_COD
			_sDescProd := SQL_SLD->B1_DESC

			//20210804 - Marchi - Ajuste na política de preço para enviar preços do B&J com código de barras corretos
      	    //		              Adicionada regra de que se o produto possui qtd. Embalagem = 1, enviar apens o código de barras sem o sufixo
			// DWT Luciano - 20230719
			// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo			
			/*
			If _sSubGrp  $ "57|58|59" //Subgrupo Ben&Jerry's
				_sCodBar  := Posicione("SB5", 1, xFilial("SB5")+_sCodProd,"B5_2CODBAR")
				_sCodBar  := SemZeroEsq(_sCodBar)
				_sCodBar  := Alltrim(_sCodBar) + Iif(SQL_SLD->B1_QE <= 1,"","C" + ALLTRIM(cValToChar(SQL_SLD->B1_QE)))
			Else
				_sCodBar  := SemZeroEsq(ALLTRIM(SQL_SLD->B1_CODBAR))
				_sCodBar  := Alltrim(_sCodBar) + Iif(SQL_SLD->B1_QE <= 1,"","C" + ALLTRIM(cValToChar(SQL_SLD->B1_QE)))
			EndIf
			*/

			// DWT Luciano - 20230719
			// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo
			_sCodBar  := Posicione("SB5", 1, xFilial("SB5")+_sCodProd,"B5_2CODBAR")
			If Empty( AllTrim( _sCodBar ) )
			
				_sCodBar  := (ALLTRIM(SQL_SLD->B1_CODBAR))
			EndIF
			_sCodBar  := SemZeroEsq(_sCodBar)
			_sCodBar  := Alltrim(_sCodBar) + Iif(SQL_SLD->B1_QE <= 1,"","C" + ALLTRIM(cValToChar(SQL_SLD->B1_QE)))

			_nUltSld  := SQL_SLD->B2_B2BUSLD
			_nSldDisp := SQL_SLD->SALDO
			_sRecno   := SQL_SLD->RECNO
						
			_nQtdEstq := NoRound(_nSldDisp * (_nPEnvEstq / 100),0)
			
			if _nQtdEstq < 0
				_nQtdEstq := 0
			endif

			// -- DWT Luciano 20230103
			   // - Em alinhemtno com o Diogo
			//20230207 - Diogo mandou enviar todos casos.
			//If alltrim(_sCodProd) $ "68930617"
			//	_nQtdEstq := 0
			//EndIf
			
			_lEnvia := .F.
			_lEnvia := VldEnvio(_nQtdEstq,_nUltSld, _nPVarEstq)
			If _lEnvia				
				_sMsg := ' <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:stoc="http://www.accurate.com/acec/StockServices" xmlns:stoc1="http://www.accurate.com/acec/Stock">'// + _sEnter
				_sMsg += '    <soapenv:Header/>                                                                                                                                                                 '// + _sEnter
				_sMsg += '    <soapenv:Body>                                                                                                                                                                    '// + _sEnter
				_sMsg += '       <stoc:setStockRequest>                                                                                                                                                         '// + _sEnter
				_sMsg += '          <stoc:stockList>   
				_sMsg += '             <stoc:Stock>                                                                                                                                                             '// + _sEnter
				_sMsg += '                <stoc1:skuId>'+_sCodBar+'</stoc1:skuId>                                                                                                                             ' //+ _sEnter
				_sMsg += '                <stoc1:quantity>'+cValToChar(_nQtdEstq)+'</stoc1:quantity>                                                                                                            ' //+ _sEnter
				_sMsg += '                <stoc1:stockTypeSourceName>controlUnitQuantity</stoc1:stockTypeSourceName>                                                                                            ' //+ _sEnter
				_sMsg += '             </stoc:Stock> 
				_sMsg += '          </stoc:stockList>                                                                                                                                                           ' //+ _sEnter
				_sMsg += '       </stoc:setStockRequest>                                                                                                                                                        ' //+ _sEnter
				_sMsg += '    </soapenv:Body>                                                                                                                                                                   ' //+ _sEnter
				_sMsg += ' </soapenv:Envelope>      
				
				If !lDebug
				
					_aRetPost := apiPOST(_aHeadRest,_sMsg)
				
					_lOkPost := _aRetPost[1]
				
					If _lOkPost
						Conout("POST enviado com sucesso.")
						_oXmlResp := XmlParser( _aRetPost[2], "_", @cError, @cWarning )
						If (_oXmlResp == NIL )
							_sLog := "	Falha ao gerar Objeto XML Response : "+cError+" / "+cWarning+" " + _sEnter
							_sLog += "	Erro Código EAN:  " +  _sCodBar + "Qtd.: "+ cValToChar(_nQtdEstq)
							U_GravaLog(_sLocalPath,_sArqLog,_sLog)
							
							Loop
						Endif
						_lOk := VldRetorno(_oXmlResp)
		
						If _lOk
							
							//_sLog := "Sucesso POST ==> Código ERP: "+_sCodProd+" | Código EAN:  " + _sCodBar + "Qtd.: "+ cValToChar(_nQtdEstq)
							_sLog := "Sucesso POST ==> Código ERP: "+ALLTRIM(_sCodProd)+" - "+PADR(Alltrim(_sDescProd),35)+" | Código EAN:  " + PADR(Alltrim(_sCodBar),16) + " | Qtd.: "+ cValToChar(_nQtdEstq)
							U_GravaLog(_sLocalPath,_sArqLog,_sLog)
							AtuUltSld(_sRecno,_nQtdEstq)
						EndIf
					Else
						_sErro := _aRetPost[2]
						_sLog := "	Erro envio POST Código EAN:  " + _sCodBar + "Qtd.: "+ cValToChar(_nQtdEstq) + _sEnter
						_sLog += "Erro ==> "+_sErro
						U_GravaLog(_sLocalPath,_sArqLog,_sLog)
					EndIf
				EndIf
			EndIf
		EndIf		
		SQL_SLD->(DbSkip())		
	End		   
	SQL_SLD->(dbCloseArea())
	
	_sLog := ">>> FIM Integração de Estoque..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
	RESET ENVIRONMENT
Return

Static Function _Header()
	Local _aHeadRest := {}
    Local _sUser  := ""
    Local _sPsw := ""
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
	        
    _oRestClient := FWRest():New(_sUrlGET)
    _oRestClient:setPath("/stock")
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


Static Function VldEnvio(_nQtdEstq,_nUltSld, _nPVarEstq)
	Local _lRet := .F.	
	
	_nVarSld := ABS(((_nQtdEstq/Iif(_nUltSld == 0,1,_nUltSld))-1) * 100) //Cálculo do percentual de variação
	
	If _nVarSld >= _nPVarEstq
		_lRet := .T.
	EndIf
	
Return _lRet

Static Function VldRetorno(_oXmlRet)
	Local _lRet := .F.
	Local _sLog := ""
	Local _oXml as Object
	
	_oXml := _oXmlRet:_Env_Envelope:_Env_Body:_setStockResponse
	
	_sResposta := _oXml:_Result:Text	
	
	If UPPER(_sResposta) == "SUCESSO"
		_lRet := .T.
	Else
		_sLog := "	Erro no Retorno: " + _sResposta
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
	EndIf

Return _lRet


Static Function  AtuUltSld(_sId,_nQtd)
	
	DbSelectArea("SB2")
	DbGoTo(_sId)
	
	Reclock("SB2",.F.)	
		SB2->B2_B2BUSLD := _nQtd
		SB2->B2_B2BDTSL := Date()
	MsUnlock("SB2")
	
	SB2->(DbCloseArea())
	
Return

//20210806 - Marchi - Função para retirar os zeros à esquerda dos códigos de barras
Static Function SemZeroEsq(_sCodBar)
	_sCodBar := Val(_sCodBar)
	_sCodBar := CValToChar(_sCodBar)
Return _sCodBar
