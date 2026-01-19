#Include "TopConn.ch"

//{cQrySel,cQryAux,cCodForn,cLojForn,cVar,CONDORXMLITENS->XIT_XPED,CONDORXMLITENS->XIT_ITEMPD,cInfAdFisco,cInfCpl,oMulti:aCols[nLinha,nPxQteNfe],lIsF3C7Num,nLinha})

User Function XMLCTE26()

    Local aAreaOld	    := GetArea()
	/*Local cInQrySel	    := ParamIxb[1]	// Trecho SQL do Select dos campos
	Local cInQryAux	    := ParamIxb[2]  // Trecho SQL do FROM e Where
	Local cInCodForn    := ParamIxb[3]
	Local cInLojForn    := ParamIxb[4]
	Local cInCodPrd	    := ParamIxb[5]
	Local cInNumC7	    := ParamIxb[6]
	Local cInItemC7	    := ParamIxb[7]
	Local cInInfAdFis   := ParamIxb[8]
	Local cInInfCpl	    := ParamIxb[9]
	Local nInQteNFe	    := ParamIxb[10]
	Local lIsF3C7Num    := ParamIxb[11]*/
    Local nLinAtu       := ParamIxb[12]
    Local lMv_Rastro	:= (SuperGetMv("MV_RASTRO", Nil, "N") == "S")		// Flag de verificacao do rastro

	If CONDORXML->XML_TIPODC == "N" .And. !Empty(SA2->A2_FILTRF) .And. lMv_Rastro

		cQry := "SELECT D2_LOTECTL,D2_NUMLOTE,D2_DTVALID,D2_DFABRIC  "
		cQry += "  FROM " + RetSqlName("SF2") + "  F2 "
		cQry += " INNER JOIN " + RetSqlName("SD2") + " D2 "
		cQry += "    ON D2.D_E_L_E_T_ = ' ' "
		cQry += "   AND D2_LOJA = F2_LOJA "
		cQry += "   AND D2_CLIENTE = F2_CLIENTE "
		cQry += "   AND D2_SERIE = F2_SERIE "
		cQry += "   AND D2_COD = '" + oMulti:aCols[nLinAtu,nPxCodNfe] +  "' "			// Produto
        cQry += "   AND D2_QUANT = " + cValToChar(oMulti:aCols[nLinAtu,nPxQteNfe]) + " "
		cQry += "   AND D2_DOC = F2_DOC "
		cQry += "   AND D2_FILIAL = '" + SA2->A2_FILTRF + "' "
		cQry += " WHERE F2.D_E_L_E_T_  = ' ' "
		cQry += "   AND F2_TIPO = 'N' "
		cQry += "   AND F2_CHVNFE = '" + aArqXml[oArqXml:nAt,nPosChvNfe] + "' " // Chave da nota de saída da Devolução
		cQry += "   AND F2_FILIAL = '" + SA2->A2_FILTRF + "' "

		TCQUERY cQry NEW ALIAS "QRSD2"

		If !Eof()

            oMulti:aCols[nLinAtu,nPxLoteCtl]    := QRSD2->D2_LOTECTL
			oMulti:aCols[nLinAtu,nPxNumLote]    := QRSD2->D2_NUMLOTE    
			oMulti:aCols[nLinAtu,nPxDtFabric]   := STOD(QRSD2->D2_DFABRIC)
			oMulti:aCols[nLinAtu,nPxVldLtFor]   := STOD(QRSD2->D2_DTVALID)

		Endif
		QRSD2->(DbCloseArea())
		
	Endif
    RestArea(aAreaOld)

Return
