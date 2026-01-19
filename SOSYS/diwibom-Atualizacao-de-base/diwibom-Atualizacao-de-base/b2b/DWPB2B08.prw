#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RESTFUL.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)

/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B08()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  18/08/2020                                                   								|
| Desc:  Rotina de integração de TRACKING enviada ao B2B da Unilever (Infracommerce)				|
|																									|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

User Function DWPB2B08(_sPedido)
	Local _sLog := ""
	
	Private _sLocalPath := "\Log_Integracao_B2B"
	Private _sArqLog := "B2B_Tracking.log"
	Private cError := ""
	Private cWarning := ""	
	
	Default _sPedido := ""
	
	//Para execução Manual
	_sPedido := "99LXEA"

	lMenu := .f.
	If Select("SX2") <> 0
	lMenu := .t.
	Endif
	
	If !lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT" TABLES "SB1","SD2","SC5"
	EndIf
	
	_sLog := ">>> INICIO Integração de Tracking..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
	IF VALTYPE(_sPedido) == "A" //Necessário colocar este tratamento, pois quando é chamado pelo SCHEDULE, se a função solicita parâmetro, o Protheus envia um ARRAY
		_sPedido := ""
	Endif

	//Atualiza Status Pedidos "Limite de Crédito Aprovado"
	VldLCFatur(_sPedido)
	
	//Atualiza Status Pedidos "Em Separação"
	VldLibPdv(_sPedido)
	
	//Atualiza Status Pedidos "Nf Emitida"
	VldEmissNF(_sPedido)
	
	//Atualiza Status Pedidos "Pedido Faturado"
	VldFatur(_sPedido)
	
	//Atualiza Status Pedidos "Entrega Concluída"
	VldEntrega(_sPedido)
	
	_sLog := ">>> FIM Integração de Tracking..."
	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	
	If !lMenu	
		RESET ENVIRONMENT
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

Static Function VldLCFatur(_sPedido)
	Local _sQuery := ""

    _sQuery := "SELECT R_E_C_N_O_ RECNO,C5_NUM,C5_B2BPDID,C5_B2BSTAT,C5_NOTA,C5_B2BDCAN " + CRLF
    _sQuery += "  FROM "+RetSqlName("SC5")+" SC5   " + CRLF
    _sQuery += " WHERE "+RetSqlCond("SC5")+"       " + CRLF
	_sQuery += " AND C5_NOTA IN ('','XXXXXXXXX')    "    + CRLF //teste? comente
    _sQuery += " AND C5_B2BPDID <> ''"     + CRLF
    _sQuery += " AND C5_B2BPAY  IN ('','AP')"        	    + CRLF
    _sQuery += " AND C5_B2BSTAT  IN ('','MNA','MAP', 'CAN','ENT')	" + CRLF 
    _sQuery += " AND C5_B2BDCAN = ''	" + CRLF
	_sQuery += " AND C5_EMISSAO >= '20240801'     		" + CRLF 
    //_sQuery += " 	AND C5_NUM = '99HCWD' "+ CRLF  // 18 que estão aguardando a reintegração

	If !Empty(_sPedido)
		_sQuery += " AND C5_NUM = '"+_sPedido+"'	" + CRLF
	EndIf
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'SQL_SC5', .F., .T.)
	
	While !SQL_SC5->(EOF())
		//DbGoTo(SQL_SC5->RECNO)
		
		_sNumPed   := SQL_SC5->C5_NUM
		_sOrderId  := SQL_SC5->C5_B2BPDID
		_sPdvRecno := SQL_SC5->RECNO
		
		_sStatus := SQL_SC5->C5_B2BSTAT
		
		//Monta o XML para Envio
		_aRetXml := MontaXML(_sNumPed,_sOrderId,_sPdvRecno,_sStatus)
		
		If _aRetXml[1]
			//Envia os dados ao B2B com o status atual dos pedidos
			AtuStatB2B(_aRetXml[2],_aRetXml[3] ) //(XML de Envio, Array Pedidos Alterados)
		Else
		 	_sLog := "Não há alterações de TRACKING de pedidos a serem enviadas"
		 	U_GravaLog(_sLocalPath,_sArqLog,_sLog)		
		EndIf
		
		SQL_SC5->(DbSkip())
	End
	SQL_SC5->(DbCloseArea())

Return



Static Function VldLibPdv(_sPedido)
	Local _sQuery := ""

    _sQuery := "SELECT R_E_C_N_O_ RECNO,C5_NUM,C5_B2BPDID,C5_B2BSTAT,C5_NOTA,C5_B2BDCAN " + CRLF
    _sQuery += " FROM "+RetSqlName("SC5")+" SC5   " + CRLF
    _sQuery += " WHERE "+RetSqlCond("SC5")+"       " + CRLF
    _sQuery += " AND C5_LIBEROK = 'S'       		" + CRLF
    _sQuery += " AND C5_EMISSAO > '20240801' 	" + CRLF
    _sQuery += " AND C5_B2BPDID <>  ''          	" + CRLF
    _sQuery += " AND C5_B2BPAY = 'AP'        	   " + CRLF
    _sQuery += " AND C5_B2BSEP = 'S'         	   " + CRLF 
    _sQuery += " AND C5_B2BSTAT  NOT IN ('CAN')" + CRLF   

	If !Empty(_sPedido)
		_sQuery += " AND C5_NUM = '"+_sPedido+"'	" + CRLF
	EndIf
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'SQL_SC5', .F., .T.)

	While !SQL_SC5->(EOF())
	   
		// DWT Luciano - 20230711
		// SQL_SC5->(DbGoTop())
		SQL_SC5->(DbGoTo(SQL_SC5->RECNO))
		
		_sNumPed   := SQL_SC5->C5_NUM
		_sOrderId  := SQL_SC5->C5_B2BPDID
		_sPdvRecno := SQL_SC5->RECNO
		

		If SC5->C5_B2BSTAT == "CAN"
			_sStatus := "CAN"
		Else
			_sStatus := "WMS"   //valida o status, o tornando como WMS
			
		EndIf
		
		//Monta o XML para Envio
		_aRetXml := MontaXML(_sNumPed,_sOrderId,_sPdvRecno,_sStatus)  //Prepara montar o  xml
		
		If _aRetXml[1]
			//Envia os dados ao B2B com o status atual dos pedidos
			AtuStatB2B(_aRetXml[2],_aRetXml[3] ) //(XML de Envio, Array Pedidos Alterados)
		Else
		 	_sLog := "Não há alterações de TRACKING de pedidos a serem enviadas"
		 	U_GravaLog(_sLocalPath,_sArqLog,_sLog)		
		EndIf
		
	
    	SQL_SC5->(DbSkip())
		
	End
	SQL_SC5->(DbCloseArea())
	
Return


Static Function VldEmissNF(_sPedido)
	Local _sQuery := ""

	_sQuery := " SELECT SC5.R_E_C_N_O_ RECNO,C5_NUM, C5_B2BPDID,C5_B2BSTAT        " + CRLF
	_sQuery += "   FROM "+RetSqlName("SC5")+" SC5               " + CRLF
	_sQuery += "      , "+RetSqlName("SC6")+" SC6               " + CRLF
	_sQuery += "  WHERE "+RetSqlCond("SC5")+"                   " + CRLF
	_sQuery += "    AND "+RetSqlCond("SC6")+"                   " + CRLF
	_sQuery += "    AND C5_NUM = C6_NUM                         " + CRLF	
	_sQuery += "    AND C5_B2BPDID <> ''                        " + CRLF
	_sQuery += "    AND C5_B2BSEP  = 'S'     					" + CRLF //Já foi enviado Status de "Em Separação"
	_sQuery += "    AND C5_B2BFAT  = 'N'     					" + CRLF //Não foi enviado Status de "Faturado"
    _sQuery += "    AND C5_EMISSAO > '20240801'               " + CRLF 
   // _sQuery += "  AND C5_NUM = '99HCWD'" + CRLF
	If !Empty(_sPedido)
		_sQuery += " AND C5_NUM = '"+_sPedido+"'	" + CRLF
	EndIf

	_sQuery += " GROUP BY SC5.R_E_C_N_O_,C5_NUM, C5_B2BPDID,C5_B2BSTAT   " + CRLF
	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_FATPARC', .F., .T.)
	
	While !_FATPARC->(EOF())
		
		DbSelectArea("SD2")
		SD2->(DbSetOrder(8))
		SD2->(DbGoTop())
		
		_sNumPed   := _FATPARC->C5_NUM
		_sOrderId  := _FATPARC->C5_B2BPDID
		_sPdvRecno := _FATPARC->RECNO
		
		If _FATPARC->C5_B2BSTAT == "CAN"
			_sStatus := "CAN"
		Else
			_sStatus := "NFS"
		EndIf
		
		//Valida se existe NF para este pedido
		If SD2->(DbSeek(xFilial("SD2")+_sNumPed)) //D2_FILIAL+D2_PEDIDO+D2_ITEMPV
			
			//Valida se a NF está Autorizada
			_sQuery := "SELECT NFE_CHV                 " + CRLF
			_sQuery += "  FROM SPED054                 " + CRLF
			_sQuery += " WHERE D_E_L_E_T_ = ''         " + CRLF
			_sQuery += "   AND CSTAT_SEFR = '100'      " + CRLF  //100 = Autorizada
			_sQuery += "   AND NFE_ID = '"+SD2->D2_SERIE+SD2->D2_DOC+"' " + CRLF
			DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_NFAUTOR', .F., .T.)
			
			If _NFAUTOR->(EOF())
				_NFAUTOR->(DbCloseArea())
				_FATPARC->(DbSkip())
				Loop
			EndIf
         
		Else
			_FATPARC->(DbSkip())
			Loop
		Endif		
		
		//Monta o XML para Envio
		_aRetXml := MontaXML(_sNumPed,_sOrderId,_sPdvRecno,_sStatus)
		
		If _aRetXml[1]
			//Envia os dados ao B2B com o status atual dos pedidos
			AtuStatB2B(_aRetXml[2],_aRetXml[3] ) //(XML de Envio, Array Pedidos Alterados)
		Else
		 	_sLog := "Não há alterações de TRACKING de pedidos a serem enviadas"
		 	U_GravaLog(_sLocalPath,_sArqLog,_sLog)		
		EndIf
        
		
		_FATPARC->(DbSkip())
		SD2->(DbCloseArea())
		_NFAUTOR->(DbCloseArea())
		
	End
	_FATPARC->(DbCloseArea())
Return

Static Function VldFatur(_sPedido)
	Local _sQuery := ""
	Local _sNumPed := ""
	Local _sOrderId := ""
	Local _sPdvRecno := ""	
	
	_sQuery := "  SELECT SC5. R_E_C_N_O_ RECNO, C5_NUM,C5_B2BPDID,C5_B2BSTAT  " + CRLF
	_sQuery += "    FROM "+RetSqlName("SC5")+" SC5          " + CRLF
	_sQuery += "   WHERE "+RetSqlCond("SC5")+"  			" + CRLF
	_sQuery += "     AND C5_NOTA <> ''        				" + CRLF //Pedido com Nota Emitida
	_sQuery += "     AND C5_B2BPDID <> ''     				" + CRLF //Pedido é do B2B
	_sQuery += "     AND C5_B2BSEP = 'S'      				" + CRLF //Já foi enviado Status de "Em Separação"
	_sQuery += "     AND C5_B2BNFOK = 'S'     				" + CRLF //Já foi enviado Status de "NF Emitida"
	//_sQuery += "     AND C5_B2BFAT = 'N'     				" + CRLF //Não foi enviado Status de "Faturado"	
	_sQuery += "     AND C5_B2BFAT = 'S'     				" + CRLF //Não foi enviado Status de "Faturado"	
	_sQuery += "     AND C5_EMISSAO >= '20240801'     		" + CRLF 
    //_sQuery += "  AND C5_NUM = '99HCWD'" + CRLF


	If !Empty(_sPedido)
		_sQuery += " AND C5_NUM = '"+_sPedido+"'	" + CRLF
	EndIf
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'SQL_FAT', .F., .T.)

	While !SQL_FAT->(EOF())

		_sNumPed   := SQL_FAT->C5_NUM
		_sOrderId  := SQL_FAT->C5_B2BPDID
		_sPdvRecno := SQL_FAT->RECNO
		
		If SQL_FAT->C5_B2BSTAT == "CAN"
			_sStatus := "CAN"
		Else 
			_sStatus := "FAT"
		EndIf
		
		//Monta o XML para Envio
		_aRetXml := MontaXML(_sNumPed,_sOrderId,_sPdvRecno,_sStatus)
		
		If _aRetXml[1]
			//Envia os dados ao B2B com o status atual dos pedidos
			AtuStatB2B(_aRetXml[2],_aRetXml[3] ) //(XML de Envio, Array Pedidos Alterados)
		Else
		 	_sLog := "Não há alterações de TRACKING de pedidos a serem enviadas"
		 	U_GravaLog(_sLocalPath,_sArqLog,_sLog)		
		EndIf

		SQL_FAT->(DbSkip())
	End
	SQL_FAT->(DbCloseArea())

Return


Static Function VldEntrega(_sPedido)
	Local _sQuery := ""
	
	_sQuery += " SELECT DISTINCT SC5.R_E_C_N_O_ RECNO, C5_NUM,C5_B2BPDID, C5_B2BSTAT " + CRLF
	_sQuery += "   FROM "+RetSqlName("SF2")+" SF2  	" + CRLF
	_sQuery += "      , "+RetSqlName("SD2")+" SD2 	" + CRLF
	_sQuery += "      , "+RetSqlName("SC5")+" SC5  	" + CRLF
	_sQuery += "  WHERE "+RetSqlCond("SC5")+"   	" + CRLF
	_sQuery += "    AND "+RetSqlCond("SD2")+"  		" + CRLF
	_sQuery += "    AND "+RetSqlCond("SF2")+"  		" + CRLF
	_sQuery += "    AND D2_DOC = F2_DOC       " + CRLF
	_sQuery += "    AND D2_SERIE = F2_SERIE   " + CRLF
	_sQuery += "    AND D2_PEDIDO = C5_NUM    " + CRLF
	_sQuery += "    AND F2_CANHOTO <> ''      " + CRLF //só traz notas que tenham canhoto informado
	_sQuery += "    AND C5_NOTA <> ''         " + CRLF
	_sQuery += "    AND C5_B2BPDID <> ''      " + CRLF
	_sQuery += "    AND C5_B2BSEP  = 'S'      " + CRLF
	_sQuery += "    AND C5_B2BNFOK = 'S'      " + CRLF
	_sQuery += "    AND C5_B2BFAT = 'S'       " + CRLF
	_sQuery += "    AND C5_B2BENT2 = 'N'      " + CRLF
	_sQuery += "     AND C5_EMISSAO >= '20240801'     		" + CRLF 
	//_sQuery += "    AND C5_B2BENT2 = 'S'      " + CRLF

	
	If !Empty(_sPedido)
		_sQuery += " AND C5_NUM = '"+_sPedido+"'	" + CRLF
	EndIf
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'SQL_SF2', .F., .T.)
	
	While !SQL_SF2->(EOF())
		
		_sNumPed   := SQL_SF2->C5_NUM
		_sOrderId  := SQL_SF2->C5_B2BPDID
		_sPdvRecno := SQL_SF2->RECNO
        	
		If SQL_SF2->C5_B2BSTAT == "CAN"
			_sStatus := "CAN"
		Else 
			_sStatus := "ENT"
		EndIf
		
		//Monta o XML para Envio
		_aRetXml := MontaXML(_sNumPed,_sOrderId,_sPdvRecno,_sStatus)
		
		If _aRetXml[1]
			//Envia os dados ao B2B com o status atual dos pedidos
			AtuStatB2B(_aRetXml[2],_aRetXml[3] ) //(XML de Envio, Array Pedidos Alterados)
		Else
		 	_sLog := "Não há alterações de TRACKING de pedidos a serem enviadas"
		 	U_GravaLog(_sLocalPath,_sArqLog,_sLog)		
		EndIf

		SQL_SF2->(DbSkip())
		
		
		
	End
	SQL_SF2->(DbCloseArea())
	
Return


Static Function MontaXML(_sNumPed,_sOrderId,_sPdvRecno,_sStatus)
	Local _sXmlEnvio := ""
	Local _dDtStatus := STOD("")
	Local _sNomeStat := ""
	Local _lSend := .F.
	Local _aDadosEnv := {}
	Local _aPedAlter := {}
	
	_sXmlEnvio := MontaCabec()   // monta o cabeçalho
	
	_dDtStatus := dDataBase //Date() voltar 
	
	Do Case
			Case _sStatus == 'CAN'
		 		_sNomeStat := "Pedido Cancelado"
		 	Case _sStatus == 'MAP'
		 		_sNomeStat := "Limite de Credito Aprovado"
		 	Case _sStatus == 'MAN'
		 		_sNomeStat := "Limite de Credito Reprovado"
		 	Case _sStatus == 'WMS'
		 		_sNomeStat := "Em Separacao"  //definindo o wms como separação
		 	Case _sStatus == "NFS"  
		 		_sNomeStat := "Nota Fiscal Emitida"
		 	Case _sStatus == "FAT"
		 		_sNomeStat := "Pedido Faturado"
		 	Case _sStatus == "ETR"
		 		_sNomeStat := "Entregue a Transportadora"
		 	Case _sStatus == "ENT"
		 		_sNomeStat := "Pedido Entregue"
	Endcase

	aADD(_aPedAlter,{_sPdvRecno,_sStatus}) 
	
	_sXmlEnvio += MontaCorpo(_sNumPed,_sOrderId,_sStatus,_sNomeStat,_dDtStatus) //prepara para montar o corpo do xml
	_lSend := .T.
	
	_sXmlEnvio += MontaRodap()
	
	_aDadosEnv := {_lSend,_sXmlEnvio,_aPedAlter}
	
Return _aDadosEnv


Static Function MontaCabec()
	Local _sXml := ""
	
	_sXml := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:trac="http://www.accurate.com/acec/TrackingServices" xmlns:trac1="http://www.accurate.com/acec/Tracking" xmlns:inv="http://www.accurate.com/acec/InvoiceInfo"> ' + CRLF
	_sXml += '   <soapenv:Body>                                                                                                                                                                                                                                ' + CRLF
	_sXml += '      <trac:captureTrackingRequest>                                                                                                                                                                                                              ' + CRLF
	_sXml += '         <trac1:trackingList>                                                                                                                                                                                                                    ' + CRLF

Return _sXml

Static Function MontaCorpo(_sNumPed,_sOrderId,_sStatus,_sNomeStat,_dDtStatus)

	Local _sXml := ""
	Local _sQuery := ""
	
	_sXml := '<trac1:tracking>												  ' + CRLF
	_sXml += '   <trac1:orderId>'+Alltrim(_sOrderId)+'</trac1:orderId>                  ' + CRLF
	_sXml += '   <trac1:controlPointId>'+Alltrim(_sStatus)+'</trac1:controlPointId>     ' + CRLF
	_sXml += '   <trac1:controlPointNm>'+Alltrim(_sNomeStat)+'</trac1:controlPointNm>   ' + CRLF
	_sXml += '   <trac1:occurrenceDt>'+Transform(DTOS(_dDtStatus),"@R 9999-99-99")+"T00:00:00.000-03:00"+'</trac1:occurrenceDt>       ' + CRLF
	
	If _sStatus == "NFS" //se o status fom NFS ele monta o restanto do corpo
		
		_sQuery := " SELECT F2_FILIAL, F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA,F2_EMISSAO, F2_CHVNFE		" + CRLF
		_sQuery += "   FROM "+RetSqlName("SF2")+" SF2                                                      " + CRLF
		_sQuery += "      , "+RetSqlName("SD2")+" SD2                                                      " + CRLF
		_sQuery += "  WHERE "+RetSqlCond("SF2")+"                                             " + CRLF
		_sQuery += "    AND "+RetSqlCond("SD2")+"                                             " + CRLF
		_sQuery += "    AND F2_DOC = D2_DOC													" + CRLF
		_sQuery += "    AND F2_SERIE = D2_SERIE                                             " + CRLF
		_sQuery += "    AND F2_CLIENTE = D2_CLIENTE                                         " + CRLF
		_sQuery += "    AND D2_PEDIDO  = '"+_sNumPed+"'	                                    " + CRLF
		_sQuery += "    GROUP BY F2_FILIAL,F2_DOC,F2_SERIE,F2_CLIENTE,F2_LOJA,F2_EMISSAO, F2_CHVNFE	" + CRLF
		_sQuery += "    ORDER BY F2_DOC			  											" + CRLF
		DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'SQL_NFS', .F., .T.)
		
		While !SQL_NFS->(EOF())
		
			_sFilial  := SQL_NFS->F2_FILIAL
			_sDoc     := SQL_NFS->F2_DOC
			_sSerie   := SQL_NFS->F2_SERIE
			_dEmissao := SQL_NFS->F2_EMISSAO
			_sChvNfe  := SQL_NFS->F2_CHVNFE
			_sCodCli  := SQL_NFS->F2_CLIENTE 
			_sLojaCli := SQL_NFS->F2_LOJA
		
			//_sCGC := fBuscaCpo ("SM0", 1, "01" + _sFilial , "M0_CGC")	
			_sCGC := "87831020000192" //fBuscaCpo ("SM0", 1, "01" + _sFilial , "M0_CGC")		
			
			 // Obrigatório para o status NFS		
			_sXml += '   <inv:invoiceInfo>                                                                                                                                                         ' + CRLF
			_sXml += '      <inv:issuerDocumentNr>'+ Alltrim(_sCGC)  +'</inv:issuerDocumentNr>  	' + CRLF//Transform( _sCGC, "@R 99.999.999/9999-99" )+'</inv:issuerDocumentNr>  	' + CRLF
			_sXml += '      <inv:invoiceNumber>'+_sDoc+'</inv:invoiceNumber>                                              	' + CRLF
			_sXml += '      <inv:invoiceSerialNumber>'+_sSerie+'</inv:invoiceSerialNumber>                                	' + CRLF
			_sXml += '      <inv:invoiceEmissionDate>'+Transform(_dEmissao,"@R 9999-99-99")+"T00:00:00.000-03:00"+'</inv:invoiceEmissionDate>               				    ' + CRLF
			_sXml += '      <inv:invoiceEletronicKey>'+_sChvNfe+'</inv:invoiceEletronicKey>								    ' + CRLF
			_sXml += '      <inv:objectDataList>                                                                            ' + CRLF
			_sXml += '         <inv:objectData>                                                                             ' + CRLF
			_sXml += '            <inv:objectId>'+_sDoc+'</inv:objectId>                                            		' + CRLF
			_sXml += '         </inv:objectData>                                                                            ' + CRLF
			_sXml += '      </inv:objectDataList>                                                                           ' + CRLF
			_sXml += '   </inv:invoiceInfo>   																				' + CRLF
			_sXml += '   <skuDeliveryTrackingList>																			' + CRLF
			
			DbSelectArea("SD2")
			DbSetOrder(3)
			DbSeek(xFilial("SD2")+_sDoc+_sSerie+_sCodCli+_sLojaCli)
			
			While !SD2->(EOF()) .And. SD2->D2_DOC == _sDoc .And. SD2->D2_SERIE == _sSerie .And. SD2->D2_CLIENTE == _sCodCli .And. SD2->D2_LOJA == _sLojaCli 
				
				_sPreco   := cValToChar(SD2->D2_PRCVEN)
				_sQtdVend := cvalToChar(SD2->D2_QUANT)
				
				//20210804 - Marchi - Ajuste na política de preço para enviar preços do B&J com código de barras corretos
      		    //		              Adicionada regra de que se o produto possui qtd. Embalagem = 1, enviar apens o código de barras sem o sufixo				
				_sSubGrp := Posicione("SB1",1,XFilial("SB1")+SD2->D2_COD, "B1_SUBGPO")
				_nQtdEmb := Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD, "B1_QE")


				// DWT Luciano - 20230719
				// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo
				/*
				If _sSubGrp  $ "57|58|59" //Subgrupo Ben&Jerry's
					_sEAN  := Posicione("SB5", 1, xFilial("SB5")+SD2->D2_COD,"B5_2CODBAR")
					_sEAN  := SemZeroEsq(_sEAN)
					_sSkuId  := Alltrim(_sEAN) + Iif(_nQtdEmb <= 1,"","C" + ALLTRIM(cValToChar(_nQtdEmb)))
				Else
					_sEAN    := Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD, "B1_CODBAR")
					_sEAN    := SemZeroEsq(_sEAN)
					_sSkuId  := Alltrim(_sEAN) + Iif(_nQtdEmb <= 1,"","C" + ALLTRIM(cValToChar(_nQtdEmb)))
				EndIf
				*/
/*
				_sEAN    := Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD, "B1_CODBAR")			
				_sQtdEmb := cValToChar(Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD, "B1_QE"))
				_sSkuId  := Alltrim(_sEAN) + "C" + Alltrim(_sQtdEmb)
*/

// DWT Luciano - 20230719
// Devido a uma mudança de legislação e de uma demanda solicitada pelo cliente junto ao Marcelo
_sEAN  := Posicione("SB5", 1, xFilial("SB5")+SD2->D2_COD,"B5_2CODBAR")
If Empty( AllTrim( _sEAN ) )

	_sEAN    := Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD, "B1_CODBAR")
EndIF
_sEAN    := SemZeroEsq(_sEAN)
_sSkuId  := Alltrim(_sEAN) + Iif(_nQtdEmb <= 1,"","C" + ALLTRIM(cValToChar(_nQtdEmb)))

_sXml += '      <skuDeliveryTracking>  					' + CRLF
_sXml += '         <skuId>'+_sSkuId+'</skuId> 				' + CRLF
_sXml += '         <unitPrice>'+_sPreco+'</unitPrice>     	' + CRLF
_sXml += '      	<preparedQt>'+_sQtdVend+'</preparedQt>  ' + CRLF
_sXml += '      </skuDeliveryTracking>  					' + CRLF

SD2->(DbSkip())
End
SD2->(DbCloseArea())

_sXml += '   </skuDeliveryTrackingList>  ' + CRLF

SQL_NFS->(DbSkip())
End
SQL_NFS->(DbCloseArea())

EndIf
_sXml += '</trac1:tracking> ' + CRLF

Return _sXml

Static Function MontaRodap()
	Local _sXml := ""

	_sXml := '         </trac1:trackingList>       ' + CRLF
	_sXml += '      </trac:captureTrackingRequest> ' + CRLF
	_sXml += '   </soapenv:Body>                   ' + CRLF
	_sXml += '</soapenv:Envelope>                  ' + CRLF

Return _sXml


Static Function AtuStatB2B(_sXmlEnv, _aPedAlter)
	Local _aRetPost  := {}
	Local _aHeadRest := {}
	Local _lOkPost 	 := .T.
	Local _lOk 		 := .T.
	Local _sErro     := ""
	Local _lRet 	 := .F.
	Local _sNewStats := ""
	Local _sRecno 	 := ""
	Local _nX 		 := 0
	lOCAL _sListaPed := ""
	Private _oXmlResp
	Private cInvalid   := ""

	//Monta o Cabeçalho Rest
	_aHeadRest := _Header()

	_aRetPost := apiPOST(_aHeadRest,_sXmlEnv)  //faz o post para api validar o xml

	_lOkPost := _aRetPost[1]

	If _lOkPost
		cInvalid :=  _aRetPost[2]
		_oXmlResp := XmlParser( _aRetPost[2], "_", @cError, @cWarning )
		If (_oXmlResp == NIL )
			_sLog := "	Falha ao gerar Objeto XML Response : "+cError+" / "+cWarning+" " + CRLF
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		Endif
		_lOk := VldRetorno(_oXmlResp, cInvalid)

		If _lOk
			_lRet := .T.

			DbSelectArea("SC5")

			For _nX := 1 to Len(_aPedAlter)
				_sRecno    := _aPedAlter[_nX][1]
				_sNewStats := _aPedAlter[_nX][2]

				DbGoTo(_sRecno)

				RecLock("SC5",.F.)
				SC5->C5_B2BSTAT := _sNewStats
				If _sNewStats == "CAN"
					SC5->C5_B2BDCAN  := DTOS(Date())
				Else
					SC5->C5_DTSTATS  := DTOS(Date())
				EndIf
				Do Case
				Case _sNewStats == "MAP"
					SC5->C5_B2BPAY := "AP"
				Case _sNewStats == "WMS"
					SC5->C5_B2BSEP := "S"
				Case _sNewStats == "NFS"
					SC5->C5_B2BPAY  := "AP"
					SC5->C5_B2BNFOK := "S"
				Case _sNewStats == "FAT"
					SC5->C5_B2BFAT := "S"
				Case _sNewStats == "ETR"
					SC5->C5_B2BENT1 := "S"
				Case _sNewStats == "ENT"
					SC5->C5_B2BENT2 := "S"
				EndCase
				MsUnlock()

				_sListaPed := _sListaPed + " "+ Alltrim(SC5->C5_NUM) + "/" + _sNewStats +" ID_B2B: "+ Alltrim(SC5->C5_B2BPDID)


			Next

			_sLog := "Sucesso POST Tracking: "+_sListaPed
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)

			SC5->(DbCloseArea())

		EndIf
	Else
		_lRet := .F.
		_sErro := _aRetPost[2]
		_sLog := "	Erro envio POST Tracking " + _sEnter
		_sLog += "Erro ==> "+_sErro
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	EndIf

Return


Static Function apiPOST (_aHeadRest,_sXMLPost)

	//Descomentar para debug
	//Return _sRetorno := { .T., '<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"><env:Body><captureTrackingResponse xmlns="http://www.accurate.com/acec/TrackingServices"><success>true</success></captureTrackingResponse></env:Body></env:Envelope>'}

	Local _sUrlGET := "https://hub.infracommerce.com.br/b2b" //HOMOLOGAÇÃO: "http://hub-unilever-hom.ifcshop.com.br/b2b"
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


Static Function VldRetorno(_oXmlRet,cInvalid)
	Local _lRet := .F.
	Local _sLog := ""
	Local _oXml as Object

	If type("_oXmlResp:_Env_Envelope:_Env_Body:_captureTrackingResponse") <> "U"

		_oXml := _oXmlRet:_Env_Envelope:_Env_Body:_captureTrackingResponse

		_sResposta := _oXml:_Success:Text

		If UPPER(_sResposta) == "TRUE"
			_lRet := .T.
		Else
			_sLog := "	Erro no Retorno: " + _sResposta
			U_GravaLog(_sLocalPath,_sArqLog,_sLog)
		EndIf
	Else

		_sLog := "Erro no Retorno: " + cInvalid
		U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	Endif





Return _lRet

//20210806 - Marchi - Função para retirar os zeros à esquerda dos códigos de barras
Static Function SemZeroEsq(_sCodBar)
	_sCodBar := Val(_sCodBar)
	_sCodBar := CValToChar(_sCodBar)
Return _sCodBar
