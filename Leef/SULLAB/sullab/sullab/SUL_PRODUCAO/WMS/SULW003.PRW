#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

/*/-----------------------------------------------------------------/
{Protheus.doc} SULW003
Rotina para impressão de etiquetas de identificação de endereços

@type  User Function
@author Jean Rehermann - Solutio IT
@since 22/10/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
User Function SULW003()

	Local cCodZon := Space(6)
	Local cDesZon := Space(20)
	Local cCodEst := Space(6)
	Local cDesEst := Space(30)
	Local cEndDe  := Space(15)
	Local cEndAt  := Space(15)
	Local cTipo   := Space(1)
	Local lImpBlq := .T.

	Private oDlg1, oSay1, oSay2, oSay3, oSay5, oSay6, oGet1, oGet2, oGet3, oGet4, oGet5, oGet6, oPanel1, oPanel2
	Private oBtn1, oBtn2, oLBox1, oBtn3, oBtn4, oBtn5, oBtn6, oLBox2, oBtn7, oCBox1, oCBox2, oBtn8
	Private aOrig := {}, aDest := {}

	oDlg1 := MSDialog():New( 328,401,651,1096,"Etiquetas de Endereços",,,.F.,,,,,,.T.,,,.T. )
	oSay1 := TSay():New( 004,004,{||"Zona de Armazenagem"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oSay3 := TSay():New( 020,004,{||"Estrutura Física"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
	oSay5 := TSay():New( 044,004,{||"Endereço de "},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
	oSay6 := TSay():New( 044,116,{||"Até"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,016,008)
	oGet1 := TGet():New( 004,068,{|u|If(PCount()>0,cCodZon:=u,cCodZon)},oDlg1,057,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,{||cDesZon:=DC4->DC4_DESZON,oGet5:Refresh()},.F.,.F.,"DC4","cCodZon",,)
	oGet2 := TGet():New( 020,068,{|u|If(PCount()>0,cCodEst:=u,cCodEst)},oDlg1,057,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,{||cDesEst:=DC8->DC8_DESEST,oGet6:Refresh()},.F.,.F.,"DC8","cCodEst",,)
	oGet5 := TGet():New( 004,132,{|u|If(PCount()>0,cDesZon:=u,cDesZon)},oDlg1,156,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||.F.},.F.,.F.,,.T.,.F.,"","cDesZon",,)
	oGet6 := TGet():New( 020,132,{|u|If(PCount()>0,cDesEst:=u,cDesEst)},oDlg1,156,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,{||.F.},.F.,.F.,,.T.,.F.,"","cDesEst",,)
	oBtn1 := TButton():New( 004,296,"OK",oDlg1,{||BuscaEnd(1,cCodZon,cCodEst,lImpBlq)},037,024,,,,.T.,,"",,,,.F. )
	oPanel1 := TPanel():New( 032,004,"",oDlg1,,.F.,.F.,,,332,004,.T.,.F. )

	oGet3 := TGet():New( 044,044,{|u|If(PCount()>0,cEndDe:=u,cEndDe)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SBE","cEndDe",,)
	oGet4 := TGet():New( 044,136,{|u|If(PCount()>0,cEndAt:=u,cEndAt)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SBE","cEndAt",,)
	oBtn2 := TButton():New( 044,204,"OK",oDlg1,{||BuscaEnd(2,cEndDe,cEndAt,lImpBlq)},032,012,,,,.T.,,"",,,,.F. )
	oPanel2 := TPanel():New( 060,004,"",oDlg1,,.F.,.F.,,,332,004,.T.,.F. )

	oLBox1 := TListBox():New( 068,004,,,068,080,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
	oBtn3 := TButton():New( 072,080,">> Todos",oDlg1,{||AtuList(1)},037,012,,,,.T.,,"",,{||Len(aOrig)>0},,.F. )
	oBtn4 := TButton():New( 092,080,"<< Nenhum",oDlg1,{||AtuList(2)},037,012,,,,.T.,,"",,{||Len(aDest)>0},,.F. )
	oBtn5 := TButton():New( 112,080,">>",oDlg1,{||AtuList(3)},037,012,,,,.T.,,"",,{||Len(aOrig)>0},,.F. )
	oBtn6 := TButton():New( 132,080,"<<",oDlg1,{||AtuList(4)},037,012,,,,.T.,,"",,{||Len(aDest)>0},,.F. )
	oLBox2 := TListBox():New( 068,124,,,068,080,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
	oCBox1 := TCheckBox():New( 076,200,"Imprime endereços bloqueados",{|u| If(PCount()>0,lImpBlq:=u,lImpBlq)},oDlg1,132,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oSay2 := TSay():New( 092,196,{||"Tamanho da Etiqueta"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
	oCBox2  := TComboBox():New( 090,256,{|o| Iif( PCount() > 0, cTipo := o, cTipo )},{"1=Etiqueta Grande","2=Etiqueta Pequena"},080,010,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,,,,,,,,"cTipo" )
	oBtn7 := TButton():New( 116,276,"Imprime",oDlg1,{||Imprime(cTipo)},060,032,,,,.T.,,"",,,,.F. )
	oBtn8 := TButton():New( 136,228,"Fechar",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} BuscaEnd
Rotina para alimentar o primeiro list com os endereços buscados com
os critérios selecionados

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 23/10/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
Static Function BuscaEnd( nTipo, cArg1, cArg2, lImpBlq )

	Local cQuery := ""
	Local cAlias := ""

	aOrig  := {}
	aDest  := {}

	cQuery := "SELECT DISTINCT(BE_LOCALIZ) BE_LOCALIZ FROM "+ RetSqlName("SBE")
	cQuery += " WHERE D_E_L_E_T_ = ' ' "

	If !lImpBlq
		cQuery += " AND BE_STATUS IN ('1','2') "
	EndIf

	If nTipo == 1
		cQuery += " AND BE_CODZON = '"+ cArg1 +"' AND BE_ESTFIS = '"+ cArg2 +"' "
	ElseIf nTipo == 2
		cQuery += " AND BE_LOCALIZ BETWEEN '"+ cArg1 +"' AND '"+ cArg2 +"' "
	EndIf
	cQuery += " ORDER BY BE_LOCALIZ "

	TCQuery cQuery New Alias ( cAlias := GetNextAlias() )

	While !(cAlias)->( Eof() )
		If aScan( aOrig, {|o| o == AllTrim( (cAlias)->BE_LOCALIZ ) } ) == 0
			aAdd( aOrig, AllTrim( (cAlias)->BE_LOCALIZ ) )
		EndIf
		(cAlias)->( dbSkip() )
	End

	oLBox1:aItems := aOrig
	oLBox2:aItems := aDest
	oLBox1:Refresh()
	oLBox2:Refresh()

	(cAlias)->( DbCloseArea() )

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} AtuList
Rotina para atualizar os lists de acordo com o botão que foi
pressionado, serve para selecionar quais endereços serão efetivamente
impressos daqueles que foram afetados pela busca

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 24/10/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
Static Function AtuList( nOption )

	Local nX := 0

	If nOption == 1

		For nX := 1 To Len( aOrig )
			aAdd( aDest, aOrig[ nX ] )
		Next
		aSort( aDest )
		oLBox2:aItems := aDest
		oLBox2:nAt := 1
		aOrig := {}
		oLBox1:aItems := aOrig

	ElseIf nOption == 2

		For nX := 1 To Len( aDest )
			aAdd( aOrig, aDest[ nX ] )
		Next
		aSort( aOrig )
		oLBox1:aItems := aOrig
		oLBox1:nAt := 1
		aDest := {}
		oLBox2:aItems := aDest

	ElseIf nOption == 3

		nX := Iif( ( nX := oLBox1:GetPos() ) == 0, 1, nX )
		aAdd( aDest, aOrig[ nX ] )
		aSort( aDest )
		oLBox2:aItems := aDest
		oLBox2:nAt := 1

		aDel( aOrig, nX )
		aSize( aOrig, Len( aOrig ) - 1 )
		oLBox1:aItems := aOrig
		oLBox1:nAt := Iif( Len( aOrig ) == 0, 1, IIf( nX > Len( aOrig ), Len( aOrig ), nX ) )

	ElseIf nOption == 4

		nX := Iif( ( nX := oLBox2:GetPos() ) == 0, 1, nX )
		aAdd( aOrig, aDest[ nX ] )
		aSort( aOrig )
		oLBox1:aItems := aOrig
		oLBox1:nAt := 1

		aDel( aDest, nX )
		aSize( aDest, Len( aDest ) - 1 )
		oLBox2:aItems := aDest
		oLBox2:nAt := Iif( Len( aDest ) == 0, 1, IIf( nX > Len( aDest ), Len( aDest ), nX ) )

	EndIf

	oLBox1:Refresh()
	oLBox2:Refresh()

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} Imprime
Inicia o processo de impressão das etiquetas de endereços

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 24/10/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
Static Function Imprime( cTipo )

	Local nX := 0

	If !CB5SetImp("000001",,8)
		MsgAlert('Codigo do tipo de impressao invalido')
		Return
	EndIF

	For nX := 1 To Len( aDest )
		PrintEnd( aDest[ nX ], nX, cTipo )
	Next

	MSCBCLOSEPRINTER()

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} PrintEnd
Efetua a impressão individual da etiqueta

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 24/10/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
Static Function PrintEnd( cEnder, nEtiq, cTipo )

	Local cEstDes := ""
	Local nPosX   := 40
	Local nPosY   := 300
	Local nPos    := 1
	Local nLoop   := 1

	// Posiciona no cadastro de endereços
	SBE->( dbSetOrder(9) )
	SBE->( dbSeek( xFilial("SBE") + AllTrim( cEnder ) ) )

	// Posiciona no cadastro de entruturas
	DC8->( dbSetOrder(1) )
	DC8->( dbSeek( xFilial("DC8") + SBE->BE_ESTFIS ) )
	cEstDes := AllTrim( DC8->DC8_DESEST )

	// Posiciona no cadastro de configuração de endereços
	DC7->( dbSetOrder(1) )
	DC7->( dbSeek( xFilial("DC7") + SBE->BE_CODCFG ) )

	If cTipo == "1"

		// Início da etiqueta
		MSCBBEGIN(1,6) // Quantidade de etiquetas, Velocidade da impressão
		MSCBWrite("^XA")

		// Tamanho do fonte e texto do endereço
		MSCBWrite("^CF0,120")
		MSCBWrite("^FO180,65^FD"+ cEnder +"^FS")
		// Tamanho do fonte e texto da estrutura
		MSCBWrite("^CF0,25")
		MSCBWrite("^FO040,235^FDEstrutura: "+ cEstDes +"^FS")
		//Tamanho do fonte
		MSCBWrite("^CF0,20")
		// Detalhe da configuração do endereço
		While DC7->( !Eof() ) .And. xFilial("DC7") + SBE->BE_CODCFG == DC7->DC7_FILIAL + DC7->DC7_CODCFG

			MSCBWrite("^FO"+ cValToChar(nPosX) +","+ cValToChar(nPosY) +"^FD"+ AllTrim( DC7->DC7_DESEND ) +": "+ SubStr( cEnder, nPos, DC7->DC7_POSIC ) +"^FS")

			nLoop++
			nPos += DC7->DC7_POSIC

			If Mod( nLoop, 4 ) == 0
				nPosY := 300
				nPosX += 200
			Else
				nPosY += 30
			EndIf

			DC7->( dbSkip() )
		End
		// Box
		MSCBWrite("^FO25,020^GB765,380,3^FS")
		// Linhas Horizontais
		MSCBWrite("^FO25,210^GB765,1,3^FS")
		MSCBWrite("^FO25,270^GB565,1,3^FS")
		// Linha Vertical
		MSCBWrite("^FO590,210^GB0,190,3^FS")
		// QR CODE
		MSCBWrite("^FO615,220^BQN,2,7^FDQA,"+ cEnder +"^FS")

		// Fim da etiqueta
		MSCBWrite("^XZ")
		MSCBEND()

	ElseIf cTipo == "2"

		If Mod( nEtiq, 2 ) <> 0

			// Início da etiqueta
			MSCBBEGIN(1,6) // Quantidade de etiquetas, Velocidade da impressão
			MSCBWrite("^XA")

			// Tamanho da fonte e texto do endereço
			MSCBWrite("^CF0,080")
			MSCBWrite("^FO040,040^FD"+ cEnder +"^FS")
			// Tamanho da fonte e texto da estrutura
			MSCBWrite("^CF0,15")
			MSCBWrite("^FO030,120^FDEstrutura: "+ cEstDes +"^FS")
			// Box
			MSCBWrite("^FO015,020^GB370,210,3^FS")
			// Duas linhas horizontais
			MSCBWrite("^FO015,110^GB370,1,3^FS")
			MSCBWrite("^FO015,140^GB370,1,3^FS")
			// DATA MATRIX
			MSCBWrite("^FO050,155^BXN,7,200,,,6,,2^FD"+ cEnder +"^FS")

			If nEtiq == Len( aDest ) // Última etiqueta a ser impressa
				// Fim da etiqueta
				MSCBWrite("^XZ")
				MSCBEND()
			EndIf

		Else

			// Tamanho da fonte e texto do endereço
			MSCBWrite("^CF0,080")
			MSCBWrite("^FO445,040^FD"+ cEnder +"^FS")
			// Tamanho da fonte e texto da estrutura
			MSCBWrite("^CF0,15")
			MSCBWrite("^FO440,120^FDEstrutura: "+ cEstDes +"^FS")
			// Box
			MSCBWrite("^FO425,020^GB370,210,3^FS")
			// Duas linhas horizontais
			MSCBWrite("^FO425,110^GB370,1,3^FS")
			MSCBWrite("^FO425,140^GB370,1,3^FS")
			// DATA MATRIX
			MSCBWrite("^FO470,155^BXN,7,200,,,6,,2^FD"+ cEnder +"^FS")
			// Fim da etiqueta, como a segunda sempre será a última da linha, sempre finaliza
			MSCBWrite("^XZ")
			MSCBEND()

		Endif

	EndIf

Return Nil