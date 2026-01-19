#Include 'Protheus.ch'

/*
Etiqueta de Produto

*/

User Function FB601ACD(cCodCB5,cCodEtiDe,cCodEtiAte, aEti, cProduto)

	Local aDesc	:= {}
	
	Local cModelo := "ZEBRA"
	Local cPorta  := "LPT1"
	Local cFila	  := ""
	Local nTotal  := 0
	Local cEtq	  := ""
	Local nQEtFr  := 0

	Local nEtiqLin := 0
	Local cEtiqueta := ""
	Local aDesc := {}

	Default cCodEtiAte := cCodEtiDe
	Default aEti	   := {}
	Default cProduto   := ""

	If Len(aEti) == 0
		nTotal := (Val(cCodEtiAte) - Val(cCodEtiDe))+1
		cEtq   := cCodEtiDe
		For _xyz := 1 to nTotal
			aADD(aEti, cEtq )
			cEtq := Soma1(cEtq)
		Next
	Endif


	// Exemplo usando o padrão de programação Zebra (família ZPL)
	DbSelectArea("CB5")
	DbSetOrder(1)
	IF CB5->(MsSeek(xFilial("CB5") + cCodCB5))
		cModelo := CB5->CB5_MODELO

		DbSelectArea("SX5")
		DbSetOrder(1)
		SX5->(MsSeek(xFilial("SX5") + "J3" + CB5->CB5_FILA))
		cFila := SX5->X5_DESCRI
		
		DbSelectArea("SB1")
		DbSetOrder(1)

		DbSelectArea("CB0")
		DbSetOrder(1)

		MSCBPRINTER(cModelo,cPorta,,,.f.,,,,,cFila)
		For _xz := 1 to Len(aEti)
			IF !CB0->(MsSeek(xFilial("CB0") + aEti[_xz] ))
				_xz++
				Loop
			endif
			
			IF !Empty(cProduto) .and. cProduto != CB0->CB0_CODPRO
				_xz++
				Loop
			endif

			SB1->(MsSeek(xFilial("SB1") + CB0->CB0_CODPRO))
			aDesc := _MSG(SB1->B1_ETIQ, 30)
			MSCBBEGIN(1,5)      // Inicializa a montagem da imagem para cada etiqueta 
			nEtiqLin++
			If(nEtiqLin == 1) 
				cEtiqueta += "^FO20,15^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
				cEtiqueta += "^FO110,15^ABN,1,1^FH_^FDProduto: " + CB0->CB0_CODPRO + "^FS" 
				cEtiqueta += "^FO110,30^ABN,1,1^FH_^FD" + aDesc[1] + "^FS" 
				If (Len(aDesc) == 2)
					cEtiqueta += "^FO110,45^ABN,1,1^FH_^FD" + aDesc[2] + "^FS"
				EndIf 
				cEtiqueta += "^FO110,60^ABN,1,1^FH_^FDQuant.: " + cValtoChar(CB0->CB0_QTDE) +" "+ SB1->B1_UM + "^FS" 
				cEtiqueta += "^FO110,75^ABN,1,1^FH_^FDValidade: " + DtoC(CB0->CB0_DTVLD) + "^FS"
				cEtiqueta += "^FO110,90^ABN,1,1^FH_^FDLote: " + Alltrim(cValtoChar(CB0->CB0_LOTE)) + "^FS"
				cEtiqueta += "^FO40,110^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
				cEtiqueta += "^FO150,110^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
				cEtiqueta += "^FO260,110^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
			ElseIf (nEtiqLin == 2)
				cEtiqueta += "^FO455,15^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
				cEtiqueta += "^FO545,15^ABN,1,1^FH_^FDProduto: " + CB0->CB0_CODPRO + "^FS" 
				cEtiqueta += "^FO545,30^ABN,1,1^FH_^FD" + aDesc[1] + "^FS" 
				If (Len(aDesc) == 2)
					cEtiqueta += "^FO545,45^ABN,1,1^FH_^FD" + aDesc[2] + "^FS"
				EndIf 
				cEtiqueta += "^FO545,60^ABN,1,1^FH_^FDQuant.: " + cValtoChar(CB0->CB0_QTDE) +" "+ SB1->B1_UM + "^FS" 
				cEtiqueta += "^FO545,75^ABN,1,1^FH_^FDValidade: " + DtoC(CB0->CB0_DTVLD) + "^FS"
				cEtiqueta += "^FO545,90^ABN,1,1^FH_^FDLote: " + Alltrim(cValtoChar(CB0->CB0_LOTE)) + "^FS"
				cEtiqueta += "^FO485,110^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
				cEtiqueta += "^FO595,110^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 
				cEtiqueta += "^FO705,110^BXN,3,200,26,26^FD" + Alltrim(CB0->CB0_CODPRO)+";"+Alltrim(cValtoChar(CB0->CB0_LOTE))+";"+Alltrim(CB0->CB0_CODETI)+";"+ cValtoChar(CB0->CB0_QTDE) + "^FS" 

				MSCBWRITE(cEtiqueta) // Envia linha de programação nativa da impressora
				MSCBEND()
				MEMOWRITE( "C:\temp\FB061ACD_ZPL_ZEBRAETQ.TXT", cEtiqueta )
				//Alert("Etiqueta 2 -> " + cEtiqIni + cEtiqueta + cEtiqFim)
				nEtiqLin := 0
				cEtiqueta := ""
			EndIf	 
		next
		MSCBEND()
		If (nEtiqLin == 1)
			MSCBBEGIN(1,5)      // Inicializa a montagem da imagem para cada etiqueta 
			MSCBWRITE(cEtiqueta) // Envia linha de programação nativa da impressora
			MSCBEND() 
			//MEMOWRITE( "C:\temp\FB061ACD_ZPL_ZEBRAETQ.TXT", cEtiqueta )
			//Alert("FORA DO FOR-NEXT Etiqueta 1 -> " + cEtiqIni + cEtiqueta + cEtiqFim)
		EndIf
		MSCBCLOSEPRINTER()
	Endif
Return


Static Function _MSG(_cObs, _nTam)

	Local _aMsg := {}
	Local _i    := 0

	_cObs := StrTran(_cObs, " ", ";")
	Do While At(";;", _cObs) != 0
		_cObs := StrTran(_cObs, ";;", ";")
	EndDo

	_aObs := {}
	Do While Len(_cObs) > 0
		If At(";", _cObs) != 0
			AADD(_aObs, SubStr(_cObs, 1, At(";", _cObs) -1))
			_cObs := Stuff(_cObs, 1, At(";", _cObs), "")
		Else
			AADD(_aObs, AllTrim(_cObs))
			_cObs := ""
		EndIf
	EndDo

	_cObs := ""
	For _i := 1 To Len(_aObs)
		If Len(_cObs + cValToChar(_aObs[_i])) > _nTam
			AADD(_aMsg, Padr(_cObs,_nTam))
			_cObs := _aObs[_i] + " "
		Else
			_cObs := _cObs + _aObs[_i] + " "
		EndIf
	Next _i

	If AllTrim(_cObs) != ""
		AADD(_aMsg, Padr(_cObs,_nTam))
	EndIf

Return _aMsg


