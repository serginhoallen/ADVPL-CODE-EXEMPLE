#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥CBRA014  ∫ Autor ≥Diego Bueno         ∫ Data ≥  09/07/15    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Relaciona Clas.Contabil Produto x Clas. Contabil CC x Conta∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Concebra                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
#DEFINE MAXITENS 500

User Function CBRA014()
Private cCadastro := "Clas.Ctb.Produto x Clas.Ctb.CC x Conta Contabil"

Private aRotina := {	{ "Pesquisar"	,"AxPesqui"  	    	,0	,1	,0	,.F.	}	,;	//"Pesquisar"
{ "Visualizar"	,"U_cbra14Visua()"		,0	,2	,0	,.T.	}	,;	//"Visualizar"
{ "Incluir"		,"U_cbra14Inclu()"	    ,0	,3	,0	,.T.	}	,;	//"Incluir"
{ "Alterar"		,"U_cbra14Alter()"   	,0	,4	,0	,.T.	}	,;	//"Alterar"
{ "Excluir"		,"U_cbra14Delet()"	    ,0	,5	,0	,.T.	} 	}	//"Excluir"

///……………………………………………………………………………………………………………………………………………………………………Ø
//= Endereca a funcao de BROWSE                                  =
//¯……………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SZ5")
dbSetOrder(1)

mBrowse( 6, 1,22,75,"SZ5")

Return(Nil)


User Function cbra14Inclu(cAlias,nReg,nOpc)
Local oDlg 		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local aNoFields		:= {}			// Campos que n—o ser—o adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private nPosLotCtl  := 0
Private nPosDValid  := 0
Private cCodprod	:= CriaVar("Z5_CLAPROD")
Private cNomeProduto:= CriaVar("Z5_DESCPRO")

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//=Montagem do Array do Cabecalho                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z5_CLAPROD")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z5_DESCPRO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

aNoFields := {	"Z5_CLAPROD"	,"Z5_DESCPRO"	}

nOpc := 3
INCLUI := .T.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	FillGetDados(	nOpc			,"SZ5"			,				,/*cSeek*/		,;
	/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
Endif

//aCols[1][GdFieldPos("Z6_ITEM")] := "01"

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

aSize           := {}
aObjects        := {}
aInfo           := {}
aSizeAut 	    := MsAdvSize()

AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela	

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cCodprod	SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_CLAPROD") .and. fnGatilho(oDlg) ;
WHEN VisualSX3("Z5_CLAPROD") ;
F3 "SZ1"

@ 039,aPosGet[1,3] MSGET cNomeProduto  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_DESCPRO") ;
WHEN VisualSX3("Z5_DESCPRO")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra14LINOK()","U_cbra14TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk().And. U_cbra14Ok(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

If ( nOpcA == 1 )
	
	Begin Transaction
	
	lGravou := u_cbra14Grava(1)
	
	If ( lGravou )
		
		EvalTrigger()
		
		While ( GetSX8Len() > nSaveSx8 )
			
			ConfirmSx8()
			
		EndDo
		
	EndIf
	
	End Transaction
	
EndIf



While ( GetSX8Len() > nSaveSx8 )
	
	RollBackSx8()
	
EndDo

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(lGravou)




/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„

±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra14Alter= Autor = Eduardo Riera         = Data =21.12.98  =±±
±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±
±±=Descri∑˜o = Alteracao do Kit de Atendimento                            =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Retorno   =                                                            =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Parametros= ExpC1 : Alias                                              =±±
±±=          = ExpN1 : Registro                                           =±±
±±=          = ExpN2 : Opcao                                              =±±
±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±
±±=   DATA   = Programador   =Manutencao Efetuada                         =±±
±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±
±±=19/12/2006= Conrado Q.    =Bops 115732: Montagem do aCols e aHeader    =±±
±±=          =               =atravªs da rotina FillGetDados.             =±±
±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????

/*/

user Function cbra14Alter(cAlias,nReg,nOpc)

Local oDlg   		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que n—o ser—o adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .F.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cCodprod	:= SZ5->Z5_CLAPROD
Private cNomeProduto:= Posicione("SZ1",(1),xFilial("SZ1")+cCodprod,"Z1_DESC")

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//=Montagem do Array do Cabecalho                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z5_CLAPROD")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z5_DESCPRO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})


///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

cSeek	:= xFilial("SZ5")+M->cCodprod //+M->cNomeProduto
cWhile	:= "SZ5->Z5_FILIAL+SZ5->Z5_CLAPROD"
aNoFields := {	"Z5_CLAPROD"	,"Z5_DESCPRO"	}

nOpc := 4
INCLUI := .F.
ALTERA := .T.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZ5"		   	,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZ5", aTravas) }	)
	
Endif



If ( lTravas )
	
	
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd


aSize           := {}
aObjects        := {}
aInfo           := {}
aSizeAut 	    := MsAdvSize()

AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela	

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cCodprod	SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_CLAPROD") .and. fnGatilho(oDlg) ;
WHEN .f. ;//VisualSX3("Z5_CLAPROD") ;
F3 "SZ1"


@ 039,aPosGet[1,3] MSGET cNomeProduto  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_DESCPRO") ;
WHEN VisualSX3("Z5_DESCPRO")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra14LINOK()","U_cbra14TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		lGravou := u_cbra14Grava(2)
		
		If ( lGravou )
			EvalTrigger()
			While ( GetSX8Len() > nSaveSx8 )
				ConfirmSx8()
			EndDo
		EndIf
		End Transaction
		
	EndIf
	
	
	
EndIf



While ( GetSX8Len() > nSaveSx8 )
	
	RollBackSx8()
	
EndDo



///…………………………………………………………………………………………………………………………Ø

//=Efetua o destravamento dos registros travados.=

//¯…………………………………………………………………………………………………………………………¸

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(lGravou)

/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„

±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±

±±=Funcao    =cbra14Delet= Autor = Eduardo Riera         = Data =21.12.98  =±±

±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±

±±=Descri∑˜o = Exclusao do Kit de Atendimento                             =±±

±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±

±±=Retorno   =                                                            =±±

±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±

±±=Parametros= ExpC1 : Alias                                              =±±

±±=          = ExpN1 : Registro                                           =±±

±±=          = ExpN2 : Opcao                                              =±±

±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±

±±=   DATA   = Programador   =Manutencao Efetuada                         =±±

±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±

±±=19/12/2006= Conrado Q.    =Bops 115732: Montagem do aCols e aHeader    =±±

±±=          =               =atravªs da rotina FillGetDados.             =±±

±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±

±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

?????????????????????????????????????????????????????????????????????????????

/*/



user Function cbra14Delet(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que n—o ser—o adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .T.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cCodprod	:= SZ5->Z5_CLAPROD
Private cNomeProduto:= Posicione("SZ1",(1),xFilial("SZ1")+cCodprod,"Z1_DESC")

///………………………………………………………………………………………………………………………………………………………………………………………………Ø

//=Montagem do Array do Cabecalho                                          =

//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")

dbSetOrder(2)

dbSeek("Z5_CLAPROD")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z5_DESCPRO")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

cSeek	:= xFilial("SZ5")+M->cCodprod
cWhile	:= "SZ5->Z5_FILIAL+SZ5->Z5_CLAPROD"
aNoFields := {	"Z5_CLAPROD"	,"Z5_DESCPRO" }

nOpc := 5
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZ5"			,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZ5", aTravas) }	)
	
Endif

If ( lTravas )
	
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd


aSize           := {}
aObjects        := {}
aInfo           := {}
aSizeAut 	    := MsAdvSize()

AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela	

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cCodprod	SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_CLAPROD") .and. fnGatilho(oDlg) ;
WHEN .f. ;//VisualSX3("Z5_CLAPROD") ;
F3 "SZ1"


@ 039,aPosGet[1,3] MSGET cNomeProduto  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_DESCPRO") ;
WHEN VisualSX3("Z5_DESCPRO")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra14LINOK()","U_cbra14TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		u_cbra14Grava(3)
		
		EvalTrigger()
		
		While ( GetSX8Len() > nSaveSx8 )
			
			ConfirmSx8()
			
		EndDo
		
		End Transaction
		
	EndIf
	
EndIf

While ( GetSX8Len() > nSaveSx8 )
	
	RollBackSx8()
	
EndDo

///…………………………………………………………………………………………………………………………Ø

//=Efetua o destravamento dos registros travados.=

//¯…………………………………………………………………………………………………………………………¸

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)

/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„

±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±

±±=Funcao    =At080Visua= Autor = Eduardo Riera         = Data =21.12.98  =±±

±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±

±±=Descri∑˜o = Visualizacao do Kit de Atendimento                         =±±

±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±

±±=Retorno   =                                                            =±±

±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±

±±=Parametros= ExpC1 : Alias                                              =±±

±±=          = ExpN1 : Registro                                           =±±

±±=          = ExpN2 : Opcao                                              =±±

±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±

±±=   DATA   = Programador   =Manutencao Efetuada                         =±±

±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±

±±=12/02/2007= Cleber M.     =Bops 115732: Retirado o & do cSeek, pois o  =±±

±±=          =               =tratamento ja e feito na FillGetDados.      =±±

±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±

±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

?????????????????????????????????????????????????????????????????????????????

/*/


user Function cbra14Visua(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que n—o ser—o adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Private aCols		:= {}
Private aHeader		:= {}
Private cCodprod	:= SZ5->Z5_CLAPROD
Private cNomeProduto	:= Posicione("SZ1",(1),xFilial("SZ1")+cCodprod,"Z1_DESC")

///………………………………………………………………………………………………………………………………………………………………………………………………Ø

//=Montagem do Array do Cabecalho                                          =

//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")

dbSetOrder(2)

dbSeek("Z5_CLAPROD")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z5_DESCPRO")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})



///……………………………………………………………Ø

//=Montagem aHeader, aCols=

//¯……………………………………………………………¸

cSeek	:= xFilial("SZ5")+M->cCodprod
cWhile	:= "SZ5->Z5_FILIAL+SZ5->Z5_CLAPROD"
aNoFields := {	"Z5_CLAPROD"	,"Z5_DESCPRO"	}

nOpc := 2
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	FillGetDados(	nOpc			,"SZ5"			,1				,cSeek			,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/		,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
	
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd


aSize           := {}
aObjects        := {}
aInfo           := {}
aSizeAut 	    := MsAdvSize()

AAdd( aObjects, { 0,    65, .T., .F. } )				
	AAdd( aObjects, { 100, 100, .T., .T. } )

	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],305,;
	{{10,40,105,140,200,234,275,200,225,260,285,265},;
	If(cPaisLoc<>"PTG",{10,40,105,140,200,234,63},{10,40,101,120,175,205,63,250,270}),;
	Iif(cPaisLoc<>"PTG",{5,70,160,205,295},{5,50,120,145,205,245,293}),;
	{6,34,200,215},;
	{6,34,80,113,160,185},;
	{6,34,245,268,260},;
	{10,50,150,190},;
	{273,130,190},;
	{8,45,80,103,139,173,200,235,270},;
	{133,190,144,190,289,293},;
	{142,293,140},;
	{9,47,188,148,9,146} } )

	oDlg:lMaximized := .T. //Maximiza a janela	

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cCodprod	SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_CLAPROD") .and. fnGatilho(oDlg) ;
WHEN .F. ;//VisualSX3("Z5_CLAPROD") ;
F3 "SZ1"


@ 039,aPosGet[1,3] MSGET cNomeProduto  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z5_DESCPRO") ;
WHEN VisualSX3("Z5_DESCPRO")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","",.F.,NIL,NIL,NIL,MAXITENS)


ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()})

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)


/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra14Grava= Autor = Eduardo Riera         = Data = 21.12.98 =±±
±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±
±±=Descri∑˜o = Gravacao do Kit de Atendimento                             =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Retorno   = Indica se a gravacao foi efetuada ou nao                   =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Parametros= Nenhum                                                     =±±
±±=          =                                                            =±±
±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±
±±=   DATA   = Programador   =Manutencao Efetuada                         =±±
±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±
±±=          =               =                                            =±±
±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????
/*/



User Function cbra14Grava(nOpcao) // nOpcao >> 1 - Inclusao;  2 - Alteracao;  3 - Exclusao
private mv_par01 := ""
private mv_par02 := ""
private mv_par03 := ""
private mv_par04 := ""
private mv_par05 := ""
private mv_par06 := ""

nCntFor := 0
nUsado  := Len(aHeader)
lGravou := .F.
nCntFor2:= 0

nPosItem:= aScan(aHeader,{|x| AllTrim(x[2])=="Z5_CLACCUS" })

Do Case

	Case ( nOpcao <> 3 ) // Diferente de inclusao
	
		// Diego Bueno - 13/06/2016 - Deleta todos os itens para gravar os itens que estao no aCols
		dbSelectArea("SZ5")
		SZ5->(dbSetOrder(1))	
		For nCntFor := 1 To Len(aCols) 
			If dbSeek(xFilial("SZ5")+M->cCodprod)  // PRODUTO + CENTRO DE CUSTO
				dbDelete()
			Endif
		Next
	
		For nCntFor := 1 To Len(aCols) 
					
			If !aCols[nCntFor][nUsado+1]  // Regsitro n„o deletado
			
//				dbSelectArea("SZ5")
//				SZ5->(dbSetOrder(2)) // Wesley Lomazzi - 07/05/2016 - Alterado o indice de busca, estava gerando erro ao alterar a linha
//				SZ5->(dbSetOrder(1))
//				If dbSeek(xFilial("SZ5")+M->cCodprod+aCols[nCntFor][nPosItem])  // PRODUTO + CENTRO DE CUSTO
//					RecLock("SZ5",.F.)
//					dbDelete() - Wesley Lomazzi - 07/05/2016 - Retirado este delete, pois n„o faz sentido buscar um registro, delet·-lo e depois alter·-lo.
//				else
					RecLock("SZ5",.T.)
//				EndIf

				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] <> "V" )
						SZ5->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2

				SZ5->Z5_FILIAL 	:= xFilial("SZ5")
				SZ5->Z5_CLAPROD	:= M->cCodprod			
		   		SZ5->Z5_DESCPRO:= SUBSTR(Posicione("SZ1",(1),xFilial("SZ1")+cCodprod,"Z1_DESC"),1,50)
//				SZ5->Z5_DESCCC := POSICIONE("CTT",1,xFilial("CTT")+SZ5->Z5_CLACCUS,"CTT_DESC01") 
//				SZ5->Z5_DESCTAD:= POSICIONE("CT1",1,xFilial("CT1")+SZ5->Z5_CONTAD,"CT1_DESC01")
//				SZ5->Z5_GRPPROD:= POSICIONE("SB1",1,xFilial("SB1")+M->CCODPROD,"B1_GRUPO")
//				SZ5->Z5_DESGRP := POSICIONE("SBM",1,xFilial("SBM")+SB1->B1_GRUPO,"BM_DESC")
					
				lGravou := .T.
				SZ5->(MsUnLock())

			Else // Registro deletado

				dbSelectArea("SZ5")
				dbSetOrder(1)

				If ( dbSeek(xFilial("SZ5")+M->cCodprod+aCols[nCntFor][nPosItem]) )
					RecLock("SZ5")
					dbDelete()
				EndIf
				
			EndIf
			
		Next nCntFor
		
	OtherWise
		
		For nCntFor := 1 To Len(aCols)
			
			dbSelectArea("SZ5")
			dbSetOrder(1)
			If ( dbSeek(xFilial("SZ5")+M->cCodprod) )
				RecLock("SZ5")
				dbDelete()
			EndIf

		Next
		
EndCase



Return(lGravou)



/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra14LINOK= Autor = Eduardo Riera         = Data = 21.12.98 =±±
±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±
±±=Descri∑˜o = Validacao da LinhaOk                                       =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Retorno   = Logico                                                     =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Parametros= Nenhum                                                     =±±
±±=          =                                                            =±±
±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±
±±=   DATA   = Programador   =Manutencao Efetuada                         =±±
±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±
±±=          =               =                                            =±±
±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????
/*/



user Function cbra14LINOK()
Local lRet   := .t.
Local cClaCC := ""

nUsado 	 := Len(aHeader)

npClasCus:= aScan(aHeader,{|x| AllTrim(x[2])=="Z5_CLACCUS" })
npContCtb:= aScan(aHeader,{|x| AllTrim(x[2])=="Z5_CONTA"   })
npClasVl := aScan(aHeader,{|x| AllTrim(x[2])=="Z5_ITEMCTB" })
npItemCtb:= aScan(aHeader,{|x| AllTrim(x[2])=="Z5_CLVLCTB" })

For nx := 1 to len(aCols)
	If npItemCtb > 0 .And. npClasVl > 0 .And. npContCtb > 0 .And. npClasCus > 0 .And. ! aCols[n][nUsado+1]  // Valida somente os registros que nao estao deletados
		If aCols[n][npClasCus] == aCols[nx][npClasCus] .AND. nx <> n .AND. ! aCols[nx][nUsado+1] ;
			.And. aCols[n][npClasVl] == aCols[nx][npClasVl] .And. aCols[n][npItemCtb] == aCols[nx][npItemCtb]
			MsgStop("O item ["+aCols[n][npClasCus]+"] j· est· cadastrado na linha "+alltrim(str(nx))+".")
			lRet := .f.
		Endif 
	Endif
Next
																			 
dbSelectArea("CT1")
dbSetOrder(1)               
If ( dbSeek(xFilial("CT1")+ aCols[n][npContCtb]) )
	cClaCC := CT1->CT1_XCLACC
Endif
	
dbSelectArea("SZ2")
SZ2->(dbSetOrder(1)) 
If ! Empty(cClaCC) .And. SZ2->( dbSeek(xFilial("SZ2") + cClaCC ) ) .And. SZ2->Z2_COD <> "000005" //	.And. SZ2->Z2_VLDCGRP <> 'S'  			
			
	If ! aCols[n][nUsado+1] .and. cClaCC <> aCols[n][npClasCus]  
		MsgStop("Conta "+AllTrim(CT1->CT1_CONTA)+" - "+AllTrim(CT1->CT1_DESC01)+" n„o permitida para classificaÁ„o cont·bil "+;
		AllTrim(aCols[n][npClasCus])+" ["+AllTrim(Posicione("SZ2",1,xFilial("SZ2")+aCols[n][npClasCus],"Z2_DESC"))+"] ","Conta x C.C.")		
		lRet := .f.
	Endif
	
Endif
                               
Return(lRet)



/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra14TUDOK= Autor = Eduardo Riera         = Data = 21.12.98 =±±
±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±
±±=Descri∑˜o = Validacao da TudoOk                                        =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Retorno   = Logico                                                     =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Parametros= Nenhum                                                     =±±
±±=          =                                                            =±±
±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±
±±=   DATA   = Programador   =Manutencao Efetuada                         =±±
±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±
±±=          =               =                                            =±±
±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????
/*/

User Function cbra14TUDOK()
Local lRet := .t.

Return( lRet )

/*
„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra14Ok= Autor = Sergio Silveira       = Data =17/09/2002=±±
±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±
±±=Descri∑˜o = Validacao da inclusao                                      =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Sintaxe   = ExpL1 := cbra14IncOk()                                      =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Retorno   = ExpL1 -> Validacao                                         =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Parametros= Nenhum                                                     =±±
±±=          =                                                            =±±
±±v…………………………Ú………………………………………®……………………………………………………………………………………………………………………?±±
±±=   DATA   = Programador   =Manutencao Efetuada                         =±±
±±v…………………………Ú………………………………………Ú……………………………………………………………………………………………………………………?±±
±±=          =               =                                            =±±
±±¯…………………………∞………………………………………∞……………………………………………………………………………………………………………………¸±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????
*/



User Function cbra14Ok()


Local lRet := .T.

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//= Verifica se ambos estao em branco                                      =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
If Empty( M->cCodprod ) .And. Empty( M->cNomeProduto )
	lRet := .F.
	Help( " ", 1, "AT080BRAN" )
EndIf



///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//= Verifica se ja existe na base                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
SZ5->( dbSetOrder( 1 ) )
If SZ5->( dbSeek( xFilial( "SZ5" ) + M->cCodprod ) )
	lRet := .F.
	Help( " ", 1, "JAGRAVADO" )
EndIf



Return( lRet )





static function fnGatilho(oDlg)
Local lRet := .t.

cNomeProduto := Posicione("SZ1",(1),xFilial("SZ1")+M->cCodprod,"Z1_DESC")
oDlg:Refresh()
                

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//= Verifica se ja existe na base                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
SZ5->( dbSetOrder( 1 ) )
If SZ5->( dbSeek( xFilial( "SZ5" ) + M->cCodprod ) )
	lRet := .F.
	Help( " ", 1, "JAGRAVADO" )                          
EndIf

return lRet
