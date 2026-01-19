#Include "Fileio.ch"
#Include 'Protheus.ch'
#Include 'TopConn.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB102EDI
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Cria arquivo de retorno quando orçamento é aprovado 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 30/12/2015                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//  Programador  | Data   | Motivo da Alteracao                         
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------

User Function FB102EDI(cFilialPed, cNum)
	Local aArea		:= GetArea()
	
	Local cMotPed 	:= "101"
	Local cMotProd	:= "000"
	Local cEnter 	:= CHR(13) + CHR(10)
	Local cArq 	 	:= "\Integracao\Upload\RETORNO_"
	Local cDataArq	:= SubStr(DTOS(MsDate()),1,4) + "-" + SubStr(DTOS(MsDate()),5,2) + "-" + SubStr(DTOS(MsDate()),7,2) + " " + Time()
	 
	Local cCGC		:= ""
	Local cQuery	:= ""
	Local cDados	:= ""
	Local cNumOrc	:= ""
	Local cNumFid	:= ""
	Local cSigla	:= ""
	
	Local nTotVal	:= 0
	Local nTotDesc	:= 0
	
	Local oArqRet   := ""
	
	Local lEDICONV 	:= .F.
	
	If Select("_TRB") > 0
		_TRB->(dbCloseArea())
	EndIf
	
	If ValType(cFilialPed) == 'N'
		cFilialPed := cValToChar(cFilialPed)
	EndIf
	
	cQuery := " SELECT * " + cEnter
	cQuery += " FROM " + RetSQLName("SC5") + " SC5 " + cEnter
	cQuery += " INNER JOIN " + RetSQLName("SC6") + " SC6 " + cEnter
	cQuery += "   ON SC5.C5_FILIAL = SC6.C6_FILIAL AND " + cEnter
	cQuery += "      SC5.C5_NUM    = SC6.C6_NUM " + cEnter
	cQuery += " WHERE SC5.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SC6.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SC5.C5_FILIAL = '" + cFilialPed + "' "  + cEnter
	cQuery += "   AND SC5.C5_NUM    = '" + cNum	   + "' "  + cEnter
	
	MemoWrite("C:\Temp\FB102EDI.txt", cQuery)
	
	TcQuery cQuery New Alias "_TRB"
	_TRB->(dbGoTop())
	
	cCGC := fBuscaCli(_TRB->C5_CLIENTE + _TRB->C5_LOJACLI)
	cArq += AllTrim(_TRB->C5_MPEDFID) + "_" +  AllTrim(SM0->M0_CGC) + "_" + AllTrim( _TRB->C5_MSIGLAF) +  ".PED"
	
	cSigla := AllTrim( _TRB->C5_MSIGLAF)
	
	// Cria o arquivo de retorno
	oArqRet := FCreate(cArq, 0, , .F. )
	
	cDados := "1;" + cNum + ";" + cDataArq + ";;;" + cMotPed + ";;;" + _TRB->C5_MSIGLAF + cEnter
	
	FWrite(oArqRet, cDados)
	
	cNumFid := AllTrim(_TRB->C5_MPEDFID)
	cNumOrc := _TRB->C6_NUMORC
	
	While !_TRB->(EoF())
		lEDICONV := .F.
		
		nTotVal  += _TRB->C6_VALOR 
		nTotDesc += _TRB->C6_VALDESC
		
		cEAN := AllTrim(fBuscaProd(_TRB->C6_PRODUTO))
		
		If !Empty(SB1->B1_EDICONV)
		 lEDICONV := .T.
		EndIf
		
		If lEdiConv
			cQtd 	 := _TRB->C6_QTDVEN / SB1->B1_EDICONV
			cValUnit := _TRB->C6_PRCVEN * SB1->B1_EDICONV
		Else
			cQtd 	 := _TRB->C6_QTDVEN
			cValUnit := _TRB->C6_PRCVEN
		EndIf
		
		cDesc	 := _TRB->C6_DESCONT
		cValDesc := _TRB->C6_VALDESC
		
		// Forma segunda linha do arquivo
		cDados := "2;" + cEAN + ";" + STRTRAN( AllTrim( Transform(cQtd, "@E 99999999.99" ) ), ",", "." )+ ";" 
		cDados += STRTRAN( AllTrim( Transform(cDesc   , "@E 99999999.99" ) ), ",", "." ) + ";"
		cDados += STRTRAN( AllTrim( Transform(cValDesc, "@E 99999999.99" ) ), ",", "." ) + ";"
		cDados += STRTRAN( AllTrim( Transform(cValUnit, "@E 99999999.99" ) ), ",", "." ) + ";" + cMotProd + ";" + cEAN + ";;" + cEnter
		FWrite(oArqRet, cDados)
		
		_TRB->(dbSkip())
	EndDo
	
	cDados := "9;" + STRTRAN( AllTrim( Transform(nTotVal, "@E 99999999.99" ) ), ",", "." ) + ";" + STRTRAN( AllTrim( Transform(nTotDesc, "@E 99999999.99" ) ), ",", "." ) 
	FWrite(oArqRet, cDados)
	
	FClose(oArqRet)
	
	dbSelectArea("SZH")
	SZH->(dbSetOrder(1))
	
	RecLock("SZH", .T.)
	
	SZH->ZH_FILIAL 	:= xFilial("SZH")
	SZH->ZH_STATUS 	:= "03"
	SZH->ZH_DATA   	:= MsDate()
	SZH->ZH_HORA	:= Time()
	SZH->ZH_CGC		:= AllTrim(cCGC)
	SZH->ZH_ATENDIM	:= cNumOrc
	SZH->ZH_PEDIDO	:= cNum
	SZH->ZH_PROCESS := "N"
	SZH->ZH_PEDFIDL := cNumFid
	SZH->ZH_SIGLAIN	:= cSigla
	
	SZH->(MsUnLock())
	
	_TRB->(dbCloseArea())
	RestArea(aArea)
Return 

Static Function fBuscaCli(cIndice)
	Local lRet := ""
	
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	
	If SA1->(MsSeek(xFilial("SA1") + cIndice))
		lRet := SA1->A1_CGC
	EndIf
	
Return lRet

Static Function fBuscaProd(cCod)
	Local cRet := ""
	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	
	If SB1->(MsSeek(xFilial("SB1") + cCod))
		cRet := SB1->B1_CODBAR
	EndIf
	
Return cRet