#Include "Protheus.ch"

//Ponto de entrada chamado após atualização dos itens da DB3 na rotina de aviso de recebimento de carga (MATA145)
//Utilizado para preencher campos customizados
User Function MT145IPC()

	Local nX := 0
	Local nPosPedi := GDFieldPos("DB3_NUMPC")
	Local nPosItem := GDFieldPos("DB3_ITEMPC")
	Local nPosProd := GDFieldPos("DB3_CODPRO")
	Local nPosDesc := GDFieldPos("DB3_DESCRI")
	Local nPosUM   := GDFieldPos("DB3_UM")
	Local nPosDtPr := GDFieldPos("DB3_DATPRE")
	Local nPosSegUm:= GDFieldPos("DB3_SEGUM")
    Local nPosQTDS := GDFieldPos("DB3_QTDSEG")
    Local nPosQTD  := GDFieldPos("DB3_QUANT")

	If nPosProd > 0 .And. nPosDesc > 0 .And. nPosUM > 0 .And. nPosPedi > 0 .And. nPosItem > 0
	
		For nX := 1 To Len(aCols)
		
			aCols[nX][nPosDesc]  := Posicione("SB1", 1, xFilial("SB1") + aCols[nX][nPosProd], "B1_DESC")
			aCols[nX][nPosUM]    := Posicione("SB1", 1, xFilial("SB1") + aCols[nX][nPosProd], "B1_UM")  
			aCols[nX][nPosDtPr]  := Posicione("SC7", 1, xFilial("SC7") + aCols[nX][nPosPedi] + aCols[nX][nPosItem], "C7_XDTPREF")
			aCols[nX][nPosSegUm] := Posicione("SB1", 1, xFilial("SB1") + aCols[nX][nPosProd], "B1_SEGUM")
            aCols[nX][nPosQTDS]  := Iif(SB1->B1_TIPCONV == 'D', aCols[nX][nPosQTD] / SB1->B1_CONV , aCols[nX][nPosQTD] * SB1->B1_CONV )

		Next nX
	
	EndIf
MsUnlock()
DB1->(MsUnlock())
Return

//REVISAO 000 - FABRICIO EDUARDO RECHE - 09/01/2014 - Criacao                                    
//REVISAO 001 - FABRICIO EDUARDO RECHE - 24/02/2014 - Adicionado campo de unidade de medida       
//REVISAO 002 - FABRICIO EDUARDO RECHE - 26/02/2014 - Adicionado campo de data prevista de entrega
