#Include "protheus.ch"

User Function PE01NFESEFAZ()
/*
Local aProd		:= PARAMIXB[1]
Local cMensCli	:= PARAMIXB[2]
Local cMensFis	:= PARAMIXB[3]
Local aDest		:= PARAMIXB[4]
Local aNota   	:= PARAMIXB[5]
Local aInfoItem	:= PARAMIXB[6]
Local aDupl		:= PARAMIXB[7]
Local aTransp	:= PARAMIXB[8]
Local aEntrega	:= PARAMIXB[9]
Local aRetirada	:= PARAMIXB[10]
Local aVeiculo	:= PARAMIXB[11]
Local aReboque	:= PARAMIXB[12]
Local cTipo     := PARAMIXB[13]
Local aRetorno	:= {}
*/
 
Local aProd     := PARAMIXB[1]
Local cMensCli  := PARAMIXB[2]
Local cMensFis  := PARAMIXB[3]
Local aDest     := PARAMIXB[4] 
Local aNota     := PARAMIXB[5]
Local aInfoItem := PARAMIXB[6]
Local aDupl     := PARAMIXB[7]
Local aTransp   := PARAMIXB[8]
Local aEntrega  := PARAMIXB[9]
Local aRetirada := PARAMIXB[10]
Local aVeiculo  := PARAMIXB[11]
Local aReboque  := PARAMIXB[12]
Local aNfVincRur:= PARAMIXB[13]
Local aEspVol   := PARAMIXB[14]
Local aNfVinc   := PARAMIXB[15]
Local AdetPag   := PARAMIXB[16]         
Local cTipo     := ''

Local aRetorno  := {}
Local cMsg      := ""

	If Len(aInfoItem) >= 1
		cTipo := '1'
	EndIf 
  
	cMensCli := MsgPedido(cMensCli,cTipo)
	
	cMensCli := InfAdic(cMensCli,cTipo)
    //aProd    := DescProd(aProd)


	aadd(aRetorno,aProd) 
	aadd(aRetorno,cMensCli)
	aadd(aRetorno,cMensFis)
	aadd(aRetorno,aDest)
	aadd(aRetorno,aNota)
	aadd(aRetorno,aInfoItem)
	aadd(aRetorno,aDupl)
	aadd(aRetorno,aTransp)
	aadd(aRetorno,aEntrega)
	aadd(aRetorno,aRetirada)
	aadd(aRetorno,aVeiculo)
	aadd(aRetorno,aReboque)
	aadd(aRetorno,aNfVincRur)
	aadd(aRetorno,aEspVol)
	aadd(aRetorno,aNfVinc) 
 
Return(aRetorno)

Static Function MsgPedido(cMensCli,cTipo)

Local cPedido := ""

	If (cTipo == "1")
		cPedido  := SD2->D2_PEDIDO               
		cMensCli += " Pedido: " + cValToChar(cPedido) + "."
	EndIf
	
	cMensCli += " Declaro que os produtos perigosos estão adequadamente classificados,"
	cMensCli += " embalados, identificados, e estivados para suportar os riscos das operações "       
	cMensCli += " de transporte e que atendem às exigências da regulamentação de acordo com ANTT5232/16. "  
	
Return(cMensCli)                          

Static Function InfAdic(cMensCli,cTipo)

Local _xNumvol   := ""
Local _nPis	     := 0
Local _nCofins   := 0
Local _nII       := ""
Local _cNumDI    := ""
Local _cObs      := ""
Local _cChavesf1 := ""

	If (cTipo == "1")
                                         
		dbSelectArea("SA1");dbSetOrder(1)
		If (dbSeek(xFilial("SA1")+ SF2->F2_CLIENTE + SF2->F2_LOJA))
		
			If !Empty(SA1->A1_ENDENT)
				cMensCli += " Endereço de Entrega: " + AllTrim(SA1->A1_ENDENT) + ". "
			EndIf
			
			If !Empty(SA1->A1_MUNE)
				cMensCli += "                     " + AllTrim(SA1->A1_MUNE) + ". "
			EndIf
			
			If !Empty(SA1->A1_CEPE)
				cMensCli += "                     " + AllTrim(SA1->A1_CEPE) + " - " + AllTrim(SA1->A1_ESTE) + ". "
			EndIf
			
			If !Empty(SA1->A1_CVATEND)
				cMensCli += "                     " + AllTrim(SA1->A1_CVATEND) + ". "
			EndIf	
	   EndIf
	
	Else		
		_nII       := SF1->F1_II
		_cNumDI    := SF1->F1_DI
		_cObs      := SF1->F1_OBS	
    	_cChavesf1 := xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
								
		dbSelectArea("SD1")
		dbSetOrder(1)
		dbSeek(_cChavesf1)
	
		While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == _cChaveSf1
			_xNumvol := SD1->D1_NUMVOL
			_nPis	 +=	SD1->D1_CVVLPIS
			_nCofins +=	SD1->D1_CVVLCOF
			dbSkip()
		End
		
		If !Empty(_cNumDI)
			cMensCli += "PIS/PASEP: " + AllTrim(Transform(_nPis,"@E 999,999.99"))  + ". "
			cMensCli += "COFINS : " + AllTrim(Transform(_nCofins,"@E 999,999.99"))  + ". "
			cMensCli += "D.I. : " + AllTrim(_cNumDI)  + " - " + AllTrim(_cObs) + ". "
			cMensCli += "Tx. SISCOMEX: " + AllTrim(Transform(_nII,"@E 999,999.99")) + ". "
		EndIf
	
	EndIf

Return(cMensCli)                                              

// Ajusta descrição do produto
//Static Function DescProd(aProd)
//
//	Local nI := 0 // Contador 
//
//	For nI := 1 to Len(aProd) // Varre os produtos para adicionar a descrição da ONU
//		DbSelectArea('SB5') // Recebe o código da ONU
//		DbSetOrder(1) // SB5_FILIAL + SB5_COD
//		If DbSeek( xFilial("SB5") + aProd[nI][2] + '01' )	
//			//If !Empty(SB5->B5_ONU)
//			//	DbSelectArea('DY3')
//			//	DbSetOrder(1) // DY3_FILIAL + DY3_ONU + DY3_ITEM
//			//	If DbSeek( xFilial("DY3") + SB5->B5_ONU + '01' )
//			//		aProd[nI][4] := AllTrim(aProd[nI][4]) + ' - ' + AllTrim(DY3->DY3_DESCRI)
//			//	EndIf 
//			//EndIf 
//		EndIf 
//	Next nI
//
//Return(aProd)
