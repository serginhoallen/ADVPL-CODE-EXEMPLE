#include 'totvs.ch'

/*/{Protheus.doc} MT410CPY
O ponto de entrada MT410CPY é executado após o preenchimento do acols e das variaveis da enchoice, 
antes da apresentação da tela, permitindo alteração do acols e variaveis da enchoice.
@type function
@author Bruno Silva
@since 10/11/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT410CPY()
	Local aArea := GetArea()
	Local nCodPro := GDFIELDPOS("C6_PRODUTO")	
	Local nDescon := GDFIELDPOS("C6_DESCONT")
	Local nValDes := GDFIELDPOS("C6_VALDESC")
	Local nComis1 := GDFIELDPOS("C6_COMIS1")
	Local nComis2 := GDFIELDPOS("C6_COMIS2")
	Local nComis3 := GDFIELDPOS("C6_COMIS3")
	Local nComis4 := GDFIELDPOS("C6_COMIS4")
	Local nComis5 := GDFIELDPOS("C6_COMIS5")	
	Local nStatus := GDFIELDPOS("C6_XSTATUS")
	Local nDirets := GDFIELDPOS("C6_HDIRETS")
	Local nDtLibe := GDFIELDPOS("C6_HDTLIB")
	Local nHitori := GDFIELDPOS("C6_HHISTOR")
	Local nMotAna := GDFIELDPOS("C6_HMOTANA")
	Local nDtApro := GDFIELDPOS("C6_HDTAPR")
	Local nEnvDir := GDFIELDPOS("C6_HENVDIR")
	Local nDirApr := GDFIELDPOS("C6_HDAPROV")
	Local nDirRec := GDFIELDPOS("C6_HDRECUS")
	Local nPrcVen := GDFIELDPOS("C6_PRCVEN")
	Local nPrUnit := GDFIELDPOS("C6_PRUNIT")	
	Local nValor  := GDFIELDPOS("C6_VALOR")
	Local nQtdVen := GDFIELDPOS("C6_QTDVEN")
	Local nPrecoDA1 := 0	
	Local nI := 0
	Local lRemessa	
	
	If ! SC5->C5_HFINPED $ "O.F"
		For nI := 1 To Len(aCols)
			nPrecoDA1 := Posicione("DA1",1,xFilial("DA1") + SC5->C5_TABELA + aCols[nI][nCodPro], "DA1_PRCVEN")	
			aCols[nI][nDescon] := 0
			aCols[nI][nValDes] := 0
			aCols[nI][nComis1] := U_FB902FAT(SC5->C5_VEND1, aCols[nI][nCodPro], 0,,,"1" )
			aCols[nI][nComis2] := U_FB902FAT(SC5->C5_VEND1, aCols[nI][nCodPro], 0,,,"2" )
			aCols[nI][nComis3] := 0
			aCols[nI][nComis4] := 0
			aCols[nI][nComis5] := 0
			aCols[nI][nStatus] := "1" // Liberado
			aCols[nI][nDirets] := ""
			aCols[nI][nDtLibe] := dDatabase
			aCols[nI][nHitori] := ""
			aCols[nI][nMotAna] := ""
			aCols[nI][nDtApro] := STOD("")
			aCols[nI][nEnvDir] := "N"
			aCols[nI][nDirApr] := ""
			aCols[nI][nDirRec] := ""				
			aCols[nI][nPrcVen] := nPrecoDA1
			aCols[nI][nPrUnit] := nPrecoDA1		
			aCols[nI][nValor]  := Round(aCols[nI][nPrcVen] * aCols[nI][nQtdVen],2)									
		Next nI
		
		RecLock("SC5",.F.)
			SC5->C5_XSTATU := "1"			
			SC5->C5_HCTRHIS := "" // Limpa campo de histórico
		MsUnlock()
	EndIf	
		
	If fRemessa()
		M->C5_HORDEST := SC5->C5_NUM 	
	EndIf
	
	RecLock("SC5",.F.)						
	SC5->C5_HCTRHIS := "" // Limpa campo de histórico
	MsUnlock()

RestArea(aArea)

Return


Static Function fRemessa()
	Local lRet := .F.
	Local aCFOPs := Separa(Alltrim(GetMv("FB_REMVFUT")),";",.F.)
	Local cQry
	Local _i
	Local aRet
	
	cQry := " SELECT * " 
	cQry += " FROM "+ RetSQLName("SC6") +" SC6 "
	cQry += " WHERE SC6.D_E_L_E_T_ = ''
	cQry += " AND C6_FILIAL = '"+ xFilial("SC6") +"' "
	cQry += " AND C6_NUM = '"+ SC5->C5_NUM +"' "
	
	For _i := 1 To Len(aCFOPs)
		If _i == 1
			cQry += " AND ( "
		EndIf
		cQry += " C6_CF = '" + aCFOPs[_i] + "' "			
		If _i >= 1 .And. _i < Len(aCFOPs)
			cQry += " OR " 
		 EndIf
		If _i == Len(aCFOPs)
			cQry += " ) " 
		EndIf
	Next
	
	MemoWrite("C:\TEMP\fRemessa.txt",cQry)
	
	aRet := U_Qry2Array(cQry)
	
	lRet := Len(aRet) > 0
		
Return lRet

 