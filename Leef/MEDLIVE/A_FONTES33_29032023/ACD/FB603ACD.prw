// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : ACD
// Fonte    : FB603ACD
// Função   : FB603ACD
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 30/07/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Tela para reimpressão de etiquetas
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     | 
//    3     | 
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"

User Function FB603ACD()
	Local aRet := {}
	Local aParamBox := {}
	Local bOk := {|| .T. }
	Local aButtons := {}
	Local lCentered := .T.
	Local nPosX := 0
	Local nPosY := 0
	Local oDlg := nil
	Local cLoad := ""
	Local lCanSave := .F.
	Local lUserSave := .F.
	Local lRet := .F.
	
	Local cCodCB5  := Space(06)
	Local cEtiqDe  := Space(10)
	Local cEtiqAte := Space(10)
	Local cProduto := Space(15)

	AADD( aParamBox, { 1, "Local de Impressão"	, cCodCB5	, "@!", "Vazio() .or. EXISTCPO('CB5')", "CB5", "", 50, .T. } )
	AADD( aParamBox, { 1, "Etiqueta de?"		, cEtiqDe	, "@!", "", "CB0", "", 50, .F. } )
	AADD( aParamBox, { 1, "Etiqueta até?"		, cEtiqAte	, "@!", "", "CB0", "", 50, .F. } )
	AADD( aParamBox, { 1, "Produto ?"			, cProduto	, "@!", "", "SB1", "", 50, .F. } )
	
	While .T.
	
		If ParamBox( aParamBox, "Impressão Etiqueta - FB603ACD", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )	
	
			U_FB601ACD( aRet[1], aRet[2], aRet[3],, aRet[4] )
		
		Else
		
			Exit
	
		Endif
	
	End

Return

