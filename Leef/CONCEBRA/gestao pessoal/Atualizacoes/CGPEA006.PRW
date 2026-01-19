#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CGPEA006 ³ Autor ³ Diego Bueno           ³ Data ³ 20/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro e controle dos cartoes de boas vindas sodexo.     ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Atualizacoes / Especificos / Rastreabilidade Beneficios.   ³±±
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

User Function CGPEA006()
	Private cCadastro := "Cadastro de cartoes boas vindas"

	Private aRotina := {	{ "Pesquisar"	,"AxPesqui"  	     ,0	,1	,0	,.F.	}	,;	//"Pesquisar"
	{ "Visualizar"	,"U_CGPE6VIS()"	     ,0	,2	,0	,.T.	}	,;	//"Visualizar"
	{ "Incluir"		,"U_CGPE6INC()"  	 ,0	,3	,0	,.T.	}	,;	//"Incluir"
	{ "Alterar"		,"U_CGPE6ALT()"   	 ,0	,4	,0	,.T.	}	,;	//"Alterar"
	{ "Excluir"		,"U_CGPE6DEL()"	     ,0	,5	,0	,.T.	} }//	,;	//"Excluir"
	//{ "Baixar"		,"U_CGPE6BAI()"	     ,0	,5	,0	,.T.	} 	}	//"Baixar"

	dbSelectArea("SZC")
	dbSetOrder(2)

	mBrowse( 6, 1,22,75,"SZC")

Return(Nil)


User Function CGPE6INC(cAlias,nReg,nOpc)
	Local oDlg 	    	:= Nil
	Local lGravou		:= .F.
	Local nOpcA			:= 0
	Local oGetD			:= Nil
	Local aGet			:= {}
	Local nSaveSX8		:= GetSX8Len()
	Local aNoFields		:= {}			// Campos que nï¿½o serï¿½o adicionados ao aHeader
	Local bkpinclui		:= INCLUI
	Local bkpaltera		:= ALTERA
	Local aSize         := {}
	Local aObjects      := {}
	Local aInfo         := {}
	Local aSizeAut		:= MsAdvSize(,.F.,400)

	Private aCols		:= {}
	Private aHeader		:= {}
	Private nPosLotCtl  := 0
	Private nPosDValid  := 0
	Private cPedido		:= GETSXENUM("SZC","ZC_NUMPED")//CriaVar("ZC_NUMPED")
	Private dDataPed    := CriaVar("ZC_DTPED")

	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("ZC_NUMPED")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
	dbSeek("ZC_DTPED")
	Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

	aNoFields := {"ZC_NUMPED"	,"ZC_DTPED" 	}

	nOpc := 3
	INCLUI := .T.
	ALTERA := .F.

	If Len(aHeader) == 0 .AND. Len(aCols) == 0
		FillGetDados(	nOpc			,"SZC"			, 2				,/*cSeek*/		,;
		/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
		/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
		/*aHeaderAux*/	,/*aColsAux*/	, /* bAfterCols {||U_GPE06INI() } */	,/*bBeforeCols*/)
	Endif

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

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd  

	oDlg:lMaximized := .T. //Maximiza a janela

	@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 039,aPosGet[1,2] MSGET cPedido	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_NUMPED") ;//.and. fnGatilho(oDlg);
WHEN .f. ;//VisualSX3("ZC_NUMPED") ;

@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,4] MSGET dDataPed  SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_DTPED") ;
WHEN VisualSX3("ZC_DTPED")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_GPE06LIN()","TUDOOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TUDOOK().And. U_CGPE6OK(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})


If ( nOpcA == 1 )

Begin Transaction

lGravou := FGRAVA(3)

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



User Function CGPE6ALT(cAlias,nReg,nOpc)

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
Local aSize         := {}
Local aObjects      := {}
Local aInfo         := {}
Local aSizeAut		:= MsAdvSize(,.F.,400)

Private aCols		:= {}
Private aHeader		:= {}
Private cPedido		:= SZC->ZC_NUMPED
Private dDataPed	:= SZC->ZC_DTPED

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZC_NUMPED")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("ZC_DTPED")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

SZC->(DbSetOrder(2))
cSeek	:= xFilial("SZC")+M->cPedido+dtos(M->dDataPed)
cWhile	:= "SZC->ZC_FILIAL+SZC->ZC_NUMPED+DTOS(SZC->ZC_DTPED)"
aNoFields := {"ZC_NUMPED"	,"ZC_DTPED" 	}

nOpc := 4
INCLUI := .F.
ALTERA := .T.



If Len(aHeader) == 0 .AND. Len(aCols) == 0

lTravas := FillGetDados(	nOpc			,"SZC"		   	,2				,cSeek				   				,;
{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.F.			   				,;
/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZC", aTravas) }	)

Endif

If ( lTravas )


AAdd( aObjects, { 0,    65, .T., .F. } )				
AAdd( aObjects, { 100, 100, .T., .T. } )
//AAdd( aObjects, { 0,    75, .T., .F. } )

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

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd  

oDlg:lMaximized := .T. //Maximiza a janela

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cPedido	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_NUMPED") ;//.and. fnGatilho(oDlg);
WHEN .f. ;//VisualSX3("ZC_NUMPED") ;

@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,4] MSGET dDataPed  SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_DTPED") ;
WHEN .F. //VisualSX3("ZC_DTPED")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_GPE06LIN()","TUDOOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TUDOOK(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

If ( nOpcA == 1 )

Begin Transaction

lGravou := FGRAVA(4)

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

AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(lGravou)



User Function CGPE6DEL(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local nSaveSX8		:= GetSX8Len()
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nï¿½o serï¿½o adicionados ao aHeader
Local aTravas		:= {}			// Campos que foram travados
Local lTravas		:= .T.			// Se todos os campos foram travados com sucesso
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA

Local aSize         := {}
Local aObjects      := {}
Local aInfo         := {}
Local aSizeAut		:= MsAdvSize(,.F.,400)

Private aCols		:= {}
Private aHeader		:= {}
Private cPedido		:= SZC->ZC_NUMPED
Private dDataPed	:= SZC->ZC_DTPED

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZC_NUMPED")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("ZC_DTPED")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

SZC->(dbSetOrder(2))
cSeek	:= xFilial("SZC")+M->cPedido+dtos(M->dDataPed)
cWhile	:= "SZC->ZC_FILIAL+SZC->ZC_NUMPED+DTOS(SZC->ZC_DTPED)"
aNoFields := {"ZC_NUMPED"	,"ZC_DTPED" 	}

nOpc := 5
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0

lTravas := FillGetDados(	nOpc			,"SZC"			,2				,cSeek				   				,;
{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("SZC", aTravas) }	)

Endif

If ( lTravas )


AAdd( aObjects, { 0,    65, .T., .F. } )				
AAdd( aObjects, { 100, 100, .T., .T. } )
//AAdd( aObjects, { 0,    75, .T., .F. } )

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

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd  

oDlg:lMaximized := .T. //Maximiza a janela

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cPedido	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_NUMPED") ;//.and. fnGatilho(oDlg);
WHEN .F. ;//VisualSX3("ZC_NUMPED") ;

@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,4] MSGET dDataPed  SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_DTPED") ;
WHEN .F. //VisualSX3("ZC_DTPED")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_GPE06LIN()","TUDOOK()","",.T.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})

If ( nOpcA == 1 )

Begin Transaction

FGRAVA(5)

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


AtDestravaReg( aTravas )

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)


User Function CGPE6VIS(cAlias,nReg,nOpc)

Local oDlg 			:= Nil
Local nOpcA			:= 0
Local oGetD			:= Nil
Local aGet			:= {}
Local cSeek			:= ""			// Seek para montagem da aCols
Local cWhile		:= ""			// While para montagem da aHeader
Local aNoFields		:= ""			// Campos que nï¿½o serï¿½o adicionados ao aHeader
Local bkpinclui		:= INCLUI
Local bkpaltera		:= ALTERA
Local aSize         := {}
Local aObjects      := {}
Local aInfo         := {}
Local aSizeAut		:= MsAdvSize(,.F.,400)

Private aCols		:= {}
Private aHeader		:= {}
Private cPedido		:= SZC->ZC_NUMPED
Private dDataPed	:= SZC->ZC_DTPED

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("ZC_NUMPED")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("ZC_DTPED")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

SZC->(dbSetOrder(2))
cSeek	:= xFilial("SZC")+M->cPedido+dtos(M->dDataPed)
cWhile	:= "SZC->ZC_FILIAL+SZC->ZC_NUMPED+DTOS(SZC->ZC_DTPED)"
aNoFields := {"ZC_NUMPED"	,"ZC_DTPED" 	}

nOpc := 2
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0

FillGetDados(	nOpc			,"SZC"			,2				,cSeek			,;
{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/		,;
/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)

Endif


AAdd( aObjects, { 0,    65, .T., .F. } )				
AAdd( aObjects, { 100, 100, .T., .T. } )
//AAdd( aObjects, { 0,    75, .T., .F. } )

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

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd  

oDlg:lMaximized := .T. //Maximiza a janela

@ 040,aPosGet[1,1] SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,2] MSGET cPedido	SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_NUMPED") ;//.and. fnGatilho(oDlg);
WHEN .f. ;//VisualSX3("ZC_NUMPED") ;

@ 040,aPosGet[1,3] SAY aGet[2][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 039,aPosGet[1,4] MSGET dDataPed  SIZE 040,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("ZC_DTPED") ;
WHEN .F. //VisualSX3("ZC_DTPED")

oGetd := MsGetDados():New(aPosObj[2,1]-20,aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","",.F.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()})

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)




Static Function FGrava(nOpcao)

local nDel := 1
Local nCntFor := 1
Local nCntFor2 := 1

private mv_par01 := ""
private mv_par02 := ""
private mv_par03 := ""
private mv_par04 := ""
private mv_par05 := ""
private mv_par06 := ""

nUsado  := Len(aHeader)
lGravou := .F.
nPosItem:= aScan(aHeader,{|x| AllTrim(x[2])=="ZC_SEQNUMC" })
_lRetLot := .f.
_lDelPed := .f.

IF ( nOpcao <> 5 ) // Se nao for exclusao

dbSelectArea("SZC")
SZC->(dbSetOrder(3))

if nOpcao == 4  // Se altera, deleta tudo e inclui novamente

For nDel := 1 To Len(aCols)
If SZC->(dbSeek(xFilial("SZC")+M->cPedido+aCols[nDel][nPosItem]))
RecLock("SZC",.F.)
dbDelete()
MsUnLock()
EndIf
Next

endif

For nCntFor := 1 To Len(aCols)

If ! aCols[nCntFor][nUsado+1] // Se não está deletado na linha

RecLock("SZC",.T.)

For nCntFor2 := 1 To nUsado
If ( aHeader[nCntFor2][10] <> "V" )
SZC->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
EndIf
Next nCntFor2

SZC->ZC_FILIAL 	:= xFilial("SZC")
SZC->ZC_NUMPED	:= cPedido
SZC->ZC_DTPED	:= dDataPed

lGravou := .T.
MsUnLock()

EndIf

Next nCntFor

else // Exclusao

For nCntFor := 1 To Len(aCols)

dbSelectArea("SZC")
dbSetOrder(3)

If  SZC->(dbSeek(xFilial("SZC")+M->cPedido+aCols[nCntFor][nPosItem]))
RecLock("SZC",.F.)
dbDelete()
MsUnLock()
EndIf

Next

Endif

Return(lGravou)


User Function GPE06LIN()

/*
nPosped:= aScan(aHeader,{|x| AllTrim(x[2])=="ZC_SEQNUMC" }) // Inicializador padrï¿½o
nPosNom:= aScan(aHeader,{|x| AllTrim(x[2])=="ZC_NOMECAR" }) // Inicializador padrï¿½o

for nCntFor := 1 to len(acols)

dbSelectArea("SZC")
SZC->(dbSetOrder(3))

if nCntFor > 1
if  SZC->(dbSeek(xFilial("SZC")+M->cPedido+aCols[nCntFor][nPosped]))  //Nro pedido + Nro cartao
while SZC->ZC_NUMPED == M->cPedido .and. SZC->ZC_SEQNUMC == aCols[nCntFor][nPosped]
aCols[nCntFor][nPosped] := soma1(aCols[nCntFor-1][nPosped])
SZC->(dbskip())
enddo
else
aCols[nCntFor][nPosped] := soma1(aCols[nCntFor-1][nPosped])
endif
aCols[nCntFor][nPosNom] := "BOAS VINDAS "+aCols[nCntFor][nPosped]
endif

next

*/
lRetorno := .T.


Return(lRetorno)


User Function GPE06INI()

/*
nPosped:= aScan(aHeader,{|x| AllTrim(x[2])=="ZC_SEQNUMC" }) // Inicializador padrï¿½o
nPosNom:= aScan(aHeader,{|x| AllTrim(x[2])=="ZC_NOMECAR" }) // Inicializador padrï¿½o

if empty(alltrim(aCols[1][nPosped]))
aCols[1][nPosped] := IIF(INCLUI,GETSXENUM("SZC","ZC_SEQNUMC"),SZC->ZC_SEQNUMC)
aCols[1][nPosNom] := IIF(INCLUI,"BOAS VINDAS "+aCols[1][nPosped],"BOAS VINDAS "+SZC->ZC_SEQNUMC)
endif

for nCntFor := 1 to len(acols)
if nCntFor > 1
aCols[nCntFor][nPosped] := IIF(empty(aCols[nCntFor][nPosped]),soma1(aCols[nCntFor-1][nPosped]),SZC->ZC_SEQNUMC)
aCols[nCntFor][nPosNom] := IIF(empty(aCols[nCntFor][nPosped]),"BOAS VINDAS "+aCols[nCntFor][nPosped],"BOAS VINDAS "+SZC->ZC_SEQNUMC)
endif
next
*/
return .t.




Static Function TUDOOK()

if Empty(dDataPed)
MsgInfo("Informe a data do pedido","DATA PEDIDO")
Return( .F. )
endif

if Empty(cPedido)
MsgInfo("Informe o numero do pedido","NUMERO PEDIDO")
Return( .F. )
endif

Return( .T. )





User Function CGPE6OK()

Local lRet := .T.
nUsado  := Len(aHeader)

Return( lRet )



static function fnGatilho(oDlg)

cPEdido  := GETMV("MV_XNSODEX")
dDataPed := date()

oDlg:Refresh()

return