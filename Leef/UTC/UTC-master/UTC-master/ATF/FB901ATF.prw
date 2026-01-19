#Include "Protheus.ch"
#Include "TopConn.ch"

User Function FB901ATF()
	Local aParamBox 	:= {}
	Local bOk 			:= {|| .T. }
	Local aButtons 		:= {}
	Local lCentered 	:= .T.
	Local nPosX 		:= 0
	Local nPosY 		:= 0
	Local oDlg 			:= nil
	Local cLoad 		:= ""
	Local lCanSave 		:= .F.
	Local lUserSave 	:= .F.
	Local lRet 			:= .F.
	Local aRet 			:= {}
	
	Local cQuery 	:= ""
	Local cConta 	:= ""
	Local cCCusto	:= ""
	Local dData		:= CTOD( "" )
	Local nVlrOc1 	:= 0
	Local nTotal1 	:= 0
	Local nTotal2 	:= 0
	Local nVlrOc2 	:= 0
	Local aDados 	:= {}
	Local nI		:= 0
	Local sFilial 	:= ""
	Local cTipo 	:= ""
	Local cOcorr 	:= ""
	Local cMotivo 	:= ""
	
	Private _oExcel := FWMsExcelEx():New()

	AADD( aParambox, { 1, "Data Base de",  CTOD( "" ), "", "", "", "", 50, .T. } )
	AADD( aParambox, { 1, "Data Base ate", CTOD( "" ), "", "", "", "", 50, .T. } )
	AADD( aParambox, { 1, "Conta de",  Space( TamSX3( "N4_CONTA" )[1] ), "@!", "", "", "", 50, .F. } )
	AADD( aParambox, { 1, "Conta ate", Space( TamSX3( "N4_CONTA" )[1] ), "@!", "", "", "", 50, .F. } )
	AADD( aParambox, { 1, "Ocorrencia", Space( TamSX3( "N4_OCORR" )[1] ), "@!", "", "", "", 50, .F. } )

	If ParamBox( aParamBox, "Extraindo SN4", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
	
		CURSORWAIT()
	
		cQuery += " SELECT " + CRLF
		cQuery += " 	SN4.N4_FILIAL, " + CRLF
		cQuery += " 	SN4.N4_DATA, " + CRLF
		cQuery += " 	SN4.N4_TIPO, " + CRLF
		cQuery += " 	SN4.N4_CONTA, " + CRLF
		cQuery += " 	SN4.N4_CCUSTO, " + CRLF
		cQuery += " 	SN4.N4_OCORR, " + CRLF
		cQuery += " 	SN4.N4_MOTIVO, " + CRLF
		cQuery += " 	SN4.N4_VLROC1, " + CRLF
		cQuery += " 	SN4.N4_VLROC2 " + CRLF
		cQuery += " FROM " + CRLF
		cQuery += " 	SN4010 SN4 " + CRLF
		cQuery += " WHERE " + CRLF
		cQuery += " 	SN4.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND ( SN4.N4_FILIAL = '0101' OR SN4.N4_FILIAL = '0103') " + CRLF
		cQuery += " 	AND ( SN4.N4_TIPO = '01' OR SN4.N4_TIPO = '10' OR SN4.N4_TIPO = '16' ) " + CRLF
		If Empty( aRet[5] )
			cQuery += " 	AND ( SN4.N4_OCORR = '06' OR SN4.N4_OCORR = '20' ) " + CRLF
		Else
			cQuery += " 	AND SN4.N4_OCORR = '" + aRet[5] + "'" + CRLF
		Endif
		cQuery += " 	AND SN4.N4_CONTA >= '" + aRet[3] + "' AND SN4.N4_CONTA <= '" + aRet[4] + "' " + CRLF
		cQuery += " 	AND SN4.N4_DATA BETWEEN '" + DTOS( aRet[1] ) + "' AND '" + DTOS( aRet[2] ) + "' " + CRLF
		cQuery += " ORDER BY SN4.N4_FILIAL,	SN4.N4_DATA, SN4.N4_TIPO, SN4.N4_CONTA, SN4.N4_CCUSTO, SN4.N4_OCORR " + CRLF
		cQuery += " " + CRLF

		If Select( "TRB" ) > 0

			TRB->( dbCloseArea() )

		Endif

		TCQUERY cQuery NEW ALIAS TRB
	
		TRB->( dbGoTop() )
		
		sFilial := TRB->N4_FILIAL
		cConta 	:= TRB->N4_CONTA
		dData 	:= SToD( TRB->N4_DATA )
		cCCusto := TRB->N4_CCUSTO
		cOcorr 	:= TRB->N4_OCORR
	
		While !TRB->( EOF() )
		
			If cConta == TRB->N4_CONTA .AND. dData == SToD( TRB->N4_DATA ) .AND. sFilial == TRB->N4_FILIAL
		
				If cConta == TRB->N4_CONTA .AND. dData == SToD( TRB->N4_DATA ) .AND. cCCusto == TRB->N4_CCUSTO .AND. sFilial == TRB->N4_FILIAL .AND. cOcorr == TRB->N4_OCORR
				
					nVlrOc1 += TRB->N4_VLROC1
					nVlrOc2 += TRB->N4_VLROC2
					
					sFilial := TRB->N4_FILIAL
					cTipo 	:= TRB->N4_TIPO
					cOcorr 	:= TRB->N4_OCORR
					cMotivo := TRB->N4_MOTIVO
				
				Else
					
					AADD( aDados, { sFilial, dData, cTipo, cConta, cCCusto, cOcorr, cMotivo, nVlrOc1, nVlrOc2 } )
					//AADD( aDados, { "TOTAL CONTA", " ", " ", cConta, " ", " ", " ", nVlrOc1, nVlrOc2 } )
					
					nTotal1 += nVlrOc1
					nTotal2 += nVlrOc2

					nVlrOc1 := TRB->N4_VLROC1
					nVlrOc2 := TRB->N4_VLROC2
					
					sFilial := TRB->N4_FILIAL
					cConta 	:= TRB->N4_CONTA
					dData 	:= SToD( TRB->N4_DATA )
					cCCusto := TRB->N4_CCUSTO
					
					cTipo 	:= TRB->N4_TIPO
					cOcorr 	:= TRB->N4_OCORR
					cMotivo := TRB->N4_MOTIVO
						
				Endif
			
			Else

				AADD( aDados, { sFilial, dData, cTipo, cConta, cCCusto, cOcorr, cMotivo, nVlrOc1, nVlrOc2 } )
				nTotal1 += nVlrOc1
				nTotal2 += nVlrOc2
					
				AADD( aDados, { sFilial, " ", " ", "TOTAL CONTA", " ", " ", " ", nTotal1, nTotal2 } )
					
				nTotal1 := 0
				nTotal2 := 0
					
				nVlrOc1 := TRB->N4_VLROC1
				nVlrOc2 := TRB->N4_VLROC2
				
				sFilial := TRB->N4_FILIAL
				cConta 	:= TRB->N4_CONTA
				dData 	:= SToD( TRB->N4_DATA )
				cCCusto := TRB->N4_CCUSTO
					
				cTipo 	:= TRB->N4_TIPO
				cOcorr 	:= TRB->N4_OCORR
				cMotivo := TRB->N4_MOTIVO
		
			Endif
		
			TRB->( dbSkip() )
	
		End
		
		If nVlrOc1 > 0 .OR. nVlrOc2 > 0 .OR. nTotal1 > 0 .OR. nTotal2 > 0
			AADD( aDados, { sFilial, dData, cTipo, cConta, cCCusto, cOcorr, cMotivo, nVlrOc1, nVlrOc2 } )
			nTotal1 += nVlrOc1
			nTotal2 += nVlrOc2
			//AADD( aDados, { "TOTAL CONTA", " ", " ", cConta, " ", " ", " ", nTotal1, nTotal2 } )
			AADD( aDados, { sFilial, " ", " ", "TOTAL CONTA", " ", " ", " ", nTotal1, nTotal2 } )
		Endif
		
		//U_SHOWARRAY( aDados )
	
		If Len( aDados ) > 0
		
			_oExcel:AddworkSheet( "Gerencial" /*cPlanilha*/ )
			_oExcel:AddTable ( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Filial" 			/*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Data" 			/*cColumn*/, 1 /*nAlign*/, 4 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Tipo" 			/*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Conta" 			/*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Centro de Custo" /*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Ocorrencia" 		/*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "Motivo" 			/*cColumn*/, 1 /*nAlign*/, 1 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "ValorOC1" 		/*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )
			_oExcel:AddColumn( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, "ValorOC2" 		/*cColumn*/, 3 /*nAlign*/, 2 /*nFormat*/, .F. /*lTotal*/ )

			For nI := 1 To Len( aDados )
				
				If !Empty( aDados[nI][4] )
					_oExcel:AddRow( "Gerencial" /*cPlanilha*/, "View" /*cTabela*/, aDados[nI] /*aRow*/, /*aCelStyle*/ )
				Endif
	
			Next nI
		
			_oExcel:Activate()
			_oExcel:GetXMLFile( "c:\temp\" + "SN4_TRS" + ".xml" )
	
			CURSORARROW()
	
			lExcel := ApOleClient( "MSExcel" )
			
			If lExcel
		
				_oExcelApp := MsExcel():New()
				_oExcelApp:WorkBooks:Open( "c:\temp\" + "SN4_TRS" + ".xml" )
				_oExcelApp:SetVisible( .T. )
				_oExcelApp := nil
	
			Else
	
				MsgInfo( "O Excel não foi encontrado! O arquivo gerado: " + "c:\temp\" + "SN4_TRS" + ".xml" + " deverá ser acessado por outro terminal.", "Atenção!" )
	
			Endif
		
		Endif
	
		CURSORARROW()
	
	Endif

Return

