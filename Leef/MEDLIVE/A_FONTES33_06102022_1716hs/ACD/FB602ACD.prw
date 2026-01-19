#Include 'Protheus.ch'


/*
Etiqueta de Volume

*/


User Function FB602ACD(cCodCB5, cDoc, cSerie, lInfMan)
	Local nEtiq		:= 1
	Local aDesc		:= {}
	Local nLeft1	:= 4.5
	Local nLeft2	:= 57.5
	Local nLin		:= 0
	
	Local cModelo 	:= ""
	Local cPorta  	:= "LPT1"
	Local cFila	  	:= ""
	
	Local cParOld	:= ""
	
	Local cCliente	:= ""
	Local cCidade	:= ""
	Local cTransp	:= ""
	Local cPedido	:= ""
	Local nVolume	:= 0
	Local nTotVol	:= 0
	
	Local nVolume	:= 0
	
	Default lInfMan := .F.
	
	//U_FB602ACD("000002","000769   ","1")
	
	//RpcSetType(3)
	//RpcSetEnv("01","0101","Administrador","","FAT")
	
	
	
	// Exemplo usando o padrão de programação Zebra (família EPL)
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	DbSelectArea("SA2")
	DbSetOrder(1)
	
	DbSelectArea("SA4")
	DbSetOrder(1)
	
	DbSelectArea("SD2")
	DbSetOrder(3)
	
	DbSelectArea("CB5")
	DbSetOrder(1)
	IF CB5->(MsSeek(xFilial("CB5") + cCodCB5))
	
		cModelo := CB5->CB5_MODELO
		
		DbSelectArea("SX5")
		DbSetOrder(1)
		SX5->(MsSeek(xFilial("SX5") + "J3" + CB5->CB5_FILA))
		cFila := SX5->X5_DESCRI
		

		DbSelectArea("SF2")
		DbSetOrder(1)
		IF SF2->(MsSeek(xFilial("SF2") + cDoc + cSerie)) .and. (SF2->F2_VOLUME1 > 0 .or. nVolume > 0)

			MSCBPRINTER(cModelo,cPorta,,,.f.,,,,,cFila)
				
			IF SF2->F2_TIPO $ "DB"
				SA2->(MsSeek(xFilial("SA2") + SF2->F2_CLIENTE + SF2->F2_LOJA))
				cCliente := SA2->A2_NOME
				cCidade	 := Alltrim(SA2->A2_MUN) + " - " + SA2->A2_EST
			else
				SA1->(MsSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA))
				cCliente := SA1->A1_NOME
				cCidade	 := Alltrim(SA1->A1_MUN) + " - " + SA1->A1_EST
			endif
				
			IF !empty(SF2->F2_TRANSP)
				SA4->(MsSeek(xFilial("SA4") + SF2->F2_TRANSP))
				cTransp := SA4->A4_NOME
			Endif
				
			SD2->(MsSeek(xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE))
			cPedido := SD2->D2_PEDIDO

			nTotVol := SF2->F2_VOLUME1
				//MsgAlert(nTotVol)
			For _x := 1 to nTotVol
				do Case
				Case nEtiq == 1
					MSCBBEGIN(1,4)
					MSCBWrite("Q400,16" + CHR(13) + CHR(10) ) 	// Define o tamanho da etiqueta em Pontos (1mm = 8 pontos)
					nEtiq++
					nLin := 0
					

					// Etiqueta 1
					aDesc := _MSG(SM0->M0_NOME,32)
					For _i := 1 to Len(aDesc)
						nLin += 2.3
						MSCBSAY(nLeft1+13,nLin,aDesc[_i]						,"N","4","1,1")
					Next
						
					nLin += 2.5
					MSCBLineH(nLeft1-1,nLin+1,nLeft1+47,3,"B")
					aDesc := _MSG(cCliente,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft1,nLin,aDesc[_i]						,"N","3","1,1")
					Next
						
					nLin += 1
					aDesc := _MSG(cCidade,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft1,nLin,aDesc[_i]						,"N","4","1,1")
					Next
						
					nLin += 3
					aDesc := _MSG(cTransp,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft1,nLin,aDesc[_i]						,"N","3","1,1")
					Next
						
					nLin += 2.5
					aDesc := _MSG("PEDIDO " + cPedido,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft1,nLin,aDesc[_i]						,"N","3","1,1")
					Next
						
					nLin := 33
					MSCBLineH(nLeft1-1,nLin-1,nLeft1+47,3,"B")
					aDesc := _MSG("NF " + cDoc + "/ " + cSerie,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft1,nLin,aDesc[_i]						,"N","3","2,2")
					Next

					nLin := 39
					aDesc := _MSG("VOL " + StrZero(_x,4) + "/" + StrZero(nTotVol,4),27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft1,nLin,aDesc[_i]						,"N","3","2,3")
					Next
						
					MSCBBOX(nLeft1-1,01,nLeft1+47,49)
						
				Case nEtiq == 2
					nEtiq := 1
					nLin := 0
					
					// Etiqueta 2
					aDesc := _MSG(SM0->M0_NOME,32)
					For _i := 1 to Len(aDesc)
						nLin += 2.3
						MSCBSAY(nLeft2+13,nLin,aDesc[_i]						,"N","4","1,1")
					Next
						
					nLin += 2.5
					MSCBLineH(nLeft2-1,nLin+1,nLeft2+47,3,"B")
					aDesc := _MSG(cCliente,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft2,nLin,aDesc[_i]						,"N","3","1,1")
					Next
						
					nLin += 1
					aDesc := _MSG(cCidade,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft2,nLin,aDesc[_i]						,"N","4","1,1")
					Next
						
					nLin += 3
					aDesc := _MSG(cTransp,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft2,nLin,aDesc[_i]						,"N","3","1,1")
					Next
						
					nLin += 2.5
					aDesc := _MSG("PEDIDO " + cPedido,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft2,nLin,aDesc[_i]						,"N","3","1,1")
					Next
						
					nLin := 33
					MSCBLineH(nLeft2-1,nLin-1,nLeft2+47,3,"B")
					aDesc := _MSG("NF " + cDoc + "/ " + cSerie,27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft2,nLin,aDesc[_i]						,"N","3","2,2")
					Next

					nLin := 39
					aDesc := _MSG("VOL " + StrZero(_x,4) + "/" + StrZero(nTotVol,4),27)
					For _i := 1 to Len(aDesc)
						nLin += 2.5
						MSCBSAY(nLeft2,nLin,aDesc[_i]						,"N","3","2,3")
					Next
						
					MSCBBOX(nLeft2-1,01,nLeft2+47,49)
					
					MSCBEND()
				EndCase
			next

			IF nEtiq > 1
				MSCBEND()
			endif
			
			MSCBCLOSEPRINTER()
		
		Endif
		
	
	Endif
	
	//RpcClearEnv()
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