//------------------------------------------------------------------------
// Rotina | SDK13      | Autor | João Miguel Gonçalves | Data | 24/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina para verificar em todas as empresas do grupos e  todas 
//        | as filias das empresas se a chave do documento de entrada
//        | estás endo inserido existe. Esta rotina está sendo acionada pelos
//        | campos F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO por meio 
//        | do X3_VLDUSER.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
#Include 'Protheus.ch'
#DEFINE SM0_EMPRESA  3 // Código da empresa
#DEFINE SM0_UNIDNEG  4 // Código da unidade de negócio
#DEFINE SM0_FILIAL   5 // Código da filial
User Function SDK13()
	Local nX 			:= 0
	Local cTRB 			:= ''
	Local cCompE 		:= ''
	Local cCompU 		:= ''
	Local cCompF 		:= ''
	Local cFilPesq 		:= ''
	Local aSM0 			:= {}
	Local aFilPesq 		:= {}
	Local aArea 		:= {}
	Local lExist 		:= .F.
	Local cM0_NOME 		:= ''
	Local cM0_FILIAL	:= ''
	
	Local cCodUsr		:= RetCodUsr()

	If U_AMBVLDGP(SuperGetMV("ZZ_GPNFDPL",,"")) //FwIsAdmin(cCodUsr)
		RETURN(.T.)
	EndIf
	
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
		cFilPesq := xFilial( 'SF1' )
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
	// Verificar se as variáveis do padrão existem para não dar erro.
	If Type('cNFiscal') =='C' .And. ;
	   Type('cSerie')   =='C' .And. ;
	   Type('cA100For') =='C' .And. ;
	   Type('cLoja')    =='C' .And. ;
	   Type('cTipo')    =='C'
		// Buscar um prefixo temporário para query.
		cTRB := GetNextAlias()
		// Elaborar a query e executar.
		BeginSQL Alias cTRB
			SELECT COUNT(*) nCOUNT, F1_FILIAL
			FROM %table:SF1% SF1
			WHERE  SF1.F1_DOC         = %exp:cNFiscal%
			       AND SF1.F1_FORNECE = %exp:cA100For%
			       AND SF1.F1_LOJA    = %exp:cLoja%
			       AND SF1.F1_TIPO    = %exp:cTipo%
			       AND SF1.%notDel%
			GROUP  BY F1_FILIAL			       
		EndSQL
		// Avaliar o conteúdo/retorno da query.
		If (cTRB)->( .NOT. EOF() ) .AND. (cTRB)->nCOUNT > 0
			cM0_NOME   := RTrim( Posicione( 'SM0', 1, cEmpAnt + (cTRB)->F1_FILIAL, 'M0_NOME' ) )
			cM0_FILIAL := RTrim( Posicione( 'SM0', 1, cEmpAnt + (cTRB)->F1_FILIAL, 'M0_FILIAL' ) )
			MsgAlert( 'Os dados do tipo da nota, número, fornecedor e loja deste documento de entrada foi localizado na filial '+;
			cM0_NOME+' '+cM0_FILIAL + '.', 'SDK13 - Criticar documento de entrada' )
			lExist := .T.
		EndIf
		// Fechar a query.
		(cTRB)->( dbCloseArea() )
		// Restaurar a área atual.
		RestArea( aArea )
		
	Endif
	
	
	If lExist
		If MsgYesNo("Você possui uma Senha Especial de Liberação?") 
			lExist := ! U_AMBSENHA(.F.,"MATA103",xFilial("SF1") + cNFiscal + cA100For + cLoja)
		EndIf
	EndIf
Return( .NOT. lExist )
//------------------------------------------------------------------------
// Rotina | SDK13Upd  | Autor | João Miguel Gonçalves | Data | 24/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina de update, seu objetivo é inserir no X3_VLDUSER dos 
//        | campos F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
User Function SDK13Upd()
	If MsgYesNo('Confirma a execução do update para o X3_VLDUSER dos campos chaves do SF1?')
		FWMsgRun(, {|oSay| UpdSDK13() })
	Endif
Return
//------------------------------------------------------------------------
// Rotina | UpdSDK13   | Autor | João Miguel Gonçalves | Data | 24/06/2014
//------------------------------------------------------------------------
// Descr. | Rotina de execução da rotina de update SDK13Upd.
//------------------------------------------------------------------------
// Uso    | Grupo Ambipar 
//------------------------------------------------------------------------
Static Function UpdSDK13()
	Local nI := 0
	Local aCpos := {}
	Local cX3_VLDUSER := ''
	aCpos := { 'F1_DOC', 'F1_SERIE', 'F1_FORNECE', 'F1_LOJA', 'F1_TIPO' }
	SX3->( dbSetOrder( 2 ) )
	For nI := 1 To Len( aCpos )
		SX3->( dbSeek( aCpos[ nI ] ) )
		If .NOT. ( 'SDK13' $ Upper( Trim( SX3->X3_VLDUSER ) ) )
			If Empty( SX3->X3_VLDUSER )
				cX3_VLDUSER := 'U_SDK13()'
			Else
				cX3_VLDUSER := RTrim( SX3->X3_VLDUSER ) + '.And. U_SDK13()'
			Endif
			SX3->( RecLock( 'SX3', .F. ) )
			SX3->X3_VLDUSER := cX3_VLDUSER
			SX3->( MsUnLock() )
		Endif
	Next nI
	MsgInfo( 'Update executado.' )
Return