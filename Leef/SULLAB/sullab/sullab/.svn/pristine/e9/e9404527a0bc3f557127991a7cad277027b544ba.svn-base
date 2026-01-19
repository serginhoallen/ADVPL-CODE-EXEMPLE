#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"

/*/-----------------------------------------------------------------/
{Protheus.doc} SULW001
Rotina para cadastramento de layouts de etiquetas de forncedores
para identificação na leitura

@type  User Function
@author Jean Rehermann - Solutio IT
@since 18/07/2019
@version P12

@return Nil
/-----------------------------------------------------------------/*/
User Function SULW001()

	Local aButtons := {}
	Local aRotAdic := {}

	// Adiciona chamada no Ações Relacioandas da tela
	aAdd( aButtons, { "PRODUTO", {|| U_TstCfg(.F.) }, "Teste", "Testar Configuração" }  )
	// Adiciona chamada no browse da rotina
	aAdd( aRotAdic, { "Testar Configuração", "U_TstCfg(.T.)", 0 , 2 } )

	AxCadastro( "ZZ5", "Layout de Etiquetas - Fornecedores", "AllwaysTrue()", "AllwaysTrue()", aRotAdic, , , , , , , aButtons )

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} TstCfg
Valida as informações do buffer lido

@type  User Function
@author Jean Rehermann - Solutio IT
@since 19/07/2019
@version P12

@Param lPos Lógico = Se usa posicionamento na tabela (ZZ5->) ou campos da tela (M->)

@return Nil
/-----------------------------------------------------------------/*/
User Function TstCfg(lPos)

	Local oDlg1
	Local oSay1
	Local oMGet1
	Local oBtn1
	Local _nTam  := 0
	Local _nOpc  := 0
	Local _cMGet := ""
	Local cProd  := ""
	Local cLote  := ""
	Local cDtVl  := ""
	Local dDtVl  := CtoD("//")
	Local cMGet  := Space(250)
	Local _cMens := CHR(13) + CHR(10)
	Local aPosIDE, aPosLOT, aPosVAL
	Local _cPosIDE := Iif( lPos, ZZ5->ZZ5_POSIDE, M->ZZ5_POSIDE )
	Local _cPosLOT := Iif( lPos, ZZ5->ZZ5_POSLOT, M->ZZ5_POSLOT )
	Local _cPosVAL := Iif( lPos, ZZ5->ZZ5_POSVAL, M->ZZ5_POSVAL )
	Local _cValDat := Iif( lPos, ZZ5->ZZ5_FORMAT, M->ZZ5_FORMAT )

	Default lPos := .T.

	oDlg1  := MSDialog():New( 092,232,203,734,"Teste de Leitura",,,.F.,,,,,,.T.,,,.T. )
	oSay1  := TSay():New( 004,004,{||"Efetue a leitura no campo abaixo para validar as informações lidas"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,168,012)
	oMGet1 := TMultiGet():New( 020,004,{|u| If(PCount()>0,cMGet:=u,cMGet)},oDlg1,196,024,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	oBtn1  := TButton():New( 020,204,"Validar",oDlg1,{ || If( ValCfg(lPos,cMGet),(_nOpc:=1,oDlg1:End()),_nOpc:=0) },032,024,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)

	If _nOpc == 1

		_cMGet := AllTrim( cMGet )

		aPosIDE := StrTokArr( _cPosIDE, ";" ); _nTam := ( Val( aPosIDE[2] ) - Val( aPosIDE[1] ) ) + 1; cProd := SubStr( _cMGet, Val( aPosIDE[1] ), _nTam )
		aPosLOT := StrTokArr( _cPosLOT, ";" ); _nTam := ( Val( aPosLOT[2] ) - Val( aPosLOT[1] ) ) + 1; cLote := SubStr( _cMGet, Val( aPosLOT[1] ), _nTam )
		aPosVAL := StrTokArr( _cPosVAL, ";" ); _nTam := ( Val( aPosVAL[2] ) - Val( aPosVAL[1] ) ) + 1; cDtVl := SubStr( _cMGet, Val( aPosVAL[1] ), _nTam )

		If !Empty( _cValDat )
			_cValDat := StrTran( _cValDat, "#DATA#", cDtVl )
			dDtVl    := Iif( ValType( &(_cValDat) ) == "D", &(_cValDat), dDtVl )
		EndIf

		_cMens += "Produto lido:    "+ cProd + CHR(13) + CHR(10)
		_cMens += "Lote lido:       "+ cLote + CHR(13) + CHR(10)
		_cMens += "Validade lida:   "+ cDtVl + CHR(13) + CHR(10)
		_cMens += "Data convertida: "+ DtoC( dDtVl ) + CHR(13) + CHR(10)

		Aviso( "Validação de Leitura", _cMens, {"Fechar"}, 3, "Verifique abaixo o resultado da validação",,, .F. )

	EndIf

Return Nil

/*/-----------------------------------------------------------------/
{Protheus.doc} ValCfg
Valida se os campos estão configurados corretamente para testar a
leitura

@type  Static Function
@author Jean Rehermann - Solutio IT
@since 26/07/2019
@version P12

@Param lPos Lógico = Se usa posicionamento na tabela (ZZ5->) ou campos da tela (M->)
@Param cMGet Caractere = Conteúdo lido para ser testado

@return _lRet = .T. ou .F.
/-----------------------------------------------------------------/*/
Static Function ValCfg(lPos,cMGet)

	Local _lRet := .T.
	Local _cPosIDE := AllTrim( Iif( lPos, ZZ5->ZZ5_POSIDE, M->ZZ5_POSIDE ) )
	Local _cPosLOT := AllTrim( Iif( lPos, ZZ5->ZZ5_POSLOT, M->ZZ5_POSLOT ) )
	Local _cPosVAL := AllTrim( Iif( lPos, ZZ5->ZZ5_POSVAL, M->ZZ5_POSVAL ) )
	Local _cMGet   := AllTrim( cMGet )

	// Valida se o campo da leitura foi informado
	If Empty( cMGet )
		MsgAlert("O campo da leitura está vazio")
		_lRet := .F.
	Else
		// Valida o campo do posicionamento da identificação do produto
		If Empty(_cPosIDE)
			MsgAlert("O campo do posicionamento da identificação do produto está vazio")
			_lRet := .F.
		Else
			If AT( ";", _cPosIDE ) == 0
				MsgAlert("Utilize ';' como separador no campo do posicionamento da identificação do produto Ex.: 000;999")
				_lRet := .F.
			Else
				If Len( StrTokArr( _cPosIDE, ";") ) < 2
					MsgAlert("O campo do posicionamento da identificação do produto não está correto Ex.: 000;999")
					_lRet := .F.
				Else
					If Val( StrTokArr( _cPosIDE, ";")[2] ) < Val( StrTokArr( _cPosIDE, ";")[1] )
						MsgAlert("A posição inicial não pode ser maior que a posição final no campo do posicionamento da identificação do produto")
						_lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf

		// Valida o campo do posicionamento do lote
		If _lRet
			If Empty(_cPosLOT)
				MsgAlert("O campo do posicionamento do lote está vazio")
				_lRet := .F.
			Else
				If AT( ";", _cPosLOT ) == 0
					MsgAlert("Utilize ';' como separador no campo de posicionamento do lote Ex.: 000;999")
					_lRet := .F.
				Else
					If Len( StrTokArr( _cPosLOT, ";") ) < 2
						MsgAlert("O campo do posicionamento do lote não está correto Ex.: 000;999")
						_lRet := .F.
					Else
						If Val( StrTokArr( _cPosLOT, ";")[2] ) < Val( StrTokArr( _cPosLOT, ";")[1] )
							MsgAlert("A posição inicial não pode ser maior que a posição final no campo do posicionamento do lote")
							_lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		// Valida o campo do posicionamento da validade do lote
		If _lRet
			If Empty(_cPosVAL)
				MsgAlert("O campo do posicionamento da validade do lote está vazio")
				_lRet := .F.
			Else
				If AT( ";", _cPosVAL ) == 0
					MsgAlert("Utilize ';' como separador no campo de posicionamento da validade do lote Ex.: 000;999")
					_lRet := .F.
				Else
					If Len( StrTokArr( _cPosVAL, ";") ) < 2
						MsgAlert("O campo do posicionamento da validade do lote não está correto Ex.: 000;999")
						_lRet := .F.
					Else
						If Val( StrTokArr( _cPosVAL, ";")[2] ) < Val( StrTokArr( _cPosVAL, ";")[1] )
							MsgAlert("A posição inicial não pode ser maior que a posição final no campo do posicionamento da validade do lote")
							_lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

	EndIf

Return _lRet

/*/-----------------------------------------------------------------/
{Protheus.doc} ZZESEQ
Gera a sequencia de layout para cada fornecedor / loja
Acionado à partir de gatilho do campo ZZ5_FORNEC Seq 002

@type  User Function
@author Jean Rehermann - Solutio IT
@since 26/07/2019
@version P12

@return _cSeq = Sequencia que pode variar de 01 a ZZ
/-----------------------------------------------------------------/*/
User Function ZZESEQ()

	Local _cQuery := ""
	Local _cAlias := ""
	Local _cSeq   := "00"
	Local _aArea  := GetArea()

	_cQuery := "SELECT ISNULL( MAX(ZZ5_SEQUEN), '00' ) AS TOT "
	_cQuery += " FROM " + RetSqlName("ZZ5")
	_cQuery += " WHERE ZZ5_FORNEC  = '"+ M->ZZ5_FORNEC +"'"
	_cQuery += " AND   ZZ5_LOJA    = '"+ M->ZZ5_LOJA +"'"
	_cQuery += " AND D_E_L_E_T_    = ' ' "

	TCQuery _cQuery New Alias ( _cAlias := GetNextAlias() )
	_cSeq := (_cAlias)->TOT
	(_cAlias)->( DbCloseArea() )

	_cSeq := Soma1( _cSeq )

	RestArea( _aArea )

Return _cSeq