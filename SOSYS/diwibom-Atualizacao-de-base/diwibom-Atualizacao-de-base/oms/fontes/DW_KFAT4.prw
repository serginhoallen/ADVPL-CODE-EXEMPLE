#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"

User Function DW_KFAT4()



//Declaracao de Variaveis
Private cCadastro := "Cadastro de Descontos Promocionais"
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
aPosObj := MsObjSize( aInfo, aObj )
// Cálculo automático de dimensões dos objetos MSGET
aPosGet := MsObjGetPos( (aSize[3] - aSize[1]), 315, { {10,40,70 ,100,130,160,190,220,250,280} ,;
													  {10,40,100,130,160,190,220,250,280},;
													  {10,40,70 ,100,130,160,190,220,250,280}} )
/*aPosGet := MsObjGetPos(aSize[3]-aSize[1],305,;
				{{10,40,95,140,200,234,268},;
				{10,40,111,140,223,268,63},;
				{5,70,160,205,295},;
				{6,34,200,215},;
				{6,34,80,113,160,185},;
				{6,34,245,268,260},;
				{10,50,150,190},;
				{273,130,190},;
				{8,45,80,103,139,173,200,235,270},;
				{133,190,144,190,289,293},;
				{142,293,140},;
				{9,47,188,148,9,146} } )*/




//Monta um aRotina proprio
Private aRotina := {{"Pesquisar"  , "AxPesqui",  0,1} ,;
                    {"Visualizar" , "AxVisual",  0,2} ,;
                    {"Incluir"    , "U_DWZ3Inc", 0,3} ,;
                    {"Alterar"    , "U_DWZ3Inc", 0,4} ,;
                    {"Excluir"    , "U_DWZ3Inc",  0,5} ,;
                    {"Incluir Item",   "U_VALIDI",  0,3} ,;
                    {"Alterar Item" ,   "U_VALIDA", 0,4} ,;
                    {"Excluir Item",   "AxDeleta",  0,5} ,;
                    {"Consulta",  "U_ML_CDEP", 0,6}}

Private cDelFunc := ".T."

Private cString := "SZ3"

dbSelectArea("SZ3")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return




//+--------------------------------------------------------------------+
//| Descr. | Rotina para incluir dados. |
//+--------------------------------------------------------------------+
User Function DWZ3Inc( cAlias, nReg, nOpc )
Local oDlg
Local oGet
Local nX := 0
Local nOpcA := 0
Private aHeader := {}           
Private aCOLS := {}
Private aGets := {}
Private aTela := {}
Private aREG := {}
Private cCodCad   := If(Inclui, UltCadCod(),SZ3->Z3_CODCAD)
Private dInicio   := If(Inclui, CriaVar("Z3_INICIO"),SZ3->Z3_INICIO)
Private dFim      := If(Inclui, CriaVar("Z3_FIM"),SZ3->Z3_FIM)
Private nPartKm   := If(Inclui, CriaVar("Z3_PARTKB"),SZ3->Z3_PARTKB)
Private nPartDt   := If(Inclui, CriaVar("Z3_PARTDT"),SZ3->Z3_PARTDT)
Private cDescr   := If(Inclui, CriaVar("Z3_DESCR"),SZ3->Z3_DESCR)
Private cValPer   := If(Inclui, CriaVar("Z3_VALPER"),SZ3->Z3_VALPER)
Private dDtCada   := If(Inclui, CriaVar("Z3_DATACAD"),SZ3->Z3_DATACAD)
Private oValPer  := Nil

Private cCampos := "Z3_CODCAD/Z3_INICIO/Z3_FIM/Z3_PARTKB/Z3_PARTDT/Z3_VALPER/Z3_DATACAD/Z3_DESCR"
dbSelectArea( cAlias )
dbSetOrder(1)
Mod3aHeader()
Mod3aCOLS( nOpc )
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],aSize[1] TO aSize[6],aSize[5] OF oMainWnd PIXEL

//EnChoice( cAlias, nReg, nOpc, , , , , aPObj[1])//tenho que definir os campos manualmente.. 
//oGet := MSGetDados():New(aPObj[2,1],aPObj[2,2],aPObj[2,3],aPObj[2,4],nOpc,"U_Mod3LOk()",".T.",/*"+ZA2_ITEM"*/,.T.)
@ aPosObj[1][1],aPosObj[1][2] TO aPosObj[1][3],aPosObj[1][4] LABEL '' OF oDlg PIXEL
@ 020,aPosGet[1,1] SAY "Cod. Cadastro" OF oDlg PIXEL SIZE 050,010  
@ 019,aPosGet[1,2] MSGET cCodCad  PICTURE PesqPict('SZ3','Z3_CODCAD') F3 CpoRetF3('Z3_CODCAD') WHEN Inclui 	OF oDlg PIXEL SIZE 040,006

@ 020,aPosGet[1,3] SAY "Data Inicio" OF oDlg PIXEL SIZE 050,010
@ 019,aPosGet[1,4] MSGET dInicio  PICTURE PesqPict('SZ3','Z3_INICIO') F3 CpoRetF3('Z3_INICIO') WHEN Inclui .or. Altera 	OF oDlg PIXEL SIZE 040,006

@ 020,aPosGet[1,5] SAY "Data Fim" OF oDlg PIXEL SIZE 050,010
@ 019,aPosGet[1,6] MSGET dFim  PICTURE PesqPict('SZ3','Z3_FIM') F3 CpoRetF3('Z3_FIM') WHEN Inclui .or. Altera 	OF oDlg PIXEL SIZE 040,006

@ 020,aPosGet[1,7] SAY "Part Kibom" OF oDlg PIXEL SIZE 050,010
@ 019,aPosGet[1,8] MSGET nPartKm  PICTURE PesqPict('SZ3','Z3_PARTKB') F3 CpoRetF3('Z3_PARTKB') WHEN Inclui .or. Altera 	OF oDlg PIXEL SIZE 040,006

@ 020,aPosGet[1,9] SAY "Part Diwibom" OF oDlg PIXEL SIZE 050,010
@ 019,aPosGet[1,10] MSGET nPartDt  PICTURE PesqPict('SZ3','Z3_PARTDT') F3 CpoRetF3('Z3_PARTDT') WHEN Inclui  .or. Altera	OF oDlg PIXEL SIZE 040,006

@ 040,aPosGet[2,1] SAY "Descricao" OF oDlg PIXEL SIZE 050,010
@ 039,aPosGet[2,2] MSGET cDescr  PICTURE PesqPict('SZ3','Z3_DESCR') F3 CpoRetF3('Z3_DESCR') WHEN Inclui .or. Altera 	OF oDlg PIXEL SIZE 120,006

@ 040,aPosGet[2,3] SAY "Valor / Perc" OF oDlg PIXEL SIZE 050,010
@ 039,aPosGet[2,4] COMBOBOX oValPer Var cValPer Items {"V=Valor","P=Percentual"} WHEN Inclui .or. Altera OF oDlg PIXEL SIZE 060,006

@ 040,aPosGet[2,5] SAY "Dt Cadastro" OF oDlg PIXEL SIZE 050,010
@ 039,aPosGet[2,6] MSGET dInicio  PICTURE PesqPict('SZ3','Z3_DATACAD') F3 CpoRetF3('Z3_DATACAD') WHEN Inclui .or. Altera 	OF oDlg PIXEL SIZE 040,006

oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,,".T.",/*"+ZA2_ITEM"*/,.T.)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||IIF( Mod3TOk().And. Obrigatorio( aGets, aTela ), (nOpcA:=1,oDlg:End()),nOpcA:=0)},{|| oDlg:End() })

If nOpcA == 1 //.And. nOpc == 3
	Mod3Grv( nOpc )
	//ConfirmSXE()
Else 
	// Voltar Sequencial
	RollBackSx8()
	
Endif
Return    



//+--------------------------------------------------------------------+
//| Descr. | Rotina para montar o vetor aHeader. |
//+--------------------------------------------------------------------+
Static Function Mod3aHeader()
Local aArea := GetArea()


dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SZ3")
While !EOF() .And. X3_ARQUIVO == "SZ3"
	If X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL .and. !Alltrim(X3_CAMPO) $  cCampos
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
Local cAlias := "SZ3"
Local nI := 0

If nOpc <> 3
	cChave := SZ3->Z3_CODCAD
	dbSelectArea( cAlias )
	dbSetOrder(4)
	dbSeek( xFilial( cAlias ) + cChave )     
	While !EOF() .And. SZ3->( Z3_FILIAL + Z3_CODCAD ) == xFilial( cAlias ) +	cChave
		AADD( aREG, SZ3->( RecNo() ) )
		AADD( aCOLS, Array( Len( aHeader ) + 1 ) )
		For nI := 1 To Len( aHeader )
			 
			If aHeader[nI,10] == "V"
					aCOLS[Len(aCOLS),nI] := CriaVar(aHeader[nI,2],.T.)
				Else
					aCOLS[Len(aCOLS),nI] :=	FieldGet(FieldPos(aHeader[nI,2]))
				Endif
	
		Next nI
		aCOLS[Len(aCOLS),Len(aHeader)+1] := .F.
		dbSkip()
	End
Else
	AADD( aCOLS, Array( Len( aHeader ) + 1 ) )
	For nI := 1 To Len( aHeader )
		aCOLS[1, nI] := CriaVar( aHeader[nI, 2], .T. )
	Next nI
	//aCOLS[1, GdFieldPos("Z3_CODIGO")] := "01"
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
	dbSelectArea("SZ3")
	dbSetOrder(1)
	For nX := 1 To Len( aCOLS ) 	
		lOk := .F.		
		
			RecLock( "SZ3", .T. )
			For nI := 1 To Len( aHeader )
				FieldPut( FieldPos( Trim( aHeader[nI, 2] ) ),aCOLS[nX,nI] )
			Next nI
		
			SZ3->Z3_FILIAL := xFilial("SZ3")
			SZ3->Z3_CODCAD := cCodCad
			SZ3->Z3_INICIO := dInicio
			SZ3->Z3_FIM    := dFim
			SZ3->Z3_PARTKB := nPartKm
			SZ3->Z3_PARTDT := nPartDt 
			SZ3->Z3_DESCR  := cDescr
			SZ3->Z3_VALPER := cValPer
			SZ3->Z3_DATACAD := dDtCada
						
			MsUnLock()
			ConfirmSX8()
		
	Next nX
	
Endif  

// Se for alteração
If nOpc == 4
	// Grava os itens conforme as alterações
	dbSelectArea("SZ3")
	dbSetOrder(4) //Z3_CODCAD
	For nX := 1 To Len( aCOLS )
		If nX <= Len( aREG )
			dbGoto( aREG[nX] )
			RecLock("SZ3",.F.)
			If aCOLS[ nX, Len( aHeader ) + 1 ]
				dbDelete()
			Endif
		Else
			If !aCOLS[ nX, Len( aHeader ) + 1 ]
				RecLock( "SZ3", .T. )
			Endif
		Endif
		If !aCOLS[ nX, Len(aHeader)+1 ]
			For nI := 1 To Len( aHeader )
				FieldPut( FieldPos( Trim( aHeader[ nI, 2] ) ),;
				aCOLS[ nX, nI ] )
			Next nI
			
			SZ3->Z3_FILIAL := xFilial("SZ3")
			SZ3->Z3_CODCAD := cCodCad
			SZ3->Z3_INICIO := dInicio
			SZ3->Z3_FIM    := dFim
			SZ3->Z3_PARTKB := nPartKm
			SZ3->Z3_PARTDT := nPartDt 
			SZ3->Z3_DESCR  := cDescr
			SZ3->Z3_VALPER := cValPer
			SZ3->Z3_DATACAD := dDtCada
			
			
		Endif
		MsUnLock()
	Next nX
	
	MsUnLock()
Endif              


// Se for exclusão
If nOpc == 5
	// Deleta os Itens
	dbSelectArea("SZ3")
	dbSetOrder(4)
	dbSeek(xFilial("SZ3") + cCodCad)
	While !EOF() .And. SZ3->(Z3_FILIAL + Z3_CODCAD) == xFilial("SZ3") +cCodCad
		RecLock("SZ3")
		dbDelete()
		MsUnLock()
		dbSkip()
	End
Endif


Return



                 
//+--------------------------------------------------------------------+
//| Descr. | Rotina para validar os itens se foram preenchidos. |
//+--------------------------------------------------------------------+
Static Function MOD3TOk()
Local nI := 0
Local lRet := .T.
For nI := 1 To Len(aCOLS)
	If aCOLS[nI, Len(aHeader)+1]
		Loop
	Endif
/*
	// Validacao para nao permitir incluir duas Respostas iguais na pergunta
	_cCodResp := aCOLS[nI,GdFieldPos("ZZI_CDRESP")]
	_nRep := 0
	For _nLin := 1 To Len(aCOLS)       
		If _cCodResp = aCOLS[_nLin,GdFieldPos("ZZI_CDRESP")]  .and. ! aCOLS[_nLin, Len(aHeader)+1]
			_nRep ++ 
		EndIf	
	Next            
	If _nRep > 1
		MsgAlert("Nao é permitirdo cadastrar respostas repetidas ("+_cCodResp+") para a mesma pergunta.",cCadastro)
		lRet := .F.
	EndIf
	      
	// Validação para não permitir gravar em branco
	If Empty(aCOLS[nI,GdFieldPos("ZZI_CDRESP")]) .And. lRet
		MsgAlert("Preencher campos obrigatórios.",cCadastro)
		lRet := .F.
	Endif
	If !lRet
		Exit
	Endif
	*/
Next

Return( lRet )     



static function UltCadCod()

Local _cMaxCod  := ""
Local _cCod     := ""

_cQuery := "select MAX(Z3_CODCAD) as COD  "
_cQuery += "	from " + RetSqlName("SZ3")
_cQuery += "	where   "
_cQuery += "	D_E_L_E_T_ = '' "

TCQuery _cQuery NEW ALIAS "_COD"

DbSelectArea( "_COD" )
If !Eof() .and. !Empty(_COD->COD)
	_cCod := _COD->COD
Else
	_cCod := ""
Endif

If !Empty(_cCod)
	_cMaxCod := Soma1(Alltrim(_cCod))
Endif

_COD->( DbCloseArea() )


Return _cMaxCod
