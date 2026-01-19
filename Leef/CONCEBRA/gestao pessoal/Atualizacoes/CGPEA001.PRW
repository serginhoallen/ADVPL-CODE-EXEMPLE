#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CGPEA001 ³ Autor ³ Diego Bueno           ³ Data ³ 22/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relaciona layout de integracao com os campos e posicoes    ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Atualizacoes / Especificos / Beneficios                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

#DEFINE MAXITENS 500

User Function CGPEA001()
Private cCadastro   := "Cadastro de integracoes Gestao Pessoal"
Private cLayout 	:= Space(50)
Private cTipo	    := Space(1)
Private cFornece	:= Space(06)
Private cLojafor	:= Space(02)
Private cDescfor	:= Space(50)
Private cTpBen		:= Space(02)
Private oTipo	
Private DataInicio  := StoD('')
Private DataFim     := StoD('')
Private aRotina := {	{ "Pesquisar"	,"AxPesqui"  	     ,0	,1	,0	,.F.	}	,;	//"Pesquisar"
{ "Visualizar"	,"U_CGPEAVIS()"	     ,0	,2	,0	,.T.	}	,;	//"Visualizar"
{ "Incluir"		,"U_CGPEAINC()"  	 ,0	,3	,0	,.T.	}	,;	//"Incluir"
{ "Alterar"		,"U_CGPEAALT()"   	 ,0	,4	,0	,.T.	}	,;	//"Alterar"
{ "Excluir"		,"U_CGPEADEL()"	     ,0	,5	,0	,.T.	} 	}	//"Excluir"

dbSelectArea("SZ7")
dbSetOrder(2)

mBrowse( 6, 1,22,75,"SZ7")

Return(Nil)


User Function CGPEAINC(cAlias,nReg,nOpc)
Local oDlg 	    	:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local aNoFields		:= {}			// Campos que nao serao adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA
Local aCols			:= {}
Local aHeader		:= {}

// Montagem do Array do Cabecalho                                          

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z7_FORNECE")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LOJAFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_DESCFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LAYOUT")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TIPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TPBEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

// Montagem aHeader, aCols
aNoFields := {"Z7_FORNECE","Z7_LOJAFOR","Z7_DESCFOR","Z7_LAYOUT","Z7_TIPO", "Z7_TPBEN" }

nOpc   := 3
INCLUI := .T.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	FillGetDados(	nOpc			,"SZ7"			,				,/*cSeek*/		,;
	/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
Endif

//aCols[1][GdFieldPos("Z6_ITEM")] := "01"
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd
	
	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSize 			:= MsAdvSize()
	
	AAdd( aObjects, { 100, 065, .T., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects)	
		
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],305,;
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
	

@ 040,aPosGet[1,1]  SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cFornece  F3 "SA2A"	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_FORNECE") .And. fValFor(oDlg) ;
WHEN .T. ;

@ 040,aPosGet[1,2] + 040 SAY aGet[2][1]  SIZE 020,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 060 MSGET clojafor  SIZE 020,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_LOJAFOR") .And. fValFor(oDlg) ;
WHEN .T.

//@ 040,aPosGet[1,2] + 070 SAY aGet[3][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 090 MSGET cDescfor  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_DESCFOR") ;
WHEN .F.

@ 040,aPosGet[1,2] + 250 SAY aGet[4][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 300 MSGET cLayout   SIZE 050,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
WHEN .T.

@ 040,aPosGet[1,2] + 350 SAY aGet[6][1]  SIZE 030,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 400 MSGET cTpBen F3 "S11BRA" SIZE 005,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_TPBEN") ;
WHEN .T.

@ 040,aPosGet[1,2] + 430 SAY aGet[5][1]  SIZE 40,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 450 MSCOMBOBOX oTipo VAR cTipo ITEMS {"E=ENVIO","R=RETORNO"} SIZE 072, 010 OF oDlg COLORS 0, 16777215 PIXEL

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"LINOK()","TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk().And. U_CGPEAOK(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

If ( nOpcA == 1 )
	
	Begin Transaction
	
	lGravou := FGRAVA(1)
	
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
cFornece	:= Space(06)
cLojafor	:= Space(02)
cDescfor	:= Space(50)

Return(lGravou)





User Function CGPEAALT(cAlias,nReg,nOpc)

Local oDlg   		:= Nil
Local lGravou		:= .F.
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nï¿½o serï¿½o adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .F.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA
Local aCols		:= {}
Local aHeader		:= {}

cFornece		:= SZ7->Z7_FORNECE
cLojafor		:= SZ7->Z7_LOJAFOR    
cLayout 		:= SZ7->Z7_LAYOUT
cTipo	    	:= SZ7->Z7_TIPO
cTpBen			:= SZ7->Z7_TPBEN
cDescfor		:= Posicione("SA2",(1),xFilial("SA2")+cFornece+cLojafor,"A2_NOME")

//Montagem do Array do Cabecalho                                          =
dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z7_FORNECE")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LOJAFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_DESCFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LAYOUT")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TIPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TPBEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

//Montagem aHeader, aCols
cSeek	:= xFilial("SZ7")+M->cFornece+M->cLojafor+M->cLayout+M->cTipo
cWhile	:= "SZ7->Z7_FILIAL+SZ7->Z7_FORNECE+SZ7->Z7_LOJAFOR+SZ7->Z7_LAYOUT+SZ7->Z7_TIPO"
aNoFields := {"Z7_FORNECE","Z7_LOJAFOR","Z7_DESCFOR","Z7_LAYOUT","Z7_TIPO", "Z7_TPBEN" }

nOpc := 4
INCLUI := .F.
ALTERA := .T.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZ7"		   	,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZ7", aTravas) }	)
	
Endif

If ( lTravas )
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSize 			:= MsAdvSize()
	
	AAdd( aObjects, { 100, 065, .T., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects)	
		
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],305,;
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

@ 040,aPosGet[1,1]  SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cFornece  F3 "SA2A"	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_FORNECE") .And. fValFor(oDlg) ;
WHEN .F. ;

@ 040,aPosGet[1,2] + 040 SAY aGet[2][1]  SIZE 020,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 060 MSGET clojafor  SIZE 020,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_LOJAFOR") .And. fValFor(oDlg) ;
WHEN .F.

//@ 040,aPosGet[1,2] + 070 SAY aGet[3][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 090 MSGET cDescfor  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_DESCFOR") ;
WHEN .F.

@ 040,aPosGet[1,2] + 250 SAY aGet[4][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 300 MSGET cLayout   SIZE 050,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
WHEN .F.

@ 040,aPosGet[1,2] + 350 SAY aGet[6][1]  SIZE 030,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 400 MSGET cTpBen F3 "S11BRA" SIZE 005,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_TPBEN") ;
WHEN .F.

@ 040,aPosGet[1,2] + 430 SAY aGet[5][1]  SIZE 40,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 450 MSCOMBOBOX oTipo VAR cTipo ITEMS {"E=ENVIO","R=RETORNO"} WHEN .F. SIZE 072, 010 OF oDlg COLORS 0, 16777215 PIXEL
			
	oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"LINOK()","TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		lGravou := FGRAVA(2)
		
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

//Efetua o destravamento dos registros travados.=

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera
cFornece	:= Space(06)
cLojafor	:= Space(02)
cDescfor	:= Space(50)

Return(lGravou)





User Function CGPEADEL(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que não serao adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .T.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA
Local aCols			:= {}
Local aHeader		:= {}

cFornece		:= SZ7->Z7_FORNECE
cLojafor		:= SZ7->Z7_LOJAFOR    
cLayout 		:= SZ7->Z7_LAYOUT
cTpBen			:= SZ7->Z7_TPBEN
cTipo	    	:= SZ7->Z7_TIPO
cDescfor		:= Posicione("SA2",(1),xFilial("SA2")+cFornece+cLojafor,"A2_NOME")

//Montagem do Array do Cabecalho                                          =

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z7_FORNECE")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LOJAFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_DESCFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LAYOUT")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TIPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TPBEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

//Montagem aHeader, aCols=
cSeek	:= xFilial("SZ7")+M->cFornece+M->cLojafor+M->cLayout+M->cTipo
cWhile	:= "SZ7->Z7_FILIAL+SZ7->Z7_FORNECE+SZ7->Z7_LOJAFOR+SZ7->Z7_LAYOUT+SZ7->Z7_TIPO"
aNoFields := {"Z7_FORNECE","Z7_LOJAFOR","Z7_DESCFOR","Z7_LAYOUT","Z7_TIPO","Z7_TPBEN" }

nOpc := 5
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"SZ7"			,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZ7", aTravas) }	)
	
Endif

If ( lTravas )
	
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSize 			:= MsAdvSize()
	
	AAdd( aObjects, { 100, 065, .T., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects)	
		
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],305,;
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
	
@ 040,aPosGet[1,1]  SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cFornece  F3 "SA2A"	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_FORNECE") .And. fValFor(oDlg) ;
WHEN .F. ;

@ 040,aPosGet[1,2] + 040 SAY aGet[2][1]  SIZE 020,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 060 MSGET clojafor  SIZE 020,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_LOJAFOR") .And. fValFor(oDlg) ;
WHEN .F.

//@ 040,aPosGet[1,2] + 070 SAY aGet[3][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 090 MSGET cDescfor  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_DESCFOR") ;
WHEN .F.

@ 040,aPosGet[1,2] + 250 SAY aGet[4][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 300 MSGET cLayout   SIZE 050,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
WHEN .F.

@ 040,aPosGet[1,2] + 350 SAY aGet[6][1]  SIZE 030,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 400 MSGET cTpBen F3 "S11BRA" SIZE 005,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_TPBEN") ;
WHEN .F.

@ 040,aPosGet[1,2] + 430 SAY aGet[5][1]  SIZE 40,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 450 MSCOMBOBOX oTipo VAR cTipo ITEMS {"E=ENVIO","R=RETORNO"} WHEN .F. SIZE 072, 010 OF oDlg COLORS 0, 16777215 PIXEL

	
	oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"LINOK()","TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		FGRAVA(3)
		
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

//Efetua o destravamento dos registros travados.=

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

cFornece	:= Space(06)
cLojafor	:= Space(02)
cDescfor	:= Space(50)

Return(.T.)






User Function CGPEAVIS(cAlias,nReg,nOpc)
Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nï¿½o serï¿½o adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA
Private cFornece	:= SZ7->Z7_FORNECE
Private cLojafor	:= SZ7->Z7_LOJAFOR    
Private cLayout 	:= SZ7->Z7_LAYOUT
Private cTpBen		:= SZ7->Z7_TPBEN
Private oTipo	
Private cTipo	   	:= SZ7->Z7_TIPO
Private cDescfor		:= Posicione("SA2",(1),xFilial("SA2")+cFornece+cLojafor,"A2_NOME")

Private aCols		:= {}
Private aHeader		:= {}

//Montagem do Array do Cabecalho                                          =

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z7_FORNECE")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LOJAFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_DESCFOR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_LAYOUT")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TIPO")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z7_TPBEN")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

//Montagem aHeader, aCols
cSeek	:= xFilial("SZ7")+M->cFornece+M->cLojafor+M->cLayout+M->cTipo
cWhile	:= "SZ7->Z7_FILIAL+SZ7->Z7_FORNECE+SZ7->Z7_LOJAFOR+SZ7->Z7_LAYOUT+SZ7->Z7_TIPO"
aNoFields := {"Z7_FORNECE","Z7_LOJAFOR","Z7_DESCFOR","Z7_LAYOUT","Z7_TIPO","Z7_TPBEN" }

nOpc := 2
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	FillGetDados(	nOpc			,"SZ7"			,1				,cSeek			,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/		,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
	
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	aSize 			:= MsAdvSize()
	
	AAdd( aObjects, { 100, 065, .T., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects)	
		
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],305,;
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
	
	@ 040,aPosGet[1,1]  SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cFornece  F3 "SA2A"	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_FORNECE") .And. fValFor(oDlg) ;
WHEN .F. ;

@ 040,aPosGet[1,2] + 040 SAY aGet[2][1]  SIZE 020,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 060 MSGET clojafor  SIZE 020,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_LOJAFOR") .And. fValFor(oDlg) ;
WHEN .F.

//@ 040,aPosGet[1,2] + 070 SAY aGet[3][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 090 MSGET cDescfor  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_DESCFOR") ;
WHEN .F.

@ 040,aPosGet[1,2] + 250 SAY aGet[4][1]  SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 300 MSGET cLayout   SIZE 050,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
WHEN .F.

@ 040,aPosGet[1,2] + 350 SAY aGet[6][1]  SIZE 030,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 400 MSGET cTpBen F3 "S11BRA" SIZE 005,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z7_TPBEN") ;
WHEN .F.

@ 040,aPosGet[1,2] + 430 SAY aGet[5][1]  SIZE 40,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] + 450 MSCOMBOBOX oTipo VAR cTipo ITEMS {"E=ENVIO","R=RETORNO"}   WHEN .F. SIZE 072, 010 OF oDlg COLORS 0, 16777215 PIXEL
	
	
oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","",.F.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()})

INCLUI := bkpinclui
ALTERA := bkpaltera
cFornece	:= Space(06)
cLojafor	:= Space(02)
cDescfor	:= Space(50)
Return(.T.)






Static Function FGrava(nOpcao)

local nCntFor := 1
local nCntFor2 := 1

private mv_par01 := ""
private mv_par02 := ""
private mv_par03 := ""
private mv_par04 := ""
private mv_par05 := ""
private mv_par06 := ""


nUsado  := Len(aHeader)
lGravou := .F.

nPosItem:= aScan(aHeader,{|x| AllTrim(x[2])=="Z7_FORNECE" })

Do Case
	Case ( nOpcao <> 3 )  // Se nao for exclusao
	
		dbSelectArea("SZ7")
		SZ7->(dbSetOrder(1)) //Z7_FILIAL+Z7_FORNECE+Z7_LOJAFOR+Z7_LAYOUT+Z7_TIPO+Str(Z7_POSCOLU)                                                                                               	
		For nCntFor := 1 To Len(aCols) 
			If SZ7->(dbSeek(xFilial("SZ7")+cFornece+cLojaFor+cLayout+cTipo))
				SZ7->(dbDelete())
			Endif
		Next
		
		For nCntFor := 1 To Len(aCols)
			
			If !aCols[nCntFor][nUsado+1]
				
				RecLock("SZ7",.T.)       // Grava tudo que esta na tela 
				
				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] <> "V" )
						SZ7->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2
				
				SZ7->Z7_FILIAL 	:= xFilial("SZ7")
				SZ7->Z7_FORNECE	:= cFornece
				SZ7->Z7_LOJAFOR	:= cLojafor
				SZ7->Z7_DESCFOR	:= cDescfor
				SZ7->Z7_LAYOUT  := cLayout
				SZ7->Z7_TPBEN	:= cTpBen
				SZ7->Z7_TIPO	:= cTipo
				
				lGravou := .T.
				MsUnLock()

			EndIf
			
		Next nCntFor
		
	OtherWise
		
		For nCntFor := 1 To Len(aCols)			
			dbSelectArea("SZ7")			
			dbSetOrder(1)			
			If SZ7->(dbSeek(xFilial("SZ7")+cFornece+cLojaFor+cLayout+cTipo))
				RecLock("SZ7")				
				SZ7->(dbDelete())
				SZ7->(MsUnLock())								
			EndIf			
		Next
		
EndCase

Return(lGravou)




STATIC Function LINOK()

/*
for nCntFor := 1 to len(acols)
	if empty(aCols[nCntFor][1])
		msginfo("Campo vazio!")
		return(.f.)
	elseif empty(aCols[nCntFor][2])
		msginfo("Campo vazio!")
		return(.f.)
	elseif empty(aCols[nCntFor][3])
		msginfo("Campo vazio!")
		return(.f.)
	elseif empty(aCols[nCntFor][8])
		msginfo("Campo vazio!")
		return(.f.)
	endif
next

for nCntFor := 1 to len(acols)
	nAuxPos := aCols[nCntFor][4]
	for nCntFor2 := 1 to len(acols)
		if nAuxPos == aCols[nCntFor2][4] .and. nCntFor <> nCntFor2
			msinfo("Posicao da coluna: "+cvaltochar(nCntFor)+"ja existe na posicao: "+cvaltochar(nCntFor2))
			return(.f.)
		endif
	next
next
*/

lRetorno := .T.


Return(lRetorno)




Static Function TUDOK()

nUsado  := Len(aHeader)
/*
for nCntFor := 1 to len(acols)
	nAuxPos := aCols[nCntFor][4]
	if !aCols[nCntFor][nUsado+1]
		for nCntFor2 := 1 to len(acols)
			if !aCols[nCntFor2][nUsado+1]
				if nAuxPos == aCols[nCntFor2][4] .and. nCntFor <> nCntFor2
					msginfo("A Informação do campo Posição da coluna: "+cvaltochar(nCntFor)+" Já existe na posição: "+cvaltochar(nCntFor2),"POSIÇÃO COLUNA!")
					return(.f.)
				endif
			endif
		next
	endif
next
*/
Return( .T. )





User Function CGPEAOK()

Local lRet := .T.
Local nCntFor := 1

nUsado  := Len(aHeader)

/*
for nCntFor := 1 to len(acols)
	if !aCols[nCntFor][nUsado+1]
		if empty(aCols[nCntFor][1])
			msginfo("Campo vazio!")
			return(.f.)
		elseif empty(aCols[nCntFor][2])
			msginfo("Campo vazio!")
			return(.f.)
		elseif empty(aCols[nCntFor][3])
			msginfo("Campo vazio!")
			return(.f.)
		elseif empty(aCols[nCntFor][8])
			msginfo("Campo vazio!")
			return(.f.)
		endif
	endif
next
*/

SZ7->( dbSetOrder(2) )
if ! ExistCpo("SA2", cFornece+cLojafor)
	msginfo("Fornecedor não existe, favor conferir o codigo","NÃO EXISTE")
	return(.f.)
endif

For nCntFor := 1 To Len(aCols)
	dbSelectArea("SZ7")
	dbSetOrder(2) // Z7_FILIAL+Z7_FORNECE+Z7_LOJAFOR+Z7_LAYOUT+Z7_TIPO+Str(Z7_POSCOLU)
	if !aCols[nCntFor][nUsado+1]
		If SZ7->(dbSeek(xFilial("SZ7")+cFornece+cLojafor+cLayout+cTipo))
			lRet := .F.
			MsgInfo("Já existe layout "+AllTrim(cLayout)+" do tipo "+iif(cTipo == 'E',"ENVIO","REMESSA")+" para o fornecedor "+AllTrim(cDescfor)+"!","JÁ CADASTRADO")
		EndIf
	Endif
Next

Return( lRet )

Static function fValFor(oDlg)
Local 	lRet 	 := .T.
DbSelectArea("SA2")
SA2->(DbSetOrder(1))
if SA2->(DbSeek(xFilial("SA2")+cFornece+cLojafor))
	cDescfor := SA2->A2_NOME
else
	MsgInfo("Fornecedor inválido!","FORNECEDOR")
	lRet 	 := .F.
endif
oDlg:Refresh()
return lRet