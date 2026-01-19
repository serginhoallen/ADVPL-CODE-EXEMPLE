//+------------------------------------------------------------------------+
//| Pesquisa Diwibom - Tela para Cadastro de pesquisas | Data | 04.09.2014 |
//+------------------------------------------------------------------------+
#Include "Protheus.ch"
User Function DW_CADPESQ()
Private cCadastro := "Pesquisas"
Private aRotina := {}
Private oCodigo
Private oDescricao
Private cCodigo := ""
Private cDesc := ""
Private bCampo := {|nField| FieldName(nField) }
Private aSize := {}
Private aInfo := {}
Private aObj := {}
Private aPObj := {}
Private aPGet := {}
// Retorna a área útil das janelas Protheus
aSize := MsAdvSize()
// Será utilizado três áreas na janela
// 1ª - Enchoice, sendo 80 pontos pixel
// 2ª - MsGetDados, o que sobrar em pontos pixel é para este objeto
// 3ª - Rodapé que é a própria janela, sendo 15 pontos pixel
AADD( aObj, { 100, 080, .T., .F. })
AADD( aObj, { 100, 100, .T., .T. })
AADD( aObj, { 100, 015, .T., .F. })
// Cálculo automático da dimensões dos objetos (altura/largura) em pixel
aInfo := { aSize[1], aSize[2], aSize[3], aSize[4], 3, 3 }
aPObj := MsObjSize( aInfo, aObj )
// Cálculo automático de dimensões dos objetos MSGET
aPGet := MsObjGetPos( (aSize[3] - aSize[1]), 315, { {004, 024, 240, 270} } )
AADD( aRotina, {"Pesquisar"  ,"AxPesqui"  ,0,1})
AADD( aRotina, {"Visualizar" ,'U_Mod3Mnt' ,0,2})
AADD( aRotina, {"Incluir"    ,'U_PesqInc' ,0,3})
AADD( aRotina, {"Alterar"    ,'U_Mod3Mnt' ,0,4})
//AADD( aRotina, {"Excluir"    ,'U_Mod3Mnt' ,0,5})  

//AADD( aRotina, {"Cad. Perguntas" ,'U_DW_PERG',0,6})  


dbSelectArea("ZZD")
dbSetOrder(1)
dbGoTop()
MBrowse(,,,,"ZZD")
Return

//+--------------------------------------------------------------------+
//| Descr. | Rotina para incluir dados. |
//+--------------------------------------------------------------------+
User Function PesqInc( cAlias, nReg, nOpc )
Local oDlg
Local oGet
Local nX := 0
Local nOpcA := 0
Private aHeader := {}           
Private aCOLS := {}
Private aGets := {}
Private aTela := {}
dbSelectArea( cAlias )
dbSetOrder(1)
For nX := 1 To FCount()
	M->&( Eval( bCampo, nX ) ) := CriaVar( FieldName( nX ), .T. )
Next nX
Mod3aHeader()
Mod3aCOLS( nOpc )
DEFINE MSDIALOG oDlg TITLE cCadastro FROM ;
aSize[7],aSize[1] TO aSize[6],aSize[5] OF oMainWnd PIXEL
EnChoice( cAlias, nReg, nOpc, , , , , aPObj[1])
// Atualização do nome do cliente
//@ aPObj[3,1],aPGet[1,1] SAY "Codigo: " SIZE 70,7 OF oDlg PIXEL
//@ aPObj[3,1],aPGet[1,2] SAY oCodigo VAR cCodigo SIZE 98,7 OF oDlg PIXEL
// Atualização do total
//@ aPObj[3,1],aPGet[1,3] SAY "Descricao: " SIZE 70,7 OF oDlg PIXEL

//@ aPObj[3,1],aPGet[1,4] SAY oDesc VAR cDesc PICTURE "@E 9,999,999,999.99" SIZE 70,7 OF oDlg PIXEL
oGet := MSGetDados():New(aPObj[2,1],aPObj[2,2],aPObj[2,3],aPObj[2,4],nOpc,"U_Mod3LOk()",".T.","+ZZG_ORDEM",.T.)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| IIF( Mod3TOk().And. Obrigatorio( aGets, aTela ), ( nOpcA := 1, oDlg:End() ) , alert("Saiu")  ) },{|| oDlg:End() })
If nOpcA == 1 .And. nOpc == 3
	Mod3Grv( nOpc )
	//ConfirmSXE()
Else 
	// Voltar Sequencial
	RollBackSx8()
	
Endif
Return    

//+--------------------------------------------------------------------+
//| Descr. | Rotina para atualizar a variável com o total dos itens. |
//+--------------------------------------------------------------------+
User Function Mod3LOk()
Local nI := 0
//nTotal := 0
For nI := 1 To Len( aCOLS )
	If aCOLS[nI,Len(aHeader)+1]
		Loop
	Endif
	//nTotal+=Round(aCOLS[nI,GdFieldPos("ZA2_QTDVEN")]*aCOLS[nI,GdFieldPos("ZA2_PRCVEN")],2)
Next nI
//oTotal:Refresh()      
Return(.T.)                                         
                     
//+--------------------------------------------------------------------+
//| Descr. | Rotina para validar os itens se foram preenchidos. |
//+--------------------------------------------------------------------+
Static Function Mod3TOk()
Local nI := 0
Local lRet := .T.
For nI := 1 To Len(aCOLS)
	If aCOLS[nI, Len(aHeader)+1]
		Loop
	Endif

	// Validacao para nao permitir incluir duas perguntas iguais na pesquisa
	_cCodPerg := aCOLS[nI,GdFieldPos("ZZG_CODPER")]
	_nRep := 0
	For _nLin := 1 To Len(aCOLS)       
		If _cCodPerg = aCOLS[_nLin,GdFieldPos("ZZG_CODPER")]  .and. ! aCOLS[_nLin, Len(aHeader)+1]
			_nRep ++ 
		EndIf	
	Next            
	If _nRep > 1
		MsgAlert("Nao é permitido cadastrar perguntas iguais ("+_cCodPerg+") para a mesma pesquisa.",cCadastro)
		lRet := .F.
	EndIf
			  
	If Empty(aCOLS[nI,GdFieldPos("ZZG_CODPER")]) .And. lRet
		MsgAlert("Preencher campos obrigatorios.",cCadastro)
		lRet := .F.
	Endif
		
	If Empty(aCOLS[nI,GdFieldPos("ZZG_ORDEM")]) .And. lRet
		MsgAlert("Preencher campos obrigatorios.",cCadastro)
		lRet := .F.
	Endif
	
	If !lRet
		Exit
	Endif
Next
Return( lRet )     

//+--------------------------------------------------------------------+
//| Descr. | Rotina para montar o vetor aHeader. |
//+--------------------------------------------------------------------+
Static Function Mod3aHeader()
Local aArea := GetArea()
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("ZZG")
While !EOF() .And. X3_ARQUIVO == "ZZG"
	If X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL .and. X3_CAMPO <> 'ZZG_CODPES'
		AADD( aHeader, { Trim( X3Titulo() ),;
		X3_CAMPO,;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO,;
		X3_CONTEXT})
	Endif
	dbSkip()
End
RestArea(aArea)
Return      

//+--------------------------------------------------------------------+
//| Descr. | Rotina para montar o vetor aCOLS. |
//+--------------------------------------------------------------------+
Static Function Mod3aCOLS( nOpc )
Local aArea := GetArea()
Local cChave := ""
Local cAlias := "ZZG"
Local nI := 0
If nOpc <> 3
	cChave := ZZD->ZZD_COD
	dbSelectArea( cAlias )
	dbSetOrder(2)
	dbSeek( xFilial( cAlias ) + cChave )     
	While !EOF() .And. ZZG->( ZZG_FILIAL + ZZG_CODPES ) == xFilial( cAlias ) +	cChave
		AADD( aREG, ZZG->( RecNo() ) )
		AADD( aCOLS, Array( Len( aHeader ) + 1 ) )
		For nI := 1 To Len( aHeader )    
			If aHeader[nI,2] = 'ZZG_DSCPER'
				aCOLS[Len(aCOLS),nI] :=	POSICIONE("ZZF",1,XFILIAL("ZZF")+FieldGet(FieldPos(aHeader[nI-1,2])),"ZZF_DESC") // Descricao da Pergunta				
			Else
				If aHeader[nI,10] == "V"
					aCOLS[Len(aCOLS),nI] := CriaVar(aHeader[nI,2],.T.)
				Else
					aCOLS[Len(aCOLS),nI] :=	FieldGet(FieldPos(aHeader[nI,2]))
				Endif
			EndIF	
		Next nI
		aCOLS[Len(aCOLS),Len(aHeader)+1] := .F.
		dbSkip()
	End
Else
	AADD( aCOLS, Array( Len( aHeader ) + 1 ) )
	For nI := 1 To Len( aHeader )
		aCOLS[1, nI] := CriaVar( aHeader[nI, 2], .T. )
	Next nI
//	aCOLS[1, GdFieldPos("ZZG_CODPER")] := "   "
	aCOLS[1, GdFieldPos("ZZG_ORDEM")] := "01"
	aCOLS[1, Len( aHeader )+1 ] := .F.
Endif
Restarea( aArea )
Return

//+--------------------------------------------------------------------+
//| Descr. | Rotina para efetuar a gravação nas tabelas. |
//+--------------------------------------------------------------------+
Static Function Mod3Grv( nOpc, aAltera )
Local nX := 0
Local nI := 0
// Se for inclusão
If nOpc == 3
	// Grava os itens
	dbSelectArea("ZZG")
	dbSetOrder(1)
	For nX := 1 To Len( aCOLS ) 	
		lOk := .F.		
		//If lOk
			RecLock( "ZZG", .T. )
			For nI := 1 To Len( aHeader )
				FieldPut( FieldPos( Trim( aHeader[nI, 2] ) ),aCOLS[nX,nI] )
			Next nI
			ZZG->ZZG_FILIAL := xFilial("ZZG")
			ZZG->ZZG_CODPES := M->ZZD_COD
			MsUnLock()
			ConfirmSX8()
		//Endif
	Next nX
	// Grava o Cabeçalho
	dbSelectArea( "ZZD" )
	RecLock( "ZZD", .T. )
	For nX := 1 To FCount()
		If "FILIAL" $ FieldName( nX )
			FieldPut( nX, xFilial( "ZZD" ) )
		Else
			FieldPut( nX, M->&( Eval( bCampo, nX ) ) )
		Endif
	Next nX
	MsUnLock()
	ConfirmSX8()
Endif  

// Se for alteração
If nOpc == 4
	// Grava os itens conforme as alterações
	dbSelectArea("ZZG")
	dbSetOrder(1)
	For nX := 1 To Len( aCOLS )
		If nX <= Len( aREG )
			dbGoto( aREG[nX] )
			RecLock("ZZG",.F.)
			If aCOLS[ nX, Len( aHeader ) + 1 ]
				dbDelete()
			Endif
		Else
			If !aCOLS[ nX, Len( aHeader ) + 1 ]
				RecLock( "ZZG", .T. )
			Endif
		Endif
		If !aCOLS[ nX, Len(aHeader)+1 ]
			For nI := 1 To Len( aHeader )
				FieldPut( FieldPos( Trim( aHeader[ nI, 2] ) ),;
				aCOLS[ nX, nI ] )
			Next nI
			ZZG->ZZG_FILIAL := xFilial("ZZG")		 
			ZZG->ZZG_CODPES := M->ZZD_COD
		Endif
		MsUnLock()
	Next nX
	// Grava o Cabeçalho
	dbSelectArea("ZZD")
	RecLock( "ZZD", .F. )
	For nX := 1 To FCount()
		If "FILIAL" $ FieldName( nX )
			FieldPut( nX, xFilial("ZZD"))
		Else
			FieldPut( nX, M->&( Eval( bCampo, nX ) ) )
		Endif
	Next
	MsUnLock()
Endif              

// Se for exclusão
If nOpc == 5
	// Deleta os Itens
	dbSelectArea("ZZG")
	dbSetOrder(1)
	dbSeek(xFilial("ZZG") + M->ZZD_COD)
	While !EOF() .And. ZZG->(ZZG_FILIAL + ZZG_CODPES) == xFilial("ZZG") +M->ZZD_COD
		RecLock("ZZG")
		dbDelete()
		MsUnLock()
		dbSkip()
	End
	// Deleta o Cabeçalho
	dbSelectArea("ZZD")
	RecLock("ZZD",.F.)
	dbDelete()
	MsUnLock()
Endif


Return
                        
//+--------------------------------------------------------------------+       
//| Descr. | Rotina para Visualizar, Alterar e Excluir dados. |
//+--------------------------------------------------------------------+
User Function Mod3Mnt( cAlias, nReg, nOpc )
Local oDlg
Local oGet
Local nX := 0
Local nOpcA := 0
Private aHeader := {}
Private aCOLS := {}
Private aGets := {}
Private aTela := {}
Private aREG := {}
dbSelectArea( cAlias )
dbSetOrder(1)
For nX := 1 To FCount()
	M->&( Eval( bCampo, nX ) ) := FieldGet( nX )
Next nX
Mod3aHeader()
Mod3aCOLS( nOpc )
DEFINE MSDIALOG oDlg TITLE cCadastro FROM ;
aSize[7],aSize[1] TO aSize[6],aSize[5] OF oMainWnd PIXEL
EnChoice( cAlias, nReg, nOpc, , , , , aPObj[1])
// Atualização do nome do cliente
//@ aPObj[3,1],aPGet[1,1] SAY "Cliente: " SIZE 70,7 OF oDlg PIXEL
//@ aPObj[3,1],aPGet[1,2] SAY oCliente VAR cCliente SIZE 98,7 OF oDlg PIXEL
// Atualização do total
//@ aPObj[3,1],aPGet[1,3] SAY "Valor Total: " SIZE 70,7 OF oDlg PIXEL
//@ aPObj[3,1],aPGet[1,4] SAY oTotal VAR nTotal PICTURE "@E 9,999,999,999.99" SIZE 70,7 OF oDlg PIXEL
//U_Mod3Cli()
oGet := MSGetDados():New(aPObj[2,1],aPObj[2,2],aPObj[2,3],aPObj[2,4],nOpc,"U_Mod3LOk()",".T.",/*"+ZA2_ITEM"*/,.T.)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| IIF( Mod3TOk().And.Obrigatorio( aGets, aTela ), ( nOpcA := 1, oDlg:End() ),NIL ) },{|| oDlg:End() })
If nOpcA == 1 .And. ( nOpc == 4 .Or. nOpc == 5 )
	Mod3Grv( nOpc, aREG )
Endif
Return       

Return
                
