#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "APVT100.CH"

/*
Jean Rehermann - Solutio IT - 27/06/2017
Ponto de entrada na conferencia de entrada na leitura do código de barras
Tratamento para buscar o código de produto correto por conta do EAN13 repetido
Parametrização para permitir digitação de acordo com cada rotina chamadora
*/

User Function CBRETEAN()

	Local uAux
	Local aRet         := {}
	Local aEan128      := {}
	//Local aAreaAnt     := {}
	Local cCodBar      := ''
	Local cDL          := ''
	Local cUnDespacho  := ''
	Local cLote        := ''
	Local nQE          := 0
	Local nPos         := 0
	Local nOrdemSB1    := 0
	Local nQtdeDespacho:= 0
	Local lEAN13OU8    := .F.
	Local lEAN14       := .F.
	Local lEAN128      := .F.
	Local lEAN12813OU8 := .F.
	Local lEAN12814    := .F.
	Local lEAN12814VAR := .F.
	Local cLeitura     := PARAMIXB[1]
	Local dValid       := CtoD('')
	Local cNumSerie    := Space(20)

	//Local cAliasQry    := GetNextAlias()
	Local _lConfEnt    := IsInCallStack("WMSV073") .And. IsInCallStack("VALIDPRDLOT") // Conferencia de entrada
	Local _lEntE13     := SuperGetMV('SUL_ENTE13', .F., .T.) .And. _lConfEnt // Aceita digitar quantidade no EAN13 (apenas conferência de entrada)
	Local _lEndEnt     := IsInCallStack("DLGV080") .And. IsInCallStack("DLV30VLPRO") // Endereçamento na entrada
	Local _lEndE13     := SuperGetMV('SUL_ENDE13', .F., .T.) .And. _lEndEnt // Aceita digitar quantidade no EAN13 (apenas endereçamento entrada)
	Local _lApnSep     := IsInCallStack("DLGV030") .And. IsInCallStack("DLV030UM") // Apanhe de separação
	Local _lApnE13     := SuperGetMV('SUL_APNE13', .F., .T.) .And. _lApnSep // Aceita digitar quantidade no EAN13 (apenas apanhe separação)

	// Verifica se o usuário bipou o código do produto
	If Len( Alltrim( cLeitura ) ) <= TamSX3("B1_COD")[1]

		SB1->(DbSetOrder(1))
		If SB1->( MsSeek( xFilial('SB1') + cLeitura ) ) // Código de produto válido digitado

			If _lEndEnt .Or. _lApnSep

				// Quando for endereçamento ou apanhe não pode aceitar produto diferente do posicionado no SDB
				If !( SDB->DB_PRODUTO $ cLeitura )
					Return aRet
				Else
					nQE := Iif( _lEndE13 .Or. _lApnE13, 0, 1 )
				EndIf

			ElseIf _lConfEnt // Conferencia de entrada
				nQE := Iif( _lEntE13, 0, 1 )
			//ElseIf IsInCallStack("ALTPRDEND") // Selecionar o produto para endereçar, tratamento diferenciado
				//Return("'"+ cLeitura +"'")
			//ElseIf IsInCallStack("VLDPRO") // Validação na contagem (inventário)
				//Return( {cLeitura} )
			Else
				nQE := 1
			EndIf

			Return {SB1->B1_COD,nQE,Padr(cLote,TamSX3("CB8_LOTECT")[1]),dValid,Padr(cNumSerie,20)}
		EndIf
	EndIf

	If Len(Alltrim(cLeitura)) == 8  .or. Len(Alltrim(cLeitura)) == 13 .or. Len(Alltrim(cLeitura)) == 12
		cCodBar := AllTrim(cLeitura)
		lEAN13OU8 :=.T.

	ElseIf Len(Alltrim(cLeitura)) == 14
		cCodBar := Subs(Alltrim(cLeitura),2,12)
		cUnDespacho := Left(cLeitura,1) //-- checar o digito
		If Left(cCodBar,5) =="00000"
			cCodBar := Subs(cCodBar,6)
		EndIf
		lEAN14 := .T.
		nQE := 1
	ElseIf Len(Alltrim(cLeitura)) > TamSX3("B1_COD")[1] .and. ! UsaCB0('01')

		//aEan128 := CBAnalisa128(cLeitura)
		aEan128 := CB128Analise( AllTrim( cLeitura ) )

		If ! Empty(aEan128)

			lEAN128 := .T.
			nQE := 1
			nPos := Ascan(aEan128,{|x| x[1] == "01"})

			If nPos > 0
				cCodBar:= Subst(aEan128[nPos,2],2,12)
				cDL := Left(aEan128[nPos,2],1)
			EndIf

			nPos := Ascan(aEan128,{|x| x[1] == "02"})

			If nPos > 0
				cCodBar:= Subst(aEan128[nPos,2],2,12)
				cDL := Left(aEan128[nPos,2],1)
			EndIf

			nPos := Ascan(aEan128,{|x| x[1] == "8006"})

			If nPos > 0
				cCodBar:= Subst(aEan128[nPos,2],2,12)
				cDL := Left(aEan128[nPos,2],1)
			EndIf

			If cDL $ "12345678"
				cUnDespacho := cDL
				lEAN12814 := .T.
			ElseIf cDL =="0"
				lEAN12813OU8 := .T.
			ElseIf cDL =="9"
				lEAN12814VAR := .T.
			EndIf

			If Left(cCodBar,5) =="00000"
				cCodBar := Subs(cCodBar,6)
			EndIf
/*
		Else
			// [ZZ5_FILIAL,ZZ5_SEQUEN,ZZ5_FORNEC,ZZ5_LOJA,ZZ5_TAM,ZZ5_POSIDE,ZZ5_POSLOT,ZZ5_POSVAL,ZZ5_FORMAT,ZZ5_UNICO,ZZ5_STATUS
			// Customização dos códigos personalizados
			aAreaAnt := GetArea()
			lContinua := .T.

			cQuery := " SELECT * FROM "+ RetSqlName("ZZ5")
			cQuery += " WHERE D_E_L_E_T_ = ' ' "
			cQuery += " AND ZZ5_FORNEC = '"+ SDB->DB_CLIFOR +"' "
			cQuery += " AND ZZ5_LOJA = '"+ SDB->DB_LOJA +"' "

			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

			While !(cAliasQry)->( Eof() ) .And. lContinua

				aLeitura := RetZZ5( cLeitura )

				SB1->( dbSetOrder(5) )
				If SB1->( dbSeek( xFilial("SB1") + aLeitura[1] ) )

					If _lConfEnt
						nQE := Iif( _lEntE13, 0, 1 )
					ElseIf _lEndEnt
						nQE := Iif( _lEndE13, 0, 1 )
					ElseIf _lApnSep
						nQE := Iif( _lApnE13, 0, 1 )
					EndIf

					aRet := {SB1->B1_COD,nQE,Padr(aLeitura[2],TamSX3("CB8_LOTECT")[1]),aLeitura[3],Padr(cNumSerie,20)}

					lContinua := .F.

				EndIf
				(cAliasQry)->( dbSkip() )
			End
			(cAliasQry)->( dbCloseArea() )
			RestArea(aAreaAnt)

			If Len( aRet ) > 0
				Return aRet
			Else
				cCodBar := AllTrim(cLeitura)
				lEAN13OU8 :=.T.
			EndIf
*/
		EndIf
	Else
		If UsaCB0('01') .And. Len( AllTrim( cLeitura ) ) == Len( AllTrim( GetMv("MV_CODCB0") ) )
			Return( {} )
		Else
			cCodBar := Alltrim(cLeitura)
			lEAN13ou8 := .T.
		EndIf
	EndIf

	If ! lEAN13ou8 .And. ! lEAN14 .and. !lEAN128 .or. Empty(cCodBar)
		Return( {} )
	EndIf

	nOrdemSB1:= SB1->( IndexOrd() )
	SB1->(DbSetOrder(5))
	SB1->(DBSeek(xFilial("SB1")+cCodBar))

	SB5->(DbSetOrder(1))
	SB5->(DBSeek(xFilial("SB5")+SB1->B1_COD))

	If lEAN13ou8
		// Se estiver na rotina determinada com parâmetro permitindo ler quantidade, retorno 0, senão retorno 1
		nQE := Iif( _lEntE13 .Or. _lEndE13 .Or. _lApnE13, 0, 1 )

	ElseIf lEAN14
		nQtdeDespacho := SB5->(FieldGet(FieldPos("B5_EAN14"+cUnDespacho)))
		If nQtdeDespacho == 0
			VTAlert("EAN14 sem quantidade definida no campo B5_EAN14"+ cUnDespacho )
		EndIf
		nQE := Iif( _lEntE13 .Or. _lEndE13 .Or. _lApnE13, 0, nQtdeDespacho )

	ElseIf lEAN128
		nPos := Ascan(aEan128,{|x| x[1] == "30"})  // Qtde variavel
		If nPos > 0
			nQtdeDespacho:= Val(aEan128[nPos,2])
		EndIf
		nPos := Ascan(aEan128,{|x| x[1] == "37"}) // Qtde de itens comerciais
		If nPos > 0
			nQE:= Val(aEan128[nPos,2])
			If lEAN12814
				nQE:= nQE * SB5->(FieldGet(FieldPos("B5_EAN14"+cUnDespacho)))
			ElseIf lEAN12814VAR
				If ! Empty(nQtdeDespacho)
					nQE:= nQE * nQtdeDespacho
				EndIf
			EndIf
		Else
			nQE := SB5->( FieldGet( FieldPos("B5_EAN14"+ cUnDespacho ) ) )
		EndIf

		nQE := Iif( _lEntE13 .Or. _lEndE13 .Or. _lApnE13, 0, nQE )

		nPos := Ascan(aEan128,{|x| x[1] == "10"})  // lote
		If nPos > 0
			cLote := aEan128[nPos,2]
		EndIf
		nPos := Ascan(aEan128,{|x| x[1] == "15"})  // data de durabilidade
		If nPos > 0
			uAux:= Right(aEan128[nPos,2],2)+'/'+Subs(aEan128[nPos,2],3,2)+'/'+ Left(aEan128[nPos,2],2)
			If Left(uAux,2) =="00"
				uAux := "01"+Subs(uAux,3)
				dValid := Ctod(StrZero(LastDay(Ctod(uAux)),2)+Subs(uAux,3))
			Else
				dValid := Ctod(uAux)
			EndIf
		EndIf
		nPos := Ascan(aEan128,{|x| x[1] == "17"})  // data de validade
		If nPos > 0
			uAux:= Right(aEan128[nPos,2],2)+'/'+Subs(aEan128[nPos,2],3,2)+'/'+ Left(aEan128[nPos,2],2)
			If Left(uAux,2) =="00"
				uAux := "01"+Subs(uAux,3)
				dValid := Ctod(StrZero(LastDay(ctod(uAux)),2)+Subs(uAux,3))
			Else
				dValid := Ctod(uAux)
			EndIf
		EndIf
		nPos := Ascan(aEan128,{|x| x[1] == "21"})  // numero de serie
		If nPos > 0
			cNumSerie := aEan128[nPos,2]
		EndIf
	EndIf

	aRet := {SB1->B1_COD,nQE,Padr(cLote,TamSX3("CB8_LOTECT")[1]),dValid,Padr(cNumSerie,20)}

Return( aRet )

// Calcula o DV de um EAN13 ou EAN14
/*
Static Function GeraDV( cCB )

	Local _CBDV := AllTrim( cCB )
	Local _nX   := 1
	Local _nSum := 0
	Local _nDV  := 0

	For _nX := 1 To Len( _CBDV )
		_nSum += ( Val( SubStr( _CBDV, _nX, 1 ) ) * 3 ) / Iif( Mod( _nX, 2 ) == 0, 1, 3 )
	Next

	While Mod( _nSum + _nDV, 10 ) != 0
		_nDV++
	End

	_CBDV += cValToChar( _nDV )

Return( _CBDV )
*/

User Function RetZZ5( cLeitura )

	Local _cPosIDE := ZZ5->ZZ5_POSIDE
	Local _cPosLOT := ZZ5->ZZ5_POSLOT
	Local _cPosVAL := ZZ5->ZZ5_POSVAL
	Local _cValDat := ZZ5->ZZ5_FORMAT
	Local cProd    := ""
	Local cLote    := ""
	Local cDtVl  := ""
	Local dDtVl  := CtoD("//")
	Local _nTam    := 0
	Local aRet     := {"","",""}
	Local _cMGet   := AllTrim( cLeitura )
	Local aPosIDE, aPosLOT

	If Len( _cMGet ) >= ZZ5->ZZ5_TAM // Precisa ser maior ou igual que o tamanho definido

		aPosIDE := StrTokArr( _cPosIDE, ";" ); _nTam := ( Val( aPosIDE[2] ) - Val( aPosIDE[1] ) ) + 1; cProd := SubStr( _cMGet, Val( aPosIDE[1] ), _nTam )
		aPosLOT := StrTokArr( _cPosLOT, ";" ); _nTam := ( Val( aPosLOT[2] ) - Val( aPosLOT[1] ) ) + 1; cLote := SubStr( _cMGet, Val( aPosLOT[1] ), _nTam )
		aPosVAL := StrTokArr( _cPosVAL, ";" ); _nTam := ( Val( aPosVAL[2] ) - Val( aPosVAL[1] ) ) + 1; cDtVl := SubStr( _cMGet, Val( aPosVAL[1] ), _nTam )

		If !Empty( _cValDat )
			_cValDat := StrTran( _cValDat, "#DATA#", cDtVl )
			dDtVl    := Iif( ValType( &(_cValDat) ) == "D", &(_cValDat), dDtVl )
		Else
			dDtVl := StoD( cDtVl )
		EndIf

		aRet[1] := cProd
		aRet[2] := cLote
		aRet[3] := dDtVl

	EndIf

Return aRet

Static Function CB128Analise( cID )

	Local aAI
	Local aResultado:={}
	Local nX
	Local nPos, nPos2
	Local lVolta := .F.
	Local lErro  := .T.

	aAI := MsCbTabEan()

	lVolta := .F.
	While Len( cId ) > 0

		lErro := .T.

		For nX:= 2 To 4

			If Left( cId, 1 ) == Chr(29)
				cId := Subs( cId, 2 )
			EndIf

			nPos := ascan( aAI, {|x| Alltrim( x[1] ) == Left( cID, nX ) })

			If nPos > 0

				lErro := .f.

				If aAI[ nPos, 4 ] // variavel
					nPos2 := At( Chr(29), cID )
					nPos2 := If( nPos2 == 0, Len( cID ) + 1, nPos2 )
					nPos2 := nPos2 - nX
					aAdd( aResultado, { aAI[ nPos, 1 ], Subs( cID, nX + 1, nPos2 - 1 ), aAI[ nPos, 5 ] } )
				Else
					nPos2 := aAI[ nPos, 3 ]
					aAdd( aResultado, { aAI[ nPos, 1 ], Subs( cID, nX + 1, nPos2 ), aAI[ nPos, 5 ] } )
				EndIf

				cId := Subs( cId, nX + nPos2 + 1 )

				If Left( cId, 1 ) == Chr(29)
					cId := Subs( cId, 2 )
				EndIf

				lVolta:= .T.

				Exit

			EndIf

		Next

		If lErro
			aResultado:={}
			Exit
		EndIf

		If ! lVolta
			Exit
		EndIf

	End

Return aResultado