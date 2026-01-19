#Include 'Protheus.ch'

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GdSeek    ³ Autor ³ Henry Fila  1a. Ver   ³ Data ³17/07/2002 ³±±
±±³          ³          ³ Autor ³ Marinaldo   2a. Ver   ³ Data ³09/01/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Seek em uma determinada getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 : Objeto corrente da getdados                          ³±±
±±³          ³ExpC2 : Texto da janela                                      ³±±
±±³          ³ExpA3 : aHeader      ( Opcional )                            ³±±
±±³          ³ExpA4 : aCols        ( Opcional )                            ³±±
±±³          ³ExpL1 : Ordena aCols ( Opcional )                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo abrir uma janela de pesquisa   ³±±
±±³          ³em browses de getdados poisicionando na llinha caso encontre ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

User Function MyGDSeek( oGetDados , cTitulo , aHeaderPar , aColsPar , lOrdena )

Local aSvKeys		:= GetKeys()
Local aArea			:= GetArea()
Local aAreaSX3		:= SX3->( GetArea() )
Local aCpoBusca 	:= {}
Local aClassData	:= ClassDataArr( oGetDados )	
Local aComboBox		:= { AllTrim( "Exata" ) , AllTrim( "Parcial" ) , AllTrim( "Contem" ) } //"Exata"###"Parcial"###"Contem"

Local bAscan		:= { || .F. }
Local bGdChgPict
Local bSet15
Local bSet24
Local bDialogInit

Local cPesq
Local cBusca
Local cAscan
Local cOpcAsc		:= aComboBox[2]	//"Parcial"

Local nOpca			:= 0
Local nPos     		:= 0
Local nTipo    		:= 1
Local nBegin
Local nEnd			
Local nLoop
Local nLoops

Local lTpBusca 		:= .T.
Local lAcima		:= .F.
Local lNewGd   		:= .F.

Local oDlg
Local oPesq
Local oBusca
Local oTpBusca
Local oComboBox
Local oAcima

Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

DEFAULT cTitulo := OemtoAnsi("Pesquisa") //"Pesquisa"
DEFAULT lOrdena := .F.      

Begin Sequence

	IF ( ( nPos := aScan( aClassData , { |eData| ( Upper( AllTrim( eData[1] ) ) == "CCLASSNAME" ) } ) ) > 0 )
		lNewGd := ( aClassData[ nPos , 2 ] == "MSNEWGETDADOS" )
	EndIF
	
	IF ( ( ValType( aHeaderPar ) == "A" ) .or. ( lNewGd ) )
		Private aHeader
		IF ( ValType( aHeaderPar ) == "A" )
			aHeader	:= aHeaderPar
		ElseIF ( lNewGd )
			aHeader	:= oGetDados:aHeader
		EndIF
	EndIF
	
	IF ( ( ValType( aColsPar ) == "A" ) .or. ( lNewGd ) )
		Private aCols
		IF ( ValType( aColsPar ) == "A" )
			aCols	:= aColsPar
		ElseIF ( lNewGd )
			aCols	:= oGetDados:aCols
		EndIF
	EndIF
	
	IF ( ( Type( "n" ) <> "N" ) .or. ( lNewGd ) )
		Private n
		IF ( Type( "n" ) <> "N" )
			IF ( lNewGd )
				n := oGetDados:oBrowse:nAt
			Else
				n := oGetDados:nAt
			EndIF
		ElseIF ( lNewGd )
			n := oGetDados:oBrowse:nAt
		EndIF
	EndIF	
	
	IF Empty( aHeader )
		Break
	EndIF

	nLoops := Len( aHeader )
	For nLoop := 1 TO nLoops
		AAdd( aCpoBusca , aHeader[nLoop][1] )
	Next nLoop
	
	aAdvSize			:= MsAdvSize()
	aAdvSize[5]			:=	530
	aAdvSize[3]			:=	210
	aAdvSize[4]			:=	90
	aAdvSize[6]			:=  158
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 1 , 1 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T.  } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	cBusca	:= aCpoBusca[1]
	bGdChgPict := { || GdChgPict( @oDlg , nTipo , @oPesq , @cPesq , @oComboBox , aObjSize ) }
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cTitulo)  FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	
		@ aObjSize[1][1]+5,aObjSize[1][2]+5 MSCOMBOBOX oBusca VAR cBusca ITEMS aCpoBusca SIZE 256, 36 OF oDlg PIXEL ON CHANGE ( nTipo := oBusca:nAt , Eval( bGdChgPict ) )
	
		@ aObjSize[1][1]+40,aObjSize[1][2]+5 SAY OemToAnsi( "Linha Atual" ) + AllTrim( Str( n ) ) SIZE 050,10 OF oDlg PIXEL
	
		@ aObjSize[1][1]+40,aObjSize[1][2]+55 CHECKBOX oTpBusca Var lTpBusca Prompt OemtoAnsi( "Busca a partir do item posicionado" )	SIZE 150,10 OF oDlg PIXEL
	
		@ aObjSize[1][1]+40,aObjSize[1][2]+171 CHECKBOX oAcima Var lAcima Prompt OemtoAnsi( "Acima" )		SIZE 050,10 OF oDlg PIXEL WHEN ( IF( !( lTpBusca ) ,lAcima := .F. , lAcima ) , ( lTpBusca ) .and. ( n > 1 ) )
		
		@ aObjSize[1][1]+40,aObjSize[1][2]+210 MSCOMBOBOX oComboBox VAR cOpcAsc ITEMS aComboBox SIZE 050,10 OF oDlg PIXEL
	
		bSet15 := { || nOpca := 1 , RestKeys( aSvKeys , .T. ) , oDlg:End() }
		oDlg:bSet15 := bSet15
		bSet24 := { || nOpca := 0 , RestKeys( aSvKeys , .T. ) , oDlg:End() }
		oDlg:bSet24 := bSet24

		bDialogInit := { || EnchoiceBar( oDlg , bSet15 , bSet24 ) ,;
							SetKey( 15 , bSet15 ) , SetKey( 24 , bSet24 ) , Eval( bGdChgPict ) }
		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( bDialogInit )
	
	IF ( nOpca == 1 )

		IF ( lTpBusca )
			IF ( lAcima )
				nBegin	:= 1
				nEnd	:= Max( n - 1 , 1 )
			Else
				nBegin	:= Min( n , Len( aCols ) )
				nEnd	:= Len( aCols )
			EndIF	
        Else
			nBegin	:= 1
			nEnd	:= Len( aCols )
		EndIF

		//-- Ordena aCols
		IF ( lOrdena )
			aSort( aCols , , , { |x,y| x[nTipo] < y[nTipo] } )
		EndIF
       
		Do Case
	
			Case aHeader[nTipo][8] $ "CM"
				IF ( cOpcAsc == aComboBox[1] )	//Exata
					cAscan := Padr( Upper( cPesq ) , TamSx3(aHeader[nTipo][2])[1] )
					bAscan := { |x| cAscan == Upper( x[ nTipo ] ) }
				ElseIF ( cOpcAsc == aComboBox[2] )	//Parcial
					cAscan := Upper( AllTrim( cPesq ) )
					bAscan := { |x| cAscan == Upper( SubStr( Alltrim( x[nTipo] ) , 1 , Len( cAscan ) ) ) }
				ElseIF ( cOpcAsc == aComboBox[3] )	//Contem
					cAscan := Upper( AllTrim( cPesq ) )
					bAscan := { |x| cAscan $ Upper( Alltrim( x[nTipo] ) ) }
				EndIF
			Case aHeader[nTipo][8] == "N"
				bAscan	:= {|x| cPesq == x[nTipo]}
			Case aHeader[nTipo][8] == "D"
				bAscan	:= {|x| Dtos(cPesq) == Dtos(x[nTipo])}
			OtherWise
				Break
		EndCase

		nPos := Ascan( aCols , bAscan , nBegin , nEnd )
		
		IF ( nPos > 0 )
			If lOrdena .and. lNewGd
				oGetDados:aCols := aCols
			EndIf
			//IF ( oGetDados:LinhaOk() )
				//oGetDados:Goto( nPos )
				oGetDados:nAt := nPos
				//oGetDados:oBrowse:Refresh()
				//oGetDados:oBrowse:SetFocus()
				//IF ( ValType( oGetDados:oBrowse:bChange ) == "B" )
				//	Eval( oGetDados:oBrowse:bChange )
				//EndIF
			//EndIF
		Else
			Help(" ",1,"REGNOIS")
		EndIF
	
	EndIF

End Sequence
	
RestArea( aAreaSX3 )
RestArea( aArea )
RestKeys( aSvKeys , .T. )

Return( NIL )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GdChgPict ³ Autor ³ Henry Fila  1a. Ver   ³ Data ³17/07/2002 ³±±
±±³          ³          ³ Autor ³ Marinaldo   2a. Ver   ³ Data ³09/01/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Atualiza picture na funcao GdSeek                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg  	-> Dialog                                          ³±±
±±³          ³nTipo 	-> Indice em Header                                ³±±
±±³          ³oPesq 	-> Objeto da Pesquisa                              ³±±
±±³          ³cPesq		-> Variavel da Pesquisa                            ³±±
±±³          ³oComboBox -> Objeto Combo 								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet                                                         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo tratar a picture do campo sele ³±±
±±³          ³cionado na funcao GdSeek                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GdSeek													   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function GdChgPict(oDlg,nTipo,oPesq,cPesq,oComboBox,aObjSize)

Local aCombo
Local aX3cBox
Local cF3
Local cBox
Local cPicture
Local cAlias
Local cSxbRet
Local lGdChgPict
Local nLoop
Local nLoops
Local nAt

Begin Sequence

	IF ( ValType( oPesq ) == "O" )
		oPesq:Disable()
		oPesq:Hide()
		oPesq:End()
		oPesq := NIL
		oDlg:Refresh()
	EndIF

	oComboBox:Disable()
	oComboBox:Hide()

	IF !( lGdChgPict := ( nTipo > 0 ) )
		Break
	EndIF

	cF3 := GetSx3Cache( aHeader[nTipo][2] , "X3_F3" )
	IF !( lGdChgPict := ( cF3 <> NIL ) )
		Break
	EndIF

	IF ( Empty( cF3 ) )
		nAt := At( "_" , aHeader[nTipo][2] )
		IF ( Len( SubStr( aHeader[nTipo][2] , 1 , nAt ) ) == 3 )
			cAlias := "S" + SubStr( aHeader[nTipo][2] , 1 , nAt -1 )
		Else
			cAlias := SubStr( aHeader[nTipo][2] , 1 , nAt -1 )
		EndIF
		cBox := AllTrim( fDesc( "SX3" , aHeader[nTipo][2] , "X3cBox()" , Len( SX3->X3_CBOX ) , "" , 2 , .F. ) )
		IF ( !Empty( cBox ) )
			aX3cBox	:= RetSx3Box( cBox , NIL , NIL , GetSx3Cache( aHeader[nTipo][2] , "X3_TAMANHO" ) )
			nLoops	:= Len( aX3cBox )
			aCombo	:= Array( nLoops )
			For nLoop := 1 To nLoops
				aCombo[ nLoop ] := aX3cBox[ nLoop , 1 ]
			Next nLoop
		ElseIF ( SXB->( dbSeek( cAlias , .F. ) ) )
			cAlias := Upper( AllTrim( cAlias ) )
			While SXB->( !Eof() .and. Upper( SubStr( AllTrim( XB_ALIAS ) , 1 , 3 ) ) == cAlias )
				IF ( SXB->XB_TIPO == "5" )
					cSxbRet := Upper( AllTrim( SXB->XB_CONTEM ) )
					Exit
				EndIF
				SXB->( dbSkip() )
			End While
			IF ( Upper( AllTrim( aHeader[nTipo][2] ) ) $ cSxbRet )
				cF3 := cAlias
			EndIF
		ElseIF ( "_FILIAL" $ Upper( AllTrim( aHeader[nTipo][2] ) ) )
			IF ( SXB->( dbSeek( "XM0" , .F. ) ) )
				cF3 := "XM0"
			EndIF
		EndIF
	EndIF

	IF ( aHeader[nTipo][8] <> "M" )
		cPesq	:= CriaVar( aHeader[nTipo][2] , .F. )
	Else
		cPesq	:= Space( 80 )
	EndIF
	cPicture := aHeader[nTipo][3]

	IF !Empty( cBox )
		@ aObjSize[1][1]+22,aObjSize[1][2]+5 COMBOBOX oPesq VAR cPesq ITEMS aCombo SIZE 256, 10 OF oDlg PIXEL
	Else
		@ aObjSize[1][1]+22,aObjSize[1][2]+5 MSGET oPesq VAR cPesq SIZE 256, 10 PICTURE cPicture OF oDlg PIXEL HASBUTTON
		IF !Empty( cF3 )
			oPesq:cF3 := cF3 
		EndIF
	EndIF

	IF ( aHeader[nTipo][8] $ "CM" )
		oComboBox:Show()
		oComboBox:Enable()
	EndIF

	oDlg:Refresh()
	
End Sequence
	
Return( lGdChgPict )
