#Include "Protheus.ch"
#Include "topconn.ch"

#define LINE    chr(13) + chr(10)
#define EXT     ".txt"

/*/{Protheus.doc} FB103EDI
(long_description)
@type function
@author alisson.totvs
@since 10/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function FB103EDI(cFilialPed,cNum,nMotCab,nMotIt,lOrc)
	Local aTRB 	   := GetArea()
	Local cPath    := "\Integracao\Upload\"
	Local cNameArq := cPath + "RETTDF_"

	Local cCGC		:= ""
	Local cQuery	:= ""
	Local cDados	:= ""
	Local cNumOrc	:= ""
	Local cNumTD	:= ""
	Local cSigla	:= ""

	Local nTotVal	:= 0
	Local nTotDesc	:= 0
	
	Local oArqRet   := ""
	Local aRetorno  := {}
	
	Local lEDICONV 	:= .F.

	Local nTotItens := 0
	
	Default nMotCab := "50"
	Default nMotIt  := "13"
	Default lOrc    := .F.
	
	// -- geracao de tabela principal para geracao de arquivo
	If Select("_TRB") > 0
		_TRB->(dbCloseArea())
	EndIf
	
	If ValType(cFilialPed) == 'N'
		cFilialPed := cValToChar(cFilialPed)
	EndIf

	// Aqui 
	if !lOrc
	
		cQuery := " SELECT * " + LINE
		cQuery += " FROM " + RetSQLName("SC5") + " SC5 " + LINE
		cQuery += " INNER JOIN " + RetSQLName("SC6") + " SC6 " + LINE
		cQuery += "   ON SC5.C5_FILIAL = SC6.C6_FILIAL AND " + LINE
		cQuery += "      SC5.C5_NUM    = SC6.C6_NUM " + LINE
		cQuery += " WHERE SC5.D_E_L_E_T_ <> '*' " + LINE
		cQuery += "   AND SC6.D_E_L_E_T_ <> '*' " + LINE
		cQuery += "   AND SC5.C5_FILIAL = '" + cFilialPed + "' "  + LINE
		cQuery += "   AND SC5.C5_NUM    = '" + cNum	   + "' "  + LINE
	Else
		
		cQuery := " SELECT  UA_CLIENTE AS C5_CLIENTE,"+ LINE
		cQuery +="  UA_LOJA    AS C5_LOJACLI," + LINE
		cQuery +="  UA_MPEDTD  AS C5_MPEDTD," + LINE
		cQuery +="  UB_PRODUTO AS C6_PRODUTO," + LINE
		cQuery +="  UB_ITEM    AS C6_ITEM," + LINE
		cQuery +="  UB_QUANT   AS C6_QTDVEN," + LINE
		cQuery +="  UB_VRUNIT  AS C6_PRCVEN," + LINE
		cQuery +="  UB_VALDESC AS C6_VALDESC," + LINE
		cQuery +="  *" + LINE
		cQuery += " FROM " + RetSQLName("SUA") + " SUA " + LINE
		cQuery += " INNER JOIN " + RetSQLName("SUB") + " SUB " + LINE
		cQuery += "   ON SUA.UA_FILIAL = SUB.UB_FILIAL AND " + LINE
		cQuery += "      SUA.UA_NUM    = SUB.UB_NUM " + LINE
		cQuery += " WHERE SUA.D_E_L_E_T_ <> '*' " + LINE
		cQuery += "   AND SUB.D_E_L_E_T_ <> '*' " + LINE
		cQuery += "   AND SUA.UA_FILIAL = '" + cFilialPed + "' "  + LINE
		cQuery += "   AND SUA.UA_NUM    = '" + cNum	   + "' "  + LINE
	endif


	MemoWrite("C:\Temp\FB102EDI.txt", cQuery)
	
	TcQuery cQuery New Alias "_TRB"
	_TRB->(dbGoTop())

	// -- nomenclatura do arquivo
	_sData := dtos(date())
	_cData := SubStr(_sData,7,2) + SubStr(_sData,5,2) + SubStr(_sData,1,4)
	_sTime := time()
	_cTime := SubStr(_sTime,1,2) + SubStr(_sTime,4,2) + SubStr(_sTime,7,2)
	_cCgc := fBuscaCPO("SA1", 1, xFilial("SA1") + _TRB->C5_CLIENTE + _TRB->C5_LOJACLI, "A1_CGC")

	// -- adiciona extensao no arquivo
	cNameArq += AllTrim(_cCgc) + _cData + _cTime
	cNameArq += EXT

	// Cria o arquivo de retorno
	oArqRet := FCreate(cNameArq, 0, , .F. )

	// -- montando dados do cabecalho
	cDados	:= "0";
				+ padR(AllTrim("RETORNO PED OL"),15,"0");
				+ padR(AllTrim(SM0->M0_CGC),15,"0");
				+ padR(AllTrim(_cData),08,"0");
				+ padR(AllTrim(_cTime),08,"0");
				+ LINE
	
	FWrite(oArqRet, cDados)


	// -- montando dados de cabecalho do pedido
	cDados	:= "1";
				+ padR(AllTrim(_cCgc),15,"0");
				+ padL(AllTrim(_TRB->C5_MPEDTD),12,"0");
				+ padR(AllTrim(_cData),08,"0");
				+ padR(AllTrim(_cTime),08,"0");
				+ padR(AllTrim(_TRB->C5_MPEDTD),12,"0");
				+ padR(AllTrim(nMotCab),02,"0");
				+ LINE

	FWrite(oArqRet, cDados) 

	nTotItens := 0
	_cPedido  := ""

	// -- varre itens do pedido de venda
	While !_TRB->(EoF())
		
		// -- carrega codigo de EAN no produto
		_cEAN  := fBuscaCPO("SB1",1, xFilial("SB1") +  _TRB->C6_PRODUTO,"B1_CODBAR")	

		If !Empty(SB1->B1_EDICONV)
			lEDICONV := .T.
		EndIf
		
		// -- captura  a quantidade de atendimento total do callcenter
		if !lOrc
			_nQtdReal:= fBuscaCPO("SUB",1, xFilial("SUB") + SUA->UA_NUM + _TRB->C6_ITEM ,"UB_MQTDF")
		Else
			_nQtdReal:= fBuscaCPO("SUB",1, xFilial("SUB") + cNum + _TRB->C6_ITEM ,"UB_MQTDF")
		EndIf

		If lEdiConv
		
			cQtd 	 := _TRB->C6_QTDVEN / SB1->B1_EDICONV
			_nQtdReal:= _nQtdReal / SB1->B1_EDICONV

			cValUnit := _TRB->C6_PRCVEN * SB1->B1_EDICONV
		Else
			cQtd 	 := _TRB->C6_QTDVEN
			cValUnit := _TRB->C6_PRCVEN
		EndIf
	
		cValDesc := _TRB->C6_VALDESC

		
		if _nQtdReal <> cQtd
			nMotIt := "14"
		EndIf
		
		if lOrc
			cQtd := 0
		endif
		
		_cPedido := _TRB->C5_MPEDTD

		cDados  := "2";
					+ padR(AllTrim(_cEAN),13,"0"); 
					+ padL(AllTrim(_TRB->C5_MPEDTD),12,"0"); 
					+"0";
					+ padl(STRTRAN( AllTrim( Transform( cQtd    , "@E 99999"	  )), ",", "." ),5,"0");
					+ padl(STRTRAN( AllTrim( Transform( cValDesc, "@E 99999"	  )), ",", "." ),5,"0");
					+ padl(STRTRAN( AllTrim( Transform( 0, "@E 999"	  )), ",", "." ),3,"0");
					+ padl(STRTRAN( AllTrim( Transform( _nQtdReal - cQtd, "@E 99999"	  )), ",", "." ),5,"0");
					+ padR(AllTrim(nMotIt),02,"0");
					+ padR(AllTrim(""),50,"0");
					+ LINE

		FWrite(oArqRet, cDados)

		nTotItens ++ 
		_TRB->(dbSkip())

	end



	
	
	if allTrim(nMotIt) == "13" .and. alltrim(nMotCab) == "50"
		
		// -- montando dados de trailer
		cDados  := "3";
					+ padl(AllTrim(_cPedido),12,"0");
					+ padl(STRTRAN( AllTrim( Transform( nTotItens    , "@E 99999"	  )), ",", "." ),5,"0");
					+ padl(STRTRAN( AllTrim( Transform( nTotItens    , "@E 99999"	  )), ",", "." ),5,"0");
					+ padl(STRTRAN( AllTrim( Transform( 0    		 , "@E 99999"	  )), ",", "." ),5,"0");
					+ LINE

	Else
		// -- montando dados de trailer
		cDados  := "3";
					+ padl(AllTrim(_cPedido),12,"0");
					+ padl(STRTRAN( AllTrim( Transform( nTotItens    , "@E 99999"	  )), ",", "." ),5,"0");
					+ padl(STRTRAN( AllTrim( Transform( 0 		     , "@E 99999"	  )), ",", "." ),5,"0");
					+ padl(STRTRAN( AllTrim( Transform( nTotItens    , "@E 99999"	  )), ",", "." ),5,"0");
					+ LINE

	endif
	
	FWrite(oArqRet, cDados)				


	FClose(oArqRet)

	// -- atualiza tabela espelho
	dbSelectArea("SZH")
	SZH->(dbSetOrder(1))
	
	cNumTD := _TRB->C5_MPEDTD

	RecLock("SZH", .T.)
	
	SZH->ZH_FILIAL 	:= xFilial("SZH")
	SZH->ZH_STATUS 	:= "03"
	SZH->ZH_DATA   	:= MsDate()
	SZH->ZH_HORA	:= Time()
	SZH->ZH_CGC		:= AllTrim(cCGC)
	SZH->ZH_ATENDIM	:= cNumOrc
	SZH->ZH_PEDIDO	:= cNum
	SZH->ZH_PROCESS := "N"
	SZH->ZH_PEDFIDL := cNumTD
	SZH->ZH_SIGLAIN	:= "TDF"
	
	SZH->(MsUnLock())
	
	_TRB->(dbCloseArea())

	RestArea(aTRB)
Return Nil 

