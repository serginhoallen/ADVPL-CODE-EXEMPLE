#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
#include "restful.ch"
#Include "XMLXFUN.CH"


/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B03()                                                      									|
| Autor: Valmor Marchi                                              											|
| Data:  05/05/2020                                                   										|
| Desc:  Webservice RESTFUL de integração de PAGAMENTOS vindos do B2B da Unilever  						|
|		 (Infracommerce)																										|
|		 Endpoint: https://api.diwibom.com.br:9910/PAYMENTSERVICES.apw							    			|
|		 																															|																									|
| Alterações .:  /                                                            							|
*--------------------------------------------------------------------------------------------------*/

WSRESTFUL PAYMENTSERVICES DESCRIPTION "Classe para Pagamentos"

WSMETHOD POST DESCRIPTION "Integração de Pagamentos" WSSYNTAX "/CONFIRMPAYMENT" path "/CONFIRMPAYMENT"

END WSRESTFUL

WSMETHOD POST WSSERVICE PAYMENTSERVICES
	Local _sResposta := ""
	Local cError     as char
	Local cWarning   as char
	Local _sContType as char
	Local _sXml      as char	
	Local _lStatus   as char
	Local _oXml      as object
	
	//Private _sLocalPath := "\Log_Integracao_B2B\B2B_Pagamento.log"
	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Pagamento.log"

	_sLog := ">>> INICIO Integracao de PAGAMENTOS..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
	_sContType := self:getHeader("Content-Type")
	
	self:setHeader("Accept", APPLICATION_XML)
	
	If _sContType != nil .and. APPLICATION_XML $ Lower(_sContType)
	    cError   := ""
	    cWarning := ""
	    
	    _sStringXML :=  self:getContent()
	    _sStringXML := StrTran(UPPER(_sStringXML), "PAY:", "")
	   
	    _oXml := XmlParser( _sStringXML, "_", @cError, @cWarning )
	    
		If (_oXml == NIL )
			conout("Falha ao gerar Objeto XML : "+cError+" / "+cWarning)
			_sStatus := "ERRO"
			_sResposta := "Falha ao gerar Objeto XML"
			conout("Falha ao gerar Objeto XML")
			self:setStatus(400)
		Else
			_sResposta := ConfirmPag(_oXml)
			
			If !("ERRO" $ UPPER(_sResposta)) 
				self:SetStatus(200)
				_lStatus := 'true'
				
			Else
				self:setStatus(400)
				_lStatus := 'false'
			EndIf
		Endif
		
		_sXml := ' <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wsa="http://www.w3.org/2005/08/addressing"> '
		_sXml += '    <env:Body> '
		_sXml += '       <confirmPaymentResponse xmlns="http://www.accurate.com/acec/PaymentServices"> '
		_sXml += '          <success>'+_lStatus+'</success> '
		If _lStatus = 'false'
		_sXml += '			<message>'+_sResposta+'</message> '
		EndIf
		_sXml += '       </confirmPaymentResponse> '
		_sXml += '    </env:Body> '
		_sXml += ' </env:Envelope> '

		_sLog := "XML Resposta ==> "+ _sXml
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)	
		
		::SetResponse(_sXml)		
	
	Else
	   self:setStatus(400)  
	Endif
	
	If !("ERRO" $ UPPER(_sResposta))
		
		_sB2BID := _oXml:_Soapenv_Envelope:_Soapenv_Body:_ConfirmPaymentRequest:_OrderId:Text
		_sStatsPay := _oXml:_Soapenv_Envelope:_Soapenv_Body:_ConfirmPaymentRequest:_Status:Text

		DbSelectArea("SC5")
		DbSetOrder(11)	
  
		If DbSeek(xFilial("SC5")+_sB2BID)
				
			//Efetua a liberação do pedido de venda caso Aprovado o Pagamento //REVER ROTINA PARA LIBERAÇÃO DO PEDIDO
			_sCodCli := SC5->C5_CLIENTE
			_sLoja   := SC5->C5_LOJACLI
			_sNumPed := SC5->C5_NUM
			
			

			If UPPER(_sStatsPay) = "AP" .And. SC5->C5_LIBEROK <> 'S'
				_sLog := "Liberando pedido _sB2BID..."
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				_LibPedido(_sNumPed)
			EndIf

			SC5->(DbCloseArea())

			If UPPER(_sStatsPay) = "RP"
				_sLog := "Cancelando pedido _sB2BID..."
				U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				
				U_DWPB2B09(_sCodCli, _sLoja,_sNumPed,"CAN",.T.)
				//CancPed(SC5->C5_CLIENTE, SC5->C5_LOJACLI,"CAN")			
			EndIf
		EndIf
	EndIf

	
	_sLog := ">>> FIM Integracao de PAGAMENTOS..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)

Return .T.

Static Function ConfirmPag(_oReqXML)
	Local _oXml
	Local _sB2BPedId := ""
	lOCAL _sStatsPay := ""
	//Local _sQuery    := ""
	Local _sRet      := ""
	
	_oXml := _oReqXML:_Soapenv_Envelope:_Soapenv_Body:_ConfirmPaymentRequest
	
	//Id do pedido no B2B
	_sB2BPedId := _oXml:_OrderId:Text
	_sStatsPay := _oXml:_Status:Text
	
	_sLog := "    Gravando confirmacao/rejeicao pedido ID ==> "+_sB2BPedId+" Status do Pagamento => "+_sStatsPay
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
	DbSelectArea("SC5")
	DbSetOrder(11)	
  
	If DbSeek(xFilial("SC5")+_sB2BPedId)
		Reclock("SC5",.F.)
			SC5->C5_B2BPAY := _sStatsPay
			SC5->C5_DTSTATS := DTOS(Date())	
			If _sStatsPay == "AP"
				SC5->C5_MENNOTA := "COMPRA B2B PAGAMENTO JA REALIZADO"	
			Endif	
		MsUnlock("SC5")
		
		/*
		//Verifica se existe Nota Fiscal emitida e atualiza o status do pagamento
		_sQuery := " SELECT F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA 		 " + CRLF
		_sQuery += "   FROM SF2010  SF2                    			 " + CRLF
		_sQuery += "      , SD2010  SD2                    			 " + CRLF
		_sQuery += "   WHERE SF2.D_E_L_E_T_ = ''           			 " + CRLF
		_sQuery += "     AND SD2.D_E_L_E_T_ = ''           			 " + CRLF
		_sQuery += "     AND F2_DOC = D2_DOC               			 " + CRLF
		_sQuery += "     AND F2_SERIE = D2_SERIE           			 " + CRLF
		_sQuery += "     AND F2_CLIENTE = D2_CLIENTE       			 " + CRLF
		_sQuery += "     AND F2_LOJA = D2_LOJA             			 " + CRLF
		_sQuery += "     AND D2_PEDIDO = '"+SC5->C5_NUM+"' 			 " + CRLF
		_sQuery += "     GROUP BY F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA " + CRLF
		_sQuery := ChangeQuery(_sQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),'SQL_NF',.F.,.F.)
		
		If !SQL_NF->(Eof())
		    DbSelectArea("SF2")
		    DbSetOrder(1)
		    If DbSeek(xFilial("SF2")+SQL_NF->F2_DOC+SQL_NF->F2_SERIE+SQL_NF->F2_CLIENTE+SQL_NF->F2_LOJA)
			Reclock("SF2",.F.)
				SF2->F2_B2BPAY  := _sStatsPay
				SF2->F2_DTSTATS := DTOS(Date())	
			MsUnlock("SF2")
			EndIf
			SF2->(DbCloseArea())
			
			//Verifica se possui título gerado e atualiza o status do pagamento
			DbSelectArea("SE1")
		    DbSetOrder(2)
		    If DbSeek(xFilial("SE1")+SQL_NF->F2_CLIENTE+SQL_NF->F2_LOJA+SQL_NF->F2_SERIE+SQL_NF->F2_DOC)
			Reclock("SE1",.F.)
				SE1->E1_B2BPAY  := _sStatsPay
				SE1->E1_DTSTATS := DTOS(Date())	
			MsUnlock("SE1")
			EndIf
			SE1->(DbCloseArea())
		EndIf
		SQL_NF->(DbCloseArea())
		*/

		SC5->(DBCLOSEAREA())

	Else
		conout("Erro: Pedido inexistente no ERP")
		_sRet := "Erro: Pedido inexistente no ERP"
	EndIf
	
Return _sRet


Static Function CancPed(_sCodCli, _sLojaCli,_sStatus)
	Local _sQuery := ""
	
	_sQuery := " SELECT *                            " + CRLF
	_sQuery += "   FROM "+RetSqlName("SC5")+" SC5    " + CRLF
	_sQuery += "  WHERE "+RetSqlCond("SC5")+"      " + CRLF
	_sQuery += "    AND C5_CLIENTE = '"+_sCodCli+"'  " + CRLF
	_sQuery += "    AND C5_LOJACLI = '"+_sLojaCli+"' " + CRLF
	_sQuery += "    AND C5_B2BPAY <> 'AP'       		 " + CRLF //Pedidos com pagamento confirmado não serão encerrados
	_sQuery += "    AND C5_B2BPDID <> '' " + CRLF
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
				MaResDoFat() //Elimina Residuo (ESTA ROTINA NÃO FUNCIONOU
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


Static Function _LibPedido(cPedido)
    Local aArea     := GetArea()
    Local aAreaC5   := SC5->(GetArea())
    Local aAreaC6   := SC6->(GetArea())
    Local aAreaC9   := SC9->(GetArea())
    Local aAreaAux  := {}

    Default cPedido := ""
     


	  conout("##################  ENTROU NA LIBERAÇÃO DO PEDIDO ####################")
    DbSelectArea('SC5')
    SC5->(DbSetOrder(1)) //C5_FILIAL + C5_NUM
    SC5->(DbGoTop())
     
    DbSelectArea('SC6')
    SC6->(DbSetOrder(1)) //C6_FILIAL + C6_NUM + C6_ITEM
    SC6->(DbGoTop())
 
    DbSelectArea('SC9')
    SC9->(DbSetOrder(1)) //C9_FILIAL + C9_PEDIDO + C9_ITEM
    SC9->(DbGoTop())
     
    //Se conseguir posicionar no pedido
    If SC5->(DbSeek(FWxFilial('SC5') + cPedido))
			conout("##################  POSICIONOU NO PEDIDO ####################")
        //Se conseguir posicionar nos itens do pedido
        If SC6->(DbSeek(FWxFilial('SC6') + cPedido))
            aAreaAux := SC6->(GetArea())
     
            //Percorre todos os itens
            While ! SC6->(EoF()) .And. SC6->C6_FILIAL = FWxFilial('SC6') .And. SC6->C6_NUM == cPedido
					 conout("##################  POSICIONOU NOS ITENS DO PEDIDO ####################")
                //Posiciona na liberação do item do pedido e estorna a liberação
                SC9->(DbSeek(FWxFilial('SC9')+SC6->C6_NUM+SC6->C6_ITEM))
                While  (!SC9->(Eof())) .AND. SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM) == FWxFilial('SC9')+SC6->(C6_NUM+C6_ITEM)
                    conout("##################  TENTOU ESTORNAR OS ITENS ####################")
						  SC9->(a460Estorna(.T.))
                    SC9->(DbSkip())
                EndDo
     
                SC6->(DbSkip())
            EndDo
     
            RecLock("SC5", .F.)
                C5_LIBEROK := ""
            SC5->(MsUnLock())

				//Percorre todos os itens
            RestArea(aAreaAux)
            While ! SC6->(EoF()) .And. SC6->C6_FILIAL = FWxFilial('SC6') .And. SC6->C6_NUM == cPedido
					conout("##################  TENTOU LIBERAR OS ITENS DO PEDIDO "+SC6->C6_PRODUTO+" ####################")
               //StaticCall(FATXFUN, MaGravaSC9, SC6->C6_QTDVEN, cBlqCred, cBlqEst, aLocal)
				MaLibDoFat(SC6->(Recno()),SC6->C6_QTDVEN,,,,,,SC6->C6_QTDVEN) 
				Begin Transaction
					SC6->(MaLiberOk({SC6->C6_NUM},.F.))  
				End Transaction 

               SC6->(DbSkip())
            EndDo
        EndIf
    EndIf
 
    RestArea(aAreaC9)
    RestArea(aAreaC6)
    RestArea(aAreaC5)
    RestArea(aArea)
Return
