#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBASM4
Cadastro de Formulas - Ambipar
@author Fabio S. Assarice	
@since 15/05/2017
@version P11.8
@return N/A
@description - Rotina para Cadastrar Formulas, preservando a segurança do ERP, permitindo somente textos com aspas.
/*/


user function AMBASM4()
	Local 	aCores 		:= 	{}
	Local	cAlias		:=	"SM4"
	Local	nI			:=	0
	Local 	cbInclui	:=	"eval(bInclui)"
	Local 	cbAltera	:=	"eval(bAltera)"
	  	
    Private bInclui		:= 	{ || fAMBASM4(3) }
    Private bAltera		:= 	{ || fAMBASM4(4) }   
	Private aRotina 	:= 	{}
	Private aLegenda	:=	{}
	Private cCadastro	:=	"Cadastro de Formulas Ambipar"
	
	aRotina := 	{		{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
						{	"Incluir"          , cbInclui			, 0 , 3 }     ,;
						{	"Alterar"          , cbAltera			, 0 , 4 }	  ,;
						{	"Exclui"       	   , "AxDeleta"			, 0 , 5 }	  }
	
	dbSelectArea(cAlias)
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,cAlias /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)
return

static function fAMBASM4(nOpc)
	Local	oSize			:=	NIL
	Local	oDlgAMBASM4		:=	NIL
	Local	oGetDad			:=	NIL
	Local	nOpcA			:=	0
	Local	cTitulo			:=	"Cadastro de Formulas - "
	Local	cOperacao		:=	""
	Local	aButtons		:=	{}
		
	Private cCodigo			:=	""
	Private cDescri			:=	""
	Private cFormula		:=	""
	
	VISUAL := nOpc == 2
	INLCUI := nOpc == 3
	ALTERA := nOpc == 4
	EXCLUI := nOpc == 5

	If VISUAL 
		cOperacao := "VISUALIZAR"
	ElseIf INLCUI
	 	cOperacao := "INCLUIR"
	ElseIf ALTERA
	 	cOperacao := "ALTERAR"
	ElseIf EXCLUI
		cOperacao := "EXCLUIR"
	EndIf
	
	If INCLUI
		cCodigo	:=	GETSX8NUM("SM4","M4_CODIGO")  
		cDescri	:=	CriaVar("M4_DESCR", .T.)
		cFormula :=	CriaVar("M4_FORMULA", .T.)	
	Else
		cCodigo	:=	SM4->M4_CODIGO
		cDescri	:=	SM4->M4_DESCR
		cFormula :=	SM4->M4_FORMULA	
	EndIf
	
	cTitulo := cTitulo + cOperacao

	oSize := FwDefSize():New( .T. /*lEnchoicebar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )             
	oSize:aWorkArea := {000,000, 500, 150 }
	oSize:AddObject( "CABECALHO",  100, 90, .T., .T. ) // Totalmente dimensionavel
	
	oSize:lProp 	:= .T. // Proporcional             
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 

	DEFINE MSDIALOG oDlgAMBASM4 FROM 000,000 TO 150,500 TITLE cTitulo Of oMainWnd PIXEL 
 
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")     SAY RetTitle("M4_CODIGO") Of oDlgAMBASM4 PIXEL SIZE 56 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+40 	MsGet oGet1 VAR cCodigo SIZE 040, 010 OF oDlgAMBASM4 WHEN {|| INCLUI } VALID {||ExistChav("SM4",cCodigo)} COLORS 0, 16777215 PIXEL
	
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")+90  SAY RetTitle("M4_DESCR") 	Of oDlgAMBASM4 PIXEL SIZE 29 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+130 MsGet oGet2 VAR cDescri SIZE 100, 010 OF oDlgAMBASM4 COLORS 0, 16777215 PIXEL 
	
	@ oSize:GetDimension("CABECALHO","LININI")+20 ,oSize:GetDimension("CABECALHO","COLINI")  	SAY RetTitle("M4_FORMULA") 	Of oDlgAMBASM4 PIXEL SIZE 60 ,9
	@ oSize:GetDimension("CABECALHO","LININI")+17 ,oSize:GetDimension("CABECALHO","COLINI")+40 	MsGet oGet4 VAR cFormula SIZE 190, 010 OF oDlgAMBASM4 COLORS 0, 16777215 PIXEL

	ACTIVATE MSDIALOG oDlgAMBASM4 CENTERED ON INIT EnchoiceBar(oDlgAMBASM4,{||IIF(fTudoOk(),(nOpcA:=1,oDlgAMBASM4:End()),(nOpcA:=0))},{||oDlgAMBASM4:End()},,aButtons)
	
	If nOpcA == 1
		RecLock("SM4", INCLUI)
			M4_FILIAL := xFilial("SM4")
			M4_CODIGO := cCodigo
			M4_DESCR := cDescri
			M4_FORMULA := cFormula			
		MsUnLock()
	EndIf	
return

static function fTudoOk()
	Local	lRet		:=	.T.

	If left(AllTrim(cFormula),1) != "'" .and. left(AllTrim(cFormula),1) != '"'
		lRet := .F.
	EndIf

	If right(AllTrim(cFormula),1) != "'" .and. right(AllTrim(cFormula),1) != '"'
		lRet := .F.
	EndIf
	
	If ! lRet
		Alert("Nesta rotina só é permitido incluir texto entre aspas!")
	EndIf

return(lRet)