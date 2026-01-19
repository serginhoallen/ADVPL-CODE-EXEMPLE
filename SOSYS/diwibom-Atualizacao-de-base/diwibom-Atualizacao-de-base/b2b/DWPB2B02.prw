#include "protheus.ch"
#include "totvs.ch"
#include "tbiconn.ch"
#include "restful.ch"
#Include "XMLXFUN.CH"


#DEFINE _sEnter  CHR(13) + CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B02()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  05/05/2020                                                   								|
| Desc:  Webservice RESTFUL de integração de PEDIDOS vindos do B2B da Unilever  					|
|		 (Infracommerce)																			|
|		 Endpoint: https://api.diwibom.com.br:9910/ORDERSERVICES.apw							    |
|		
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

WSRESTFUL ORDERSERVICES DESCRIPTION "Classe para Pedidos"

WSMETHOD POST DESCRIPTION "Inclusão de Pedidos" WSSYNTAX "/INTEGRATEORDER" path "/INTEGRATEORDER"

END WSRESTFUL

WSMETHOD POST WSSERVICE ORDERSERVICES
	Local _sResposta := ""
	Local _cError    as char
	Local _cWarning  as char
	Local _sContType as char
	Local _sXml      as char
	Local _oXml      as object
	Local _lMenu := .F.
	
	//Private _sLocalPath := "\Log_Integracao_B2B\B2B_Pedidos.log"
	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Pedidos.log"

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"

	If Select("SX2") <> 0
		_lMenu := .t.
	Endif
	
	If !_lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf

	_sLog := ">>> INICIO Integração de Pedidos..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
	_sContType := self:getHeader("Content-Type")
	
	self:setHeader("Accept", APPLICATION_XML)
	
	If _sContType != nil .and. APPLICATION_XML $ Lower(_sContType)
	    _cError := ""
	    _cWarning := ""
	    
	    _sStringXML :=  self:getContent()
	    _sStringXML := StrTran(UPPER(_sStringXML), "BOOR:", "")
	    _sStringXML := StrTran(UPPER(_sStringXML), "ORD:", "")
		_sStringXML := StrTran(UPPER(_sStringXML), "&", " e ")     
		
		_oXml := XmlParser( _sStringXML, "_", @_cError, @_cWarning )
	    
		// DWT Luciano Souza - 20221213
		VarInfo( "ORDERSERVICES", _sStringXML )

		If (_oXml == NIL )
			conout("Falha ao gerar Objeto XML : "+_cError+" / "+_cWarning)
			_sStatus := "ERRO"
			_sResposta := "Falha ao gerar Objeto XML"
			self:setStatus(400)
			
		Else
			U_GravaLog(_sLocalPath,"XML_Pedidos"+"_"+DTOS(Date())+"_"+Time()+".xml",_sStringXML)
			_sResposta := InserePdv(_oXml)
			
			If !("ERRO" $ UPPER(_sResposta)) 
				_sStatus := "OK"
				self:SetStatus(200)
			Else
				_sStatus := "ERRO"
				self:setStatus(400)
			EndIf
		Endif
		
		_sXml := ' <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"> '
		_sXml += '   <env:Body> '
		_sXml += '         <integrateOrderResponse xmlns="http://www.accurate.com/acec/AcecBOSOAIntegration/BOOrderIntegration"> '
		_sXml += '			<status>'+_sStatus+'</status> '
		_sXml += '			<message>'+_sResposta+'</message> '
		_sXml += '         </integrateOrderResponse> '
		_sXml += '   </env:Body> '
		_sXml += '</env:Envelope> '
		
		::SetResponse(_sXml)		
		
		conout(_sXml)
	Else
	    self:setStatus(400)    
	Endif

	If !_lMenu	
		RESET ENVIRONMENT
	EndIf

	U_GravaLog(_sLocalPath,_sArqLog,_sResposta)
	_sLog := ">>> FIM Integração de Pedidos..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

Return .T.

Static Function InserePdv(_oReqXML)
	Local _sRet := ""
	Local _sLogTxt := ""
	Local _nX 	  := 0
	Local _nX1    := 0
	Local _nAux   := 0
	Local _sItem := "01"
	Local _sEmissao := STOD("")
	Local _sDtEmiss := ""
	Local _sTabPrc  := ""
	Local _nQtdParc := 0
	Local _aAutoSC5 := {}
	Local _aAutoSC6 := {}
	Local _aRetorno := {}
	Local _sNomeCli := ""
	Local _sTpMail := ""
	Local _aC6DifPrc := {}
	Local _sInfoProm := {}
	Local _aContinua := {.T.,""}
	Local _nPesoBTot := 0
	Local _nPesoLTot := 0
	Local _oXml as Object
	
	
	_oXml := _oReqXML:_Soapenv_Envelope:_Soapenv_Body:_IntegrateOrderRequest
	
	//Objetos do tipo List<> devem obrigatoriamente ser convertidos para Array. Caso contrário irá ocorrer erro quando houver apenas 1 ou nenhum registro vindo do XML
	XmlNode2Arr (_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine, "_OrderLine")
	
	
	//Id do pedido no B2B
	_sB2BPedId := _oXml:_Order:_OrderId:Text
	U_GravaLog(_sLocalPath,_sArqLog," Integrando pedido ID ==> "+ _sB2BPedId )
  
	If !Empty(Posicione ("SC5", 11, xFilial("SC5")+_sB2BPedId, "C5_B2BPDID"))
		_sRet := "OK: Pedido ja existe no ERP"
	Else
		_lExiste := VldCadCli( _oXml:_Order:_Customer) // Valida se o cliente já possui cadastro. Caso Não: Inclui pré-cadastro
  		
  		If !_lExiste
			U_GravaLog(_sLocalPath,_sArqLog,"Debug Cliente NOVO")
  			_aContinua := PreCadCli(_oXml:_Order:_Customer, _oXml:_Order:_BillingAddress )
		else
			U_GravaLog(_sLocalPath,_sArqLog,"Debug Cliente Existente")
			_aContinua := AtuCadCli(_oXml:_Order:_Customer)
		EndIf
  		
	  //Return //Marchi - Testes B2B

		If _aContinua[1]
  			
	  		_nVlTotPV  := Val(_oXml:_Order:_TotalAmount:Text)
	  		_nTotDesc  := Val(_oXml:_Order:_TotalDiscountAmount:Text)
	  		_sDtEmiss  :=     _oXml:_Order:_PurchaseDate:Text
	  		_sCanalVen :=     _oXml:_Order:_SaleChannel:Text  		
	  		_sCGCCli   :=     _oXml:_Order:_Customer:_DocumentNumber:Text
	  		
	  		
	  		//valida a forma de pagamento
	  		_oTagPagCC := XmlGetChild(_oXml:_Order:_PaymentList,1)
	  		
			If ValType(_oTagPagCC) == "A"
				_oTagPagCC :=  XmlGetChild(_oXml:_Order:_PaymentList,1)[1] //A princípio, quando há utilização de CUPOM, virá um array neste nodo do XML. E a forma de Pagamento utilizada viá como primeiro campo do array
			Endif

	  		if (XmlChildEx(_oTagPagCC,'_ABSTRACTPAYMENT') <> Nil)  //valida se existe a tag no trecho _otagPagCC // XmlChildEx(_oTeste,'_ABSTRACTPAYMENT')
	  			//_sTabPrc   := _oXml:_Order:_PaymentList:_Payment:_AbstractPayment:_PaymentType:Text
				_sTabPrc   := _oTagPagCC:_AbstractPayment:_PaymentType:Text
	  		Else 
	  			//_sTabPrc := _oXml:_Order:_PaymentList:_Payment:_CreditCardPayment:_PaymentType:Text
	  			//_nQtdParc := Val(_oXml:_Order:_PaymentList:_Payment:_CreditCardPayment:_NumberOfInstallments:Text)
				_sTabPrc := _oTagPagCC:_CreditCardPayment:_PaymentType:Text
				_nQtdParc := Val(_oTagPagCC:_CreditCardPayment:_NumberOfInstallments:Text)
	  		End
	  		
	  		_sEmissao := STOD(StrTran(LEFT(_sDtEmiss,10),"-",""))
	  		
			  /*
	  		_aAutoSC5 := GeraCabec(_sCGCCli,_sEmissao,_sB2BPedId,_sTabPrc, _nVlTotPV)
	  		
	  		If Empty(_aAutoSC5)
	  			//conout("CNPJ/CPF Não Cadastrado! ==> "+ _sCGCCli)  
	  			_sRet := "Erro: Pedido não cadastrado"		  
	  			Return _sRet
	  		EndIf
			*/
			
		  	//Carrega lista de itens
		  	For _nX := 1 to Len (_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine)
	  		    _sCodEan   :=     _oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_Sku:Text
		  		_sTipo     :=     _oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_SkuType:Text
		  		_nQtde     := Val(_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_Quantity:Text)
		  		_nVlTab    := Val(_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_ListPrice:Text)
		  		_nVlDscMan := Val(_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_UnconditionalDiscountAmount:Text) // Desconto Manual
		  		
				if _nVlDscman > 0
		  			_nVlUn     := Val(_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_ListPrice:Text)
		  			_sIdPromo  := _oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_promotionList:_promotion:_promotionId:Text
					_sNomeProm := _oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_promotionList:_promotion:_promotionName:Text
				  else				
		  			_nVlUn     := Val(_oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_SalePrice:Text)
		  		endIf
		  		//_nVlDscPrm := _oXml:_Order:_Deliveries:_Delivery:_OrderLineList:_OrderLine[_nX]:_ConditionalDiscountAmount:Text // Desconto Promocional
		  		
		  		_aRetorno := GeraItens(_sItem,_sCodEan,_nQtde,_nVlTab,_nVlUn,_nVlDscMan,_sEmissao,_sB2BPedId,_sCGCCli,_sTabPrc)
		  		
				If _aRetorno[1]
		  			aAdd(_aAutoSC6, aClone(_aRetorno[2]))
						If _aRetorno[3] .And. _sTpMail != "ERRO"
							_sTpMail := "PROMO" // Se tiver desconto aplicado a algum item
							conout("ID PROMOOOO ==> "+_sIdPromo + "   NOME PROMOOOO =>>"+_sNomeProm) 
							AADD(_sInfoProm,{_aRetorno[2][1][2],_sIdPromo,_sNomeProm})
						EndIf
		  			_sItem := Soma1(_sItem)
		  		Else
				  	If "PRODUTO INEXISTENTE" $ _aRetorno[4]

					  _sRet := _aRetorno[4]
		  				Return _sRet
					Else

		  				aAdd(_aC6DifPrc, aClone(_aRetorno[2]))
						_sTpMail := "ERRO"
						_sRet := _aRetorno[4]
					Endif
		  		EndIf		  		

	  		Next

			// Se houver erro nos itens, envia e-mail
			If Len(_aC6DifPrc) > 0 .And. _sTpMail == "ERRO"
				_sNomeCli := _oXml:_Order:_Customer:_Name:Text
				SendMail2(_sTpMail,_aC6DifPrc,_sCGCCli,_sNomeCli,_sB2BPedId,"")
				Return _sRet
			EndIf

			//20210715 - Marchi - Ajuste na Integração para preenchimento do peso do pedido de venda.
			_nPesoBTot := 0
			_nPesoBTot := 0
			For _nX1 := 1 to Len (_aAutoSC6)
				_nPesoBTot += Posicione("SB1",1,xFilial("SB1")+_aAutoSC6[_nX1][2][2], "B1_PESBRU") * _aAutoSC6[_nX1][5][2]
				_nPesoLTot += Posicione("SB1",1,xFilial("SB1")+_aAutoSC6[_nX1][2][2], "B1_PESO") * _aAutoSC6[_nX1][5][2]
			Next

			_aAutoSC5 := GeraCabec(_sCGCCli,_sEmissao,_sB2BPedId,_sTabPrc, _nVlTotPV)
	  		
	  		If Empty(_aAutoSC5)
	  			//conout("CNPJ/CPF Não Cadastrado! ==> "+ _sCGCCli)  
	  			_sRet := "Erro: Pedido não cadastrado"		  
	  			Return _sRet
	  		EndIf
			  
			_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO" })
			_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"  })
			_aAutoSC5[_nPBruto][2] := _nPesoBTot
			_aAutoSC5[_nPLiqui][2] := _nPesoLTot



	 	    /*****************************************************************
		    					Insere o pedido no sistema
		    ******************************************************************/
		   
		    //Variáves de controle de Log Execauto
		    lMSHelpAuto    := .T.
		    lAutoErrNoFile := .T.
		    lMsErroAuto    := .F.
		   
		   //If Len(_aAutoSC6) >= 1
		    	
		    	Begin Transaction
					
					U_GravaLog(_sLocalPath,_sArqLog,"Tabela de Preço do Pedido ==>" + _aAutoSC5[9][2])
		    		U_GravaLog(_sLocalPath,_sArqLog,"Condicao de pagamento do Pedido ==>" + _aAutoSC5[8][2])

		    		 //20210720 - Marchi - Será utilizada a condição de pagamento do cadastro de cliente
					/*DbSelectArea("SA1")
		    		DbSetOrder(3)
		    		DbSeek(xFilial("SA1")+_sCGCCli)
		    		If SA1->A1_COND != _aAutoSC5[8][2] .And. ALLTRIM(SA1->A1_CGC) == ALLTRIM(_sCGCCli)
		    			_sCPagOrig := SA1->A1_COND
		    			Reclock("SA1",.F.)
		    				SA1->A1_COND := _aAutoSC5[8][2]
		    			SA1->(MsUnlock())
		    		endIf
		    		SA1->(DbCloseArea())
		    		*/
		    	    MsExecAuto({|x,y,z|MATA410(x,y,z)},_aAutoSC5,_aAutoSC6,3)
				    
				   If lMsErroAuto  
				        //Pegando log do ExecAuto
						_aLogAuto := GetAutoGRLog()
						 
						//Percorrendo o Log e incrementando o texto (para usar o CRLF deve-se usar a include "Protheus.ch")
						For _nAux := 1 To Len(_aLogAuto)
						_sLogTxt += _aLogAuto[_nAux] + CRLF
						 conout("Log de Erro ==> " + _sLogTxt)
						Next
						 conout("Log de Erro ==> " + _sLogTxt)
						 _sRet := "Erro ao integrar pedido"
						 DisarmTransaction()
					Else
						//DisarmTransaction() //Utilizar para Debug
						
						 //20210720 - Marchi - Será utilizada a condição de pagamento do cadastro de cliente
						/*DbSelectArea("SA1")
			    		DbSetOrder(3)
			    		DbSeek(xFilial("SA1")+_sCGCCli)
			    		If SA1->A1_COND != _sCPagOrig .And. ALLTRIM(SA1->A1_CGC) == ALLTRIM(_sCGCCli)
			    			Reclock("SA1",.F.)
			    				SA1->A1_COND := _sCPagOrig
			    			SA1->(MsUnlock())
			    		endIf
			    		SA1->(DbCloseArea())
						*/
						conout("Pedido integrado com sucesso! ==> "+ _aAutoSC5[1][2])
						_sRet := "Pedido integrado com sucesso"

				    EndIf

				End Transaction
					
				If !("ERRO" $ UPPER(_sRet)) 		
					
					DbSelectArea("SA1")
					DbSetorder(1)
					DbSeek(xFilial("SA1")+_aAutoSC5[3][2]+_aAutoSC5[4][2]) //Filial + Cód. Cliente + Loja
					
					//Envia o limite de crédito atualizado do cliente para o B2B
					_nLimCred := SA1->A1_LC
					U_DWPB2B06(_aAutoSC5[3][2],_aAutoSC5[4][2],_nLimCred)
					
					//envia e-mail para o setor de faturamento informando que há pedido novo
					SendMail(_aAutoSC5[3][2], _aAutoSC5[6][2],_aAutoSC5[1][2])

					// Se houver desconto Promocional, Envia e-mail para Amanda
					If _sTpMail == "PROMO"
						SendMail2(_sTpMail,_aAutoSC6,_aAutoSC5[3][2], _aAutoSC5[6][2],_aAutoSC5[1][2],_sInfoProm)
					EndIf
					
				EndIf
			//Else
			//   conout("Nao ha itens validos a serem integrados!")
			//   _sRet := "Erro: Nao existem itens validos a serem integrados!"
			//EndIf
		Else
			_sRet := "Erro: "+_aContinua[2]
		EndIf
   EndIf
	
Return _sRet

Static Function RetCodProd(_sCodEan)
   Local _sProd := ""
   
   If At("C",_sCodEan) > 0
      _sCodEan := LEFT(_sCodEan,At("C",_sCodEan)-1)
   EndIf
   
   DbSelectArea("SB1")
   DbSetOrder(5)     
   SET FILTER TO B1_MSBLQL = "2" 
   If DbSeek(xFilial("SB1")+_sCodEan) 
		If SB1->B1_MSBLQL <> "1"
			_sProd := SB1->B1_COD
		EndIf
   EndIf
	SB1->(dbCloseArea())
	SET FILTER TO // Limpa o filtro dos ativos

	//20210804 - Marchi - Ajuste na política de preço para enviar preços do B&J com código de barras corretos
   If Empty(_sProd)
	
		_sQuery := " SELECT B5_COD                         "
		_sQuery += "    FROM SB5010                        "
		_sQuery += "    WHERE D_E_L_E_T_ = ''              "
		_sQuery += "    AND B5_2CODBAR LIKE '%"+_sCodEan+"' "
		_sQuery := ChangeQuery(_sQuery)
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),'TRBSB5',.f.,.f.)
	
		If TRBSB5->(!EOF())
			_sProd := TRBSB5->B5_COD
		EndIf
		TRBSB5->(DbCloseArea())

	Endif
		
Return _sProd

Static Function GeraCabec(_sCGC,_sDtEmis, _sB2BId, _sTabPrc,_nVlTotPV )
	Local _aCabec := {}
	Local _sCodCli := ""
	Local _sLojaCli := ""
	Local _sNomeCli := ""
	Local _cTipoCli := ""
	Local _sVend := ""
	Local _sTabela := ""
	Local _sBanco := ""
	Local _sCondPgt := ""
	Local _cFazCob := ""
	Local _nDescon := ""
	Local _sDescStats := ""
	
	//Verifica dados do cliente
	DbSelectArea("SA1")
	DbSetOrder(3)
	DbSeek(xFilial("SA1")+_sCGC)  
	_sCodCli  := SA1->A1_COD
	_sLojaCli := SA1->A1_LOJA
	_sNomeCli := SA1->A1_NOME
	_cTipoCli := SA1->A1_TIPO
	_sVend    := SA1->A1_VEND
	_sBanco   := SA1->A1_BCO1
	_nDescon  := SA1->A1_DESC
	_sTabela  := SA1->A1_TABELA
	Do Case
		Case Upper(_sTabPrc) = "BILL"
			_sCondPgt := "037"
		Case Upper(_sTabPrc) = "CREDIT_CARD"
			_sCondPgt := "042"
		Otherwise
			_sCondPgt := SA1->A1_COND //20210720 - Marchi Será considerada condição de pagamento do cadastro do cliente		
	EndCase
	
		
	If Empty(_sCodCli)
		conout("CNPJ/CPF não cadastrado. CGC ===> "+ _sCGC)
  		Return _aCabec
  	EndIf
	
	//Valida o Limite de Crédito quando for BOLETO FATURADO 
	If _sTabPrc $ "CRL-7/CRL-14/CRL-21/CRL-28"
		_cFazCob := "S" // Verifica se será cobrada a taxa de boleto
		_sDescStats := "MAP" // Limite de crédito aprovado
		If Posicione("PA1",1,SA1->A1_FILIAL+SA1->A1_COD+SA1->A1_LOJA,"PA1_VLRLC") < _nVlTotPV .And. Alltrim(_sCGC) <> '07326623000106' //Não considerar limite de crédito quando pedido for da WB CONGELADOS
			_sLog := "Limite de Crédito Excedido. CGC ===> "+ _sCGC
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)

			_sDescStats := "MNA" // Limite de crédito reprovado
			
			_sXML := MontaXML(_sB2BId,_sDescStats,"Limite de crédito reprovado",Date())
			
			_sLog := "XML Atualização Status B2B ==> "+_sXML
			U_GravaLog(_sLocalPath,"B2B_AtuStatB2B.log",_sLog)
			AtuStatB2B(_sXML)
			
			Return _aCabec
		EndIf
	EndIf
	
	//Busca tabela de preço correspondente
	//_sTabela := RetTabPrc(_sTabPrc)  //20210422 - Valmor Marchi - Módulo Pricing - Não haverá mais tabelas padrão para todos os itens
	
	If Empty(_sVend)
		_sVend := "B2B" //Vendedor Padrão
	EndIf
 	

  	//Busca a Condição de Pagamento correspondente ao que veio do B2B //20210720 - Marchi Será considerada condição de pagamento do cadastro do cliente
  	//_sCondPgt := RetCondPgt(_sTabPrc)
	
  	
  	_sNumSC5   := ProxCodSC5() //Retorna o próximo número de pedido  	
  	_nComiss   := RetComiss(_sVend) //Retorna o percentual de comissão do vendedor  	
  	_nAcresFin := RetAcreFin(_sCondPgt) //Retorna o acrescimo financeiro (se existir)

	aAdd(_aCabec, {'C5_NUM' 		, _sNumSC5          , 	NIL})
	aAdd(_aCabec, {'C5_TIPO' 		, 'N'               , 	NIL})
	aAdd(_aCabec, {'C5_CLIENTE' 	, _sCodCli			, 	NIL})
	aAdd(_aCabec, {'C5_LOJACLI' 	, _sLojaCli			, 	NIL})
	aAdd(_aCabec, {'C5_LOJAENT' 	, _sLojaCli			, 	NIL})
	aAdd(_aCabec, {'C5_NOMCLI'  	, _sNomeCli			, 	NIL})
	aAdd(_aCabec, {'C5_TIPOCLI' 	, _cTipoCli			, 	NIL})
	aAdd(_aCabec, {'C5_CONDPAG' 	, _sCondPgt			, 	NIL})
	aAdd(_aCabec, {'C5_TABELA' 	, _sTabela			, 	NIL})
	aAdd(_aCabec, {'C5_VEND1'    	, _sVend		   	, 	NIL})
	aAdd(_aCabec, {'C5_COMIS1'    , _nComiss		    , 	NIL})		
	aAdd(_aCabec, {'C5_DESC1' 	   , _nDescon		    , 	NIL})
	aAdd(_aCabec, {'C5_BANCO'    	, _sBanco			, 	NIL})
	aAdd(_aCabec, {'C5_EMISSAO'  	, /*_sDtEmis*/Date()			, 	NIL})
	aAdd(_aCabec, {'C5_TPFRETE' 	, "R" 	            , 	NIL}) //TODO Verificar qual será o Tipo de frete a ser utilizado //S
	aAdd(_aCabec, {'C5_TRANSP'  	, "000001"          , 	NIL})
	If _cFazCob == "S"
		aAdd(_aCabec, {'C5_DESPESA' , GetMv("MV_TAXABOL"), 	NIL})
	Else
		aAdd(_aCabec, {'C5_DESPESA' , 0.00 , NIL} )
	Endif
	aAdd(_aCabec, {'C5_MOEDA' 	, 1					   , 	NIL})
	aAdd(_aCabec, {'C5_PESOL'  	, 0					,	NIL})
	aAdd(_aCabec, {'C5_PBRUTO' 	, 0					,	NIL})
	aAdd(_aCabec, {'C5_ACRSFIN'	, _nAcresFin	   , 	NIL})
	aAdd(_aCabec, {'C5_TIPLIB' 	, "1"			      , 	NIL})
	aAdd(_aCabec, {'C5_TPCARGA'	, "1"		   		, 	NIL})
	aAdd(_aCabec, {'C5_TPINTEG'	, "B2BUNI"	   	, 	NIL}) //Origem do pedido importado
	aAdd(_aCabec, {'C5_USRIMP'	, __CUSERID          , 	NIL})
	aAdd(_aCabec, {'C5_B2BPDID'	, _sB2BId         , 	NIL})
	aAdd(_aCabec, {'C5_CODA1U'	, "000001"         , 	NIL})

	aAdd(_aCabec, {'C5_INDPRES'	, "2"         , 	NIL})
	
	If _sDescStats = "MAP"
		aAdd(_aCabec, {'C5_B2BLCOK'	, "S"           , 	NIL})
		aAdd(_aCabec, {'C5_B2BSTAT'	, _sDescStats   , 	NIL})
		aAdd(_aCabec, {'C5_B2BPAY'	, "AP"   , 	NIL})
	Endif
	aAdd(_aCabec, {'C5_CPAGB2B'	, Alltrim(_sTabPrc), 	NIL})

Return _aCabec

Static Function ProxCodSC5()
	Local _sNumPed := ""
	Local _sQuery := ""
	
  	_sQuery := "SELECT MAX(C5_NUM) PEDIDO "
	_sQuery += " FROM " + RetSqlName("SC5")
	_sQuery += " WHERE D_E_L_E_T_ = '' "
	_sQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),'CONTSC5',.f.,.f.)
	
	If !EOF()
		_sNumPed := Soma1(CONTSC5->PEDIDO,6) 
	EndIf
	CONTSC5->(DbCloseArea())

Return _sNumPed

Static Function GeraItens(_sNrItem,_sEan,_nQtd,_nVlLista,_nVlrUnit,_nDescManu,_sEmissao,_sB2BId, _sCliCGC,_sTabela )
	Local _aLinha   := {}
	Local _aRet := {}
	Local _sCliCod  := ""
	Local _sLojaCli := ""		
	Local _sCodProd := ""
	Local _sNomProd := ""
	Local _sTES     := ""
	Local _sUm      := ""
	Local _sSegUnM  := ""
	Local _sCodAlm := ""
	Local _sTabPrc := ""
	Local _nVlrUnTab := 0.00
	Local _nQtdSeg := 0.00
	Local _nTotDscIt := 0.00
	Local _lDescont := .F.

	_sCodProd := RetCodProd(_sEan)
	
	DbSelectArea("SA1")
	DbSetOrder(3)
	DbSeek(xFilial("SA1")+_sCliCGC)
	If Found()
		_sCliCod  := SA1->A1_COD
		_sLojaCli := SA1->A1_LOJA
		_sTabPrc := SA1->A1_TABELA //20210422 - Valmor Marchi - Módulo Pricing
	EndIf
	SA1->(DbCloseArea())
	
	If Empty(_sCodProd)
	    conout('PRODUTO NAO ENCONTRADO ===>>>>> EAN: '+_sEan)
	    _aRet := {.F.,_aLinha,_lDescont,"Erro: PRODUTO INEXISTENTE. EAN: "+_sEan}
		Return  _aRet
	EndIf
	  		
	DbSelectArea("SB1")
	DbSetOrder(1)   
	SET FILTER TO B1_MSBLQL = "2"   
	DbSeek(xFilial("SB1")+_sCodProd)
	_sNomProd := SB1->B1_DESC	
	_sTES     := SB1->B1_TS //Código da TES vem da tabela SB1	
	_sUm      := SB1->B1_UM
	_sSegUnM  := SB1->B1_SEGUM
	_sCodAlm  := SB1->B1_LOCPAD
	
	If SB1->B1_TIPCONV == "M"
		_nQtdSeg := ( _nQtd * SB1->B1_CONV ) 
	Elseif SB1->B1_TIPCONV == "D"
		_nQtdSeg := ( _nQtd / SB1->B1_CONV )
	else
		_nQtdSeg := 0		
	Endif
	
	DbSelectArea("SF4")
	DbSetOrder(1)
	If DbSeek(xFilial('SF4')+_sTES)
		_sCf := SF4->F4_CF
	EndIf
	SF4->(dbCloseArea())	
	
	//Busca tabela de preço correspondente
	//_sTabPrc := RetTabPrc(_sTabela)	 //20210422 - Valmor Marchi - Módulo Pricing - Não haverá mais tabelas padrão para todos os itens
	
	//Ajusta 
	If !Empty(_sTabPrc)
		Dbselectarea("DA1")
		Dbsetorder(1)
		If Dbseek(xFilial("DA1")+_sTabPrc+_sCodProd)
			_nVlrUnTab := DA1->DA1_PRCVEN			
		EndIf
		DA1->(dbCloseArea())		
	EndIf
	
     U_GravaLog(_sLocalPath,_sArqLog,"Produto: "+Alltrim(_sCodProd) +" --> Tabela de Preço: "+ _sTabPrc+" --> Preço Tabela =  "+cvaltochar(_nVlrUnTab)+ "   --> Preço Vendido= "+cvaltochar(_nVlrUnit))

	If _nDescManu > 0
		_nTotDscIt := _nDescManu * _nQtd
		_lDescont := .T.
	EndIf
	
	aAdd(_aLinha, {'C6_ITEM' 	 , _sNrItem	  		, NIL})					//01
	aAdd(_aLinha, {'C6_PRODUTO' , _sCodProd	  		, NIL})				//02
	aAdd(_aLinha, {'C6_DESCRI'  , _sNomProd			, NIL})				//03
	aAdd(_aLinha, {'C6_UM'      , _sUm				, NIL})					//04
	aAdd(_aLinha, {'C6_QTDVEN'  , _nQtd   			, NIL})					//05
	aAdd(_aLinha, {'C6_PRCVEN'  , _nVlrUnit      	, NIL})				//06
	//If Upper(_sTabela) $ "BILL/CREDIT_CARD" //20210817 - Marchi - Ajuste para liberar o pedido quando a condição de pagamento for boleto faturado
		aAdd(_aLinha, {'C6_QTDLIB'  , 0 /*_nQtd*/    	, NIL})					//07
	//Else
	//	aAdd(_aLinha, {'C6_QTDLIB'  , _nQtd   	, NIL})					//07
	//EndIf

	//aAdd(_aLinha, {'C6_SEGUM'   , _sSegUnM			, NIL})					//08
	If _nQtdSeg <> 0
		aAdd(_aLinha, {'C6_SEGUM'   , _sSegUnM			, NIL})					//08
	EndIf
	aAdd(_aLinha, {'C6_TES'     , _sTES				, NIL})					//09
	If _nQtdSeg <> 0
		aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			, NIL})					//10
	EndIf
	aAdd(_aLinha, {'C6_LOCAL'   , _sCodAlm 		    , NIL})				//11
	aAdd(_aLinha, {'C6_CF'      , _sCf				, NIL})					//12
	aAdd(_aLinha, {'C6_ENTREG'  , _sEmissao			, NIL})				//13
	aAdd(_aLinha, {'C6_VALDESC' , _nTotDscIt  	    , NIL})				//14
	aAdd(_aLinha, {'C6_PRUNIT'  , _nVlLista/*_nVlrUnTab */	, NIL})	//15
	aAdd(_aLinha, {'C6_PEDCLI'  , _sB2BId           , NIL})				//16
	aAdd(_aLinha, {'C6_NUMPCOM' , _sB2BId           , NIL})				//16
	aAdd(_aLinha, {'C6_CLI'     , _sCliCod			, NIL})					//17
	aAdd(_aLinha, {'C6_LOJA'    , _sLojaCli			, NIL})				//18
	
	_aRet := {.T.,_aLinha,_lDescont,""}
	
	If ROUND(_nVlrUnit,2) < ROUND(_nVlrUnTab,2) .And. Upper(_sTabela) != "CREDIT_CARD"
		conout('Preço de Venda difere da Tabela de Preco ===>>>>> EAN: '+_sEan)
		aRet := {.F.,_aLinha,_lDescont,"Erro: Existem itens com preco de venda diferente do preco de tabela"}
		U_GravaLog(_sLocalPath,_sArqLog,"W Produto: "+Alltrim(_sCodProd) +" --> Tabela de Preço: "+ _sTabPrc+" --> Preço Tabela =  "+cvaltochar(ROUND(_nVlrUnTab,2))+ "   --> Preço Vendido= "+cvaltochar(ROUND(_nVlrUnit,2)))	
	EndIf
	
	U_GravaLog(_sLocalPath,_sArqLog,"2 Produto: "+Alltrim(_sCodProd) +" --> Tabela de Preço: "+ _sTabPrc+" --> Preço Tabela =  "+cvaltochar(_nVlrUnTab)+ "   --> Preço Vendido= "+cvaltochar(_nVlrUnit))	
	
Return _aRet

Static Function RetComiss(_sRepr)
	Local _nPComiss := 0
	
	DbSelectArea("SA3")
	DbSetOrder(1)
	If DbSeek(xFilial("SA3")+_sRepr)
		_nPComiss  := SA3->A3_COMIS
	Endif
	SA3->(dbCloseArea())
	
Return _nPComiss

Static Function  RetAcreFin(_sCondPgt)
	Local _nAcresFin := 0.00
	
	DbSelectArea("SE4")
	DbSetOrder(1)
	If DbSeek(xFilial("SE4")+_sCondPgt)
		_nAcresFin  := SE4->E4_ACRSFIN
	Endif
	SE4->(DbCloseArea())

Return _nAcresFin


Static Function RetTabPrc(_sTabPrc)
	Local _sRet := ""
	Local _sQuery := ""
	Local _TpTabPrc := ""
	
	_sTabPrc := Upper(_sTabPrc)
	
	Do Case
	Case (_sTabPrc) $ "BILL/CREDIT_CARD"
		_TpTabPrc = "AV"
	//Case (_sTabPrc) $ "CREDIT_CARD"
	//	_TpTabPrc = "CC"
	Case (_sTabPrc) == "CRL-7"
		_TpTabPrc = "7D"
		//_TpTabPrc = "AV"
	Case (_sTabPrc) == "CRL-14"
		_TpTabPrc = "14D"
		//_TpTabPrc = "AV"
	Case (_sTabPrc) == "CRL-21"
		_TpTabPrc = "21D"
	Case (_sTabPrc) == "CRL-28"
		_TpTabPrc = "28D"
	EndCase
	
	_sQuery += "SELECT DA0_CODTAB		" + CRLF
	_sQuery += "  FROM "+RetSqlName("DA0")+" DA0  " + CRLF
	_sQuery += " WHERE "+RetSqlCond("DA0")+"  " + CRLF
	_sQuery += "   AND DA0_ATIVO = '1'   " + CRLF 
	_sQuery += "   AND DA0_BOLFAT  = '"+_TpTabPrc+"'  " + CRLF
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'TABPRC', .F., .T.)
    If !TABPRC->(Eof())
       _sRet := DA0_CODTAB
    EndIf
    TABPRC->(dbclosearea())	

Return _sRet


Static Function RetCondPgt(_sTabPrc)
	Local _sRet := ""
	
	_sTabPrc := Upper(_sTabPrc)
	
	Do Case
		Case (_sTabPrc) = "BILL"
			_sRet = "037"
		Case (_sTabPrc)== "CRL-7"
			_sRet = "038"
		Case (_sTabPrc)== "CRL-14"
			_sRet = "039"
		Case (_sTabPrc)== "CRL-21"
			_sRet = "040"
		Case (_sTabPrc)== "CRL-28"
			_sRet = "041"
		Case (_sTabPrc) = "CREDIT_CARD"
			_sRet = "042"
	EndCase
	
	
Return _sRet

//Verificar a existência de cadastro de cliente
Static Function VldCadCli(_oXmlCli)
	Local _aArea := GetArea()
	Local _lRet := .F.
	
	_sCGC := _oXmlCli:_DocumentNumber:Text	
	
	_sLog := "    Integrando pedido CGC ==> "+ _sCGC
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

	If !Empty(Posicione("SA1",3,xFilial("SA1")+_sCGC,"A1_COD"))
		_lRet := .T.
	EndIf
	
	RestArea(_aArea)
	
Return _lRet


Static Function PreCadCli(_oXmlCli,_oXmlEnd)
	Local _aArea := GetArea()
	Local _sCodigo := ""
	Local _sCidade := ""
	Local _sUF := ""
	Local _sCodMun := ""
	Local _aSA1Auto := {}
	Local _aLogAuto:= {}
	Local _aErro := {}
	Local _sLogTxt := ""
	Local _sCampo := ""
	Local _nAux := 0
	Local _sTbPrcDef := SuperGetMV("DW_B2BTBDF")
	Local _sCondPgDf := SuperGetMV("DW_B2BCPDF")

	// -- DWT Luciano Souza - 20221213
	Local lModeloAntigo := SuperGetMV( "DW_SA1B2B", .F., .F. )
	
	_sCGC      := _oXmlCli:_DocumentNumber:Text
	_sRazaoSoc := _oXmlCli:_Name:Text
	_sNomeFant := _oXmlCli:_RepresentativeNm:Text
	_sEmail    := Iif(empty(_oXmlCli:_Email:Text),"diwibom@diwibom.com.br",_oXmlCli:_Email:Text)
	_sInscEst  := Iif(Empty(_oXmlCli:_State_Subscription:Text),"ISENTO",_oXmlCli:_State_Subscription:Text)
	
	_sDDDCel   := LEFT(_oXmlCli:_PhoneMobile:Text,2)
	_sCelular  := Substr(_oXmlCli:_PhoneMobile:Text,3)
	_sDDDFone  := LEFT(_oXmlCli:_PhoneOffice:Text,2)
	_sFone     := Substr(_oXmlCli:_PhoneOffice:Text,3)
	_sDtCad    := StrTran(LEFT(_oXmlCli:_CreateDt:Text,10),"-","")
	
	_sRua	   := _oXmlEnd:_Address:Text
	_sNro      := _oXmlEnd:_AddressNr:Text
	_sBairro   := _oXmlEnd:_Quarter:Text
	_sCidade   := _oXmlEnd:_City:Text
	_sUF       := _oXmlEnd:_State:Text
	_sCEP      := _oXmlEnd:_PostalCd:Text
	
	_sInscEst  := ValidaIE(_sInscEst,_sUF) //(INSCR. ESTADUAL, UF)
	
 	_sCodigo := ProxCodSA1()
 	
 	_sCodMun := RetCodMun(_sCidade,_sUF) //(CIDADE, UF)
 	


	// -- DWT Luciano Souza - 20221213
	If lModeloAntigo

		aAdd(_aSA1Auto,{"A1_COD"     ,_sCodigo 		      ,Nil})
		aAdd(_aSA1Auto,{"A1_LOJA"    ,"01"                 ,Nil})
		aAdd(_aSA1Auto,{"A1_NOME"    ,PadR( _sRazaoSoc, FWTamSX3("A1_NOME")[1]), Nil})
		aAdd(_aSA1Auto,{"A1_NREDUZ"  ,LEFT(_sNomeFant,25)  ,Nil}) 
		aAdd(_aSA1Auto,{"A1_PESSOA"  ,Iif(len(alltrim(_sCGC))>=14,"J","F")       ,Nil})
		aAdd(_aSA1Auto,{"A1_END"     ,_sRua			      ,Nil}) 
		aAdd(_aSA1Auto,{"A1_BAIRRO"  ,_sBairro             ,Nil}) 
		aAdd(_aSA1Auto,{"A1_EST"     ,_sUF				  ,Nil})
		aAdd(_aSA1Auto,{"A1_MUN"     ,_sCidade		      ,Nil})
		aAdd(_aSA1Auto,{"A1_CEP"     ,_sCEP				  ,Nil})
			
		If !Empty(_sFone)    
			aAdd(_aSA1Auto,{"A1_DDD"     ,_sDDDFone    ,Nil})
			aAdd(_aSA1Auto,{"A1_TEL"     ,_sDDDFone + "-" +_sFone    ,Nil})		
		EndIf
		
		If !Empty(_sCelular)
			aAdd(_aSA1Auto,{"A1_DDD"     ,_sDDDCel    			 ,Nil})
			aAdd(_aSA1Auto,{"A1_CELULAR" ,_sDDDCel+"-"+_sCelular ,Nil})		
		EndIf
		
		aAdd(_aSA1Auto,{"A1_TIPO"    ,"R"              ,Nil}) // Verificar com Diogo qual será o tipo de cliente que será colocado como padrão
		aAdd(_aSA1Auto,{"A1_CGC"     ,_sCGC       	   ,Nil})
		aAdd(_aSA1Auto,{"A1_INSCR"   ,_sInscEst		   ,Nil})
		aAdd(_aSA1Auto,{"A1_NATUREZ" ,"10201"          ,Nil})
		aAdd(_aSA1Auto,{"A1_COD_MUN" ,_sCodMun         ,Nil})
		aAdd(_aSA1Auto,{"A1_EMAIL"   ,_sEmail		   ,Nil})
		aAdd(_aSA1Auto,{"A1_VEND"    ,"B2B"            ,Nil}) //Verificar com Diogo qual Vendedor será utilizado
		aAdd(_aSA1Auto,{"A1_DTCAD"   ,STOD(_sDtCad)    ,Nil}) 	    
		aAdd(_aSA1Auto,{"A1_LC"      , 1               ,Nil})
		aAdd(_aSA1Auto,{"A1_VENCLC"  ,STOD("20501231") ,Nil})
		aAdd(_aSA1Auto,{"A1_COORDE"  ,"203"            ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
		aAdd(_aSA1Auto,{"A1_DLINCOM" ,"A DEFINIR"      ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
		aAdd(_aSA1Auto,{"A1_COND"    ,_sCondPgDf       ,Nil}) //Verificar com Diogo qual Condição de Pagamento será utilizada  //000 = À VISTA
		aAdd(_aSA1Auto,{"A1_TABELA"  ,_sTbPrcDef       ,Nil}) //Verificar com Diogo qual Tabela de Preço será utilizada  // 354 = ROTA
		aAdd(_aSA1Auto,{"A1_POSFREG" ,"N"              ,Nil}) //Verificar com Diogo qual Possui Freguesia será utilizada //N = Não
		aAdd(_aSA1Auto,{"A1_EXCLUSI" ,"K"              ,Nil}) //Verificar com Diogo qual Exclusivo  será utilizada  //K = Exclusivo
		aAdd(_aSA1Auto,{"A1_CODCANC" ,"01"             ,Nil}) //Verificar com Diogo qual Cod.Mvt Canc será utilizada //01 = Ativo
		aAdd(_aSA1Auto,{"A1_FREQUEN" ,"5"              ,Nil}) //Verificar com Diogo qual Frequência será utilizada  // 5 = Outros
		aAdd(_aSA1Auto,{"A1_CODCONC" ,"000000"         ,Nil}) //Verificar com Diogo qual Concorrente será utilizada  // 000000 = Kibon
		aAdd(_aSA1Auto,{"A1_PRAZO"   ,"08"             ,Nil}) //Verificar com Diogo qual Prazo de Entrega será utilizada  // 08 = Pré Venda 168hrs
		aAdd(_aSA1Auto,{"A1_CODDIV"  ,"99"             ,Nil}) //Verificar com Diogo qual Divisão será utilizada  // 99 = Outros
		aAdd(_aSA1Auto,{"A1_CODCAN"  ,"B3"             ,Nil}) //Verificar com Diogo qual Canal será utilizada  // B3 = BI PEQUENO VAREJO
		aAdd(_aSA1Auto,{"A1_WTIPNEG" ,"BN"             ,Nil}) //Verificar com Diogo qual Segmento será utilizada  // BN = BI OUTROS PV
		aAdd(_aSA1Auto,{"A1_CANAL"   ,"221"            ,Nil}) //Verificar com Diogo qual Tipo Negocio será utilizada  // 221 = BI OUTROS
		aAdd(_aSA1Auto,{"A1_WCLASVI" ,"35"             ,Nil}) //Verificar com Diogo qual Classe Visib será utilizada  // 35 = BI OUTROS
		aAdd(_aSA1Auto,{"A1_WLOCALI" ,"006"            ,Nil}) //Verificar com Diogo qual Localizacao será utilizada  // 006 = Outros
		aAdd(_aSA1Auto,{"A1_DESDMS"  ,"1"              ,Nil}) //Verificar com Diogo qual Ignora DMS será utilizada  // 1 = Sim
		aAdd(_aSA1Auto,{"A1_DLATI"   ,-29.1547688      ,Nil}) //Verificar com Diogo qual Latitude será utilizada
		aAdd(_aSA1Auto,{"A1_DLONG"   ,-51.1933071      ,Nil}) //Verificar com Diogo qual Longitude será utilizada
		aAdd(_aSA1Auto,{"A1_NATJUR"   ,"B2B"       	   ,Nil}) //Campo Origem do cadastro de clientes
		aAdd(_aSA1Auto,{"A1_B2B"      ,"1"       	   ,Nil}) //Campo que indica se o cliente utiliza B2B ou não
	Else

		aAdd(_aSA1Auto,{"A1_COD"     , PadR( _sCodigo  , FWTamSX3("A1_COD")[1])   , Nil})
		aAdd(_aSA1Auto,{"A1_LOJA"    , PadR( "01"      , FWTamSX3("A1_LOJA")[1])  , Nil})
		aAdd(_aSA1Auto,{"A1_NOME"    , PadR( _sRazaoSoc, FWTamSX3("A1_NOME")[1])  , Nil})
		aAdd(_aSA1Auto,{"A1_NREDUZ"  , PadR(_sNomeFant, FWTamSX3("A1_NREDUZ")[1]) , Nil})

		aAdd(_aSA1Auto,{"A1_PESSOA"  , Iif(len(alltrim(_sCGC))>=14,"J","F")       , Nil})
		
		aAdd(_aSA1Auto,{"A1_END"     , PadR( _sRua   , FWTamSX3("A1_END")[1])     , Nil}) 
		aAdd(_aSA1Auto,{"A1_BAIRRO"  , PadR( _sBairro, FWTamSX3("A1_BAIRRO")[1])  , Nil}) 
		aAdd(_aSA1Auto,{"A1_EST"     , PadR( _sUF    , FWTamSX3("A1_EST")[1])     , Nil})
		aAdd(_aSA1Auto,{"A1_MUN"     , PadR( _sCidade, FWTamSX3("A1_MUN")[1])     , Nil})
		aAdd(_aSA1Auto,{"A1_CEP"     , PadR( _sCEP   , FWTamSX3("A1_CEP")[1])     , Nil})
			
		If !Empty(_sFone)   
		
			aAdd(_aSA1Auto,{"A1_DDD", PadR( _sDDDFone              , FWTamSX3("A1_DDD")[1]), Nil})
			aAdd(_aSA1Auto,{"A1_TEL", PadR( _sDDDFone + "-" +_sFone, FWTamSX3("A1_TEL")[1]), Nil})		
		EndIf
		
		If !Empty(_sCelular)
		
			aAdd(_aSA1Auto,{"A1_DDD"    , PadR( _sDDDCel              , FWTamSX3("A1_DDD")[1])    , Nil})
			aAdd(_aSA1Auto,{"A1_CELULAR", PadR( _sDDDCel+"-"+_sCelular, FWTamSX3("A1_CELULAR")[1]), Nil})		
		EndIf
	
		aAdd(_aSA1Auto,{"A1_TIPO"    , PadR( "R"             , FWTamSX3("A1_TIPO")[1])   , Nil}) // Verificar com Diogo qual será o tipo de cliente que será colocado como padrão
		aAdd(_aSA1Auto,{"A1_CGC"     , PadR( _sCGC           , FWTamSX3("A1_CGC")[1])    , Nil})
		aAdd(_aSA1Auto,{"A1_INSCR"   , PadR( _sInscEst       , FWTamSX3("A1_INSCR")[1])  , Nil})
		aAdd(_aSA1Auto,{"A1_NATUREZ" , PadR( "10201"         , FWTamSX3("A1_NATUREZ")[1]), Nil})
		aAdd(_aSA1Auto,{"A1_COD_MUN" , PadR( _sCodMun        , FWTamSX3("A1_COD_MUN")[1]), Nil})
		aAdd(_aSA1Auto,{"A1_EMAIL"   , PadR( _sEmail         , FWTamSX3("A1_EMAIL")[1])  , Nil})
		aAdd(_aSA1Auto,{"A1_VEND"    , PadR( "B2B"           , FWTamSX3("A1_VEND")[1])   , Nil}) //Verificar com Diogo qual Vendedor será utilizado
		
		//aAdd(_aSA1Auto,{"A1_DTCAD"   , PadR( STOD(_sDtCad)   , FWTamSX3("A1_DTCAD")[1])  , Nil}) 	    
		aAdd(_aSA1Auto,{"A1_DTCAD"   ,STOD(_sDtCad)    ,Nil}) 	    

		//aAdd(_aSA1Auto,{"A1_LC"      , PadR( 1               , FWTamSX3("A1_LC")[1])     , Nil})
		aAdd(_aSA1Auto,{"A1_LC"      , 1               ,Nil})

		// aAdd(_aSA1Auto,{"A1_VENCLC"  , PadR( STOD("20501231"), FWTamSX3("A1_VENCLC")[1]) , Nil})
		aAdd(_aSA1Auto,{"A1_VENCLC"  ,STOD("20501231") ,Nil})

		aAdd(_aSA1Auto,{"A1_COORDE"  , PadR( "203"           , FWTamSX3("A1_COORDE")[1]) , Nil}) //Verificar com Diogo qual Coordenador será utilizado
		aAdd(_aSA1Auto,{"A1_DLINCOM" , PadR( "A DEFINIR"     , FWTamSX3("A1_DLINCOM")[1]), Nil}) //Verificar com Diogo qual Coordenador será utilizado
		aAdd(_aSA1Auto,{"A1_COND"    , PadR( _sCondPgDf      , FWTamSX3("A1_COND")[1])   , Nil}) //Verificar com Diogo qual Condição de Pagamento será utilizada  //000 = À VISTA
		aAdd(_aSA1Auto,{"A1_TABELA"  , PadR( _sTbPrcDef      , FWTamSX3("A1_TABELA")[1]) , Nil}) //Verificar com Diogo qual Tabela de Preço será utilizada  // 354 = ROTA

		//aAdd(_aSA1Auto,{"A1_POSFREG" , PadR( "N"             , FWTamSX3("A1_POSFREG")[1]), Nil}) //Verificar com Diogo qual Possui Freguesia será utilizada //N = Não
		aAdd(_aSA1Auto,{"A1_POSFREG" ,"N"              ,Nil}) //Verificar com Diogo qual Possui Freguesia será utilizada //N = Não		
		
		aAdd(_aSA1Auto,{"A1_EXCLUSI" , PadR( "K"             , FWTamSX3("A1_EXCLUSI")[1]), Nil}) //Verificar com Diogo qual Exclusivo  será utilizada  //K = Exclusivo
		aAdd(_aSA1Auto,{"A1_CODCANC" , PadR( "01"            , FWTamSX3("A1_CODCANC")[1]), Nil}) //Verificar com Diogo qual Cod.Mvt Canc será utilizada //01 = Ativo
		aAdd(_aSA1Auto,{"A1_FREQUEN" , PadR( "5"             , FWTamSX3("A1_FREQUEN")[1]), Nil}) //Verificar com Diogo qual Frequência será utilizada  // 5 = Outros
		aAdd(_aSA1Auto,{"A1_CODCONC" , PadR( "000000"        , FWTamSX3("A1_CODCONC")[1]), Nil}) //Verificar com Diogo qual Concorrente será utilizada  // 000000 = Kibon
		aAdd(_aSA1Auto,{"A1_PRAZO"   , PadR( "08"            , FWTamSX3("A1_PRAZO")[1])  , Nil}) //Verificar com Diogo qual Prazo de Entrega será utilizada  // 08 = Pré Venda 168hrs
		aAdd(_aSA1Auto,{"A1_CODDIV"  , PadR( "99"            , FWTamSX3("A1_CODDIV")[1]) , Nil}) //Verificar com Diogo qual Divisão será utilizada  // 99 = Outros
		aAdd(_aSA1Auto,{"A1_CODCAN"  , PadR( "B3"            , FWTamSX3("A1_CODCAN")[1]) , Nil}) //Verificar com Diogo qual Canal será utilizada  // B3 = BI PEQUENO VAREJO
		aAdd(_aSA1Auto,{"A1_WTIPNEG" , PadR( "BN"            , FWTamSX3("A1_WTIPNEG")[1]), Nil}) //Verificar com Diogo qual Segmento será utilizada  // BN = BI OUTROS PV
		aAdd(_aSA1Auto,{"A1_CANAL"   , PadR( "221"           , FWTamSX3("A1_CANAL")[1])  , Nil}) //Verificar com Diogo qual Tipo Negocio será utilizada  // 221 = BI OUTROS
		aAdd(_aSA1Auto,{"A1_WCLASVI" , PadR( "35"            , FWTamSX3("A1_WCLASVI")[1]), Nil}) //Verificar com Diogo qual Classe Visib será utilizada  // 35 = BI OUTROS
		aAdd(_aSA1Auto,{"A1_WLOCALI" , PadR( "006"           , FWTamSX3("A1_WLOCALI")[1]), Nil}) //Verificar com Diogo qual Localizacao será utilizada  // 006 = Outros
		aAdd(_aSA1Auto,{"A1_DESDMS"  , PadR( "1"             , FWTamSX3("A1_DESDMS")[1]) , Nil}) //Verificar com Diogo qual Ignora DMS será utilizada  // 1 = Sim

		//aAdd(_aSA1Auto,{"A1_DLATI"   , PadR( -29.1547688     , FWTamSX3("A1_DLATI")[1])  , Nil}) //Verificar com Diogo qual Latitude será utilizada
		//aAdd(_aSA1Auto,{"A1_DLONG"   , PadR( -51.1933071     , FWTamSX3("A1_DLONG")[1])  , Nil}) //Verificar com Diogo qual Longitude será utilizada
		aAdd(_aSA1Auto,{"A1_DLATI"   ,-29.1547688      ,Nil}) //Verificar com Diogo qual Latitude será utilizada
		aAdd(_aSA1Auto,{"A1_DLONG"   ,-51.1933071      ,Nil}) //Verificar com Diogo qual Longitude será utilizada

		aAdd(_aSA1Auto,{"A1_NATJUR"  , PadR( "B2B"           , FWTamSX3("A1_NATJUR")[1]) , Nil}) //Campo Origem do cadastro de clientes
		aAdd(_aSA1Auto,{"A1_B2B"     , PadR( "1"             , FWTamSX3("A1_B2B")[1])    , Nil}) //Campo que indica se o cliente utiliza B2B ou não

		// -- DWT Luciano Souza - 20221213 - https://tdn.totvs.com/display/public/framework/FWVetByDic
		_aSA1Auto := FWVetByDic(_aSA1Auto, "SA1")
	EndIf

    //Variáves de controle de Log Execauto
    lMSHelpAuto  := .T.
    lAutoErrNoFile := .T.
    lMsErroAuto := .F.	    
    Begin Transaction
	    MSExecAuto({|x,y| Mata030(x,y)},_aSA1Auto,3)
		//MSExecAuto({|x,y| CRMA980(x,y)},_aSA1Auto,3)
		
		// DWT Luciano Souza - 20221213
	    VarInfo( "lMsErroAuto", lMsErroAuto )
		ConOut( "")

	    If lMsErroAuto  
	    	
	        //Pegando log do ExecAuto
			_aLogAuto := GetAutoGRLog()

			// DWT Luciano Souza - 20221213
			VarInfo( "_aLogAuto", _aLogAuto ) 

			// DWT Luciano Souza - 20221229	
			_sTpMail := "CNPJ_DUPLICADO"
			If _sTpMail == "CNPJ_DUPLICADO"
                
				SendMail2(_sTpMail,, _sCodigo, _sRazaoSoc,,,, _sCGC)
			EndIf

			//Percorrendo o Log e incrementando o texto (para usar o CRLF deve-se usar a include "Protheus.ch")
			For _nAux := 1 To Len(_aLogAuto)
			_sLogTxt += _aLogAuto[_nAux] + CRLF
			If "< -- INVALIDO" $ upper(_aLogAuto[_nAux])
				_sCampo := Alltrim(Substr(_aLogAuto[_nAux],1,At("- A1",_aLogAuto[_nAux])-1))
			EndIf
			Next
			 conout("Log ==> " + _sLogTxt)				
			_aErro := {.F., _aLogAuto[1]+" - "+_sCampo}
			DisarmTransaction()
		Else
			_sLog := "    Cliente inserido com Sucesso: ==> "+_sCodigo
				
			_aErro := {.T., _sLog}
			
	    EndIf
    end Transaction
    
    
    U_GravaLog(_sLocalPath,_sArqLog,_aErro[2])
    
    If _aErro[1]
    	
    	//Atualiza dados do cliente na PA1
    	AtuPA1(SA1->A1_FILIAL, SA1->A1_COD, SA1->A1_LOJA,SA1->A1_LC, "I")
    	
    	//Envia e-mail para setores de cadastro: Cadastro e Financeiro
      SendMail(_sCodigo, _sRazaoSoc,"")    
    EndIf
    
    RestArea(_aArea)
Return _aErro


Static Function ProxCodSA1()
	Local _sNextCod := ""
	
	/*
	_sQuery := "SELECT MAX(A1_COD) COD      "      + CRLF
	_sQuery += "  FROM "+RetSqlName("SA1")+" SA1"  + CRLF
	_sQuery += " WHERE "+RetSqlCond("SA1")         + CRLF
	_sQuery += "   AND A1_COD < '999980' "         + CRLF	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODCLI', .F., .T.)
    If !CODCLI->(Eof())
       _sNextCod := SOMA1(CODCLI->COD)
    EndIf
    CODCLI->(dbclosearea())
    */

	_sNextCod := SUPERGETMV("DW_B2BCODI") //utiliza um código inicial para preencher as lacunas
  	 
  	_sQuery := "SELECT A1_COD     "      + CRLF
	_sQuery += "  FROM "+RetSqlName("SA1")+" SA1"  + CRLF
	_sQuery += " WHERE "+RetSqlCond("SA1")         + CRLF
	_sQuery += "   AND A1_COD BETWEEN '"+_sNextCod+"' AND '999980' "         + CRLF
	_sQuery += " ORDER BY A1_COD" + CRLF	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODCLI', .F., .T.)
    While !CODCLI->(Eof())
    	if Alltrim(Upper(CODCLI->A1_COD)) == Alltrim(Upper(_sNextCod))
    		_sNextCod := SOMA1(_sNextCod) 
    	else
    	   EXIT
    	endIf
     
    	CODCLI->(dbSkip())
    End
    CODCLI->(dbclosearea())

Return _sNextCod


Static Function  RetCodMun(_sCid,_sUF)
	Local _sQuery := ""
    Local _sCodMun := ""    
      
	_sQuery := " SELECT CC2_CODMUN "                           + CRLF
	_sQuery += "   FROM " + RetSqlName("CC2") + " CC2 "        + CRLF
	_sQuery += "  WHERE " + RetSqlCond("CC2")                  + CRLF
	_sQuery += "    AND RTRIM(CC2_MUN) = '" + ALLTRIM(FwCutOff(UPPER(_sCid),.T.)) + "'"  + CRLF
	_sQuery += "    AND CC2_EST = '"+_sUF+"' "  + CRLF
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), 'CODMUN',.F.,.T.)
	DbGoTop()
	
	If	!Empty(CODMUN->CC2_CODMUN)
	  _sCodMun := CODMUN->CC2_CODMUN
	Endif 

	CODMUN->(DbCloseArea())
	
Return _sCodMun


Static Function SendMail(_sCodCli, _sNomeCli,_sNumPed)
	Local _sNomeFrom := ""
	Local _sFrom := ""
	Local _sDest := ""
	Local oProcess := Nil
	Local _sSubject := ""
	_sNomeFrom := "Diwibom - Integração B2B Unilever."
	_sFrom     := SuperGetMv("DW_MEDIFRO")
	
	oProcess := TWFProcess():New( "B2B", "Integração de Pedidos" )
	oProcess:NewTask("B2B", "\workflow\fontes\b2bimppedido.html") 
	oHtml := oProcess:oHTML
	
	If Empty(_sNumPed)
		_sLog := _sLog := "Enviando e-mail novo CLIENTE cadastrado ==> _sCodCli = "+_sCodCli+" -- _sNomeCli = "+_sNomeCli+" -- _sNumPed = "+_sNumPed 
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)

		_sSubject := "Novo Cliente Cadastrado!!!"
		_sDest := SuperGetMv("DW_B2BNCLI")//"valmor.marchi@dwtti.com.br" //Cadastro
		_sTipo := "cliente"
	Else
		_sLog := "Enviando e-mail novo PEDIDO cadastrado ==> _sCodCli = "+_sCodCli+" -- _sNomeCli = "+_sNomeCli+" -- _sNumPed = "+_sNumPed 
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)

		_sSubject := "Novo Pedido Cadastrado!!! ("+Alltrim(_sNumPed)+")"
		_sDest := SuperGetMv("DW_B2BNPDV")//"valmor.marchi@dwtti.com.br"  //Faturamento
		_sTipo := "pedido"
	EndIf
	
	oProcess:cSubject := "B2B Unilever - "+ _sSubject
	
	oHtml:ValByName( "tipo", _sTipo)
	AAdd( (oHtml:ValByName( "p.codcli"  )), Alltrim(_sCodCli))
	AAdd( (oHtml:ValByName( "p.nomecli" )), Alltrim(_sNomeCli))
	AAdd( (oHtml:ValByName( "p.numped" )) , Alltrim(_sNumPed))
	
	oProcess:cFromName:= _sNomeFrom
	oProcess:cFromAddr:= _sFrom
	oProcess:cTo      := _sDest
	//oProcess:cCC      := "valmor.marchi@dwtti.com.br"
	oProcess:Start()

	oProcess:Free()  	

Return

//Email com diferenças de preço (erro ou com desconto)
Static Function SendMail2(_sTpMail,_aC6DifPrc,_sCodCli, _sNomeCli,_sNumPed, _aInfoProm, _sIdB2b, _sCnpj)
	Local _sNomeFrom := ""
	Local _sFrom := ""
	Local _sDest := ""
	Local _sCC := ""
	Local oProcess := Nil
	Local _sSubject := ""
	Local _nX := 0
	Local _nY := 0

	// -- DWT Luciano Souza 20221229
	sCC := SuperGetMV( "DW_B2BCC", .F., "luciano.souza@dwtti.com.br" )

	Default _sTpMail := ""
	Default _aC6DifPrc := {}
	Default _sCodCli := ""
	Default _sNomeCli := ""
	Default _sNumPed := ""
	Default _aInfoProm := {}
	Default _sIdB2b := ""
	Default _sCnpj := ""

	_sNomeFrom := "Diwibom - Integração B2B Unilever."
	_sFrom     := SuperGetMv("DW_MEDIFRO")
	
	oProcess := TWFProcess():New( "B2B", "Integração de Pedidos" )
	
	Do Case
	Case _sTpMail == 'ERRO'// Erro de preços divergentes entre sem promoção
		conout("------------>>> ENVIANDO EMAIL COM ERRO DE PREÇO DE VENDA DIVERGENTES <<<-----------")
		_sLayout := 'ItensPrecosDivergentes.html'
		_sSubject := "DIWIBOM - B2B - Tentativa de Integração Pedido com Divergência de Valores
		_sOrienta := "Obs.: Necessário avaliar o motivo dos valores estarem incorretos."
		_sDest    := "ti@diwibom.com.br"
		//_sCC      := "valmor.marchi@dwtti.com.br"

		oProcess:NewTask("INDE", "\workflow\fontes\"+_sLayout) 
		oHtml := oProcess:oHTML
		oHtml:ValByName( "USUARIO", "")
		conout("-----> Tamanho do array = "+ cValToChar(Len(_aC6DifPrc)))
		For _nX := 1 to Len(_aC6DifPrc)
			_nPrcVen := _aC6DifPrc[_nX][06][02]
			_nPrcTab := _aC6DifPrc[_nX][15][02]
			_sProduto := Alltrim(_aC6DifPrc[_nX][02][02])+" - "+Alltrim(_aC6DifPrc[_nX][03][02])
			AAdd( (oHtml:ValByName( "p.pedido"   )), _sNumPed) 
			//conout("--->>>_sCodCli - _sNomeCli  = "+_sCodCli+" - "+_sNomeCli+"<<<----- ")
			AAdd( (oHtml:ValByName( "p.cliente"   )), _sCodCli+" - "+_sNomeCli) 
			//conout("--->>>_sProduto = "+_sProduto+"<<<----- ")
			AAdd( (oHtml:ValByName( "p.produto")), _sProduto )
			//conout("--->>>Preço Tabela = "+cValtoChar(_nPrcTab)+"<<<----- ")
			AAdd( (oHtml:ValByName( "p.prcTabela" )), cValtoChar(_nPrcTab))
			//conout("--->>>Preço de Venda = "+cValToChar(_nPrcVen)+"<<<----- ")
			AAdd( (oHtml:ValByName( "p.prcVenda"   )), cValToChar(_nPrcVen)) 
			//conout("END!!!!!!")
		Next

		oHtml:ValByName( "ORIENTACAO", _sOrienta)

	Case _sTpMail == "PROMO" .And. Len(_aC6DifPrc) > 0  //Pedido com Preços Promocionais
		_sLayout  := "ItensComDescontoPromo.html"
		_sSubject := "DIWIBOM - Pedido B2B com Desconto Promocional"
		_sDest    := "ti@diwibom.com.br;amanda@diwibom.com.br"
		//_sCC      := "valmor.marchi@dwtti.com.br"
		
		oProcess:NewTask("INDE", "\workflow\fontes\"+_sLayout) 
		oHtml := oProcess:oHTML
		oHtml:ValByName( "USUARIO", "Amanda")
		oHtml:ValByName( "pedido", _sNumPed)
		oHtml:ValByName( "cliente", uPPER(_sCodCli+" - "+_sNomeCli))
		
		For _nX := 1 to Len(_aC6DifPrc)
			_sIdPromo  := " "
			_sNomeProm := " "

			_nPrcVen := _aC6DifPrc[_nX][15][02] - (_aC6DifPrc[_nX][14][02] / _aC6DifPrc[_nX][05][02]) //Preço tabela - (Desconto Total no Item / Qtd do item)
			
			For _nY := 1 to Len(_aInfoProm)
				
				If _aInfoProm[_nY][01] == _aC6DifPrc[_nY][01][02]
					_sIdPromo  :=  Alltrim(_aInfoProm[_nY][02])
					_sNomeProm :=  Alltrim(_aInfoProm[_nY][03])
					Exit
				EndIf

			Next
			
			AAdd( (oHtml:ValByName( "p.produto"   )), Alltrim(_aC6DifPrc[_nX][02][02])+" - "+Alltrim(_aC6DifPrc[_nX][03][02]))
			AAdd( (oHtml:ValByName( "p.prcTabela" )), cValtoChar(_aC6DifPrc[_nX][15][02]))
			AAdd( (oHtml:ValByName( "p.prcVenda"  )), cValToChar(_nPrcVen))
			AAdd( (oHtml:ValByName( "p.idPromo"   )), _sIdPromo)
			AAdd( (oHtml:ValByName( "p.nomePromo" )), _sNomeProm)
			 
		Next
	Case _sTpMail == "INATIVO"
		_sLayout := 'B2BClienteInativo.html'
		_sSubject := "DIWIBOM - B2B - Cliente INATIVO
		_sOrienta := " "
		_sDest    := "ti@diwibom.com.br;suporte.ti@diwibom.com.br"
		//_sCC      := "valmor.marchi@dwtti.com.br"

		oProcess:NewTask("INAT", "\workflow\fontes\"+_sLayout) 
		oHtml := oProcess:oHTML
		oHtml:ValByName( "USUARIO", "")
		
			
		//AAdd( (oHtml:ValByName( "p.pedido"   )), _sIdB2b) 
		//AAdd( (oHtml:ValByName("P.CNPJ")), _sCnpj) 
		//AAdd( (oHtml:ValByName("P.CLIENTE")), _sNomeCli )

		oHtml:cbUFFER := STRTRAN(oHtml:cbUFFER,"P.CNPJ!",_sCnpj)
		oHtml:cbUFFER := STRTRAN(oHtml:cbUFFER,"P.CLIENTE!",_sNomeCli)

		oHtml:ValByName( "ORIENTACAO", _sOrienta)
	
	Case _sTpMail == "CNPJ_DUPLICADO"
		_sLayout := 'B2BClienteCnpjDuplicado.html'
		_sSubject := "DIWIBOM - B2B - Cliente CNPJ Duplicado
		_sOrienta := " "
		_sDest    := "ti@diwibom.com.br;suporte.ti@diwibom.com.br"
		//_sCC      := "luciano.souza@dwtti.com.br"

		oProcess:NewTask("CNPJ_DUPLICADO", "\workflow\fontes\"+_sLayout) 
		oHtml := oProcess:oHTML
		oHtml:ValByName( "USUARIO", "")

		VarInfo( "_sCnpj 1", _sCnpj )

			
		//AAdd( (oHtml:ValByName( "p.pedido"   )), _sIdB2b) 
		//AAdd( ((oHtml:ValByName( "p.cnpj"   ))), _sCnpj) 
		//AAdd( ((oHtml:ValByName( "p.cliente"))), _sNomeCli )

		//soluçao paliativa 
		oHtml:cbUFFER := STRTRAN(oHtml:cbUFFER,"P.CNPJ!",_sCnpj) //sosys 10/12/24
		oHtml:cbUFFER := STRTRAN(oHtml:cbUFFER,"P.CLIENTE!",_sNomeCli)
		
		oHtml:ValByName( "ORIENTACAO", _sOrienta)	
		
	EndCase

	oProcess:cSubject := _sSubject
	oProcess:cFromName:= _sNomeFrom
	oProcess:cFromAddr:= _sFrom
	oProcess:cTo      := _sDest
	oProcess:cCC      := _sCC
	oProcess:Start()

	oProcess:Free()  	

Return



Static Function AtuPA1(_sFilial, _sCodCli, _sLojaCli,_nLimCred, _sTipo)
	Local _sStatus := ""
	Local _sCadOK := ""
	Local _sFinOK := ""
	
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(_sFilial + _sCodCli + _sLojaCli)
		_sStatus := PA1->PA1_STATOK
	Else
				
		If _sTipo == "I"
			_sStatus := "PEN"
		ElseIf _sTipo == "A" //Já existia cadastro no Protheus
			_sStatus := "APV"
			_sCadOK := "S"
			_sFinOK := "S"
		EndIf


		
		If _nLimCred <= 1
			_nLimCred := 0
		EndIf
		
	 	Reclock("PA1",.T.)
			PA1->PA1_FILIAL := _sFilial
			PA1->PA1_COD    := _sCodCli
			PA1->PA1_LOJA   := _sLojaCli
			PA1->PA1_STATOK := _sStatus
			PA1->PA1_VLRLC  := _nLimCred
			PA1->PA1_CADOK  := _sCadOK
			PA1->PA1_FINOK  := _sFinOK
			PA1->PA1_DTCAD  := Date() //20210726 - Marchi - Diogo solicitou que fosse salva a data que o cliente efetuou cadastro no B2B;
		MsUnlock()
	EndIf
	PA1->(DbCloseArea())

Return


Static Function MontaXML(_sOrderId,_sStatus,_sNomeStat,_dDtStatus)
	
	
	_sXml := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:trac="http://www.accurate.com/acec/TrackingServices" xmlns:trac1="http://www.accurate.com/acec/Tracking" xmlns:inv="http://www.accurate.com/acec/InvoiceInfo"> ' + CRLF
	_sXml += '   <soapenv:Body>                                                                                                                                                                                                                                ' + CRLF
	_sXml += '      <trac:captureTrackingRequest>                                                                                                                                                                                                              ' + CRLF
	_sXml += '         <trac1:trackingList>  
	_sXml += '				<trac1:tracking>												  ' + CRLF
	_sXml += '   				<trac1:orderId>'+Alltrim(_sOrderId)+'</trac1:orderId>                  ' + CRLF
	_sXml += '   				<trac1:controlPointId>'+Alltrim(_sStatus)+'</trac1:controlPointId>     ' + CRLF
	_sXml += '   				<trac1:controlPointNm>'+Alltrim(_sNomeStat)+'</trac1:controlPointNm>   ' + CRLF
	_sXml += '   				<trac1:occurrenceDt>'+Transform(DTOS(_dDtStatus),"@R 9999-99-99")+"T00:00:00.000-03:00"+'</trac1:occurrenceDt>       ' + CRLF
	_sXml += '				</trac1:tracking> 		' + CRLF
	_sXml := '         </trac1:trackingList>       ' + CRLF
	_sXml += '      </trac:captureTrackingRequest> ' + CRLF
	_sXml += '   </soapenv:Body>                   ' + CRLF
	_sXml += '</soapenv:Envelope>                  ' + CRLF
	
Return _sXml

Static Function AtuStatB2B(_sXmlEnv)
	Local _aRetPost := {}
	Local _aHeadRest := {}
	Local _lOkPost := .T.
	Local _lOk := .T.
	Local _sErro := ""
	Local _lRet := .F.
	
	Private cError := ""
	Private cWarning := ""
	
	//Monta o Cabeçalho Rest
	_aHeadRest := _Header()
		
	_aRetPost := apiPOST(_aHeadRest,_sXmlEnv)
			
	_lOkPost := _aRetPost[1]
	
	If _lOkPost
		_oXmlResp := XmlParser( _aRetPost[2], "_", @cError, @cWarning )
		If (_oXmlResp == NIL )
			_sLog := "	Falha ao gerar Objeto XML Response : "+cError+" / "+cWarning+" " + CRLF
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		Endif
		_lOk := VldRetorno(_oXmlResp)
		  
		If _lOk
			_lRet := .T.
			_sLog := "Sucesso POST Tracking"
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		EndIf
	Else
		_lRet := .F.
		_sErro := _aRetPost[2]
		_sLog := "	Erro envio POST Tracking " + _sEnter
		_sLog += "Erro ==> "+_sErro
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	EndIf		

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
	
	//Descomentar para debug
	//Return _sRetorno := { .T., '<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"><env:Body><captureTrackingResponse xmlns="http://www.accurate.com/acec/TrackingServices"><success>true</success></captureTrackingResponse></env:Body></env:Envelope>'}	

	Local _sUrlGET := "https://hub.infracommerce.com.br/b2b"//"http://hub-unilever-hom.ifcshop.com.br/b2b"
	Local _oRestClient as Object
	Local _sPutErro := ""
	Local _sRetorno := ""
	        
    _oRestClient := FWRest():New(_sUrlGET)
    _oRestClient:setPath("/tracking")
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


Static Function VldRetorno(_oXmlRet)
	Local _lRet := .F.
	Local _sLog := ""
	Local _oXml as Object
	
	_oXml := _oXmlRet:_Env_Envelope:_Env_Body:_captureTrackingResponse
	
	_sResposta := _oXml:_Success:Text	
	
	If UPPER(_sResposta) == "TRUE"
		_lRet := .T.
	Else
		_sLog := "	Erro no Retorno: " + _sResposta
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
	EndIf

Return _lRet


Static Function AtuCadCli(_oXmlCli)
	Local _aAreaAtuC := GetArea()
	Local _aRet := {}

	_sCGC      := _oXmlCli:_DocumentNumber:Text
	
	/* //20211222 - Marchi - Tratamento na rotina para verificar se existe cadastro do cliente. Substituido o bloco de código abaixo pelo bloco de código seguinte
	_sCodCli := Posicione("SA1",3,xFilial("SA1")+_sCGC,"A1_COD")	
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	if dbSeek(xFilial("SA1")+_sCodCli)
		Reclock("SA1",.F.)
			SA1->A1_B2B := '1' //cliente utiliza B2B
		SA1->(MsUnlock())
		If SA1->A1_MSBLQL = "1"
			_aRet := {.F.,"    ERRO cliente INATIVO: ==> "+ ALLTRIM(SA1->A1_COD)+" - "+ALLTRIM(SA1->A1_NOME) }
		Else
			_sLog := "    Cliente ALTERADO com Sucesso: ==> "+ ALLTRIM(SA1->A1_COD)+" - "+ALLTRIM(SA1->A1_NOME)				
			_aRet := {.T., _sLog}
		EndIf
	else
		_sLog := "    ERRO ao atualizar cliente: ==> "+ ALLTRIM(SA1->A1_COD)+" - "+ALLTRIM(SA1->A1_NOME)				
		_aRet := {.F., _sLog}
	endIf

	
	If _aRet[1]
    	//Se não existir o cliente cadastrado na PA1, inclui
		If Empty(Posicione("PA1",1,xFilial("PA1")+ SA1->A1_COD + SA1->A1_LOJA, "PA1_COD"))
			//Atualiza dados do cliente na PA1
			AtuPA1(SA1->A1_FILIAL, SA1->A1_COD, SA1->A1_LOJA,SA1->A1_LC, "A")
		EndIf

    	//Envia e-mail para setores de cadastro: Cadastro e Financeiro
    	//SendMail(SA1->A1_COD, SA1->A1_NOME,"")    
   EndIf
	*/

	DbSelectArea("SA1")
	DbSetOrder(3)
	dbSeek(xFilial("SA1")+_sCGC)
	While SA1->(!EOF()) .And. Alltrim(SA1->A1_CGC) == Alltrim(_sCGC)
		
		If SA1->A1_MSBLQL <> "1"
			Reclock("SA1",.F.)
				SA1->A1_B2B := '1' //cliente utiliza B2B
			SA1->(MsUnlock())

			_sLog := "    Cliente ALTERADO com Sucesso: ==> "+ ALLTRIM(SA1->A1_COD)+" - "+ALLTRIM(SA1->A1_NOME)				
			_aRet := {.T., _sLog}

		Else
			_aRet := {.F.,"    ERRO cliente INATIVO: ==> "+ ALLTRIM(SA1->A1_COD)+" - "+ALLTRIM(SA1->A1_NOME) }
			Exit
		EndIf

		If _aRet[1]
			//Se não existir o cliente cadastrado na PA1, inclui
			If Empty(Posicione("PA1",1,xFilial("PA1")+ SA1->A1_COD + SA1->A1_LOJA, "PA1_COD"))
				//Atualiza dados do cliente na PA1
				AtuPA1(SA1->A1_FILIAL, SA1->A1_COD, SA1->A1_LOJA,SA1->A1_LC, "A")
			EndIf
		
			Exit //20211222 - Marchi - Sai do Loop caso localize o primeiro cadastro ativo
   		EndIf
	End

	If !_aRet[1]
		//Envia e-mail informando que o cliente está INATIVO no sistema
		SendMail2("INATIVO",,,Alltrim(SA1->A1_NOME),,,, Alltrim(SA1->A1_CGC))
	EndIf
	
	RestArea(_aAreaAtuC)

Return _aRet


Static Function ValidaIE(_sNumIE, _sUF)
	Local _sIE :=  Iif(Empty(_sNumIE),"ISENTO",_sNumIE) //Validação SOSYS-Sérgio: 28/03/24 = Verifica se esta vazio a Inscrição estadual, se sim ele recebe ISENTO, se não só recebe a inscrição
	
	If Empty(_sNumIE).Or. _sNumIE == "0"
	   _sIE := "ISENTO"
	End
	
	//Valida se a Inscr. Estadual é valida
	If !(IE(_sNumIE,_sUF))
		_sIE := "ISENTO"
	EndIf


Return _sIE
