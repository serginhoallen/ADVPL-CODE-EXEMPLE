//------------------------------------------------------------------------
// Rotina | SDK08      | Autor | João Miguel Gonçalves | Data | 18/04/2014
//------------------------------------------------------------------------
// Descr. | Rotina para verificar em todas as empresas do grupos e  todas 
//        | as filias das empresas se a chave do título a pagar que está
//        | sendo inserido existe. Esta rotina está sendo acionada pelos
//        | campos E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, 
//        | E2_LOJA por meio do X3_VLDUSER.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
#Include 'Protheus.ch'
#DEFINE SM0_EMPRESA  3 // Código da empresa
#DEFINE SM0_UNIDNEG  4 // Código da unidade de negócio
#DEFINE SM0_FILIAL   5 // Código da filial
#DEFINE SM0_NOMRED   7 // Nome reduzido da filial
User Function SDK08()
	Local nX := 0
	Local cTRB := ''
	Local cCompE := ''
	Local cCompU := ''
	Local cCompF := ''
	Local cFilPesq := ''
	Local aSM0 := {}
	Local aFilPesq := {}
	Local aArea := {}
	Local lExist := .F.
	Local cM0_NOME := ''
	Local cM0_FILIAL := ''
	// Salvar a área atual.
	aArea := GetArea()
	// Retorna todas informações referente a empresa unidade de negócio e filial.
	aSM0 := FWArrFilAtu()
	// Retorna o modo de compartilhamento em nível empresa.
	cCompE := FWModeAccess('SE2',1) 
	// Retorna o modo de compartilhamento em nível unidade de negócio.
	cCompU := FWModeAccess('SE2',2) 
	// Retorna o modo de compartilhamento em nível grupo de empresa.
	cCompF := FWModeAccess('SE2',3) 
	// Verificar qual o tipo de retorno de compartilhamento.
	If cCompE == 'C' .And. cCompU == 'C' .And. cCompF == 'C'
		cFilPesq := xFilial( 'SE2' )
	ElseIf cCompU == 'E'
		aFilPesq := FWAllFilial( aSM0[ SM0_EMPRESA ], aSM0[ SM0_UNIDNEG ] )
	ElseIf cCompE == 'E'
		aFilPesq := FWAllUnitBusiness( aSM0[ SM0_EMPRESA ] )
	Endif
	// Montar o código de todas as filiais localizado.
	For nX := 1 To Len( aFilPesq )
		If nX > 1
			cFilPesq+="','"
		EndIf
		If cCompF == 'E'
			cFilPesq += aSM0[ SM0_EMPRESA ] + aSM0[ SM0_UNIDNEG ] + aFilPesq[ nX ]
		ElseIf cCompU == 'E'
			cFilPesq += aSM0[ SM0_EMPRESA ] + aSM0[ SM0_UNIDNEG ] + Space( Len( aFilPesq[ nX ] ) )
		ElseIf cCompE == 'E'
			cFilPesq += aSM0[ SM0_EMPRESA ] + Space( Len( aSM0[ SM0_UNIDNEG ] ) ) + Space( Len( aSM0[ SM0_FILIAL ] ) )
		EndIf
	Next nX
	// Verificar se as MEMVAR do SE2 existem para não dar erro.
	If Type('M->E2_PREFIXO')=='C' .And. ;
	   Type('M->E2_NUM')    =='C' .And. ;
	   Type('M->E2_PARCELA')=='C' .And. ;
	   Type('M->E2_TIPO')   =='C' .And. ;
	   Type('M->E2_FORNECE')=='C' .And.;
	   Type('M->E2_LOJA')   =='C' 
		// Buscar um prefixo temporário para query.
		cTRB := GetNextAlias()
		// Elaborar a query e executar.
		BeginSQL Alias cTRB							
			SELECT COUNT(*) nCOUNT, E2_FILIAL 
			FROM   %table:SE2% SE2
			WHERE  SE2.%notDel%
				    AND SE2.E2_PREFIXO = %exp:M->E2_PREFIXO%
				    AND SE2.E2_NUM     = %exp:M->E2_NUM%
				    AND SE2.E2_PARCELA = %exp:M->E2_PARCELA%
				    AND SE2.E2_TIPO    = %exp:M->E2_TIPO%
				    AND SE2.E2_FORNECE = %exp:M->E2_FORNECE%
				    AND SE2.E2_LOJA    = %exp:M->E2_LOJA%
				    AND SE2.E2_FILIAL  IN (%exp:cFilPesq%)
			GROUP BY E2_FILIAL
		EndSQL
		// Avaliar o conteúdo/retorno da query.
		If (cTRB)->( .NOT. EOF() ) .AND. (cTRB)->nCOUNT > 0
			cM0_NOME := RTrim(Posicione('SM0',1,cEmpAnt+(cTRB)->E2_FILIAL,'M0_NOME'))
			cM0_FILIAL := RTrim(Posicione('SM0',1,cEmpAnt+(cTRB)->E2_FILIAL,'M0_FILIAL'))
			MsgAlert( 'Os dados do prefixo, número, parcela, tipo, fornecedor e loja deste título a pagar foi localizado na filial '+;
			cM0_NOME+' '+cM0_FILIAL + '.', 'SDK08 - Criticar título' )
			lExit := .T.
		EndIf
		// Fechar a query.
		(cTRB)->( dbCloseArea() )
		// Restaurar a área atual.
		RestArea( aArea )
	Endif
Return( .NOT. lExist )
//------------------------------------------------------------------------
// Rotina | SDK08Upd  | Autor | João Miguel Gonçalves | Data | 18/04/2014
//------------------------------------------------------------------------
// Descr. | Rotina de update, seu objetivo é inserir no X3_VLDUSER dos 
//        | campos E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, 
//        | E2_LOJA.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDK08Upd()
	If MsgYesNo('Confirma a execução do update para o X3_VLDUSER dos campos chaves do SE2?')
		FWMsgRun(, {|oSay| UpdSDK08() })
	Endif
Return
//------------------------------------------------------------------------
// Rotina | UpdSDK08   | Autor | João Miguel Gonçalves | Data | 18/04/2014
//------------------------------------------------------------------------
// Descr. | Rotina de execução da rotina de update SDK08Upd.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function UpdSDK08()
	Local nI := 0
	Local aCpos := {}
	Local cX3_VLDUSER := ''
	aCpos := { 'E2_PREFIXO', 'E2_NUM', 'E2_PARCELA', 'E2_TIPO', 'E2_FORNECE', 'E2_LOJA' }
	SX3->( dbSetOrder( 2 ) )
	For nI := 1 To Len( aCpos )
		SX3->( dbSeek( aCpos[ nI ] ) )
		If .NOT. ( 'SDK08' $ Upper( Trim( SX3->X3_VLDUSER ) ) )
			If Empty( SX3->X3_VLDUSER )
				cX3_VLDUSER := 'U_SDK08()'
			Else
				cX3_VLDUSER := RTrim( SX3->X3_VLDUSER ) + '.And. U_SDK08()'
			Endif
			SX3->( RecLock( 'SX3', .F. ) )
			SX3->X3_VLDUSER := cX3_VLDUSER
			SX3->( MsUnLock() )
		Endif
	Next nI
	MsgInfo( 'Update executado.' )
Return