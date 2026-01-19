#INCLUDE "RWMAKE.CH"                                    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.ch"
#INCLUDE "TBICONN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)
/*------------------------------------------------------------------------------*
| Func:  DWPFAT09()                                                      		|
| Autor: Valmor Marchi                                              			|
| Data:  05/05/2020                                                   			|
| Desc:  Função responsável pela importaçao de pedidos da WMW para o Protheus.  |
|		 Executada pelo PE MA410MNU.											|
|																				|
| Alterações .:  /                                                            	|
*-------------------------------------------------------------------------------*/

User function DWPFAT09()

	Local _aCabec   := {}
	Local _aItens   := {}
	Local _aLinha   := {}
	//Local _nX       := 0
	Local _sQuery   := ""
	Local _cCliente := ""
	Local _cLojaCli := ""
	Local _cNomeCli := ""
	Local _cTipoCli := ""
	Local _cVend    := ""
	Local _cTabela  := ""
	Local _cBanco   := ""
	//Local _cCondPgt := ""
	Local _cFazCob  := ""
	Local _nDescon  := ""	
	Local _sNumSC5  := ""
	//Local _aTESInt   := {}
	Local _sUltIdImp := "0"
	Local _sFilial   := ""
	Local _aPedNovos := {}
	Local _lMenu := .f.
	//20210715 - Marchi - Ajuste na Integração para preenchimento do peso do pedido de venda.
	Local _nPesoLTot := 0
	Local _nPesoBTot := 0 
	Local _nPBruto := 0
	Local _nPLiqui := 0


	
	
	If Select("SX2") <> 0
		_lMenu := .t.
	Endif

	If !_lMenu
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA "03" FILIAL "00" MODULO "SIGAFAT"
	Endif

	_sFilial  := xFilial("SC5")

    //dbSelectArea("SL2")
	
	_sQuery :=" SELECT MAX(C5_WMWID) WMW_ID    "+ _sEnter
	_sQuery +="   FROM SC5030                  "+ _sEnter
	_sQuery +="  WHERE D_E_L_E_T_ = ''         "+ _sEnter
	_sQuery +="    AND C5_WMWID <> ''          "+ _sEnter
	//_sQuery +="    AND C5_EMISSAO > '20200501' "+ _sEnter
	DbUseArea( .T. ,'TOPCONN',TcGenQry(,,_sQuery),'ULT_IMP',.F.,.T.)
	
	IF ULT_IMP->(EOF())
		_sUltIdImp := ULT_IMP->WMW_ID	
	EndIf
	ULT_IMP->(DbCloseArea())
	
	_sQuery := "SELECT CDEMPRESA       EMP             "+ _sEnter
	_sQuery += "     , CDREPRESENTANTE VEND            "+ _sEnter
	_sQuery += "     , NUPEDIDO		   NUMPDV          "+ _sEnter
	_sQuery += "     , CDTIPOPEDIDO    TIPOPED         "+ _sEnter
	_sQuery += "     , CDCLIENTE	   CODCLI          "+ _sEnter
	_sQuery += "     , DTEMISSAO	   DTEMISS         "+ _sEnter
	_sQuery += "     , CDCONDICAOPAGAMENTO CONDPAG     "+ _sEnter
	_sQuery += "     , CDTABELAPRECO TABPRC            "+ _sEnter
	_sQuery += "     , (ISNULL(VLPCTDESCPROGRESSIVO,0)*VLTOTALITENS)/100 VLRDESCPROG "+ _sEnter  
	_sQuery += "     , ISNULL(VLPCTDESCPROGRESSIVO,0) PCTDESCPROG "+ _sEnter
	_sQuery += "     , VLTOTALITENS TOTITENS           "+ _sEnter
	_sQuery += "     , DSOBSERVACAO  OBSPED        	   "+ _sEnter
	_sQuery += "     , DSOBSERVACAONOTAFISCAL OBSNOTA  "+ _sEnter
	_sQuery += "     , CDTIPOFRETE   TPFRETE     	   "+ _sEnter			
	_sQuery += "  FROM ERPINTPEDIDO  PDV               "+ _sEnter
	_sQuery += " WHERE PDV.NUPEDIDO > "+_sUltIdImp+" "+ _sEnter	
	_sQuery += "   AND PDV.NUPEDIDORELACIONADO IS NULL    "+ _sEnter
	DbUseArea( .T. ,'TOPCONN',TcGenQry(,,_sQuery),'QRY_PDV',.F.,.T.)
	
	
	While !QRY_PDV->(EOF())
		_aCabec := {}
		_aItens := {}
		_cComiss  := 0
		
		//Busca dados do cliente		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+Alltrim(QRY_PDV->CODCLI))  //A1_FILIAL+A1_COD+A1_LOJA				
		_cCliente := SA1->A1_COD
		_cLojaCli := SA1->A1_LOJA
		_cNomeCli := SA1->A1_NOME
		_cTipoCli := SA1->A1_TIPO
		//_cVend    := SA1->A1_VEND
		//_cTabela  := SA1->A1_TABELA
		_cBanco   := SA1->A1_BCO1
		_cFazCob  := SA1->A1_FAZCOB
		_nDescon  := SA1->A1_DESC
		_sContib  := SA1->A1_CONTRIB
		
		_cTabela  := QRY_PDV->TABPRC
		_cVend 	  := QRY_PDV->VEND
		_cTpFrt   := Iif(Empty(Alltrim(QRY_PDV->TPFRETE)),"0",Alltrim(QRY_PDV->TPFRETE))
		_cTpPed   := Alltrim(QRY_PDV->TIPOPED)
	
		
		// Verifica dados do cliente tipo de Frete
		// e Transportadora vindos do WMW
		//tipo de frete "CIF" ou "FOB" ou "S" = Sem Frete   
		If _cTpFrt == "1"    //CIF
			_cTpFrete := "C"    
		ElseIf _cTpFrt == "2" //FOB 
			_cTpFrete := "F"   
		Else
			_cTpFrete := "S"
		Endif    
		
		//Conta do remetente
		_cTpFrete := 'R'
		
		//Verifica dados da comissao do vendedor		
		DbSelectArea("SA3")
		DbSetOrder(1)
		If DbSeek(xFilial("SA3")+_cVend)
			_cComiss  := SA3->A3_COMIS
		Endif 
		
		//Busca o próximo número de pedido
		_sQuery := "SELECT MAX(C5_NUM) PEDIDO "
		_sQuery += " FROM " + RetSqlName('SC5')
		_sQuery += " WHERE D_E_L_E_T_ = '' "
		_sQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "
		_sQuery := ChangeQuery(_sQuery)
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),'NUM_PED',.f.,.T.)
		_sNumSC5 := ""
		If !EOF()
			_sNumSC5 := Soma1(NUM_PED->PEDIDO,6) 
		EndIf
		NUM_PED->(DbCloseArea())	
		
		//Monta cabeçalho do Pedido de Venda
		aAdd(_aCabec, {"C5_NUM"    , _sNumSC5		 	, Nil})
		aAdd(_aCabec, {"C5_TIPO"   , "N"    			, Nil})
		aAdd(_aCabec, {"C5_CLIENTE", _cCliente		 	, Nil})
		aAdd(_aCabec, {"C5_LOJACLI", _cLojaCli		 	, Nil})
		aAdd(_aCabec, {"C5_LOJAENT", _cLojaCli		 	, Nil})
		aAdd(_aCabec, {"C5_CONDPAG", QRY_PDV->CONDPAG	, Nil})
		aAdd(_aCabec, {"C5_TABELA" , _cTabela			, Nil})
		//20201127 - Marchi - Se for pedido de Bonificação, não deve cobrar a despesa do boleto
		If _cTpPed == "B"
			aAdd(_aCabec, {"C5_DESPESA" , 0.00			, Nil})		
		EndIf
		//20210715 - Marchi - Ajuste na Integração para preenchimento do peso do pedido de venda.
		aAdd(_aCabec, {'C5_PESOL'  , 0					   ,	NIL})
		aAdd(_aCabec, {'C5_PBRUTO' , 0					   ,	NIL})

		aAdd(_aCabec, {'C5_VEND1'  , _cVend 		   	, Nil})
		aAdd(_aCabec, {'C5_COMIS1' , _cComiss		      , NIL})	
		aAdd(_aCabec, {'C5_EMISSAO', QRY_PDV->DTEMISS	, Nil})
		aAdd(_aCabec, {'C5_DESCONT', QRY_PDV->VLRDESCPROG , Nil})
		aAdd(_aCabec, {'C5_TPFRETE', _cTpFrete 	    	, NIL})
		aAdd(_aCabec, {'C5_TRANSP' , "000001"        	, Nil})
		aAdd(_aCabec, {'C5_OBSPED' , QRY_PDV->OBSPED 	, Nil})
		aAdd(_aCabec, {'C5_MENNOTA', QRY_PDV->OBSNOTA	, Nil})
		aAdd(_aCabec, {'C5_PDESCPR', QRY_PDV->PCTDESCPROG 	, Nil})
		aAdd(_aCabec, {'C5_WMWID'  , QRY_PDV->NUMPDV 	, Nil})
		
	 
		_sQuery := " SELECT CDPRODUTO       CODPROD 			     "+ _sEnter
		_sQuery += "      , QTITEMFISICO    QTD     			     "+ _sEnter
		_sQuery += "      , VLBASEITEMPEDIDO PRCUNIT 			     "+ _sEnter
		_sQuery += "      , VLITEMPEDIDO    PRCVEND 			     "+ _sEnter
		_sQuery += "      , NUSEQITEMPEDIDO SEQ   				     "+ _sEnter
		_sQuery += "      , VLPCTDESCONTO   PDESC   			     "+ _sEnter
		_sQuery += "      , ROUND((VLTOTALBRUTOITEMPEDIDO - VLTOTALITEMPEDIDO),2) VALDESC  "+ _sEnter 
		_sQuery += "   FROM ERPINTITEMPEDIDO ITPDV   				 "+ _sEnter
		_sQuery += "  WHERE ITPDV.NUPEDIDO = '"+QRY_PDV->NUMPDV+"'   "+ _sEnter
		_sQuery += "   ORDER BY NUSEQITEMPEDIDO						 "+ _sEnter
		DbUseArea( .T. ,'TOPCONN',TcGenQry(,,_sQuery),'QRY_ITPDV',.F.,.T.)
		
		//20210715 - Marchi - Ajuste na Integração para preenchimento do peso do pedido de venda.
		_nPesoBTot := 0
		_nPesoLTot := 0
		
		While !QRY_ITPDV->(EOF())
			_sTES := ""
			
		 //20201221 - Marchi - Substituir a rotina abaixo pela TES INTELIGENTE			
			DbSelectArea("SB1")
			DbSetOrder(1)   
			SET FILTER TO B1_MSBLQL = "2"
			DbSeek(xFilial("SB1")+QRY_ITPDV->CODPROD)
			if SB1->(!EOF())			
				if _cTpPed == "N" //Se for do tipo NORMAL
					_sTes := SB1->B1_TS	
				elseIf _cTpPed == "B" //Se for do tipo BONIFICAÇÃO
					_sTes := SB1->B1_TSBONIF
				elseIf _cTpPed == "I" //Se for do tipo TROCA
					_sTes := SB1->B1_TSTROCA
				endIf
			endIf
			
			
			if Empty(_sTes)
				if _cTpPed == "N" //Se for do tipo NORMAL
					_sTes := SuperGetMv("DW_TESNWMW")
				elseIf _cTpPed == "B" //Se for do tipo BONIFICAÇÃO
					_sTes := SuperGetMv("DW_TESBWMW")  
				elseIf _cTpPed == "I" //Se for do tipo TROCA
					_sTes := SuperGetMv("DW_TESIWMW") 
				endIf	
			endIf
			
			//20210715 - Marchi - Ajuste na Integração para preenchimento do peso do pedido de venda.
			_nPesoLTot += (SB1->B1_PESO * QRY_ITPDV->QTD)
			_nPesoBTot += (SB1->B1_PESBRU * QRY_ITPDV->QTD)

		//	_aTESInt := RetTES(QRY_ITPDV->CODPROD, _cTpPed, _sContib)

		/*	if Empty(_aTESInt) .And. alltrim(FunName()) != "RPC"
				MsgAlert("TES Inteligente não localizada para o produto "+ QRY_ITPDV->CODPROD,"TES Inteligente")
			else
				conout("TES Inteligente não localizada para o produto "+ QRY_ITPDV->CODPROD)	
			endIf
		*/	
			//--- Informando os dados do item do Pedido de Venda
			_aLinha := {}
			aadd(_aLinha,{"C6_ITEM",    StrZero(QRY_ITPDV->SEQ,2)    , Nil})
			aadd(_aLinha,{"C6_PRODUTO", QRY_ITPDV->CODPROD  , Nil})
			aadd(_aLinha,{"C6_QTDVEN",  QRY_ITPDV->QTD      , Nil})
			aadd(_aLinha,{"C6_PRCVEN",  QRY_ITPDV->PRCUNIT  , Nil})
			aadd(_aLinha,{"C6_PRUNIT",  QRY_ITPDV->PRCUNIT  , Nil})
		//	aadd(_aLinha,{"C6_OPER"  ,  _aTESInt[1]         , Nil})
		//	aadd(_aLinha,{"C6_TES"  ,   _aTESInt[2]         , Nil})
			aadd(_aLinha,{"C6_TES"  ,   _sTes               , Nil}) //Substituir pela TES INTELIGENTE
			aadd(_aLinha,{"C6_WMWID",   QRY_PDV->NUMPDV     , Nil})
			aAdd(_aLinha, {'C6_LOCAL'   , "01"		    	, NIL})
			aAdd(_aLinha, {'C6_CLI'     , _cCliente			, NIL})
			aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			, NIL})
			aAdd(_aLinha, {'C6_QTDLIB'  , QRY_ITPDV->QTD   	, NIL})
			//aAdd(_aLinha, {'C6_DESCONT' , QRY_ITPDV->PDESC 	, NIL})
			//aAdd(_aLinha, {'C6_VALDESC' , QRY_ITPDV->VALDESC, NIL})
			aAdd(_aLinha, {'C6_WDESC'   , QRY_ITPDV->PDESC, NIL})  // % de Desconto
			aAdd(_aLinha, {'C6_WDESCON' , QRY_ITPDV->VALDESC, NIL}) // Valor de Desconto
			
			aadd(_aItens, aClone(_aLinha))
			
			SB1->(DbCloseArea())
			
		QRY_ITPDV->(dbSkip())
		End
		QRY_ITPDV->(DbCloseArea())
		
		//20210715 - Marchi - Ajuste na Integração para preenchimento do peso do pedido de venda.
		_nPBruto := aScan(_aCabec,{|x| Alltrim(x[1]) == "C5_PBRUTO" })
		_nPLiqui := aScan(_aCabec,{|x| Alltrim(x[1]) == "C5_PESOL"  })
		_aCabec[_nPBruto, 2] := _nPesoBTot
		_aCabec[_nPLiqui, 2] := _nPesoLTot

		nOpcX := 3 // Tipo 3 = Inclusão
		
		lMsErroAuto := .F.
		
		Processa( {||MSExecAuto({|a, b, c, d| MATA410(a, b, c, d)}, _aCabec, _aItens, nOpcX, .F.)} , "Importando Pedidos do WMW..." )
		
		If !lMsErroAuto

			ConOut("Pedido "+_sNumSC5+"Incluido com sucesso! ")
			
			AADD(_aPedNovos, {SC5->C5_NUM,SC5->C5_CLIENTE,SC5->C5_NOMCLI,QRY_PDV->TOTITENS})
			
			_sQuery := " UPDATE ERPINTPEDIDO "
			_sQuery += " SET NUPEDIDORELACIONADO = '"+_sNumSC5+"'
			_sQuery += " WHERE NUPEDIDO = '"+QRY_PDV->NUMPDV+"'

			TCSQLEXEC(_sQuery)
		Else
			if alltrim(FunName()) != "RPC" // se estiver sendo executado por JOB, não exibe mensagem
				MostraErro()
			endIf
			conout("Erro na inclusao do pedido de ID "+QRY_PDV->NUMPDV+" da WMW")
		EndIf
	
	QRY_PDV->(dbSkip())
	End
	QRY_PDV->(DbCloseArea())
	
	if Len(_aPedNovos) > 0
		EnvMail(_aPedNovos)
	endif
	
	if alltrim(FunName()) != "RPC" // se estiver sendo executado por JOB, não exibe mensagem
		MsgAlert("Processo Concluído!")
	endIf
	
	If !_lMenu
		RESET ENVIRONMENT
	Endif
	
Return

/*
Static Function ValProd(_sCodProd)
	Local _lRet := .T.
	_lRet := ExistCpo("SB1",_sCodProd)	
Return _lRet
*/

Static Function EnvMail(_aPedImp) 
	Local _cDest := "ti@diwibom.com.br;faturamento@diwibom.com.br;suporte.ti@diwibom.com.br"//SuperGetMv("DW_WMWTO") //
	Local i := 0
	
	_cNomeFrom := "WB Congelados - Importação de Pedidos do WMW"
	_cFrom     := SuperGetMv("DW_MEDIFRO")
	_aFiles    := {}

	If Len (_aPedImp) > 0
		oProcess := Nil
		oProcess := TWFProcess():New( "WMW", "Importação Pedidos do WMW" )
		oProcess:NewTask("WMW", "\workflow\fontes\wmwimppedido.html") 
		oHtml := oProcess:oHTML

		oProcess:cSubject := "WB CONGELADOS - Pedidos Importados WMW"

		For i := 1 To Len(_aPedImp)		
		
			AAdd( (oHtml:ValByName( "p.numped"  )), _aPedImp[i][1])	
			AAdd( (oHtml:ValByName( "p.nomecli" )), _aPedImp[i][2]+" - "+  _aPedImp[i][3] ) 
			AAdd( (oHtml:ValByName( "p.totalpedido"  )),_aPedImp[i][4] )
		Next
		
		oProcess:cFromName:= _cNomeFrom
		oProcess:cFromAddr:= _cFrom
		oProcess:cTo      := _cDest
		oProcess:Start()

		oProcess:Free() 

	EndIf
Return


Static Function RetTES(_sCodProd, _cTipoPed,_sContrib)
	Local _aAreaTES := GetArea()
	Local _sNCMProd := ""
	Local _aTpOper  := {} 

	_sNCMProd := Posicione("SB1", 1, xfilial("SB1")+_sCodProd, "B1_POSIPI")

	Do Case 
		Case UPPER(_cTipoPed) == 'N'
		_cTipoPed := 'VENDA' 
		Case UPPER(_cTipoPed) == 'B'
		_cTipoPed := 'BONIFIC'
	Otherwise 
		_sTpCli := 'XXXXXX'
	EndCase
	
	Do Case
		Case _sContrib == '1' // Valida se é Contribuinte ou Não
		_sTpCli := 'R' //Revendedor
	Otherwise 
		_sTpCli := 'F' //Consumidor Final
	EndCase

	_sQuery := " SELECT FM_TIPO , FM_TS       "
	_sQuery += "   FROM SFM030                 "
	_sQuery += "  WHERE D_E_L_E_T_ = ''        "
	_sQuery += "    AND FM_POSIPI = '"+_sNCMProd+"' "
	_sQuery += "    AND FM_DESCR LIKE '%"+_cTipoPed+"%' "
	DbUseArea( .T. ,'TOPCONN',TcGenQry(,,_sQuery),'QRY_TES',.F.,.T.)
	
	if QRY_TES->(!EOF())
		_aTpOper := {QRY_TES->FM_TIPO,QRY_TES->FM_TS}
	endIf

	RestArea(_aAreaTES)

Return _aTpOper
