#include 'protheus.ch'
#include 'parmtype.ch'

#define _Visual		"V"
#define _Requis		"R"
#define _Altera		"A"
#define _Exclui		"E"
#define _Imprim		"I"
#define _Devolu		"D"
#define _Baixa		"B"
#define _IniMnt		"M"
#define _FimMnt		"N"
#define _Transf		"T"

#DEFINE _DT_COD		2 
#DEFINE _DT_DESC   	3
#DEFINE _DT_PRODFOR	4 
#DEFINE _DT_DESCFOR	5
#DEFINE _DT_NCM   	27

user function AMBTLSA5(cOpcao,cForn,cLojaForn,cNomeForn,cCNPJForn,aProds,aEmpresa)
	Local	oSize			:=	NIL
	Local	oDlgAmbimxml	:=	NIL
	Local	aAltera			:=	{"A5_PRODUTO"}                
	Local	aButtons		:=	{}
	Local	nFreeze 		:= 	000
	Local	nMax 			:= 	999
	Local	cFieldOk 		:= 	NIL
	Local 	cSuperDel 		:= 	""            
	Local	cIniCpos 		:= 	""  //"+zf3_item" 
	Local 	cDelOk 			:= 	"AllwaysTrue"
	Local	cTudoOk			:=	"fAmSA5Tok()"
	Local	cLinOk			:=	"AllwaysTrue"
	Local	nOpcA			:=	0
	Local	nI				:=	0
	Local	lDel 			:=	.F.
	Local	cTitulo			:=	"Amarração Produto X Fornecedor"
	Local	cOperacao		:=	""
	Local	cDTipMov		:=	""
	Local	AreaSA5			:=	SA5->(getarea())
	
	Private	ltOK			:=	.T.
	Private cOpc			:=	cOpcao
	Private cNumMov			:=	""
	Private cConta			:=	""
	Private	oGetDad			:=	NIL
	Private aHeader			:=	{}
	
	VISUAL := cOpc == _Visual
	INCLUI := cOpc == _Requis .OR. cOpc == _Baixa .OR. cOpc == _Devolu .OR. cOpc == _IniMnt  .OR. cOpc == _FimMnt .OR. cOpc == _Transf  
	ALTERA := .t.
	EXCLUI := cOpc == _Exclui

	If VISUAL 
		cOperacao := "VISUALIZAR"
	ElseIf INCLUI
	 	cOperacao := "INCLUIR"
	ElseIf ALTERA
	 	cOperacao := "ALTERAR"
	ElseIf EXCLUI
		cOperacao := "EXCLUIR"
	EndIf

	aAdd(aHeader,{'Cod. do Forn.'	,'A5_CODPRF'	,'',TamSx3("A5_CODPRF")[1]	,0,'AllwaysTrue()','','C','','R'})   //01  
	aAdd(aHeader,{'Descr. Forne. '		,''	,'', 40 /*TamSx3("A5_NOMPROD")[1]*/	,0,'AllwaysTrue()','','C','','R'})   //02
	aAdd(aHeader,{'NCM '		,''	,'', 10 /*TamSx3("A5_NOMPROD")[1]*/	,0,'AllwaysTrue()','','C','','R'})   //02
	aAdd(aHeader,{'Produto'	,'A5_PRODUTO'		,'',TamSx3("A5_PRODUTO")[1]	,0,'AllwaysTrue()','','C','','R'})  //03
	aAdd(aHeader,{'Descrição '		,'A5_NOMPROD'	,'',TamSx3("A5_NOMPROD")[1]	,0,'AllwaysTrue()','','C','','R'})   //02
	aAdd(aHeader,{'Alias'		,'ALIAS'		,'',3						,0,'AllwaysTrue()','','C','','R'})  //04 		

	 	cNumMov		:=	cForn         
	 	cConta		:=	cNomeForn 
	 	cDTipMov	:=	cLojaForn  
	 	
	 	aCols := {}
	 	
	 	for nI := 1 to len(aProds)
	 	    if AllTrim(aProds[nI][_DT_COD]) == ''
				aAdd(aCols,{ aProds[nI][_DT_PRODFOR],;   	// 01
							 aProds[nI][_DT_DESCFOR],;	    // 02
							 aProds[nI][_DT_NCM],;			// 03
							 CriaVar("A5_PRODUTO",	.f.),; 	// 04
							 "",;							// 05
							 "SA5",;						// 06
							 .f. })     					// 07
			endif
		next nI
	
	oSize := FwDefSize():New( .T. /*lEnchoicebar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )             

	oSize:AddObject( "CABECALHO",  100, 6, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "GETDADOS" ,  400, 70, .T., .T. ) // Totalmente dimensionavel 
	
	oSize:lProp 	:= .T. // Proporcional             
	
	oSize:Process() 	   // Dispara os calculos 

	DEFINE MSDIALOG oDlgAmbimxml FROM 000,000 TO 400,970 TITLE cTitulo Of oMainWnd PIXEL 
 
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")     SAY RetTitle("A5_FORNECE") Of oDlgAmbimxml PIXEL SIZE 56 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+40 	MsGet oGet1 VAR cNumMov SIZE 040, 010 OF oDlgAmbimxml WHEN {|| .F. } VALID {||} COLORS 0, 16777215 PIXEL READONLY
	
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")+90  SAY RetTitle("A5_LOJA") 	Of oDlgAmbimxml PIXEL SIZE 29 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+110 MsGet oGet2 VAR cDTipMov SIZE 040, 010 OF oDlgAmbimxml WHEN {|| .F. } VALID {||} COLORS 0, 16777215 PIXEL READONLY
	
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")+180 SAY RetTitle("A2_CGC") Of oDlgAmbimxml PIXEL SIZE 29 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+220 MsGet oGet3 VAR cCNPJForn SIZE 050, 010 OF oDlgAmbimxml WHEN {|| .F. } VALID {||} COLORS 0, 16777215 PIXEL READONLY
	
	@ oSize:GetDimension("CABECALHO","LININI")+15 ,oSize:GetDimension("CABECALHO","COLINI")  	SAY RetTitle("A5_NOMEFOR") 	Of oDlgAmbimxml PIXEL SIZE 60 ,9
	@ oSize:GetDimension("CABECALHO","LININI")+13 ,oSize:GetDimension("CABECALHO","COLINI")+40 	MsGet oGet4 VAR cConta SIZE 150, 010 OF oDlgAmbimxml WHEN {|| .F. }  VALID {||} COLORS 0, 16777215 PIXEL READONLY


	oGetDad := MsNewGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
     							   oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
     							   IIf(VISUAL .OR. EXCLUI, 0, GD_INSERT+GD_DELETE+GD_UPDATE),;
     							   cLinOk, cTudoOk, cIniCpos, aAltera,nFreeze, nMax, cFieldOk, cSuperDel, cDelOk, oDlgAmbimxml, @aHeader, @aCols)


    
	ACTIVATE MSDIALOG oDlgAmbimxml CENTERED ON INIT EnchoiceBar(oDlgAmbimxml,{||IIF(oGetDad:TudoOk(),(nOpcA:=1,oDlgAmbimxml:End()),(nOpcA:=0))},{||oDlgAmbimxml:End()},,aButtons)
	

	
	If nOpcA == 1
		aCols := oGetDad:aCols
		For nI := 1 to len(aCols)
			lDel := aCols[nI][Len(aCols[nI])]
			if (!lDel) .and. (AllTrim(aCols[nI][3]) != '') 
				SA5->(dbSetOrder(14))   // FILIAL + FORNECEDOR + LOJA + CODIGO PRODUTO NO FORNECEDOR
				If !SA5->(dbSeek(xFilial("SA5")+cForn+cLojaForn+aCols[nI][1]))
					RecLock("SA5", .T.)
						SA5->A5_FILIAL 		:=  xFilial("SA5")//aEmpresa
						SA5->A5_FORNECE 	:= 	cForn
						SA5->A5_LOJA	 	:= 	cLojaForn
						SA5->A5_NOMEFOR 	:= 	cNomeForn
						SA5->A5_PRODUTO 	:=  aCols[nI][4]
						SA5->A5_NOMPROD 	:=  Posicione("SB1",1,xFilial("SB1")+aCols[nI][3],"B1_DESC")   // LANÇAR A DESCRIÇÃO DO SB1
						SA5->A5_CODPRF	 	:=	aCols[nI][1]
					MsUnLock()
				endif
			endif		
		Next nI
		RestArea(AreaSA5)
	else
		ltOK := .F.
		alert("O(s) Produto(s) não foram cadastrados. O XML não será importado.")
	EndIf

return (ltOK)


static function fAmSA5Tok()
	Local	lRet		:=	.T.
	Local	nJ			:= 0
	
	ltOK := .T.
	
	for nJ := 1 to len(acols)
		if AllTrim(acols[nJ][3]) = ''
			ltOK := .F.
		endif
	next nJ

	if !ltOK
		lRet:= MsgNoYes("Há Produtos não alimentados. Dessa forma o XML não será importado. Deseja continuar?")
	endif
return(lRet)

