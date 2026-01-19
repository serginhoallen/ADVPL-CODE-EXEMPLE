#Include "Protheus.ch"
#Include "topconn.ch"

/*/{Protheus.doc} MT120TEL
Ponto de entrada para criação de campos no cabeçalho do Pedido de Compra.
@type function
@author Bruno Silva
@since 16/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT120TEL()
	Local oDlg := PARAMIXB[1]
	Local aPosGet := PARAMIXB[2]
	Local aPosObj := PARAMIXB[3]
	Local nOpcx := PARAMIXB[4]
	Local nRecno := PARAMIXB[5]
	Local oGetTrans := nil
	Local oGetNome := nil
	Local oGetForEnt := nil
	Local cNome := ""
	Local aArea := GetArea()
	
	Public _cTransp := Space( Len( CriaVar( "C7_HTRANSP" ) ) )
	Public _cNomeTran := Space( Len( CriaVar( "C7_HNOMTRA" ) ) )	
	Public _cFornEnt := Space( Len( CriaVar( "C7_HFORENT" ) ) )				
	
	If nOpcx <> 3	
		dbSelectArea("SC7")
		SC7->(dbSetOrder(1))
		
		SC7->(dbGoTo(nRecno))
		
		_cTransp   := SC7->C7_HTRANSP		
		_cNomeTran := SC7->C7_HNOMTRA	
		_cFornEnt  := SC7->C7_HFORENT
	Endif
	
	
	TSay():New( 050 /*nRow*/, aPosGet[1,12] - 35 /*nCol*/, {|| "Forn+Loja Entrega"} /*bText*/,;
		oDlg /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )	
		
	oGetForEnt := TGet():New( 050 /*[ nRow]*/, aPosGet[1,12] + 10 /*[ nCol]*/, {|u| If( PCount() > 0, _cFornEnt := u, _cFornEnt ) }/*[ bSetGet]*/, oDlg/*[ oWnd]*/,;
		048/*[ nWidth]*/, 009/*[ nHeight]*/, /*[ cPict]*/, {|| fValid(2) }/*[ bValid]*/,;
		CLR_BLACK/*[ nClrFore]*/, CLR_WHITE/*[ nClrBack]*/, /*[ oFont]*/, /*[ uParam12]*/, /*[ uParam13]*/, .T. /*[ lPixel]*/, /*[ uParam15]*/,;
		/*[ uParam16]*/,{|| nOpcx!=2}/*[ bWhen]*/, /*[ uParam18]*/, /*[ uParam19]*/, /*[ bChange]*/, .F. /*[ lReadOnly]*/,;
		.F. /*[ lPassword]*/, "SA2HDA" /*[ F3]*/, "_cFornEnt" /*[ cReadVar]*/, /*[ uParam25]*/, /*[ uParam26]*/, /*[ uParam27]*/, .T. /*[ lHasButton]*/,;
		.F. /*[ lNoButton]*/, /*[??????]*/, "" /*[cLabelText]*/, 02/*[nLabelPos]*/, /*[oLabelFont]*/, CLR_RED/*[nLabelColor]*/,;
		""/*[cPlaceHold]*/   )		
	
	TSay():New( 062 /*nRow*/, aPosGet[2,5] - 12 /*nCol*/, {|| "Transportadora"} /*bText*/,;
		oDlg /*oWnd*/, /*cPicture*/, /*oFont*/, /*uParam7*/,	/*uParam8*/, /*uParam9*/, .T. /*lPixels*/, CLR_BLACK /*nClrText*/, CLR_WHITE /*nClrBack*/,;
		200 /*nWidth*/, 20 /*nHeight*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*uParam18*/, /*uParam19*/, /*lHTML*/ )
			
	oGetTrans := TGet():New( 062 /*[ nRow]*/, aPosGet[2,6] - 23 /*[ nCol]*/, {|u| If( PCount() > 0, _cTransp := u, _cTransp ) }/*[ bSetGet]*/, oDlg/*[ oWnd]*/,;
		045/*[ nWidth]*/, 009/*[ nHeight]*/, /*[ cPict]*/, {|| fValid(1) }/*[ bValid]*/,;
		CLR_BLACK/*[ nClrFore]*/, CLR_WHITE/*[ nClrBack]*/, /*[ oFont]*/, /*[ uParam12]*/, /*[ uParam13]*/, .T. /*[ lPixel]*/, /*[ uParam15]*/,;
		/*[ uParam16]*/, {|| nOpcx!=2}/*[ bWhen]*/, /*[ uParam18]*/, /*[ uParam19]*/, /*[ bChange]*/, .F. /*[ lReadOnly]*/,;
		.F. /*[ lPassword]*/, "SA4" /*[ F3]*/, "_cTransp" /*[ cReadVar]*/, /*[ uParam25]*/, /*[ uParam26]*/, /*[ uParam27]*/, .T. /*[ lHasButton]*/,;
		.F. /*[ lNoButton]*/, /*[??????]*/, "" /*[cLabelText]*/, 02/*[nLabelPos]*/, /*[oLabelFont]*/, CLR_RED/*[nLabelColor]*/,;
		""/*[cPlaceHold]*/   )
		
	oGetNome := TGet():New( 062 /*[ nRow]*/, aPosGet[1,12] - 35 /*[ nCol]*/, {|u| If( PCount() > 0, _cNomeTran := u, _cNomeTran ) } /*[ bSetGet]*/, oDlg /*[ oWnd]*/,;
		115 /*[ nWidth]*/, 009 /*[ nHeight]*/, /*[ cPict]*/, /*[ bValid]*/,;
		CLR_BLACK/*[ nClrFore]*/, CLR_WHITE/*[ nClrBack]*/, /*[ oFont]*/, /*[ uParam12]*/, /*[ uParam13]*/, .T. /*[ lPixel]*/, /*[ uParam15]*/,;
		/*[ uParam16]*/, {|| nOpcx!=2}/*[ bWhen]*/, /*[ uParam18]*/, /*[ uParam19]*/, /*[ bChange]*/, .T. /*[ lReadOnly]*/,;
		.F. /*[ lPassword]*/, ""/*[ F3]*/, "_cNomeTran" /*[ cReadVar]*/, /*[ uParam25]*/, /*[ uParam26]*/, /*[ uParam27]*/, .F. /*[ lHasButton]*/,;
		.T. /*[ lNoButton]*/, /*[??????]*/, "" /*[cLabelText]*/, 02/*[nLabelPos]*/, /*[oLabelFont]*/, CLR_RED/*[nLabelColor]*/,;
		""/*[cPlaceHold]*/   )
				
		
	RestArea( aArea )

Return .T. 

Static Function fValid(nOpc)	

	Local aAreaSA2 := SA2->(GetArea())
	 
	dbSelectArea( "SA4" )
	SA4->( dbSetOrder( 1 ) )
	
	dbSelectArea( "SA2" )
	SA2->( dbSetOrder( 1 ) )
	
	If nOpc == 1 .and. ! Empty(_cTransp) // Transportadora	
		If !SA4->( MsSeek( xFilial( "SA4" ) + _cTransp ) )
			MsgAlert("O código da Transportadora não foi encontrado.","ATENÇÃO")
			_cNomeTran := Space(Len(CriaVar("C7_HNOMTRA")))	
			Return .F.	
		Else	
			_cNomeTran := SA4->A4_NOME	
		Endif
	ElseIf nOpc == 2 .and. ! Empty(_cFornEnt) // Forn. Entrega
		If !SA2->( MsSeek( xFilial( "SA4" ) + _cFornEnt ) )
			MsgAlert("O código do Fornecedor + Loja não encontrado.","ATENÇÃO")
			Return .F.	
		EndIf
	EndIf
	
	If Empty(_cTransp)
		_cNomeTran := Space(Len(CriaVar("C7_HNOMTRA")))
	EndIf
			
	RestArea(aAreaSA2)

Return .T.

User Function MTA120G2()
	Local lRet:= .T.
	Local cFunc	:= FunName()
	Local cNome := ""
	Local aArea := GetArea()
	
	If cFunc $ "MATA121"	
		dbSelectArea( "SA4" )
		SA4->( dbSetOrder( 1 ) )		
		If !SA4->( MsSeek( xFilial( "SA4" ) + _cTransp ) )		
			lRet :=  .F.
		ELse
			SC7->C7_HTRANSP := _cTransp
			SC7->C7_HNOMTRA := _cNomeTran				
		Endif		
						
		dbSelectArea( "SA2" )
		SA2->( dbSetOrder( 1 ) )
		If !SA2->( MsSeek( xFilial( "SA2" ) + _cFornEnt ) )		
			lRet :=  .F.
		Else
			SC7->C7_HFORENT := _cFornEnt				
		Endif
		
		If Empty(_cTransp)
			SC7->C7_HTRANSP := _cTransp
			SC7->C7_HNOMTRA := Space(Len(CriaVar("C7_HNOMTRA")))
		EndIf	
		
		If Empty(_cFornEnt)
			SC7->C7_HFORENT := Space(Len(CriaVar("C7_HFORENT")))
		EndIf
														
	EndIf	
	RestArea( aArea )

Return lRet

