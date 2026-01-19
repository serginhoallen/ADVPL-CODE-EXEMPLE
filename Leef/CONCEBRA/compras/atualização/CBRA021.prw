#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "tbicode.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥CBRA021  ∫ Autor ≥Diego Bueno         ∫ Data ≥  17/02/17    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Relaciona Usuarios x Grupo de Produtos.                    ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Concebra                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
#DEFINE MAXITENS 500

User Function CBRA021()
Private cCadastro := "Usuarios x Grupo de Produtos para Compra"

Private aRotina := {	{ "Pesquisar"	,"AxPesqui"  	    	,0	,1	,0	,.F.	}	,;	//"Pesquisar"
{ "Visualizar"	,"U_cbra21Visua()"		,0	,2	,0	,.T.	}	,;	//"Visualizar"
{ "Incluir"		,"U_cbra21Inclu()"	    ,0	,3	,0	,.T.	}	,;	//"Incluir"
{ "Alterar"		,"U_cbra21Alter()"   	,0	,4	,0	,.T.	}	,;	//"Alterar"
{ "Excluir"		,"U_cbra21Delet()"	    ,0	,5	,0	,.T.	} 	}	//"Excluir"



///……………………………………………………………………………………………………………………………………………………………………Ø
//= Endereca a funcao de BROWSE                                  =
//¯……………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("Z11")
dbSetOrder(1)

mBrowse( 6, 1,22,75,"Z11")

Return(Nil)


User Function cbra21Inclu(cAlias,nReg,nOpc)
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
Private cCodUsr	:= CriaVar("Z11_CODUSR")
Private cNomeUsr:= CriaVar("Z11_NMUSER")

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//=Montagem do Array do Cabecalho                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z11_CODUSR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z11_NMUSER")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

aNoFields := {	"Z11_CODUSR"	,"Z11_NMUSER"	}

nOpc := 3
INCLUI := .T.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	FillGetDados(	nOpc			,"Z11"			,				,/*cSeek*/		,;
	/*{||cWhile}*/	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,.T.			,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
Endif

//aCols[1][GdFieldPos("Z6_ITEM")] := "01"

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,150 OF oMainWnd

@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 013,050 MSGET cCodUsr	SIZE 060,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z11_CODUSR") .and. fnGatilho(oDlg) ;
WHEN VisualSX3("Z11_CODUSR") ;
F3 "USR"


@ 013,120 MSGET cNomeUsr  SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z11_NMUSER") ;
WHEN VisualSX3("Z11_NMUSER")

aSize           := {}
aObjects        := {}
aInfo           := {}
aSize 			  := MsAdvSize()

AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 200, 200, .T., .T. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)
oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra21LINOK()","U_cbra21TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)


ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk().And. U_cbra21Ok(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})



If ( nOpcA == 1 )
	
	Begin Transaction
	
	lGravou := u_cbra21Grava(1)
	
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
±±=Funcao    =cbra21Alter= Autor = Eduardo Riera         = Data =21.12.98  =±±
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

user Function cbra21Alter(cAlias,nReg,nOpc)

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
Private cCodUsr	:= Z11->Z11_CODUSR
Private cNomeUsr:= UsrFullName (cCodUsr )

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//=Montagem do Array do Cabecalho                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z11_CODUSR")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z11_NMUSER")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})


///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

cSeek	:= xFilial("Z11")+M->cCodUsr //+M->cNomeUsr
cWhile	:= "Z11->Z11_FILIAL+Z11->Z11_CODUSR"
aNoFields := {	"Z11_CODUSR"	,"Z11_NMUSER"	}

nOpc := 4
INCLUI := .F.
ALTERA := .T.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"Z11"		   	,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("Z11", aTravas) }	)
	
Endif



If ( lTravas )
	
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	
	@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 013,050 MSGET cCodUsr 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z11_CODUSR") ;
	WHEN .F. ;
	F3 aGet[2][3]
	
	
	
	//@ 015,200 SAY aGet[2][1] 	SIZE 150,011 	OF oDlg PIXEL
	@ 013,120 MSGET cNomeUsr SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z11_NMUSER") ;
	WHEN .F.
	
	
	
	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	
	
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	
	oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra21LINOK()","U_cbra21TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetd:TudoOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		lGravou := u_cbra21Grava(2)
		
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
±±=Funcao    =cbra21Delet= Autor = Eduardo Riera         = Data =21.12.98  =±±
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

User Function cbra21Delet(cAlias,nReg,nOpc)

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
Private cCodUsr	:= Z11->Z11_CODUSR
Private cNomeUsr:= UsrFullName (cCodUsr )

///………………………………………………………………………………………………………………………………………………………………………………………………Ø

//=Montagem do Array do Cabecalho                                          =

//¯………………………………………………………………………………………………………………………………………………………………………………………………¸

dbSelectArea("SX3")

dbSetOrder(2)

dbSeek("Z11_CODUSR")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSeek("Z11_NMUSER")

Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

cSeek	:= xFilial("Z11")+M->cCodUsr
cWhile	:= "Z11->Z11_FILIAL+Z11->Z11_CODUSR"
aNoFields := {	"Z11_CODUSR"	,"Z11_NMUSER" }

nOpc := 5
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	lTravas := FillGetDados(	nOpc			,"Z11"			,1				,cSeek				   				,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/		   				,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/			   				,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,{|| AtTravaReg("Z11", aTravas) }	)
	
Endif

If ( lTravas )
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	
	@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
	@ 013,050 MSGET cCodUsr 	SIZE 060,011  	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z11_CODUSR") ;
	WHEN .F.
	
	//@ 015,200 SAY aGet[2][1] 	SIZE 150,011 	OF oDlg PIXEL
	@ 013,120 MSGET cNomeUsr  SIZE 150,011 	OF oDlg PIXEL ;
	PICTURE "@!" ;
	VALID CheckSX3("Z11_NMUSER") ;
	WHEN .F.
	
	aSize           := {}
	aObjects        := {}
	aInfo           := {}
	
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"U_cbra21LINOK()","U_cbra21TUDOK()","",.T.,NIL,NIL,NIL,MAXITENS)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()})
	
	If ( nOpcA == 1 )
		
		Begin Transaction
		
		u_cbra21Grava(3)
		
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

user Function cbra21Visua(cAlias,nReg,nOpc)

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
Private cCodUsr	:= Z11->Z11_CODUSR
Private cNomeUsr	:= UsrFullName (cCodUsr )

///………………………………………………………………………………………………………………………………………………………………………………………………Ø

//=Montagem do Array do Cabecalho                                          =

//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("Z11_CODUSR")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})
dbSeek("Z11_NMUSER")
Aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})


///……………………………………………………………Ø
//=Montagem aHeader, aCols=
//¯……………………………………………………………¸

cSeek	:= xFilial("Z11")+M->cCodUsr
cWhile	:= "Z11->Z11_FILIAL+Z11->Z11_CODUSR"
aNoFields := {	"Z11_CODUSR"	,"Z11_NMUSER"	}

nOpc := 2
INCLUI := .F.
ALTERA := .F.

If Len(aHeader) == 0 .AND. Len(aCols) == 0
	
	FillGetDados(	nOpc			,"Z11"			,1				,cSeek			,;
	{|| &cWhile }	,{|| .T. }		,aNoFields		,/*aYesFields*/	,;
	/*lOnlyYes*/	,/*cQuery*/		,/*bMontCols*/	,/*lEmpty*/		,;
	/*aHeaderAux*/	,/*aColsAux*/	,/*bAfterCols*/	,/*bBeforeCols*/)
	
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd

@ 015,010 SAY aGet[1][1] 	SIZE 040,011 	OF oDlg PIXEL
@ 013,050 MSGET cCodUsr 	SIZE 060,011  	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z11_CODUSR") ;
WHEN .F.

//@ 015,200 SAY aGet[2][1] 	SIZE 150,011 	OF oDlg PIXEL

@ 013,120 MSGET cNomeUsr SIZE 150,011 	OF oDlg PIXEL ;
PICTURE "@!" ;
VALID CheckSX3("Z11_NMUSER") ;
WHEN .F. //F3 aGet[2][3]


aSize           := {}
aObjects        := {}
aInfo           := {}

aSize := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 200, 200, .T., .T. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)
oGetd := MsGetDados():New(034,005,aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue","",.F.,NIL,NIL,NIL,MAXITENS)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()})

INCLUI := bkpinclui
ALTERA := bkpaltera

Return(.T.)


/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra21Grava= Autor = Eduardo Riera         = Data = 21.12.98 =±±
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

User Function cbra21Grava(nOpcao) // nOpcao >> 1 - Inclusao;  2 - Alteracao;  3 - Exclusao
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

nPosItem:= aScan(aHeader,{|x| AllTrim(x[2])=="Z11_CLACCUS" })

Do Case

	Case ( nOpcao <> 3 ) // Diferente de inclusao
	
		// Diego Bueno - 13/06/2016 - Deleta todos os itens para gravar os itens que estao no aCols
		dbSelectArea("Z11")
		Z11->(dbSetOrder(1))	
		For nCntFor := 1 To Len(aCols) 
			If dbSeek(xFilial("Z11")+M->cCodUsr)  // PRODUTO + CENTRO DE CUSTO
				dbDelete()
			Endif
		Next
	
		For nCntFor := 1 To Len(aCols) 
					
			If !aCols[nCntFor][nUsado+1]  // Regsitro n„o deletado
			
					RecLock("Z11",.T.)
					
				For nCntFor2 := 1 To nUsado
					If ( aHeader[nCntFor2][10] <> "V" )
						Z11->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
					EndIf
				Next nCntFor2

				Z11->Z11_FILIAL 	:= xFilial("Z11")
				Z11->Z11_CODUSR	:= M->cCodUsr			
		   		Z11->Z11_NMUSER:= SUBSTR(UsrFullName (cCodUsr ),1,50)
				
				lGravou := .T.
				Z11->(MsUnLock())
				
			EndIf
			
		Next nCntFor
		
	OtherWise
		
		For nCntFor := 1 To Len(aCols)
			
			dbSelectArea("Z11")
			dbSetOrder(1)
			If ( dbSeek(xFilial("Z11")+M->cCodUsr) )
				RecLock("Z11")
				dbDelete()
			EndIf

		Next
		
EndCase



Return(lGravou)



/*/

„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra21LINOK= Autor = Eduardo Riera         = Data = 21.12.98 =±±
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

user Function cbra21LINOK()
Local lRet   := .t.
Local cGrupo := ""

nUsado 	 := Len(aHeader)

nPosGrupo:= aScan(aHeader,{|x| AllTrim(x[2])=="Z11_GRUPO" })

For nx := 1 to len(aCols)
	If !aCols[n][nUsado+1]  // Valida somente os registros que nao estao deletados
		If aCols[n][nPosGrupo] == aCols[nx][nPosGrupo] .AND. nx <> n .AND. !aCols[nx][nUsado+1]
			MsgStop("O grupo "+aCols[n][nPosGrupo]+" j· est· cadastrado na linha "+alltrim(str(nx))+".")
			lRet := .f.
		Endif 
	Endif
Next
                               
Return(lRet)

/*/
„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra21TUDOK= Autor = Eduardo Riera         = Data = 21.12.98 =±±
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

User Function cbra21TUDOK()
Local lRet := .t.

Return( lRet )

/*
„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„„
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/…………………………®…………………………®…………………®……………………………………………………………®………………®…………………………Ø±±
±±=Funcao    =cbra21Ok= Autor = Sergio Silveira       = Data =17/09/2002=±±
±±v…………………………Ú…………………………∞…………………∞……………………………………………………………∞………………∞…………………………?±±
±±=Descri∑˜o = Validacao da inclusao                                      =±±
±±v…………………………Ú………………………………………………………………………………………………………………………………………………………………?±±
±±=Sintaxe   = ExpL1 := cbra21IncOk()                                      =±±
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

User Function cbra21Ok()
Local lRet := .T.

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//= Verifica se ambos estao em branco                                      =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
If Empty( M->cCodUsr ) .And. Empty( M->cNomeUsr )
	lRet := .F.
	Help( " ", 1, "AT080BRAN" )
EndIf



///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//= Verifica se ja existe na base                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
Z11->( dbSetOrder( 1 ) )
If Z11->( dbSeek( xFilial( "Z11" ) + M->cCodUsr ) )
	lRet := .F.
	Help( " ", 1, "JAGRAVADO" )
EndIf

Return( lRet )

static function fnGatilho(oDlg)
Local lRetorno := Vazio() .Or. UsrExist(M->cCodUsr)                                                                                             

if lRetorno
	M->cNomeUsr := UsrFullName ( M->cCodUsr )
endif
oDlg:Refresh()
                

///………………………………………………………………………………………………………………………………………………………………………………………………Ø
//= Verifica se ja existe na base                                          =
//¯………………………………………………………………………………………………………………………………………………………………………………………………¸
Z11->( dbSetOrder( 1 ) )
If Z11->( dbSeek( xFilial( "Z11" ) + M->cCodUsr ) )
	lRetorno := .F.
	Help( " ", 1, "JAGRAVADO" )                          
EndIf

return lRetorno



/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ CBRA21A  ≥ Autor ≥ Diego Bueno           ≥ Data ≥17/07/17  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Valida grupo informado. 								  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Concebra.                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

User Function CBRA21A()
Local nPosNome  := aScan(aHeader,{|x| AllTrim(x[2])=="Z11_DESGRP" })
Local lRetorno := Vazio() .Or. ExistCpo("SBM",M->Z11_GRUPO,1)                                                                                                                                                                                           

if lRetorno .And. nPosNome > 0
	aCols[n,nPosNome] :=  AllTrim( Posicione("SBM",1,xFilial("SBM") + M->Z11_GRUPO, "BM_DESC" ) )
endif

Return(lRetorno)
