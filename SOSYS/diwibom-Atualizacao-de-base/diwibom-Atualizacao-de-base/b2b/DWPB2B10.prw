#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13) + CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B10()                                                      							 |
| Autor: Valmor Marchi                                              								 |
| Data:  19/04/2021                                                  								 |
| Desc:  Rotina de integração de POLITICAS DE PREÇO enviada ao B2B da Unilever (Infracommerce)		 |
|					    																			 |
| Alterações .:  /                                                            						 |
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B10(_sCodCli, EnvSoTbDf) //20210826 - Marchi - Melhoria para atualização automática da tabela de preços no B2B
	Local _sLog 	  := ""
	Local _sQuery	  := ""
	Local _aHeadRest := {}
	Local _aRetPost := {}
	Local _aAreaPolP := GetArea()
	Local _lMenu := .F.
	Local _sTbPrcDef := ""
	Local _sCondPgDf := ""
	Local _aCondPag := {}
	
	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Politica_Preco.log"

	Private cError := ""
	Private cWarning := ""

	Default EnvSoTbDf := .T. //20210826 - Marchi - Melhoria para atualização automática da tabela de preços no B2B
	
	//Para efeito de testes:
	//_sCodCli := "020553"
	_sCodCli := ""

	If Select("SX2") <> 0
		_lMenu := .t.
	Endif

	If !_lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	Endif
	
	 _sLog := ">>> INICIO Integração de Políticas de Preço..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

	_sTbPrcDef := SuperGetMV("DW_B2BTBDF")
	_sCondPgDf := SuperGetMV("DW_B2BCPDF")

	//Faz a requisição do Token
	_aRetToken := SolicToken()

	If _aRetToken[1]	

		_oJson := JSonObject():New()
      _sErroJson := _oJson:FromJson(_aRetToken[2])
        
		If !Empty(_sErroJson)
			_sLog := "Erro na Montagem do Json => "+_sErroJson
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		Else
			_sToken := _oJson:GetJsonObject('access_token')

			//Monta o Cabeçalho Rest
			_aHeadRest := _Header(_sToken)
			
			// Busca os clientes que são cadastrados no B2B para enviar a política de preço
			_sQuery := " SELECT A1_CGC           " +_sEnter
			_sQuery += "      , A1_TABELA        " +_sEnter
			_sQuery += "      , A1_COND          " +_sEnter
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1 " +_sEnter
			_sQuery += "  WHERE "+RetSqlCond("SA1")+" " +_sEnter
			//_sQuery += "    AND A1_NATJUR = 'B2B'  " +_sEnter
			_sQuery += "    AND A1_B2B = '1'  " +_sEnter
			//_sQuery += "    AND A1_MSBLQL <> '1'  " +_sEnter
			If !Empty(_sCodCli)
				_sQuery += "    AND A1_COD  = '"+_sCodCli+"'  " +_sEnter
			Else
				_sQuery += " UNION           " +_sEnter   
		
				_sQuery += "SELECT 'DEFAULT' AS A1_CGC, '"+_sTbPrcDef+"' AS A1_TABELA, '"+_sCondPgDf+"' AS A1_COND" +_sEnter

			EndIf

			If EnvSoTbDf //20210826 - Marchi - Melhoria para atualização automática da tabela de preços no B2B
				_sQuery := "SELECT 'DEFAULT' AS A1_CGC, '"+_sTbPrcDef+"' AS A1_TABELA, '"+_sCondPgDf+"' AS A1_COND" +_sEnter
			EndIf
			_sQuery += " ORDER BY A1_CGC "
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_TBPRC',.F.,.F.)

			While !SQL_TBPRC->(EOF())
			
				_sJsonPost := MontaCabec(SQL_TBPRC->A1_CGC, SQL_TBPRC->A1_TABELA)

				_aCondPag := RetCondPag(SQL_TBPRC->A1_COND)

				_sJsonPost += MontaPolit(SQL_TBPRC->A1_TABELA,_aCondPag)

				_sJsonPost += MontaCondP(SQL_TBPRC->A1_COND)

				_sJsonPost += "}}"

				U_GravaLog(_sLocalPath,"B2B_JSON_POST_"+SQL_TBPRC->A1_CGC+".log",_sJsonPost)

				_aRetPost := apiPOST(_aHeadRest,_sJsonPost, SQL_TBPRC->A1_CGC)

				_lOkPost := _aRetPost[1]
				_sRetorno := _aRetPost[2]

				/*	
				_lOkPost := .T.
				_sRetorno := '{"success": true}'
				*/

				If _lOkPost
					_sLog := "POST Enviado com SUCESSO"
					U_GravaLog(_sLocalPath,_sArqLog,_sLog)

					_aOkRet := VldRetorno(_sRetorno)

					If _aOkRet[01]
						_sLog := "Retorno recebido com >> SUCESSO << "+ _aOkRet[02]
						U_GravaLog(_sLocalPath,_sArqLog,_sLog)
					Else
						_sLog := "Retorno recebido com *** ERRO *** ==> " + _aOkRet[02]
						U_GravaLog(_sLocalPath,_sArqLog,_sLog)
					Endif

				Else
					_sLog := "	Erro envio POST. "
					_sLog += "Erro ==> "+_sRetorno
					U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				EndIf			
				
				SQL_TBPRC->(dbSkip())
			End
			SQL_TBPRC->(DbCloseArea())

		EndIf
	Else
		_sLog := "****  Erro ao requisitar Token de Acesso --> "+_aRetToken[2]
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
	EndIf

	_sLog := ">>> FIM Integração Politicas de Preço..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)	

	If !_lMenu
		RESET ENVIRONMENT
	Endif

	RestArea(_aAreaPolP)

Return

Static Function SolicToken()
	Local _sUser  := ""
   Local  _sPsw  := ""
	Local _sUrlGET := ""
	Local _oRestClient as Object
	Local _sPutErro := ""
	Local _sRetorno := ""
	Local _aHeadRest := {}
	
	_sUser := "diwibom-compragora"//"unilever-diwibom"//Alltrim(SuperGetMV("DW_B2BUSER"))
   _sPsw  := "7u5G6L6ZfhTi"//"JDHZh6unpT"//Alltrim(SuperGetMV("DW_B2BPSW"))
	_sUrlGET := "https://hub.infracommerce.com.br/ifc-content-api"//"https://middlewareb2b-hom.ifcshop.com.br" 
	_sParam := "client_id=clientapp&client_secret=123456&grant_type=password&scope=readwrite&username="+_sUser+"&password="+_sPsw//"username="+_sUser+"&password="+_sPsw
	AADD(_aHeadRest,"Content-Type:application/json" ) 

	//"https://hub.infracommerce.com.br/ifc-content-api/oauth/token/?client_id=clientapp&client_secret=123456&grant_type=password&scope=readwrite&username=diwibom-compragora&password=7u5G6L6ZfhTi"

   _oRestClient := FWRest():New(_sUrlGET)
   _oRestClient:setPath("/oauth/token/")
	If _oRestClient:Get(_aHeadRest,_sParam)
       _sRetorno := _oRestClient:GetResult()
       _aOKGet := {.T.,_sRetorno}  
   Else
       _sPutErro := _oRestClient:GetLastError()
       _aOKGet := {.F.,_sPutErro}       	
   EndIf

Return _aOKGet


Static Function _Header(_sToken)
	Local _aHeadRest := {}

    aAdd(_aHeadRest, "Authorization: Bearer "+_sToken)
    aAdd(_aHeadRest, "Content-Type: application/json") 
    
Return _aHeadRest

Static Function apiPOST (_aHeadRest,_sJsonPost, _sCGC)
	Local _sUrlPOST := "https://hub.infracommerce.com.br/ifc-price-policy-api"//"https://middlewareb2b-hom.ifcshop.com.br"
	Local _oRestClient as Object
	Local _sPutErro := ""
	Local _sRetorno := ""
	Local _sLog := ""
	        
   _oRestClient := FWRest():New(_sUrlPOST)
   _oRestClient:setPath("/v2/prices/policies")
   _oRestClient:SetPostparams(_sJsonPost)

	_sLog := "Enviando política de preço ==> " + _sCGC
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

   If _oRestClient:Post(_aHeadRest)	
      _sRetorno := { .T., _oRestClient:GetResult()}
   Else
    	_sPutErro += _oRestClient:GetLastError() + CRLF
    	_sPutErro += "Descriçao do Erro => " + If(Empty(_oRestClient:GetResult()),_oRestClient:GetLastError(),_oRestClient:GetResult())  + CRLF
 //   	_sPutErro += "teste"
    	_sRetorno := { .F., _sPutErro}   	
   EndIf

Return _sRetorno

Static Function MontaCabec(_sCGC, _sTabela)
	Local _sCabec := ""
	
	_sCabec += '{' + _sEnter
	_sCabec += '	"id": "'+Alltrim(_sCGC)+'_'+Alltrim(_sTabela)+'_'+DTOS(DATE())+'",' +_sEnter
	_sCabec += '	"criteria": [{' +_sEnter
	_sCabec += '		"customerDocumentList": [' +_sEnter
	If _sCGC != "DEFAULT"
		_sCabec += '				"'+_sCGC+'"' +_sEnter
	EndIf
	_sCabec += '		]' +_sEnter
	_sCabec += '	}]' +_sEnter
	

Return _sCabec

Static Function MontaPolit(_sCodTab, _aCondPag)
	Local _sPolitica := ""
	Local _sSkuId := ""
	Local _sCodBar := ""
	lOCAL _sLog := ""
	Local _nQtdEmb := 0
	Local _sQuery := ""
	Local _nX := 0
	Local _sSubGrp := ""

	Default _aCondPag := {}

	_sPolitica := '	, "policy": {'  +_sEnter
	_sPolitica += '		"customPriceList": [' +_sEnter

	_sQuery += "SELECT DA1_CODPRO                                                 "
	_sQuery += "     , DA1_DATVIG                                                 "
	_sQuery += "     , DA1_PRCVEN                                                 "
	_sQuery += "  FROM DA1010 DA1                                                 "
	_sQuery += "  WHERE D_E_L_E_T_ = ''                                           "
	_sQuery += "   AND DA1_CODTAB = '"+_sCodTab+"'                                "
	_sQuery += "   AND DA1_ATIVO = '1'                                            "
//	_sQuery += "   AND DA1_CODPRO = '015029'                                    "
	_sQuery += "   GROUP BY DA1_CODPRO,DA1_DATVIG,DA1_PRCVEN,DA1_ATIVO,DA1_CODTAB "
	_sQuery += "   HAVING DA1_DATVIG = (SELECT MAX(A.DA1_DATVIG)                  "
	_sQuery += "                          FROM DA1010 A                           "
	_sQuery += "                         WHERE A.D_E_L_E_T_ = ''                  "
	_sQuery += "						   AND A.DA1_ATIVO  = DA1.DA1_ATIVO       "
	_sQuery += "                           AND A.DA1_CODTAB = DA1.DA1_CODTAB      "
	_sQuery += "                           AND A.DA1_CODPRO = DA1.DA1_CODPRO)     "
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_POL',.F.,.F.)

	While !SQL_POL->(EOF())

		_sCodBar := Alltrim(Posicione("SB1",1,XFilial("SB1")+SQL_POL->DA1_CODPRO, "B1_CODBAR"))
		_nQtdEmb := Posicione("SB1",1,XFilial("SB1")+SQL_POL->DA1_CODPRO, "B1_QE")
		_sSubGrp := Posicione("SB1",1,XFilial("SB1")+SQL_POL->DA1_CODPRO, "B1_SUBGPO")

		If Empty(Alltrim(_sCodBar)) .Or. _nQtdEmb = 0
			_sLog := "Produto "+Alltrim(SQL_POL->DA1_CODPRO)+" não possui cód. barras ou qtde de embalagem cadastrada. Não será enviado ao B2B"
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				SQL_POL->(DbSkip())
				Loop
		EndIf
		
		//20210804 - Marchi - Ajuste na política de preço para enviar preços do B&J com código de barras corretos
        //	                  Adicionada regra de que se o produto possui qtd. Embalagem = 1, enviar apens o código de barras sem o sufixo
		// DWT Luciano - 20230719
		// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo		
		/*
		If _sSubGrp  $ "57|58|59" //Subgrupo Ben&Jerry's
			_sCodBar  := Posicione("SB5", 1, xFilial("SB5")+SQL_POL->DA1_CODPRO,"B5_2CODBAR")
			_sCodBar  := SemZeroEsq(_sCodBar)
			_sSkuId   := Alltrim(_sCodBar) + Iif(_nQtdEmb = 1 ,"","C" + ALLTRIM(cValToChar(_nQtdEmb)))
			//U_GravaLog(_sLocalPath,"B2B_CODBAR_BENJERRY_"+SQL_TBPRC->A1_CGC+".log",_sSkuId+ " - "+SQL_POL->DA1_CODPRO)
		Else
			_sCodBar  := SemZeroEsq(_sCodBar)
			_sSkuId :=	ALLTRIM(_sCodBar)  + Iif(_nQtdEmb = 1 ,"","C" + ALLTRIM(cValToChar(_nQtdEmb)))
		Endif
		*/
		
		// DWT Luciano - 20230719
		// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo
		_sCodBar  := Posicione("SB5", 1, xFilial("SB5")+SQL_POL->DA1_CODPRO,"B5_2CODBAR")
		If Empty( AllTrim( _sCodBar ) )
		
			_sCodBar  := SemZeroEsq(_sCodBar)
		EndIF
		_sCodBar  := SemZeroEsq(_sCodBar)
		_sSkuId   := Alltrim(_sCodBar) + Iif(_nQtdEmb = 1 ,"","C" + ALLTRIM(cValToChar(_nQtdEmb)))

		
		If !Empty(Alltrim(_sSkuId))
			_sPolitica += '	{' +_sEnter
			_sPolitica += '		"productPriceList": {' +_sEnter
			_sPolitica += '			"productPrice": [{' +_sEnter
			_sPolitica += '				"priceTp": "DFL",' +_sEnter
			_sPolitica += '				"priceValue": '+cValtoChar(SQL_POL->DA1_PRCVEN)+'' +_sEnter
			_sPolitica += '			}' +_sEnter
			If !Empty(_aCondPag)
				for _nX := 1 to Len(_aCondPag)
					_sPolitica += '			,{' +_sEnter
					_sPolitica += '				"priceTp": "'+_aCondPag[_nX]+'",' +_sEnter
					_sPolitica += '				"priceValue": '+cValtoChar(SQL_POL->DA1_PRCVEN)+'' +_sEnter
					_sPolitica += '			}' +_sEnter
				next				
			Endif
			_sPolitica += '			]' +_sEnter
			_sPolitica += '		},' +_sEnter
			_sPolitica += '		"skuId": "'+_sSkuId+'"' +_sEnter
			_sPolitica += '		},' +_sEnter
		EndIf

		SQL_POL->(DbSkip())
	End
	SQL_POL->(DbCloseArea())
	
	_sPolitica := LEFT(_sPolitica, RAT(",", _sPolitica) - 1)
	_sPolitica += ']' +_sEnter

Return _sPolitica

Static Function MontaCondP(_sCondPag)
	Local _sJsonCP := ""

	_sJsonCP := ',' + _sEnter
	_sJsonCP += ' 		"paymentList": [' +_sEnter
	
	DbSelectArea("SE4")
	DbSetOrder(1)
	DbSeek(xfilial("SE4")+_sCondPag)
	While !Eof() .And. SE4->E4_CODIGO == _sCondPag
		_aCond := STRTOKARR( Alltrim(SE4->E4_COND) , "," )
		_nMaxDias := Val(aTail(_aCond))
		
		Do Case
		Case _nMaxDias >= 7 .And. _nMaxDias < 14
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-7" ' +_sEnter
			_sJsonCP += ' 	}' +_sEnter
		Case _nMaxDias >= 14 .And. _nMaxDias < 21
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-7" ' +_sEnter
			_sJsonCP += ' 	},' +_sEnter
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-14"' +_sEnter
			_sJsonCP += ' 	}' +_sEnter
		Case _nMaxDias >= 21 .And. _nMaxDias < 28
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-7"' +_sEnter
			_sJsonCP += ' 	},' +_sEnter
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-14"' +_sEnter
			_sJsonCP += ' 	},' +_sEnter
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-21"' +_sEnter
			_sJsonCP += ' 	}' +_sEnter
		Case _nMaxDias >= 28
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-7"' +_sEnter
			_sJsonCP += ' 	},' +_sEnter
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-14"' +_sEnter
			_sJsonCP += ' 	},' +_sEnter
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-21"' +_sEnter
			_sJsonCP += ' 	},' +_sEnter
			_sJsonCP += ' 	{' +_sEnter
			_sJsonCP += '  		"paymentKey": "CRL-28"' +_sEnter
			_sJsonCP += ' 	}' +_sEnter
		EndCase
		
		_sJsonCP += ' 	]' +_sEnter

		SE4->(DbSkip())
	End
	SE4->(DbCloseArea())

Return _sJsonCP

Static Function VldRetorno(_sJsonRet)
	Local _oJson := JSonObject():New()
	Local _aRet := {.F., ""}

	_sErroJson := _oJson:FromJson(_sJsonRet)

	If !Empty(_sErroJson)
			_sLog := "Erro na Montagem do Json de Retorno => "+_sErroJson
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
			_aRet := {.F., _sLog}
	Else
		_lStatus := _oJson:GetJsonObject('success')

		If _lStatus
			_aRet := {.T., ""}
		Else
			_aRet := {.F., _oJson:GetJsonObject('skusErrors')}
		EndIf
	EndIf
	
Return _aRet

Static Function RetCondPag(_sCondPag)
	Local _aCondPag := {}
	DbSelectArea("SE4")
	DbSetOrder(1)
	DbSeek(xfilial("SE4")+_sCondPag)
	While !Eof() .And. SE4->E4_CODIGO == _sCondPag
		_aCond := STRTOKARR( Alltrim(SE4->E4_COND) , "," )
		_nMaxDias := Val(aTail(_aCond))
		
		If _nMaxDias >= 7
			 AADD(_aCondPag,"CRL-7")
		EndIf

		If _nMaxDias >= 14
			 AADD(_aCondPag,"CRL-14")
		EndIf

		If _nMaxDias >= 21
			 AADD(_aCondPag,"CRL-21")
		EndIf

		If _nMaxDias >= 28
			 AADD(_aCondPag,"CRL-28")
		EndIf

		SE4->(DbSkip())
	End
	SE4->(DbCloseArea())
Return _aCondPag

//20210806 - Marchi - Função para retirar os zeros à esquerda dos códigos de barras
Static Function SemZeroEsq(_sCodBar)
	_sCodBar := Val(_sCodBar)
	_sCodBar := CValToChar(_sCodBar)
Return _sCodBar
